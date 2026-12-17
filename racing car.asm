INCLUDE Irvine32.inc
SetConsoleOutputCP PROTO :DWORD
.data
strPlayerLabel BYTE "Player: ",0
playerName BYTE 21 DUP(0)
strScore BYTE "Your score is: ",0
score dword 0
scoreFileName BYTE "highscore.txt",0
highScoreText BYTE 4096 DUP(0)
newFileText BYTE 8192 DUP(0)
highScoreName BYTE 21 DUP(0)
highScore DWORD 0
playerBestScore DWORD 0
playerFound BYTE 0
recordName BYTE 21 DUP(0)
recordScore DWORD 0
newRecordScore DWORD 0
fileHandle DWORD ?
fileBytes DWORD 0
outputPtr DWORD ?
lineStart DWORD ?
nextPtr DWORD ?
recordEnd DWORD ?
coinsCollected DWORD 0
totalPenalties DWORD 0
collisionCount DWORD 0
boundaryHitCount DWORD 0
levelNumber BYTE 1
xPos BYTE 60
yPos BYTE 20
laneX BYTE 42
laneY BYTE 0
xCoinPos BYTE 14 DUP(?)
yCoinPos BYTE 14 DUP(?)
coinVisible BYTE 14 DUP(0)
coinDistance DWORD 14 DUP(?)
coinSpawned BYTE 14 DUP(0)
coinCount DWORD 8 
scrollOffset BYTE 0
inputChar BYTE ?
trackY BYTE 0
raceDistance DWORD 0
strDistance BYTE "Distance: ",0
lapDistance DWORD 150
lapCount BYTE 1
strLap BYTE "Lap: ",0
xOpponentPos BYTE 44, 52, 68, 76
yOpponentPos BYTE 4 DUP(29)
opponentSpeed BYTE 2, 2, 2, 2
opponentTimer BYTE 4 DUP(0)
opponentLaneTimer BYTE 4 DUP(0)
opponentLaneDir BYTE 4 DUP(0)        ; 0 = drifting left, 1 = drifting right
opponentHitCooldown BYTE 4 DUP(0)    ; one player collision per overtake
playerProgress DWORD 0               
playerBaseRow BYTE 20               
playerRaceAdvance BYTE 104          
opponentSpeedTable BYTE 103, 104, 105, 106   
currentDelay DWORD 50                
delayUnits BYTE 2   
newOpponentLane BYTE ?
opponentVisible BYTE 4 DUP(0)
opponentSpawnDistance DWORD 0, 20, 40, 60
opponentProgress DWORD 0, 15, 30, 45
opponentRaceTimer BYTE 4 DUP(0)
opponentRaceAdvance BYTE 9, 9, 8, 9
opponentFinished BYTE 4 DUP(0)
finishingOrder BYTE 5 DUP(0)    ;player=0
finishCount DWORD 0
playerPosition DWORD 0
strResultOf BYTE " of 5",0
strOrderPlayer BYTE "Player",0
strOrderOpp1 BYTE "Opponent 1",0
strOrderOpp2 BYTE "Opponent 2",0
strOrderOpp3 BYTE "Opponent 3",0
strOrderOpp4 BYTE "Opponent 4",0
strOrderSeparator BYTE " > ",0
strWaiting BYTE "Waiting for all cars to finish...",0
xObstaclePos BYTE 6 DUP(?)
yObstaclePos BYTE 6 DUP(?)
obstacleVisible BYTE 6 DUP(0)
obstacleDistance DWORD 6 DUP(?)
obstacleSpawned BYTE 6 DUP(0)
obstacleCount DWORD 3
xBoosterPos BYTE 2 DUP(?)
yBoosterPos BYTE 2 DUP(?)
boosterVisible BYTE 2 DUP(0)
boosterDistance DWORD 2 DUP(?)
boosterSpawned BYTE 2 DUP(0)
finishLineY BYTE 1
finishLineVisible BYTE 0
finishLineSpawned BYTE 0
scrollTimer BYTE 0
scrollStep BYTE 0
playerBoostTimer BYTE 0
opponentBoostTimer BYTE 4 DUP(0)
playerSlowTimer BYTE 0
opponentSlowTimer BYTE 4 DUP(0)
boundaryHitLatch BYTE 0
strPauseMessage BYTE "PAUSED - Press P to resume or x to quit",0
strPersonalBest BYTE "Your Highest Score: ",0
boxX BYTE ?
boxY BYTE ?
boxW BYTE ?
boxH BYTE ?
resIdx DWORD 0
strChecker1 BYTE 20 DUP(0DBh,0DBh,20h,20h),0
strChecker2 BYTE 20 DUP(20h,20h,0DBh,0DBh),0
strTree0 BYTE 20h,0DCh,0DBh,0DCh,20h,0
strTree1 BYTE 0DBh,0DBh,0DBh,0DBh,0DBh,0
strTree2 BYTE 20h,20h,0DBh,20h,20h,0
strCactus1 BYTE 0DCh,0DBh,0DBh,0DBh,0DCh,0
treeStrs DWORD OFFSET strTree0, OFFSET strTree1, OFFSET strTree2
cactusStrs DWORD OFFSET strTree2, OFFSET strCactus1, OFFSET strTree2
treeColors DWORD lightgreen + (green * 16), lightgreen + (green * 16), brown + (green * 16)
cactusColors DWORD green + (yellow * 16), green + (yellow * 16), green + (yellow * 16)
racerColors BYTE lightRed, yellow, lightCyan, lightGreen, lightMagenta
rankColors BYTE yellow, white, brown, lightGray, gray
racerNames DWORD OFFSET strOrderPlayer, OFFSET strOrderOpp1, OFFSET strOrderOpp2, OFFSET strOrderOpp3, OFFSET strOrderOpp4
strYouTag BYTE "  <- YOU",0
cd3 DWORD OFFSET ui87, OFFSET ui88, OFFSET ui89, OFFSET ui88, OFFSET ui87
cd2 DWORD OFFSET ui89, OFFSET ui90, OFFSET ui91, OFFSET ui92, OFFSET ui93
cd1 DWORD OFFSET ui94, OFFSET ui95, OFFSET ui94, OFFSET ui94, OFFSET ui89
cdGo DWORD OFFSET ui96, OFFSET ui97, OFFSET ui98, OFFSET ui99, OFFSET ui100
ui1 BYTE 8 DUP(0DBh),6 DUP(020h),6 DUP(0DBh),6 DUP(020h),8 DUP(0DBh),"  ",10 DUP(0DBh),"  ",0DBh,0DBh,6 DUP(020h),0DBh,0DBh,4 DUP(020h),8 DUP(0DBh),0
ui2 BYTE 0DBh,0DBh,6 DUP(020h),0DBh,0DBh,"  ",0DBh,0DBh,6 DUP(020h),0DBh,0DBh,"  ",0DBh,0DBh,14 DUP(020h),0DBh,0DBh,6 DUP(020h),4 DUP(0DBh),4 DUP(020h),0DBh,0DBh,"  ",0DBh,0DBh,8 DUP(020h),0
ui3 BYTE 8 DUP(0DBh),4 DUP(020h),10 DUP(0DBh),"  ",0DBh,0DBh,14 DUP(020h),0DBh,0DBh,6 DUP(020h),0DBh,0DBh,"  ",0DBh,0DBh,"  ",0DBh,0DBh,"  ",0DBh,0DBh,4 DUP(020h),4 DUP(0DBh),0
ui4 BYTE 0DBh,0DBh,4 DUP(020h),0DBh,0DBh,4 DUP(020h),0DBh,0DBh,6 DUP(020h),0DBh,0DBh,"  ",0DBh,0DBh,14 DUP(020h),0DBh,0DBh,6 DUP(020h),0DBh,0DBh,4 DUP(020h),4 DUP(0DBh),"  ",0DBh,0DBh,6 DUP(020h),0DBh,0DBh,0
ui5 BYTE 0DBh,0DBh,6 DUP(020h),0DBh,0DBh,"  ",0DBh,0DBh,6 DUP(020h),0DBh,0DBh,4 DUP(020h),8 DUP(0DBh),"  ",10 DUP(0DBh),"  ",0DBh,0DBh,6 DUP(020h),0DBh,0DBh,4 DUP(020h),6 DUP(0DBh),"  ",0
ui6 BYTE 8 DUP(0CDh),"  C A R   G A M E  ",8 DUP(0CDh),0
ui7 BYTE "[1]",0
ui8 BYTE "START RACE",0
ui9 BYTE "[2]",0
ui10 BYTE "HOW TO PLAY",0
ui11 BYTE "[3]",0
ui12 BYTE "QUIT GAME",0
ui13 BYTE "HIGHEST SCORE",0
ui14 BYTE "SET BY",0
ui15 BYTE "Enter your choice: ",0
ui16 BYTE "INVALID CHOICE!",0
ui17 BYTE "Please select 1, 2 or 3.",0
ui18 BYTE "H O W   T O   P L A Y",0
ui19 BYTE 0CCh,94 DUP(0CDh),0B9h,0
ui20 BYTE "CONTROLS",0
ui21 BYTE 28 DUP(0C4h),0
ui22 BYTE "[ A ]",0
ui23 BYTE "Move left",0
ui24 BYTE "[ D ]",0
ui25 BYTE "Move right",0
ui26 BYTE "[ W ]",0
ui27 BYTE "Move up",0
ui28 BYTE "[ S ]",0
ui29 BYTE "Move down",0
ui30 BYTE "[ P ]",0
ui31 BYTE "Pause / Resume",0
ui32 BYTE "[ X ]",0
ui33 BYTE "Quit race, back to menu",0
ui34 BYTE "TRACK ITEMS",0
ui35 BYTE 34 DUP(0C4h),0
ui36 BYTE 0E9h,0
ui37 BYTE "Coins give you +10 points",0
ui38 BYTE "X",0
ui39 BYTE "Barriers cost you 10 points",0
ui40 BYTE 0AFh,0
ui41 BYTE "Boosters speed you up",0
ui42 BYTE "1",0
ui43 BYTE "2",0
ui44 BYTE "3",0
ui45 BYTE "4",0
ui46 BYTE "Rival cars: crash = -15 points",0
ui47 BYTE 0DBh,0
ui48 BYTE "Track edge hit = -5 points",0
ui49 BYTE " ",0
ui50 BYTE "Finish each lap = +50 points",0
ui51 BYTE "FINISHING BONUS",0
ui52 BYTE "1st  +200",0
ui53 BYTE "2nd  +150",0
ui54 BYTE "3rd  +100",0
ui55 BYTE "4th  +50",0
ui56 BYTE "A race is 3 laps. Beat all four rivals to the chequered flag!",0
ui57 BYTE "Level 2 moves the race to the desert, where rivals change lanes.",0
ui58 BYTE "Press any key to return to the menu...",0
ui59 BYTE "D R I V E R   R E G I S T R A T I O N",0
ui60 BYTE 0CCh,50 DUP(0CDh),0B9h,0
ui61 BYTE "Welcome to the track! Enter your name to begin.",0
ui62 BYTE "(up to 20 characters)",0
ui63 BYTE "NAME  >",0
ui64 BYTE 22 DUP(0C4h),0
ui65 BYTE "YOUR BEST SCORE",0
ui66 BYTE "Get ready to race!",0
ui67 BYTE "R A C E   R E S U L T S",0
ui68 BYTE "Keep practising - you can beat them next time!",0
ui69 BYTE "*** CONGRATULATIONS! YOU WON THE RACE! ***",0
ui70 BYTE "Great race! You made the podium!",0
ui71 BYTE "DRIVER STATS",0
ui72 BYTE 0CCh,44 DUP(0CDh),0B9h,0
ui73 BYTE "Player Name",0
ui74 BYTE "Level Completed",0
ui75 BYTE "Final Score",0
ui76 BYTE "Coins Collected",0
ui77 BYTE "Total Penalties",0
ui78 BYTE "Opponent Collisions",0
ui79 BYTE "Boundary Hits",0
ui80 BYTE "Final Position",0
ui81 BYTE "Highest Score",0
ui82 BYTE "FINISHING ORDER",0
ui83 BYTE 0CCh,42 DUP(0CDh),0B9h,0
ui84 BYTE "NEXT LEVEL  (Desert)",0
ui85 BYTE "RACE AGAIN",0
ui86 BYTE "MAIN MENU",0
ui87 BYTE 8 DUP(0DBh),"  ",0
ui88 BYTE 8 DUP(020h),0DBh,0DBh,0
ui89 BYTE "  ",6 DUP(0DBh),"  ",0
ui90 BYTE 0DBh,0DBh,6 DUP(020h),0DBh,0DBh,0
ui91 BYTE 4 DUP(020h),4 DUP(0DBh),"  ",0
ui92 BYTE "  ",0DBh,0DBh,6 DUP(020h),0
ui93 BYTE 10 DUP(0DBh),0
ui94 BYTE 4 DUP(020h),0DBh,0DBh,4 DUP(020h),0
ui95 BYTE "  ",4 DUP(0DBh),4 DUP(020h),0
ui96 BYTE "  ",8 DUP(0DBh),4 DUP(020h),6 DUP(0DBh),"  ",0
ui97 BYTE 0DBh,0DBh,10 DUP(020h),0DBh,0DBh,6 DUP(020h),0DBh,0DBh,0
ui98 BYTE 0DBh,0DBh,4 DUP(020h),4 DUP(0DBh),"  ",0DBh,0DBh,6 DUP(020h),0DBh,0DBh,0
ui99 BYTE 0DBh,0DBh,6 DUP(020h),0DBh,0DBh,"  ",0DBh,0DBh,6 DUP(020h),0DBh,0DBh,0
ui100 BYTE "  ",6 DUP(0DBh),6 DUP(020h),6 DUP(0DBh),"  ",0
.code
DrawTrack PROC
    pushad
    mov trackY, 0
