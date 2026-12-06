; z80dasm 1.2.0
; command line: z80dasm -a -l -g 0xf800 -o asm/vido3d.asm bin/VIDO3D.C1.bin

	org 0f800h

	call sub_fb25h		;f800
	ld hl,lfb49h		;f803
	ld (05c6ch),hl		;f806
	ld hl,0fc2eh		;f809
	ld (lfb53h),hl		;f80c
	ld hl,lfc09h		;f80f
	ld (lfb57h),hl		;f812
	ld hl,0fc44h		;f815
	ld (lfb55h),hl		;f818
	ld hl,000bch		;f81b
	push hl			;f81e
	ld hl,(lfb61h)		;f81f
	ld de,(lfb69h)		;f822
	and a			;f826
	sbc hl,de		;f827
	call sub_fb1bh		;f829
	pop de			;f82c
	ex de,hl		;f82d
	and a			;f82e
	sbc hl,de		;f82f
	ld (lfb5fh),hl		;f831
	ld hl,00000h		;f834
	ld (lfb49h),hl		;f837
	ld hl,00000h		;f83a
	ld (lfb5dh),hl		;f83d
	push hl			;f840
	ld hl,0005fh		;f841
	ld (lfb79h),hl		;f844
	pop hl			;f847
	jp lfa74h		;f848
lf84bh:
	ld hl,000bfh		;f84b
	ld de,(lfb5fh)		;f84e
	and a			;f852
	sbc hl,de		;f853
	push hl			;f855
	ld hl,(lfb5dh)		;f856
	add hl,hl		;f859
	pop de			;f85a
	add hl,de		;f85b
	ld (lfb4bh),hl		;f85c
	ld hl,(lfb4bh)		;f85f
	ld de,000bfh		;f862
	call sub_fa84h		;f865
	ld a,h			;f868
	or l			;f869
	jp z,lf889h		;f86a
	ld hl,000bfh		;f86d
	ld (lfb4bh),hl		;f870
	ld hl,(lfb49h)		;f873
	push hl			;f876
	ld hl,(lfb61h)		;f877
	ld de,(lfb63h)		;f87a
	and a			;f87e
	sbc hl,de		;f87f
	call sub_fb1bh		;f881
	pop de			;f884
	add hl,de		;f885
	ld (lfb49h),hl		;f886
lf889h:
	ld hl,00000h		;f889
	ld (lfb4dh),hl		;f88c
	push hl			;f88f
	ld hl,000ffh		;f890
	ld (lfb75h),hl		;f893
	pop hl			;f896
	jp lfa4eh		;f897
lf89ah:
	ld hl,07d00h		;f89a
	ld de,(lfb5dh)		;f89d
	add hl,de		;f8a1
	push hl			;f8a2
	ld hl,(lfb4dh)		;f8a3
	ld de,00060h		;f8a6
	call sub_faf3h		;f8a9
	pop de			;f8ac
	add hl,de		;f8ad
	ld (lfb4fh),hl		;f8ae
	ld hl,(lfb57h)		;f8b1
	inc hl			;f8b4
	inc hl			;f8b5
	ld de,(lfb4dh)		;f8b6
	ld (hl),e		;f8ba
	ld hl,(lfb4fh)		;f8bb
	ld l,(hl)		;f8be
	ld h,000h		;f8bf
	ld (lfb51h),hl		;f8c1
	ld hl,(lfb51h)		;f8c4
	ld de,00000h		;f8c7
	call sub_fa8dh		;f8ca
	ld a,h			;f8cd
	or l			;f8ce
	jp z,lf8e1h		;f8cf
	ld hl,(lfb61h)		;f8d2
	ld (lfb5bh),hl		;f8d5
	ld hl,00038h		;f8d8
	ld (lfb59h),hl		;f8db
	jp lf9b6h		;f8de
lf8e1h:
	ld hl,(lfb51h)		;f8e1
	ld de,00003h		;f8e4
	call sub_fa8dh		;f8e7
	push hl			;f8ea
	ld hl,(lfb51h)		;f8eb
	ld de,00030h		;f8ee
	call sub_fa8dh		;f8f1
	pop de			;f8f4
	ex de,hl		;f8f5
	ld a,d			;f8f6
	or e			;f8f7
	jr z,lf8fdh		;f8f8
	ld hl,00001h		;f8fa
