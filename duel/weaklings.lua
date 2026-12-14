
require "utilities"

function load_weaklings()
  weaklings = {}
  weaklings_max = 60
  weaklings_rate = 60
  weaklings_speed, weaklings_speed_variation = 60, 36
  weaklings_health = 60
  weaklings_damage = 2
end

function update_weaklings(dt, player)
  if (player.ticks % weaklings_rate == 0 and #weaklings < weaklings_max) then spawn_weakling() end
  
  for i,v in ipairs(weaklings) do
    remember_transform(v)
    local chase_x, chase_y = player.x - v.x, player.y - v.y
    v.facing = math.atan2(chase_y, chase_x)
    local chase = normalize(chase_x, chase_y)
    v.x = v.x + chase[1] * v.speed * dt
    v.y = v.y + chase[2] * v.speed * dt
  end
  
  local i = 1
  while i <= #weaklings do
    local v = weaklings[i]
    collide_bullets(v, player)
    if (v.health <= 0) then
      play_crunch(1.6, 1.0)
      table.remove(weaklings, i)
    else
      i = i + 1
    end
  end
  collide_player(weaklings, player)
  
end

function draw_weaklings(alpha)
  for i,v in ipairs(weaklings) do
    love.graphics.push()
    love.graphics.translate(lerp(v.previous_x, v.x, alpha), lerp(v.previous_y, v.y, alpha))
    love.graphics.rotate(lerp_angle(v.previous_facing, v.facing, alpha))
    local whiteness = (v.speed - weaklings_speed) / weaklings_speed_variation * 0.6
    love.graphics.setColor(1.0, 0.2 + whiteness, 0.2 + whiteness, 1.0)
    love.graphics.circle("line", 0, 0, v.radius)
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
  temp_w.speed = weaklings_speed + love.math.random(0, weaklings_speed_variation)
  temp_w.facing, temp_w.radius = 0, 8
  temp_w.health, temp_w.damage = weaklings_health, weaklings_damage
  table.insert(weaklings, temp_w)
end
