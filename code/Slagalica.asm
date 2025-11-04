; --------------Skocko---------------- -

; Projekat iz Racunarske elektronike napisan koristeci Irvine32.inc biblioteku
; Studenti: Aleksandar Milosevic 658 / 2017 i Jelena Milovanovic 395 / 2018
; Slagalica.asm - Glavni asemblerski fajl
; Uputstvo za koriscenje kalkulatora:
; Odabir simbola : pritiskom na tastere "i" ili "k" se vrsi izbor trenutnog simbola
; Kretanje u vrsti : pritiskom na tastere "j" ili "l" se vrsi kretanje po koloni
; Potvrda unosa: pritiskom na taster "e", korisnik potvrdjuje svoj dotadasnji unos (unos se prihvata tek kad je korisnik odabrao sva 4 simbola u kombinaciji)
; Ispis konacne poruke: kada korisnik pogodi kombinaciju, ili ne uspe u 6 pokusaja da pogodi, ispisuje se konacna poruka gde se korisnik obavestava
; o svom uspehu i koja je bilo dobitna kombinacija
; Ponovni unos: nakon sto se ispise konacna poruka o krajnjem rezultatu, pritiskom na bilo koji od tastera korisnik moze ponovo da igra igru

INCLUDE Irvine32.inc


;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------
;----------------------------CONSTANTS FOR TABLE DRAWING-------------------------------
;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------
; ------------ - Define the grid------------------ 
; table lines cursor points position (uses for drawing)
lineTop = 4				
lineLeft = 0			
lineHorizontal1 = 8		
lineHorizontal2 = 12	
lineHorizontal3 = 16	
lineHorizontal4 = 20	
lineHorizontal5 = 24	
lineBottom = 28			
lineRight = 40			
lineVertical1 = 10	
lineVertical2 = 20
lineVertical3 = 30

; ------------------Define the table size------------------ -
xmin = 0		; left edge
xmax = 41		; right edge
ymin = 0		; top
ymax = 29		; bottom

; ----------------Corners position-------------- -

; ---------------- - Corners------------------------
x11 = 0
y11 = 4
x15 = 40
y15 = 4
x71 = 0
y71 = 28
x75 = 40
y75 = 28

; ------------------ - Side corners----------------------
x12 = 10
y12 = 4
x13 = 20
y13 = 4
x14 = 30
y14 = 4

x21 = 0
y21 = 8
x25 = 40
y25 = 8

x31 = 0
y31 = 12
x35 = 40
y35 = 12

x41 = 0
y41 = 16
x45 = 40
y45 = 16

x51 = 0
y51 = 20
x55 = 40
y55 = 20

x61 = 0
y61 = 24
x65 = 40
y65 = 24

x72 = 10
y72 = 28
x73 = 20
y73 = 28
x74 = 30
y74 = 28

; -------------- - Central corners------------------
x22 = 10
y22 = 8
x23 = 20
y23 = 8
x24 = 30
y24 = 8

x32 = 10
y32 = 12
x33 = 20
y33 = 12
x34 = 30
y34 = 12

x42 = 10
y42 = 16
x43 = 20
y43 = 16
x44 = 30
y44 = 16

x52 = 10
y52 = 20
x53 = 20
y53 = 20
x54 = 30
y54 = 20

x62 = 10
y62 = 24
x63 = 20
y63 = 24
x64 = 30
y64 = 24



;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------
;------------------------------CONSTANTS FOR TITLE PRINTING----------------------------
;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------
; ------------------ - Char position------------------ -
; first combination positions
startPosX = 1	
startPosY = 6

; first result position of correct characters on correct place
resultFULLx = 49
result1FULLy = 6

; first result position of correct characters but on wrong place
resultHALFx = 63
result1HALFy = 6

; ------------------Title position------------------ 
; cursor position for end title printing
titleENDx = 15
titleENDy = 30


;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------
;---------------------------------PROGRAM VARIABLES------------------------------------
;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------

.data		
userButton byte ?				; variable for storing pressed buton ASCII code
incrementX byte 10				; increment/decrement on x coordinate for printing next/previous symbol
incrementY byte 4				; increment/decrement on y coordinate for printing next/previous symbol

cursorX byte 1					; variable that is used to move cursor by x coordinate when printing is happening
cursorY byte 6					; variable that is used to move cursor by y coordinate when printing is happening

cursorYmin byte 6				; minimum value for cursorY when is printing symbols in the table
cursorYmax byte 26				; maximum value for cursorY when is printing symbols in the table

cursorXpos1 byte 1				; x position of cursor for printing first symbol in combination
cursorXpos2 byte 11				; x position of cursor for printing second symbol in combination
cursorXpos3 byte 21				; x position of cursor for printing 3rd symbol in combination
cursorXpos4 byte 31				; x position of cursor for printing 4th symbol in combination

totallyFound byte 00h			; totally found symbols
fullFound byte 00h				; symbols found but on the right place
halfFound byte 00h				; symbols found but not on right place

