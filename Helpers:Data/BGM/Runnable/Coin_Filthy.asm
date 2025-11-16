############################################################
# Columns BGM player (single track)
# Uses (delta_ms, pitch, duration_ms) data as melody_events
############################################################

.eqv INST_PIANO   0
.eqv VOL_DEFAULT  100

############################################################
# DATA
############################################################
.data

melody_events:
    # .word delta_ms(Wait time to start this note), pitch(MIDI note), duration_ms(play it for ...ms seconds)
    .word 28, 52, 114
    .word 0, 61, 1318
    .word 0, 81, 229
    .word 115, 52, 372
    .word 115, 57, 487
    .word 0, 81, 258
    .word 258, 49, 831
    .word 0, 52, 1204
    .word 0, 81, 487
    .word 229, 57, 774
    .word 115, 78, 716
    .word 114, 50, 487
    .word 0, 59, 114
    .word 115, 59, 1605
    .word 143, 55, 458
    .word 230, 47, 1089
    .word 0, 50, 258
    .word 0, 79, 286
    .word 114, 78, 1060
    .word 115, 55, 1060
    .word 0, 76, 1032
    .word 29, 50, 1175
    .word 115, 74, 745
    .word 114, 73, 487
    .word 230, 52, 143
    .word 0, 57, 487
    .word 143, 52, 344
    .word 115, 73, 573
    .word 114, 54, 946
    .word 0, 61, 974
    .word 115, 52, 716
    .word 0, 57, 1290
    .word 115, 74, 831
    .word 114, 59, 1261
    .word 0, 76, 974
    .word 258, 55, 1347
    .word 230, 45, 1261
    .word 0, 52, 1462
    .word 487, 78, 487
    .word 230, 54, 114
    .word 114, 54, 372
    .word 144, 78, 745
    .word 114, 50, 1060
    .word 115, 54, 716
    .word 115, 79, 831
    .word 114, 57, 258
    .word 0, 81, 602
    .word 258, 57, 716
    .word 230, 54, 1347
    .word 115, 81, 544
    .word 114, 50, 1060
    .word 0, 79, 1175
    .word 144, 78, 802
    .word 114, 49, 487
    .word 0, 57, 1462
    .word 488, 49, 1519
    .word 0, 52, 1978
    .word 0, 81, 1032
    .word 458, 45, 1662
    .word 0, 50, 1662
    .word 0, 78, 1576
    .word 975, 59, 716
    .word 0, 79, 229
    .word 230, 79, 745
    .word 229, 55, 745
    .word 143, 78, 344
    .word 115, 59, 487
    .word 0, 76, 487
    .word 115, 81, 372
    .word 114, 57, 258
    .word 0, 78, 258
    .word 258, 55, 659
    .word 230, 52, 1060
    .word 0, 73, 487
    .word 258, 54, 1146
    .word 229, 73, 258
    .word 230, 57, 258
    .word 28, 73, 1261
    .word 115, 74, 1032
    .word 115, 49, 1806
    .word 0, 57, 946
    .word 0, 76, 1462
    .word 716, 78, 1204
    .word 230, 52, 1462
    .word 0, 57, 1290
    .word 487, 59, 1204
    .word 0, 81, 1175
    .word 230, 61, 745
    .word 258, 54, 1605
    .word 0, 62, 974
    .word 0, 78, 602
    .word 487, 61, 1806
    .word 115, 78, 974
    .word 114, 59, 1347
    .word 0, 76, 1060
    .word 115, 74, 802
    .word 115, 57, 2007
    .word 0, 73, 2408
    .word 717, 54, 258
    .word 0, 74, 258
    .word 258, 54, 2379
    .word 0, 74, 1720
    .word -1, 0, 0   # sentinel

############################################################
# CODE
############################################################
        .text
        .globl main

main:
########################################################
# Prime MIDI system with a silent note so Saturn loads
# its soundfonts.
########################################################
    li   $v0, 31              # MIDI Out (async)
    li   $a0, 60              # pitch (middle C)
    li   $a1, 0               # duration 0 = silent
    li   $a2, INST_PIANO      # instrument
    li   $a3, VOL_DEFAULT     # volume
    syscall

song_restart:
    la   $t0, melody_events   # pointer to first event

next_event:
    lw   $t1, 0($t0)          # delta_ms before this note
    lw   $t2, 4($t0)          # pitch (0–127)
    lw   $t3, 8($t0)          # duration_ms

    li   $t4, -1
    beq  $t1, $t4, song_restart   # if delta == -1, loop song

########################################################
# 1. Wait delta_ms since previous note
########################################################
    blez $t1, skip_sleep
    li   $v0, 32              # sleep (ms)
    move $a0, $t1             # a0 = delta_ms
    syscall
skip_sleep:

########################################################
# 2. Play this note (if pitch != 0)
########################################################
    beqz $t2, skip_note       # 0 pitch = rest
    li   $v0, 31              # MIDI Out (async)
    move $a0, $t2             # pitch
    move $a1, $t3             # duration
    li   $a2, INST_PIANO
    li   $a3, VOL_DEFAULT
    syscall
skip_note:

########################################################
# 3. Advance to next event (3 words = 12 bytes)
########################################################
    addi $t0, $t0, 12
    j    next_event