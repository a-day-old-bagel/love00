
require "utilities"

function load_player()
  player = {}
  player.x, player.y = screen_w / 2, screen_h / 2
  player.dx, player.dy = 0, 0
  player.speed = 240
  player.ticks = 0
  player.facing, player.aiming = 0, 0
  player.previous_aiming = player.aiming
  player.shot, player.bullets = false, {}
  player.health, player.damage = 960, 12
  player.bullet_radius, player.bullet_speed, player.bullet_life = 4, 12, 48
  player.gun_offset = 24
  player.radius = 12
  player.bullet_effects = {}
  player.points=0
  remember_transform(player)
end

function update_player(dt)
  remember_transform(player)
  player.previous_aiming = player.aiming
  player.ticks = player.ticks + 1
  
  local in_dx, in_dy = 0, 0
  if love.keyboard.isDown("w") then in_dy = in_dy - 1.0 end
  if love.keyboard.isDown("s") then in_dy = in_dy + 1.0 end
  if love.keyboard.isDown("a") then in_dx = in_dx - 1.0 end
  if love.keyboard.isDown("d") then in_dx = in_dx + 1.0 end
  local in_dv = normalize(in_dx, in_dy)
  
  player.dx, player.dy = in_dv[1], in_dv[2]
  player.x = player.x + player.dx * player.speed * dt
  player.y = player.y + player.dy * player.speed * dt
  
  if (player.dx ~= 0 or player.dy ~= 0) then
    player.facing = math.atan2(player.dy, player.dx)
  end
  
  local mouse_x, mouse_y = love.mouse.getPosition()
  local m_dx, m_dy = mouse_x - player.x, mouse_y - player.y
  if (m_dx ~= 0 or m_dy ~= 0) then
    player.aiming = math.atan2(m_dy, m_dx)
  end
  
  player.shot = false
  if (love.keyboard.isDown("space")) then
    play_tap()
    player.shot = true
    table.insert(player.bullets, {player.x, player.y, player.aiming, player.ticks})
  end
  
  while #player.bullets > 0 and player.ticks - player.bullets[1][4] > player.bullet_life do
    table.remove(player.bullets, 1)
  end
  
  if (love.keyboard.isDown("r")) then
    player.health = 960
    player.points = 0
  end
  
  return player
end

function draw_player(alpha)
  -- body
  love.graphics.push()
  love.graphics.translate(lerp(player.previous_x, player.x, alpha), lerp(player.previous_y, player.y, alpha))
  
  love.graphics.push()
  love.graphics.rotate(lerp_angle(player.previous_facing, player.facing, alpha))
  
  love.graphics.setColor(0.6, 0.96, 1.0, 1)
  love.graphics.circle("fill", 0, 0, 12)
  love.graphics.line(0, 0, 24, 0, 24, 0, 0, -12, 24, 0, 0, 12)
  love.graphics.setColor(0.64, 0.32, 1.0, 1)
  love.graphics.circle("fill", 0, 0, 6)
  
  love.graphics.pop()
  love.graphics.rotate(lerp_angle(player.previous_aiming, player.aiming, alpha))
  
  love.graphics.line(0, 1, 24, 1)
  love.graphics.line(0, -1, 24, -1)
  love.graphics.setColor(1.0, 0.64, 0.32, 1)
  love.graphics.line(0, 0, 24, 0)
  if (player.shot) then love.graphics.circle("fill", 24, 0, 6) end
  
  love.graphics.pop()
  
  -- bullets
  for i=1,#player.bullets do
    love.graphics.push()
    love.graphics.translate(player.bullets[i][1], player.bullets[i][2])
    love.graphics.rotate(player.bullets[i][3])
    local age = math.max(0, player.ticks - player.bullets[i][4] - 1 + alpha)
    love.graphics.circle("line", age * player.bullet_speed + player.gun_offset, 0, player.bullet_radius)
    love.graphics.pop()
  end
end

