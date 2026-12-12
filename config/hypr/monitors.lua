------------------
---- MONITORS ----
------------------

-- See https://wiki.hypr.land/Configuring/Basics/Monitors/
-- hl.monitor({
-- output   = "",
-- mode     = "preferred",
-- position = "auto",
-- scale    = "auto",
-- })

local host_file = io.open('/etc/hostname', 'r')
local hostname = host_file and host_file:read()
if host_file then
  host_file:close()
end

if hostname == 'hippocamp' then
  local laptop_monitor = hl.monitor {
    output = 'eDP-1',
    mode = 'preferred',
    position = '0x0',
    scale = 'auto',
  }

  return {
    center = laptop_monitor,
    workspace_outputs = { 'eDP-1' },
  }
end

local left_monitor = hl.monitor {
  output = 'HDMI-A-1',
  mode = '1920x1080@60',
  position = '0x-240',
  scale = 1,
  transform = 1,
}

local center_monitor = hl.monitor {
  output = 'DP-1',
  mode = '3440x1440@164.90',
  position = '1080x0',
  scale = 1,
  transform = 0,
  bitdepth = 10,
  vrr = 3,
}

local right_monitor = hl.monitor {
  output = 'DP-2',
  mode = '1920x1080@60',
  position = '4520x-240',
  scale = 1,
  transform = 1,
}

return {
  left = left_monitor,
  center = center_monitor,
  right = right_monitor,

  -- Workspace groups: 1-10 center, 11-20 left, 21-30 right
  workspace_outputs = { 'DP-1', 'HDMI-A-1', 'DP-2' },
}
