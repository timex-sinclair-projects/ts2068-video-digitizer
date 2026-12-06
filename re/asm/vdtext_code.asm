; z80dasm 1.2.0
; command line: z80dasm -a -l -g 0xf980 -o asm/vdtext_code.asm bin/vdtext_code.bin

	org 0f980h

	di			;f980
	ld a,007h		;f981
	set 3,a			;f983
	out (000h),a		;f985
	ld hl,00000h		;f987
	ld (0f9a4h),hl		;f98a
	ld d,05fh		;f98d
lf98fh:
	call sub_f9e4h		;f98f
	dec d			;f992
	jr nz,lf98fh		;f993
lf995h:
	ld e,080h		;f995
lf997h:
	ld d,0c0h		;f997
	call sub_f9e4h		;f999
	ld hl,0f800h		;f99c
lf99fh:
	ld c,(hl)		;f99f
	inc hl			;f9a0
	ld b,(hl)		;f9a1
	push hl			;f9a2
	ld hl,00020h		;f9a3
	add hl,bc		;f9a6
lf9a7h:
	in a,(000h)		;f9a7
	bit 0,a			;f9a9
	jr nz,lf9a7h		;f9ab
	bit 1,a			;f9ad
	jr z,lf9b9h		;f9af
	ld a,e			;f9b1
	xor 0ffh		;f9b2
	ld b,a			;f9b4
	ld a,(hl)		;f9b5
	and b			;f9b6
	jr lf9bbh		;f9b7
lf9b9h:
	ld a,(hl)		;f9b9
	or e			;f9ba
lf9bbh:
	ld (hl),a		;f9bb
	pop hl			;f9bc
	inc hl			;f9bd
	dec d			;f9be
	jr nz,lf99fh		;f9bf
	rr e			;f9c1
	jr nc,lf997h		;f9c3
	ld a,(0f9a4h)		;f9c5
	inc a			;f9c8
	ld (0f9a4h),a		;f9c9
	cp 020h			;f9cc
	jr nz,lf995h		;f9ce
	ld a,000h		;f9d0
	out (000h),a		;f9d2
lf9d4h:
	ld b,004h		;f9d4
lf9d6h:
	ld c,0ffh		;f9d6
lf9d8h:
	ld a,0ffh		;f9d8
lf9dah:
	dec a			;f9da
	jr nz,lf9dah		;f9db
	dec c			;f9dd
	jr nz,lf9d8h		;f9de
	djnz lf9d6h		;f9e0
	ei			;f9e2
	ret			;f9e3
sub_f9e4h:
	in a,(000h)		;f9e4
	bit 0,a			;f9e6
	jr nz,sub_f9e4h		;f9e8
	ld a,004h		;f9ea
lf9ech:
	dec a			;f9ec
	jr nz,lf9ech		;f9ed
	in a,(000h)		;f9ef
	bit 0,a			;f9f1
	jr nz,sub_f9e4h		;f9f3
	ld b,004h		;f9f5
lf9f7h:
	ld a,0bbh		;f9f7
lf9f9h:
	dec a			;f9f9
	jr nz,lf9f9h		;f9fa
	djnz lf9f7h		;f9fc
	ret			;f9fe
	di			;f9ff
	ld a,(0f982h)		;fa00
	set 3,a			;fa03
	out (000h),a		;fa05
	res 3,a			;fa07
	out (000h),a		;fa09
	jr lf9d4h		;fa0b
	ld a,000h		;fa0d
	ld hl,09800h		;fa0f
	ld b,080h		;fa12
lfa14h:
	ld c,0c0h		;fa14
lfa16h:
	ld (hl),a		;fa16
	inc hl			;fa17
	dec c			;fa18
	jr nz,lfa16h		;fa19
	dec b			;fa1b
	jr nz,lfa14h		;fa1c
	ret			;fa1e
lfa1fh:
	nop			;fa1f
	ld de,09800h		;fa20
	ld c,000h		;fa23
lfa25h:
	ld b,0c0h		;fa25
lfa27h:
	call sub_fa51h		;fa27
	dec b			;fa2a
	call sub_fa51h		;fa2b
	ld a,(hl)		;fa2e
	cp 003h			;fa2f
	jr z,lfa46h		;fa31
	cp 002h			;fa33
	jr nz,lfa3bh		;fa35
	ld a,003h		;fa37
	jr lfa45h		;fa39
lfa3bh:
	cp 001h			;fa3b
	jr nz,lfa43h		;fa3d
	ld a,030h		;fa3f
	jr lfa45h		;fa41
lfa43h:
	ld a,033h		;fa43
lfa45h:
	ld (de),a		;fa45