lf8fdh:
	push hl			;f8fd
	ld hl,(lfb51h)		;f8fe
	ld de,00033h		;f901
	call sub_fa8dh		;f904
	pop de			;f907
	ex de,hl		;f908
	ld a,d			;f909
	or e			;f90a
	jr z,lf910h		;f90b
	ld hl,00001h		;f90d
lf910h:
	ld a,h			;f910
	or l			;f911
	jp z,lf924h		;f912
	ld hl,(lfb63h)		;f915
	ld (lfb5bh),hl		;f918
	ld hl,(lfb6bh)		;f91b
	ld (lfb59h),hl		;f91e
	jp lf9b6h		;f921
lf924h:
	ld hl,(lfb51h)		;f924
	ld de,00007h		;f927
	call sub_fa8dh		;f92a
	push hl			;f92d
	ld hl,(lfb51h)		;f92e
	ld de,00070h		;f931
	call sub_fa8dh		;f934
	pop de			;f937
	ex de,hl		;f938
	ld a,d			;f939
	or e			;f93a
	jr z,lf940h		;f93b
	ld hl,00001h		;f93d
lf940h:
	push hl			;f940
	ld hl,(lfb51h)		;f941
	ld de,00077h		;f944
	call sub_fa8dh		;f947
	pop de			;f94a
	ex de,hl		;f94b
	ld a,d			;f94c
	or e			;f94d
	jr z,lf953h		;f94e
	ld hl,00001h		;f950
lf953h:
	ld a,h			;f953
	or l			;f954
	jp z,lf967h		;f955
	ld hl,(lfb65h)		;f958
	ld (lfb5bh),hl		;f95b
	ld hl,(lfb6dh)		;f95e
	ld (lfb59h),hl		;f961
	jp lf9b6h		;f964
lf967h:
	ld hl,(lfb51h)		;f967
	ld de,0000bh		;f96a
	call sub_fa8dh		;f96d
	push hl			;f970
	ld hl,(lfb51h)		;f971
	ld de,000b0h		;f974
	call sub_fa8dh		;f977
	pop de			;f97a
	ex de,hl		;f97b
	ld a,d			;f97c
	or e			;f97d
	jr z,lf983h		;f97e
	ld hl,00001h		;f980
lf983h:
	push hl			;f983
	ld hl,(lfb51h)		;f984
	ld de,000bbh		;f987
	call sub_fa8dh		;f98a
	pop de			;f98d
	ex de,hl		;f98e
	ld a,d			;f98f
	or e			;f990
	jr z,lf996h		;f991
	ld hl,00001h		;f993
lf996h:
	ld a,h			;f996
	or l			;f997
	jp z,lf9aah		;f998
	ld hl,(lfb67h)		;f99b
	ld (lfb5bh),hl		;f99e
	ld hl,(lfb6fh)		;f9a1
	ld (lfb59h),hl		;f9a4
	jp lf9b6h		;f9a7
lf9aah:
	ld hl,(lfb69h)		;f9aa
	ld (lfb5bh),hl		;f9ad
	ld hl,00038h		;f9b0
	ld (lfb59h),hl		;f9b3
lf9b6h:
	ld hl,(lfb5bh)		;f9b6
	ld de,(lfb49h)		;f9b9
	call sub_fa85h		;f9bd
	ld a,h			;f9c0
	or l			;f9c1
	jp nz,lfa47h		;f9c2
	ld hl,(lfb5bh)		;f9c5
	ld de,(lfb49h)		;f9c8
	and a			;f9cc
	sbc hl,de		;f9cd
	ld (lfb5bh),hl		;f9cf
	ld hl,(lfb53h)		;f9d2
	ld de,(lfb59h)		;f9d5
	ld (hl),e		;f9d9
	ld hl,(lfb55h)		;f9da
	ld (hl),008h		;f9dd
	ld hl,(lfb57h)		;f9df
	inc hl			;f9e2
	push hl			;f9e3
	ld hl,(lfb4bh)		;f9e4
	ld de,(lfb5bh)		;f9e7
	and a			;f9eb
	sbc hl,de		;f9ec
	pop de			;f9ee
	ex de,hl		;f9ef
	ld (hl),e		;f9f0
	ld hl,(lfb57h)		;f9f1
	call sub_fae2h		;f9f4
	ld b,h			;f9f7
	ld c,l			;f9f8
	call 01ed7h		;f9f9
	ld hl,(lfb5bh)		;f9fc
	dec hl			;f9ff
	dec hl			;fa00
	ld (lfb5bh),hl		;fa01
	ld hl,(lfb55h)		;fa04
	ld (hl),000h		;fa07
	ld hl,(lfb4bh)		;fa09
	ld de,(lfb5bh)		;fa0c
	and a			;fa10
	sbc hl,de		;fa11
	ld (lfb51h),hl		;fa13
	push hl			;fa16
	ld hl,(lfb4bh)		;fa17
	ld (lfb71h),hl		;fa1a
	pop hl			;fa1d
	jp lfa3ch		;fa1e
