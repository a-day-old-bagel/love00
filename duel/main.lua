
require "utilities"
require "player"
require "weaklings"
require "tanks"
require "boops"

local tick_dt = 1 / 60
local accumulator = 0
local alpha = 0

function love.load()
  love.window.setTitle("Let's Go Flamethrowing")
  love.window.setFullscreen(true)
  screen_w, screen_h = love.graphics.getDimensions()
  
  load_player()
  load_weaklings()
  load_tanks()
  load_boops()
  
  load_audio()
  snd_bgm0:play()
end

function love.update(dt)
  if love.keyboard.isDown("escape") then love.event.quit(0) end
  -- Limit catch-up work after a pause or a long frame.
  accumulator = accumulator + math.min(dt, 0.25)
  while accumulator >= tick_dt do
    update_player(tick_dt)
    update_weaklings(tick_dt, player)
    update_tanks(tick_dt, player)
    update_boops(tick_dt, player)
    accumulator = accumulator - tick_dt
  end
  alpha = accumulator / tick_dt
end

function love.draw()
  draw_player(alpha)
  draw_weaklings(alpha)
  draw_tanks(alpha)
  draw_boops(alpha)
  
  love.graphics.setColor(1, 1, 1, 1)
  if (player.health < 1) then love.graphics.setColor(1, 0, 0, 1) end
  love.graphics.print("points: " .. player.points, 100, 100)
  love.graphics.print("health: " .. player.health, 100, 120)
end

function love.quit()
  print("score: " .. player.points .. " points")
  return false
end
