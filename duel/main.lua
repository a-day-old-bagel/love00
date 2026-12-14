
require "utilities"
require "player"
require "weaklings"
require "tanks"
require "boops"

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
  player = update_player(dt)  
  update_weaklings(dt, player)
  update_tanks(dt, player)
  update_boops(dt, player)
end

function love.draw()
  draw_player()
  draw_weaklings()
  draw_tanks()
  draw_boops()
  
  love.graphics.setColor(1, 1, 1, 1)
  if (player.health < 1) then love.graphics.setColor(1, 0, 0, 1) end
  love.graphics.print("points: " .. player.points, 100, 100)
  love.graphics.print("health: " .. player.health, 100, 120)
end

function love.quit()
  print("score: " .. player.points .. " points")
  return false
end
