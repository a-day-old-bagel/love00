function love.load()
  x=100
  list = { "foo", "bar", "baz", "hello", " person", "!" }
  print("length " .. #list)
  love.graphics.setColor(0.5, 1.0, 0.5, 1)
end

function love.update(dt)
  if love.keyboard.isDown("right") then
      x = x + 100 * dt
  elseif love.keyboard.isDown("left") then
      x = x - 100 * dt
  end
end

function love.draw()
  text = concatenate(list[4], list[5])
  text = concatenate(text, list[6])
  width = string.len(text) * 5
  love.graphics.print(text, 100, 100)
  -- void Graphics::ellipse(DrawMode mode, float x, float y, float a, float b, int points)
  love.graphics.ellipse("line", 120 + width / 2, 110, width, 20, 24)
  love.graphics.rectangle("fill",x, 300,100,100)
end

function concatenate(first, second)
  return first .. second
end

--love.graphics.rectangle("line", 200, 30, 120, 100)