function PopUp()

term.setBackgroundColor(colors.purple)

term.clear()

term.setBackgroundColor(colors.white)

for Warning = 6,13 do

term.setCursorPos(14,Warning)

term.write("                        ")

if Warning == 13 then

term.setTextColor(colors.black)

term.setCursorPos(14,6)

term.write("KairoOS Warning")

term.setCursorPos(14,8)

term.write("This File Is Using")

term.setCursorPos(14,9)

term.setTextColor(colors.red)

term.write("fs.delete")

term.setCursorPos(14,10)

term.setTextColor(colors.black)

term.write("This Could be Harmful")

local KeyInput = os.pullEvent("key")

if KeyInput == "enter" then

shell.run("virus.lua")

else

shell.run("KairoSystem/KairoOS/Main_Files/Desktop.exe")

end

end

end

end

function CheckFile()

local SearchFile = "virus.lua"

local Objective = "fs.delete"

local ReadedFile = fs.open("virus.lua","r")

local fileContent = ReadedFile.readAll()
ReadedFile.close()

local Found = string.find(fileContent,Objective,1,true)

if Found ~= nil then

PopUp()

end

end

CheckFile()
