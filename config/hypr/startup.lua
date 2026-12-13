-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:
--

local machine = require 'machine'

hl.on('hyprland.start', function()
  --    hl.exec_cmd("ashell")
  hl.exec_cmd 'hyprpaper'
  hl.exec_cmd('"${XDG_CONFIG_HOME:-$HOME/.config}/hypr/start-dms" ' .. machine.dms_profile)
end)