uNUMs byte 00h					; number of user input of symbol SKOCKO
uNUMz byte 00h					; number of user input of symbol ZVEZDA
uNUMp byte 00h					; number of user input of symbol PIK
uNUMt byte 00h					; number of user input of symbol TREF
uNUMh byte 00h					; number of user input of symbol HERC
uNUMk byte 00h					; number of user input of symbol KARO

wNUMs byte 00h					; symbol SKOCKO number in winning combination
wNUMz byte 00h					; symbol ZVEZDA number in winning combination
wNUMp byte 00h					; symbol PIK number in winning combination
wNUMt byte 00h					; symbol TREF number in winning combination
wNUMh byte 00h					; symbol HERC number in winning combination
wNUMk byte 00h					; symbol KARO number in winning combination

fNUMs byte 00h					; number of symbol SKOCKO found by user
fNUMz byte 00h					; number of symbol ZVEZDA found by user
fNUMp byte 00h					; number of symbol PIK found by user
fNUMt byte 00h					; number of symbol TREF found by user
fNUMh byte 00h					; number of symbol HERC found by user
fNUMk byte 00h					; number of symbol KARO found by user


;------------------------------------Title definitions------------------------------------
title1 byte "          *** Igra Skocko ***                 Pogodak        Pogodak", 0
title2 byte "  znak se bira na tastere 'i' ili 'k'         na mestu   ali ne na mestu", 0
title3 byte "po kolonama se krece na tastere 'j' ili 'l'", 0
title4 byte "kombinacija se potvrdjuje na taster 'e'", 0
titleTRYAGAIN byte "Probaj ponovo?", 0
titleWIN byte "POGODILI STE", 0
titleWinningComb byte "Dobitna kombinacija je bila: ", 0
titlePressButtonNewGame byte "Pritisnite dugme da biste igrali ponovo", 0
cleanEndTitle byte "                                                      ", 0

;----------------------------------Important variables------------------------------------
winningComb byte 0, 0, 0, 0				; variable that stores winning combination
winCombGeneratedCNT byte 00h			; counter for generating winning combination
charEmpty byte ' ', 0					
buttonUp byte 'i', 0					; uses to compare ASCII code of pressed button
buttonLeft byte 'j', 0					; uses to compare ASCII code of pressed button
buttonDown byte 'k', 0					; uses to compare ASCII code of pressed button
buttonRight byte 'l', 0					; uses to compare ASCII code of pressed button
buttonEnter byte 'e', 0					; uses to compare ASCII code of pressed button
currentColoumn byte 00h					; uses for counting current coloumn of symbol choosing
userComb byte 0, 0, 0, 0				; uses for combination check on event "pressed enter button"
currentSymbol byte 00h					; uses for printing choosed simbol at position of current coloumn
symbolSkocko byte "Skocko", 0			; uses to print choosed symbol
symbolZvezda byte "Zvezda", 0			; uses to print choosed symbol
symbolPik byte "Pik", 0					; uses to print choosed symbol
symbolTref byte "Tref", 0				; uses to print choosed symbol
symbolHerc byte "Herc", 0				; uses to print choosed symbol
symbolKaro byte "Karo", 0				; uses to print choosed symbol
symbolEmpty byte "       ", 0			; uses to clear symbols from table



;--------------------------------------------------------------------------------------
;**************************************************************************************
;--------------------------------------------------------------------------------------
;**************************************************************************************
;------------------------------------PROGRAM CODE--------------------------------------
;**************************************************************************************
;--------------------------------------------------------------------------------------
;**************************************************************************************
;--------------------------------------------------------------------------------------

.code		;Code of program starts here

main PROC

; PROGRAM STARTS HERE
; --------------------------------------------------------------

;-----------------------Color of the background-----------------
mov eax, white + (blue * 16)
call SetTextColor
call Clrscr

; ---- - ---------------Hides the cursor-------------------------
.data
cursorInfo CONSOLE_CURSOR_INFO <>
outHandle  DWORD ?
.code
INVOKE GetStdHandle, STD_OUTPUT_HANDLE
mov  outHandle, eax
INVOKE GetConsoleCursorInfo, outHandle, ADDR cursorInfo
mov  cursorInfo.bVisible, 0
INVOKE SetConsoleCursorInfo, outHandle, ADDR cursorInfo
; -------------------------------------------------------------- -



;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------
;-----------------------------------DRAWING TABLE--------------------------------------
;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------


; ------Draw the Vertical Line 1----------------------------------------
; from(0, 0) --to (0, 24)

mov  dl, lineLeft
mov  dh, lineTop
mov  ecx, lineBottom - lineTop + 1
mov  al, 0BAh

DrawLineV1 :
call Gotoxy
call WriteChar
inc  dh
loop DrawLineV1
; ------------------------------------------------------------ -

; ------Draw the Vertical Line 2 ----------------------------------------
; from(7, 0) --to(7, 24)

mov  dl, lineVertical1
mov  dh, lineTop
mov  ecx, lineBottom - lineTop + 1
mov  al, 0BAh

DrawLineV2 :
call Gotoxy
call WriteChar
inc  dh
loop DrawLineV2
; ------------------------------------------------------------ -

; ------Draw the Vertical Line 3 ----------------------------------------
; from(14, 0) --to(14, 24)