lfa21h:
	ld hl,(lfb57h)		;fa21
	inc hl			;fa24
	ld de,(lfb51h)		;fa25
	ld (hl),e		;fa29
	ld hl,(lfb57h)		;fa2a
	call sub_fae2h		;fa2d
	ld b,h			;fa30
	ld c,l			;fa31
	call 01ed7h		;fa32
	ld hl,(lfb51h)		;fa35
	inc hl			;fa38
	ld (lfb51h),hl		;fa39
lfa3ch:
	ld de,(lfb71h)		;fa3c
	ex de,hl		;fa40
	and a			;fa41
	sbc hl,de		;fa42
	jp nc,lfa21h		;fa44
lfa47h:
	ld hl,(lfb4dh)		;fa47
	inc hl			;fa4a
	ld (lfb4dh),hl		;fa4b
lfa4eh:
	ld de,(lfb75h)		;fa4e
	ex de,hl		;fa52
	and a			;fa53
	sbc hl,de		;fa54
	jp nc,lf89ah		;fa56
	call sub_fb2ah		;fa59
	call sub_fad6h		;fa5c
	ld bc,05200h		;fa5f
	call sub_fa95h		;fa62
	ld a,h			;fa65
	or l			;fa66
	jp z,lfa7fh		;fa67
	call 0134eh		;fa6a
	ld hl,(lfb5dh)		;fa6d
	inc hl			;fa70
	ld (lfb5dh),hl		;fa71
lfa74h:
	ld de,(lfb79h)		;fa74
	ex de,hl		;fa78
	and a			;fa79
	sbc hl,de		;fa7a
	jp nc,lf84bh		;fa7c
lfa7fh:
	ld hl,02b16h		;fa7f
	exx			;fa82
	ret			;fa83
sub_fa84h:
	ex de,hl		;fa84
sub_fa85h:
	xor a			;fa85
	sbc hl,de		;fa86
	ld h,a			;fa88
	ld l,a			;fa89
	ret nc			;fa8a
	inc l			;fa8b
	ret			;fa8c
sub_fa8dh:
	xor a			;fa8d
	sbc hl,de		;fa8e
	ld h,a			;fa90
	ld l,a			;fa91
	ret nz			;fa92
	inc l			;fa93
	ret			;fa94
sub_fa95h:
	ld a,005h		;fa95
	jp lfa9ah		;fa97
lfa9ah:
	rrca			;fa9a
	push af			;fa9b
	call 02fafh		;fa9c
	push de			;fa9f
	push bc			;faa0
	call 02fafh		;faa1
	pop hl			;faa4
lfaa5h:
	ld a,h			;faa5
	or l			;faa6
	ex (sp),hl		;faa7
	ld a,b			;faa8
	jr nz,lfab6h		;faa9
	or c			;faab
lfaach:
	pop bc			;faac
	jr z,lfab3h		;faad
	pop af			;faaf
	ccf			;fab0
	jr lfac9h		;fab1
lfab3h:
	pop af			;fab3
	jr lfac9h		;fab4
lfab6h:
	or c			;fab6
	jr z,lfac6h		;fab7
	ld a,(de)		;fab9
	sub (hl)		;faba
	jr c,lfac6h		;fabb
	jr nz,lfaach		;fabd
	dec bc			;fabf
	inc de			;fac0
	inc hl			;fac1
	ex (sp),hl		;fac2
	dec hl			;fac3
	jr lfaa5h		;fac4
lfac6h:
	pop bc			;fac6
	pop af			;fac7
	and a			;fac8
lfac9h:
	ld hl,00000h		;fac9
	jr nc,lfacfh		;facc
	inc l			;face
lfacfh:
	rrca			;facf
	ret c			;fad0
	ld a,l			;fad1
	xor 001h		;fad2
	ld l,a			;fad4
	ret			;fad5
