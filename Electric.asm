.model small
.stack 100h
.data
    ;variables
    METER_IDS       dw 10 dup(0)
    CONS_NAMES      db 200 dup('$')
    CONN_TYPE       db 10 dup(0)
    PREV_READING    dw 10 dup(0)
    LAST_USAGE      dw 10 dup(0)
    CONS_BILL       dw 10 dup(0)
    BILL_STATUS     db 10 dup(0)
    TOTAL_COLLECTED dw 0
    
    ;Number of registered costumers
    REGISTERED db 0
    
    ;Variables when processing
    NAMES_LEN       db 10 dup(0)
    CUR_METER_ID    dw 0
    CUR_MID_INDEX   db 0
    CUR_METER_READ  dw 0
    PREV_METER_READ dw 0
    UNPAIDSUM       dw 0
    
    CONSUMPTION     dw 0
    RATE            db 0
    BASIC_CHARGE    dw 0
    SYSTEM_LOSS     dw 0
    LIFELINE_DISC   dw 0
    TOTAL_BILLDUE   dw 0

    PAYMENT         dw 0
    CHANGE          dw 0
    
    ;input buffers
    inName db 20, ?, 20 dup('$')
    inNum  db 6, ?, 6 dup(0)
    
    ;menu
    doubleBar db 10, 13, "================================================$" 
    menuTitle db 10, 13, "       8086 UTILITY METER & BILLING SYSTEM$"
    op1       db 10, 13, "[1] Register Consumer Meter Account$"
    op2       db 10, 13, "[2] Record Meter Reading & Bill$"
    op3       db 10, 13, "[3] Record Bill Payment (Cashier)$"
    op4       db 10, 13, "[4] Search Consumer Statement$"
    op5       db 10, 13, "[5] View Master Billing Summary$"
    op6       db 10, 13, "[6] Exit Program$"
    sep       db 10, 13, "------------------------------------------------$"
    chc       db 10, 13, "Enter Choice: $"

    ;Master Billing strings
    doubleBar2       db 10, 13, "===========================================================$"
    tMasterBill      db 10, 13, "              MASTER UTILITY COLLECTION SUMMARY$"
    sep2             db 10, 13, "-----------------------------------------------------------$"
    masterColumns    db 10, 13, "ID    CONSUMER NAME         TYPE    USAGE   BILL     STATUS$"
    dActiveCons      db 10, 13, "Total Active Consumers      : $"
    dTotalUnpaid     db 10, 13, "Total Unpaid Receivables    : $"
    dTotalCollec     db 10, 13, "TOTAL CASH COLLECTED        : $"
    
    ;get input prompts
    prmptMeterID  db 10, 13,     "Enter Meter ID (1001-9999): $"
    prmptCusName  db 10, 13,     "Enter Consumer Name (Max 19 chars): $"
    prmptConType  db 10, 13,     "Select Connection [1-Residential, 2-Commercial]: $"
    prmptIntMeter db 10, 13,     "Enter Initial Meter Reading (0-5000): $"
    
    prmptCurMeter db 10, 13,     "Enter Current Meter Reading (0-9999): $" 
    prmptAnyChar  db 10, 13,     "Please enter any character to continue....$"
    prmptCashTen  db 10, 13,     "Enter Cash Tendered: $"

    ;Display Details
    dConsumer db "Consumer: $"
    dVerBar   db " | $"
    dType     db "Type: $"
    dResi     db "Residential$"
    dComm     db "Commercial$"
    dPrevRead db "Prev Reading: $"
    dArrow    db " -> $"
    dUnits    db "units$"
    dPaid     db "PAID$"
    dUnpaid   db "UNPAID$"
    dAmDUE    db "Amount Due: $"
    dResShort db "Res$"
    dComShort db "Com$"
    dBUnpaid  db " [UNPAID]$"
    dLifeDisc db " (25% Lifeline)$"
    
    tBillStatement db 10, 13, "         UTILITY BILLING STATEMENT$"
    tConsStatement db 10, 13, "         CONSUMER STATEMENT OF ACCOUNT$"
    dMID           db 10, 13, "Meter ID          : $"
    dConsName      db 10, 13, "Consumer Name     : $"
    dConnType      db 10, 13, "Connection Type   : $"
    dMeterReading  db 10, 13, "Meter Reading     : $"
    dBasicCharge   db 10, 13, "Basic Charge      : $"
    dSystemCharge  db 10, 13, "System Charge     : $"
    dLinelineDisc  db 10, 13, "Lifeline Disc.    : $"
    dTotalDue      db 10, 13, "TOTAL AMOUNT DUE  : $"
    
    dLatestReading db 10, 13, "Latest Reading    : $"
    dLastUsage     db 10, 13, "Last Usage        : $"
    dCurrentBill   db 10, 13, "Current Bill      : $"
    dPaymentStatus db 10, 13, "Payment Status    : $"

    dChangeDue     db 10, 13, "CHANGE DUE: $"
    
    
    
    ;Success Messages
    regisSuc   db 10, 13, "[OK] Consumer Meter Account $"
    regis      db         " registered.$"
    
    billSuc    db 10, 13, "[OK] Bill generated. Previous reading updated to $"
    
    billPaySuc db 10, 13, "[OK] Payment settled. Account $"
    markedPaid db         " marked as PAID.$"
    
    ;newline
    newline db 10, 13, "$"
    
    
    ;Errors and invalid details
    chcErr       db 10, 13, "--Invalid Choice, please only input digits 1-6.", 10, 13, '$'
    regisFullErr db 10, 13, "--Registration is full, unable to register more.", 10, 13, '$'
    conTypeErr   db 10, 13, "--Invalid Connection Type, please only digits 1-2.", 10, 13, '$'
    MIDRangeErr  db 10, 13, "--Invalid Meter ID, please input only numbers 1001-9999", 10, 13, '$'
    dupMIDErr    db 10, 13, "--Inputted Meter ID already Registered, please input different one", 10, 13, '$'
    intMeterErr  db 10, 13, "--Invalid Input, please input only numbers 0 to 5000", 10, 13, '$'
    noNameErr    db 10, 13, "--No name entered, please input name", 10, 13, '$'
    charLenErr   db 10, 13, "--Too many characters entered, only 19 characters", 10, 13, '$'
    MIDNotFound  db 10, 13, "--Meter ID not found", 10, 13, '$'
    
    curMeterErr  db 10, 13, "--Invalid Input, please input only numbers 0 to 9999", 10, 13, '$'
    rollBackErr  db 10, 13, "--Current Reading must be greater than or equal to the Previous Reading, meter readings cannot roll backward.", 10, 13, '$'
    nanErr       db 10, 13, "--Invalid Input, please input only numbers", 10, 13, '$'
    
    alreadyPaid  db 10, 13, "--Bill is currently already paid", 10, 13, '$'
    noBillYet    db 10, 13, "--No Bill yet", 10, 13, '$'
    InsufiPay    db 10, 13, "--Insufficient payment amount", 10, 13, '$'

    overflowErr  db 10, 13, "--Overflow Error, current reading rejected, please input a smaller reading increment and pay until your current reading", 10, 13, '$'
    callOverFlow db 10, 13, "--Overflow Error, please input a number less than or equal to 65,535", 10, 13, '$'
    callLeadZero db 10, 13, "--Inputted number has leading zeros, please input only numbers with no leading zeros", 10, 13, '$'