mov  dl, lineVertical2
mov  dh, lineTop
mov  ecx, lineBottom - lineTop + 1
mov  al, 0BAh

DrawLineV3 :
call Gotoxy
call WriteChar
inc  dh
loop DrawLineV3
; ------------------------------------------------------------ -

; ------Draw the Vertical Line 4 ----------------------------------------
; from(21, 0) --to(21, 24)

mov  dl, lineVertical3
mov  dh, lineTop
mov  ecx, lineBottom - lineTop + 1
mov  al, 0BAh

DrawLineV4 :
call Gotoxy
call WriteChar
inc  dh
loop DrawLineV4
; ------------------------------------------------------------ -

; ------Draw the Vertical Line 5 ----------------------------------------
; from(28, 0) --to(28, 24)

mov  dl, lineRight
mov  dh, lineTop
mov  ecx, lineBottom - lineTop + 1
mov  al, 0BAh

DrawLineV5 :
call Gotoxy
call WriteChar
inc  dh
loop DrawLineV5
; ------------------------------------------------------------ -


; ------Draw the Horizontal Line 1 ----------------------------------------
; from(0, 0) --to(28, 0)

mov  dh, lineTop
mov  dl, lineLeft
mov  ecx, lineRight - lineLeft + 1
mov  al, 0CDh

DrawLineH1 :
call Gotoxy
call WriteChar
inc  dl
loop DrawLineH1
; ------------------------------------------------------------ -

; ------Draw the Horizontal Line 2 ----------------------------------------
; from(0, 4) --to(28, 4)

mov  dh, lineHorizontal1
mov  dl, lineLeft
mov  ecx, lineRight - lineLeft + 1
mov  al, 0CDh

DrawLineH2 :
call Gotoxy
call WriteChar
inc  dl
loop DrawLineH2
; ------------------------------------------------------------ -

; ------Draw the Horizontal Line 3 ----------------------------------------
; from(0, 8) --to(28, 8)

mov  dh, lineHorizontal2
mov  dl, lineLeft
mov  ecx, lineRight - lineLeft + 1
mov  al, 0CDh

DrawLineH3 :
call Gotoxy
call WriteChar
inc  dl
loop DrawLineH3
; ------------------------------------------------------------ -

; ------Draw the Horizontal Line 4 ----------------------------------------
; from(0, 12) --to(28, 12)

mov  dh, lineHorizontal3
mov  dl, lineLeft
mov  ecx, lineRight - lineLeft + 1
mov  al, 0CDh

DrawLineH4 :
call Gotoxy
call WriteChar
inc  dl
loop DrawLineH4
; ------------------------------------------------------------ -

; ------Draw the Horizontal Line 5 ----------------------------------------
; from(0, 16) --to(28, 16)

mov  dh, lineHorizontal4
mov  dl, lineLeft
mov  ecx, lineRight - lineLeft + 1
mov  al, 0CDh

DrawLineH5 :
call Gotoxy
call WriteChar
inc  dl
loop DrawLineH5
; ------------------------------------------------------------ -

; ------Draw the Horizontal Line 6 ----------------------------------------
; from(0, 20) --to(28, 20)

mov  dh, lineHorizontal5
mov  dl, lineLeft
mov  ecx, lineRight - lineLeft + 1
mov  al, 0CDh

DrawLineH6 :
call Gotoxy
call WriteChar
inc  dl
loop DrawLineH6
; ------------------------------------------------------------ -

; ------Draw the Horizontal Line 7 ----------------------------------------
; from(0, 24) --to(28, 24)

mov  dh, lineBottom
mov  dl, lineLeft
mov  ecx, lineRight - lineLeft + 1
mov  al, 0CDh

DrawLineH7 :
call Gotoxy
call WriteChar
inc  dl
loop DrawLineH7
; ------------------------------------------------------------ -

; ------Draw corners----------------------------------------
mov al, 0C9h
mov dl, x11
mov dh, y11

call Gotoxy
call WriteChar

mov al, 0BBh
mov dl, x15
mov dh, y15

call Gotoxy
call WriteChar

mov al, 0BCh
mov dl, x75
mov dh, y75

call Gotoxy
call WriteChar

mov al, 0C8h
mov dl, x71
mov dh, y71

call Gotoxy
call WriteChar
; ------------------------------------------

; ------Draw right curve----------------------------------------
mov al, 0CCh
mov dl, x21
mov dh, y21

call Gotoxy
call WriteChar

mov dl, x31
mov dh, y31

call Gotoxy
call WriteChar

mov dl, x41
mov dh, y41

call Gotoxy
call WriteChar

mov dl, x51
mov dh, y51

call Gotoxy
call WriteChar

mov dl, x61
mov dh, y61

call Gotoxy
call WriteChar
; ------------------------------------------

; ------Draw left curve----------------------------------------
mov al, 0B9h
mov dl, x25
mov dh, y25

call Gotoxy
call WriteChar

mov dl, x35
mov dh, y35

call Gotoxy
call WriteChar

mov dl, x45
mov dh, y45

call Gotoxy
call WriteChar

