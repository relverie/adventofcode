-- AoC day 1, 2015

--opens file
local filename = "15day1.txt"
local fileopen = io.open(filename, "r")

--reads file and stores it in "fileopen"
local fileread = fileopen:read("*all")

--closes file
fileopen:close()

--sets up floor variable count
local floor = 0
local inscount = 0
local basementcount = 0
local basementflag = false

--maps instructions
local ins = {
  ["("] = "going up",
  [")"] = "going down"
}

--iterates through the instructions
for char in string.gmatch(fileread, ".") do
  inscount = inscount + 1
  print("current instruction: ", ins[char] )
  if char == "(" then
    floor = floor + 1
  elseif char == ")" then
    floor = floor - 1
  end
  if floor == -1 and basementflag == false then
    basementflag = true
    basementcount = inscount
  end
end

--output
print ("current floor: ", floor)
print ("first entered basement at: ", basementcount)