.code
main PROC
    mov ax, 0003h
    int 10h
    
    mov ax, @data
    mov ds, ax
    
    programLoop:
    call menu
    
    ;process the menu choice
    cmp al, 31h
    je ch1               
            
    cmp al, 32h
    je ch2
    
    cmp al, 33h
    je ch3
    
    cmp al, 34h
    je ch4
    
    cmp al, 35h
    je ch5
    
    cmp al, 36h
    je ch6
    
    ;Choices logic  
    
    ch1:
    call regisCostumer
    jmp programLoop 
    
    ch2:
    ;CODE FOR Record Meter Reading & Bill
    call recMetRed_Bill
    jmp programLoop
    
    ch3:
    ;CODE FOR Record Bill Payment (Cashier)
    call billPayment
    jmp programLoop
    
    ch4:
    ;CODE FOR Search Consumer Statement
    call consStatement
    jmp programLoop
    
    ch5:
    ;CODE FOR View Master Billing Summary
    call masterBill
    jmp programLoop
    
    
    ;Exit Program
    ch6:
    mov ax, 4c00h
    int 21h        
main ENDP
    
menu PROC
    lea dx, [doubleBar]
    call print
    lea dx, [menuTitle]
    call print    
    lea dx, [doubleBar]
    call print    
    lea dx, [op1]
    call print    
    lea dx, [op2]
    call print    
    lea dx, [op3]
    call print    
    lea dx, [op4]
    call print    
    lea dx, [op5]
    call print    
    lea dx, [op6]
    call print    
    lea dx, [sep]
    call print
    
    getChoice:
    lea dx, [chc]
    call print
    
    mov ah, 01h
    int 21h
    
    cmp al, 31h
    jl invalidChoice
    
    cmp al, 36h
    jg invalidChoice
    
    ret
    
    invalidChoice:
        lea dx, [chcErr]
        mov ah, 09h
        int 21h    
    
    jmp getChoice 
menu ENDP

