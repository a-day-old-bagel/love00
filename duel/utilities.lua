
local snd_tap, snd_bff, snd_squeak, snd_crunch

function load_audio()
  snd_tap = love.audio.newSource("assets/tap.wav", "static")
  snd_tap:setVolume(0.6)
  
  snd_bff = love.audio.newSource("assets/bff.wav", "static")
  snd_bff:setVolume(2.0)
  
  snd_squeak = love.audio.newSource("assets/squeak.wav", "static")
  snd_squeak:setVolume(0.4)
  
  snd_crunch = love.audio.newSource("assets/crunch.wav", "static")

  for _, source in ipairs({snd_tap, snd_bff, snd_squeak, snd_crunch}) do
    source:setRelative(true)
  end
  
  snd_bgm0 = love.audio.newSource("assets/neonlight.ogg", "stream")
  snd_bgm0:setVolume(0.1)
  snd_bgm0:setLooping(true)
end

-- Move around the listener at a constant distance, so only direction changes.
local function pan_sound(source, x)
  local pan = math.max(-1, math.min(1, 2 * x / screen_w - 1))
  source:setPosition(pan, 0, -math.sqrt(1 - pan * pan))
end

function play_tap(x)
  snd_tap:stop()
  pan_sound(snd_tap, x)
  snd_tap:setPitch(0.1 + love.math.random(0, 100) / 1000)
  snd_tap:play()
end

function play_bff(x)
  snd_bff:stop()
  pan_sound(snd_bff, x)
  snd_bff:setPitch(1.6 + love.math.random(0, 100) / 500)
  snd_bff:play()
end

function play_squeak(x)
  snd_squeak:stop()
  pan_sound(snd_squeak, x)
  snd_squeak:setPitch(1.0 + love.math.random(0, 100) / 500)
  snd_squeak:play()
end

function play_crunch(pitch, volume, x)
  snd_crunch:stop()
  pan_sound(snd_crunch, x)
  snd_crunch:setPitch(pitch + love.math.random(0, 100) / 500)
  snd_crunch:setVolume(0.6 * volume)
  snd_crunch:play()
end

function remember_transform(obj)
  obj.previous_x, obj.previous_y, obj.previous_facing = obj.x, obj.y, obj.facing
end

function lerp(a, b, alpha)
  return a + (b - a) * alpha
end

function lerp_angle(a, b, alpha)
  local difference = (b - a + math.pi) % (2 * math.pi) - math.pi
  return a + difference * alpha
end

function normalize(x, y)
  local length = math.sqrt(x*x + y*y)
  if (length > 0) then return {x/length, y/length}
  else return {0, 0}
  end
end

function random_screen_edge(margin)
  local rand = love.math.random(0, 100)
  if rand > 50 then
    if rand > 75 then return love.math.random(0, math.floor(screen_w)), -margin end
    return love.math.random(0, math.floor(screen_w)), screen_h + margin
  end
  if rand > 25 then return -margin, love.math.random(0, math.floor(screen_h)) end
  return screen_w + margin, love.math.random(0, math.floor(screen_h))
end

function chase_target(obj, target, dt)
  remember_transform(obj)
  local chase_x, chase_y = target.x - obj.x, target.y - obj.y
  obj.facing = math.atan2(chase_y, chase_x)
  local chase = normalize(chase_x, chase_y)
  obj.x = obj.x + chase[1] * obj.speed * dt
  obj.y = obj.y + chase[2] * obj.speed * dt
end

function collide_bullets(obj, player, ticks)
  -- Object: x, y
  -- Bullet: x, y, angle, start tick
  local i = 1
  while i <= #player.bullets do
    local v = player.bullets[i]
    local b_t = ticks - v[4]
    local b_x = v[1] + (player.bullet_speed * b_t + player.gun_offset) * math.cos(v[3])
    local b_y = v[2] + (player.bullet_speed * b_t + player.gun_offset) * math.sin(v[3])
    local displace = {obj.x - b_x, obj.y - b_y}
    local dist = math.sqrt(displace[1] * displace[1] + displace[2] * displace[2])
    if (dist < obj.radius + player.bullet_radius) then
      play_bff(b_x)
      obj.health = obj.health - player.damage
      if (player.health > 0) then player.points = player.points + 1 end
      table.remove(player.bullets, i)
      table.insert(player.bullet_effects, {b_x, b_y, ticks})
    else
      i = i + 1
    end
  end
end

function collide_player(list, player)
  for i,v in ipairs(list) do
    local displace = {v.x - player.x, v.y - player.y}
    local dist = math.sqrt(displace[1] * displace[1] + displace[2] * displace[2])
    if (dist < v.radius + player.radius) then
      play_squeak(player.x)
      player.health = player.health - v.damage
    end
  end
end
