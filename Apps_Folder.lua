function Topbar()

term.setBackgroundColor(colors.white)

term.clear()

for i = 1,51 do

term.setBackgroundColor(colors.purple)

term.setCursorPos(i,1)

print(" ")

if i == 51 then

term.setCursorPos(49,1)

term.setBackgroundColor(colors.red)

term.write(" X ")

term.setCursorPos(1,1)

term.setTextColor(colors.black)

term.setBackgroundColor(colors.purple)

term.write("Apps")

term.setBackgroundColor(colors.white)

end

end

end

function Apps()

Topbar()

local Apps = fs.list("KairoSystem/KairoOS/Apps/Applications/")

local Name = table.concat(Apps)

term.setCursorPos(2,3)

print(Name)

end

Apps()
