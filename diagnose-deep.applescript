-- Flat diagnostic Ñ explores group 1 of sheet 1 of window 1 of System Settings.
-- Make sure Text Replacements sheet is OPEN before running.

on run
	set out to "=== Deep walk: group 1 of sheet 1 of window 1 ===" & return
	tell application "System Events"
		tell process "System Settings"
			-- Level 0: the group inside the sheet
			set g0 to group 1 of sheet 1 of window 1
			set out to out & my describe(g0, "L0")

			-- Level 1: kids of that group
			try
				set kids1 to UI elements of g0
				set out to out & "  L1 children: " & (count of kids1) & return
				repeat with i from 1 to count of kids1
					set k1 to item i of kids1
					set out to out & my describe(k1, "  L1[" & i & "]")
					-- Level 2
					try
						set kids2 to UI elements of k1
						repeat with j from 1 to count of kids2
							set k2 to item j of kids2
							set out to out & my describe(k2, "    L2[" & i & "." & j & "]")
							-- Level 3
							try
								set kids3 to UI elements of k2
								repeat with m from 1 to count of kids3
									set k3 to item m of kids3
									set out to out & my describe(k3, "      L3[" & i & "." & j & "." & m & "]")
									-- Level 4
									try
										set kids4 to UI elements of k3
										repeat with n from 1 to count of kids4
											set k4 to item n of kids4
											set out to out & my describe(k4, "        L4[" & i & "." & j & "." & m & "." & n & "]")
										end repeat
									end try
								end repeat
							end try
						end repeat
					end try
				end repeat
			end try
		end tell
	end tell

	set outPosix to "/Users/andylombardo/Projects/tech-dictionary/ui-diagnosis-deep.txt"
	do shell script "cat > " & quoted form of outPosix & " <<'TECHDICT_EOF'
" & out & "
TECHDICT_EOF"

	return "Wrote " & (count of paragraphs of out) & " lines"
end run

on describe(elem, label)
	set s to label & " "
	try
		set s to s & "[" & ((class of elem) as string) & "]"
	on error
		set s to s & "[?]"
	end try
	try
		set t to title of elem
		if t is not missing value and t is not "" then set s to s & " title='" & t & "'"
	end try
	try
		set d to description of elem
		if d is not missing value and d is not "" then set s to s & " desc='" & d & "'"
	end try
	try
		set v to value of elem
		if v is not missing value and v is not "" then set s to s & " value='" & v & "'"
	end try
	return s & return
end describe
