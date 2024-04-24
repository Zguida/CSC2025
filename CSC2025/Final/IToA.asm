.386P
.model flat

.data
	
	integerValue	dw		?
	answerBuffer	dw		?
	value			dword	0



.code
_IToA PROC near
		push	ebp
		mov		ebp, esp

		mov		ecx, offset answerBuffer
		mov		edx, 0
		mov		edi, 10
		mov		eax, [ebp+8]
	_loop:
	
		div		edi

		add		edx, '0'
		mov		[ecx], dx
		dec		ecx
		
		mov		edx, 0
		cmp		eax, 0

		jne		_loop
	
		mov		eax, ecx
		
		mov		esp, ebp
		pop		ebp
		ret		8


_IToA ENDP
END

	