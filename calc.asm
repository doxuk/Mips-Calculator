.data               
str1:	.asciiz "Enter number 1:"
str2:   .asciiz "Enter number 2:"
str3:	.asciiz "Enter 1 to sum ,2 to subtract:"
str4:	.asciiz "Result:"

.align 2 
num1:	.word 0
num2:	.word 0
selection:	.word 0

.text                  
.globl main           

main:
	li $v0, 4      
    	la $a0, str1         
    	syscall            
    
    	li  $v0, 5	
    	syscall
    	sw $v0, num1 
	    
    	li $v0, 4
    	la $a0, str2         
    	syscall            
    
    	li  $v0, 5	
    	syscall
    	sw $v0, num2
    
    	li $v0, 4     
    	la $a0, str3         
    	syscall            
    
    	li  $v0, 5
    	syscall
    	sw $v0, selection
    
    	lw  $t1,selection
    	beq $t1,1,sumL
    	beq $t1,2,subL
    	j end
sumL:
	lw $t1,num1 
	lw $t2,num2         
    	add $t3,$t1,$t2
    	
    	li $v0, 4	
    	la $a0, str4         
    	syscall 
    	
    	li $v0, 1
    	move  $a0, $t3         
    	syscall 
    	j end
subL:
	lw $t1,num1
	lw $t2,num2
	sub $t3,$t1,$t2
	
	li $v0, 4	
    	la $a0, str4         
    	syscall
    	
    	li $v0, 1	
    	move $a0, $t3         
    	syscall  
	j end
end:
	li $v0, 10     
    	syscall          
