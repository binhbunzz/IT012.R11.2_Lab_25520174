# Ma nguon 2 - a = b + c
.text
.globl main
main:
	addi $t1, $zero, 7	# b = 7
	addi $t2, $zero, 5	# c = 5
	add $t0, $t1, $t2       # a = b + c
   	 li   $v0, 10
    	syscall 

# Ma nguon 3 - dien nang tieu thu cua mot ho gia dinh (so lieu gia lap, kWh)
# Bien       Thanh ghi
# reading0   $s0   dau thang 1
# reading1   $s1   dau thang 2
# reading2   $s2   dau thang 3
# reading3   $s3   cuoi thang 3
# usage1     $t0   dien nang thang 1
# usage2     $t1   dien nang thang 2
# usage3     $t2   dien nang thang 3
# total      $t3   usage1 + usage2 + usage3
.text
.globl main
main:
    addi $s0, $zero, 1200
    addi $s1, $zero, 1350
    addi $s2, $zero, 1475
    addi $s3, $zero, 1640
 
    sub $s0, $s1, $s0	# >>> usage1 = reading1 - reading0
    sub $s1, $s2, $s1	# >>> usage2 = reading2 - reading1
    sub $s2, $s3, $s2	# >>> usage3 = reading3 - reading2
    add $s3, $s0, $s1	# >>> total = usage1 + usage2 + usage3   (hai lenh add)
    add $s3, $s3, $s2
    
    li   $v0, 10
    syscall

# Ma nguon 4 - chuyen cau lenh thanh lenh hop ngu
.text
.globl main
main:
    addi $s0, $zero, 8       # y = 8
    addi $s1, $zero, 5       # z = 5
    addi $s2, $zero, 3       # w = 3
 
    # 25520174 cac lenh cho x1, x2, x3 va x4
    add $t0, $s0, $s1	# >>> x1 = y + z + w
    add $t0, $t0, $s2
    add $t1, $s0, $s1	# >>> x2 = (y + z) - (w + 5)
    addi $t5, $s2, 5
    sub $t1, $t1, $t5 
    add $t2, $zero, $s0	# >>> x3 = y   (sao chép)
    sub $t3, $s1, $s0	# >>> x4 = z - y
    
    li   $v0, 10
    syscall