rowLoop:
    mov dl, 30
    mov dh, trackY
    call Gotoxy
    cmp levelNumber, 2
    jne drawGreenLeft
    mov eax, yellow + (yellow * 16)     ;dessert
    call SetTextColor
    jmp leftGroundReady
drawGreenLeft:
    mov eax, green + (green * 16)
    call SetTextColor
leftGroundReady:
    mov ecx, 8
leftGrass:
    mov al, ' '
    call WriteChar
    loop leftGrass
    mov eax, white + (gray * 16)
    call SetTextColor
    mov al, '|'
    call WriteChar
    mov eax, lightgray + (gray * 16)
    call SetTextColor
    mov ecx, 42
roadLoop:
    mov al, ' '
    call WriteChar
    loop roadLoop
    mov eax, white + (gray * 16)
    call SetTextColor
    mov al, '|'
    call WriteChar
    cmp levelNumber, 2
    jne drawGreenRight
    mov eax, yellow + (yellow * 16)     ;dessert
    call SetTextColor
    jmp rightGroundReady
drawGreenRight:
    mov eax, green + (green * 16)
    call SetTextColor
rightGroundReady:
    mov ecx, 8
rightGrass:
    mov al, ' '
    call WriteChar
    loop rightGrass
    inc trackY
    cmp trackY, 30
    jl rowLoop
    popad
    ret
DrawTrack ENDP
DrawCheckerBorder PROC
    mov eax, white
    mov dl, 20

    mov dh, 0
    mov esi, OFFSET strChecker1
    call PrintAt

    mov dh, 1
    mov esi, OFFSET strChecker2
    call PrintAt

    mov dh, 28
    mov esi, OFFSET strChecker1
    call PrintAt

    mov dh, 29
    mov esi, OFFSET strChecker2
    call PrintAt

    ret
DrawCheckerBorder ENDP
PrintAt PROC
    ; eax = colour, dl/dh = x/y, esi = zero-terminated string
    pushad
    push eax
    call Gotoxy
    pop eax
    call SetTextColor
    mov edx, esi
    call WriteString
    popad
    ret
PrintAt ENDP

PrintNumAt PROC
    ; eax = colour, dl/dh = x/y, ebx = number (padded with spaces to wipe old digits)
    pushad
    push ebx
    push eax
    call Gotoxy
    pop eax
    call SetTextColor
    pop eax
    call WriteDec
    mov ecx, 4
ui_padNum:
    mov al, ' '
    call WriteChar
    loop ui_padNum
    popad
    ret
PrintNumAt ENDP

DrawBox PROC
    ; eax = colour, dl/dh = x/y, bl = width, bh = height (double-line frame, filled)
    pushad
    mov boxX, dl
    mov boxY, dh
    mov boxW, bl
    mov boxH, bh
    call SetTextColor
    mov dl, boxX
    mov dh, boxY
    call Gotoxy
    mov al, 0C9h
    call WriteChar
    movzx ecx, boxW
    sub ecx, 2
ui_boxTop:
    mov al, 0CDh
    call WriteChar
    loop ui_boxTop
    mov al, 0BBh
    call WriteChar
    movzx esi, boxY
    inc esi
    movzx edi, boxY
    movzx eax, boxH
    add edi, eax
    dec edi
ui_boxMid:
    cmp esi, edi
    jge ui_boxBottom
    mov dl, boxX
    mov eax, esi
    mov dh, al
    call Gotoxy
    mov al, 0BAh
    call WriteChar
    movzx ecx, boxW
    sub ecx, 2
ui_boxFill:
    mov al, ' '
    call WriteChar
    loop ui_boxFill
    mov al, 0BAh
    call WriteChar
    inc esi
    jmp ui_boxMid
ui_boxBottom:
    mov dl, boxX
    mov eax, edi
    mov dh, al
    call Gotoxy
    mov al, 0C8h
    call WriteChar
    movzx ecx, boxW
    sub ecx, 2
ui_boxBot:
    mov al, 0CDh
    call WriteChar
    loop ui_boxBot
    mov al, 0BCh
    call WriteChar
    popad
    ret
DrawBox ENDP

DrawScenery PROC
    pushad
    mov esi, 3
ui_treeLoop:
    mov dl, 31
    call DrawTree
    mov dl, 83
    call DrawTree
    add esi, 5
    cmp esi, 25
    jl ui_treeLoop
    popad
    ret
DrawScenery ENDP

DrawTree PROC
    ; dl = x, esi = top row (3 rows tall)
    pushad
    mov bl, dl
    mov edi, 0
ui_treeRow:
    mov dl, bl
    mov eax, esi
    add eax, edi
    mov dh, al
    call Gotoxy
    cmp levelNumber, 2
    je ui_cactus
    mov eax, treeColors[edi*4]
    mov edx, treeStrs[edi*4]
    jmp ui_treeDraw
ui_cactus:
    mov eax, cactusColors[edi*4]
    mov edx, cactusStrs[edi*4]
ui_treeDraw:
    call SetTextColor
    call WriteString
    inc edi
    cmp edi, 3
    jl ui_treeRow
    popad
    ret
DrawTree ENDP

DrawBig PROC
    ; eax = colour, dl = x, esi = table of 5 row strings (big countdown digit in a box)
    pushad
    push eax
    push edx
    mov eax, white + (black * 16)
    mov dl, 46
    mov dh, 10
    mov bl, 28
    mov bh, 9
    call DrawBox
    pop edx
    pop eax
    call SetTextColor
    mov bl, dl
    mov edi, 12
ui_bigRow:
    mov dl, bl
    mov eax, edi
    mov dh, al
    call Gotoxy
    mov edx, [esi]
    call WriteString
    add esi, 4
    inc edi
    cmp edi, 17
    jl ui_bigRow
    popad
    ret
DrawBig ENDP

EraseCell PROC
    pushad
    call Gotoxy
    mov eax, lightgray + (gray * 16)
    call SetTextColor
    mov al, ' '
    call WriteChar
    popad
    ret
EraseCell ENDP
main PROC
    call Randomize
    INVOKE SetConsoleOutputCP, 437
