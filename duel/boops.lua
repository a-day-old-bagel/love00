
local lovector = require "lovector"

require "utilities"

function load_boops()
    boop_svg = lovector.SVG("assets/boop.svg")
    boops = {}
    boops_max = 4
    boops_rate = 300
    boops_speed = 96
    boops_health = 240
    boops_damage = 6
end

function update_boops(dt, player)
  if (player.ticks % boops_rate == 0 and #boops < boops_max) then spawn_boop() end
  
  for i,v in ipairs(boops) do
    remember_transform(v)
    local chase_x, chase_y = player.x - v.x, player.y - v.y
    v.facing = math.atan2(chase_y, chase_x)
    local chase = normalize(chase_x, chase_y)
    v.x = v.x + chase[1] * v.speed * dt
    v.y = v.y + chase[2] * v.speed * dt
  end
  
  local i = 1
  while i <= #boops do
    local v = boops[i]
    collide_bullets(v, player)
    if (v.health <= 0) then
      play_crunch(1.1, 1.5)
      table.remove(boops, i)
    else
      i = i + 1
    end
  end
  collide_player(boops, player)
  
end

function draw_boops(alpha)
  for i,v in ipairs(boops) do
    love.graphics.push()
    love.graphics.translate(lerp(v.previous_x, v.x, alpha), lerp(v.previous_y, v.y, alpha))
    love.graphics.rotate(lerp_angle(v.previous_facing, v.facing, alpha))
    boop_svg:draw(-21, -17)
    love.graphics.pop()
  end  
end

function spawn_boop()
  temp_b = {}
  local rand = love.math.random(0, 100)
  if (rand > 50) then -- top/bottom
    if (rand > 75) then
      temp_b.x, temp_b.y = love.math.random(0, screen_w), 0
    else
      temp_b.x, temp_b.y = love.math.random(0, screen_w), screen_h
    end
  else -- left/right
    if (rand > 25) then
      temp_b.x, temp_b.y = 0, love.math.random(0, screen_h)
    else
      temp_b.x, temp_b.y = screen_w, love.math.random(0, screen_h)
    end
  end
  temp_b.dx, temp_b.dy = 0, 0
  temp_b.speed = boops_speed
  temp_b.facing, temp_b.radius = 0, 16
  temp_b.health, temp_b.damage = boops_health, boops_damage
  table.insert(boops, temp_b)
end
