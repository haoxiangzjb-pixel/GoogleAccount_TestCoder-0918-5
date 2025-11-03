-- Define a basic table that will serve as our class
local Person = {}
Person.__index = Person  -- This allows us to access methods in the Person table

-- Constructor function
function Person:new(name, age)
    local obj = {
        name = name,
        age = age
    }
    setmetatable(obj, self)
    return obj
end

-- Method to get the person's name
function Person:get_name()
    return self.name
end

-- Method to get the person's age
function Person:get_age()
    return self.age
end

-- Method to set the person's age
function Person:set_age(new_age)
    self.age = new_age
end

-- Method to introduce the person
function Person:introduce()
    return "Hello, my name is " .. self.name .. " and I am " .. self.age .. " years old."
end

-- Define the __tostring metamethod
function Person:__tostring()
    return "Person[name: " .. self.name .. ", age: " .. self.age .. "]"
end

-- Define the __add metamethod to add ages of two persons
function Person.__add(p1, p2)
    return p1.age + p2.age
end

-- Define the __eq metamethod to compare two persons
function Person.__eq(p1, p2)
    return p1.name == p2.name and p1.age == p2.age
end

-- Create instances of Person
local person1 = Person:new("Alice", 30)
local person2 = Person:new("Bob", 25)

-- Test the methods
print(person1:introduce())
print(person2:introduce())

print("Person1: " .. tostring(person1))
print("Person2: " .. tostring(person2))

-- Test metamethods
print("Combined age: " .. (person1 + person2))

local person3 = Person:new("Alice", 30)
print("person1 == person3: " .. tostring(person1 == person3))
print("person1 == person2: " .. tostring(person1 == person2))

return Person