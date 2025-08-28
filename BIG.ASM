data segment
input1 db 50,?,50 dup(0)
input2 db 50,?,50 dup(0)
output1 db 50,?,50 dup(0)
notice1 db 'please enter first groupnumber',0AH,0DH,'$'
notice2 db 'please enter sec groupnumber',0AH,0DH,'$'
data ends
code segment
assume cs:code,ds:data
start:
mov ax,data
mov ds,ax
lea dx,notice1
mov ah,9h
int 21h
mov dx,offset input1
mov ah,0ah
int 21h
lea dx,notice2
mov ah,9h
int 21h
mov dx,offset input2         ;go to caul
mov ah,0ah
int 21h
          mov bx,0
          mov cx,0
          mov ch,input1[1]   ;ch=1[1]
          mov cl,input2[1]   ;cl=2[1]
          cmp ch,cl          ;if ch>or<cl?
          je formal_half
          jg the1biggerthan2
          mov cl,input1[1]
          mov ch,input2[1]
          mov bl,cl
          sub bl,ch          ;get bx
          mov cx,0
          mov bh,0           ;BX=1-2
          mov si,2
          mov al,input1[1]
          mov ah,0
          mov di,ax
          add di,offset input1
                mov cx,bx
                loop_numberadj:
                cmp cx,0
                   je fill_zero
                mov al,input1[si]
                mov input1[di],al
                inc di
                inc si
                dec cx
                jmp loop_numberadj
          fill_zero:
          mov cx,bx
          mov si,0
             actually_fill:
                cmp cx,0
                je  formal
                mov byte ptr [input1+2+si],'0'
                inc si
                dec cx
                add input1[1],1
                jmp actually_fill
                                formal_half:
                                            jmp formal
          the1biggerthan2:
          mov ch,input2[1]
          mov cl,input1[1]
          mov bl,cl
          sub bl,ch
          mov cx,0
          mov bh,0
          mov si,2
          mov al,input2[1]
          mov ah,0
          mov di,ax
          add di,offset input2
                mov cx,bx
                loop_numberadjalt:
                cmp cx,0
                   je fill_zero_alt
                mov al,input2[si]
                mov input2[di],al
                inc di
                inc si
                dec cx
                jmp loop_numberadjalt
           fill_zero_alt:
           mov si,0
           mov cx,bx
           actually_fill_zero_alt:
           cmp cx,0
           je formal
           mov byte ptr [input2+2+si],'0'
           inc si
           dec cx
           add input2[1],1
           jmp actually_fill_zero_alt

          formal:
          mov ax,0
          mov bx,0
          mov di,0
          mov si,0
          mov ch,0
          mov dx,0
          mov cl,input1[1]
          mov bl,input1[1]
          clc
          caculation_loop:
          cmp cx,0
                je finally_output_fuck
          mov al,input1[1]
          mov ah,0
          mov si,ax
          mov al,0
          mov al,input1[1+si]
          sub al,'0'
          mov dl,input2[1+si]
          sub dl,'0'
          add al,dh
          mov dh,0
          add al,dl
          cmp al,10
              jge CARRY
          add al,'0'
          mov output1[2+di],al
          inc di
          add output1[1],1
          i_m_lazy:
          dec si
          dec cx
          jmp caculation_loop
                  CARRY:
                    mov ah,0
                    mov dl,10
                    div dl
                    add ah,'0'
                    mov output1[2+di],ah
                    inc di
                    mov dh,al
                    mov ah,0
                    jmp i_m_lazy
          finally_output_fuck:
          mov ax,0
          mov si,0      
          mov di,0
          mov cx,0
          cmp dh,1
              je ok_output
          add si,2
          mov al,output1[1]
          mov di,ax
          mov cl,al
          fuck_more_to_do:
          cmp cx,0
              je clean_up
          mov al,output1[si]
          mov output1[2+di],al
          inc si
          inc di
          dec cx
          jmp fuck_more_to_do

          clean_up:
          mov output1[2],dh
          add output1[1],1
          mov bh,0
          mov bl,output1[1]
          mov output1[2+bx],'$'
          add output1[1],1

          jmp ok_output

          ok_output:
          mov dx,0
          mov si,0
          mov di,0
          mov cl,output1[1]
          mov ch,0
          show_number:
          cmp cx,0
              je i_m_done_with_that
              mov dl,output1[2+si]
              mov ah,2
              int 21h
              inc si
              dec cx
              jmp show_number
          i_m_done_with_that:
          mov ah,4ch
          int 21h
          code ends
          end start

              
         