sub_fad6h:
	pop hl			;fad6
	ld c,(hl)		;fad7
	inc hl			;fad8
	ld b,(hl)		;fad9
	inc hl			;fada
	ld d,h			;fadb
	ld e,l			;fadc
	add hl,bc		;fadd
	push hl			;fade
	jp 02e74h		;fadf
sub_fae2h:
	ld b,h			;fae2
	ld c,l			;fae3
	call 01264h		;fae4
	push bc			;fae7
	ld iy,05c3ah		;fae8
	ld a,002h		;faec
	call 01230h		;faee
	pop hl			;faf1
	ret			;faf2
sub_faf3h:
	ld a,020h		;faf3
	cp e			;faf5
	jr c,lfb05h		;faf6
	ld a,d			;faf8
	and a			;faf9
	jr nz,lfb05h		;fafa
	ld b,e			;fafc
	ex de,hl		;fafd
	ld l,h			;fafe
	cp b			;faff
	ret z			;fb00
lfb01h:
	add hl,de		;fb01
	djnz lfb01h		;fb02
	ret			;fb04
lfb05h:
	ld c,l			;fb05
	ld b,h			;fb06
	ld hl,00000h		;fb07
	ld a,00fh		;fb0a
lfb0ch:
	sla e			;fb0c
	rl d			;fb0e
	jr nc,lfb13h		;fb10
	add hl,bc		;fb12
lfb13h:
	add hl,hl		;fb13
	dec a			;fb14
	jr nz,lfb0ch		;fb15
	or d			;fb17
	ret p			;fb18
	add hl,bc		;fb19
	ret			;fb1a
sub_fb1bh:
	bit 7,h			;fb1b
	ret z			;fb1d
	xor a			;fb1e
	sub l			;fb1f
	ld l,a			;fb20
	sbc a,a			;fb21
	sub h			;fb22
	ld h,a			;fb23
	ret			;fb24
sub_fb25h:
	ld a,002h		;fb25
	jp 01230h		;fb27
sub_fb2ah:
	call 002b0h		;fb2a
	ld c,000h		;fb2d
	jr nz,lfb44h		;fb2f
	call 0035ch		;fb31
	jr nc,lfb44h		;fb34
	dec d			;fb36
	ld e,a			;fb37
	call 00371h		;fb38
	push af			;fb3b
	ld bc,00001h		;fb3c
	rst 30h			;fb3f
	pop af			;fb40
	ld (de),a		;fb41
	ld c,001h		;fb42
lfb44h:
	ld b,000h		;fb44
	jp 02e74h		;fb46
lfb49h:
	nop			;fb49
	nop			;fb4a
lfb4bh:
	nop			;fb4b
	nop			;fb4c
lfb4dh:
	nop			;fb4d
	nop			;fb4e
lfb4fh:
	nop			;fb4f
	nop			;fb50
lfb51h:
	nop			;fb51
	nop			;fb52
lfb53h:
	nop			;fb53
	nop			;fb54
lfb55h:
	nop			;fb55
	nop			;fb56
lfb57h:
	nop			;fb57
	nop			;fb58
lfb59h:
	nop			;fb59
	nop			;fb5a
lfb5bh:
	nop			;fb5b
	nop			;fb5c
lfb5dh:
	nop			;fb5d
	nop			;fb5e
lfb5fh:
	nop			;fb5f
	nop			;fb60
lfb61h:
	nop			;fb61
	nop			;fb62
lfb63h:
	nop			;fb63
	nop			;fb64
lfb65h:
	nop			;fb65
	nop			;fb66
lfb67h:
	nop			;fb67
	nop			;fb68
lfb69h:
	nop			;fb69
	nop			;fb6a
lfb6bh:
	nop			;fb6b
	nop			;fb6c
lfb6dh:
	nop			;fb6d
	nop			;fb6e
lfb6fh:
	nop			;fb6f
	nop			;fb70
lfb71h:
	nop			;fb71
	nop			;fb72
	nop			;fb73
	nop			;fb74
lfb75h:
	nop			;fb75
	nop			;fb76
	nop			;fb77
	nop			;fb78