mov dl, x55
mov dh, y55

call Gotoxy
call WriteChar

mov dl, x65
mov dh, y65

call Gotoxy
call WriteChar
; ------------------------------------------

; ------Draw down curve----------------------------------------
mov al, 0CBh
mov dl, x12
mov dh, y12

call Gotoxy
call WriteChar

mov dl, x13
mov dh, y13

call Gotoxy
call WriteChar

mov dl, x14
mov dh, y14

call Gotoxy
call WriteChar
; ------------------------------------------

; ------Draw up curve----------------------------------------
mov al, 0CAh
mov dl, x72
mov dh, y72

call Gotoxy
call WriteChar

mov dl, x73
mov dh, y73

call Gotoxy
call WriteChar

mov dl, x74
mov dh, y74

call Gotoxy
call WriteChar
; ------------------------------------------

; ------Draw center----------------------------------------
mov al, 0CEh

mov dl, x22
mov dh, y22

call Gotoxy
call WriteChar

mov dl, x23
mov dh, y23

call Gotoxy
call WriteChar

mov dl, x24
mov dh, y24

call Gotoxy
call WriteChar

mov dl, x32
mov dh, y32

call Gotoxy
call WriteChar

mov dl, x33
mov dh, y33

call Gotoxy
call WriteChar

mov dl, x34
mov dh, y34

call Gotoxy
call WriteChar

mov dl, x42
mov dh, y42

call Gotoxy
call WriteChar

mov dl, x43
mov dh, y43

call Gotoxy
call WriteChar

mov dl, x44
mov dh, y44

call Gotoxy
call WriteChar

mov dl, x52
mov dh, y52

call Gotoxy
call WriteChar

mov dl, x53
mov dh, y53

call Gotoxy
call WriteChar

mov dl, x54
mov dh, y54

call Gotoxy
call WriteChar

mov dl, x62
mov dh, y62

call Gotoxy
call WriteChar

mov dl, x63
mov dh, y63

call Gotoxy
call WriteChar

mov dl, x64
mov dh, y64

call Gotoxy
call WriteChar


;--------------------PRINT Title------------
mov dl, 0
mov dh, 0
call Gotoxy

mov edx, offset title1
call writestring

mov dl, 0
mov dh, 1
call Gotoxy

mov edx, offset title2
call writestring

mov dl, 0
mov dh, 2
call Gotoxy

mov edx, offset title3
call writestring

mov dl, 0
mov dh, 3
call Gotoxy

mov edx, offset title4
call writestring
jmp newCombination

; -------------------Drawing ends here-----------------------


;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------
;----------------------------------GAME LOGIC (SOFTWARE)-------------------------------
;--------------------------------------------------------------------------------------
;--------------------------------------------------------------------------------------

;--------------------------------------------------------------------------------------
;-------------------------------Generating winning combination-------------------------------
;--------------------------------------------------------------------------------------


genWinComb:
	mov ecx, 0
	call Randomize					; generating random number	
	call Random32
	and al, 07h
	cmp al, 7
	jz  winCombGenOverflow
	cmp al, 0
	jz  winCombGenUnderflow
	mov cl, winCombGeneratedCNT
	mov winningComb[ecx], al
	inc winCombGeneratedCNT
	jmp skipWinCombGenerating
winCombGenOverflow:
	mov cl, winCombGeneratedCNT
	mov winningComb[ecx], 6
	inc winCombGeneratedCNT
	jmp skipWinCombGenerating
winCombGenUnderflow:
	mov cl, winCombGeneratedCNT
	mov winningComb[ecx], 1
	inc winCombGeneratedCNT
	jmp skipWinCombGenerating



;--------------------------------------------------------------------------------------
;-------------------------------Start of new combination-------------------------------
;--------------------------------------------------------------------------------------

newCombination:
;cursor positioning for new combination
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy

	mov al, 02ah
	call WriteChar

	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	



;--------------------------------------------------------------------------------------
;------------------------------------Button decoder------------------------------------
;--------------------------------------------------------------------------------------



readNextButton:

	cmp winCombGeneratedCNT, 4
	jnz genWinComb

skipWinCombGenerating:
	mov eax, 0
	mov ecx, 0
	;reading user input
	mov edx, offset userButton		; prepare userButton for storing
	call readchar					; read button pressed by user 
	mov userButton, al				; store ASCII code of pressed button in userButton variable
	
	mov al, charEmpty
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy

	mov al, userButton
	cmp al, buttonRight
	jz buttonRightEvent
	cmp al, buttonLeft
	jz buttonLeftEvent
	cmp al, buttonUp
	jz buttonUpEvent
	cmp al, buttonDown
	jz buttonDownEvent
	cmp al, buttonEnter
	jz buttonEnterEvent
	jmp readNextButton




;--------------------------------------------------------------------------------------
;----------------------------Button Right Event Processing-----------------------------
;--------------------------------------------------------------------------------------



