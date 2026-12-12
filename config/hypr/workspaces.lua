-------------------------------------
----- WINDOW RESIZE SUPPRESSIONS ----
-------------------------------------

local suppressMaximizeRule = hl.window_rule {
  name = 'suppress-maximize-events',
  match = { class = '.*' },
  suppress_event = 'maximize',
}

suppressMaximizeRule:set_enabled(true)

hl.window_rule {
  -- Fix some dragging issues with XWayland
  name = 'fix-xwayland-drags',
  match = {
    class = '^$',
    title = '^$',
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },

  no_focus = true,
}

-- ghost rule
hl.window_rule {
  name = 'ghost',
  match = { tag = 'ghost' },
  opacity = 0.7,
}

local function init(monitors)
  for group, output in ipairs(monitors.workspace_outputs) do
    for i = 1, 10 do
      hl.workspace_rule {
        workspace = tostring(i + 10 * (group - 1)),
        monitor = output,
        persistent = true,
      }
    end
  end
end

return { init = init }
