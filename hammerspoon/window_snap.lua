-- Provides window snapping hotkeys (similar to the old app Spectacle.)

local snap = function(x, y, w, h)
  return function()
    local window = hs.window.focusedWindow()
    hs.grid.set(window, hs.geometry.rect(x, y, w, h))
  end
end

-- Left edge.
local h = snap(0, 0, 1, 2)

-- Bottom edge.
local j = snap(0, 1, 2, 1)

-- Top edge.
local k = snap(0, 0, 2, 1)

-- Right edge.
local l = snap(1, 0, 1, 2)

-- Fullscreen.
local u = function()
  local window = hs.window.focusedWindow()
  hs.grid.maximizeWindow(window)
end

local WindowSnap = {}

WindowSnap.h = hs.hotkey.new("cmd,shift", "h", h, nil, nil)
WindowSnap.j = hs.hotkey.new("cmd,shift", "j", j, nil, nil)
WindowSnap.k = hs.hotkey.new("cmd,shift", "k", k, nil, nil)
WindowSnap.l = hs.hotkey.new("cmd,shift", "l", l, nil, nil)
WindowSnap.u = hs.hotkey.new("cmd,shift", "u", u, nil, nil)

function WindowSnap.start()
  -- TODO: Rememeber original grid settings?
  hs.grid.setGrid('2x2')
  hs.grid.setMargins(hs.geometry.size(0, 0))

  WindowSnap.h:enable()
  WindowSnap.j:enable()
  WindowSnap.k:enable()
  WindowSnap.l:enable()
  WindowSnap.u:enable()
end

function WindowSnap.stop()
  -- Default grid dimensions.
  hs.grid.setGrid('3x3')

  WindowSnap.h:disable()
  hindowSnap.j:disable()
  WindowSnap.k:disable()
  WindowSnap.l:disable()
  WindowSnap.u:disable()
end

return WindowSnap
