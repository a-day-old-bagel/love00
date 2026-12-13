require "player"
require "enemies"

function love.load()
  love.window.setTitle("Let's Go Flamethrowing")
  love.window.setFullscreen(true)
  screen_w, screen_h = love.graphics.getDimensions()
  
  load_player()
  load_weaklings()
  load_tanks()
  
   --local joysticks = love.joystick.getJoysticks()
   -- joystick = joysticks[1]
end

function love.update(dt)
  if love.keyboard.isDown("escape") then love.event.quit(0) end
  player = update_player(dt)  
  update_weaklings(dt, player)
  update_tanks(dt, player)
  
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
end

function love.quit()
  print(player.points)
  return false
end
