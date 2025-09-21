; 20201004 amend position to mouse location

F12::

CoordMode, mouse, Screen ; Coordinates are relative to the desktop (entire screen).
MouseGetPos, xpos_1, ypos_1, id_1, control_1

;~================================================================= row box one

new_y := ypos_1 - 30

guiNum := 1
    
Gui, %guiNum%:Color, 000000, black
Gui, %guiNum%: Margin , 0, 0
Gui, %guiNum%: font,s10 wbold, Arial
Gui, %guiNum%: Add, ComboBox, x3 y3 w70 +center, L_1||L_2|L_3|N|N_:|S|S_1|S_2|VS|New_X|New|New_1|New_2|
Gui, %guiNum%: font,s13 wbold, Arial
Gui, %guiNum%: Add, Edit, x80 y3 w50 h25 cAqua +center, 
Gui, %guiNum%: -Caption
Gui, %guiNum%: +AlwaysOnTop
Gui, %guiNum%: Show, x%xpos_1% y%new_y% w135 h30, %guiNum%

new_y := ypos_1 - 60
guiNum := 2
    
Gui, %guiNum%:Color, 000000, black
Gui, %guiNum%: Margin , 0, 0
Gui, %guiNum%: font,s10 wbold, Arial
Gui, %guiNum%: Add, ComboBox, x3 y3 w70 +center, L_1||L_2|L_3|N|N_:|S|S_1|S_2|VS|New_X|New|New_1|New_2|
Gui, %guiNum%: font,s13 wbold, Arial
Gui, %guiNum%: Add, Edit, x80 y3 w50 h25 cAqua +center, 
Gui, %guiNum%: -Caption
Gui, %guiNum%: +AlwaysOnTop
Gui, %guiNum%: Show, x%xpos_1% y%new_y% w135 h30, %guiNum%

; Gui, %guiNum%:Color, ffff00
; Gui, %guiNum%: Margin , 0, 0
; Gui, %guiNum%: font,s10 wbold, Arial
; Gui, %guiNum%: Add, ComboBox, x3 y3 w50 +center, 1||2|3|4|5|6|7|8|9|10|11|12|12|14|
; Gui, %guiNum%: Add, ComboBox, x3 y30 w50 +center, L1||L2|L3|N|S|S1|S2|VS|New_x|New|New_1|New_2|
; Gui, %guiNum%: -Caption
; Gui, %guiNum%: +AlwaysOnTop
; Gui, %guiNum%: Show, x%xpos_1% y%new_y% w55 h57, %guiNum%

return

;XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
;XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX
;XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX

RButton::Send,{Click,Right}
RButton & LButton::
;!LButton::

CoordMode, Mouse  ; Switch to screen/absolute coordinates.
MouseGetPos, EWD_MouseStartX, EWD_MouseStartY, EWD_MouseWin
WinGetPos, EWD_OriginalPosX, EWD_OriginalPosY,,, ahk_id %EWD_MouseWin%
WinGet, EWD_WinState, MinMax, ahk_id %EWD_MouseWin% 
if EWD_WinState = 0  ; Only if the window isn't maximized 
    SetTimer, EWD_WatchMouse, 10 ; Track the mouse as the user drags it.
return

EWD_WatchMouse:
GetKeyState, EWD_LButtonState, LButton, P
if EWD_LButtonState = U  ; Button has been released, so drag is complete.
{
    SetTimer, EWD_WatchMouse, off
    return
}
GetKeyState, EWD_EscapeState, Escape, P
if EWD_EscapeState = D  ; Escape has been pressed, so drag is Destroyled.
{
    SetTimer, EWD_WatchMouse, off
    WinMove, ahk_id %EWD_MouseWin%,, %EWD_OriginalPosX%, %EWD_OriginalPosY%
    return
}
; Otherwise, reposition the window to match the change in mouse coordinates
; caused by the user having dragged the mouse:
CoordMode, Mouse
MouseGetPos, EWD_MouseX, EWD_MouseY
WinGetPos, EWD_WinX, EWD_WinY,,, ahk_id %EWD_MouseWin%
SetWinDelay, -1   ; Makes the below move faster/smoother.
WinMove, ahk_id %EWD_MouseWin%,, EWD_WinX + EWD_MouseX - EWD_MouseStartX, EWD_WinY + EWD_MouseY - EWD_MouseStartY
EWD_MouseStartX := EWD_MouseX  ; Update for the next timer-call to this subroutine.
EWD_MouseStartY := EWD_MouseY
return