buttonRightEvent:
	;clear star sign
	mov dl, cursorX					; prepare cursor x coordinate
	mov dh, cursorY					; prepare cursor y coordinate
	sub dh, 1
	mov al, charEmpty
	call Gotoxy
	call WriteChar

	mov al, cursorX
	cmp al, cursorXpos4		; check if cursor is at most at right that it can be
	jz coloumnOverflow				; if it is => go to overcount him to left side corner
	mov al, incrementX
	add cursorX, al			; if it's not => just increment it
	jmp moveCursorRight
coloumnOverflow:
	mov al, cursorXpos1
	mov cursorX, al		; restore cursor X to it's minimum value

moveCursorRight:					; cursor moving process
	;write new star sign
	mov dl, cursorX					; prepare cursor x coordinate
	mov dh, cursorY					; prepare cursor y coordinate
	sub dh, 1
	mov al, 02ah
	call Gotoxy
	call WriteChar

	mov dl, cursorX					; prepare cursor x coordinate
	mov dh, cursorY					; prepare cursor y coordinate
	call Gotoxy						; move cursor to desired position of character
	jmp readNextButton			; jump back to check new input (maybe playar want again to move cursor)





;--------------------------------------------------------------------------------------
;----------------------------Button Left Event Processing------------------------------
;--------------------------------------------------------------------------------------



buttonLeftEvent:
	;clear star sign
	mov dl, cursorX					; prepare cursor x coordinate
	mov dh, cursorY					; prepare cursor y coordinate
	sub dh, 1
	mov al, charEmpty
	call Gotoxy
	call WriteChar

	mov al, cursorX
	cmp al, cursorXpos1
	jz coloumnUnderflow
	mov al, incrementX
	sub cursorX, al
	jmp moveCursorLeft
coloumnUnderflow:
	mov al, cursorXpos4
	mov cursorX, al

moveCursorLeft:
	;write new star sign
	mov dl, cursorX					; prepare cursor x coordinate
	mov dh, cursorY					; prepare cursor y coordinate
	sub dh, 1
	mov al, 02ah
	call Gotoxy
	call WriteChar

	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton





;--------------------------------------------------------------------------------------
;----------------------------Button Up Event Processing--------------------------------
;--------------------------------------------------------------------------------------



buttonUpEvent:
	mov al, cursorX
	cmp al, cursorXpos1
	jz  decSymbol1
	cmp al, cursorXpos2
	jz  decSymbol2
	cmp al, cursorXpos3
	jz  decSymbol3
	cmp al, cursorXpos4
	jz  decSymbol4

decSymbol1:
	cmp userComb[0], 0
	jz underflowSymbol1
	dec userComb[0]
	jmp printSymbol1

decSymbol2:
	cmp userComb[1], 0
	jz underflowSymbol2
	dec userComb[1]
	jmp printSymbol2

decSymbol3:
	cmp userComb[2], 0
	jz underflowSymbol3
	dec userComb[2]
	jmp printSymbol3

decSymbol4:
	cmp userComb[3], 0
	jz underflowSymbol4
	dec userComb[3]
	jmp printSymbol4

underflowSymbol1:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov userComb[0], 6
	mov edx, offset symbolKaro
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

underflowSymbol2:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov userComb[1], 6
	mov edx, offset symbolKaro
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

underflowSymbol3:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov userComb[2], 6
	mov edx, offset symbolKaro
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

underflowSymbol4:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov userComb[3], 6
	mov edx, offset symbolKaro
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton




;--------------------------------------------------------------------------------------
;----------------------------Button Down Event Processing------------------------------
;--------------------------------------------------------------------------------------



buttonDownEvent:
	mov al, cursorX
	cmp al, cursorXpos1
	jz  incSymbol1
	cmp al, cursorXpos2
	jz  incSymbol2
	cmp al, cursorXpos3
	jz  incSymbol3
	cmp al, cursorXpos4
	jz  incSymbol4

incSymbol1:
	cmp userComb[0], 6
	jz rstSymbol1
	inc userComb[0]
	jmp printSymbol1

incSymbol2:
	cmp userComb[1], 6
	jz rstSymbol2
	inc userComb[1]
	jmp printSymbol2

incSymbol3:
	cmp userComb[2], 6
	jz rstSymbol3
	inc userComb[2]
	jmp printSymbol3

incSymbol4:
	cmp userComb[3], 6
	jz rstSymbol4
	inc userComb[3]
	jmp printSymbol4

rstSymbol1:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov userComb[0], 0
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

rstSymbol2:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov userComb[1], 0
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

rstSymbol3:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov userComb[2], 0
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

rstSymbol4:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov userComb[3], 0
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton





;--------------------------------------------------------------------------------------
;------------------------Symbols printing (decoding which one)-------------------------
;--------------------------------------------------------------------------------------



printSymbol1:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	cmp userComb[0], 0
	jz printEmpty
	cmp userComb[0], 1
	jz printSkocko
	cmp userComb[0], 2
	jz printZvezda
	cmp userComb[0], 3
	jz printPik
	cmp userComb[0], 4
	jz printTref
	cmp userComb[0], 5
	jz printHerc
	cmp userComb[0], 6
	jz printKaro