lfb79h:
	nop			;fb79
	nop			;fb7a
	nop			;fb7b
	nop			;fb7c
	nop			;fb7d
	nop			;fb7e
	nop			;fb7f
	nop			;fb80
	nop			;fb81
	nop			;fb82
	nop			;fb83
	nop			;fb84
	nop			;fb85
	nop			;fb86
	nop			;fb87
	nop			;fb88
	nop			;fb89
	nop			;fb8a
	nop			;fb8b
	nop			;fb8c
	nop			;fb8d
	nop			;fb8e
	nop			;fb8f
	nop			;fb90
	nop			;fb91
	nop			;fb92
	nop			;fb93
	nop			;fb94
	nop			;fb95
	nop			;fb96
	nop			;fb97
	nop			;fb98
	nop			;fb99
	nop			;fb9a
	nop			;fb9b
	nop			;fb9c
	nop			;fb9d
	nop			;fb9e
	nop			;fb9f
	nop			;fba0
	nop			;fba1
	nop			;fba2
	nop			;fba3
	nop			;fba4
	nop			;fba5
	nop			;fba6
	nop			;fba7
	nop			;fba8
	nop			;fba9
	nop			;fbaa
	nop			;fbab
	nop			;fbac
	nop			;fbad
	nop			;fbae
	nop			;fbaf
	nop			;fbb0
	nop			;fbb1
	nop			;fbb2
	nop			;fbb3
	nop			;fbb4
	nop			;fbb5
	nop			;fbb6
	nop			;fbb7
	nop			;fbb8
	nop			;fbb9
	nop			;fbba
	nop			;fbbb
	nop			;fbbc
	nop			;fbbd
	nop			;fbbe
	nop			;fbbf
	nop			;fbc0
	nop			;fbc1
	nop			;fbc2
	nop			;fbc3
	nop			;fbc4
	nop			;fbc5
	nop			;fbc6
	nop			;fbc7
	nop			;fbc8
	nop			;fbc9
	nop			;fbca
	nop			;fbcb
	nop			;fbcc
	nop			;fbcd
	nop			;fbce
	nop			;fbcf
	nop			;fbd0
	nop			;fbd1
	nop			;fbd2
	nop			;fbd3
	nop			;fbd4
	nop			;fbd5
	nop			;fbd6
	nop			;fbd7
	nop			;fbd8
	nop			;fbd9
	nop			;fbda
	nop			;fbdb
	nop			;fbdc
	nop			;fbdd
	nop			;fbde
	nop			;fbdf
	nop			;fbe0
	nop			;fbe1
	nop			;fbe2
	nop			;fbe3
	nop			;fbe4
	nop			;fbe5
	nop			;fbe6
	nop			;fbe7
	nop			;fbe8
	nop			;fbe9
	nop			;fbea
	nop			;fbeb
	nop			;fbec
	nop			;fbed
	nop			;fbee
	nop			;fbef
	nop			;fbf0
	nop			;fbf1
	nop			;fbf2
	nop			;fbf3
	nop			;fbf4
	nop			;fbf5
	nop			;fbf6
	nop			;fbf7
	nop			;fbf8
	nop			;fbf9
	nop			;fbfa
	nop			;fbfb
	nop			;fbfc
	nop			;fbfd
	nop			;fbfe
	nop			;fbff
	nop			;fc00
	nop			;fc01
	nop			;fc02
	nop			;fc03
	nop			;fc04
	nop			;fc05
	nop			;fc06
	nop			;fc07
	nop			;fc08
lfc09h:
	ld hl,00000h		;fc09
	ld a,l			;fc0c
	and 0c0h		;fc0d
	rra			;fc0f
	scf			;fc10
	rra			;fc11
	rrca			;fc12
	xor l			;fc13
	and 0f8h		;fc14
	xor l			;fc16
	ld d,a			;fc17
	ld a,h			;fc18
	rlca			;fc19
	rlca			;fc1a
	rlca			;fc1b
	xor l			;fc1c
	and 0c7h		;fc1d
	xor l			;fc1f
	rlca			;fc20
	rlca			;fc21
	ld e,a			;fc22
	push de			;fc23
	ld a,d			;fc24
	rrca			;fc25
	rrca			;fc26
	rrca			;fc27
	and 003h		;fc28
	or 058h			;fc2a
	ld d,a			;fc2c
	ld bc,00038h		;fc2d
	ld a,(de)		;fc30
	xor c			;fc31
	and b			;fc32
	xor c			;fc33
	ld (de),a		;fc34
	pop de			;fc35
	ld a,h			;fc36
	and 007h		;fc37
	ld b,a			;fc39
	inc b			;fc3a
	ld a,0feh		;fc3b
