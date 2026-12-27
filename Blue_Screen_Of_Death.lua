function CrashLogsWriter()

KnownFiles()
Errors()


local MainLog = fs.exists(files.main)
local AssetsLog = fs.exists(files.assets)
local KernelLog = fs.exists(files.kernel)
local StartupLog = fs.exists(files.startup)
local BiosLog = fs.exists(files.bios)
local KairoSLog = fs.exists(files.kairoS)
local UBiosLog = fs.exists(files.UBios)

local stopCode = ""
local severity = ""
local shouldLog = true

if MainLog == false then
stopCode = "Main Files Missing"
severity = "Critical"
elseif AssetsLog == false then
stopCode = "Assets Files Missing"
severity = "Grave"
elseif KernelLog == false then
stopCode = "Kernel File Missing"
severity = "Critical"
elseif StartupLog == false then
stopCode = "Startup Files Missing"
severity = "Critical"
elseif BiosLog == false then
stopCode = "System BIOS Missing"
severity = "Critical"
elseif KairoSLog == false then
stopCode = "KairoStarter Missing"
severity = "Varies"
elseif UBiosLog == false then
stopCode = "User BIOS Missing"
severity = "Grave"
else
stopCode = "Unknown Fatal Error"
severity = "Secure"

end

if shouldLog then
local date = os.date("%Y-%m-%d_%H-%M-%S")
local Name = "KairoSystem/KairoOS/CrashLogs/crashlog_" .. date .. ".txt"
local main = fs.open(Name, "w")

main.writeLine("---------------------------")
main.writeLine("     KairoOS Crash Log     ")
main.writeLine("---------------------------")
main.writeLine("")
main.writeLine("KairoOS has Ran Into A Fatal Error")
main.writeLine("")
main.writeLine("Stop Code: " .. stopCode)
main.writeLine("")
main.writeLine("Date Of Crash: " .. date)
main.writeLine("")
main.writeLine("Sorry For The Inconvience!")
main.writeLine("")
main.writeLine("local Severity = " .. severity)

main.close()
end
end

function KnownFiles()

files = {

main = "KairoSystem/KairoOS/Main_Files",

assets = "KairoSystem/KairoOS/Assets",

kernel = "KairoSystem/KairoOS/Main_Files/Kernel.lua",

startup = "KairoSystem/KairoOS/Startup",

bios = "KairoSystem/KairoOS/BIOS/SystemBIOS.lua",

kairoS = "KairoSystem/KairoOS/KairoStarter.lua",

UBios = "KairoSystem/KairoOS/BIOS/BIOS.lua"

}

end

function Errors()

errs = {

main = "KAIRO_MAIN_MISSING",

assets = "KAIRO_ASSETS_MISSING",

unknown = "SYSTEM_FATAL_UNKNOWN_ERROR",

kernelErr = "FATAL_ERROR_ON_KERNEL",

intentional = "SYSTEM_ERROR_DUE_TO_USER",

startup = "KAIRO_STARTUP_FILES_MISSING",

bios = "SYSTEM_BIOS_MISSING",

kairoStarter = "KAIRO_STARTER_MISSING",

Ubios = "USER_BIOS_MISSING",

checkSumFail = "CHECKSUM_MISMATCH_ON_SYSTEM"

}

end

function CheckCrashOrigin()

KnownFiles()

Errors()

MainCrash = fs.exists(files.main)

AssetsCrash = fs.exists(files.assets)

KernelCrash = fs.exists(files.kernel)

StartupCrash = fs.exists(files.startup)

BIOSCrash = fs.exists(files.bios)

KairoStarterCrash = fs.exists(files.kairoS)

UserBIOSCrash = fs.exists(files.UBios)

end

function DisplayError()

CheckCrashOrigin()

term.setCursorPos(2,16)

if MainCrash == false then

term.write("Stop Code: "..errs.main)

elseif AssetsCrash == false then

term.write("Stop Code: "..errs.assets)

elseif KernelCrash == false then

term.write("Stop Code: "..errs.kernelErr)

elseif StartupCrash == false then

term.write("Stop Code: "..errs.startup)

elseif BIOSCrash == false then

term.write("Stop Code: "..errs.bios)

elseif KairoStarterCrash == false then

term.write("Stop Code: "..errs.kairoStarter)

elseif UserBIOSCrash == false then

term.write("Stop Code: "..errs.Ubios)

else

term.write("Stop Code: "..errs.unknown)

end

end

function BSOD()

term.setBackgroundColor(colors.blue)

term.clear()

DisplayError()

term.setCursorPos(22,2)

term.write("KairoOS")

term.setCursorPos(2,7)

term.write("O")

term.setCursorPos(3,8)

term.write("C")

term.setCursorPos(2,9)

term.write("O")

term.setCursorPos(2,11)

term.write("The System has Ran Into A Fatal Error And Needs")

term.setCursorPos(2,12)

term.write("To Restart")

CrashLogsWriter()

local percentage = 0

while percentage <= 100 do

term.setCursorPos(2,14)

print("Rebooting And Fixing the System:"..percentage.."%")
percentage = percentage + 1
sleep(0.2)

if percentage == 100 then

os.reboot()

end

end

end

BSOD()
