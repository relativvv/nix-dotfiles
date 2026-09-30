Swipe = hs.loadSpoon("Swipe")

-- Requires general.ipcEnabled in ~/.config/omniwm/settings.toml (or "Enable IPC"
-- in OmniWM's status bar menu), otherwise omniwmctl cannot reach the running
-- instance.
--
-- /run/current-system can lag a generation behind the system profile until the
-- next login, so fall back to the profile path instead of hardcoding one.
local OMNIWMCTL_CANDIDATES = {
  "/run/current-system/sw/bin/omniwmctl",
  "/nix/var/nix/profiles/system/sw/bin/omniwmctl",
}

local function omniwmctlPath()
  for _, path in ipairs(OMNIWMCTL_CANDIDATES) do
    if hs.fs.attributes(path) then
      return path
    end
  end
  return nil
end

function omniwmExec(cmd)
  local bin = omniwmctlPath()
  if not bin then
    hs.printf("omniwmctl not found in any known location")
    return
  end
  os.execute("nohup " .. bin .. " " .. cmd .. " &", true)
end

-- use four finger swipe to switch workspace
local current_id, threshold
Swipe:start(4, function(direction, distance, id)
  if id == current_id then
      if distance > threshold then
          threshold = math.huge -- only trigger once per swipe

          -- use "natural" scrolling
          if direction == "left" then
            omniwmExec("command switch-workspace prev")
          elseif direction == "right" then
            omniwmExec("command switch-workspace next")
          end
      end
  else
      current_id = id
      threshold = 0.01 -- swipe distance > 20% of trackpad
  end
end)