printSymbol2:
	cmp userComb[1], 0
	jz printEmpty
	cmp userComb[1], 1
	jz printSkocko
	cmp userComb[1], 2
	jz printZvezda
	cmp userComb[1], 3
	jz printPik
	cmp userComb[1], 4
	jz printTref
	cmp userComb[1], 5
	jz printHerc
	cmp userComb[1], 6
	jz printKaro

printSymbol3:
	cmp userComb[2], 0
	jz printEmpty
	cmp userComb[2], 1
	jz printSkocko
	cmp userComb[2], 2
	jz printZvezda
	cmp userComb[2], 3
	jz printPik
	cmp userComb[2], 4
	jz printTref
	cmp userComb[2], 5
	jz printHerc
	cmp userComb[2], 6
	jz printKaro

printSymbol4:
	cmp userComb[3], 0
	jz printEmpty
	cmp userComb[3], 1
	jz printSkocko
	cmp userComb[3], 2
	jz printZvezda
	cmp userComb[3], 3
	jz printPik
	cmp userComb[3], 4
	jz printTref
	cmp userComb[3], 5
	jz printHerc
	cmp userComb[3], 6
	jz printKaro





;--------------------------------------------------------------------------------------
;----------------Symbols printing ("phisical" process of printing them)----------------
;--------------------------------------------------------------------------------------




printEmpty:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

printSkocko:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolSkocko
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

printZvezda:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolZvezda
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

printPik:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolPik
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

printTref:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolTref
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

printHerc:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolHerc
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton

printKaro:
	mov al, 02ah
	mov dl, cursorX
	mov dh, cursorY
	sub dh, 1
	call Gotoxy
	call WriteChar
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolKaro
	call writestring
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	jmp readNextButton



;--------------------------------------------------------------------------------------
;------------------------------Check user's combination--------------------------------
;--------------------------------------------------------------------------------------


buttonEnterEvent:
	mov al, userButton
	cmp al, buttonEnter
	cmp userComb[0], 0
	jz readNextButton
	cmp userComb[1], 0
	jz readNextButton
	cmp userComb[2], 0
	jz readNextButton
	cmp userComb[3], 0
	jz readNextButton

	jmp countFullFound



;--------------------------------------------------------------------------------------
;-------------------Count correct symbols on correct position--------------------------
;--------------------------------------------------------------------------------------


countFullFound:
	mov al, winningComb[0]
	cmp al, userComb[0]
	jnz checkSecondSymbol
	inc fullFound
checkSecondSymbol:
	mov al, winningComb[1]
	cmp al, userComb[1]
	jnz checkThirdSymbol
	inc fullFound
checkThirdSymbol:
	mov al, winningComb[2]
	cmp al, userComb[2]
	jnz checkFourthSymbol
	inc fullFound
checkFourthSymbol:
	mov al, winningComb[3]
	cmp al, userComb[3]
	jnz countWS
	inc fullFound




;--------------------------------------------------------------------------------------
;-----------------------Count winning combination symbols------------------------------
;--------------------------------------------------------------------------------------



countWS:
	mov ecx, 0
CWloop:							; counting winning symbols loop
	cmp ecx, 4
	jz countUS
	cmp winningComb[ecx], 1
	jz CWs
	cmp winningComb[ecx], 2
	jz CWz
	cmp winningComb[ecx], 3
	jz CWp
	cmp winningComb[ecx], 4
	jz CWt
	cmp winningComb[ecx], 5
	jz CWh
	cmp winningComb[ecx], 6
	jz CWk	

CWs:
	inc wNUMs
	inc ecx
	jmp CWloop
CWz:
	inc wNUMz
	inc ecx
	jmp CWloop
CWp:
	inc wNUMp
	inc ecx
	jmp CWloop
CWt:
	inc wNUMt
	inc ecx
	jmp CWloop
CWh:
	inc wNUMh
	inc ecx
	jmp CWloop
CWk:
	inc wNUMk
	inc ecx
	jmp CWloop





;--------------------------------------------------------------------------------------
;-----------------------Count user combination symbols---------------------------------
;--------------------------------------------------------------------------------------



countUS:
	mov ecx, 0
CUloop:							; counting user symbols loop
	cmp ecx, 4
	jz calculateResult
	cmp userComb[ecx], 1
	jz CUs
	cmp userComb[ecx], 2
	jz CUz
	cmp userComb[ecx], 3
	jz CUp
	cmp userComb[ecx], 4
	jz CUt
	cmp userComb[ecx], 5
	jz CUh
	cmp userComb[ecx], 6
	jz CUk	

CUs:
	inc uNUMs
	inc ecx
	jmp CUloop
CUz:
	inc uNUMz
	inc ecx
	jmp CUloop
CUp:
	inc uNUMp
	inc ecx
	jmp CUloop
CUt:
	inc uNUMt
	inc ecx
	jmp CUloop
CUh:
	inc uNUMh
	inc ecx
	jmp CUloop
CUk:
	inc uNUMk
	inc ecx
	jmp CUloop





;--------------------------------------------------------------------------------------
;--------Calculate tottaly guessed symbols (on right place + on wrong place)-----------
;--------------------------------------------------------------------------------------




