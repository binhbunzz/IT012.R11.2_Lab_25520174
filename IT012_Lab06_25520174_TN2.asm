# Ma nguon 2 -- gio co chi so AQI cao nhat
.data
aqi:  .word  62,  58,  55,  52,  50,  57,  78, 112, 135, 128, 104,  92
      .word  85,  80,  83,  95, 118, 152, 168, 155, 131, 108,  88,  70
m1:   .asciiz "Cao nhat: "
m2:   .asciiz " luc "
m3:   .asciiz " gio\n"
.text
.globl main
main:
  la   $a0, aqi           # lan goi 1: ca ngay
  li   $a1, 24
  
  addi $v1, $zero, 0      # TH phan tu dau la max
  lw $s2, 0($a0)
  addi $s1, $zero, 1
  addi $v0, $s2, 0
  jal  max_hour
  
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max
  
  # 25520174 lan goi 2: 8 gio dau ngay (gio 0 den gio 7)
  la   $a0, aqi        
  li   $a1, 24
  addi $v1, $zero, 0      # TH phan tu dau la max
  lw $s2, 0($a0)
  addi $s1, $zero, 1
  addi $v0, $s2, 0
  addi $a1, $zero, 7
  jal max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max
  
  # 25520174 lan goi 3: 12 gio cuoi ngay, bat dau tu aqi[12]
  la   $a0, aqi        
  li   $a1, 24
  addi $v1, $zero, 12      # TH phan tu dau la max
  lw $s2, 0($a0)
  addi $s1, $zero, 12
  addi $v0, $s2, 0
  addi $a1, $zero, 23
  jal max_hour
  add  $a0, $v0, $zero
  add  $a1, $v1, $zero
  jal  print_max
  li   $v0, 10
  syscall

# max_hour: $a0 = dia chi mang, $a1 = so phan tu (>= 1)
#   tra ve $v0 = gia tri lon nhat, $v1 = chi so cua no
#   (neu co nhieu gia tri bang nhau, lay chi so nho nhat)
max_hour:
  # 25520174 Buoc 2.2
  beq $s1, $a1, backjr
  sll $s6, $s1, 2
  add $a2, $a0, $s6
  lw $s2, 0($a2)
  bgt $s2, $v0, addval
  addi $s1, $s1, 1
  j max_hour

addval:
  addi $v0, $s2, 0
  addi $v1, $s1, 0
  addi $s1, $s1, 1
  j max_hour

backjr:
  jr   $ra
  
# print_max (cho san): $a0 = chi so AQI, $a1 = gio
print_max:
  add  $t0, $a0, $zero
  li   $v0, 4
  la   $a0, m1
  syscall
  li   $v0, 1
  add  $a0, $t0, $zero
  syscall
  li   $v0, 4
  la   $a0, m2
  syscall
  li   $v0, 1
  add  $a0, $a1, $zero
  syscall
  li   $v0, 4
  la   $a0, m3
  syscall
  jr   $ra