startScreen:
    call LoadHighScore
    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr
        call DrawCheckerBorder
    mov eax, lightred
    mov dl, 25
    mov dh, 3
    mov esi, OFFSET ui1
    call PrintAt
    mov eax, lightred
    mov dl, 25
    mov dh, 4
    mov esi, OFFSET ui2
    call PrintAt
    mov eax, yellow
    mov dl, 25
    mov dh, 5
    mov esi, OFFSET ui3
    call PrintAt
    mov eax, yellow
    mov dl, 25
    mov dh, 6
    mov esi, OFFSET ui4
    call PrintAt
    mov eax, white
    mov dl, 25
    mov dh, 7
    mov esi, OFFSET ui5
    call PrintAt
    mov eax, lightcyan
    mov dl, 43
    mov dh, 9
    mov esi, OFFSET ui6
    call PrintAt
    mov eax, yellow + (black * 16)
    mov dl, 46
    mov dh, 11
    mov bl, 28
    mov bh, 7
    call DrawBox
    mov eax, lightgreen
    mov dl, 51
    mov dh, 12
    mov esi, OFFSET ui7
    call PrintAt
    mov eax, white
    mov dl, 56
    mov dh, 12
    mov esi, OFFSET ui8
    call PrintAt
    mov eax, lightgreen
    mov dl, 51
    mov dh, 14
    mov esi, OFFSET ui9
    call PrintAt
    mov eax, white
    mov dl, 56
    mov dh, 14
    mov esi, OFFSET ui10
    call PrintAt
    mov eax, lightgreen
    mov dl, 51
    mov dh, 16
    mov esi, OFFSET ui11
    call PrintAt
    mov eax, white
    mov dl, 56
    mov dh, 16
    mov esi, OFFSET ui12
    call PrintAt
    mov eax, lightcyan + (black * 16)
    mov dl, 40
    mov dh, 20
    mov bl, 40
    mov bh, 4
    call DrawBox
    mov eax, lightgray
    mov dl, 44
    mov dh, 21
    mov esi, OFFSET ui13
    call PrintAt
    mov eax, lightgray
    mov dl, 44
    mov dh, 22
    mov esi, OFFSET ui14
    call PrintAt
    mov eax, yellow
    mov dl, 62
    mov dh, 21
    mov ebx, highScore
    call PrintNumAt
    mov eax, lightgreen
    call SetTextColor
    mov dl, 62
    mov dh, 22
    call Gotoxy
    mov edx, OFFSET highScoreName
    call WriteString
    mov eax, white
    mov dl, 44
    mov dh, 25
    mov esi, OFFSET ui15
    call PrintAt
    call ReadChar
    cmp al, '1'
    je nameEntryScreen
    cmp al, '2'
    je instructionsScreen
    cmp al, '3'
    je exitGame
    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr
    mov eax, lightred + (black * 16)
    mov dl, 35
    mov dh, 11
    mov bl, 50
    mov bh, 5
    call DrawBox
    mov eax, lightred
    mov dl, 53
    mov dh, 13
    mov esi, OFFSET ui16
    call PrintAt
    mov eax, white
    mov dl, 48
    mov dh, 14
    mov esi, OFFSET ui17
    call PrintAt
    mov eax, 1000
    call Delay
    jmp startScreen
instructionsScreen:
    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr
        call DrawCheckerBorder
    mov eax, yellow + (black * 16)
    mov dl, 12
    mov dh, 3
    mov bl, 96
    mov bh, 23
    call DrawBox
    mov eax, yellow
    mov dl, 50
    mov dh, 4
    mov esi, OFFSET ui18
    call PrintAt
    mov eax, yellow + (black * 16)
    mov dl, 12
    mov dh, 5
    mov esi, OFFSET ui19
    call PrintAt
    mov eax, lightcyan
    mov dl, 18
    mov dh, 7
    mov esi, OFFSET ui20
    call PrintAt
    mov eax, gray
    mov dl, 18
    mov dh, 8
    mov esi, OFFSET ui21
    call PrintAt
    mov eax, yellow
    mov dl, 18
    mov dh, 9
    mov esi, OFFSET ui22
    call PrintAt
    mov eax, white
    mov dl, 26
    mov dh, 9
    mov esi, OFFSET ui23
    call PrintAt
    mov eax, yellow
    mov dl, 18
    mov dh, 10
    mov esi, OFFSET ui24
    call PrintAt
    mov eax, white
    mov dl, 26
    mov dh, 10
    mov esi, OFFSET ui25
    call PrintAt
    mov eax, yellow
    mov dl, 18
    mov dh, 11
    mov esi, OFFSET ui26
    call PrintAt
    mov eax, white
    mov dl, 26
    mov dh, 11
    mov esi, OFFSET ui27
    call PrintAt
    mov eax, yellow
    mov dl, 18
    mov dh, 12
    mov esi, OFFSET ui28
    call PrintAt
    mov eax, white
    mov dl, 26
    mov dh, 12
    mov esi, OFFSET ui29
    call PrintAt
    mov eax, yellow
    mov dl, 18
    mov dh, 13
    mov esi, OFFSET ui30
    call PrintAt
    mov eax, white
    mov dl, 26
    mov dh, 13
    mov esi, OFFSET ui31
    call PrintAt
    mov eax, yellow
    mov dl, 18
    mov dh, 14
    mov esi, OFFSET ui32
    call PrintAt
    mov eax, white
    mov dl, 26
    mov dh, 14
    mov esi, OFFSET ui33
    call PrintAt
    mov eax, lightcyan
    mov dl, 62
    mov dh, 7
    mov esi, OFFSET ui34
    call PrintAt
    mov eax, gray
    mov dl, 62
    mov dh, 8
    mov esi, OFFSET ui35
    call PrintAt
    mov eax, yellow + (gray * 16)
    mov dl, 62
    mov dh, 9
    mov esi, OFFSET ui36
    call PrintAt
    mov eax, white
    mov dl, 67
    mov dh, 9
    mov esi, OFFSET ui37
    call PrintAt
    mov eax, white + (red * 16)
    mov dl, 62
    mov dh, 10
    mov esi, OFFSET ui38
    call PrintAt
    mov eax, white
    mov dl, 67
    mov dh, 10
    mov esi, OFFSET ui39
    call PrintAt
    mov eax, lightcyan + (gray * 16)
    mov dl, 62
    mov dh, 11
    mov esi, OFFSET ui40
    call PrintAt
    mov eax, white
    mov dl, 67
    mov dh, 11
    mov esi, OFFSET ui41
    call PrintAt
    mov eax, black + (yellow * 16)
    mov dl, 62
    mov dh, 12
    mov esi, OFFSET ui42
    call PrintAt
    mov eax, black + (lightcyan * 16)
    mov dl, 63
    mov dh, 12
    mov esi, OFFSET ui43
    call PrintAt
    mov eax, black + (lightgreen * 16)
    mov dl, 64
    mov dh, 12
    mov esi, OFFSET ui44
    call PrintAt
    mov eax, black + (lightmagenta * 16)
    mov dl, 65
    mov dh, 12
    mov esi, OFFSET ui45
    call PrintAt
    mov eax, white
    mov dl, 67
    mov dh, 12
    mov esi, OFFSET ui46
    call PrintAt
    mov eax, lightred + (gray * 16)
    mov dl, 62
    mov dh, 13
    mov esi, OFFSET ui47
    call PrintAt
    mov eax, white + (gray * 16)
    mov dl, 63
    mov dh, 13
    mov esi, OFFSET ui47
    call PrintAt
    mov eax, white
    mov dl, 67
    mov dh, 13
    mov esi, OFFSET ui48
    call PrintAt
    mov eax, black + (white * 16)
    mov dl, 62
    mov dh, 14
    mov esi, OFFSET ui49
    call PrintAt
    mov eax, white + (black * 16)
    mov dl, 63
    mov dh, 14
    mov esi, OFFSET ui49
    call PrintAt
    mov eax, white
    mov dl, 67
    mov dh, 14
    mov esi, OFFSET ui50
    call PrintAt
    mov eax, yellow + (black * 16)
    mov dl, 12
    mov dh, 16
    mov esi, OFFSET ui19
    call PrintAt
    mov eax, lightcyan
    mov dl, 53
    mov dh, 17
    mov esi, OFFSET ui51
    call PrintAt
    mov eax, yellow
    mov dl, 33
    mov dh, 19
    mov esi, OFFSET ui52
    call PrintAt
    mov eax, white
    mov dl, 47
    mov dh, 19
    mov esi, OFFSET ui53
    call PrintAt
    mov eax, brown
    mov dl, 61
    mov dh, 19
    mov esi, OFFSET ui54
    call PrintAt
    mov eax, lightgray
    mov dl, 75
    mov dh, 19
    mov esi, OFFSET ui55
    call PrintAt
    mov eax, lightgray
    mov dl, 30
    mov dh, 21
    mov esi, OFFSET ui56
    call PrintAt
    mov eax, lightgray
    mov dl, 28
    mov dh, 22
    mov esi, OFFSET ui57
    call PrintAt
    mov eax, lightgreen
    mov dl, 41
    mov dh, 24
    mov esi, OFFSET ui58
    call PrintAt
    call ReadChar
    jmp startScreen
nameEntryScreen:
    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr
       call DrawCheckerBorder
    mov eax, yellow + (black * 16)
    mov dl, 34
    mov dh, 7
    mov bl, 52
    mov bh, 14
    call DrawBox
    mov eax, yellow
    mov dl, 42
    mov dh, 8
    mov esi, OFFSET ui59
    call PrintAt
    mov eax, yellow + (black * 16)
    mov dl, 34
    mov dh, 9
    mov esi, OFFSET ui60
    call PrintAt
    mov eax, white
    mov dl, 37
    mov dh, 11
    mov esi, OFFSET ui61
    call PrintAt
    mov eax, gray
    mov dl, 50
    mov dh, 12
    mov esi, OFFSET ui62
    call PrintAt
    mov eax, yellow
    mov dl, 40
    mov dh, 14
    mov esi, OFFSET ui63
    call PrintAt
    mov eax, gray
    mov dl, 48
    mov dh, 15
    mov esi, OFFSET ui64
    call PrintAt
    mov eax, lightcyan
    call SetTextColor
    mov dl, 48
    mov dh, 14
    call Gotoxy
    mov edx, OFFSET playerName
    mov ecx, 20
    call ReadString
    mov score, 0
    mov coinsCollected, 0
    mov totalPenalties, 0
    mov collisionCount, 0
    mov boundaryHitCount, 0
    mov levelNumber, 1
    call LoadHighScore      ;player prev high score
    mov eax, lightgray
    mov dl, 40
    mov dh, 17
    mov esi, OFFSET ui65
    call PrintAt
    mov eax, lightgreen
    mov dl, 51
    mov dh, 19
    mov esi, OFFSET ui66
    call PrintAt
    mov eax, yellow
    mov dl, 58
    mov dh, 17
    mov ebx, playerBestScore
    call PrintNumAt
    mov eax, 1300
    call Delay
    jmp startGame
