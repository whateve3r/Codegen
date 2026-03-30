.section .text  

.global function1 

function1:
    movl $1, %ecx                                        
    xorl %eax, %eax                             
    jmp .LBB0_1                                         

.LBB0_1:
    cmpl %esi, %ecx                                   
    jge .LBB0_3                                         
    jmp .LBB0_2                                         

.LBB0_2:                       
    movslq %ecx, %r9                         
    movl (%rdi, %r9, 4), %r9d 
    xorl %edx, %edx                               
    movl %eax, %r8d            
    imull $30, %r9d, %r9d                     
    jmp .LBB0_4                                         

.LBB0_3:
    retq                               

.LBB0_4:
    cmpl %esi, %edx                               
    jge .LBB0_5                                         
    jmp .LBB0_6                                         

.LBB0_5:
    movl %r8d, %eax                         
    addl $2, %ecx                                    
    jmp .LBB0_1                                         

.LBB0_6:
    leal -2(%r8d, %r9d), %r8d         
    subl %edx, %r8d                            
    addl $1, %edx                                    
    jmp .LBB0_4 
