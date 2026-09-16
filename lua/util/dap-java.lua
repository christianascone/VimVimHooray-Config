local M = {}

local tracked_pids = {}
local tracked_main_classes = {}

local function is_java_session(session)
  return session and session.config and session.config.type == "java"
end

local function track_session(session)
  if not is_java_session(session) then
    return
  end
  if session.config.mainClass then
    tracked_main_classes[session.id] = session.config.mainClass
  end
end

local function track_pid(session, body)
  if not is_java_session(session) or type(body) ~= "table" then
    return
  end
  local pid = body.systemProcessId or body.processId or body.pid
  if type(pid) == "number" and pid > 0 then
    tracked_pids[session.id] = pid
  end
end

local function process_alive(pid)
  if not pid or pid <= 0 then
    return false
  end
  if vim.system then
    return vim.system({ "kill", "-0", tostring(pid) }, { timeout = 1000 }):wait().code == 0
  end
  return vim.fn.system({ "kill", "-0", tostring(pid) }) == ""
end

local function kill_pid(pid)
  if not pid or pid <= 0 then
    return
  end
  if vim.loop and vim.loop.kill then
    pcall(vim.loop.kill, pid, "sigterm")
  else
    os.execute(string.format("kill -TERM %d 2>/dev/null", pid))
  end

  vim.wait(500, function()
    return not process_alive(pid)
  end)

  if not process_alive(pid) then
    return
  end

  if vim.loop and vim.loop.kill then
    pcall(vim.loop.kill, pid, "sigkill")
  else
    os.execute(string.format("kill -KILL %d 2>/dev/null", pid))
  end
end

local function kill_by_main_class(main_class)
  if not main_class or main_class == "" then
    return
  end

  local ok, lines = pcall(vim.fn.systemlist, { "jps", "-l" })
  if not ok or type(lines) ~= "table" then
    return
  end

  for _, line in ipairs(lines) do
    local pid, class = line:match("^(%d+)%s+(.+)$")
    if pid and class and (class == main_class or class:find(main_class, 1, true)) then
      kill_pid(tonumber(pid))
    end
  end
end

function M.kill_orphans(snapshot_pids, snapshot_classes)
  local pids = snapshot_pids or tracked_pids
  local classes = snapshot_classes or tracked_main_classes

  if snapshot_pids then
    for _, pid in ipairs(snapshot_pids) do
      kill_pid(pid)
    end
  else
    for session_id, pid in pairs(tracked_pids) do
      kill_pid(pid)
      tracked_pids[session_id] = nil
    end
  end

  local seen = {}
  if type(classes) == "table" then
    for key, value in pairs(classes) do
      local main_class = type(key) == "string" and key or value
      if type(main_class) == "string" and main_class ~= "" and not seen[main_class] then
        seen[main_class] = true
        kill_by_main_class(main_class)
      end
    end
  end

  if not snapshot_pids then
    tracked_main_classes = {}
  end
end

local function snapshot_java_targets()
  local dap = require("dap")
  local pids = {}
  local classes = {}

  for _, pid in pairs(tracked_pids) do
    pids[#pids + 1] = pid
  end

  for _, main_class in pairs(tracked_main_classes) do
    classes[main_class] = true
  end

  for _, session in pairs(dap.sessions()) do
    if is_java_session(session) and session.config.mainClass then
      classes[session.config.mainClass] = true
    end
  end

  return pids, classes
end

function M.force_disconnect_java_sessions()
  local dap = require("dap")
  for _, session in pairs(dap.sessions()) do
    if is_java_session(session) and not session.closed then
      pcall(function()
        session:disconnect({ terminateDebuggee = true }, function() end)
      end)
    end
  end
end

function M.terminate(opts)
  local dap = require("dap")
  local snapshot_pids, snapshot_classes = snapshot_java_targets()
  M.force_disconnect_java_sessions()

  vim.defer_fn(function()
    M.kill_orphans(snapshot_pids, snapshot_classes)
    tracked_pids = {}
    tracked_main_classes = {}
    dap._terminate_impl(vim.tbl_extend("force", {
      all = true,
      hierarchy = true,
      disconnect_args = { terminateDebuggee = true },
    }, opts or {}))
  end, 200)
end

local function session_running(session)
  if not session or session.closed then
    return false
  end
  if session.stopped_thread_id then
    return false
  end
  local stopped_threads = vim.tbl_filter(function(t)
    return t.stopped
  end, session.threads or {})
  return not next(stopped_threads)
end

--- F5 toggle: start/continue when stopped, terminate when running.
function M.continue_or_stop()
  local dap = require("dap")
  local session = dap.session()

  if session and session_running(session) then
    M.terminate()
    return
  end

  dap.continue()
end

function M.setup()
  local dap = require("dap")

  dap._terminate_impl = dap._terminate_impl or dap.terminate
  local disconnect = dap.disconnect

  dap.listeners.after.event_initialized["util.dap-java"] = function(session)
    track_session(session)
  end

  dap.listeners.after.event_process["util.dap-java"] = function(session, body)
    track_pid(session, body)
  end

  dap.listeners.after["event_processid"]["util.dap-java"] = function(session, body)
    track_pid(session, body)
  end

  dap.listeners.after.event_terminated["util.dap-java"] = function(session)
    tracked_pids[session.id] = nil
    tracked_main_classes[session.id] = nil
  end

  dap.listeners.after.event_exited["util.dap-java"] = function(session)
    tracked_pids[session.id] = nil
    tracked_main_classes[session.id] = nil
  end

  ---@diagnostic disable-next-line: duplicate-set-field
  function dap.terminate(opts, ...)
    M.terminate(opts, ...)
  end

  ---@diagnostic disable-next-line: duplicate-set-field
  function dap.disconnect(opts, cb)
    opts = vim.tbl_extend("force", { terminateDebuggee = true }, opts or {})
    local session = dap.session()
    local result = disconnect(opts, function(...)
      if session and is_java_session(session) then
        vim.defer_fn(M.kill_orphans, 100)
      end
      if cb then
        cb(...)
      end
    end)
    return result
  end
end

return M
