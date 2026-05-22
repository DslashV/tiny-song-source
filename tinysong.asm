/*
    Title: Tiny song
    Author: Daniel Veronski (D/V)
    Copyright: 2026 NewLine
    made in slashplayer v0
*/

* = $0801
BasicUpstart2(start)

.const NOTE_C4 = $1150
.const NOTE_CS4 = $1258
.const NOTE_D4 = $136f
.const NOTE_DS4 = $1496
.const NOTE_E4 = $15d0
.const NOTE_C3 = $08A8
.const PULSE_WAVE = $41
.const PULSE_WAVE_GATE = $40
.const SAW_WAVE = $21
.const SAW_WAVE_GATE = $20
.const TRI_WAVE = $11
.const TRI_WAVE_GATE = $10
.const NOISE_WAVE = $81
.const NOISE_WAVE_GATE = $80
.const NOTHING_WAVE_LOL = $00
.const inst_v1 = $22
.const inst_v2 = $24
.const inst_v3 = $26
.const voice1_base = $d400
.const voice2_base = $d407
.const voice3_base = $d40e
.const voice1_index = $fb
.const voice2_index = $fc
.const voice3_index = $fd
.const delay_lo = $50
.const delay_hi = $51

* = $080d
start:
    jsr $e544
    lda #$0f
    sta $d418
    lda #$f9
    sta $d406
    sta $d40d
    sta $d414
    lda #$08
    sta $d403
    sta $d40a
    sta $d411
    lda #$00
    sta $d417
    lda #$00
    sta voice1_index
    sta voice2_index
    sta voice3_index
    lda #<1000
    sta delay_lo
    lda #>1000
    sta delay_hi
thingloop1:
    ldx #$00
thingloop2:
    lda text,x
    beq looploop
    sta $0400,x
    inx 
    jmp thingloop2
looploop:
    ldx #$00
looploop2:
    lda $d012
    cmp #$50
    bne looploop2

    ldx voice1_index
    lda inst_v1_lo,x
    sta inst_v1
    lda inst_v1_hi,x
    sta inst_v1+1

    ldx voice2_index
    lda inst_v2_lo,x
    sta inst_v2
    lda inst_v2_hi,x
    sta inst_v2+1

    ldx voice3_index
    lda inst_v3_lo,x
    sta inst_v3
    lda inst_v3_hi,x
    sta inst_v3+1

    ldx voice1_index
    lda voice1_freq_lo,x
    sta voice1_base
    lda voice1_freq_lo,x
    sta voice1_base+1

    ldx voice2_index
    lda voice2_freq_lo,x
    sta voice2_base
    lda voice2_freq_lo,x
    sta voice2_base+1

    ldx voice3_index
    lda voice3_freq_lo,x
    sta voice3_base
    lda voice3_freq_lo,x
    sta voice3_base+1

    ldy #$03
    lda (inst_v1),y
    sta voice1_base+3
    ldy #$01
    lda (inst_v1),y
    sta voice1_base+5
    ldy #$02
    lda (inst_v1),y
    sta voice1_base+6
    ldy #$00
    lda (inst_v1),y
    sta voice1_base+4

    ldy #$03
    lda (inst_v2),y
    sta voice2_base+3
    ldy #$01
    lda (inst_v2),y
    sta voice2_base+5
    ldy #$02
    lda (inst_v2),y
    sta voice2_base+6
    ldy #$00
    lda (inst_v2),y
    sta voice2_base+4

    ldy #$03
    lda (inst_v3),y
    sta voice3_base+3
    ldy #$01
    lda (inst_v3),y
    sta voice3_base+5
    ldy #$02
    lda (inst_v3),y
    sta voice3_base+6
    ldy #$00
    lda (inst_v3),y
    sta voice3_base+4

    jsr delay

    ldy #$00
    lda (inst_v1),y
    and #$fe
    sta voice1_base+4

    ldy #$00
    lda (inst_v2),y
    and #$fe
    sta voice2_base+4

    ldy #$00
    lda (inst_v3),y
    and #$fe
    sta voice3_base+4

    jsr delay

    inc voice1_index
    lda voice1_index
    cmp #$08
    bne skip_v1
    lda #$00
    sta voice1_index
skip_v1:
    inc voice2_index
    lda voice2_index
    cmp #$04
    bne skip_v2
    lda #$00
    sta voice2_index
skip_v2:
    inc voice3_index
    lda voice3_index
    cmp #$04
    bne skip_v3
    lda #$00
    sta voice3_index
skip_v3:
    jmp looploop2


delay:
    pha
    txa
    pha
    tya
    pha 
loop1:
    lda $d012
loop2:
    cmp $d012
    beq loop2

    lda delay_lo
    bne skip_hi

    lda delay_hi
    beq delay_done
    dec delay_hi
skip_hi:
    dec delay_lo
    jmp loop1
delay_done:
    pla
    tay
    pla
    tax
    pla
    rts


inst_pulse: .byte $41,$00,$f9,$08
inst_saw: .byte $21,$00,$f9,$08
inst_tri: .byte $11,$00,$f9,$08
current_dur: .byte 50
inst_v1_lo: .byte <inst_pulse, <inst_pulse, <inst_saw, <inst_saw, <inst_saw, <inst_pulse, <inst_saw, <inst_saw
inst_v1_hi: .byte >inst_pulse, >inst_pulse, >inst_saw, >inst_saw, >inst_saw, >inst_pulse, >inst_saw, >inst_saw
voice1_freq_lo: .byte <NOTE_C4,<NOTE_D4,<NOTE_E4,<NOTE_C4,<NOTE_D4,<NOTE_E4,<NOTE_C4,<NOTE_D4
voice1_freq_hi: .byte >NOTE_C4,>NOTE_D4,>NOTE_E4,>NOTE_C4,>NOTE_D4,>NOTE_E4,>NOTE_C4,>NOTE_D4

inst_v2_lo: .byte <inst_tri, <inst_tri, <inst_tri, <inst_tri
inst_v2_hi: .byte >inst_tri, >inst_tri, >inst_tri, >inst_tri
voice2_freq_lo: .byte <NOTE_C4,<NOTE_D4,<NOTE_E4,<NOTE_C4
voice2_freq_hi: .byte >NOTE_C4,>NOTE_D4,>NOTE_E4,>NOTE_C4

inst_v3_lo: .byte <inst_saw, <inst_saw
inst_v3_hi: .byte >inst_saw, >inst_saw
voice3_freq_lo: .byte <NOTE_C4,<NOTE_E4
voice3_freq_hi: .byte >NOTE_C4,>NOTE_E4

text:
    .text "tiny song by d/v".toLowerCase()