
function love.load()
  
  player = {}
  player.x, player.y = 120, 120
  player.dx, player.dy = 0, 0
  player.speed, player.frame = 240, 0
  player.facing, player.aiming = 0, 0
  player.shot, player.bullets = false, {}
  
  player.x, player.y = 120, 120
  player.dx, player.dy = 0, 0
  player.shot, player.bullets = false, {}
  
end

function love.update(dt)
  
  player.frame = player.frame + 1
  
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
    player.shot = true
    table.insert(player.bullets, {player.x, player.y, player.aiming, player.frame})
  end
  
  while #player.bullets > 0 and player.frame - player.bullets[1][4] > 20 do
    table.remove(player.bullets, 1)
  end
  
end

function love.draw()
  
  love.graphics.push()
  love.graphics.translate(player.x, player.y)
  
  love.graphics.push()
  love.graphics.rotate(player.facing)
  
  love.graphics.setColor(0.6, 0.96, 1.0, 1)
  love.graphics.circle("fill", 0, 0, 12)
  love.graphics.line(0, 0, 24, 0, 24, 0, 0, -12, 24, 0, 0, 12)
  love.graphics.setColor(0.64, 0.32, 1.0, 1)
  love.graphics.circle("fill", 0, 0, 6)
  
  love.graphics.pop()
  love.graphics.rotate(player.aiming)
  
  love.graphics.line(0, 1, 24, 1)
  love.graphics.line(0, -1, 24, -1)
  love.graphics.setColor(1.0, 0.64, 0.32, 1)
  love.graphics.line(0, 0, 24, 0)
  if (player.shot) then love.graphics.circle("fill", 24, 0, 6) end
  
  love.graphics.pop()
  
  for i=1,#player.bullets do
    love.graphics.push()
    love.graphics.translate(player.bullets[i][1], player.bullets[i][2])
    love.graphics.rotate(player.bullets[i][3])
    love.graphics.circle("line", (player.frame - player.bullets[i][4]) * 12 + 24, 0, 4)
    love.graphics.pop()
  end
  
end

function normalize(x, y)
  length = math.sqrt(x*x + y*y)
  if (length > 0) then return {x/length, y/length}
  else return {0, 0}
  end
end
