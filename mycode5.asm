.MODEL SAMLL
.STACK 100H
.DATA

WELCOMEMSG DB 0AH, 0DH, "******** Welcome to C&T Cafeteria! ******** $"

MSG_MENU DB 0AH, 0DH, "", 0AH, 0DH, "1. Displaying Available Events. ", 0AH, 0DH, "2. Placing an Order. ", 0AH, 0DH, "3. Calculating and displaying the total price. ",0AH, 0DH, "4. Exiting the application. ", 0AH, 0DH, "", 0AH, 0DH, "Select your choice: $"
 MSGER DB 0AH, 0DH, "INVALID INPUT $" 
 MSGEX DB 0AH, 0DH, "HAVE A NICE DAY! $"  
 
 MNUE  DB 0AH, 0DH,  "Item ID , Item Name        , Price Per Unite  $"
 MNUE1  DB 0AH, 0DH, "001     , Chicken Sandwich , 20 SR $"
 MNUE2  DB 0AH, 0DH, "002     , Burger           , 25 SR  $"
 MNUE3  DB 0AH, 0DH, "003     , Coffee            , 15 SR  $" 
 
 ORDER DB 0AH,0DH,'YOUR ORDER IS:$'
 PRICE DW 0 
 PRICEAFTER DW 0
 MSGC DB 0AH,0DH,'YOU WANT TO ORDER A CHICKEN SANDWICH THE PRICE WIIL BE 20SR $'
 MSGB DB 0AH,0DH,'YOU WANT TO ORDER A BURGER THE PRICE WIIL BE 25SR $'
 MSGCO DB 0AH,0DH,'YOU WANT TO ORDER A COFFE THE PRICE WIIL BE 15SR $' 
 MSGSR db 0ah,0dh, 'your total price will be: $ sr' 
 MSGSTU db 0ah,0dh, 'do you have a student discount? (type 2 for yes or 1 for no ) $'
 MSGDIS db 0ah,0dh, 'price after 20% student discount: $'  
 char db ? 
 B dw 80 

 
.CODE


MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
     
    MOV AH, 9
    LEA DX, WELCOMEMSG
    INT 21H       
    
PRMENU:        \\ اعرض له رقم كل خيار واخليه يدخل خياره، وعلى حسب اختياره اقفز للميثود الخاص به
    MOV AH, 9
    LEA DX, MSG_MENU
    INT 21H  
    
    MOV AH, 1
    INT 21H
    
    CMP AL, 31H \\ رقم 1
    JE INPUT1  \\ عرض المنيو
    
    CMP AL, 32H \\ رقم 2
    JE INPUT2  \\ اطلب منه يدخل طل به (الاكل نفسه) * فيه كول
    
    CMP AL, 33H \\ رقم 3
    JE INPUT3   \\ حساب السعر كامل * فيه كول 
    
    CMP AL, 34H \\ رقم 4
    JE INPUT4  \\ للخروج من البرنامج
    
    MOV AH, 9
    LEA DX, MSGER \\ في حال دخل رقم خاطئ ، واعيد له الميثود 
    INT 21H
    
    JMP PRMENU
    
	
	
	
	
	
	
    
INPUT1:         \\ عرض المنيو 
   MOV AH, 9
   LEA DX,MNUE 
   INT 21H

   MOV AH, 9
   LEA DX,MNUE1 
   INT 21H 
    
   MOV AH, 9
   LEA DX,MNUE2 
   INT 21H
   
   MOV AH, 9
   LEA DX,MNUE3 
   INT 21H
   
   JMP PRMENU   \\ قفز للاعلى
  
  
  
  
  
  
  
  
  
INPUT2:  \\ اطلب منه يدخل طلبه ( الاكل نفسه)
MOV AH,9
LEA DX,ORDER 
INT 21H

CALL INDEC  \\؟؟؟؟؟؟؟؟ تحفظ لي الرقم اللي بيدخله على ax . يعني هو المسؤول عن قراءة الرقم المدخل من المستخدم وتخزينه على السجل ax

CMP AX, 001 \\ رقم 1 ساندويتش دجاج
JE CHICKEN 

CMP AX, 002 \\ رقم 2 برقر
JE BURGER  

CMP AX, 003 \\ رقم 3 كوفي
JE COFFE 

MOV AH,9
LEA DX,MSGER \\ في حال دخل رقم خاطئ ، واعيد له الميثود 
INT 21H
JMP INPUT2

