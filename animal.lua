-- Animal Class
Animal = {}
Animal.__index = Animal

-- Constructor
function Animal:new(name, age, powerLevel)
    local instance = setmetatable({}, Animal)
    instance.name = name or "Unknown"
    instance.age = age or 0
    instance.powerLevel = powerLevel or 0
    return instance
end

-- Method to make sound
function Animal:MakeSound()
    print(self.name .. " makes a sound! Power level: " .. self.powerLevel)
end

-- Optional: Method to display animal info
function Animal:GetInfo()
    return string.format("Name: %s, Age: %d, Power Level: %d", 
                        self.name, self.age, self.powerLevel)
end

return Animal