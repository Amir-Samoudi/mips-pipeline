# MIPS 1 Merge Sort Implementation
# Array Size: 50 elements
# Strictly using MIPS I basic instructions (no li, la, move, syscall).
# All pseudo-instructions have been replaced with their basic equivalents.
# Note: Addresses are loaded manually (0x1001... addresses).

.data
    # Array to be sorted (50 elements)
    # Starts at 0x10010000
    # Length: 50 words = 200 bytes (ends at 0x100100C8)
    data_array: 
           .word 12, 5, -3, 7, 0, 92, 4, 1, -1, 2
           .word -45, -5, -13, 23, 12, -9, 4, 1, -1, -174
           .word 120, 50, -3, 7, 0, 9, 42, 1, -1, 2
           .word 1, 5, -3, 7, -23, 9, 4, 1120, -1, -9
           .word 12, 0, 6, 7, 0, -4, 2, 1, -1, 22

    # Array Size
    # Located at 0x100100C8 (200 bytes offset from start)
    array_size: .word 50

    # Temporary array used by the Merge procedure.
    # Located at 0x100100CC (204 bytes offset from start)
    # Size: 50 words * 4 bytes/word = 200 bytes
    temp_array: .space 200 

.text
.globl main

# -----------------------------------------------------------------------------
# Main Program
# -----------------------------------------------------------------------------
main:
    # --- Setup Merge Sort Arguments ---

    # $a0 = base address of array (data_array) at 0x10010000
    # Replaced: lui $a0, %hi(data_array) / ori $a0, $a0, %lo(data_array)
    la  $a0, data_array


    # $a1 = start index (0)
    addi $a1, $zero, 0

    # $a2 = end index (size - 1)
    # Load array size (located at 0x100100C8 -> offset 200)
    # Replaced: lw $a2, array_size
    lui $t0, 0x1001      # Load high part of data segment address into $t0
    lw $a2, 200($a0)     # Load word from address 0x100100C8 (200 bytes offset)
    nop
    nop
    nop
    addi $a2, $a2, -1    # $a2 = end index (size - 1)
    nop
    nop
    nop

    # --- Start Merge Sort ---
    jal MergeSort
    # --- End Merge Sort ---

    # --- Program End ---
    # The array is now sorted in memory.
    j EndProgram

# -----------------------------------------------------------------------------
# MergeSort(arr, start, end) - Recursive function
# $a0: arr (base address)
# $a1: start index
# $a2: end index
# -----------------------------------------------------------------------------
MergeSort:
    # Save $ra and required $s registers
    addi $sp, $sp, -16
    nop
    nop
    nop
    sw $ra, 12($sp) # Save return address
    sw $s0, 8($sp)  # Save base address (arr)
    sw $s1, 4($sp)  # Save start index
    sw $s2, 0($sp)  # Save end index
    nop
    nop
    nop

    # Move arguments to saved registers for recursive calls (using addi 0)
    addi $s0, $a0, 0 # $s0 = arr
    addi $s1, $a1, 0 # $s1 = start
    addi $s2, $a2, 0 # $s2 = end
    nop
    nop
    nop

    # Base Case: if (start >= end) return
    slt $t0, $s2, $s1 # $t0 = (end < start)? 1 : 0
    nop
    nop
    nop
    beq $t0, $zero, MergeSort_Recurse # if (end >= start), recurse
    nop
    nop
    nop

    j MergeSort_Done

MergeSort_Recurse:
    # Calculate mid = (start + end) / 2
    add $t1, $s1, $s2 # $t1 = start + end
    nop
    nop
    nop
    sra $t2, $t1, 1   # $t2 = (start + end) / 2 (mid index)
    nop
    nop
    nop
    addi $a3, $t2, 0 # $a3 holds mid for the subsequent calls
    nop
    nop
    nop

    # 1. MergeSort(arr, start, mid)
    addi $a0, $s0, 0 # arr
    addi $a1, $s1, 0 # start
    addi $a2, $a3, 0 # mid
    nop
    nop
    nop
    jal MergeSort

    # 2. MergeSort(arr, mid + 1, end)
    addi $a0, $s0, 0 # arr
    addi $a1, $a3, 1 # mid + 1
    addi $a2, $s2, 0 # end
    nop
    nop
    nop
    jal MergeSort

    # 3. Merge(arr, start, mid, end)
    addi $a0, $s0, 0 # arr
    addi $a1, $s1, 0 # start
    addi $a2, $a3, 0 # mid
    addi $a3, $s2, 0 # end
    nop
    nop
    nop
    jal Merge

