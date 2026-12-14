
require "utilities"

function load_player()
  player = {}
  player.x, player.y = screen_w / 2, screen_h / 2
  player.dx, player.dy = 0, 0
  player.speed = 240
  player.facing, player.aiming = 0, 0
  player.previous_aiming = player.aiming
  player.shot, player.bullets = false, {}
  player.health, player.damage = 960, 12
  player.bullet_radius, player.bullet_speed, player.bullet_life = 4, 12, 60
  player.gun_offset = 24
  player.radius = 12
  player.bullet_effects = {}
  player.points=0
  remember_transform(player)
end

function reset_player_score()
  player.health = 960
  player.points = 0
end

function update_player(dt, ticks, move_x, move_y, aim_x, aim_y, fire)
  remember_transform(player)
  player.previous_aiming = player.aiming
  player.dx, player.dy = move_x, move_y
  player.x = player.x + player.dx * player.speed * dt
  player.y = player.y + player.dy * player.speed * dt
  
  if (player.dx ~= 0 or player.dy ~= 0) then
    player.facing = math.atan2(player.dy, player.dx)
  end
  
  if (aim_x ~= 0 or aim_y ~= 0) then
    player.aiming = math.atan2(aim_y, aim_x)
  end
  
  player.shot = false
  if fire then
    play_tap(player.x + math.cos(player.aiming) * player.gun_offset)
    player.shot = true
    table.insert(player.bullets, {player.x, player.y, player.aiming, ticks})
  end
  
  while #player.bullets > 0 and ticks - player.bullets[1][4] > player.bullet_life do
    table.remove(player.bullets, 1)
  end
  
  if (love.keyboard.isDown("backspace")) then
    reset_player_score()
  end
  
  return player
end

function draw_player(alpha, ticks)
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
    local age = math.max(0, ticks - player.bullets[i][4] - 1 + alpha)
    love.graphics.circle("line", age * player.bullet_speed + player.gun_offset, 0, player.bullet_radius)
    love.graphics.pop()
  end
end

