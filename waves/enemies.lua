require "utilities"

function load_weaklings()
  weaklings = {}
  weaklings_max = 60
  weaklings_rate = 60
  weaklings_health = 60
  weaklings_damage = 2
end

function update_weaklings(dt)
  if (player.frame % weaklings_rate == 0 and #weaklings < weaklings_max) then spawn_weakling() end
  
  for i,v in ipairs(weaklings) do
    v.frame = v.frame + 1
    local chase_x, chase_y = player.x - v.x, player.y - v.y
    v.facing = math.atan2(chase_y, chase_x)
    local chase = normalize(chase_x, chase_y)
    v.x = v.x + chase[1] * v.speed * dt
    v.y = v.y + chase[2] * v.speed * dt
  end
end

function draw_weaklings()
  for i,v in ipairs(weaklings) do
    love.graphics.push()
    love.graphics.translate(v.x, v.y)
    love.graphics.rotate(v.facing)
    love.graphics.setColor(1.0, 0.2, 0.2, 1.0)
    love.graphics.circle("line", 0, 0, 8)
    love.graphics.line(0, 0, 12, 0)
    love.graphics.pop()
  end  
end

function spawn_weakling()
  temp_w = {}
  local rand = love.math.random(0, 100)
  if (rand > 50) then -- top/bottom
    if (rand > 75) then
      temp_w.x, temp_w.y = love.math.random(0, screen_w), 0
    else
      temp_w.x, temp_w.y = love.math.random(0, screen_w), screen_h
    end
  else -- left/right
    if (rand > 25) then
      temp_w.x, temp_w.y = 0, love.math.random(0, screen_h)
    else
      temp_w.x, temp_w.y = screen_w, love.math.random(0, screen_h)
    end
  end
  temp_w.dx, temp_w.dy = 0, 0
  temp_w.speed, temp_w.frame = 60, 0
  temp_w.facing = 0
  table.insert(weaklings, temp_w)
end