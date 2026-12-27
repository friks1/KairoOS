function ReadPrompts()

term.setBackgroundColor(colors.black)

term.setTextColor(colors.white)

term.setCursorPos(1,2)

History = {}

while true do

term.write(">")

Prompt = read(nil, History)

if Prompt ~= "" then

table.insert(History, Prompt)

end

if Prompt == "/h" then

    local RawHistory = textutils.serialise(History)

    print(RawHistory)

end    

if Prompt == "/s" then

os.shutdown()

end

if Prompt == "/r" then

os.reboot()

end

if Prompt == "/bsod" then

shell.run("KairoSystem/KairoOS/Security_Procedures/Blue_Screen_Of_Death")

end

if Prompt == "/help" then

print("/s = Shutdown")
print("/r = Reboot")
print("/bsod = Forced BSOD")
print("/creds = Shows Credits")
print("/clrT = Clears Temp Folder")
print("/tC <color> = Changes CMD text color")
print("/tC help = Shows Available Colors")
print("/terminate = Terminates KairoCMD")
print("/recovery = Opens KairoRecovery")
print("/DwnM = Activates Download Mode")
print("/ls = Shows What Files Are In The System")
print("/run = Runs The Selected File")
print("/del = Deletes The Selected File")
print("/h = Shows Commands History")

end

if Prompt == "/run" then
    
    term.write("Path:> ")

    local Path = read()

    if Path ~= "" then

    local exists = fs.exists(Path)

    if not exists then

    printError("Cant Run Non Existent Files Nor Directories")

    elseif exists then

    shell.run(Path)

    end
end

end

if Prompt == "/del" then
    
    term.write("Path:> ")

    local Path = read()

    if Path ~= "" then
        
    local exists = fs.exists(Path)

    if exists then
        
    fs.delete(Path)
    
    else

    printError("Not An Available Path")
    
    end

end

end

if Prompt == "/ls" then

term.write("Path:> ")

local Path = read()

if Path == "" then

    local DEFAULT = fs.list("KairoSystem")

    local RawList = textutils.serialise(DEFAULT)

    print(RawList)

elseif Path ~= "" then

    local exists = fs.exists(Path)

if exists then

    local Search = fs.list(Path)

    local RawSearch = textutils.serialise(Search)

    print(RawSearch)

elseif Path == "KairoOS" then

    print("Main Folder Is KairoSystem, Not KairoOS")

elseif not exists then

    printError("Not An Available Path")

end

end

end

if Prompt == "/creds" then

print("KairoOS")
print("Made By KairoSandbox")

end

if Prompt == "/clrT" then

local TExists = fs.exists("KairoSystem/KairoOS/Temp")

if TExists == true then

fs.delete("KairoSystem/KairoOS/Temp")
fs.makeDir("KairoSystem/KairoOS/Temp")
print("Temp Folder Cleared")

else

print("Temp Folder Not Found")

end

end

if Prompt == "/tC green" then

term.setTextColor(colors.green)

elseif Prompt == "/tC blue" then

term.setTextColor(colors.blue)

elseif Prompt == "/tC red" then

term.setTextColor(colors.red)

elseif Prompt == "/tC purple" then

term.setTextColor(colors.purple)

elseif Prompt == "/tC orange" then

term.setTextColor(colors.orange)

elseif Prompt == "/tC pink" then

term.setTextColor(colors.pink)

elseif Prompt == "/tC yellow" then

term.setTextColor(colors.yellow)

elseif Prompt == "/tC white" then

term.setTextColor(colors.white)

elseif Prompt == "/tC help" then

print("Colors Available: red,blue,green,purple,orange,pink,yellow,white")

end

if Prompt == "/terminate" then

print("Terminating KairoCMD...")

sleep(1)

break

end

if Prompt == "/recovery" then

print("Initializing KairoRecovery")

term.write("Searching.")

sleep(0.2)

term.write(".")

sleep(0.2)

term.write(".")

sleep(0.2)

print("")

print("KairoRecovery Found")

shell.run("KairoSystem/KairoOS/SystemFiles/KairoRecovery")

break

end

if Prompt == "/DwnM" then

print("Still Placeholder")

end
end
end

function GUI()

term.setBackgroundColor(colors.black)

term.clear()

for topbar = 1,51 do

term.setBackgroundColor(colors.white)

term.setCursorPos(topbar,1)

term.write(" ")

if topbar == 51 then

term.setCursorPos(1,1)

term.setTextColor(colors.black)

term.write("KairoCMD V1.0")

ReadPrompts()

end

end

end

GUI()
