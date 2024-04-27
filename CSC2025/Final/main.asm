
.386P
.model flat
extern _ExitProcess@4: near
extern _WriteConsoleA@20: near
extern _ReadConsoleA@20: near
extern _GetStdHandle@4: near
extern _write: near
extern _read: near
extern _AToI: near
extern _IToA: near


.data

	opener				byte	'Please enter two numbers to multiply.'
	numberOne			byte	'Number 1: '
	numberTwo			byte	'Number 2: '
	multipliedValue		byte	'Your values multipled together equal: '
	newLine				byte	10
	value1				dd		?
	value2				dd		?
	answer				dd		?
	charsRead			dd		?
.code
main PROC near
_main:

	;caller saved registers for _write
	push	edx
	push	ecx

	;Write Opener
	push	offset opener
	push	37
	call	_write

	;newLine
	push	offset newLine
	push	1
	call	_write

	;PrintNumber1 
	push	offset	numberOne
	push	10
	call	_write

	;reset from initial call
	pop		ecx
	pop		edx

	;caller saved registers for _read
	push	eax
	push	edx

	;_read()
	call	_read
	mov		value1, eax
	mov		charsRead, edx
	
	;reset stack
	pop		ecx 
	pop		eax

	;Caller saved registers for _AToI
	push	eax
	push	edx
	push	ecx

	push	value1
	push	charsread
	call	_AToI
	mov		value1, eax

	pop		ecx 
	pop		edx
	pop		eax

	;caller saved registers for _write
	push	eax
	push	edx
	push	ecx

	;Write Opener
	push	offset numberTwo
	push	10
	call	_write


	;caller saved registers for _read
	push	eax
	push	edx
	push	ecx

	;_read()
	call	_read
	mov		value2, eax
	mov		charsRead, edx
	
	;reset stack
	pop		ecx 
	pop		edx
	pop		eax

	;newLine
	push	offset newLine
	push	1
	call	_write

	;Caller saved registers for _AToI
	push	eax
	push	edx
	push	ecx

	push	value2
	push	charsRead
	call	_AToI
	mov		value2, eax

	pop		ecx 
	pop		edx
	pop		eax

	;multiply number1 and number2
	mov		eax, value1
	mov		edx, value2

	imul	eax, edx
	mov		answer, eax

	push	ecx
	push	edx

	push	answer
	call	_IToA
	mov		answer, eax

	pop		edx
	pop		ecx


	;caller saved registers for _write
	push	edx
	push	ecx

	;Write multipliedValue
	push	offset multipliedValue
	push	38
	call	_write

	;Print Answer
	push	answer
	push	11
	call	_write

	pop		ecx
	pop		edx


	push	0
	call	 _ExitProcess@4

main ENDP
END