regisCostumer PROC
    call nw

    ;Check if registration is full
    ;Should be less than 10
    mov ax, 0
    mov al, [REGISTERED]
    
    cmp al, 10
    jl regisNotFull
        ;Registration is full
        lea dx, [regisFullErr]
        call print
        jmp rpEnd
    regisNotFull:

    ;Prompt for Meter ID
    rpMeterID:
        lea dx, [prmptMeterID]
        call print
        call inputNum
        jnc rpMIDCallNoErr ;Check if call inputNum returned errors
            ;Invalid Meter ID Error
            rpInvalidMID:
            lea dx, [MIDRangeErr]
            call print
            jmp rpMeterID
        rpMIDCallNoErr:
        
        ;check if input is in 1001-9999
        cmp ax, 1001
        jl rpInvalidMID
        cmp ax, 9999
        jg rpInvalidMID
        
        ;check if duplicate
        mov bx, ax          ;Store the MID
        call findMID        ;Call findMID to get index in ax
        
        cmp ax, -1          ;-1 means no duplicates, since it was not found
        je rpNoDup
            ;Duplicate was found error
            rpDupMIDErr:
            lea dx, [dupMIDErr]
            call print
            jmp rpEnd
        rpNoDup:
        mov ax, bx
        
        ;store the id        
        mov bx, 0
        mov bl, [REGISTERED]
        shl bx, 1
        
        mov [METER_IDS+bx], ax 
    
    ;Prompt Customer name
    rpCustName:
        lea dx, [prmptCusName]
        call print
        
        lea dx, [inName]
        mov ah, 0Ah
        int 21h
        
        mov cx, 0
        mov cl, [inName+1]
        
        ;Validate character length
        cmp cl, 0
        jne rpHasName
            ;No inputted name error
            lea dx, [noNameErr]
            call print
            jmp rpCustName
        rpHasName:
        
        ;Check character length so it doesn't cause an overflow
        ;or overwrite
        cmp cl, 19
        jle rpValidCharLen
            ;Error to say user entered too many characters
            lea dx, [charLenErr]
            call print
            jmp rpCustName
        rpValidCharLen:
        
        ;Store Name String Length
        mov bx, 0
        mov bl, [REGISTERED]
        
        mov [NAMES_LEN+bx], cl 
        
        ;Store entered name
        lea bx, [inName+2]
        mov si, bx
        
        ;Calculate offset CONS_NAMES[i] = [CONS_NAMES] + (i * 20)
        mov ax, 0
        mov al, [REGISTERED] 
        mov dx, 0
        mov bx, 20
        
        mul bx
        
        lea bx, [CONS_NAMES]
        add bx, ax
        mov di, bx
        
        ;Copy string to destination array
        mov ax, 0
        mov al, [inName+1]
        mov bx, 0
        
        rpStrCopy:
        cmp bx, ax
        jge rpStrCopyEnd ;for(bx=0; bx < ax; bx++)
              
            mov dl, [si+bx]
            mov [di+bx], dl 
            
            add bx, 1        
        jmp rpStrCopy
        rpStrCopyEnd:
        
        ;Add $ at the end to end string
        mov ax, '$'
        mov [di+bx], al
        

    ;Prompt Connection type
    rpConType:
        lea dx, [prmptConType]
        call print
        
        mov ah, 01h
        int 21h
        
        ;Validate input
        cmp al, 31h
        jl rpConTypeErr
        cmp al, 32h
        jg rpConTypeErr

        jmp rpValidConType
            ;Invalid Connection Type
            rpConTypeErr:
            lea dx, [conTypeErr]
            call print
            jmp rpConType
        rpValidConType:
        
        sub al, 30h
        
        ;store connection type
        mov bx, 0
        mov bl, [REGISTERED]
        
        mov [CONN_TYPE+bx], al  
    
    ;Prompt Initial Meter Reading
    rpIntMeter:
        lea dx, [prmptIntMeter]
        call print
        
        call inputNum
        jnc rpIntMCallNoErr ;Check if call inputNum returned errors
            
            ;Invalid Input, not a number
            cmp ax, -1
            jne rpValidIntMet
                rpIntMeterErr:
                ;Invalid Initial Meter
                lea dx, [intMeterErr]
                call print
                jmp rpIntMeter
            rpValidIntMet:      

            ;Handle leading 0 err and overflowErr
            call inputNumErrs
            jmp rpIntMeter

        rpIntMCallNoErr:    
        
        ;validate 
        cmp ax, 0
        jl rpIntMeterErr 
        
        cmp ax, 5000
        jg rpIntMeterErr
        
        ;Store Initial Meter Reading
        mov bx, 0
        mov bl, [REGISTERED]
        shl bx, 1
        
        mov [PREV_READING+bx], ax 
         
    
    ;Success      
    lea dx, [regisSuc]
    call print
    
    mov bx, 0
    mov bl, [REGISTERED]
    shl bx, 1           
    
    mov ax, [METER_IDS+bx]
    call printNum
    
    lea dx, [regis]
    call print
    
    ;Add 1 to registered
    add [REGISTERED], 1
    
    rpEnd:
    call anyCharToContinue    
    ret        
regisCostumer ENDP

