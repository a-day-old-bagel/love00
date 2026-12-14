
require "utilities"
require "player"
require "weaklings"
require "tanks"
require "boops"

local controls = require "controls"

local tick_dt = 1 / 60
local world_short_side = 1080
local accumulator = 0
local alpha = 0
local ticks = 0
local world_scale = 1
local focused = true
local reset_button = {x = 100, y = 18, width = 150, height = 48}

function love.resize(width, height)
  if width == 0 or height == 0 then return end
  world_scale = math.min(width, height) / world_short_side
  screen_w, screen_h = width / world_scale, height / world_scale
  controls.resize(width, height)
end

function love.load()
  love.window.setTitle("Let's Go Flamethrowing")
  love.window.setFullscreen(true)
  controls.load()
  love.resize(love.graphics.getDimensions())
  love.graphics.setNewFont(24)
  
  load_player()
  load_weaklings()
  load_tanks()
  load_boops()
  
  load_audio()
  focused = love.window.hasFocus()
  if focused then snd_bgm0:play() end
end

function love.update(dt)
  if love.keyboard.isDown("escape") then love.event.quit(0) end
  if not focused then return end
  accumulator = accumulator + math.min(dt, 0.25)
  while accumulator >= tick_dt do
    ticks = ticks + 1
    local move_x, move_y, aim_x, aim_y, fire = controls.read(player.x, player.y, world_scale)
    update_player(tick_dt, ticks, move_x, move_y, aim_x, aim_y, fire)
    update_weaklings(tick_dt, player, ticks)
    update_tanks(tick_dt, player, ticks)
    update_boops(tick_dt, player, ticks)
    accumulator = accumulator - tick_dt
  end
  alpha = accumulator / tick_dt
end

function love.draw()
  love.graphics.push()
  love.graphics.scale(world_scale)
  draw_player(alpha, ticks)
  draw_weaklings(alpha)
  draw_tanks(alpha)
  draw_boops(alpha)
  draw_ui()
  love.graphics.pop()
  controls.draw()
end

function draw_ui()
  if player.health <= 0 then
    love.graphics.setColor(0.25, 0.25, 0.25, 0.9)
    love.graphics.rectangle("fill", reset_button.x, reset_button.y, reset_button.width, reset_button.height, 6, 6)
    love.graphics.setColor(1, 1, 1, 1)
    love.graphics.printf("Reset", reset_button.x, reset_button.y + 10, reset_button.width, "center")
    love.graphics.setColor(1, 0, 0, 1)
  else
    love.graphics.setColor(0.6, 1, 0.6, 1)
  end
  love.graphics.print("health: " .. math.max(0, player.health), 100, 80)
  if (player.health > 0) then love.graphics.setColor(0.6, 1, 1, 1) end
  love.graphics.print("points: " .. player.points, 100, 120)
end

local function press_reset(x, y)
  x, y = x / world_scale, y / world_scale
  if player and player.health <= 0 and
    x >= reset_button.x and x <= reset_button.x + reset_button.width and
    y >= reset_button.y and y <= reset_button.y + reset_button.height then
    reset_player_score()
    return true
  end
  return false
end

function love.mousepressed(x, y, button, istouch)
  if button == 1 and not istouch then press_reset(x, y) end
end

function love.focus(has_focus)
  focused = has_focus
  if not focused then
    controls.reset()
    accumulator = 0
  end
  if snd_bgm0 then
    if focused then snd_bgm0:play() else snd_bgm0:pause() end
  end
end

function love.quit()
  print("final score: " .. player.points .. " points")
  return false
end

-- touch screen control helpers
function love.touchpressed(id, x, y)
  if not press_reset(x, y) then controls.touchpressed(id, x, y) end
end
function love.touchmoved(id, x, y) controls.touchmoved(id, x, y) end
function love.touchreleased(id) controls.touchreleased(id) end
