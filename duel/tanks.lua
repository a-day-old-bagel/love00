
local lovector = require "lovector"

require "utilities"

function load_tanks()
    tank1 = lovector.SVG("assets/tank1.svg")
    tanks = {}
    tanks_max = 4
    tanks_rate = 360
    tanks_speed = 24
    tanks_health = 1280
    tanks_damage = 10
end

function update_tanks(dt, player)
  if (player.ticks % tanks_rate == 0 and #tanks < tanks_max) then spawn_tank() end
  
  for i,v in ipairs(tanks) do
    remember_transform(v)
    local chase_x, chase_y = player.x - v.x, player.y - v.y
    v.facing = math.atan2(chase_y, chase_x)
    local chase = normalize(chase_x, chase_y)
    v.x = v.x + chase[1] * v.speed * dt
    v.y = v.y + chase[2] * v.speed * dt
  end
  
  local i = 1
  while i <= #tanks do
    local v = tanks[i]
    collide_bullets(v, player)
    if (v.health <= 0) then
      play_crunch(0.8, 2.0)
      table.remove(tanks, i)
    else
      i = i + 1
    end
  end
  collide_player(tanks, player)
  
end

function draw_tanks(alpha)
  for i,v in ipairs(tanks) do
    love.graphics.push()
    love.graphics.translate(lerp(v.previous_x, v.x, alpha), lerp(v.previous_y, v.y, alpha))
    love.graphics.rotate(lerp_angle(v.previous_facing, v.facing, alpha))
    tank1:draw(-17, -12)
    love.graphics.pop()
  end  
end

function spawn_tank()
  temp_t = {}
  local rand = love.math.random(0, 100)
  if (rand > 50) then -- top/bottom
    if (rand > 75) then
      temp_t.x, temp_t.y = love.math.random(0, screen_w), 0
    else
      temp_t.x, temp_t.y = love.math.random(0, screen_w), screen_h
    end
  else -- left/right
    if (rand > 25) then
      temp_t.x, temp_t.y = 0, love.math.random(0, screen_h)
    else
      temp_t.x, temp_t.y = screen_w, love.math.random(0, screen_h)
    end
  end
  temp_t.dx, temp_t.dy = 0, 0
  temp_t.speed = tanks_speed
  temp_t.facing, temp_t.radius = 0, 12
  temp_t.health, temp_t.damage = tanks_health, tanks_damage
  table.insert(tanks, temp_t)
end