startGame:
    mov raceDistance, 0     ;reset
    mov lapDistance, 150
    mov lapCount, 1
    mov scrollTimer, 0
    mov scrollOffset, 0
    mov finishLineVisible, 0
    mov finishLineSpawned, 0
    mov finishLineY, 1
    mov finishCount, 0
    mov playerPosition, 0
    mov xPos, 60
    mov yPos, 20
    mov playerBaseRow, 20
    mov playerProgress, 0
    mov playerBoostTimer, 0
    mov playerSlowTimer, 0
    mov boundaryHitLatch, 0
    mov scrollStep, 0
    mov eax, 4
    call RandomRange
    mov edi, eax
    mov esi, 0
initializeOpponents:
    mov opponentRaceTimer[esi], 0
    mov opponentFinished[esi], 0
    mov opponentVisible[esi], 0
    mov opponentLaneTimer[esi], 0
    mov opponentTimer[esi], 0
    mov opponentBoostTimer[esi], 0
    mov opponentSlowTimer[esi], 0
    mov opponentHitCooldown[esi], 0
    mov opponentSpeed[esi], 2
    mov opponentProgress[esi*4], 0      ;spawning position
    mov opponentVisible[esi], 1
    mov yOpponentPos[esi], 20
    mov eax, esi            ;spawning speed
    add eax, edi
    and eax, 3
    mov al, opponentSpeedTable[eax]
    mov opponentRaceAdvance[esi], al
    mov eax, 2          ;spawning direction
    call RandomRange
    mov opponentLaneDir[esi], al
    inc esi
    cmp esi, 4
    jl initializeOpponents
    mov opponentSpawnDistance[0], 0     ;same spawning row
    mov opponentSpawnDistance[4], 20
    mov opponentSpawnDistance[8], 40
    mov opponentSpawnDistance[12], 60
    mov xOpponentPos[0], 44             ;restoring lanes
    mov xOpponentPos[1], 52
    mov xOpponentPos[2], 68
    mov xOpponentPos[3], 76
    mov finishingOrder[0], 0
    mov finishingOrder[1], 0
    mov finishingOrder[2], 0
    mov finishingOrder[3], 0
    mov finishingOrder[4], 0
    call Clrscr
    cmp levelNumber, 1      ;objects count with level
    jne setLevel2Counts
    mov coinCount, 8
    mov obstacleCount, 3
    jmp levelCountsDone
setLevel2Counts:
    mov coinCount, 14
    mov obstacleCount, 6
levelCountsDone:
    mov esi, 0
clearCoinFlags:
    cmp esi, 14
    jge clearObstacleFlags
    mov coinVisible[esi], 0
    mov coinSpawned[esi], 0
    inc esi
    jmp clearCoinFlags
clearObstacleFlags:
    mov esi, 0
clearObstacleLoop:
    cmp esi, 6
    jge clearBoosterFlags
    mov obstacleVisible[esi], 0
    mov obstacleSpawned[esi], 0
    inc esi
    jmp clearObstacleLoop
clearBoosterFlags:
    mov esi, 0
clearBoosterLoop:
    cmp esi, 2
    jge objectFlagsCleared
    mov boosterVisible[esi], 0
    mov boosterSpawned[esi], 0
    inc esi
    jmp clearBoosterLoop
objectFlagsCleared:
    mov ecx, coinCount  ;generate coins
    mov esi, 0
generateCoins:
generateX:
    mov eax, 42
    call RandomRange
    add eax, 39
    mov bl, al
    sub bl, 42
    and bl, 3
    cmp bl, 0
    je generateX
    mov xCoinPos[esi], al
    mov ebx, 0
checkDuplicate:
    cmp ebx, esi
    jge coinAccepted
    mov al, xCoinPos[esi]
    cmp al, xCoinPos[ebx]
    je generateCoins
    inc ebx
    jmp checkDuplicate
coinAccepted:
    cmp levelNumber, 2              ;level 1
    je generateLevel2CoinDistance
    mov eax, coinCount
    dec eax
    cmp esi, eax
    je lastCoin
    mov eax, 17
    call RandomRange
    inc eax
    mov ebx, esi
    imul ebx, 17
    add eax, ebx
    jmp storeCoinDistance
lastCoin:
    mov eax, 11
    call RandomRange
    add eax, 120
    jmp storeCoinDistance
generateLevel2CoinDistance:
    mov eax, coinCount              ;level 2
    dec eax
    cmp esi, eax
    je lastLevel2Coin
    mov eax, 9
    call RandomRange
    inc eax
    mov ebx, esi
    imul ebx, 9
    add eax, ebx
    jmp storeCoinDistance
lastLevel2Coin:
    mov eax, 10
    call RandomRange
    add eax, 121
storeCoinDistance:
    mov coinDistance[esi*4], eax
    inc esi
    dec ecx
    jz coinsGenerationDone
    jmp generateCoins
coinsGenerationDone:
    mov ecx, obstacleCount
    mov esi, 0      
generateObstacles:
generateObstacleX:
    mov eax, 42
    call RandomRange
    add eax, 39
    mov bl, al
    sub bl, 42
    and bl, 3
    cmp bl, 0
    je generateObstacleX
    mov xObstaclePos[esi], al
    cmp levelNumber, 2
    je generateLevel2ObstacleDistance
    mov eax, 50             ;level 1 obstacles distance
    call RandomRange
    inc eax
    mov ebx, esi
    imul ebx, 50
    add eax, ebx
    jmp storeObstacleDistance
    generateLevel2ObstacleDistance:     ;level 2 obsacles distance
    mov eax, 20
    call RandomRange
    inc eax
    mov ebx, esi
    imul ebx, 22
    add eax, ebx
storeObstacleDistance:
    mov obstacleDistance[esi*4], eax
    inc esi
    dec ecx
    jnz generateObstacles
    mov ecx, 2
    mov esi, 0
generateBoosters:
generateBoosterX:
    mov eax, 42
    call RandomRange
    add eax, 39
    mov bl, al
    sub bl, 42
    and bl, 3
    cmp bl, 0
    je generateBoosterX
    mov xBoosterPos[esi], al
    cmp esi, 0          ;boosters distance
    jne secondBooster
    mov eax, 75
    call RandomRange
    inc eax
    jmp storeBoosterDistance
secondBooster:
    mov eax, 55
    call RandomRange
    add eax, 76
storeBoosterDistance:
    mov boosterDistance[esi*4], eax
    inc esi
    dec ecx
    jnz generateBoosters
    call DrawTrack
    call DrawScenery
    call DrawLaneMarkings
    call startCountdown
gameLoop:
    cmp playerBoostTimer, 0     ;players speed timer
    je checkPlayerSlow
    dec playerBoostTimer
checkPlayerSlow:
    cmp playerSlowTimer, 0
    je selectPlayerSpeed
    dec playerSlowTimer
selectPlayerSpeed:
    mov eax, 50
applyPlayerDelay:
    mov currentDelay, eax
    xor edx, edx
    mov ecx, 25
    div ecx
    mov delayUnits, al
    mov eax, currentDelay
    call Delay
    mov scrollStep, 0       ;scrolling timer
    inc scrollTimer
    cmp scrollTimer, 2
    jb scrollReady
    mov scrollTimer, 0
    mov scrollStep, 1
    scrollReady:
    cmp scrollStep, 1
    jne skipDistance
    inc raceDistance
skipDistance:
    call UpdateOpponentRaceProgress
    call UpdatePlayerRaceProgress
    call DrawLaneMarkings
    call UpdatePlayerRow
    pushad
    mov esi, 0
opponentMoveLoop:
    cmp esi, 4
    jge opponentsMoved
    mov al, opponentBoostTimer[esi]
    sub al, delayUnits
    jnc boostTimerStored
    mov al, 0
boostTimerStored:
    mov opponentBoostTimer[esi], al
    mov al, opponentSlowTimer[esi]
    sub al, delayUnits
    jnc slowTimerStored
    mov al, 0
slowTimerStored:
    mov opponentSlowTimer[esi], al
    cmp opponentHitCooldown[esi], 0
    je findOpponentRow
    dec opponentHitCooldown[esi]
findOpponentRow:
    cmp opponentFinished[esi], 1
    je hideOpponent
    mov eax, opponentProgress[esi*4]
    mov ebx, raceDistance
    imul ebx, 1000
    movzx ecx, scrollTimer
    imul ecx, 500
    add ebx, ecx
    sub eax, ebx
    cdq
    mov ebx, 1000
    idiv ebx
    mov ebx, 20
    sub ebx, eax
    cmp ebx, 1
    jl hideOpponent
    cmp ebx, 29
    jg hideOpponent
    cmp opponentVisible[esi], 1
    jne placeOpponent
    cmp bl, yOpponentPos[esi]
    je opponentPlaced
    mov dl, xOpponentPos[esi]
    mov dh, yOpponentPos[esi]
    call EraseCell
placeOpponent:
    mov yOpponentPos[esi], bl
    mov opponentVisible[esi], 1
opponentPlaced:
    cmp levelNumber, 2
    jne laneChangeDone
    inc opponentLaneTimer[esi]
    cmp opponentLaneTimer[esi], 15
    jb laneChangeDone
    mov opponentLaneTimer[esi], 0
    mov eax, 8
    call RandomRange
    cmp eax, 0
    jne keepLaneDirection
    xor opponentLaneDir[esi], 1
keepLaneDirection:
    mov al, xOpponentPos[esi]
    cmp opponentLaneDir[esi], 0
    jne driftRight
    cmp al, 44
    jbe turnRight
    sub al, 1
    jmp checkNewLane
driftRight:
    cmp al, 76
    jae turnLeft
    add al, 1
    jmp checkNewLane
turnRight:
    mov opponentLaneDir[esi], 1
    jmp laneChangeDone
turnLeft:
    mov opponentLaneDir[esi], 0
    jmp laneChangeDone
checkNewLane:
    mov newOpponentLane, al
    mov edi, 0
