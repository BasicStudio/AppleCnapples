function love.load()

    current_screen = "game"

    background_image = {
        file = love.graphics.newImage("background.png"),
        x = 0,
        y = 0,
        width = 800,
        height = 600
    }

    apple = {
        file = love.graphics.newImage("apple.png"),
        starting_scale = 0.05,
        current_scale = 1,
        final_scale = 1,
        x = 0,
        y = 0
    }

    apple.current_scale = apple.starting_scale
    apple.scaling_speed = apple.current_scale + 0.05
    mainFont = love.graphics.newFont("Linden Hill.otf", 30)


    man = {
        x = 400, 
        y = 240,

        idle = love.graphics.newImage("man.png"),
        rotation = 0,
        status = "idle",

        water = {
            animation = love.graphics.newImage("man_water.png"),
            func = (function()
                apple.current_scale = apple.scaling_speed
            end)
        },

        pray = {
            animation = love.graphics.newImage("man_pray.png"),
            func = (function()
                apple.current_scale = apple.scaling_speed
            end)
        },

        fight = {
            animation = love.graphics.newImage("man_fight.png"),
            func = (function()
                apple.current_scale = apple.scaling_speed
            end)
        },

        dance = {
            animation = love.graphics.newImage("man.png"),
            func = (function()
                apple.current_scale = apple.scaling_speed
            end)
        }
    }

    man.current_animation = man.idle


    health = {
        status = {
            --1 = 100%
            max = 1,
            current = 1,
            min = 0,

            bar = {
                maxWidth = 540,
                x = 0,
                y = 50,
                width = 540,
                height = 25
            }
        }
    }

    water = {
        button = { 
            infill = 'line',
            x = 45,
            y = 540,
            width = 160,
            height = 40,
            font = love.graphics.newFont("Linden Hill.otf", 30),
            fontColor = {1, 1, 1},
            text = "WATER",
            textIndent = 25,
            reaction = man.water.animation,
            func = man.water.func
        }
    }

    pray = {
        button = { 
            infill = 'line',
            x = 225,
            y = 540,
            width = 160,
            height = 40,
            font = love.graphics.newFont("Linden Hill.otf", 30),
            fontColor = {1, 1, 1},
            text = "PRAY",
            textIndent = 40,
            reaction = man.pray.animation,
            func = man.pray.func
        }
    }

    fight = {
        button = { 
            infill = 'line',
            x = 405,
            y = 540,
            width = 160,
            height = 40,
            font = love.graphics.newFont("Linden Hill.otf", 30),
            fontColor = {1, 1, 1},
            text = "FIGHT",
            textIndent = 35,
            reaction = man.fight.animation,
            func = man.fight.func
        }
    }

    dance = {
        button = { 
            infill = 'line',
            x = 585,
            y = 540,
            width = 160,
            height = 40,
            font = love.graphics.newFont("Linden Hill.otf", 30),
            fontColor = {1, 1, 1},
            text = "DANCE",
            textIndent = 25,
            reaction = man.dance.animation,
            func = man.dance.func
        }
    }

    list_of_buttons = {
        water.button,
        pray.button,
        fight.button,
        dance.button
    }
end

function love.update()
    --updates the scaling speed with the current scaling
    apple.scaling_speed = apple.current_scale + 0.05

    --Constantly updating button varliables
    for i = 1, #list_of_buttons do 
        list_of_buttons[i].content = {list_of_buttons[i].fontColor, list_of_buttons[i].text}
        list_of_buttons[i].innerText = love.graphics.newText(list_of_buttons[i].font, list_of_buttons[i].content)
    end

--[[     --Increases Size Manually
    if love.keyboard.isDown('w') and apple.current_scale < 1 then
        apple.current_scale = apple.current_scale + 0.05
    end

    --Decreases Size Manually
    if love.keyboard.isDown('s') and apple.current_scale > 0 then
        apple.current_scale = apple.current_scale - 0.05
    end

    --Increases Health Manually
    if love.keyboard.isDown('d') and health.status.current < 1 then
        health.status.current = health.status.current + 0.05
    end

    --Decreases Health Manually
    if love.keyboard.isDown('a') and health.status.current > 0 then
        health.status.current = health.status.current - 0.05
    end ]]

    --Updates the x and y coords
    apple.x = ((apple.file:getWidth()-(apple.file:getWidth()*apple.current_scale))/2+apple.current_scale)
    apple.y = ((apple.file:getHeight()-(apple.file:getHeight()*apple.current_scale))/2+apple.current_scale)

    health.status.bar.x = ((health.status.bar.maxWidth-(health.status.bar.maxWidth*health.status.current))/2+health.status.current)+130

    checkMouseCollision()
end

function love.draw()

    --Draws Background
    love.graphics.draw(background_image.file, background_image.x, background_image.y)

    --Draws the game screen
    if current_screen == "game" then
        --apple
        love.graphics.draw(apple.file, apple.x, apple.y, 0, apple.current_scale, apple.current_scale)

        --man
        love.graphics.draw(man.current_animation, man.x, man.y, 0, .25, .25)

        --health bar
        love.graphics.rectangle("fill", health.status.bar.x, health.status.bar.y, health.status.bar.width*health.status.current, health.status.bar.height)
        
        --buttons
        for i = 1, #list_of_buttons do
            love.graphics.rectangle(list_of_buttons[i].infill, list_of_buttons[i].x, list_of_buttons[i].y, list_of_buttons[i].width, list_of_buttons[i].height)
            love.graphics.draw(list_of_buttons[i].innerText, list_of_buttons[i].x+list_of_buttons[i].textIndent, list_of_buttons[i].y+10, 0)
        end 
    end

end


function love.mousepressed(x, y, button, istouch)
    if button == 1 then
        for i = 1, #list_of_buttons do
            if list_of_buttons[i].infill == "fill" then 
                man.current_animation = list_of_buttons[i].reaction
                list_of_buttons[i].func()
            end
        end
    end
end

function checkMouseCollision()
    local mouseX = love.mouse.getX()
    local mouseY = love.mouse.getY()

    for i = 1, #list_of_buttons do 
        if mouseX >= list_of_buttons[i].x and mouseX <= list_of_buttons[i].x+list_of_buttons[i].width and mouseY >= list_of_buttons[i].y and mouseY <= list_of_buttons[i].y+list_of_buttons[i].height then
            list_of_buttons[i].infill = 'fill'
            list_of_buttons[i].fontColor = {0, 0, 0}
        else 
            list_of_buttons[i].infill = 'line'
            list_of_buttons[i].fontColor = {1, 1, 1}
        end
    end
end