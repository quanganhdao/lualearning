local function Log (x)
		  print (x)
end
Log("main1.lua loaded")
local dict2 = {
	["frieza"]= {power=120, planet="namek"},
	["cell"]= {power=110, planet="earth"},
	["buu"]= {power=130, planet="unknown"}
}
for k,v in pairs (dict2) do
	Log (k.." "..v.power.." "..v.planet)
end

local array = {10,20,30,40,50,5}
table.sort(array, function (a,b) return a>b end)
print(array[1])
---@class
function Animal(name, age, powerLevel)
	return {
		name=name, 
		age=age, 
		powerLevel=powerLevel
}
end
local listAnimals= {}
for i=1,5 do
	local a = Animal("animal"..i, i*2, i*10)
	print (a.name.." "..a.age.." "..a.powerLevel)
	table.insert (listAnimals, a)
end

local Animal = require ("animal")
local dog = Animal:new("Doggo", 3, 50)
dog:MakeSound()
print (dog:GetInfo())
dog.isFrozen = false
print("Is the dog frozen? " .. tostring(dog.isFrozen))