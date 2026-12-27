function UpdateAsker()

term.setCursorPos(25,9)

term.setTextColor(colors.yellow)

term.write("!")

term.setBackgroundColor(colors.blue)

end

function CheckUpdates()

NeedOfUpdate = fs.open("KairoSystem/Kairos/RSIS/latest_version.txt","r")

NeedOfUpdate.readAll()
NeedOfUpdate.close()

CurrentVersion = fs.open("KairoSystem/KairoOS/StartUp/version.txt","r")

CurrentVersion.readAll()
CurrentVersion.close()

if CurrentVersion == NeedOfUpdate then

shell.run("KairoSystem/KairoOS/Startup/LoadingScreen.lua")

else

UpdateAsker()

end

end

CheckUpdates()
