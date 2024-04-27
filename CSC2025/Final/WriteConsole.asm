.386P
.model flat
extern _ExitProcess@4: near
extern _WriteConsoleA@20: near
extern _GetStdHandle@4: near


;_write(written, #OfCharsToWrite)

.data
	
	;For writeConsole
	numCharToWrite	dword	?
	outputHandle	dword	?
	written			dword	?

.code																			
_write PROC near
	push	ebp
	mov		ebp, esp

	mov		edx, [ebp+8]
	mov		ecx, [ebp+12]

	;_getStdHandle(Handle)
	push	-11
	call	_GetStdHandle@4
	mov		outputHandle, eax

	;_writeConsole(Handle, outputBuffer, #charsToWrite, #ofCharsWritten, 0)
	push	0
	push	offset written
	push	edx
	push	ecx
	push	outputHandle
	call	_WriteConsoleA@20

	mov		esp, ebp
	pop		ebp
	ret		8

_write ENDP


END