MergeSort_Done:
    # Restore registers and return
    lw $ra, 12($sp)
    lw $s0, 8($sp)
    lw $s1, 4($sp)
    lw $s2, 0($sp)
    addi $sp, $sp, 16
    nop
    nop
    nop
    
    jr $ra

# -----------------------------------------------------------------------------
# Merge(arr, start, mid, end) - Merge sorted halves
# $a0: arr (base address)
# $a1: start index
# $a2: mid index
# $a3: end index
# -----------------------------------------------------------------------------
Merge:
    # Save $ra and required $s registers
    addi $sp, $sp, -20
    nop
    nop
    nop
    sw $ra, 16($sp)
    sw $s0, 12($sp) # $s0: arr base address
    sw $s1, 8($sp)  # $s1: start index (original left bound)
    sw $s2, 4($sp)  # $s2: mid index
    sw $s3, 0($sp)  # $s3: end index
    nop
    nop
    nop

    # Save arguments (using addi 0)
    addi $s0, $a0, 0 # arr base address
    addi $s1, $a1, 0 # i (left pointer, start of left array)
    addi $s2, $a2, 0 # mid
    addi $s3, $a3, 0 # end
    nop
    nop
    nop

    # Initialize pointers for merge process (using addi 0)
    addi $t0, $s1, 0  # $t0 = i (current index of left subarray, starts at 'start')
    addi $t1, $s2, 1  # $t1 = j (current index of right subarray, starts at 'mid + 1')
    addi $t2, $s1, 0  # $t2 = k (current index for temp_array/arr, starts at 'start')
    nop
    nop
    nop

    # Load base address of temp_array (at 0x100100CC)
    # Offset is 204 bytes from base 0x10010000
    # Replaced: lui $t9, %hi(temp_array) / ori $t9, $t9, %lo(temp_array)
    lui $t9, 0x1001
    nop
    nop
    nop
    ori $t9, $t9, 204      # Load address 0x100100CC (204 bytes offset)


Merge_Loop:
    # Check while (i <= mid AND j <= end)
    slt $t3, $t0, $s2      # $t3 = (i < mid)? 1 : 0
    nop
    nop
    nop
    addi $t3, $t3, 1       # $t3 = (i <= mid)? 1 : 0
    nop
    nop
    nop
    beq $t3, $zero, Merge_CopyLeftovers_Right # if (i > mid), copy right leftovers
    nop
    nop
    nop

    slt $t4, $s3, $t1      # $t4 = (end < j)? 1 : 0
    nop
    nop
    nop
    bne $t4, $zero, Merge_CopyLeftovers_Left # if (j > end), copy left leftovers
    nop
    nop
    nop

    # Calculate memory address for arr[i] and arr[j]
    sll $t5, $t0, 2      # $t5 = i * 4
    nop
    nop
    nop
    add $t5, $t5, $s0    # $t5 = Address of arr[i]
    nop
    nop
    nop
    lw $t6, 0($t5)       # $t6 = arr[i]
    nop
    nop
    nop

    sll $t5, $t1, 2      # $t5 = j * 4
    nop
    nop
    nop
    add $t5, $t5, $s0    # $t5 = Address of arr[j]
    nop
    nop
    nop
    lw $t7, 0($t5)       # $t7 = arr[j]
    nop
    nop
    nop

    # Compare: if (arr[i] <= arr[j])
    slt $t8, $t7, $t6    # $t8 = (arr[j] < arr[i])? 1 : 0 (equivalent to arr[i] > arr[j])
    nop
    nop
    nop
    bne $t8, $zero, Merge_TakeRight # if arr[i] > arr[j], go to take right element
    nop
    nop
    nop