lfa46h:
	ld a,000h		;fa46
	ld (hl),a		;fa48
	inc de			;fa49
	dec b			;fa4a
	jr nz,lfa27h		;fa4b
	inc c			;fa4d
	jr nz,lfa25h		;fa4e
	ret			;fa50
sub_fa51h:
	push bc			;fa51
	ld a,0c0h		;fa52
	sub b			;fa54
	ccf			;fa55
	jr nc,lfa62h		;fa56
	call 02609h		;fa58
	ld b,a			;fa5b
	inc b			;fa5c
	ld a,(hl)		;fa5d
lfa5eh:
	rlca			;fa5e
	djnz lfa5eh		;fa5f
	rra			;fa61
lfa62h:
	ld hl,lfa1fh		;fa62
	rl (hl)			;fa65
	pop bc			;fa67
	ret			;fa68
	ld hl,04000h		;fa69
	ld bc,01800h		;fa6c
lfa6fh:
	ld a,(hl)		;fa6f
	xor 0ffh		;fa70
	ld (hl),a		;fa72
	inc hl			;fa73
	dec bc			;fa74
	ld a,b			;fa75
	or c			;fa76
	jr nz,lfa6fh		;fa77
	ret			;fa79
	ld hl,04000h		;fa7a
	ld d,0c0h		;fa7d
lfa7fh:
	ld e,020h		;fa7f
lfa81h:
	ld b,008h		;fa81
	ld a,(hl)		;fa83
lfa84h:
	bit 0,a			;fa84
	jr z,lfa8ch		;fa86
	set 7,c			;fa88
	jr lfa8eh		;fa8a
lfa8ch:
	res 7,c			;fa8c
lfa8eh:
	rra			;fa8e
	rl c			;fa8f
	djnz lfa84h		;fa91
	ld (hl),c		;fa93
	inc hl			;fa94
	dec e			;fa95
	jr nz,lfa81h		;fa96
	dec hl			;fa98
	ld bc,0001fh		;fa99
lfa9ch:
	ld a,(hl)		;fa9c
	add a,000h		;fa9d
	sbc hl,bc		;fa9f
	ld e,(hl)		;faa1
	ld (hl),a		;faa2
	add hl,bc		;faa3
	ld (hl),e		;faa4
	dec hl			;faa5
	dec bc			;faa6
	dec bc			;faa7
	ld a,c			;faa8
	cp 0ffh			;faa9
	jr nz,lfa9ch		;faab
	ld bc,00011h		;faad
	add hl,bc		;fab0
	dec d			;fab1
	jr nz,lfa7fh		;fab2
	ret			;fab4
	di			;fab5
	exx			;fab6
	push hl			;fab7
	push de			;fab8
	push bc			;fab9
	ld d,003h		;faba
	ld a,00ch		;fabc
	ld c,a			;fabe
	sub d			;fabf
	ld b,000h		;fac0
lfac2h:
	inc b			;fac2
	sub 003h		;fac3
	jr nz,lfac2h		;fac5
	ld a,d			;fac7
	add a,b			;fac8
	ld e,a			;fac9
	add a,b			;faca
	ld b,a			;facb
	ld hl,0ffffh		;facc
	exx			;facf
	ld ix,09800h		;fad0
	ld hl,04000h		;fad4
	ld e,000h		;fad7
	ld b,000h		;fad9
	ld d,080h		;fadb
lfaddh:
	push hl			;fadd
	push bc			;fade
	bit 0,b			;fadf
	exx			;fae1
	jr z,lfae8h		;fae2
	ld h,0d0h		;fae4
	jr lfaeah		;fae6
lfae8h:
	ld h,0a8h		;fae8
lfaeah:
	exx			;faea
	call sub_fb04h		;faeb
	pop bc			;faee
	pop hl			;faef
	inc e			;faf0
	inc b			;faf1
	jr z,lfafdh		;faf2
	rrc d			;faf4
	jr nc,lfaddh		;faf6
	inc hl			;faf8
	ld d,080h		;faf9
	jr lfaddh		;fafb
lfafdh:
	exx			;fafd
	pop bc			;fafe
	pop de			;faff
	pop hl			;fb00
	exx			;fb01
	ei			;fb02
	ret			;fb03
sub_fb04h:
	ld bc,00107h		;fb04
	ld a,(sub_fb04h+1)	;fb07
	cp 007h			;fb0a
	jr nz,lfb17h		;fb0c
	ld b,002h		;fb0e
lfb10h:
	ld a,(sub_fb04h+1)	;fb10
	cp 007h			;fb13
	jr z,lfb61h		;fb15
