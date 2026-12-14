
local lovector = require "lovector"

require "utilities"

local tank1, tanks, tanks_max, tanks_rate
local tanks_speed, tanks_health, tanks_damage

function load_tanks()
    tank1 = lovector.SVG("assets/tank1.svg")
    tanks = {}
    tanks_max = 4
    tanks_rate = 360
    tanks_speed = 24
    tanks_health = 1280
    tanks_damage = 10
end

local function spawn_tank()
  local temp_t = {}
  temp_t.x, temp_t.y = random_screen_edge(23)
  temp_t.dx, temp_t.dy = 0, 0
  temp_t.speed = tanks_speed
  temp_t.facing, temp_t.radius = 0, 12
  temp_t.health, temp_t.damage = tanks_health, tanks_damage
  table.insert(tanks, temp_t)
end

function update_tanks(dt, player, ticks)
  if (ticks % tanks_rate == 0 and #tanks < tanks_max) then spawn_tank() end
  
  for i,v in ipairs(tanks) do
    chase_target(v, player, dt)
  end
  
  local i = 1
  while i <= #tanks do
    local v = tanks[i]
    collide_bullets(v, player, ticks)
    if (v.health <= 0) then
      play_crunch(0.8, 2.0, v.x)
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