recMetRed_Bill PROC 
    call nw
    
    rmPrmptMID:
    lea dx, [prmptMeterID]
    call print
    
    call inputNum
    jnc rmNoMIDCallErr ;Check if call inputNum returned errors
        ;Invalid Meter ID Error
        lea dx, [MIDRangeErr]
        call print
        jmp rmPrmptMID
    rmNoMIDCallErr:
    
    mov [CUR_METER_ID], ax
    
    call findMID
    
    ;If not found
    cmp ax, -1
    jne rmbMIDFound
        
        ;Meter ID not Found Error
        mov [CUR_METER_ID], 0
    
        lea dx, [MIDNotFound]
        call print
        jmp recMRBEnd

    rmbMIDFound:
    
    mov [CUR_MID_INDEX], al
    
    ;List Details
    call nw  
    lea dx, [dConsumer]
    call print
    call getConsName
    call print
    
    lea dx, [dVerBar]
    call print
    
    lea dx, [dType]
    call print    
    call getConnType
    call connTypeString
        
    lea dx, [dVerBar]
    call print
    
    lea dx, [dPrevRead]
    call print
    call getPrevRead
    mov ax, dx
    call printNum
    
    mov [PREV_METER_READ], ax
    
    ;Get Current Meter Reading
    rmGetCurRead:
    lea dx, [prmptCurMeter]
    call print
    
    call inputNum
    jnc rmNoCurMCallErr ;Check if call inputNum returned errors
        
        cmp ax, -1
        jne validCurRead            
            ;Invalid Current Meter Reading input Error
            invalidCurRead:
            lea dx, [curMeterErr]
            call print
            jmp rmGetCurRead   
        validCurRead:

        ;Handle leading 0 err and overflowErr
        call inputNumErrs
        jmp rmGetCurRead

    rmNoCurMCallErr:
    
    
    ;Validate Current Meter Read in range 0 to 9999
    cmp ax, 0
    jl invalidCurRead  
    
    cmp ax, 9999
    jg invalidCurRead
    
    ;Check if current Meter Reading is greater than or 
    ;equal to previous Meter Reading
    mov bx, ax                                 
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getPrevRead
    
    cmp bx, dx ;(bx >= dx)
    jae noRollbackVal
        
        ;Meter Reading Rollback Error
        lea dx, [rollBackErr]
        call print
        jmp rmGetCurRead
    
    noRollbackVal:
    
    mov [CUR_METER_READ], bx
    
    ;consumption = cur_met - prev_met
    sub bx, dx
    mov [CONSUMPTION], bx
    
    mov ax, 0
    mov [RATE], al
    mov [BASIC_CHARGE], ax 
    mov [SYSTEM_LOSS], ax 
    mov [LIFELINE_DISC], ax 
    mov [TOTAL_BILLDUE], ax
    
    ;Check if Commercial Connection Type
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConnType

    cmp dl, 2
    je comRate
        
        ;Residential Rates
        ;if (consumption <= 100) {rate = 12} else {rate = 15}
        mov ax, [CONSUMPTION]
        
        cmp ax, 100
        jle ifElseRate
        
            ;else {rate = 15}
            mov bl, 15
            mov [RATE], bl       
            jmp ifElseRateEnd
            
        ifElseRate:
        mov bl, 12
        mov [RATE], bl
        
        ifElseRateEnd:
        jmp setRateENd
    
    ;Commercial Rate
    comRate:
    mov bx, 20
    mov [RATE], bl

    setRateENd:
    
    ;basic_charge = consumption * rate
    mov ax, [CONSUMPTION]
    mov bx, 0
    mov bl, [RATE]
    
    mov dx, 0
    mul bx

    ;Overflow guard
    cmp dx, 0
    je noOverflow
        hasOverflow:
        lea dx, [overflowErr]
        call print
        jmp recMRBEnd
    noOverflow:
    
    mov [BASIC_CHARGE], ax
    
    ;if (consumption > 0) {system_loss = 150}
    mov ax, [CONSUMPTION]
    
    cmp ax, 0
    jle noSystemLoss
        mov bx, 150
        mov [SYSTEM_LOSS], bx        
    noSystemLoss:
    
    ;if (residential && consumption <= 30)
    ;   {lifeline_discount = basic_charge >> 2}
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConnType
    mov ax, [CONSUMPTION]
    
    cmp dx, 1
    jne noDiscount
    cmp ax, 30
    jg noDiscount
    
        ;Discount
        mov bx, [BASIC_CHARGE]
        shr bx, 2
        mov [LIFELINE_DISC], bx
    
    noDiscount:
    
    ;total_bill = basic_charge + system_charge - lifeline_discount
    mov ax, [BASIC_CHARGE]
    mov bx, [SYSTEM_LOSS]
    mov cx, [LIFELINE_DISC]
    
    add ax, bx
    jc hasOverflow ;Overflow Guard

    sub ax, cx
    
    mov [TOTAL_BILLDUE], ax
    
    ;Store the generated bill in CONS_BILL[bx]
    mov ax, [TOTAL_BILLDUE]
    mov bx, 0
    mov bl, [CUR_MID_INDEX]
    shl bx, 1
    
    mov [CONS_BILL+bx], ax
    
    ;Advance PREV_READING[bx] = Current Reading for the next billing cycle 
    mov ax, [CUR_METER_READ]
    mov [PREV_READING+bx], ax
    
    ;Store Consumption for current billing cycle
    mov ax, [CONSUMPTION]
    mov [LAST_USAGE+bx], ax
    
    ;Mark payment status as UNPAID (0)
    mov ax, 0 
    shr bx, 1 ;Shift right since it is only in bytes
    mov [BILL_STATUS+bx], al
    
    ;Utility Bill Statement Title
    call nw
    lea dx, [sep]
    call print    
    lea dx, [tBillStatement]
    call print    
    lea dx, [sep]
    call print
    
    ;Bill statement Details
    lea dx, [dMID]
    call print
    mov ax, [CUR_METER_ID]
    call printNum
    
    lea dx, [dConsName]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsName
    call print
    
    lea dx, [dConnType]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConnType
    call connTypeString
    
    lea dx, [dMeterReading]
    call print
    
    mov ax, [PREV_METER_READ]
    call printNum
    
    ;arrow
    lea dx, [dArrow]
    call print
    
    mov ax, [CUR_METER_READ]
    call printNum
    
    
    mov ah, 02h
    mov dx, ' '
    int 21h
    mov dx, '('
    int 21h
    
    mov ax, [CONSUMPTION]
    call printNum
    
    mov ah, 02h
    mov dx, ' '
    int 21h 
    
    lea dx, [dUnits]
    call print
    
    mov ah, 02h
    mov dx, ')'
    int 21h
    
    lea dx, [dBasicCharge]
    call print
    
    mov ax, [BASIC_CHARGE]
    call printNum
    
    mov ah, 02h
    mov dx, ' '
    int 21h
    mov dx, '('
    int 21h
    
    mov ax, [CONSUMPTION]
    call printNum
    
    mov ah, 02h
    mov dx, ' '
    int 21h
    mov dx, 'x'
    int 21h
    mov dx, ' '
    int 21h
    
    mov ax, 0
    mov al, [RATE]
    call printNum
    
    mov ah, 02h
    mov dx, ')'
    int 21h
    
    lea dx, [dSystemCharge]
    call print
    
    mov ax, [SYSTEM_LOSS]
    call printNum
    
    lea dx, [dLinelineDisc]
    call print
    
    mov ax, [LIFELINE_DISC]
    call printNum
    
    cmp ax, 0
    je nodLifeDisc
        ;Display (25% Lifeline) if there is discount
        lea dx, [dLifeDisc]
        call print
    nodLifeDisc:
    
    lea dx, [sep]
    call print
    lea dx, [dTotalDue]
    call print
    
    mov ax, [TOTAL_BILLDUE]
    call printNum
    
    lea dx, [dBUnpaid]
    call print
    
    lea dx, [doubleBar]
    call print
    
    ;Success
    lea dx, [billSuc]
    call print
    
    mov ax, [CUR_METER_READ]
    call printNum
    
    mov ah, 02h
    mov dx, '.'
    int 21h
    
    recMRBEnd:
    call anyCharToContinue
    ret
