# Ma nguon 5 -- bao cao ca nam (du lieu va main)
.data
reading: .word 1000, 1095, 1205, 1345, 1510, 1715, 1955
.word 2210, 2440, 2625, 2775, 2895, 2995
m1: .asciiz "Thang "
m2: .asciiz ": "
m3: .asciiz " kWh - bac "
mt: .asciiz "Tong: "
nl: .asciiz "\n"
.text
.globl main
main:
  li $s0, 111 # hai gia tri dung de kiem tra
  li $s2, 222
  la $a0, reading
  li $a1, 12
  jal year_report
  add $t0, $v0, $zero # tong dien nang
  li $v0, 4
  la $a0, mt
  syscall
  li $v0, 1
  add $a0, $t0, $zero
  syscall
  li $v0, 4
  la $a0, nl
  syscall
  li $v0, 10
  syscall

# Ma nguon 6 -- cac thu tuc (dat sau Ma nguon 5)
# year_report: $a0 = dia chi reading, $a1 = so thang
# in tung thang, tra ve $v0 = tong dien nang
year_report:
# 25520174 mo dau: cap phat khung, cat $ra va cac $s su dung
  addi $sp, $sp, -24
  sw $ra, 20($sp)
  sw $s0, 16($sp)
  sw $s2, 12($sp)
  sw $s1, 8($sp)
  sw $s3, 4($sp)
  sw $s4, 0($sp)
# 25520174 chep tham so vao $s, khoi tao i va tong
  addi $s0, $a0, 0
  addi $s1, $a1, 0
  li $s2, 0
  li $s3, 0
  
Loop:
# 25520174 thoat neu i == n
  beq $s2, $s1, Done
# 25520174 goi usage voi reading[i], reading[i+1]
  sll $t0, $s2, 2
  add $t0, $s0, $t0
  lw $a0, 0($t0)
  lw $a1, 4($t0)
  jal usage
# 25520174 giu dien nang cua thang, cong vao tong
  addi $s4, $v0, 0
  add $s3, $s3, $v0 
# 25520174 goi tier, roi goi print_line
  jal tier
  addi $a2, $v0, 0
  addi $a0, $s2, 1
  addi $a1, $s4, 0
  jal print_line
# 25520174 i = i + 1, quay lai Loop
  addi $s2, $s2, 1
  j Loop

Done:
# 25520174 dat tong vao $v0
  addi $v0, $s3, 0
# 25520174 ket thuc: khoi phuc thanh ghi, giai phong khung
  lw $ra, 20($sp)
  lw $s0, 16($sp)
  lw $s2, 12($sp)
  lw $s1, 8($sp)
  lw $s3, 4($sp)
  lw $s4, 0($sp)
  addi $sp, $sp, 24
  jr $ra
  
usage:
  sub $v0, $a1, $a0
  jr $ra
  
# 25520174 chep thu tuc tier da viet o Buoc 1.2
tier:
  bgt $s4, 100, bac2	# 25520174 xac dinh bac theo Bang 2
  addi $v0, $zero, 1
  jr $ra
  bac2:
    bgt $s4, 150, bac3
    addi $v0, $zero, 2
    jr $ra
  bac3:
    bgt $s4, 200, bac4
    addi $v0, $zero, 3
    jr $ra	
  bac4:
    addi $v0, $zero, 4  
    jr   $ra

# print_line (cho san): $a0 = thang, $a1 = dien nang, $a2 = bac
print_line:
  add $t0, $a0, $zero
  li $v0, 4
  la $a0, m1
  syscall
  li $v0, 1
  add $a0, $t0, $zero
  syscall
  li $v0, 4
  la $a0, m2
  syscall
  li $v0, 1
  add $a0, $a1, $zero
  syscall
  li $v0, 4
  la $a0, m3
  syscall
  li $v0, 1
  add $a0, $a2, $zero
  syscall
  li $v0, 4
  la $a0, nl
  syscall
  jr $ra