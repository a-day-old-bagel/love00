require "player"
require "enemies"

function love.load()
  love.window.setTitle("Let's Go Flamethrowing")
  love.window.setFullscreen(true)
  screen_w, screen_h = love.graphics.getDimensions()
  
  load_player()
  load_weaklings()
end

function love.update(dt)
  if love.keyboard.isDown("escape") then love.event.quit(0) end
  player = update_player(dt)  
  update_weaklings(dt, player)
end

function love.draw()
  draw_player()
  draw_weaklings()
end