lfb17h:
	ld a,(ix+000h)		;fb17
	bit 0,h			;fb1a
	jr nz,lfb28h		;fb1c
	srl a			;fb1e
	srl a			;fb20
	srl a			;fb22
	srl a			;fb24
	jr lfb2ah		;fb26
lfb28h:
	inc ix			;fb28
lfb2ah:
	and 00fh		;fb2a
	sub c			;fb2c
	jr nc,lfb34h		;fb2d
lfb2fh:
	ld a,d			;fb2f
	or (hl)			;fb30
	ld (hl),a		;fb31
	jr lfb3fh		;fb32
lfb34h:
	sub b			;fb34
	jr nc,lfb3bh		;fb35
	bit 0,e			;fb37
	jr nz,lfb2fh		;fb39
lfb3bh:
	ld a,d			;fb3b
	cpl			;fb3c
	and (hl)		;fb3d
	ld (hl),a		;fb3e
lfb3fh:
	inc e			;fb3f
	inc h			;fb40
	ld a,h			;fb41
	and 007h		;fb42
	jr nz,lfb10h		;fb44
	ld a,l			;fb46
	and 0e0h		;fb47
	cp 0e0h			;fb49
	jr z,lfb57h		;fb4b
	ld a,020h		;fb4d
	add a,l			;fb4f
	ld l,a			;fb50
	ld a,h			;fb51
	sub 008h		;fb52
	ld h,a			;fb54
	jr lfb10h		;fb55
lfb57h:
	ld a,h			;fb57
	cp 058h			;fb58
	ret z			;fb5a
	ld a,l			;fb5b
	and 01fh		;fb5c
	ld l,a			;fb5e
	jr lfb10h		;fb5f
lfb61h:
	ld a,(ix+000h)		;fb61
	bit 0,h			;fb64
	jr nz,lfb72h		;fb66
	srl a			;fb68
	srl a			;fb6a
	srl a			;fb6c
	srl a			;fb6e
	jr lfb74h		;fb70
lfb72h:
	inc ix			;fb72
lfb74h:
	and 00fh		;fb74
	exx			;fb76
	inc l			;fb77
	cp d			;fb78
	jp p,lfb7fh		;fb79
	exx			;fb7c
	jr lfb2fh		;fb7d
lfb7fh:
	cp c			;fb7f
	jp m,lfb86h		;fb80
	exx			;fb83
	jr lfb3bh		;fb84
lfb86h:
	cp e			;fb86
	jp m,lfbb3h		;fb87
	cp b			;fb8a
	jp m,lfba0h		;fb8b
	bit 0,l			;fb8e
	jr z,lfb99h		;fb90
	bit 2,h			;fb92
	exx			;fb94
	jr z,lfb3bh		;fb95
	jr lfb2fh		;fb97
lfb99h:
	bit 3,h			;fb99
	exx			;fb9b
	jr z,lfb3bh		;fb9c
	jr lfb2fh		;fb9e
lfba0h:
	bit 0,l			;fba0
	jr z,lfbabh		;fba2
	bit 4,h			;fba4
	exx			;fba6
	jr z,lfb3bh		;fba7
	jr lfb2fh		;fba9
lfbabh:
	bit 5,h			;fbab
	exx			;fbad
	jr z,lfb3bh		;fbae
	jp lfb2fh		;fbb0
lfbb3h:
	bit 0,l			;fbb3
	jr z,lfbc0h		;fbb5
	bit 6,h			;fbb7
	exx			;fbb9
	jp z,lfb3bh		;fbba
	jp lfb2fh		;fbbd
lfbc0h:
	bit 7,h			;fbc0
	exx			;fbc2
	jp z,lfb3bh		;fbc3
	jp lfb2fh		;fbc6
	inc bc			;fbc9
	inc c			;fbca
	nop			;fbcb
	ld bc,00704h		;fbcc
	ld (bc),a		;fbcf
	dec b			;fbd0
	rlca			;fbd1
	inc bc			;fbd2
	ld b,007h		;fbd3
	ld bc,0070ah		;fbd5
	ld (bc),a		;fbd8
	dec bc			;fbd9
	rlca			;fbda
	inc bc			;fbdb
	inc c			;fbdc
	rlca			;fbdd
	inc b			;fbde
	dec c			;fbdf
	rlca			;fbe0
	dec b			;fbe1
	ld c,007h		;fbe2
	add hl,bc		;fbe4
	inc c			;fbe5
	rlca			;fbe6
	ld a,(bc)		;fbe7
	dec c			;fbe8
	rlca			;fbe9
	dec bc			;fbea
	ld c,007h		;fbeb
	inc bc			;fbed
	inc c			;fbee
	ld c,0f3h		;fbef
	ld b,0c0h		;fbf1
	jp 00a05h		;fbf3
	ld de,07d00h		;fbf6
	ld hl,04000h		;fbf9
	ld bc,01b00h		;fbfc
	ldir			;fbff
	ret			;fc01
	ld hl,07d00h		;fc02
	ld de,04000h		;fc05
	ld bc,01b00h		;fc08
	ldir			;fc0b
	ret			;fc0d
	ld de,0fd00h		;fc0e
	push de			;fc11
	ld bc,00300h		;fc12
	ld hl,03c00h		;fc15
	inc h			;fc18
