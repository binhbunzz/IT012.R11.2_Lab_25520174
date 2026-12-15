# Ma nguon 1 -- phan loai mot chi so AQI
.data
prompt: .asciiz "Nhap chi so AQI (0-500): "
err:    .asciiz "Chi so khong hop le\n"
msg:    .asciiz "Muc "
dash:   .asciiz " - "
nl:     .asciiz "\n"
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
        .align 2
names:  .word n1, n2, n3, n4, n5, n6   # bang dia chi ten muc
.text
.globl main
main:

input:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5             # doc chi so AQI
  syscall
  add  $s0, $v0, $zero    # $s0 = chi so AQI
  # 25520174 Buoc 1.2: neu $s0 < 0 hoac $s0 > 500 thi in err, quay lai input
  blt $s0, 0, print
  bgt $s0, 500, print
  
  
  add  $a0, $s0, $zero
  jal  aqi_level
  add  $s1, $v0, $zero    # $s1 = muc (1..6)
  li   $v0, 4
  la   $a0, msg
  syscall
  li   $v0, 1
  add  $a0, $s1, $zero
  syscall
  
  
  li   $v0, 4
  la   $a0, dash
  syscall
  # 25520174 Buoc 1.2: lay dia chi ten muc tu bang names roi in
  la $s2, names
  subi $s1, $s1, 1 
  sll $s3, $s1, 2
  add $s2, $s2, $s3
  li   $v0, 4
  lw $a0, 0($s2)
  syscall
  
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $v0, 10
  syscall

# aqi_level: $a0 = chi so AQI (0..500), tra ve $v0 = muc (1..6)
aqi_level:
  # 25520174 Buoc 1.1: xac dinh muc theo Bang 1
     Check_bac1:
        bgt $a0, 50, check_bac2
        addi $v0, $zero, 1	
        jr $ra

     check_bac2:
        bgt $a0, 100, check_bac3
        addi $v0, $zero, 2	
        jr $ra
   
     check_bac3:
        bgt $a0, 150, check_bac4
        addi $v0, $zero, 3	
        jr $ra
        
     check_bac4:
        bgt $a0, 200, check_bac5
        addi $v0, $zero, 4	
        jr $ra
        
     check_bac5:
        bgt $a0, 300, check_bac6
        addi $v0, $zero, 5	
        jr $ra
        
     check_bac6:
        addi $v0, $zero, 6	
        jr $ra
print:
  li   $v0, 4
  la   $a0, err
  syscall
  j input