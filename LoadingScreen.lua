function LoadingTexts()

texts = {

desktop = "Loading Desktop...",
driver = "Loading Drivers...",
apps = "Loading Apps...",
lockS = "Loading LockScreen...",
data = "Loading Data"

}

end

function LoadingScreen()

Finished = 0

parallel.waitForAny(LoadingTextWriter, LoadingAnim)

while Finished == 0 do

if Finished == 1 then

sleep(2)

shell.run("KairoSystem/KairoOS/Main_Files/Desktop.exe.lua")

end

end

end

function LoadingTextWriter()

LoadingTexts()

while Finished == 0 do

term.setCursorPos(19,11)

term.write("Loading Data")

sleep(2)

term.setCursorPos(19,11)

term.write("Loading Drivers                      ")

sleep(2)

term.setCursorPos(19,11)

term.write("Loading Apps                      ")

sleep(2)

term.setCursorPos(19,11)

term.write("Loading LockScreen              ")

sleep(1)

term.setCursorPos(19,11)

term.write("Loading Desktop              ")

sleep(2.5)

Finished = 1

if Finished == 1 then

sleep(1)

term.clear()

end

end

end

function LoadingAnim()

sleep(1)

while Finished == 0 do

term.setCursorPos(26,14)

term.write(".")

sleep(0.5)

term.clearLine(14)

term.setCursorPos(28,15)

term.write(".")

sleep(0.5)

term.clearLine(15)

term.setCursorPos(26,16)

term.write(".")

sleep(0.5)

term.clearLine(16)

term.setCursorPos(24,15)

term.write(".")

sleep(0.5)

end

end

LoadingScreen()
