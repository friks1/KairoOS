function CheckSecurity()

local Security = fs.exists("KairoSystem/KairoOS/Security_Procedures")

if Security == true then

print("Security Existing")

end

if Security == false then

printError("ERROR_CODE:001. NO_FOUND_SECURITY")

error("")

end

end

CheckSecurity()
