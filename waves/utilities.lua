
function normalize(x, y)
  length = math.sqrt(x*x + y*y)
  if (length > 0) then return {x/length, y/length}
  else return {0, 0}
  end
end


-- Object: x, y
-- Bullet: x, y, angle, start frame

function collide_bullets(obj, player)
  for i,v in ipairs(player.bullets) do
    local b_t = player.frame - v[4]
    local b_x = v[1] + (player.bullet_speed * b_t + player.gun_offset) * math.cos(v[3])
    local b_y = v[2] + (player.bullet_speed * b_t + player.gun_offset) * math.sin(v[3])
    local displacement = {obj.x - b_x, obj.y - b_y}
    local dist = math.sqrt(displacement[1] * displacement[1] + displacement[2] * displacement[2])
    if (dist < obj.radius + player.bullet_radius) then
      obj.health = obj.health - player.damage
      player.points=player.points+1
      
      table.remove(player.bullets, i)
      --table.insert(player.bullet_effects, {})
    end
  end
end

--love.joystick.setGamepadMapping