CHICKEN:
MOV AH,9
LEA DX,MSGC \\ سعر الطلب مع جملة مناسبة 
INT 21H
ADD PRICE,20 \\ اجمع سعر الوجبة مع اللي قبل )مدري اذا فيه شي قبل او لا بس انا بالبداية مصفرته)
JMP PRMENU  \\ قفز للاعلى علشان اشوف اذا يبي خيار ثاني او لا

BURGER:  \\نفسه
MOV AH,9
LEA DX,MSGB
INT 21H
ADD PRICE,25
JMP PRMENU

COFFE:  \\نفسه
MOV AH,9
LEA DX,MSGCO
INT 21H

ADD PRICE,15 
JMP PRMENU



JMP PRMENU  \\ انوقع ماله داعي ، تأكدي !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!









INPUT3:  \\ حساب السعر كامل

mov ah,9
lea dx,MSGSR
int 21h
 
mov ax, price  \\ السعر السابق على ax 

CALL OUTDEC  \\؟؟؟؟؟؟؟؟؟؟؟؟


mov ah,9
lea dx,MSGSTU \\ اسأل اذا عند خصم 
int 21h

mov ah,1 \\ لا 
int 21h 
mov char,al \\ انقل رقم 1 اللي يدل على ان ما عنه خصم الى char  ***** وش المعنى ؟


cmp char,'2'  \\ ايه 
jne INPUT4 \\ اذا ما تساوي 2 يعني ما فيه خصم ، وسواء تحقق الشرط االاول او لا خلاص اطلع من البرنامج ***** مع اني احس ليش نطلعه؟ بس هذا المعقول 

mov ah,9
lea dx,MSGDIS \\ جملة خصم ال 20%
int 21h 

     
mov ax,price \\ ما يحتاج امقل السعر مره ثانية !!!!!!!!!!!!!!!!!!!
mul B  \\ ؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟

mov bx,100 \\ ؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟
div bx \\ ؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟؟

mov PRICEAFTER, AX 
 
CALL OUTDEC
 

JMP PRMENU 
 









INPUT4:  \\ للخروج من البرنامج /  طلب الخروج بالضغط على الخيار او طلب حساب السعر كامل وما كان عنده خصم او دخل رقم غير رقم الخصم او عدم الخصم  

MOV AH, 9
LEA DX, MSGEX \\ الوداع
INT 21H


MOV AH, 4CH
INT 21H  
    
    MAIN ENDP  
    
    
	
	
	
	
	
	
	
	
	
INDEC	PROC

	PUSH	BX
	PUSH	CX
	PUSH	DX

	@BEGIN:
		;MOV	AH,2
		;MOV	DL,'?'
		;INT	21H
		XOR	BX,BX
		XOR	CX,CX

		MOV	AH,1
		INT	21H
		CMP	AL,'-'
		JE	@MINUS
		CMP	AL,'+'
		JE	@PLUS	
		JMP	@REPEAT2
	@MINUS:
		MOV	CX,1
	@PLUS:
		INT	21H
	@REPEAT2:
		CMP	AL,'0'
		JNGE	@NOT_DIGIT
		CMP	AL,'9'
		JNLE	@NOT_DIGIT
		AND	AX,000FH
		PUSH	AX
		MOV	AX,10
		MUL	BX
		POP	BX

		ADD	BX,AX
		MOV	AH,1
		INT	21H
		CMP	AL,0DH
		JNE	@REPEAT2
		MOV	AX,BX
		OR	CX,CX
		JE	@EXIT
		NEG	AX
	@EXIT:
		POP	DX
		POP	CX
		POP	BX
	RET
	@NOT_DIGIT:
		MOV	AH,2
		MOV	DL,0DH
		INT	21H
		MOV	DL,0AH
		INT	21H
		JMP	@BEGIN
INDEC	ENDP
 
    
     
OUTDEC	PROC 
    
PUSH	AX
PUSH	BX
PUSH	CX
PUSH	DX
OR	AX,AX
JGE	@END_IF1

PUSH	AX
MOV	DL,'-'
MOV	AH,2
INT	21H
POP	AX
NEG	AX 

@END_IF1:
XOR	CX,CX
MOV	BX,10D

@REPEAT1:
XOR	DX,DX
DIV	BX
PUSH	DX
INC	CX
OR	AX,AX
JNE	@REPEAT1
MOV	AH,2 

@PRINT_LOOP:
POP	DX
OR	DL,30H
INT	21H
LOOP	@PRINT_LOOP
POP	DX
POP	CX
POP	BX
POP	AX

RET
OUTDEC	ENDP

 end   main  
  


