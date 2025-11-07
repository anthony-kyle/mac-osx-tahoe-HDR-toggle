-- Toggle Ambience Section Switch in System Settings
-- This script navigates to `targetPane` and toggles the switch `targetOption` in `targetSection` off and on again.
-- Main script
tell application "System Events"
	set targetPane to "com.apple.Displays-Settings.extension"
	set targetSection to "miscellaneousSection"
	set targetOption to "High Dynamic Range"
	
	tell application "System Settings"
		activate
		delay 0.5
		reveal pane id targetPane
		delay 1.5
	end tell
	
	tell process "System Settings"
		-- Start search from window
		set windowElements to UI elements of window 1
		set theCheckbox to my findCheckboxWithLabel(windowElements, targetSection, targetOption)
		
		if theCheckbox is not missing value then
			set currentValue to value of theCheckbox
			if currentValue is 1 then
				click theCheckbox
				display notification "Toggled " & targetOption & " OFF" with title "Option Toggle Script"
			end if
		end if
		
		-- Redo search to locate the element, as toggling HDR off seems to cause the pointer to get lost
		set windowElements to UI elements of window 1
		set theCheckbox to my findCheckboxWithLabel(windowElements, targetSection, targetOption)
		
		if theCheckbox is not missing value then
			set currentValue to value of theCheckbox
			
			if currentValue is 0 then
				click theCheckbox
				display notification "Toggled " & targetOption & " ON" with title "Option Toggle Script"
			end if
		else
			display dialog "Could not find setting:\n\nPane: " & targetPane & "\nSection: " & targetSection & "\nOption: " & targetOption buttons {"OK"} default button 1
		end if
		
	end tell
end tell

tell application "System Settings"
	quit
end tell

-- Recursive function to find checkbox by identifier and nearby label
on findCheckboxWithLabel(elementList, targetID, targetLabel)
	repeat with anElement in elementList
		try
			tell application "System Events"
				set elementRole to role of anElement
				
				-- If this is a group, check if it contains both the checkbox and label
				if elementRole is "AXGroup" then
					set groupChildren to UI elements of anElement
					set hasCheckbox to false
					set hasLabel to false
					set theCheckbox to missing value
					
					repeat with child in groupChildren
						try
							set childRole to role of child
							
							-- Check if this is our checkbox
							if childRole is "AXCheckBox" then
								set idAttr to attribute "AXIdentifier" of child
								set childID to value of idAttr
								if childID is targetID then
									set hasCheckbox to true
									set theCheckbox to child
								end if
							end if
							
							-- Check if this is a static text with our label
							if childRole is "AXStaticText" then
								try
									set textValue to value of child
									if textValue contains targetLabel then
										set hasLabel to true
									end if
								end try
							end if
						end try
					end repeat
					
					-- If we found both in this group, return the checkbox
					if hasCheckbox and hasLabel then
						return theCheckbox
					end if
				end if
			end tell
		end try
		
		-- Recursively search children
		try
			tell application "System Events"
				set childElements to UI elements of anElement
			end tell
			set foundElement to my findCheckboxWithLabel(childElements, targetID, targetLabel)
			if foundElement is not missing value then
				return foundElement
			end if
		end try
	end repeat
	return missing value
end findCheckboxWithLabel