recMetRed_Bill ENDP

billPayment PROC
    call nw

    bpPrmptMID:
    lea dx, [prmptMeterID]
    call print
    
    call inputNum
    jnc bpNoCallErr ;Check if call inputNum returned errors          
        ;Invalid Meter ID input Error
        lea dx, [MIDRangeErr]
        call print
        jmp bpPrmptMID   
    bpNoCallErr:
    
    mov [CUR_METER_ID], ax
    
    call findMID
    
    ;If not found
    cmp ax, -1
    jne bpMIDFound
        
        ;Meter ID not Found Error
        mov [CUR_METER_ID], 0
    
        lea dx, [MIDNotFound]
        call print
        jmp bpEnd

    bpMIDFound:
    
    mov [CUR_MID_INDEX], al

    ;if (BILL_STATUS == 1) {print("Currently already paid"); jmp end}
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getBillStatus

    cmp dx, 1
    jne bpNotPaidYet
        ;Bill is currently already paid 
        lea dx, [alreadyPaid]
        call print
        jmp bpEnd 
    bpNotPaidYet:

    ;if (CONS_BILL == 0) {print("No Bill yet"); jmp end}
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsBill

    cmp dx, 0
    ja bpHasBill
        ;Bill is currently 0, meaning no bill yet 
        lea dx, [noBillYet]
        call print
        jmp bpEnd 
    bpHasBill:

    ;Display 
    ;Consumer: Name | Amount Due: 1111
    call nw

    lea dx, [dConsumer]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsName
    call print   

    lea dx, [dVerBar]
    call print

    lea dx, [dAmDUE]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsBill
    mov ax, dx
    call printNum

    ;payment = 0
    ;change = 0
    mov ax, 0
    mov [PAYMENT], ax
    mov [CHANGE], ax

    ;Get payment amount
    prmptPay: 
    lea dx, [prmptCashTen]
    call print

    call inputNum
    jnc bpNoCallPayErr ;Check if call inputNum returned errors
        
        cmp ax, -1
        jne bpValidPay
            ;Entered Payment not a number
            lea dx, [nanErr]
            call print
            jmp prmptPay
        bpValidPay:

        ;Handle leading 0 err and overflowErr
        call inputNumErrs
        jmp prmptPay

    bpNoCallPayErr:
    
    ;Validated Payment is sufficient
    mov [PAYMENT], ax
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsBill
    mov ax, [PAYMENT]    

    cmp ax, dx
    jae bpSuficientPay
        ;Payment Insufficient
        lea dx, [InsufiPay]
        call print
        jmp bpEnd
    bpSuficientPay:

    ;change = payment - CONS_BILL
    mov [PAYMENT], ax
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsBill
    mov ax, [PAYMENT]
    sub ax, dx
    mov [CHANGE], ax

    ;Change Due
    lea dx, [dChangeDue]
    call print

    mov ax, [CHANGE]
    call printNum

    ;Success
    lea dx, [billPaySuc]
    call print

    mov ax, [CUR_METER_ID]
    call printNum

    lea dx, [markedPaid]
    call print

    ;BILL_STATUS = 1
    mov bx, 0
    mov bl, [CUR_MID_INDEX]
    mov ax, 1

    mov [BILL_STATUS+bx], al

    ;TOTAL_COLLECTED += CONS_BILL
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsBill

    mov ax, [TOTAL_COLLECTED]
    add ax, dx
    mov [TOTAL_COLLECTED], ax

    bpEnd:
    call anyCharToContinue
    ret
billPayment ENDP

