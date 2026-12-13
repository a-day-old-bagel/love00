function love.load()
  x=100
  y=100
  enemyx=250
  enemyy=250
  enemyd=200
  list = { "foo", "bar", "baz", "hello", " person", "!" }
  print("length " .. #list)
  love.graphics.setColor(0.5, 1.0, 0.5, 1)
  love.window.setTitle("hello")
end

function love.update(dt)
  if love.keyboard.isDown("right") then
      x = x + 100 * dt
  elseif love.keyboard.isDown("left") then
      x = x - 100 * dt
  end
    if love.keyboard.isDown("up") then
      y = y - 100 * dt
  elseif love.keyboard.isDown("down") then
      y = y + 100 * dt
  end
  
  --enemyx=x+love.math.random()*20
  
  --enemyy=y+love.math.random()*20
  
  dx = x - enemyx
  dy = y - enemyy
  angle = math.atan2(dy, dx)
  move = normalize(dx, dy)
  enemyx = enemyx + move[1] * 60 * dt
  enemyy = enemyy + move[2] * 60 * dt
  
end

function normalize(x, y)
  vector = {x, y}
  length = math.sqrt(x*x + y*y)
  return {x/length, y/length}
end

function love.draw()
  love.graphics.setColor(0.5, 1.0, 0.5, 1)
  text = concatenate(list[4], list[5])
  text = concatenate(text, list[6])
  width = string.len(text) * 5
  love.graphics.print(text, 100, 100)
  -- void Graphics::ellipse(DrawMode mode, float x, float y, float a, float b, int points)
  love.graphics.ellipse("line", 120 + width / 2, 110, width, 20, 24)
  love.graphics.rectangle("fill",x, y,100,100)
  --enemy
  
  love.graphics.setColor(1.0, 0, 0, 1)
  --love.graphics.rectangle("line", enemyx, enemyy, 200, 200)
  
  love.graphics.push()
  love.graphics.translate(enemyx, enemyy)
  love.graphics.rotate(angle)
  love.graphics.rectangle("fill", -enemyd / 2, -enemyd / 2, enemyd, enemyd)
  love.graphics.pop()
end

function concatenate(first, second)
  return first .. second
end

--love.graphics.rectangle("line", 200, 200, 200, 200)