checkOtherOpponents:
    cmp edi, 4
    jge laneIsFree
    cmp edi, esi
    je nextOtherOpponent
    cmp opponentVisible[edi], 1
    jne nextOtherOpponent
    mov al, newOpponentLane
    cmp al, xOpponentPos[edi]
    je laneBlocked
nextOtherOpponent:
    inc edi
    jmp checkOtherOpponents
laneBlocked:
    xor opponentLaneDir[esi], 1
    jmp laneChangeDone
laneIsFree:
    mov dl, xOpponentPos[esi]
    mov dh, yOpponentPos[esi]
    call EraseCell
    mov al, newOpponentLane
    mov xOpponentPos[esi], al
laneChangeDone:
     mov ebx, 0
opponentBoosterCheck:
    cmp ebx, 2
    jge opponentBoosterChecked
    cmp boosterVisible[ebx], 1
    jne nextOpponentBooster
    mov al, xOpponentPos[esi]
    cmp al, xBoosterPos[ebx]
    jne nextOpponentBooster
    mov al, yOpponentPos[esi]
    cmp al, yBoosterPos[ebx]
    jne nextOpponentBooster
    mov boosterVisible[ebx], 0
    mov opponentBoostTimer[esi], 120
    jmp opponentBoosterChecked
nextOpponentBooster:
    inc ebx
    jmp opponentBoosterCheck
opponentBoosterChecked:
    mov ebx, 0
opponentObstacleCheck:
    cmp ebx, obstacleCount
    jge opponentObstacleChecked
    cmp obstacleVisible[ebx], 1
    jne nextOpponentObstacle
    mov al, xOpponentPos[esi]
    cmp al, xObstaclePos[ebx]
    jne nextOpponentObstacle
    mov al, yOpponentPos[esi]
    cmp al, yObstaclePos[ebx]
    je opponentHitObstacle
    inc al
    cmp al, yObstaclePos[ebx]
    je opponentHitObstacle
    mov al, yObstaclePos[ebx]
    inc al
    cmp al, yOpponentPos[esi]
    je opponentHitObstacle
nextOpponentObstacle:
    inc ebx
    jmp opponentObstacleCheck
opponentHitObstacle:
    mov obstacleVisible[ebx], 0
    mov opponentSlowTimer[esi], 120
opponentObstacleChecked:
    jmp nextOpponent
hideOpponent:
    cmp opponentVisible[esi], 1
    jne nextOpponent
    mov dl, xOpponentPos[esi]
    mov dh, yOpponentPos[esi]
    call EraseCell
    mov opponentVisible[esi], 0
nextOpponent:
    inc esi
    jmp opponentMoveLoop
opponentsMoved:
    popad
    mov esi, 0
opCheck:
    cmp esi, 4
    jge opDone
    cmp opponentVisible[esi], 1
    jne nextOp
    cmp opponentHitCooldown[esi], 0
    jne nextOp
    mov al, xPos
    cmp al, xOpponentPos[esi]
    jne nextOp
    mov al, yPos
    cmp al, yOpponentPos[esi]
    jne nextOp
    mov opponentHitCooldown[esi], 40
    mov playerSlowTimer, 60
    inc collisionCount
    add totalPenalties, 15
    cmp score, 15
    jb opZero
    sub score, 15
    jmp nextOp
opZero:
    mov score, 0
nextOp:
    inc esi
    jmp opCheck
opDone:
    cmp scrollStep, 1
    jne coinsMoved
    mov esi, 0
moveCoins:
    cmp esi, coinCount
    jge coinsMoved
    cmp coinVisible[esi], 1
    jne nextMovingCoin
    mov dl, xCoinPos[esi]
    mov dh, yCoinPos[esi]
    call EraseCell
    inc yCoinPos[esi]
    cmp yCoinPos[esi], 29
    jle nextMovingCoin
    mov coinVisible[esi], 0
nextMovingCoin:
    inc esi
    jmp moveCoins
coinsMoved:
    cmp scrollStep, 1
    jne boostersMoved 
    mov esi, 0
moveBoosters:
    cmp esi, 2
    jge boostersMoved
    cmp boosterVisible[esi], 1
    jne nextMovingBooster
    mov dl, xBoosterPos[esi]
    mov dh, yBoosterPos[esi]
    call EraseCell
    inc yBoosterPos[esi]
    cmp yBoosterPos[esi], 29
    jle nextMovingBooster
    mov boosterVisible[esi], 0
nextMovingBooster:
    inc esi
    jmp moveBoosters
boostersMoved:
     mov esi, 0
checkObstacleCollision:
    cmp esi, obstacleCount
    jge obstacleCollisionDone
    cmp obstacleVisible[esi], 1
    jne nextCollisionCheck
    mov al, xPos
    cmp al, xObstaclePos[esi]
    jne nextCollisionCheck
    mov al, yPos
    cmp al, yObstaclePos[esi]
    jne nextCollisionCheck
    mov obstacleVisible[esi], 0
    mov playerSlowTimer, 60
    add totalPenalties, 10
    cmp score, 10
    jb setScoreZero
    sub score, 10
    jmp nextCollisionCheck
setScoreZero:
    mov score, 0
nextCollisionCheck:
    inc esi
    jmp checkObstacleCollision
obstacleCollisionDone:   
    cmp scrollStep, 1
    jne skipObstacleMovement
    pushad
    mov esi, 0
obstacleMoveLoop:
    cmp esi, obstacleCount
    jge obstaclesMoved
    cmp obstacleVisible[esi], 1
    je moveObstacle
    cmp obstacleSpawned[esi], 1
    je nextObstacle
    mov eax, raceDistance
    cmp eax, obstacleDistance[esi*4]
    jb nextObstacle
    mov obstacleVisible[esi], 1
    mov obstacleSpawned[esi], 1
    mov yObstaclePos[esi], 1
    jmp nextObstacle
moveObstacle:
    mov dl, xObstaclePos[esi]
    mov dh, yObstaclePos[esi]
    call EraseCell
    inc yObstaclePos[esi]
    cmp yObstaclePos[esi], 29
    jle nextObstacle
    mov obstacleVisible[esi], 0
nextObstacle:
    inc esi
    jmp obstacleMoveLoop
obstaclesMoved:
    popad
    skipObstacleMovement:
    mov esi, 0
spawnCheckLoop:
    cmp esi, coinCount
    jge spawnCoinsDone
    cmp coinSpawned[esi], 1
    je nextSpawnCheck
    mov eax, raceDistance
    cmp eax, coinDistance[esi*4]
    jb nextSpawnCheck
    mov coinSpawned[esi], 1
    mov coinVisible[esi], 1
    mov yCoinPos[esi], 1
nextSpawnCheck:
    inc esi
    jmp spawnCheckLoop
spawnCoinsDone:
   mov esi, 0
spawnBoosterLoop:
    cmp esi, 2
    jge spawnBoostersDone
    cmp boosterSpawned[esi], 1
    je nextBoosterSpawn
    mov eax, raceDistance
    cmp eax, boosterDistance[esi*4]
    jb nextBoosterSpawn
    mov boosterSpawned[esi], 1
    mov boosterVisible[esi], 1
    mov yBoosterPos[esi], 1
nextBoosterSpawn:
    inc esi
    jmp spawnBoosterLoop
spawnBoostersDone:
    cmp finishLineSpawned, 1
    je moveFinishLine
    mov eax, lapDistance
    sub eax, 19
    cmp raceDistance, eax
    jb drawFinishLine
    mov finishLineVisible, 1
    mov finishLineSpawned, 1
    mov finishLineY, 1
    jmp drawFinishLine
moveFinishLine:
    cmp finishLineVisible, 1
    jne drawFinishLine
    cmp scrollStep, 1
    jne drawFinishLine   
    cmp finishLineY, 29
    ja drawFinishLine
    mov al, finishLineY
    mov laneY, al   
    mov dl, 39
    mov dh, laneY
    call Gotoxy   
    mov eax, lightgray + (gray * 16)
    call SetTextColor
    mov ecx, 42
restoreRoad:
    mov al, ' '
    call WriteChar
    loop restoreRoad
    mov al, laneY
    add al, scrollOffset
    and al, 1
    cmp al, 0
    jne roadRestored  
    mov laneX, 42
restoreLanes:
    mov dl, laneX
    mov dh, laneY
    call Gotoxy
    mov eax, black + (gray * 16)
    call SetTextColor
    mov al, '|'
    call WriteChar
    add laneX, 4
    cmp laneX, 81
    jl restoreLanes
roadRestored:
    inc finishLineY
    drawFinishLine:
    call DrawLapLine
    call DrawPlayer   
    mov esi, 0
coinCheckLoop:
    cmp esi, coinCount
    jge coinsChecked
    cmp coinVisible[esi], 1
    jne nextCoinCheck
    mov al, xPos
    cmp al, xCoinPos[esi]
    jne nextCoinCheck
    mov al, yPos
    cmp al, yCoinPos[esi]
    jne nextCoinCheck
    add score, 10
    inc coinsCollected
    mov coinVisible[esi], 0
nextCoinCheck:
    inc esi
    jmp coinCheckLoop
coinsChecked:
    mov esi, 0
playerBoosterCheck:
    cmp esi, 2
    jge playerBoostersChecked
    cmp boosterVisible[esi], 1
    jne nextPlayerBooster
    mov al, xPos
    cmp al, xBoosterPos[esi]
    jne nextPlayerBooster
    mov al, yPos
    cmp al, yBoosterPos[esi]
    jne nextPlayerBooster
    mov boosterVisible[esi], 0
    mov playerBoostTimer, 60
nextPlayerBooster:
    inc esi
    jmp playerBoosterCheck
playerBoostersChecked:
	mov eax,white +(black * 16)
	call SetTextColor
    mov edx,0   ;draw score
    call Gotoxy
	mov edx,OFFSET strScore
	call WriteString
	mov eax,score
    call WriteDec
    mov al, ' '
    mov ecx, 3