consStatement PROC
    call nw
    
    ;Prompt for the Meter ID to find
    csPrmptMID:
    lea dx, [prmptMeterID]
    call print
    
    call inputNum
    jnc csNoCallErr ;Check if call inputNum returned errors          
        ;Invalid Meter ID Error
        lea dx, [MIDRangeErr]
        call print
        jmp csPrmptMID   
    csNoCallErr:
    
    mov [CUR_METER_ID], ax
    
    call findMID
    
    ;If not found
    cmp ax, -1
    jne csMIDFound
        
        ;Meter ID not Found Error
        mov [CUR_METER_ID], 0
    
        lea dx, [MIDNotFound]
        call print
        jmp csEnd

    csMIDFound:
    
    mov [CUR_MID_INDEX], al
    
    ;Consumer Statement
    call nw
    
    ;Title Consumer Statement
    lea dx, [doubleBar]
    call print
    lea dx, [tConsStatement]
    call print
    lea dx, [doubleBar]
    call print
    
    ;Display Current Meter ID
    lea dx, [dMID]
    call print
    mov ax, [CUR_METER_ID]
    call printNum
    
    ;Display Meter ID Consumer Name
    lea dx, [dConsName]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsName
    call print
    
    ;Display Meter ID Connection type
    lea dx, [dConnType]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConnType
    call connTypeString 
    
    ;Display Meter ID latest recorded reading
    lea dx, [dLatestReading]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getPrevRead
    mov ax, dx
    call printNum
    
    ;Display Meter ID last consumption
    lea dx, [dLastUsage]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getLastCons
    mov ax, dx
    call printNum
    mov ah, 02
    mov dx, ' '
    int 21h
    lea dx, [dUnits] 
    call print
    
    ;Display Meter ID current bill
    lea dx, [dCurrentBill]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]    
    call getConsBill
    mov ax, dx
    call printNum
    
    ;Display Meter ID payment status
    lea dx, [dPaymentStatus]
    call print
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getBillStatus
    call billStatString

    lea dx, [doubleBar]
    call print
    
    csEnd:                    
    call anyCharToContinue
    ret
consStatement ENDP

masterBill PROC
    call nw
    
    ;Set up Master Billing Summary Table
    lea dx, [doubleBar2]
    call print
    lea dx, [tMasterBill]
    call print
    lea dx, [doubleBar2]
    call print
    lea dx, [masterColumns]
    call print
    lea dx, [sep2]
    call print

    ;CODE FOR TABLE ROWS
    mov ax, 0
    mov cx, 0
    mov cl, [REGISTERED]

    mbForLoop:
    cmp al, cl
    jge mbForLoopEnd
        call nw
        call printMasterRow
        add al, 1
    jmp mbForLoop
    mbForLoopEnd:

    lea dx, [sep2]
    call print

    lea dx, [dActiveCons]
    call print

    mov ax, 0
    mov al, [REGISTERED]
    call printNum

    lea dx, [dTotalUnpaid]
    call print

    call getUnpaidSum
    call printNum

    lea dx, [dTotalCollec]
    call print

    mov ax, [TOTAL_COLLECTED]
    call printNum

    lea dx, [doubleBar2]
    call print

    mbEnd:
    call anyCharToContinue
    ret
masterBill ENDP

;===================================================================================
;utilities

;Get number input of 5 digits max
;Return value in ax and it is the number inputted by user
;If carry flag = 1 then that means an error occured -1 = Not a number Err, -2 = leading 0 err and -3 number overflow err
inputNum PROC
    ;ax = the return value i.e number inputted or errors, also used as accumulator in processing
    ;bx = multiplier
    ;cx = bytes read from ah = 0A int 21h
    ;dx = char in buffer
    ;si = the address of buffer input
    ;di = offset from si meaning si[di] 
    ;carry flag = error indicator
    
    push bx
    push cx
    push dx
    push si
    push di

    lea dx, [inNum]
    mov ah, 0ah
    int 21h

    ;bytes_read (cx) = buffer[1]
    mov cx, 0
    mov cl, [inNum+1]

    ;if (bytes_read == 0) {return -1} not a number err
    cmp cl, 0
    jne inNumNotEmpty
        ;Output not a number error on empty input
        inNanErr:
        mov ax, -1
        stc
        jmp inputNumEnd
    inNumNotEmpty:

    ;if (bytes_read > 1 && buffer[2] == 0) {return -2} leading 0 err
    mov al, [inNum+2]

    cmp cl, 1
    jle noLeadingZero
    cmp al, 30h
    jne noLeadingZero
        ;Output a leading 0 error
        mov ax, -2
        stc
        jmp inputNumEnd
    noLeadingZero:

    ;si = buffer + 2
    ;di = 0
    ;ax = 0
    ;bx = 10

    lea si, [inNum+2]

    mov ax, 0
    mov di, ax

    mov bx, 10

    ;for(di=0; di < cx; di++)
    inNumForLoop:
    cmp di, cx
    jge inNumForEnd

        ;dl = si[di]
        add si, di
        mov dl, [si]

        ;if (dl == non a number) { return -1}
        cmp dl, 30h
        jl inNanErr
        cmp dl, 39h
        jg inNanErr

        ;Multiply accumulator ax to parse number 
        ;by shifting the digits to left in decimal
        mov dx, 0
        mul bx

        ;if (dx != 0) {return -3} overflow err
        cmp dx, 0
        je inNoOverFlow
            ;Number Overflow Error
            inOverFlowErr:
            mov ax, -3
            stc
            jmp inputNumEnd
        inNoOverFlow:

        ;Retrieve the digit and add to accumulator
        mov dl, [si]

        sub dl, 30h
        add ax, dx
        jc inOverFlowErr ;Check for overflow again

        add di, 1 ; di++
        lea si, [inNum+2] ;Make sure our buffer address is correct since we modified it earlier
    jmp inNumForLoop
    inNumForEnd:    

    clc ;Clear carry flag to say no errors occured
    
    inputNumEnd:
    pop di
    pop si
    pop dx
    pop cx
    pop bx
    ret