calculateResult:
	mov ah, 0
fNUMsCNT:					; skocko
	mov al, wNUMs
	sub al, uNUMs
	js  fNUMsNeg
	mov al, uNUMs
	mov fNUMs, al
	jmp fNUMzCNT
fNUMsNeg:
	mov al, wNUMs
	mov fNUMs, al

fNUMzCNT:					; zvezda
	mov al, wNUMz
	sub al, uNUMz
	js  fNUMzNeg
	mov al, uNUMz
	mov fNUMz, al
	jmp fNUMpCNT
fNUMzNeg:
	mov al, wNUMz
	mov fNUMz, al

fNUMpCNT:					; pik
	mov al, wNUMp
	sub al, uNUMp
	js  fNUMpNeg
	mov al, uNUMp
	mov fNUMp, al
	jmp fNUMtCNT
fNUMpNeg:
	mov al, wNUMp
	mov fNUMp, al

fNUMtCNT:					; tref
	mov al, wNUMt
	sub al, uNUMt
	js  fNUMtNeg
	mov al, uNUMt
	mov fNUMt, al
	jmp fNUMhCNT
fNUMtNeg:
	mov al, wNUMt
	mov fNUMt, al

fNUMhCNT:					; herc
	mov al, wNUMh
	sub al, uNUMh
	js  fNUMhNeg
	mov al, uNUMh
	mov fNUMh, al
	jmp fNUMkCNT
fNUMhNeg:
	mov al, wNUMh
	mov fNUMh, al

fNUMkCNT:					; karo
	mov al, wNUMk
	sub al, uNUMk
	js  fNUMkNeg
	mov al, uNUMk
	mov fNUMk, al
	jmp calcHALFfound
fNUMkNeg:
	mov al, wNUMk
	mov fNUMk, al





;--------------------------------------------------------------------------------------
;---------------------Calculate guessed symbols on wrong place-------------------------
;--------------------------------------------------------------------------------------




calcHALFfound:
	mov ax, 0
	mov totallyFound, 0

	mov al, fNUMs
	add al, fNUMz
	add al, fNUMp
	add al, fNUMt
	add al, fNUMh
	add al, fNUMk
	mov totallyFound, al

	mov halfFound, 0
	mov ax, 0 
	mov al, totallyFound
	sub al, fullFound
	mov halfFound, al
	jmp printFullResult





;--------------------------------------------------------------------------------------
;-------------------Print result of fully correct symbols------------------------------
;--------------------------------------------------------------------------------------



printFullResult:

	cmp fullFound, 0
	jz printFull0
	cmp fullFound, 1
	jz printFull1
	cmp fullFound, 2
	jz printFull2
	cmp fullFound, 3
	jz printFull3
	cmp fullFound, 4
	jz printFull4

printFull0:
	mov al, 030h
	mov dl, resultFULLx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp printHalfResult

printFull1:
	mov al, 031h
	mov dl, resultFULLx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp printHalfResult

printFull2:
	mov al, 032h
	mov dl, resultFULLx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp printHalfResult

printFull3:
	mov al, 033h
	mov dl, resultFULLx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp printHalfResult

printFull4:
	mov al, 034h
	mov dl, resultFULLx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp  printHalfResult






;--------------------------------------------------------------------------------------
;-------------------Print result of half correct symbols-------------------------------
;--------------------------------------------------------------------------------------




printHalfResult:

	cmp halfFound, 0
	jz printHalf0
	cmp halfFound, 1
	jz printHalf1
	cmp halfFound, 2
	jz printHalf2
	cmp halfFound, 3
	jz printHalf3
	cmp halfFound, 4
	jz printHalf4

printHalf0:
	mov al, 030h
	mov dl, resultHALFx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp resetVariables

printHalf1:
	mov al, 031h
	mov dl, resultHALFx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp resetVariables

printHalf2:
	mov al, 032h
	mov dl, resultHALFx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp resetVariables

printHalf3:
	mov al, 033h
	mov dl, resultHALFx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp resetVariables

printHalf4:
	mov al, 034h
	mov dl, resultHALFx
	mov dh, cursorY

	call Gotoxy
	call WriteChar
	jmp  resetVariables


;--------------------------------------------------------------------------------------
;-------------------End of i-th combination--------------------------------------------
;--------------------------------------------------------------------------------------

resetVariables:
	mov wNUMs, 0		; skocko symbol cleaning variables
	mov uNUMs, 0
	mov fNUMs, 0
	mov wNUMz, 0		; zvezda symbol cleaning variables
	mov uNUMz, 0
	mov fNUMz, 0
	mov wNUMp, 0		; pik symbol cleaning variables
	mov uNUMp, 0
	mov fNUMp, 0
	mov wNUMt, 0		; tref symbol cleaning variables
	mov uNUMt, 0
	mov fNUMt, 0
	mov wNUMh, 0		; herc symbol cleaning variables
	mov uNUMh, 0
	mov fNUMh, 0
	mov wNUMk, 0		; karo symbol cleaning variables
	mov uNUMk, 0
	mov fNUMk, 0

	mov userComb[0], 0
	mov userComb[1], 0
	mov userComb[2], 0
	mov userComb[3], 0

	mov al, cursorXpos1
	mov cursorX, al
	mov al, incrementY
	add cursorY, al
	cmp cursorY, 30
	jz  printENDmessage		
	cmp fullFound, 4
	jz printENDmessage

	mov fullFound, 0
	mov halfFound, 0
	mov totallyFound, 0

	jmp newCombination





