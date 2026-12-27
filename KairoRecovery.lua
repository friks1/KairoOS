function MOptions2()

Background()

term.setTextColor(colors.white)

term.setCursorPos(2,2)

term.write("<-")

term.setCursorPos(20,2)

term.write("KairoRecovery")
    
end

function MOptions1()

Background()

 term.setCursorPos(2,2)

term.setTextColor(colors.white)

term.write("<-")

term.setCursorPos(20,2)

term.write("KairoRecovery")

for B1 = 7,11 do

    term.setCursorPos(2,B1)

    term.setBackgroundColor(colors.lightBlue)

    term.write("        ")

if B1 == 11 then

    for B2 = 13,17 do
       
        term.setCursorPos(2,B2)

        term.write("        ")

        if B2 == 17 then

                        term.setCursorPos(5,9)

                        term.setTextColor(colors.black)
                        
                        term.write("/")

                        term.setCursorPos(6,8)

                        term.write("O")

                        term.setCursorPos(11,8)

                        term.setBackgroundColor(colors.blue)

                        term.write("Search For Components")

                        term.setCursorPos(11,14)

                        term.write("Recover Starter Data")

                        term.setCursorPos(4,15)

                        term.setBackgroundColor(colors.lightBlue)

                        term.write("Data")

                        while true do

                        local _,_,x,y = os.pullEvent("mouse_click")

                        if x >= 2 and x <= 4 and y == 2 then

                            MainMenu()

                        end
                        
                    end

                end

            end

           end

        end

    end

function AutoRepair()

term.setBackgroundColor(colors.black)

term.clear()

for Box = 2,18 do

term.setCursorPos(2,Box)

term.setBackgroundColor(colors.white)

term.write("                                                 ")

if Box == 18 then

Backup = fs.exists("KairoSystem_Backup")

if Backup == true then

term.setCursorPos(3,5)

term.setBackgroundColor(colors.gray)

term.write("                                    ")

term.setBackgroundColor(colors.white)

term.setCursorPos(3,3)

term.write("Scanning OS")

Assets = fs.exists("KairoSystem/KairoOS/Assets")

BIOS = fs.exists("KairoSystem/KairoOS/BIOS")

Config = fs.exists("KairoSystem/KairoOS/Config")

MainFiles = fs.exists("KairoSystem/KairoOS/Main_Files")

RSIT = fs.exists("KairoSystem/Kairos/RSIS")

Security = fs.exists("KairoSystem/KairoOS/Security_Procedures")

Startup = fs.exists("KairoSystem/KairoOS/Startup")

sleep(1)

term.setCursorPos(3,3)

term.write("Searching For Missing Folders         ")

term.setCursorPos(3,5)

term.setBackgroundColor(colors.green)

term.write("      ")

sleep(0.5)

term.write("           ")

term.setBackgroundColor(colors.white)

term.setCursorPos(3,3)

term.write("Recovering Missing Folders        ")

if Assets == false then

fs.copy("KairoSystem_Backup/KairoOS/Assets","KairoSystem/KairoOS/Assets")

end

if BIOS == false then

fs.copy("KairoSystem_Backup/KairoOS/BIOS","KairoSystem/KairoOS/BIOS")

end

if Config == false then

fs.copy("KairoSystem_Backup/KairoOS/Config","KairoSystem/KairoOS/Config")

end

if MainFiles == false then

fs.copy("KairoSystem_Backup/KairoOS/Main_Files","KairoSystem/KairoOS/Main_Files")

end

if RSIT == false then

fs.copy("KairoSystem_Backup/KairoOS/RSIT","KairoSystem/Kairos/RSIS")

end

if Security == false then

fs.copy("KairoSystem_Backup/KairoOS/Security_Procedures","KairoSystem/KairoOS/Security_Procedures")

end

if Startup == false then

fs.copy("KairoSystem_Backup/KairoOS/Startup","KairoSystem/KairoOS/Startup")

end

sleep(5)

term.setCursorPos(3,5)

term.setBackgroundColor(colors.green)

term.write("                                    ")

term.setBackgroundColor(colors.white)

term.setCursorPos(3,3)

term.write("Recovery Succesfull!!!            ")

end

if Backup == false then

term.setCursorPos(3,3)

print("Cannot Repair System Automatically Due To")
print("Missing Backup")

end

end

end

end

function MainMenu()

Background()

term.setCursorPos(20,2)

term.setTextColor(colors.white)

term.write("KairoRecovery")

term.setCursorPos(2,4)

term.write("Choose An Option")

for B1 = 6,10 do

term.setCursorPos(2,B1)

term.setBackgroundColor(colors.lightBlue)

term.write("        ")

if B1 == 10 then

for B2 = 12,16 do

term.setCursorPos(2,B2)

term.write("        ")

if B2 == 16 then

term.setTextColor(colors.black)

term.setCursorPos(4,8)

term.write("More")

term.setCursorPos(4,14)

term.write("Auto")

term.setCursorPos(11,7)

term.setBackgroundColor(colors.blue)

term.write("More Options")

term.setCursorPos(11,13)

term.write("Automatic Repair")

while true do

local _,_,x,y = os.pullEvent("mouse_click")

if x >= 2 and x <= 9 and y >= 6 and y <= 10 then

MOptions1()

break

elseif x >= 2 and x <= 9 and y >= 12 and y <= 16 then

AutoRepair()

break

end

end

end

end

end

end

end

function Welcoming()

Background()

sleep(1.5)

term.setCursorPos(10,9)

textutils.slowWrite("The System Could Not Boot Properly")

sleep(1)

term.setCursorPos(14,15)

textutils.slowWrite("Initializing KairoRecovery",10)

sleep(1)

MainMenu()

end

function Background()

term.setBackgroundColor(colors.blue)

term.clear()

end

Welcoming()
