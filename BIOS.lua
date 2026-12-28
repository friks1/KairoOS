BAS = false

AccessPin = "6767"

Password = "Kairo"

CurrentVersion = "Pre-Alpha 1.0"

ComputerName = os.getComputerLabel()

Date = os.date()

Username = "KairoPlaceholder"

ComputerID = os.getComputerID()

Edition = "Full"

PasswordStatus = "Password"

function ExitSequence()

term.setBackgroundColor(colors.black)

term.clear()

term.setBackgroundColor(colors.black)

term.setTextColor(colors.lightGray)

term.setCursorPos(2,19)

term.write("Please DONT DRAG THE CLICK. IT WILL BUG THE EXIT SEQUENCE")

term.setCursorPos(1,1)

term.write("Closing BIOS")

sleep(1)

term.setBackgroundColor(colors.black)

term.setCursorPos(1,2)

print("Saving Changes")

sleep(2)

term.setBackgroundColor(colors.black)

term.setCursorPos(1,3)

print("Continuing KairoOS")

sleep(2)

end

function AdvTools()

Topbar()

term.setBackgroundColor(colors.white)

term.setCursorPos(25,5)

term.setTextColor(colors.black)

term.write("Advanced Tools")

for Separator = 4,19 do

term.setCursorPos(14,Separator)

term.write("|")

if Separator == 19 then

term.setCursorPos(16,7)

term.write("Change OS")

term.setCursorPos(16,9)

term.write("Search For Corrupted Files")

term.setCursorPos(16,11)

term.write("Format/Reset Files")

term.setCursorPos(16,13)

term.write("Color Pallete Check")

term.setCursorPos(16,15)

term.write("User Recovery Mode")

term.setCursorPos(16,17)

term.write("Crash Logs Viewer")

term.setCursorPos(16,19)

term.write("System Crash Rate Check")

local _,_,x,y = os.pullEvent("mouse_click")

if x >= 16 and x <= 33 and y == 17 then

shell.switchTab("KairoSystem/KairoOS/BIOS/Adv.Tools/CrashViewer.lua")

end

end

end

end

function Settings()

Topbar()

term.setCursorPos(28,5)

term.setBackgroundColor(colors.white)

term.write("Settings")

for Separator = 4,19 do

term.setCursorPos(14,Separator)

term.write("|")

if Separator == 19 then

term.setCursorPos(16,7)

term.write("BIOS at Start: ")

if BAS == false then

term.setTextColor(colors.red)

term.write("OFF")

else

term.setTextColor(colors.green)

term.write("ON")

end

term.setCursorPos(16,9)

term.setTextColor(colors.black)

term.write("Password: ")

if PasswordStatus == "No Password" then

term.setTextColor(colors.orange)

term.write("No Password Gotten")

elseif PasswordStatus == "Password" then

term.setTextColor(colors.purple)

term.write(Password)

elseif PasswordStatus == "MultiAcc Computer" then

term.setTextColor(colors.green)

term.write("No Password gotten Due To")

term.setCursorPos(16,10)

term.write("Multi Accounts Being Found")

end

term.setCursorPos(16,12)

term.setTextColor(colors.black)

term.write("Access To BIOS Pin: ")

term.setTextColor(colors.lightBlue)

term.write(AccessPin)

local _,_,x,y = os.pullEvent("mouse_click")

if x >= 32 and x <= 35 and y == 7 then

if BAS == true then

BAS = false

Settings()

else

BAS = true

Settings()

end

end

end

end

end

function Information()

Topbar()

term.setCursorPos(24,5)

term.setBackgroundColor(colors.white)

term.write("OS Information")

for Separator = 4,19 do

term.setCursorPos(14,Separator)

term.setBackgroundColor(colors.white)

term.write("|")

if Separator == 19 then

term.setCursorPos(16,7)

term.write("KairoOS Version: ")

term.setCursorPos(32,7)

term.setTextColor(colors.purple)

term.write(CurrentVersion)

term.setCursorPos(16,9)

term.setTextColor(colors.black)

term.write("Computer Name: ")

term.setTextColor(colors.red)

if ComputerName == nil then

term.write("No Name")

else

term.write(ComputerName)

end

term.setTextColor(colors.black)

term.setCursorPos(16,11)

term.write("Date: ")

term.setCursorPos(22,11)

term.setTextColor(colors.orange)

term.write(Date)

term.setCursorPos(16,13)

term.setTextColor(colors.black)

term.write("Username: ")

term.setTextColor(colors.blue)

term.write(Username)

term.setCursorPos(16,15)

term.setTextColor(colors.black)

term.write("Computer ID: ")

term.write(ComputerID)

term.setCursorPos(16,17)

term.write("Edition: ")

term.setTextColor(colors.gray)

term.write(Edition)

end

end

end

function BIOSHandler()