;--------------------------------------------------------------------------------------
;-------------------PRINT MESSAGE OF WIN/TRYAGAIN--------------------------------------
;--------------------------------------------------------------------------------------



printENDmessage:	
	mov dl, titleENDx
	mov dh, titleENDy
	call Gotoxy
	cmp fullFound, 4
	jz	printWIN

printTRYAGAIN:
	mov edx, offset titleTRYAGAIN
	call writestring
	mov fullFound, 0
	mov halfFound, 0
	mov totallyFound, 0
	jmp printCorrectComb

printWIN:
	mov edx, offset titleWIN
	call writestring
	mov fullFound, 0
	mov halfFound, 0
	mov totallyFound, 0
	jmp printCorrectComb

printCorrectComb:
	mov dl, StartPosX
	mov dh, titleENDy
	add dh, 2
	call Gotoxy
	mov edx, offset titleWinningComb
	call writestring
	mov ecx, 0

	mov dl, StartPosX
	add dl, 20
	mov cursorX, dl
	mov dh, titleENDy
	add dh, 2
	add cursorX, cl
	mov dl, cursorX
	call Gotoxy
loopWinCombPrint:
	cmp ecx, 4
	jz waitAnyEndingButton
	mov dh, titleENDy
	add dh, 2
	add cursorX, 10
	mov dl, cursorX
	call Gotoxy
	cmp winningComb[ecx], 1
	jz printWinSkocko
	cmp winningComb[ecx], 2
	jz printWinZvezda
	cmp winningComb[ecx], 3
	jz printWinPik
	cmp winningComb[ecx], 4
	jz printWinTref
	cmp winningComb[ecx], 5
	jz printWinHerc
	cmp winningComb[ecx], 6
	jz printWinKaro
	
printWinSkocko:
	inc ecx
	mov	edx, offset SymbolSkocko
	call writestring
	jmp loopWinCombPrint

printWinZvezda:
	inc ecx
	mov	edx, offset SymbolZvezda
	call writestring
	jmp loopWinCombPrint

printWinPik:
	inc ecx
	mov	edx, offset SymbolPik
	call writestring
	jmp loopWinCombPrint

printWinTref:
	inc ecx
	mov	edx, offset SymbolTref
	call writestring
	jmp loopWinCombPrint

printWinHerc:
	inc ecx
	mov	edx, offset SymbolHerc
	call writestring
	jmp loopWinCombPrint

printWinKaro:
	inc ecx
	mov	edx, offset SymbolKaro
	call writestring
	jmp loopWinCombPrint


waitAnyEndingButton:
	mov dl, StartPosX
	mov dh, titleENDy
	add dh, 4
	call Gotoxy
	mov	edx, offset titlePressButtonNewGame
	call writestring
	call readchar				; read new game sign
	jmp cleanTable

	
	

	
;--------------------------------------------------------------------------------------
;--------------------Initialization for new game---------------------------------------
;--------------------------------------------------------------------------------------

	
	
	
cleanTable:	
	mov al, cursorXpos1
	mov cursorX, al
	mov al, result1FULLy
	mov cursorY, al
cleanLoop:
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring

	mov al, cursorX
	add al, incrementX
	mov cursorX, al
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring

	mov al, cursorX
	add al, incrementX
	mov cursorX, al
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring

	mov al, cursorX
	add al, incrementX
	mov cursorX, al
	mov dl, cursorX
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring

	mov dl, resultFULLx
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring


	mov dl, resultHALFx
	mov dh, cursorY
	call Gotoxy
	mov edx, offset symbolEmpty
	call writestring

	mov al, cursorXpos1
	mov cursorX, al
	
	mov al, incrementY
	add cursorY, al

	cmp cursorY, 30
	jnz cleanLoop
	
	;clean end title
	mov dl, titleENDx
	mov dh, titleENDy
	call Gotoxy
	mov edx, offset cleanEndTitle
	call writestring

	;clean winning comb
	mov dl, startPosX
	mov dh, titleENDy
	add dh, 2
	call Gotoxy
	mov edx, offset cleanEndTitle
	call writestring
	call writestring
	
	;clean winning comb
	mov dl, startPosX
	mov dh, titleENDy
	add dh, 4
	call Gotoxy
	mov edx, offset cleanEndTitle
	call writestring
	call writestring

	mov al, cursorXpos1
	mov cursorX, al 
	mov al, startPosY
	mov cursorY, al 
	mov winCombGeneratedCNT, 0
	jmp newCombination

; ---------------------------------------------------- -

;--------------------------------------------------------------------------------------
;-----------Program end (but should never came under this line)------------------------
;--------------------------------------------------------------------------------------
stop :
	exit
main endp
end main








