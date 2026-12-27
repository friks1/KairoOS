function ImportantFiles()

Important = {}

Important.starter = "KairoSystem/KairoOS/KairoStarter.lua"

end

function CheckImportantFiles()

ImportantFiles()

KairoStarter = fs.exists(Important.starter)

if KairoStarter == true then

shell.openTab("KairoSystem/KairoOS/KairoStarter.lua")

end

if KairoStarter == false then

printError("No Kairo Starter File Found")

end

end

CheckImportantFiles()
