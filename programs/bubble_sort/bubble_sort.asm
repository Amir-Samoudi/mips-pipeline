# MIPS 1 Bubble Sort Implementation
# Array Size: 50 elements
# Base Address: 0x00000000

.data
    # In a real MIPS simulator like MARS, data starts at 0x10010000.
    # However, per your request, the logic assumes base address 0x00000000.
    # We place the data here, but the code uses $s0 = 0 to access it.
    array: .word 12, 5, -3, 7, 0, 92, 4, 1, -1, 2
           .word -45, -5, -13, 23, 12, -9, 4, 1, -1, -174
           .word 120, 50, -3, 7, 0, 9, 42, 1, -1, 2
           .word 1, 5, -3, 7, -23, 9, 4, 1120, -1, -9
           .word 12, 0, 6, 7, 0, -4, 2, 1, -1, 22

.text
.globl main

main:
    # --- Initialization ---
    la   $s0, array         # Load address of label 'array' into $s0 (Standard method)
    addi $s1, $zero, 49     # $s1 = 49 (N - 1)
    add  $t0, $zero, $zero  # $t0 = 0 (i = 0)

    # --- Outer Loop (i) ---
    # for (int i = 0; i < 49; i++)
OuterLoop:
    # Check outer loop condition (i < 49)
    # Using slt and beq to simulate branch if i >= 49
    slt  $t6, $t0, $s1      # $t6 = 1 if i < 49, else 0
    beq  $t6, $zero, Exit   # If $t6 == 0 (i >= 49), Exit

    # --- Inner Loop Setup ---
    # Limit for j = 49 - i
    sub  $t2, $s1, $t0      # $t2 = 49 - i
    add  $t1, $zero, $zero  # $t1 = 0 (j = 0)

    # --- Inner Loop (j) ---
    # for (int j = 0; j < 49-i; j++)
InnerLoop:
    # Check inner loop condition (j < 49 - i)
    slt  $t6, $t1, $t2      # $t6 = 1 if j < (49-i), else 0
    beq  $t6, $zero, EndInner # If $t6 == 0, break inner loop

    # --- Address Calculation ---
    # Calculate address of a[j]: Base + (j * 4)
    sll  $t3, $t1, 2        # $t3 = j * 4 (shift left 2)

    add  $t3, $s0, $t3      # $t3 = Base + Offset (Address of a[j])

    # --- Load Elements ---
    lw   $t4, 0($t3)        # $t4 = a[j]
    lw   $t5, 4($t3)        # $t5 = a[j+1] (Next word is 4 bytes away)

    # --- Comparison ---
    # if (a[j] > a[j+1])
    # We check if a[j+1] < a[j]. If true, we swap.
    slt  $t6, $t5, $t4      # Set $t6 = 1 if a[j+1] < a[j]
    beq  $t6, $zero, NoSwap # If a[j+1] >= a[j], skip swap

    # --- Swap ---
    # a[j] and a[j+1] are already in $t4 and $t5
    sw   $t5, 0($t3)        # Store a[j+1] into a[j]'s address
    sw   $t4, 4($t3)        # Store a[j] into a[j+1]'s address

NoSwap:
    # --- Increment Inner Loop ---
    addi $t1, $t1, 1        # j++
    j    InnerLoop          # Jump back to start of inner loop

EndInner:
    # --- Increment Outer Loop ---
    addi $t0, $t0, 1        # i++
    j    OuterLoop          # Jump back to start of outer loop

Exit:
    # --- End of Program ---
    # Infinite loop to stop execution
    j    Exit
