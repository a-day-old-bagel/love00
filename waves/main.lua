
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
  
   --local joysticks = love.joystick.getJoysticks()
   -- joystick = joysticks[1]
end

function love.update(dt)
  if love.keyboard.isDown("escape") then love.event.quit(0) end
  player = update_player(dt)  
  update_weaklings(dt, player)
  update_tanks(dt, player)
  update_boops(dt, player)
  
 -- if joystick:isGamepadDown("dpleft") then
      --  position.x = position.x - speed * dt
   -- elseif joystick:isGamepadDown("dpright") then
    --    position.x = position.x + speed * dt
    --end

    --if joystick:isGamepadDown("dpup") then
       -- position.y = position.y - speed * dt
    --elseif joystick:isGamepadDown("dpdown") then
       -- position.y = position.y + speed * dt
    --end
end

function love.draw()
  draw_player()
  draw_weaklings()
  draw_tanks()
  draw_boops()
  
  love.graphics.setColor(1, 1, 1, 1)
  love.graphics.print(player.points, 100, 100)
end

function love.quit()
  print("score: " .. player.points .. " points")
  return false
end
