-- Drag-and-drop wrapper for sanitize-ofx.py.
-- Compiled into "Sanitize OFX.app" by the Makefile; the Python script is
-- copied into Contents/Resources/ so the app is self-contained.

on run
	display dialog "Drop QIF or OFX files onto this app to sanitize them.

Each file is written next to the source as <name>.sanitized.<ext>." buttons {"OK"} default button 1 with title "Sanitize OFX"
end run

on open theFiles
	set scriptPath to POSIX path of ((path to me as text) & "Contents:Resources:sanitize-ofx.py")
	set failures to {}
	repeat with f in theFiles
		set filePath to POSIX path of f
		try
			do shell script "/usr/bin/env python3 " & quoted form of scriptPath & " " & quoted form of filePath
		on error errMsg
			set end of failures to filePath & ": " & errMsg
		end try
	end repeat
	if (count of failures) > 0 then
		set AppleScript's text item delimiters to linefeed
		display dialog "Some files could not be sanitized:" & linefeed & linefeed & (failures as text) buttons {"OK"} default button 1 with icon stop with title "Sanitize OFX"
	end if
end open