inputNum ENDP

;Turn integer into ascii string
;args = (ax = input Num)
printNum PROC
    push ax
    push bx
    push cx
    push dx
    
    mov cx, 0
    mov bx, 10
    
    cmp ax, 0
    je isZero
    
    getDigits:
    cmp ax, 0
    je getDigitsEnd 
        
        mov dx, 0
        div bx
        
        add dx, 30h 
        
        push dx
        
        add cx, 1
        
    
    jmp getDigits
    getDigitsEnd:
    
    
    mov ah, 02h
    pnDigits:
    cmp cx, 0
    je pnDigitsEnd
    
        pop dx
        int 21h
        sub cx, 1
    
    jmp pnDigits
    pnDigitsEnd:
    
    
    
    
    printNumEnd:
    pop dx
    pop cx
    pop bx
    pop ax
    ret
    
    isZero:
    mov dx, 30h
    
    mov ah, 02h
    int 21h
    
    jmp printNumEnd
printNum ENDP

print PROC
    push ax
    
    mov ah, 09h    
    int 21h
    
    pop ax
    ret
print ENDP

;newline
nw PROC
    push ax
    push dx
    
    lea dx, [newline]
    mov ah, 09h
    int 21h 
    
    pop dx
    pop ax
    ret
nw ENDP

;Find Meter ID and return index
;ax = Meter ID to find and returns index here too
;returns -1 if not found
findMID PROC
    push bx
    push cx
    push dx
    
    mov cx, 0
    mov cl, [REGISTERED]
    
    mov bx, 0
    
    searchMID:
    cmp bl, cl
    jge fmNotFound ;for (bl=0, bl < registered_amount; bl++)
        
        shl bx, 1             ;2x since it is 2 bytes each 
        mov dx, [METER_IDS+bx]
        shr bx, 1             ;revert 2x
        
        cmp ax, dx
        je fmFound ;if (METER_IDS[bl] == MeterID_We_Are_Looking_For)       
    
    
        add bl, 1
    jmp searchMID
    
    fmNotFound:
    mov ax, -1    
    jmp findMIDEnd
    
    fmFound:
    mov ax, bx
    jmp findMIDEnd 
    
    findMIDEnd:
    pop dx
    pop cx
    pop bx    
    ret
findMID ENDP

;args ax = index
;ret  dx = return value - word
getMeterID PROC
    push ax
    push bx
    push cx
    
    mov bx, ax
    shl bx, 1
    
    mov dx, [METER_IDS+bx]
    
    pop cx
    pop bx
    pop ax    
    ret
getMeterID ENDP

;args ax = index
;ret  dx = return value and it is an address
getConsName PROC
    push ax
    push bx
    push cx
    
    mov bx, 20
    
    mov dx, 0
    mul bx
    
    lea dx, [CONS_NAMES]
    add dx, ax
    
    pop cx
    pop bx
    pop ax
    ret
getConsName ENDP

;args ax = index
;ret  dx = return value - byte 
getConnType PROC
    push ax
    push bx
    push cx
    
    mov bx, ax
    
    mov dx, 0
    mov dl, [CONN_TYPE+bx]
    
    pop cx
    pop bx
    pop ax
    
    ret
getConnType ENDP

;args ax = index
;ret  dx = return value - word
getPrevRead PROC
    push ax
    push bx
    push cx
    
    mov bx, ax
    shl bx, 1
    
    mov dx, [PREV_READING+bx]
    
    pop cx
    pop bx
    pop ax
    
    ret
getPrevRead ENDP

;args ax = index
;ret  dx = return value - word
getLastCons PROC
    push ax
    push bx
    push cx
    
    mov bx, ax
    shl bx, 1
    
    mov dx, [LAST_USAGE+bx]
    
    pop cx
    pop bx
    pop ax
    
    ret
getLastCons ENDP

;args ax = index
;ret  dx = return value - word
getConsBill PROC
    push ax
    push bx
    push cx
    
    mov bx, ax
    shl bx, 1
    
    mov dx, [CONS_BILL+bx]
    
    pop cx
    pop bx
    pop ax
    
    ret
getConsBill ENDP

;args ax = index
;ret  dx = return value - byte
getBillStatus PROC
    push ax
    push bx
    push cx
    
    mov bx, ax
    
    mov dx, 0
    mov dl, [BILL_STATUS+bx]
    
    pop cx
    pop bx
    pop ax
    
    ret
getBillStatus ENDP

;args ax = index
;ret  dx = return value - byte
getNameLen PROC
    push ax
    push bx
    push cx
    
    mov bx, ax
    
    mov dx, 0
    mov dl, [NAMES_LEN+bx]
    
    pop cx
    pop bx
    pop ax
    ret
getNameLen ENDP

