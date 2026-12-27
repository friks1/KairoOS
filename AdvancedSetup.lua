function ClicksMain()

while true do

local _,_,x,y = os.pullEvent("mouse_click")

end

end

function Buttons()

term.setTextColor(colors.black)

for B1 = 7,11 do

term.setBackgroundColor(colors.lightBlue)

term.setCursorPos(2,B1)

term.write("        ")

if B1 == 11 then

term.setCursorPos(4,9)

term.write("CMD")

term.setCursorPos(10,7)

term.setBackgroundColor(colors.cyan)

term.write("KairoCMD")

term.setBackgroundColor(colors.lightBlue)

for B2 = 13,17 do

term.setCursorPos(2,B2)

term.write("        ")

if B2 == 17 then

for B3 = 7,11 do

term.setCursorPos(22,B3)

term.write("        ")

if B3 == 11 then

for B4 = 13,17 do

term.setCursorPos(22,B4)

term.write("        ")

if B4 == 17 then

for B5 = 7,11 do

term.setCursorPos(43,B5)

term.write("        ")

if B5 == 11 then

for B6 = 13,17 do

term.setCursorPos(43,B6)

term.write("        ")

if B6 == 17 then

ClicksMain()

end

end

end

end

end

end

end

end

end

end

end

end

end

function UI()

term.setCursorPos(23,2)

term.write("KairoOS")

term.setCursorPos(2,4)

term.write("Advanced Setup")

term.setCursorPos(2,5)

term.setTextColor(colors.gray)

term.write("Choose An Option")

Buttons()

end

function Background()

term.setBackgroundColor(colors.cyan)

term.clear()

UI()

end

Background()
