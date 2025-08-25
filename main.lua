-- Snake Game in Love2D

local gridSize = 20
local gridWidth = love.graphics.getWidth() / gridSize
local gridHeight = love.graphics.getHeight() / gridSize

local snake = {
    {x = 3, y = 3},
}
local direction = {x = 1, y = 0}
local food = {x = 10, y = 10}

local moveDelay = 0.2 
local timeSinceLastMove = 0
local score = 0

function love.load()
    love.window.setTitle("Snake Game")
    love.window.setMode(800, 600, {resizable=true})
    love.graphics.setBackgroundColor(0, 0, 0)
end

function love.update(dt)
    timeSinceLastMove = timeSinceLastMove + dt

    if timeSinceLastMove >= moveDelay then
        timeSinceLastMove = timeSinceLastMove - moveDelay

        if love.keyboard.isDown("up") and direction.y ~= 1 then
            direction = {x = 0, y = -1}
        elseif love.keyboard.isDown("down") and direction.y ~= -1 then
            direction = {x = 0, y = 1}
        elseif love.keyboard.isDown("left") and direction.x ~= 1 then
            direction = {x = -1, y = 0}
        elseif love.keyboard.isDown("right") and direction.x ~= -1 then
            direction = {x = 1, y = 0}
        end


        local newHead = {
            x = (snake[1].x + direction.x) % gridWidth,
            y = (snake[1].y + direction.y) % gridHeight
        }
        
        for i, segment in ipairs(snake) do
            if i > 1 then
                if newHead.x == segment.x and newHead.y == segment.y then
                    snake = {{x = 3, y = 3}}
                    direction = {x = 1, y = 0}
                    food.x = love.math.random(gridWidth - 1)
                    food.y = love.math.random(gridHeight - 1)
                    score = 0  
                end
            end
        end
        

        table.insert(snake, 1, newHead)

        if newHead.x == food.x and newHead.y == food.y then
            food.x = love.math.random(gridWidth - 1)
            food.y = love.math.random(gridHeight - 1)
            score = score + 1
        else
            table.remove(snake)
        end
    end
end

function love.draw()
    love.graphics.setColor(1, 1, 1)
    for _, segment in ipairs(snake) do
        love.graphics.rectangle("fill", segment.x * gridSize, segment.y * gridSize, gridSize, gridSize)
    end

    love.graphics.setColor(1, 0, 0)
    love.graphics.rectangle("fill", food.x * gridSize, food.y * gridSize, gridSize, gridSize)

    love.graphics.setColor(0, 1, 0)
    scoreFont = love.graphics.newFont('font.ttf', 32)
    love.graphics.setFont(scoreFont)
    love.graphics.print("Score: " .. score, 10, 10)
end