;arguments dx = connection type integer
;return type is void
connTypeString PROC
    push dx
    
    cmp dx, 1
    je resiStr 
    
    cmp dx, 2
    je commStr
    
    jmp ctsEnd
    
    resiStr:    
        lea dx, [dResi]
        call print
    jmp ctsEnd 
    
    
    commStr:    
        lea dx, [dComm]
        call print
    jmp ctsEnd
    
    ctsEnd:
    pop dx    
    ret
connTypeString ENDP

;arguments dx = bill status integer
;return type is void
billStatString PROC
    push dx
    
    cmp dx, 0
    je bsSUnpaid 
    
    cmp dx, 1
    je bsSPaid
    
    jmp bsSEnd
    
    bsSUnpaid:    
        lea dx, [dUnpaid]
        call print
    jmp bsSEnd 
    
    
    bsSPaid:    
        lea dx, [dPaid]
        call print
    jmp bsSEnd
    
    bsSEnd:
    pop dx    
    ret
billStatString ENDP

anyCharToContinue PROC
    push ax
    push dx
    
    call nw

    lea dx, [prmptAnyChar]
    call print

    mov ah, 01h
    int 21h
    
    call nw

    pop dx
    pop ax
    ret
anyCharToContinue ENDP

;no arguments
;return type = word ax
getUnpaidSum PROC
    ;UNPAIDSUM = 0
    ;for(i=0; i< registered; i++)
    ;{
    ;    if (BILL_STATUS[i] == 0) {UNPAIDSUM += CONS_BILL[i]}
    ;}
    push bx
    push cx
    push dx

    ;UNPAIDSUM = 0
    mov ax, 0
    mov [UNPAIDSUM], ax

    ;for(bl=0; bl < registered; bl++)
    mov bx, 0
    mov cx, 0
    mov cl, [REGISTERED]

    upForLoop:
    cmp bl, cl
    jge upForLoopEnd

        ;if (BILL_STATUS[bl] == 0) {UNPAIDSUM += CONS_BILL[bl]}
        mov ax, bx
        call getBillStatus
        cmp dx, 0
        jne upPAID
            mov ax, bx
            call getConsBill

            mov ax, [UNPAIDSUM]
            add ax, dx
            mov [UNPAIDSUM], ax
        upPAID:

        add bl, 1
    jmp upForLoop
    upForLoopEnd:

    mov ax, [UNPAIDSUM]    

    pop dx
    pop cx
    pop bx
    ret
getUnpaidSum ENDP

;args = byte ax and it is the index of consumer for row printing
;return = void
printMasterRow PROC
    push ax
    push bx
    push cx
    push dx

    mov [CUR_MID_INDEX], al
    
    ;Print Meter ID in row
    call getMeterID
    mov ax, dx
    call printNum

    mov ax, 2
    call repSpace
    
    ;Print Consumer Name in row
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsName
    call print
    
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getNameLen
    
    mov ax, 22
    sub al, dl
    call repSpace
    
    
    ;Print Connection Type in row
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConnType
    call connTypeShort

    mov ax, 5
    call repSpace
    
    ;Print Last Usage in row
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getLastCons
    mov ax, dx
    call printNum

    call digitCount
    mov ax, 8
    sub al, dl
    call repSpace
    
    ;Print Consumer Bill in row
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getConsBill
    mov ax, dx
    call printNum

    call digitCount
    mov ax, 9
    sub al, dl
    call repSpace
    
    ;Print Bill Status in row
    mov ax, 0
    mov al, [CUR_MID_INDEX]
    call getBillStatus
    call billStatString



    pop dx
    pop cx
    pop bx
    pop ax
    ret
printMasterRow ENDP

;args = word ax - integer number of spaces to print
;return = void
repSpace PROC
    push ax
    push bx
    push dx

    keepPrinting:
    cmp ax, 0
    jle keepPrintingEnd
        mov bx, ax
        
        mov ah, 02h
        mov dx, ' '
        int 21h
        
        mov ax, bx
        sub al, 1
    jmp keepPrinting
    keepPrintingEnd:

    pop dx
    pop bx
    pop ax
    ret
repSpace ENDP

;arguments dx = connection type integer
;return type is void
connTypeShort PROC
    push dx
    
    cmp dx, 1
    je resShort 
    
    cmp dx, 2
    je comShort
    
    jmp ctsShEnd
    
    resShort:    
        lea dx, [dResShort]
        call print
    jmp ctsShEnd 
    
    
    comShort:    
        lea dx, [dComShort]
        call print
    jmp ctsShEnd
    
    ctsShEnd:
    pop dx    
    ret
connTypeShort ENDP

;arguments ax = integer
;return    dx = digit count
digitCount PROC
    push ax
    push bx
    push cx

    mov bx, 10
    mov cx, 0

    countDigits:
    mov dx, 0
    div bx

    add cx, 1
    cmp ax, 0
    jg countDigits

    mov dx, cx

    pop cx
    pop bx
    pop ax
    ret
digitCount ENDP

inputNumErrs PROC
    cmp ax, -2
    je errLeadZero

    cmp ax, -3
    je errOverflow
    jmp inNumErrEnd

    errLeadZero:
    lea dx, [callLeadZero]
    call print
    jmp inNumErrEnd

    errOverflow:
    lea dx, [callOverFlow]
    call print
    jmp inNumErrEnd

    inNumErrEnd:
    ret
inputNumErrs ENDP

end main