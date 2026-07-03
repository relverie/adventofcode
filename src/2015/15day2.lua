-- AoC day 2, 2015
--opens file
local filename = "15day2.txt"
local fileopen = io.open(filename, "r")

local surarea = 0
local smallest = 0
local curarea = 0
local totalarea = 0

local distaround = 0
local bowribbon = 0
local curribbon = 0
local totalribbon = 0

--iterates through the instruction list, line by line
for line in io.lines(filename) do
  print ("current box: ", line)
  
  local l, w, h = string.match(line, "(%d+)x(%d+)x(%d+)")
  local l, w, h = tonumber(l), tonumber(w), tonumber(h)
  
  --calculate areas needed
  surarea = 2*l*w + 2*w*h + 2*h*l
  print("wrapping paper needed for current box: ", surarea, "sqft")
  smallest = math.min(l*w, w*h, l*h)
  print("extra wrapping paper needed for current box: ", smallest, "sqft")
  curarea = surarea + smallest
  print("total wrapping paper needed for current box: ", curarea, "sqft")
  totalarea = totalarea + curarea
  print("total wrapping paper needed: ", totalarea, "sqft")
  
  --calculate ribbon needed
  distaround = (l + w + h - math.max(l ,w ,h)) * 2
  print("wrap-around ribbon needed for current box: ", distaround, "ft")
  bowribbon = l*w*h
  print("bow ribbon needed for current box: ", bowribbon, "ft")
  curribbon = bowribbon + distaround
  print("total ribbon needed for current box: ", bowribbon, "ft")
  totalribbon = totalribbon + curribbon
  print("total ribbon needed: ", totalribbon, "ft")
end  

--closes file
fileopen:close()

print ("Final: Total Wrapping Paper needed: ", totalarea, "sqft")
print ("Final: Total Ribbon needed: ", totalribbon, "ft")