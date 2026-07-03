-- AoC day 1, 2015

--opens file
local filename = "15day1.txt"
local fileopen = io.open(filename, "r")

--reads file and stores it in "fileopen"
local fileread = fileopen:read("*all")

--closes file
fileopen:close()

--sets up floor variable count
local floor = 0 --tracks current floor
local inscount = 0 --tracks the amount of instructions so far
local basementcount = 0 --tracks inscount at the time when floor -1 is reached
local basementflag = false --locks basementcount when the count has been reached already

--maps instructions
local ins = {
  ["("] = "going up",
  [")"] = "going down"
}

--iterates through the instructions str character by character
for char in string.gmatch(fileread, ".") do
  inscount = inscount + 1 --increments inscount per instruction processed
  print("current instruction: ", ins[char] ) -- displays current instruction
  
  --floor logic
  if char == "(" then
    floor = floor + 1
  elseif char == ")" then
    floor = floor - 1
  end
  
  --tracks the first time basement is reached
  if floor == -1 and basementflag == false then
    basementflag = true --locks when it has been run once
    basementcount = inscount
  end
end

--outputs required information
print ("current floor: ", floor)
print ("first entered basement at: ", basementcount)