lfc19h:
	ld a,(hl)		;fc19
	and a			;fc1a
	rra			;fc1b
	or (hl)			;fc1c
	ld (de),a		;fc1d
	inc hl			;fc1e
	inc de			;fc1f
	dec c			;fc20
	jr nz,lfc19h		;fc21
	djnz lfc19h		;fc23
	pop hl			;fc25
	dec h			;fc26
	ld (05c36h),hl		;fc27
	ret			;fc2a
	ld hl,00101h		;fc2b
lfc2eh:
	ld d,h			;fc2e
	ld e,l			;fc2f
	call sub_fc71h		;fc30
	jr z,lfc7dh		;fc33
	dec d			;fc35
	dec e			;fc36
	call sub_fc71h		;fc37
	jr nz,lfc7dh		;fc3a
	inc d			;fc3c
	call sub_fc71h		;fc3d
	jr nz,lfc7dh		;fc40
	inc d			;fc42
	call sub_fc71h		;fc43
	jr nz,lfc7dh		;fc46
	inc e			;fc48
	call sub_fc71h		;fc49
	jr nz,lfc7dh		;fc4c
	inc e			;fc4e
	call sub_fc71h		;fc4f
	jr nz,lfc7dh		;fc52
	dec d			;fc54
	call sub_fc71h		;fc55
	jr nz,lfc7dh		;fc58
	dec d			;fc5a
	call sub_fc71h		;fc5b
	jr nz,lfc7dh		;fc5e
	dec e			;fc60
	call sub_fc71h		;fc61
	jr nz,lfc7dh		;fc64
	ld b,h			;fc66
	ld c,l			;fc67
	ld a,000h		;fc68
	push hl			;fc6a
	call sub_fc8ch		;fc6b
	pop hl			;fc6e
	jr lfc7dh		;fc6f
sub_fc71h:
	ld b,d			;fc71
	ld c,e			;fc72
	ld a,0ffh		;fc73
	push hl			;fc75
	push de			;fc76
	call sub_fc8ch		;fc77
	pop de			;fc7a
	pop hl			;fc7b
	ret			;fc7c
lfc7dh:
	inc h			;fc7d
	ld a,h			;fc7e
	cp 0ffh			;fc7f
	jr nz,lfc2eh		;fc81
	ld h,001h		;fc83
	inc l			;fc85
	ld a,l			;fc86
	cp 0bfh			;fc87
	jr nz,lfc2eh		;fc89
	ret			;fc8b
sub_fc8ch:
	push af			;fc8c
	add a,000h		;fc8d
	ld d,000h		;fc8f
	ld e,c			;fc91
	rl e			;fc92
	rl d			;fc94
	ld hl,0f800h		;fc96
	add hl,de		;fc99
	ld e,(hl)		;fc9a
	inc hl			;fc9b
	ld d,(hl)		;fc9c
	ld a,b			;fc9d
lfc9eh:
	sub 008h		;fc9e
	jr c,lfca5h		;fca0
	inc de			;fca2
	jr lfc9eh		;fca3
lfca5h:
	add a,008h		;fca5
	ld b,008h		;fca7
	ld h,a			;fca9
	ld a,(de)		;fcaa
	ld l,a			;fcab
	ld a,h			;fcac
lfcadh:
	inc a			;fcad
	dec a			;fcae
	jr z,lfcb7h		;fcaf
	dec a			;fcb1
	dec b			;fcb2
	rlc l			;fcb3
	jr lfcadh		;fcb5
lfcb7h:
	pop af			;fcb7
	cp 000h			;fcb8
	jr nz,lfcc0h		;fcba
	res 7,l			;fcbc
	jr lfccbh		;fcbe
lfcc0h:
	cp 001h			;fcc0
	jr nz,lfcc8h		;fcc2
	set 7,l			;fcc4
	jr lfccbh		;fcc6
lfcc8h:
	bit 7,l			;fcc8
	ret			;fcca
lfccbh:
	rlc l			;fccb
	djnz lfccbh		;fccd
	ld a,l			;fccf
	ld (de),a		;fcd0
	ret			;fcd1