lfc3dh:
	rrca			;fc3d
	djnz lfc3dh		;fc3e
	ld b,a			;fc40
	ld a,(de)		;fc41
	and b			;fc42
	ld c,000h		;fc43
	bit 3,c			;fc45
	jr nz,lfc4bh		;fc47
	xor b			;fc49
	cpl			;fc4a
lfc4bh:
	ld (de),a		;fc4b
	ret			;fc4c
	ld de,0dd00h		;fc4d
	ld hl,04000h		;fc50
	ld bc,01b00h		;fc53
	ldir			;fc56
	ret			;fc58
	ld hl,0dd00h		;fc59
	ld de,04000h		;fc5c
	ld bc,01b00h		;fc5f
	ldir			;fc62
	ret			;fc64
	ld de,0fd00h		;fc65
	push de			;fc68
	ld bc,00300h		;fc69
	ld hl,03c00h		;fc6c
	inc h			;fc6f
lfc70h:
	ld a,(hl)		;fc70
	and a			;fc71
	rra			;fc72
	or (hl)			;fc73
	ld (de),a		;fc74
	inc hl			;fc75
	inc de			;fc76
	dec c			;fc77
	jr nz,lfc70h		;fc78
	djnz lfc70h		;fc7a
	pop hl			;fc7c
	dec h			;fc7d
	ld (05c36h),hl		;fc7e
	ret			;fc81
	di			;fc82
	ld b,0c0h		;fc83
	jp 00a05h		;fc85
	ld hl,04000h		;fc88
lfc8bh:
	ld a,(hl)		;fc8b
	cpl			;fc8c
	ld (hl),a		;fc8d
	inc hl			;fc8e
	ld a,h			;fc8f
	cp 058h			;fc90
	jr nz,lfc8bh		;fc92
	ret			;fc94
	ld hl,04000h		;fc95
	ld b,008h		;fc98
lfc9ah:
	ld c,018h		;fc9a
lfc9ch:
	ld d,h			;fc9c
	ld e,l			;fc9d
	push bc			;fc9e
	ld bc,0001fh		;fc9f
	add hl,bc		;fca2
	pop bc			;fca3
	ex de,hl		;fca4
	ld a,010h		;fca5
lfca7h:
	push af			;fca7
	ld a,(de)		;fca8
	push bc			;fca9
	ld bc,00800h		;fcaa
lfcadh:
	srl a			;fcad
	rl (hl)			;fcaf
	jr nc,lfcb5h		;fcb1
	set 7,a			;fcb3
lfcb5h:
	djnz lfcadh		;fcb5
	ld (de),a		;fcb7
	pop bc			;fcb8
	dec de			;fcb9
	inc hl			;fcba
	pop af			;fcbb
	dec a			;fcbc
	jr nz,lfca7h		;fcbd
	push bc			;fcbf
	ld bc,000f0h		;fcc0
	add hl,bc		;fcc3
	pop bc			;fcc4
	dec c			;fcc5
	jr nz,lfc9ch		;fcc6
	push bc			;fcc8
	ld bc,017e0h		;fcc9
	sbc hl,bc		;fccc
	pop bc			;fcce
	djnz lfc9ah		;fccf
	ret			;fcd1
	ld hl,05800h		;fcd2
	ld a,018h		;fcd5
lfcd7h:
	ld d,h			;fcd7
	ld e,l			;fcd8
	push af			;fcd9
	ld bc,0001fh		;fcda
	add hl,bc		;fcdd
	ex de,hl		;fcde
	ld b,010h		;fcdf
lfce1h:
	ld c,(hl)		;fce1
	ld a,(de)		;fce2
	ld (hl),a		;fce3
	ld a,c			;fce4
	ld (de),a		;fce5
	inc hl			;fce6
	dec de			;fce7
	djnz lfce1h		;fce8
	pop af			;fcea
	ld c,010h		;fceb
	add hl,bc		;fced
	dec a			;fcee
	jr nz,lfcd7h		;fcef
	ret			;fcf1
	ld hl,05800h		;fcf2
	ld de,05801h		;fcf5
	ld (hl),038h		;fcf8
	ld bc,00300h		;fcfa
	ldir			;fcfd
	ret			;fcff