clearScoreSpace:
    call WriteChar
    loop clearScoreSpace
    call crlf
    mov edx, OFFSET strDistance
    call WriteString
    mov eax, raceDistance
    call WriteDec
    mov dl, 0
    mov dh, 2
    call Gotoxy
    mov edx, OFFSET strLap
    call WriteString        
    movzx eax, lapCount
    call WriteDec
    mov al, '/'
    call WriteChar      
    mov eax, 3
    call WriteDec
    mov dl, 0
    mov dh, 3
    call Gotoxy
    mov eax, white + (black * 16)
    call SetTextColor
    mov edx, OFFSET strPlayerLabel
    call WriteString
    mov edx, OFFSET playerName
    call WriteString
    mov dl, 0
    mov dh, 4
    call Gotoxy
    mov edx, OFFSET strPersonalBest
    call WriteString
    mov eax, playerBestScore
    call WriteDec
    call DrawCoin	; Check lap completion
    cmp finishLineVisible, 1
    jne continueRace
    mov eax, lapDistance
    imul eax, 1000
    cmp playerProgress, eax
    jb continueRace
    add score, 50
    mov finishLineVisible, 0
    cmp lapCount, 3
    je lapComplete 
    inc lapCount
    add lapDistance, 150   
    ; Erase finish line at the bottom
    mov dl, 39
    mov dh, finishLineY
    call Gotoxy
    mov eax, lightgray + (gray * 16)
    call SetTextColor
    mov ecx, 42
eraseLapLine:
    mov al, ' '
    call WriteChar
    loop eraseLapLine
    mov finishLineVisible, 0
    mov finishLineSpawned, 0
    mov finishLineY, 1
    call ResetLapObjects
continueRace:
	call Readkey
	jz nokey
	mov inputChar,al
    cmp inputChar,"x"
    je startScreen
    cmp inputChar,"p"
    je pauseGame
	cmp inputChar,"w"
	je moveUp
	cmp inputChar,"s"
	je moveDown
	cmp inputChar,"a"
	je moveLeft
	cmp inputChar,"d"
	je moveRight
    jmp gameLoop
	moveUp:
    cmp playerBaseRow, 1
    jle gameLoop
    dec playerBaseRow
    jmp gameLoop
moveDown:
    cmp playerBaseRow, 28
    jge gameLoop
    inc playerBaseRow
    jmp gameLoop
moveLeft:
    cmp xPos, 39
    jle leftBoundaryHit
    call UpdatePlayer
    dec xPos
   mov boundaryHitLatch, 0
    call DrawPlayer
    jmp gameLoop
leftBoundaryHit:
    cmp boundaryHitLatch, 1
    je gameLoop
    mov boundaryHitLatch, 1
    mov playerSlowTimer, 60
    inc boundaryHitCount
    add totalPenalties, 5
    cmp score, 5
    jb leftBoundaryZero
    sub score, 5
    jmp gameLoop
leftBoundaryZero:
    mov score, 0
    jmp gameLoop
moveRight:
    cmp xPos, 80
    jge rightBoundaryHit
    call UpdatePlayer
    inc xPos
    mov boundaryHitLatch, 0
    call DrawPlayer
    jmp gameLoop
rightBoundaryHit:
    cmp boundaryHitLatch, 1
    je gameLoop
    mov boundaryHitLatch, 1
    mov playerSlowTimer, 60
    inc boundaryHitCount
    add totalPenalties, 5
    cmp score, 5
    jb rightBoundaryZero
    sub score, 5
    jmp gameLoop
rightBoundaryZero:
    mov score, 0
    jmp gameLoop
nokey:
	jmp gameloop
pauseGame:
    mov eax, yellow
    call SetTextColor
    mov dl, 39
    mov dh, 5
    call Gotoxy
    mov edx, OFFSET strPauseMessage
    call WriteString
pauseInput:
    call ReadChar
    cmp al, 'p'
    je resumeRace
    cmp al, 'x'
    je startScreen
    jmp pauseInput
resumeRace:
    mov dl, 39
    mov dh, 5
    call Gotoxy
    mov eax, lightgray + (gray * 16)
    call SetTextColor
    mov ecx, 42
    mov al, ' '
clearPauseMessage:
    call WriteChar
    loop clearPauseMessage
    jmp gameLoop
 lapComplete:
    mov eax, finishCount
    mov finishingOrder[eax], 0
    inc finishCount
    call WaitForOpponents
    mov esi, 0
findPlayerPosition:
    cmp esi, 5
    jge positionFound
    cmp finishingOrder[esi], 0
    je positionFound
    inc esi
    jmp findPlayerPosition
positionFound:
    mov eax, esi
    inc eax
    mov playerPosition, eax
    cmp playerPosition, 1
    je firstPlaceBonus
    cmp playerPosition, 2
    je secondPlaceBonus
    cmp playerPosition, 3
    je thirdPlaceBonus
    cmp playerPosition, 4
    je fourthPlaceBonus
    jmp showResults
firstPlaceBonus:
    add score, 200
    jmp showResults
secondPlaceBonus:
    add score, 150
    jmp showResults
thirdPlaceBonus:
    add score, 100
    jmp showResults
fourthPlaceBonus:
    add score, 50
showResults:
    call UpdatePlayerRecord
    mov eax, white + (black * 16)
    call SetTextColor
    call Clrscr
    call DrawCheckerBorder
    mov eax, yellow + (black * 16)
    mov dl, 30
    mov dh, 2
    mov bl, 60
    mov bh, 5
    call DrawBox
    mov eax, yellow
    mov dl, 49
    mov dh, 3
    mov esi, OFFSET ui67
    call PrintAt
    cmp playerPosition, 1
    je ui_msgWin
    cmp playerPosition, 3
    jbe ui_msgPodium
    mov eax, lightcyan
    mov dl, 37
    mov dh, 5
    mov esi, OFFSET ui68
    call PrintAt
    jmp ui_msgDone
ui_msgWin:
    mov eax, lightgreen
    mov dl, 39
    mov dh, 5
    mov esi, OFFSET ui69
    call PrintAt
    jmp ui_msgDone
ui_msgPodium:
    mov eax, yellow
    mov dl, 44
    mov dh, 5
    mov esi, OFFSET ui70
    call PrintAt
ui_msgDone:
    mov eax, lightcyan + (black * 16)
    mov dl, 14
    mov dh, 8
    mov bl, 46
    mov bh, 13
    call DrawBox
    mov eax, lightcyan
    mov dl, 31
    mov dh, 9
    mov esi, OFFSET ui71
    call PrintAt
    mov eax, lightcyan + (black * 16)
    mov dl, 14
    mov dh, 10
    mov esi, OFFSET ui72
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 11
    mov esi, OFFSET ui73
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 12
    mov esi, OFFSET ui74
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 13
    mov esi, OFFSET ui75
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 14
    mov esi, OFFSET ui76
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 15
    mov esi, OFFSET ui77
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 16
    mov esi, OFFSET ui78
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 17
    mov esi, OFFSET ui79
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 18
    mov esi, OFFSET ui80
    call PrintAt
    mov eax, lightgray
    mov dl, 18
    mov dh, 19
    mov esi, OFFSET ui81
    call PrintAt
    mov eax, lightcyan
    call SetTextColor
    mov dl, 38
    mov dh, 11
    call Gotoxy
    mov edx, OFFSET playerName
    call WriteString
    mov eax, white
    mov dl, 38
    mov dh, 12
    movzx ebx, levelNumber
    call PrintNumAt
    mov eax, yellow
    mov dl, 38
    mov dh, 13
    mov ebx, score
    call PrintNumAt
    mov eax, yellow
    mov dl, 38
    mov dh, 14
    mov ebx, coinsCollected
    call PrintNumAt
    mov eax, lightred
    mov dl, 38
    mov dh, 15
    mov ebx, totalPenalties
    call PrintNumAt
    mov eax, lightred
    mov dl, 38
    mov dh, 16
    mov ebx, collisionCount
    call PrintNumAt
    mov eax, lightred
    mov dl, 38
    mov dh, 17
    mov ebx, boundaryHitCount
    call PrintNumAt
    mov eax, lightgreen
    call SetTextColor
    mov dl, 38
    mov dh, 18
    call Gotoxy
    mov eax, playerPosition
    call WriteDec
    mov edx, OFFSET strResultOf
    call WriteString
    mov eax, yellow
    mov dl, 38
    mov dh, 19
    mov ebx, highScore
    call PrintNumAt
    mov eax, lightgreen
    call SetTextColor
    mov dl, 44
    mov dh, 19
    call Gotoxy
    mov edx, OFFSET highScoreName
    call WriteString
    mov eax, yellow + (black * 16)
    mov dl, 62
    mov dh, 8
    mov bl, 44
    mov bh, 13
    call DrawBox
    mov eax, yellow
    mov dl, 77
    mov dh, 9
    mov esi, OFFSET ui82
    call PrintAt
    mov eax, yellow + (black * 16)
    mov dl, 62
    mov dh, 10
    mov esi, OFFSET ui83
    call PrintAt
    mov resIdx, 0
ui_orderLoop:
    cmp resIdx, 5
    jge ui_orderDone
    mov eax, resIdx
    add eax, eax
    add eax, 11
    mov dh, al
    mov dl, 70
    call Gotoxy
    mov ebx, resIdx
    movzx eax, rankColors[ebx]
    call SetTextColor
    mov eax, resIdx
    inc eax
    call WriteDec
    mov al, '.'
    call WriteChar
    mov al, ' '
    call WriteChar
    mov ebx, resIdx
    movzx ebx, finishingOrder[ebx]
    movzx eax, racerColors[ebx]
    call SetTextColor
    mov edx, racerNames[ebx*4]
    call WriteString
    mov ebx, resIdx
    cmp finishingOrder[ebx], 0
    jne ui_orderNext
    mov eax, lightgreen
    call SetTextColor
    mov edx, OFFSET strYouTag
    call WriteString
ui_orderNext:
    inc resIdx
    jmp ui_orderLoop
ui_orderDone:
    mov eax, yellow + (black * 16)
    mov dl, 38
    mov dh, 22
    mov bl, 44
    mov bh, 5
    call DrawBox
    cmp levelNumber, 1
    jne ui_noNextOption
    mov eax, lightgreen
    mov dl, 44
    mov dh, 23
    mov esi, OFFSET ui7
    call PrintAt
    mov eax, white
    mov dl, 49
    mov dh, 23
    mov esi, OFFSET ui84
    call PrintAt