parallel.waitForAny(BIOS, Clicks)

end

function Clicks()

while true do

local _,_,x,y = os.pullEvent("mouse_click")

if x >= 1 and x <= 12 and y >= 5 and y <= 7 then

Information()

elseif x >= 1 and x <= 12 and y >= 9 and y <= 11 then

Settings()

elseif x >= 1 and x <= 12 and y >= 13 and y <= 15 then

AdvTools()

elseif x >= 1 and x <= 12 and y >= 17 and y <= 19 then

ExitSequence()

end

end

end

function BIOS()

while true do

local _,_,x,y = os.pullEvent("mouse_drag")

if x >= 1 and x <= 12 and y >= 5 and y <= 7 then

for B1P = 5,7 do

term.setBackgroundColor(colors.lightBlue)

term.setCursorPos(1,B1P)

term.write("           ")

if B1P == 7 then

term.setTextColor(colors.black)

term.setCursorPos(1,6)

term.write("Information")

end

end

else

for B1UP = 5,7 do

term.setBackgroundColor(colors.lightGray)

term.setCursorPos(1,B1UP)

term.write("           ")

if B1UP == 7 then

term.setTextColor(colors.black)

term.setCursorPos(1,6)

term.write("Information")

if x >= 1 and x <= 12 and y >= 9 and y <= 11 then

for B2P = 9,11 do

term.setBackgroundColor(colors.lightBlue)

term.setCursorPos(1,B2P)

term.write("           ")

if B2P == 11 then

term.setTextColor(colors.black)

term.setCursorPos(2,10)

term.write("Settings")

end

end

else

for B2UP = 9,11 do

term.setBackgroundColor(colors.lightGray)

term.setCursorPos(1,B2UP)

term.write("           ")

if B2UP == 11 then

term.setTextColor(colors.black)

term.setCursorPos(2,10)

term.write("Settings")

if x >= 1 and x <= 12 and y >= 13 and y <= 15 then

for B3P = 13,15 do

term.setBackgroundColor(colors.lightBlue)

term.setCursorPos(1,B3P)

term.write("           ")

if B3P == 15 then

term.setTextColor(colors.black)

term.setCursorPos(2,14)

term.write("Adv.Tools")

end

end

else

for B3UP = 13,15 do

term.setBackgroundColor(colors.lightGray)

term.setCursorPos(1,B3UP)

term.write("           ")

if B3UP == 15 then

term.setTextColor(colors.black)

term.setCursorPos(2,14)

term.write("Adv.Tools")

if x >= 1 and x <= 12 and y >= 17 and y <= 19 then

for B4P = 17,19 do

term.setBackgroundColor(colors.lightBlue)

term.setCursorPos(1,B4P)

term.write("           ")

if B4P == 19 then

term.setTextColor(colors.black)

term.setCursorPos(2,18)

term.write("Exit BIOS")

end

end

else

for B4UP = 17,19 do

term.setBackgroundColor(colors.lightGray)

term.setCursorPos(1,B4UP)

term.write("           ")


if B4UP == 19 then

term.setTextColor(colors.black)

term.setCursorPos(2,18)

term.write("Exit BIOS")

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

end

function GUI()

for Selectionbar = 4,19 do

term.setBackgroundColor(colors.gray)

term.setCursorPos(1,Selectionbar)

term.write("            ")

if Selectionbar == 19 then

for B1 = 5,7 do

term.setBackgroundColor(colors.lightGray)

term.setCursorPos(1,B1)

term.write("           ")

if B1 == 7 then

for B2 = 9,11 do

term.setCursorPos(1,B2)

term.write("           ")

if B2 == 11 then

for B3 = 13,15 do

term.setCursorPos(1,B3)

term.write("           ")

if B3 == 15 then

for B4 = 17,19 do

term.setCursorPos(1,B4)

term.write("           ")

if B4 == 19 then

term.setCursorPos(1,6)

term.write("Information")

term.setCursorPos(2,10)

term.write("Settings")

term.setCursorPos(2,14)

term.write("Adv.Tools")

term.setCursorPos(2,18)

term.write("Exit BIOS")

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

function Icon()

term.clear()

for I = 1,3 do

term.setCursorPos(1,I)

term.setBackgroundColor(colors.purple)

print("      ")

if I == 3 then

term.setTextColor(colors.black)

term.setCursorPos(1,2)

print("Kairo")

end

end

end

function Topbar()

term.setBackgroundColor(colors.white)

term.clear()

Icon()

for Top = 1,3 do

term.setBackgroundColor(colors.lightGray)

term.setCursorPos(7,Top)

print("                                             ")

if Top == 3 then

term.setTextColor(colors.black)

term.setCursorPos(8,2)

term.write("KairoOS User BIOS Interface")

GUI()

end

end

end

Topbar()

BIOSHandler()
