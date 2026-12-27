function Folders()

folding = {}

folding.main = "Main Files Found"

folding.asset = "Assets Found"

end

function NeededFolders()

folders = {}

folders.main = "KairoSystem/KairoOS/Main_Files"

folders.asset = "KairoSystem/KairoOS/Assets"

end

function CheckDirectory()

Folders()

NeededFolders()

Main = fs.exists(folders.main)

Assets = fs.exists(folders.asset)

if Main == true then

print(folding.main)

end

if Assets == true then

print(folding.asset)

end

if Assets == false then

shell.run("KairoSystem/KairoOS/Security_Procedures/Blue_Screen_Of_Death")

end

if Main == false then 

shell.run("KairoSystem/KairoOS/Security_Procedures/Blue_Screen_Of_Death")

end

end

CheckDirectory()
