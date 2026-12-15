# Ma nguon 3 -- bao cao cuoi ngay (du lieu va main)
.data
aqi:    .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
        .word  85,  80,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
cnt:    .word  0, 0, 0, 0, 0, 0      # so gio cua muc 1..6
n1:     .asciiz "Tot"
n2:     .asciiz "Trung binh"
n3:     .asciiz "Kem"
n4:     .asciiz "Xau"
n5:     .asciiz "Rat xau"
n6:     .asciiz "Nguy hai"
colon:  .asciiz ": "
hrs:    .asciiz " gio\n"
mbad:   .asciiz "Tu muc Kem tro len: "
m1:     .asciiz "Cao nhat: "
m2:     .asciiz " luc "
        .align 2
names:  .word  n1, n2, n3, n4, n5, n6
.text
.globl main
main:
  li   $s0, 111           # hai gia tri dung de kiem tra
  li   $s1, 222
  la   $a0, aqi
  li   $a1, 24
  la   $a2, cnt
  jal  day_report
  add  $s2, $v0, $zero    # so gio tu muc Kem tro len
  la   $a0, cnt
  jal  print_counts
  li   $v0, 4
  la   $a0, mbad
  syscall
  li   $v0, 1
  add  $a0, $s2, $zero
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  li $s7, 0 		# them $s7 = 0 (h em hieu roi nhung bang trong khung su dung thanh ghi thi da nop bai)
  la   $a0, aqi
  li   $a1, 24
  jal  max_hour
  add  $s3, $v0, $zero    # AQI cao nhat
  add  $s4, $v1, $zero    # gio cao nhat
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $s3, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $s4, $zero
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  li   $v0, 10
  syscall
  
  # Ma nguon 4 -- cac thu tuc (dat sau Ma nguon 3)
# day_report: $a0 = dia chi mang aqi, $a1 = so gio,
#   $a2 = dia chi mang cnt; voi moi gio co muc k thi
#   cnt[k-1] tang 1; tra ve $v0 = so gio co muc >= 3
day_report:
  # 25520174 mo dau: cap phat khung, cat $ra va cac $s se dung
  addi $sp, $sp, -24
  sw $ra, 20($sp)
  sw $s0, 16($sp)
  sw $s1, 12($sp)
  sw $a0, 8($sp)
  sw $a1, 4($sp)
  sw $a2, 0($sp)
  # 25520174 chep tham so sang $s; i = 0; dem = 0
  addi $s0, $a0, 0	# chep dia chi mang aqi vao $s0
  addi $s3, $a1, 0	# chep so luong gio
  addi $s1, $a2, 0	# chep dia chi mang cnt vao $s1
  li $s6, 0
  li $v0, 0
  
dr_loop:
  # 25520174 thoat neu i == so gio
  beq $s6, $s3, dr_done
  # 25520174 $a0 = aqi[i]; goi aqi_level
  sll $t0, $s6, 2
  add $t0, $t0, $s0
  lw $a0, ($t0) 
  jal aqi_level
  # 25520174 cnt[muc - 1] = cnt[muc - 1] + 1  (lw, addi, sw)
  subi $s7, $v1, 1
  sll $t0, $s7, 2
  add $t0, $t0, $s1
  lw $t1, 0($t0)
  addi $t1, $t1, 1
  sw $t1, 0($t0)
  # 25520174 neu muc >= 3 thi dem = dem + 1
  blt $v1, 3, then
  addi $v0, $v0, 1
  # 25520174 i = i + 1, quay lai dr_loop
  addi $s6, $s6, 1
  j dr_loop
  
then:
  addi $s6, $s6, 1
  j dr_loop
  
dr_done:
  # >>> $v0 = dem	(h em hieu roi nhung bang trong khung su dung thanh ghi thi da nop bai)
  
  # 25520174 ket thuc: khoi phuc thanh ghi, giai phong khung
  lw $ra, 20($sp)
  lw $s0, 16($sp)
  lw $s1, 12($sp)
  lw $a0, 8($sp)
  lw $a1, 4($sp)
  lw $a2, 0($sp)
  addi $sp, $sp, 24
  jr   $ra

# 25520174 chep aqi_level (Buoc 1.1) va max_hour (Buoc 2.2) vao day
aqi_level:
  # 25520174 Buoc 1.1: xac dinh muc theo Bang 1
     Check_bac1:
        bgt $a0, 50, check_bac2
        addi $v1, $zero, 1	
        jr $ra

     check_bac2:
        bgt $a0, 100, check_bac3
        addi $v1, $zero, 2	
        jr $ra
   
     check_bac3:
        bgt $a0, 150, check_bac4
        addi $v1, $zero, 3	
        jr $ra
        
     check_bac4:
        bgt $a0, 200, check_bac5
        addi $v1, $zero, 4	
        jr $ra
        
     check_bac5:
        bgt $a0, 300, check_bac6
        addi $v1, $zero, 5	
        jr $ra
        
     check_bac6:
        addi $v1, $zero, 6	
        jr $ra
max_hour:
  # 25520174 Buoc 2.2
  beq $s7, $a1, backjr
  sll $s6, $s7, 2
  add $a2, $a0, $s6
  lw $s2, 0($a2)
  bgt $s2, $v0, addval
  addi $s7, $s7, 1
  j max_hour

addval:
  addi $v0, $s2, 0
  addi $v1, $s7, 0
  addi $s7, $s7, 1
  j max_hour

backjr:
  jr   $ra
  
# print_counts (cho san): $a0 = dia chi mang cnt
print_counts:
  add  $t0, $a0, $zero    # con tro vao cnt
  la   $t1, names         # con tro vao bang ten muc
  li   $t2, 6             # so muc con lai
pc_loop:
  beq  $t2, $zero, pc_done
  li   $v0, 4
  lw   $a0, 0($t1)        # ten muc
  syscall
  la   $a0, colon
  syscall
  li   $v0, 1
  lw   $a0, 0($t0)        # so gio cua muc
  syscall
  li   $v0, 4
  la   $a0, hrs
  syscall
  addi $t0, $t0, 4
  addi $t1, $t1, 4
  addi $t2, $t2, -1
  j    pc_loop
pc_done:
  jr   $ra