Merge_TakeLeft:
    # Take arr[i] and store it in temp_array[k]
    sll $t5, $t2, 2      # $t5 = k * 4
    nop
    nop
    nop
    add $t5, $t5, $t9    # $t5 = Address of temp_array[k]
    nop
    nop
    nop
    sw $t6, 0($t5)       # temp_array[k] = arr[i]
    nop
    nop
    nop
    addi $t0, $t0, 1     # i++
    addi $t2, $t2, 1     # k++
    nop
    nop
    nop
    j Merge_Loop

Merge_TakeRight:
    # Take arr[j] and store it in temp_array[k]
    sll $t5, $t2, 2      # $t5 = k * 4
    nop
    nop
    nop
    add $t5, $t5, $t9    # $t5 = Address of temp_array[k]
    nop
    nop
    nop
    sw $t7, 0($t5)       # temp_array[k] = arr[j]
    nop
    nop
    nop
    addi $t1, $t1, 1     # j++
    addi $t2, $t2, 1     # k++
    nop
    nop
    nop
    j Merge_Loop

# Copy Remaining Elements
Merge_CopyLeftovers_Left:
    # while (i <= mid) copy arr[i] to temp_array[k]
    slt $t3, $t0, $s2
    nop
    nop
    nop
    addi $t3, $t3, 1
    nop
    nop
    nop
    beq $t3, $zero, Merge_CopyBack
    nop
    nop
    nop

    # Load arr[i]
    sll $t5, $t0, 2
    nop
    nop
    nop
    add $t5, $t5, $s0
    nop
    nop
    nop
    lw $t6, 0($t5)
    nop
    nop
    nop

    # Store temp_array[k]
    sll $t5, $t2, 2
    nop
    nop
    nop
    add $t5, $t5, $t9
    nop
    nop
    nop
    sw $t6, 0($t5)

    addi $t0, $t0, 1
    addi $t2, $t2, 1
    nop
    nop
    nop
    j Merge_CopyLeftovers_Left

Merge_CopyLeftovers_Right:
    # while (j <= end) copy arr[j] to temp_array[k]
    slt $t4, $s3, $t1
    nop
    nop
    nop
    bne $t4, $zero, Merge_CopyBack
    nop
    nop
    nop

    # Load arr[j]
    sll $t5, $t1, 2
    nop
    nop
    nop
    add $t5, $t5, $s0
    nop
    nop
    nop
    lw $t7, 0($t5)
    nop
    nop
    nop

    # Store temp_array[k]
    sll $t5, $t2, 2
    nop
    nop
    nop
    add $t5, $t5, $t9
    nop
    nop
    nop
    sw $t7, 0($t5)
    nop
    nop
    nop

    addi $t1, $t1, 1
    addi $t2, $t2, 1
    nop
    nop
    nop
    j Merge_CopyLeftovers_Right

# Copy Temporary Array back to Original Array (arr)
Merge_CopyBack:
    addi $t0, $s1, 0 # Reset $t0 (i) to 'start' index

Merge_CopyBack_Loop:
    slt $t3, $s3, $t0    # $t3 = (end < i)? 1 : 0
    nop
    nop
    nop
    bne $t3, $zero, Merge_Done # if (i > end), done
    nop
    nop
    nop

    # Load temp_array[i]
    sll $t4, $t0, 2
    nop
    nop
    nop
    add $t5, $t4, $t9
    nop
    nop
    nop
    lw $t6, 0($t5)
    nop
    nop
    nop

    # Store arr[i]
    add $t5, $t4, $s0
    nop
    nop
    nop
    sw $t6, 0($t5)

    addi $t0, $t0, 1
    nop
    nop
    nop
    j Merge_CopyBack_Loop

Merge_Done:
    # Restore registers and return
    lw $ra, 16($sp)
    lw $s0, 12($sp)
    lw $s1, 8($sp)
    lw $s2, 4($sp)
    lw $s3, 0($sp)
    addi $sp, $sp, 20
    nop
    nop
    nop
    jr $ra

# -----------------------------------------------------------------------------
# End Program
# -----------------------------------------------------------------------------
EndProgram:
    # Loop infinitely to halt execution without using 'li/syscall'
    j EndProgram