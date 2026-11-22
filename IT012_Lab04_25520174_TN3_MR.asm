# Ma nguon 7 - du lieu
.data
m1:      .asciiz "Thang "
m2:      .asciiz ": "
mt:      .asciiz "Tong: "
mm:      .asciiz "Thang cao nhat: "
lp:      .asciiz " ("
rp:      .asciiz ")"
nl:      .asciiz "\n"
reading: .word 1080, 1289, 1533, 1792, 2026, 2215, 2369
         .word 2493, 2597, 2696, 2810, 2954, 3123
usage:   .space 48
cnt:	 .word 0, 0, 0, 0
m3:      .asciiz "Bac "

# Ma nguon 8 – dien nang tung thang
.text
.globl main
main:
  la   $s0, reading     # $s0 = dia chi nen reading
  la   $s1, usage       # $s1 = dia chi nen usage
  addi $s2, $zero, 0    # i = 0
  addi $s3, $zero, 13   # n = 16 thang
  addi $t6, $zero, 100	# 25520174 luu gioi han cua bac 1 vao $t6
  addi $t7, $zero, 150	# 25520174 luu gioi han cua bac 2 vao $t7
  addi $t8, $zero, 200	# 25520174 luu gioi han cua bac 3, 4 vao $t8
Loop:
  beq $s2, $s3, update_mang	# 25520174 thoat neu i == nl
  sll $t1, $s2, 2	# 25520174(dung $t1 luu buoc nhay, $t2 luu dia chi nen cau cac mang trong reading) tinh dia chi reading[i]
  add $t2, $s0, $t1
  lw $t3, 0($t2)	# 25520174 $t3 = reading[i], $t4 = reading[i+1]
  lw $t4, 4($t2)
  sub $t5, $t4, $t3	# 25520174 $t5 = $t4 - $t3 (dien nang thang i+1)
  add $t2, $t1, $s1  	# 25520174 tinh dia chi nen cua usage sau moi buoc lap 
  
if:
  bge $s2, 12, update_mang
     # 25520174 su dung bgt de lam dieu kien neu gia tri nho hon bien thi ta tinh no la bac do neu lon hon thi chuyen sang dieu kien tiep theo
     Check_bac1:
        bgt $t5, $t6, check_bac2
        addi $s4, $s4, 1	# 25520174 cong don ket qua va luu vao $s4
        addi $s2, $s2, 1	# 25520174 tang bien i them 1 don vi o $
        j Loop

     check_bac2:
        bgt $t5, $t7, check_bac3
        addi $s5, $s5, 1	# 25520174 cong don ket qua va luu vao $s5
        addi $s2, $s2, 1	# 25520174 tang bien i them 1 don vi o $
        j Loop
   
     check_bac3:
        bgt $t5, $t8, check_bac4
        addi $s6, $s6, 1	# 25520174 cong don ket qua va luu vao $s6
        addi $s2, $s2, 1	# 25520174 tang bien i them 1 don vi o $
        j Loop
  
     check_bac4:
        addi $s7, $s7, 1	# 25520174 cong don ket qua va luu vao $s7
        addi $s2, $s2, 1	# 25520174 tang bien i them 1 don vi o $s2
        j Loop
  
update_mang:
  sw $s4, 0($t2)	# 25520174 chep ket qua vao cnt 
  sw $s5, 4($t2)
  sw $s6, 8($t2)
  sw $s7, 12($t2)

Create:
  addi $s2, $zero, 0	# 25520174 khoi tao gia tri i = 1 luu o $s2, n = 5 luu o $s3
  addi $s3, $zero, 4
  
Done:
  beq $s2, $s3, Done_1
  sll $t0, $s2, 2	# 25520174 dung $t0 luu buoc nhay
  add $t1, $t2, $t0 	# 25520174 $t1 cung luu dia chi dich cua cnt tinh dia chi cnt[i]
  
  li $v0, 4		#in ra man hinh yeu cau bai toan
  la $a0, m3
  syscall
  li $v0, 1
  add $a0, $s2, 1
  syscall
  li $v0, 4
  la $a0, m2
  syscall
  li $v0, 1
  lw $a0, 0($t1)
  syscall
  li $v0, 4
  la $a0, nl
  syscall
  addi $s2, $s2, 1
  j Done
  
Done_1:
  li   $v0, 10
  syscall