ui_noNextOption:
    mov eax, lightgreen
    mov dl, 44
    mov dh, 24
    mov esi, OFFSET ui9
    call PrintAt
    mov eax, white
    mov dl, 49
    mov dh, 24
    mov esi, OFFSET ui85
    call PrintAt
    mov eax, lightgreen
    mov dl, 44
    mov dh, 25
    mov esi, OFFSET ui11
    call PrintAt
    mov eax, white
    mov dl, 49
    mov dh, 25
    mov esi, OFFSET ui86
    call PrintAt
resultInput:
    mov eax, yellow
    mov dl, 51
    mov dh, 28
    mov esi, OFFSET ui15
    call PrintAt
    call ReadChar
    cmp al, '1'
    je checkNextLevel
    cmp al, '2'
    je raceAgain
    cmp al, '3'
    je startScreen
    jmp resultInput
checkNextLevel:
    cmp levelNumber, 1
    je nextLevel
    jmp resultInput
nextLevel:
    mov levelNumber, 2
    jmp startGame
raceAgain:
    mov score, 0
    mov coinsCollected, 0
    mov totalPenalties, 0
    mov collisionCount, 0
    mov boundaryHitCount, 0
     mov levelNumber, 1
    jmp startGame
exitGame:
	exit
main ENDP
DrawLaneMarkings PROC
    pushad
    cmp scrollStep, 1
    jne startDrawing
    inc scrollOffset
    cmp scrollOffset, 2
    jb startDrawing
    mov scrollOffset, 0
startDrawing:
    mov laneY, 0
outerLoop:
    mov laneX, 42
innerLoop:
    mov dl, laneX
    mov dh, laneY
    call Gotoxy
    mov al, laneY
    add al, scrollOffset
    and al, 1 ; check if it is even or odd
    cmp al, 0
    jne skipLine
    mov eax, black + (Gray * 16)
    call SetTextColor
    mov al, '|'
    call WriteChar
    jmp nextColumn
skipLine:
    mov eax, lightgray + (Gray * 16)
    call SetTextColor
    mov al, ' '
    call WriteChar
nextColumn:
    add laneX, 4
    cmp laneX, 81
    jl innerLoop
    inc laneY
    cmp laneY, 30
    jl outerLoop
    popad
    ret
DrawLaneMarkings ENDP
DrawCoin PROC
    pushad
    mov esi, 0
drawCoinLoop:
    cmp coinVisible[esi], 1
    jne nextCoin
    mov dl, xCoinPos[esi]
    mov dh, yCoinPos[esi]
    call Gotoxy
    mov eax, yellow + (gray * 16)
    call SetTextColor
    mov al, '$'
    call WriteChar
nextCoin:
    inc esi
    cmp esi, coinCount
    jl drawCoinLoop
mov esi, 0
drawBoosterLoop:
    cmp esi, 2
    jge boostersDrawingDone
    cmp boosterVisible[esi], 1
    jne nextDrawingBooster
    mov dl, xBoosterPos[esi]
    mov dh, yBoosterPos[esi]
    call Gotoxy
    mov eax, cyan + (gray * 16)
    call SetTextColor
    mov al, '+'
    call WriteChar
nextDrawingBooster:
    inc esi
    jmp drawBoosterLoop
boostersDrawingDone:
    mov esi, 0
drawObstacleLoop:
    cmp esi, obstacleCount
    jge drawingObjectsDone
    cmp obstacleVisible[esi], 1
    jne nextDrawingObstacle
    mov dl, xObstaclePos[esi]
    mov dh, yObstaclePos[esi]
    call Gotoxy
    mov eax, red + (gray * 16)
    call SetTextColor
    mov al, '#'
    call WriteChar
nextDrawingObstacle:
    inc esi
    jmp drawObstacleLoop
drawingObjectsDone:
    popad
    ret
DrawCoin ENDP
DrawPlayer PROC
    pushad
    mov dl, xPos
    mov dh, yPos
    call Gotoxy
    mov eax, white + (red * 16)
    call SetTextColor
    mov al, 'P'
    call WriteChar
    mov esi, 0
drawOpponentLoop:
    cmp esi, 4
    jge drawingDone
    cmp opponentVisible[esi], 1
    jne skipOpponent
    mov dl, xOpponentPos[esi]
    mov dh, yOpponentPos[esi]
    call Gotoxy
    cmp esi, 0
    jne checkOpponent2
    mov eax, black + (yellow * 16)
    mov bl, '1'
    jmp drawOpponent
checkOpponent2:
    cmp esi, 1
    jne checkOpponent3
    mov eax, black + (cyan * 16)
    mov bl, '2'
    jmp drawOpponent
checkOpponent3:
    cmp esi, 2
    jne checkOpponent4
    mov eax, black + (green * 16)
    mov bl, '3'
    jmp drawOpponent
checkOpponent4:
    mov eax, black + (magenta * 16)
    mov bl, '4'
drawOpponent:
    call SetTextColor
    mov al, bl
    call WriteChar
skipOpponent:
    inc esi
    jmp drawOpponentLoop
drawingDone:
    popad
    ret
DrawPlayer ENDP
UpdatePlayer PROC	
	mov dl,xPos
	mov dh,yPos
	call Gotoxy
    mov al, yPos
    add al,scrolloffset
    and al, 1
    cmp al, 0
    je keepLine
    mov eax, lightgray + (gray * 16)
    call SetTextColor
    mov al, ' '
    call WriteChar
    ret
	keepLine:
    mov al, xPos
    sub al, 42
    and al, 3
    cmp al, 0
    jne normalRoad
    mov eax, black + (gray * 16)
    call SetTextColor
    mov al, '|'
    call WriteChar
    ret
normalRoad:
    mov eax, lightgray + (gray * 16)
    call SetTextColor
    mov al, ' '
    call WriteChar
    ret	
UpdatePlayer ENDP
DrawLapLine PROC
    pushad
    cmp finishLineVisible, 1
    jne finishLineDone
    cmp finishLineY, 29
    ja finishLineDone
    mov dl, 39
    mov dh, finishLineY
    call Gotoxy
    mov eax, white + (black * 16)
    call SetTextColor
    mov ecx, 42
drawFinish:
    mov al, '='
    call WriteChar
    loop drawFinish
finishLineDone:
    popad
    ret
DrawLapLine ENDP
ResetLapObjects PROC
    pushad
    mov esi, 0      ;reset 8 coins
resetCoins:
    cmp esi, coinCount
    jge resetObstacles
    cmp coinVisible[esi], 1
    jne coinNotVisible
    mov dl, xCoinPos[esi]
    mov dh, yCoinPos[esi]
    call EraseCell
coinNotVisible:
    mov coinVisible[esi], 0
    mov coinSpawned[esi], 0
generateNewCoinX:
    mov eax, 42
    call RandomRange
    add eax, 39
    mov bl, al
    sub bl, 42
    and bl, 3
    cmp bl, 0
    je generateNewCoinX
    mov xCoinPos[esi], al
    mov eax, coinDistance[esi*4]
    add eax, 150
    mov coinDistance[esi*4], eax
    inc esi
    jmp resetCoins
resetObstacles:
    mov esi, 0
resetObstacleLoop:
    cmp esi, obstacleCount
    jge resetBoosters
    cmp obstacleVisible[esi], 1
    jne obstacleNotVisible
    mov dl, xObstaclePos[esi]
    mov dh, yObstaclePos[esi]
    call EraseCell
obstacleNotVisible:
    mov obstacleVisible[esi], 0
    mov obstacleSpawned[esi], 0
generateNewObstacleX:
    mov eax, 42
    call RandomRange
    add eax, 39
    mov bl, al
    sub bl, 42
    and bl, 3
    cmp bl, 0
    je generateNewObstacleX
    mov xObstaclePos[esi], al
    mov eax, obstacleDistance[esi*4]
    add eax, 150
    mov obstacleDistance[esi*4], eax
    inc esi
    jmp resetObstacleLoop
resetBoosters:
    mov esi, 0
resetBoosterLoop:
    cmp esi, 2
    jge resetDone
    cmp boosterVisible[esi], 1
    jne boosterNotVisible
    mov dl, xBoosterPos[esi]
    mov dh, yBoosterPos[esi]
    call EraseCell
boosterNotVisible:
    mov boosterVisible[esi], 0
    mov boosterSpawned[esi], 0
generateNewBoosterX:
    mov eax, 42
    call RandomRange
    add eax, 39
    mov bl, al
    sub bl, 42
    and bl, 3
    cmp bl, 0
    je generateNewBoosterX
    mov xBoosterPos[esi], al
    cmp esi, 0
    jne generateSecondBoosterDistance
    mov eax, 75
    call RandomRange
    inc eax
    add eax, raceDistance
    jmp saveNewBoosterDistance
generateSecondBoosterDistance:
    mov eax, 55
    call RandomRange
    add eax, 76
    add eax, raceDistance
saveNewBoosterDistance:
    mov boosterDistance[esi*4], eax
    inc esi
    jmp resetBoosterLoop
resetDone:
    popad
    ret
ResetLapObjects ENDP
UpdateOpponentRaceProgress PROC
    pushad
    mov esi, 0
raceProgressLoop:
    cmp esi, 4
    jge raceProgressDone
    cmp opponentFinished[esi], 1
    je nextRaceOpponent
    movzx eax, BYTE PTR opponentRaceAdvance[esi]
    cmp opponentBoostTimer[esi], 0
    je checkRateSlow
    cmp opponentSlowTimer[esi], 0
    jne rateReady
    mov ebx, eax
    shr ebx, 2
    add eax, ebx
    jmp rateReady
checkRateSlow:
    cmp opponentSlowTimer[esi], 0
    je rateReady
    mov eax, 100
rateReady:
    imul eax, currentDelay
    xor edx, edx
    mov ebx, 10
    div ebx
    add opponentProgress[esi*4], eax
    cmp opponentProgress[esi*4], 450000
    jb nextRaceOpponent
    mov opponentProgress[esi*4], 450000
    mov opponentFinished[esi], 1
    mov eax, finishCount
    mov ebx, esi
    inc ebx
    mov finishingOrder[eax], bl
    inc finishCount
nextRaceOpponent:
    inc esi
    jmp raceProgressLoop
raceProgressDone:
    popad
    ret
