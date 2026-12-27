Dirs = "KairoSystem/KairoOS/Apps/"

function DrawFolder()

term.setCursorPos(2,2)

term.setBackgroundColor(colors.yellow)

print("      ")

term.setCursorPos(2,3)

print("      ")

term.setCursorPos(2,4)

print("      ")

term.setCursorPos(3,3)

term.setTextColor(colors.black)

print("  A")

term.setCursorPos(3,5)

term.setBackgroundColor(colors.purple)

term.write("Apps")

end

function DesktopUI()

-- Kairo Icon--

term.setTextColor(colors.orange)

term.setBackgroundColor(colors.gray)

term.setCursorPos(1,19)

term.write("Kairo")

--Apps--

DrawFolder()

end

function Time()

--Time Of Minecraft Day--

while true do

term.setBackgroundColor(colors.gray)

term.setTextColor(colors.white)

term.setCursorPos(46,19)

local time = textutils.formatTime(os.time(),true)

term.write(time)

sleep(1)

end

end

function Clicks()

--Click--

while true do

local _,_,x,y = os.pullEvent("mouse_click")

if x >= 2 and x <= 8 and y >= 2 and y <= 4 then

shell.run(Dirs.."Apps_Folder.lua")

break

end

end

end

function Background()

term.setBackgroundColor(colors.purple)

term.clear()

term.setBackgroundColor(colors.gray)

for bottom = 1,51 do

term.setBackgroundColor(colors.gray)

term.setCursorPos(bottom,19)

term.write(" ")

end

end

Background()

sleep(0.1)

DesktopUI()

parallel.waitForAny(Time, Clicks)
