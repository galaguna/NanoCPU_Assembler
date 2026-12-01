; Program Nano_iterated_cum_code:
;Label		Mnemonic	Arguments
                ORG             0x0000
                MOV             0x0000,A
		;ACC initialization:
                MOV             A,ACCL          ;0=>ACCL
                MOV             A,ACCH          ;0=>ACCH
		;Result initialization:
                MOV             A,[0x004]      	;0=>RAM[0x4]
		;Pointer initialization:
                MOV             A,[0x005]      	;0=>RAM[0x5]
		;Iteration initialization:
        	MOV 		0x0000,I        ;0=>I
        	MOV 		4,N            	;4=>N
                MOV             0x0000,B        ;0=>B (Additive neutral element)
                ;for (int I = 0; I < N; I++)
TRY:    	;Accumulate data from RAM via pointer RAM[0x5]
                MOV             [0x005++]->,A  	;[[0x5]++]=>A 
                UADD            ;A,B=>R         ;A+0=>R
                CALL 		ACCUM
        	INC 		I               ;I+1=>I
		CMP 		I;N             ;I-N
		JN16 		TRY             ;while (I<N)
		;Final result:
                MOV             ACCL,B          ;ACCL=>B             
                MOV             B,[0x004]      	;B=>RAM[0x4]             
        	STOP
		;Subrutine section:
        	ORG 		0x0030
ACCUM:		CUM 		;R,ACC=>ACC     ;R+ACC=>ACC
 		RET