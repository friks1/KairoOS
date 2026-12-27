function DATA()

file = fs.open("KairoSystem/KairoOS/Config/Starter","r")

if file then

content = file.readAll()
file.close()

end

end

function Background()

term.setBackgroundColor(colors.blue)

term.clear()

end

function GUI()

Background()

DATA()

term.setCursorPos(15,7)

term.write(content.username)

end

GUI()
