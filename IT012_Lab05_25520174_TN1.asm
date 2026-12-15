# Ma nguon 1 -- thu tuc usage
.data
nl: .asciiz "\n"
.text
.globl main
main:
  li   $a0, 1000        # chi so dau thang 1
  li   $a1, 1095        # chi so cuoi thang 1
  jal  usage
  add  $a0, $v0, $zero
  li   $v0, 1
  syscall
  li   $v0, 4
  la   $a0, nl
  syscall
  li   $a0, 1095        # chi so dau thang 2
  li   $a1, 1205        # chi so cuoi thang 2
  jal  usage
  add  $a0, $v0, $zero
  li   $v0, 1
  syscall
  li   $v0, 10
  syscall
# usage: $a0 = chi so dau, $a1 = chi so cuoi, $v0 = dien nang
usage:
  sub  $v0, $a1, $a0
  jr   $ra



# Ma nguon 2 -- thu tuc tier
.data
prompt: .asciiz "Nhap dien nang (kWh): "
msg:    .asciiz "Bac: "
.text
.globl main
main:
  li   $v0, 4
  la   $a0, prompt
  syscall
  li   $v0, 5           # doc kWh, ket qua o $v0
  syscall
  add $a0, $zero, $v0	# 25520174 dat tham so va goi tier
  jal tier
  add $s1, $zero, $v0		
  li $v0, 4		# 25520174 in "Bac: " roi in ket qua cua tier
  la $a0, msg
  syscall
  li $v0, 1
  add $a0, $s1, $zero
  syscall
  li   $v0, 10
  syscall
# tier: $a0 = dien nang (kWh), tra ve $v0 = bac gia (1..4)
tier:  
  addi $s0, $zero, 100  
  addi $s1, $zero, 150
  addi $s2, $zero, 200
  bgt $v0, $s0, bac2	# 25520174 xac dinh bac theo Bang 2
  addi $v0, $zero, 1
  jr $ra
  bac2:
    bgt $v0, $s1, bac3
    addi $v0, $zero, 2
    jr $ra
  bac3:
    bgt $v0, $s2, bac3
    addi $v0, $zero, 3
    jr $ra	          	       
  addi $v0, $zero, 4  
  jr   $ra
