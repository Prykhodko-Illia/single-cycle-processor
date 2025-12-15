main:
    addi x10, x0, 40
    addi x11, x0, 44

    addi x5, x0, 5
    addi x6, x0, 3
    addi x7, x0, 4
    slli x12, x5, 1
    slli x13, x6, 11
    or x12, x12, x13
    slli x14, x7, 21
    or x12, x12, x14
    
    ori x12, x12, 1
    sw x12, 0(x10)
wait1_1:
    lw x15, 0(x11)
    andi x15, x15, 1
    beq x15, x0, wait1_1
    andi x12, x12, -2
    sw x12, 0(x10)
    
    ori x12, x12, 1
    sw x12, 0(x10)
wait1_2:
    lw x15, 0(x11)
    andi x15, x15, 1
    beq x15, x0, wait1_2
    andi x12, x12, -2
    sw x12, 0(x10)

    addi x5, x0, 10
    addi x6, x0, 8
    addi x7, x0, 12
    slli x12, x5, 1
    slli x13, x6, 11
    or x12, x12, x13
    slli x14, x7, 21
    or x12, x12, x14
    
    ori x12, x12, 1
    sw x12, 0(x10)
wait2_1:
    lw x15, 0(x11)
    andi x15, x15, 1
    beq x15, x0, wait2_1
    andi x12, x12, -2
    sw x12, 0(x10)
    
    ori x12, x12, 1
    sw x12, 0(x10)
wait2_2:
    lw x15, 0(x11)
    andi x15, x15, 1
    beq x15, x0, wait2_2
    andi x12, x12, -2
    sw x12, 0(x10)
    
    ori x12, x12, 1
    sw x12, 0(x10)


    addi x5, x0, 15
    addi x6, x0, 20
    addi x7, x0, 18
    slli x12, x5, 1
    slli x13, x6, 11
    or x12, x12, x13
    slli x14, x7, 21
    or x12, x12, x14
    
    ori x12, x12, 1
    sw x12, 0(x10)
wait3_1:
    lw x15, 0(x11)
    andi x15, x15, 1
    beq x15, x0, wait3_1
    andi x12, x12, -2
    sw x12, 0(x10)
    
    ori x12, x12, 1
    sw x12, 0(x10)
wait3_2:
    lw x15, 0(x11)
    andi x15, x15, 1
    beq x15, x0, wait3_2
    andi x12, x12, -2
    sw x12, 0(x10)

    addi x20, x0, 25
    addi x21, x0, 100
    sw x20, 0(x21)

done:
    beq x0, x0, done