UpdateOpponentRaceProgress ENDP
WaitForOpponents PROC
    pushad
    mov eax, yellow
    call SetTextColor
    mov dl, 38
    mov dh, 28
    call Gotoxy
    mov edx, OFFSET strWaiting
    call WriteString
    mov currentDelay, 50
waitForAll:
    cmp finishCount, 5
    jge allFinished
    mov eax, 50
    call Delay
    call UpdateOpponentRaceProgress
    jmp waitForAll
allFinished:
    popad
    ret
WaitForOpponents ENDP
startCountdown PROC
    pushad
    mov eax, lightred
    mov dl, 55
    mov esi, OFFSET cd3
    call DrawBig
    mov eax, 1000
    call Delay
    mov eax, yellow
    mov dl, 55
    mov esi, OFFSET cd2
    call DrawBig
    mov eax, 1000
    call Delay
    mov eax, lightgreen
    mov dl, 55
    mov esi, OFFSET cd1
    call DrawBig
    mov eax, 1000
    call Delay
    mov eax, lightgreen
    mov dl, 49
    mov esi, OFFSET cdGo
    call DrawBig
    mov eax, 700
    call Delay
    mov esi, 10
ui_clearCdRows:
    mov dl, 46
    mov eax, esi
    mov dh, al
    call Gotoxy
    mov eax, lightgray + (gray * 16)
    call SetTextColor
    mov ecx, 28
ui_clearCdCols:
    mov al, ' '
    call WriteChar
    loop ui_clearCdCols
    inc esi
    cmp esi, 19
    jl ui_clearCdRows
    mov scrollStep, 0
    call DrawLaneMarkings
    call DrawCoin
    call DrawPlayer
    call DrawLapLine
    popad
    ret
startCountdown ENDP
LoadHighScore PROC
    pushad
    mov highScore, 0
    mov playerBestScore, 0
    mov playerFound, 0
    mov BYTE PTR highScoreName[0], 0
    mov edx, OFFSET scoreFileName
    call OpenInputFile
    jc loadFinished
    mov fileHandle, eax
    mov eax, fileHandle
    mov edx, OFFSET highScoreText
    mov ecx, 4095
    call ReadFromFile
    mov fileBytes, eax
    mov eax, fileHandle
    call CloseFile
    mov eax, fileBytes
    mov BYTE PTR highScoreText[eax], 0
    mov esi, OFFSET highScoreText
readRecord:
    cmp BYTE PTR [esi], 0
    je loadFinished
    mov edi, OFFSET recordName
    mov ecx, 20
readRecordName:
    mov al, [esi]
    cmp al, '|'
    je recordNameDone
    cmp al, 0
    je loadFinished
    cmp al, 13
    je skipBadRecord
    cmp al, 10
    je skipBadRecord
    cmp ecx, 0
    je skipExtraName
    mov [edi], al
    inc edi
    dec ecx
skipExtraName:
    inc esi
    jmp readRecordName
recordNameDone:
    mov BYTE PTR [edi], 0
    inc esi
    xor eax, eax
readRecordScore:
    movzx ebx, BYTE PTR [esi]
    cmp ebx, '0'
    jb recordScoreDone
    cmp ebx, '9'
    ja recordScoreDone
    imul eax, 10
    sub ebx, '0'
    add eax, ebx
    inc esi
    jmp readRecordScore
recordScoreDone:
    mov recordScore, eax
    mov recordEnd, esi
    cmp eax, highScore
    jbe checkPersonalRecord
    mov highScore, eax
    mov esi, OFFSET recordName
    mov edi, OFFSET highScoreName
copyOverallName:
    mov al, [esi]
    mov [edi], al
    cmp al, 0
    je checkPersonalRecord
    inc esi
    inc edi
    jmp copyOverallName
checkPersonalRecord:
    mov esi, OFFSET recordName
    mov edi, OFFSET playerName
comparePlayerName:
    mov al, [esi]
    cmp al, [edi]
    jne playerDoesNotMatch
    cmp al, 0
    je playerRecordMatched
    inc esi
    inc edi
    jmp comparePlayerName
playerRecordMatched:
    mov playerFound, 1
    mov eax, recordScore
    cmp eax, playerBestScore
    jbe playerDoesNotMatch
    mov playerBestScore, eax
playerDoesNotMatch:
    mov esi, recordEnd
    cmp BYTE PTR [esi], 0
    je loadFinished
skipRecordLine:
    mov al, [esi]
    cmp al, 0
    je loadFinished
    inc esi
    cmp al, 10
    jne skipRecordLine
    jmp readRecord
skipBadRecord:
    mov al, [esi]
    cmp al, 0
    je loadFinished
    inc esi
    cmp al, 10
    jne skipBadRecord
    jmp readRecord
loadFinished:
    popad
    ret
LoadHighScore ENDP
AppendPlayerRecord PROC
    pushad
    cld
    mov edi, outputPtr
    mov esi, OFFSET playerName
appendName:
    mov al, [esi]
    cmp al, 0
    je appendSeparator
    stosb
    inc esi
    jmp appendName
appendSeparator:
    mov al, '|'
    stosb
    mov eax, newRecordScore ;score to decimal
    mov ebx, 10
    xor ecx, ecx
    cmp eax, 0
    jne convertNewScore
    mov al, '0'
    stosb
    jmp appendNewLine
convertNewScore:
    xor edx, edx
    div ebx
    push edx
    inc ecx
    cmp eax, 0
    jne convertNewScore
writeNewScore:
    pop eax
    add al, '0'
    stosb
    loop writeNewScore
appendNewLine:
    mov al, 13
    stosb
    mov al, 10
    stosb
    mov outputPtr, edi
    popad
    ret
AppendPlayerRecord ENDP
UpdatePlayerRecord PROC
    pushad
    call LoadHighScore
    mov outputPtr, OFFSET newFileText
    mov esi, OFFSET highScoreText
    mov playerFound, 0
updateReadLoop:
    cmp BYTE PTR [esi], 0
    je updateFileEnd
    mov lineStart, esi
    mov edi, OFFSET recordName
    mov ecx, 20
updateReadName:
    mov al, [esi]
    cmp al, '|'
    je updateNameDone
    cmp al, 0
    je updateFileEnd
    cmp al, 13
    je copyInvalidLine
    cmp al, 10
    je copyInvalidLine
    cmp ecx, 0
    je updateSkipExtraName
    mov [edi], al
    inc edi
    dec ecx
updateSkipExtraName:
    inc esi
    jmp updateReadName
updateNameDone:
    mov BYTE PTR [edi], 0
    inc esi
findRecordEnd:
    mov al, [esi]
    cmp al, 0
    je recordEndFound
    inc esi
    cmp al, 10
    jne findRecordEnd
recordEndFound:
    mov nextPtr, esi
    mov esi, OFFSET recordName
    mov edi, OFFSET playerName
updateCompareName:
    mov al, [esi]
    cmp al, [edi]
    jne recordNotCurrentPlayer
    cmp al, 0
    je updateMatchingRecord
    inc esi
    inc edi
    jmp updateCompareName
recordNotCurrentPlayer:
    mov esi, lineStart
    mov edi, outputPtr
copyOldRecord:
    cmp esi, nextPtr
    jae oldRecordCopied
    mov al, [esi]
    stosb
    inc esi
    jmp copyOldRecord
oldRecordCopied:
    mov outputPtr, edi
    mov esi, nextPtr
    jmp updateReadLoop
copyInvalidLine:
    mov esi, lineStart
copyInvalidRecord:
    mov edi, outputPtr
    mov al, [esi]
    cmp al, 0
    je updateFileEnd
    stosb
    inc esi
    mov outputPtr, edi
    cmp al, 10
    jne copyInvalidRecord
    jmp updateReadLoop
updateMatchingRecord:
    mov playerFound, 1
    mov eax, score
    cmp eax, playerBestScore
    jae useNewScore
    mov eax, playerBestScore
useNewScore:
    mov newRecordScore, eax
    call AppendPlayerRecord
    mov esi, nextPtr
    jmp updateReadLoop
updateFileEnd:
    cmp playerFound, 1
    je writeUpdatedFile
    mov eax, score
    mov newRecordScore, eax
    call AppendPlayerRecord
writeUpdatedFile:
    mov edi, outputPtr
    mov BYTE PTR [edi], 0
    mov ecx, outputPtr
    sub ecx, OFFSET newFileText
    mov fileBytes, ecx
    mov edx, OFFSET scoreFileName       ;updated file
    call CreateOutputFile
    jc updateFinished
    mov fileHandle, eax
    mov eax, fileHandle
    mov edx, OFFSET newFileText
    mov ecx, fileBytes
    call WriteToFile
    mov eax, fileHandle
    call CloseFile
    call LoadHighScore
updateFinished:
    popad
    ret
UpdatePlayerRecord ENDP
UpdatePlayerRaceProgress PROC
    pushad
    movzx eax, playerRaceAdvance
    cmp playerBoostTimer, 0
    je playerCheckSlow
    cmp playerSlowTimer, 0
    jne playerRateReady
    mov ebx, eax
    shr ebx, 2
    add eax, ebx
    jmp playerRateReady
playerCheckSlow:
    cmp playerSlowTimer, 0
    je playerRateReady
    mov eax, 100
playerRateReady:
    imul eax, 50
    xor edx, edx
    mov ebx, 10
    div ebx
    add playerProgress, eax
    popad
    ret
UpdatePlayerRaceProgress ENDP
UpdatePlayerRow PROC
    pushad
    mov eax, playerProgress
    mov ebx, raceDistance
    imul ebx, 1000
    movzx ecx, scrollTimer
    imul ecx, 500
    add ebx, ecx
    sub eax, ebx
    cdq
    mov ebx, 1000
    idiv ebx
    movzx ebx, playerBaseRow
    sub ebx, eax
    cmp ebx, 1
    jge playerRowNotTop
    mov ebx, 1
playerRowNotTop:
    cmp ebx, 28
    jle playerRowNotBottom
    mov ebx, 28
playerRowNotBottom:
    cmp bl, yPos
    je playerRowSame
    push ebx
    call UpdatePlayer
    pop ebx
    mov yPos, bl
playerRowSame:
    popad
    ret
UpdatePlayerRow ENDP
END main