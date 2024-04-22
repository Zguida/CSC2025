
.386P
.model flat
extern _ExitProcess@4: near
extern _WriteConsoleA@20: near
extern _ReadConsoleA@20: near
extern _GetStdHandle@4: near
extern _write: near
extern _read: near
extern _AToI: near


.data

	opener		byte	'Please enter two numbers to multiply.'
	numberOne	byte	'Number 1: '
	numberTwo	byte	'Number 2: '
	newLine		byte	10
	value1		dword	?
	value2		dword	?
	charsRead	dword	?
.code
main PROC near
_main:

	;caller saved registers for _write
	push	eax
	push	edx
	push	ecx

	;write()
	push	offset opener
	push	37
	call	_write
	add		esp, 8

	;newLine
	push	offset newLine
	push	1
	call	_write
	add		esp, 8

	;PrintNumber1 
	push	offset	numberOne
	push	10
	call	_write
	add		esp, 8

	;reset from initial call
	pop		ecx
	pop		edx
	pop		eax

	;caller saved registers for _read
	push	eax
	push	edx
	push	ecx

	;_read()
	call	_read
	mov		value1, eax
	mov		charsRead, edx
	
	;reset stack
	pop		ecx 
	pop		edx
	pop		eax

	;Caller saved registers for _AToI
	push	eax
	push	edx
	push	ecx

	mov		eax, value1
	mov		edx, charsRead

	push	eax
	push	edx
	call	_AToI
	mov		value1, eax

	add		esp, 8
	pop		ecx 
	pop		edx
	pop		eax

	;caller saved registers for _read
	push	eax
	push	edx
	push	ecx

	;_read()
	call	_read

	mov		value2, eax
	
	;reset stack
	pop		ecx 
	pop		edx
	pop		eax

	push	0
	call	 _ExitProcess@4

main ENDP
END
