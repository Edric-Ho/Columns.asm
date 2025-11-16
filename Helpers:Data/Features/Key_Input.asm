############################################################
# keyboard_test.asm
# - Polls keyboard MMIO at 0xffff0000
# - Exits program when 'q' (ASCII 113) is pressed
############################################################

.data
keyboard_address: .word 0xffff0000   # base address of keyboard device

# Key code for 'q'
.eqv KEY_Q 113

.text
.globl main

main:
    # Load keyboard base once
    lw   $t0, keyboard_address      # $t0 = 0xffff0000

keyboard_poll:
    # Read flag (first word)
    lw   $t8, 0($t0)                # $t8 = flag (0 or 1)

    bne  $t8, 1, keyboard_poll      # if flag != 1 → no key yet
    nop

    # A key is pressed → read ASCII (second word)
    lw   $t2, 4($t0)                # $t2 = ASCII code

    # Check if 'q'
    li   $t3, KEY_Q
    bne  $t2, $t3, keyboard_poll    # if not 'q' → keep polling
    nop

    # If we get here, key was 'q' → exit
    li   $v0, 10                    # SPIM/Saturn: syscall 10 = exit
    syscall