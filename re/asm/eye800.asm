; z80dasm 1.2.0
; command line: z80dasm -a -l -g 0x9800 -o asm/eye800.asm bin/EYE800.C1.bin

	org 09800h

l9800h:
	nop			;9800
	ld b,b			;9801
	nop			;9802
	ld b,c			;9803
	nop			;9804
	ld b,d			;9805
	nop			;9806
	ld b,e			;9807
	nop			;9808
	ld b,h			;9809
	nop			;980a
	ld b,l			;980b
	nop			;980c
	ld b,(hl)		;980d
	nop			;980e
	ld b,a			;980f
	jr nz,l9852h		;9810
	jr nz,l9855h		;9812
	jr nz,l9858h		;9814
	jr nz,l985bh		;9816
	jr nz,l985eh		;9818
	jr nz,l9861h		;981a
	jr nz,l9864h		;981c
	jr nz,l9867h		;981e
	ld b,b			;9820
	ld b,b			;9821
	ld b,b			;9822
	ld b,c			;9823
	ld b,b			;9824
	ld b,d			;9825
	ld b,b			;9826
	ld b,e			;9827
	ld b,b			;9828
	ld b,h			;9829
	ld b,b			;982a
	ld b,l			;982b
	ld b,b			;982c
	ld b,(hl)		;982d
	ld b,b			;982e
	ld b,a			;982f
	ld h,b			;9830
	ld b,b			;9831
	ld h,b			;9832
	ld b,c			;9833
	ld h,b			;9834
	ld b,d			;9835
	ld h,b			;9836
	ld b,e			;9837
	ld h,b			;9838
	ld b,h			;9839
	ld h,b			;983a
	ld b,l			;983b
	ld h,b			;983c
	ld b,(hl)		;983d
	ld h,b			;983e
	ld b,a			;983f
	add a,b			;9840
	ld b,b			;9841
	add a,b			;9842
	ld b,c			;9843
	add a,b			;9844
	ld b,d			;9845
	add a,b			;9846
	ld b,e			;9847
	add a,b			;9848
	ld b,h			;9849
	add a,b			;984a
	ld b,l			;984b
	add a,b			;984c
	ld b,(hl)		;984d
	add a,b			;984e
	ld b,a			;984f
	and b			;9850
	ld b,b			;9851
l9852h:
	and b			;9852
	ld b,c			;9853
	and b			;9854
l9855h:
	ld b,d			;9855
	and b			;9856
	ld b,e			;9857
l9858h:
	and b			;9858
	ld b,h			;9859
	and b			;985a
l985bh:
	ld b,l			;985b
	and b			;985c
	ld b,(hl)		;985d
l985eh:
	and b			;985e
	ld b,a			;985f
	ret nz			;9860
l9861h:
	ld b,b			;9861
	ret nz			;9862
	ld b,c			;9863
l9864h:
	ret nz			;9864
	ld b,d			;9865
	ret nz			;9866
l9867h:
	ld b,e			;9867
	ret nz			;9868
	ld b,h			;9869
	ret nz			;986a
	ld b,l			;986b
	ret nz			;986c
	ld b,(hl)		;986d
	ret nz			;986e
	ld b,a			;986f
	ret po			;9870
	ld b,b			;9871
	ret po			;9872
	ld b,c			;9873
	ret po			;9874
	ld b,d			;9875
	ret po			;9876
	ld b,e			;9877
	ret po			;9878
	ld b,h			;9879
	ret po			;987a
	ld b,l			;987b
	ret po			;987c
	ld b,(hl)		;987d
	ret po			;987e
	ld b,a			;987f
	nop			;9880
	ld c,b			;9881
	nop			;9882
	ld c,c			;9883
	nop			;9884
	ld c,d			;9885
	nop			;9886
	ld c,e			;9887
	nop			;9888
	ld c,h			;9889
	nop			;988a
	ld c,l			;988b
	nop			;988c
	ld c,(hl)		;988d
	nop			;988e
	ld c,a			;988f
	jr nz,l98dah		;9890
	jr nz,l98ddh		;9892
	jr nz,l98e0h		;9894
	jr nz,l98e3h		;9896
	jr nz,l98e6h		;9898
	jr nz,l98e9h		;989a
	jr nz,l98ech		;989c
	jr nz,l98efh		;989e
	ld b,b			;98a0
	ld c,b			;98a1
	ld b,b			;98a2
	ld c,c			;98a3
	ld b,b			;98a4
	ld c,d			;98a5
	ld b,b			;98a6
	ld c,e			;98a7
	ld b,b			;98a8
	ld c,h			;98a9
	ld b,b			;98aa
	ld c,l			;98ab
	ld b,b			;98ac
	ld c,(hl)		;98ad
	ld b,b			;98ae
	ld c,a			;98af
	ld h,b			;98b0
	ld c,b			;98b1
	ld h,b			;98b2
	ld c,c			;98b3
	ld h,b			;98b4
	ld c,d			;98b5
	ld h,b			;98b6
	ld c,e			;98b7
	ld h,b			;98b8
	ld c,h			;98b9
	ld h,b			;98ba
	ld c,l			;98bb
	ld h,b			;98bc
	ld c,(hl)		;98bd
	ld h,b			;98be
	ld c,a			;98bf
	add a,b			;98c0
	ld c,b			;98c1
	add a,b			;98c2
	ld c,c			;98c3
	add a,b			;98c4
	ld c,d			;98c5
	add a,b			;98c6
	ld c,e			;98c7
	add a,b			;98c8
	ld c,h			;98c9
	add a,b			;98ca
	ld c,l			;98cb
	add a,b			;98cc
	ld c,(hl)		;98cd
	add a,b			;98ce
	ld c,a			;98cf
	and b			;98d0
	ld c,b			;98d1
	and b			;98d2
	ld c,c			;98d3
	and b			;98d4
	ld c,d			;98d5
	and b			;98d6
	ld c,e			;98d7
	and b			;98d8
	ld c,h			;98d9
l98dah:
	and b			;98da
	ld c,l			;98db
	and b			;98dc
l98ddh:
	ld c,(hl)		;98dd
	and b			;98de
	ld c,a			;98df
l98e0h:
	ret nz			;98e0
	ld c,b			;98e1
	ret nz			;98e2
l98e3h:
	ld c,c			;98e3
	ret nz			;98e4
	ld c,d			;98e5
l98e6h:
	ret nz			;98e6
	ld c,e			;98e7
	ret nz			;98e8
l98e9h:
	ld c,h			;98e9
	ret nz			;98ea
	ld c,l			;98eb
l98ech:
	ret nz			;98ec
	ld c,(hl)		;98ed
	ret nz			;98ee
l98efh:
	ld c,a			;98ef
	ret po			;98f0
	ld c,b			;98f1
	ret po			;98f2
	ld c,c			;98f3
	ret po			;98f4
	ld c,d			;98f5
	ret po			;98f6
	ld c,e			;98f7
	ret po			;98f8
	ld c,h			;98f9
	ret po			;98fa
	ld c,l			;98fb
	ret po			;98fc
	ld c,(hl)		;98fd
	ret po			;98fe
	ld c,a			;98ff
	nop			;9900
	ld d,b			;9901
	nop			;9902
	ld d,c			;9903
	nop			;9904
	ld d,d			;9905
	nop			;9906
	ld d,e			;9907
	nop			;9908
	ld d,h			;9909
	nop			;990a
	ld d,l			;990b
	nop			;990c
	ld d,(hl)		;990d
	nop			;990e
	ld d,a			;990f
	jr nz,l9962h		;9910
	jr nz,l9965h		;9912
	jr nz,l9968h		;9914
	jr nz,l996bh		;9916
	jr nz,l996eh		;9918
	jr nz,l9971h		;991a
	jr nz,l9974h		;991c
	jr nz,l9977h		;991e
	ld b,b			;9920
	ld d,b			;9921
	ld b,b			;9922
	ld d,c			;9923
	ld b,b			;9924
	ld d,d			;9925
	ld b,b			;9926
	ld d,e			;9927
	ld b,b			;9928
	ld d,h			;9929
	ld b,b			;992a
	ld d,l			;992b
	ld b,b			;992c
	ld d,(hl)		;992d
	ld b,b			;992e
	ld d,a			;992f
	ld h,b			;9930
	ld d,b			;9931
	ld h,b			;9932
	ld d,c			;9933
	ld h,b			;9934
	ld d,d			;9935
	ld h,b			;9936
	ld d,e			;9937
	ld h,b			;9938
	ld d,h			;9939
	ld h,b			;993a
	ld d,l			;993b
	ld h,b			;993c
	ld d,(hl)		;993d
	ld h,b			;993e
	ld d,a			;993f
	add a,b			;9940
	ld d,b			;9941
	add a,b			;9942
	ld d,c			;9943
	add a,b			;9944
	ld d,d			;9945
	add a,b			;9946
	ld d,e			;9947
	add a,b			;9948
	ld d,h			;9949
	add a,b			;994a
	ld d,l			;994b
	add a,b			;994c
	ld d,(hl)		;994d
	add a,b			;994e
	ld d,a			;994f
	and b			;9950
	ld d,b			;9951
	and b			;9952
	ld d,c			;9953
	and b			;9954
	ld d,d			;9955
	and b			;9956
	ld d,e			;9957
	and b			;9958
	ld d,h			;9959
	and b			;995a
	ld d,l			;995b
	and b			;995c
	ld d,(hl)		;995d
	and b			;995e
	ld d,a			;995f
	ret nz			;9960
	ld d,b			;9961
l9962h:
	ret nz			;9962
	ld d,c			;9963
	ret nz			;9964
l9965h:
	ld d,d			;9965
	ret nz			;9966
	ld d,e			;9967
l9968h:
	ret nz			;9968
	ld d,h			;9969
	ret nz			;996a
l996bh:
	ld d,l			;996b
	ret nz			;996c
	ld d,(hl)		;996d
l996eh:
	ret nz			;996e
	ld d,a			;996f
	ret po			;9970
l9971h:
	ld d,b			;9971
	ret po			;9972
	ld d,c			;9973
l9974h:
	ret po			;9974
	ld d,d			;9975
	ret po			;9976
l9977h:
	ld d,e			;9977
	ret po			;9978
	ld d,h			;9979
	ret po			;997a
	ld d,l			;997b
	ret po			;997c
	ld d,(hl)		;997d
	ret po			;997e
	ld d,a			;997f
sub_9980h:
	di			;9980
	ld a,(l9a00h)		;9981
	set 3,a			;9984
	out (000h),a		;9986
	ld hl,00000h		;9988
	ld (099a5h),hl		;998b
	ld d,064h		;998e
l9990h:
	call sub_99e5h		;9990
	dec d			;9993
	jr nz,l9990h		;9994
l9996h:
	ld e,080h		;9996
l9998h:
	ld d,0c0h		;9998
	call sub_99e5h		;999a
	ld hl,l9800h		;999d
l99a0h:
	ld c,(hl)		;99a0
	inc hl			;99a1
	ld b,(hl)		;99a2
	push hl			;99a3
	ld hl,00020h		;99a4
	add hl,bc		;99a7
l99a8h:
	in a,(000h)		;99a8
	bit 0,a			;99aa
	jr nz,l99a8h		;99ac
	bit 1,a			;99ae
	jr z,l99bah		;99b0
	ld a,e			;99b2
	xor 0ffh		;99b3
	ld b,a			;99b5
	ld a,(hl)		;99b6
	and b			;99b7
	jr l99bch		;99b8
l99bah:
	ld a,(hl)		;99ba
	or e			;99bb
l99bch:
	ld (hl),a		;99bc
	pop hl			;99bd
	inc hl			;99be
	dec d			;99bf
	jr nz,l99a0h		;99c0
	rr e			;99c2
	jr nc,l9998h		;99c4
	ld a,(099a5h)		;99c6
	inc a			;99c9
	ld (099a5h),a		;99ca
	cp 020h			;99cd
	jr nz,l9996h		;99cf
	ld a,000h		;99d1
	out (000h),a		;99d3
l99d5h:
	ld b,004h		;99d5
l99d7h:
	ld c,0ffh		;99d7
l99d9h:
	ld a,0ffh		;99d9
l99dbh:
	dec a			;99db
	jr nz,l99dbh		;99dc
	dec c			;99de
	jr nz,l99d9h		;99df
	djnz l99d7h		;99e1
	ei			;99e3
	ret			;99e4
sub_99e5h:
	in a,(000h)		;99e5
	bit 0,a			;99e7
	jr nz,sub_99e5h		;99e9
	ld a,004h		;99eb
l99edh:
	dec a			;99ed
	jr nz,l99edh		;99ee
	in a,(000h)		;99f0
	bit 0,a			;99f2
	jr nz,sub_99e5h		;99f4
	ld b,004h		;99f6
l99f8h:
	ld a,096h		;99f8
l99fah:
	dec a			;99fa
	jr nz,l99fah		;99fb
	djnz l99f8h		;99fd
	ret			;99ff
l9a00h:
	rlca			;9a00
l9a01h:
	add a,b			;9a01
l9a02h:
	rrca			;9a02
l9a03h:
	ld h,h			;9a03
	nop			;9a04
	nop			;9a05
	nop			;9a06
	nop			;9a07
	nop			;9a08
	nop			;9a09
	nop			;9a0a
	nop			;9a0b
	nop			;9a0c
	nop			;9a0d
	nop			;9a0e
	nop			;9a0f
	ld hl,04000h		;9a10
	ld d,0c0h		;9a13
l9a15h:
	ld e,020h		;9a15
l9a17h:
	ld b,008h		;9a17
	ld a,(hl)		;9a19
l9a1ah:
	bit 0,a			;9a1a
	jr z,l9a22h		;9a1c
	set 7,c			;9a1e
	jr l9a24h		;9a20
l9a22h:
	res 7,c			;9a22
l9a24h:
	rra			;9a24
	rl c			;9a25
	djnz l9a1ah		;9a27
	ld (hl),c		;9a29
	inc hl			;9a2a
	dec e			;9a2b
	jr nz,l9a17h		;9a2c
	dec hl			;9a2e
	ld bc,0001fh		;9a2f
l9a32h:
	ld a,(hl)		;9a32
	add a,000h		;9a33
	sbc hl,bc		;9a35
	ld e,(hl)		;9a37
	ld (hl),a		;9a38
	add hl,bc		;9a39
	ld (hl),e		;9a3a
	dec hl			;9a3b
	dec bc			;9a3c
	dec bc			;9a3d
	ld a,c			;9a3e
	cp 0ffh			;9a3f
	jr nz,l9a32h		;9a41
	ld bc,00011h		;9a43
	add hl,bc		;9a46
	dec d			;9a47
	jr nz,l9a15h		;9a48
	ret			;9a4a
	nop			;9a4b
	nop			;9a4c
	nop			;9a4d
	nop			;9a4e
	nop			;9a4f
	ld hl,l9a5dh		;9a50
	ld de,0ff58h		;9a53
	ld bc,00030h		;9a56
	ldir			;9a59
	jr l9a8fh		;9a5b
l9a5dh:
	ld bc,00101h		;9a5d
	ld bc,00101h		;9a60
	ld bc,08001h		;9a63
	add a,b			;9a66
	add a,b			;9a67
	add a,b			;9a68
	add a,b			;9a69
	add a,b			;9a6a
	add a,b			;9a6b
	add a,b			;9a6c
	rst 38h			;9a6d
	nop			;9a6e
	nop			;9a6f
	nop			;9a70
	nop			;9a71
	nop			;9a72
	nop			;9a73
	nop			;9a74
	inc a			;9a75
	ld b,d			;9a76
	add a,c			;9a77
	add a,c			;9a78
	add a,c			;9a79
	add a,c			;9a7a
	ld b,d			;9a7b
	inc a			;9a7c
l9a7dh:
	inc a			;9a7d
	ld a,(hl)		;9a7e
	rst 38h			;9a7f
	rst 38h			;9a80
	rst 38h			;9a81
	rst 38h			;9a82
	ld a,(hl)		;9a83
	inc a			;9a84
	nop			;9a85
	nop			;9a86
	nop			;9a87
	nop			;9a88
	nop			;9a89
	nop			;9a8a
	nop			;9a8b
	nop			;9a8c
	nop			;9a8d
	nop			;9a8e
l9a8fh:
	di			;9a8f
	ld a,00ch		;9a90
	ld (l9b8fh),a		;9a92
	ld hl,05c3ch		;9a95
	ld (hl),000h		;9a98
	ld hl,l9aa9h		;9a9a
l9a9dh:
	ld a,(hl)		;9a9d
	cp 0ffh			;9a9e
l9aa0h:
	jp z,l9b67h		;9aa0
	push hl			;9aa3
	rst 10h			;9aa4
	pop hl			;9aa5
	inc hl			;9aa6
	jr l9a9dh		;9aa7
l9aa9h:
	ld d,000h		;9aa9
	nop			;9aab
	ld c,a			;9aac
	ld d,l			;9aad
	ld d,h			;9aae
	jr nz,l9ad1h		;9aaf
	jr nz,l9ad3h		;9ab1
	jr nz,l9ad5h		;9ab3
	jr nz,l9ad7h		;9ab5
	jr nz,l9ad9h		;9ab7
	jr nz,$+75		;9ab9
	ld c,(hl)		;9abb
	jr nz,l9adeh		;9abc
	jr nz,l9ae0h		;9abe
	jr nz,l9ae2h		;9ac0
	jr nz,l9ae4h		;9ac2
	jr nz,l9ae6h		;9ac4
	jr nz,l9ae8h		;9ac6
	jr nz,l9b19h		;9ac8
	ld d,l			;9aca
	ld d,h			;9acb
	jr nz,l9b2dh		;9acc
	ld e,a			;9ace
	ld e,a			;9acf
	ld e,a			;9ad0
l9ad1h:
	ld e,a			;9ad1
	ld e,a			;9ad2
l9ad3h:
	ld e,a			;9ad3
	ld e,a			;9ad4
l9ad5h:
	ld e,a			;9ad5
	ld e,a			;9ad6
l9ad7h:
	ld e,a			;9ad7
	ld e,a			;9ad8
l9ad9h:
	ld e,a			;9ad9
	ld e,a			;9ada
	ld e,a			;9adb
	ld e,a			;9adc
	ld e,a			;9add
l9adeh:
	ld e,a			;9ade
	ld e,a			;9adf
l9ae0h:
	ld e,a			;9ae0
	ld e,a			;9ae1
l9ae2h:
	ld e,a			;9ae2
	ld e,a			;9ae3
l9ae4h:
	ld e,a			;9ae4
	ld e,a			;9ae5
l9ae6h:
	ld e,a			;9ae6
	ld e,a			;9ae7
l9ae8h:
	ld e,a			;9ae8
	ld e,a			;9ae9
	ld e,a			;9aea
	jr nz,l9a7dh		;9aeb
	jr nz,l9b0fh		;9aed
	jr nz,l9b11h		;9aef
	jr nz,l9b13h		;9af1
	jr nz,l9b15h		;9af3
	jr nz,l9b17h		;9af5
	jr nz,l9b19h		;9af7
	ld d,e			;9af9
	ld e,c			;9afa
	ld c,(hl)		;9afb
	ld b,e			;9afc
	jr nz,l9b1fh		;9afd
	jr nz,l9b21h		;9aff
	jr nz,l9b23h		;9b01
	jr nz,l9b25h		;9b03
	jr nz,l9b27h		;9b05
	jr nz,l9b29h		;9b07
	jr nz,l9b2bh		;9b09
	sub c			;9b0b
	jr nz,l9aa0h		;9b0c
	sub d			;9b0e
l9b0fh:
	sub d			;9b0f
	sub d			;9b10
l9b11h:
	sub d			;9b11
	sub d			;9b12
l9b13h:
	sub d			;9b13
	sub d			;9b14
l9b15h:
	sub d			;9b15
	sub d			;9b16
l9b17h:
	sub d			;9b17
	sub d			;9b18
l9b19h:
	sub d			;9b19
	sub d			;9b1a
	sub d			;9b1b
	sub d			;9b1c
	sub d			;9b1d
	sub d			;9b1e
l9b1fh:
	sub d			;9b1f
	sub d			;9b20
l9b21h:
	sub d			;9b21
	sub d			;9b22
l9b23h:
	sub d			;9b23
	sub d			;9b24
l9b25h:
	sub d			;9b25
	sub d			;9b26
l9b27h:
	sub d			;9b27
	sub d			;9b28
l9b29h:
	sub d			;9b29
	sub d			;9b2a
l9b2bh:
	jr nz,l9b4dh		;9b2b
l9b2dh:
	jr nz,l9b4fh		;9b2d
	jr nz,l9b51h		;9b2f
	jr nz,l9b53h		;9b31
	jr nz,l9b55h		;9b33
	jr nz,l9b57h		;9b35
	jr nz,l9b59h		;9b37
	jr nz,l9b5bh		;9b39
	jr nz,l9b5dh		;9b3b
	jr nz,l9b5fh		;9b3d
	jr nz,l9b61h		;9b3f
	jr nz,l9b63h		;9b41
	jr nz,l9b65h		;9b43
	jr nz,l9b67h		;9b45
	jr nz,$+34		;9b47
	jr nz,l9b6bh		;9b49
	jr nz,l9b6dh		;9b4b
l9b4dh:
	jr nz,$+34		;9b4d
l9b4fh:
	jr nz,l9b71h		;9b4f
l9b51h:
	ld b,h			;9b51
	ld b,c			;9b52
l9b53h:
	ld d,d			;9b53
	ld c,e			;9b54
l9b55h:
	jr nz,$+34		;9b55
l9b57h:
	sub e			;9b57
	sub e			;9b58
l9b59h:
	sub e			;9b59
	sub e			;9b5a
l9b5bh:
	sub e			;9b5b
	sub e			;9b5c
l9b5dh:
	sub e			;9b5d
	sub e			;9b5e
l9b5fh:
	jr nz,$+34		;9b5f
l9b61h:
	ld c,h			;9b61
	ld c,c			;9b62
l9b63h:
	ld b,a			;9b63
	ld c,b			;9b64
l9b65h:
	ld d,h			;9b65
	rst 38h			;9b66
l9b67h:
	di			;9b67
	call sub_9c6eh		;9b68
l9b6bh:
	ld a,016h		;9b6b
l9b6dh:
	rst 10h			;9b6d
	ld a,005h		;9b6e
	rst 10h			;9b70
l9b71h:
	ld a,00bh		;9b71
	rst 10h			;9b73
	ld b,008h		;9b74
	ld a,(l9a01h)		;9b76
	ld c,a			;9b79
l9b7ah:
	bit 7,c			;9b7a
	jr z,l9b82h		;9b7c
	ld a,094h		;9b7e
	jr l9b84h		;9b80
l9b82h:
	ld a,093h		;9b82
l9b84h:
	push bc			;9b84
	rst 10h			;9b85
	pop bc			;9b86
	rl c			;9b87
	djnz l9b7ah		;9b89
	jr l9be5h		;9b8b
	nop			;9b8d
	nop			;9b8e
l9b8fh:
	inc c			;9b8f
l9b90h:
	ld d,019h		;9b90
	jr l9b9ah		;9b92
l9b94h:
	ld d,00ch		;9b94
	jr l9b9ah		;9b96
l9b98h:
	ld d,001h		;9b98
l9b9ah:
	ld a,(l9b8fh)		;9b9a
	cp d			;9b9d
	jr z,l9bd8h		;9b9e
	jr c,l9ba6h		;9ba0
	ld e,0ffh		;9ba2
	jr l9ba8h		;9ba4
l9ba6h:
	ld e,001h		;9ba6
l9ba8h:
	push de			;9ba8
	ld a,016h		;9ba9
	rst 10h			;9bab
	ld a,002h		;9bac
	rst 10h			;9bae
	pop de			;9baf
	ld a,(l9b8fh)		;9bb0
	add a,e			;9bb3
	ld (l9b8fh),a		;9bb4
	push de			;9bb7
	rst 10h			;9bb8
	pop de			;9bb9
	ld hl,l9bdbh		;9bba
l9bbdh:
	ld a,(hl)		;9bbd
	cp 0ffh			;9bbe
	jr z,l9bcah		;9bc0
	push de			;9bc2
	push hl			;9bc3
	rst 10h			;9bc4
	pop hl			;9bc5
	pop de			;9bc6
	inc hl			;9bc7
	jr l9bbdh		;9bc8
l9bcah:
	ld hl,00a00h		;9bca
l9bcdh:
	dec hl			;9bcd
	ld a,h			;9bce
	or l			;9bcf
	jr nz,l9bcdh		;9bd0
	ld a,(l9b8fh)		;9bd2
	cp d			;9bd5
	jr nz,l9ba8h		;9bd6
l9bd8h:
	jp l9c4ah		;9bd8
l9bdbh:
	jr nz,l9c30h		;9bdb
	ld e,c			;9bdd
	ld c,(hl)		;9bde
	ld b,e			;9bdf
	jr nz,$+1		;9be0
	nop			;9be2
	nop			;9be3
	nop			;9be4
l9be5h:
	ld a,0ffh		;9be5
	out (000h),a		;9be7
	ld hl,00000h		;9be9
l9bech:
	ld d,000h		;9bec
l9beeh:
	inc d			;9bee
	jr z,l9b98h		;9bef
	in a,(000h)		;9bf1
	bit 0,a			;9bf3
	jr nz,l9beeh		;9bf5
	ld a,d			;9bf7
	cp 004h			;9bf8
	jr c,l9c02h		;9bfa
	cp 030h			;9bfc
	jr nc,l9b98h		;9bfe
	jr l9c0ah		;9c00
l9c02h:
	inc hl			;9c02
	ld a,h			;9c03
	cp 002h			;9c04
	jr nz,l9bech		;9c06
	jr l9b90h		;9c08
l9c0ah:
	ld d,064h		;9c0a
l9c0ch:
	in a,(000h)		;9c0c
	bit 0,a			;9c0e
	jr nz,l9c0ch		;9c10
l9c12h:
	in a,(000h)		;9c12
	bit 0,a			;9c14
	jr z,l9c12h		;9c16
	ld a,007h		;9c18
l9c1ah:
	dec a			;9c1a
	jr nz,l9c1ah		;9c1b
	in a,(000h)		;9c1d
	bit 0,a			;9c1f
	jp z,l9b90h		;9c21
	inc d			;9c24
	jr nz,l9c0ch		;9c25
	jp l9b94h		;9c27
	nop			;9c2a
	nop			;9c2b
	nop			;9c2c
	nop			;9c2d
	nop			;9c2e
	nop			;9c2f
l9c30h:
	ld bc,0f7feh		;9c30
	in a,(c)		;9c33
	ld h,a			;9c35
	ld bc,0effeh		;9c36
	in a,(c)		;9c39
	ld l,a			;9c3b
	ld bc,07ffeh		;9c3c
	in a,(c)		;9c3f
	ret			;9c41
	nop			;9c42
	nop			;9c43
	nop			;9c44
	nop			;9c45
	nop			;9c46
	nop			;9c47
	nop			;9c48
	nop			;9c49
l9c4ah:
	call l9c30h		;9c4a
	cp 01fh			;9c4d
	jr z,l9c61h		;9c4f
	ld a,(l9a01h)		;9c51
	cp 000h			;9c54
	jr z,l9c5ah		;9c56
l9c58h:
	ei			;9c58
	ret			;9c59
l9c5ah:
	ld a,080h		;9c5a
	ld (l9a01h),a		;9c5c
	jr l9c58h		;9c5f
l9c61h:
	ld a,h			;9c61
	cp 01fh			;9c62
	jr nz,l9c7dh		;9c64
	ld a,l			;9c66
	cp 01fh			;9c67
	jp z,l9be5h		;9c69
	jr l9c7dh		;9c6c
sub_9c6eh:
	ld a,016h		;9c6e
	rst 10h			;9c70
	ld a,007h		;9c71
	rst 10h			;9c73
	ld a,(l9a02h)		;9c74
	rst 10h			;9c77
	ld a,05eh		;9c78
	rst 10h			;9c7a
	ret			;9c7b
	nop			;9c7c
l9c7dh:
	ld d,h			;9c7d
	ld e,l			;9c7e
l9c7fh:
	call l9c30h		;9c7f
	cp 01fh			;9c82
	jr nz,l9c7fh		;9c84
	ld a,h			;9c86
	cp 01fh			;9c87
	jr nz,l9c7fh		;9c89
	ld a,l			;9c8b
	cp 01fh			;9c8c
	jr nz,l9c7fh		;9c8e
	ld h,d			;9c90
	ld l,e			;9c91
	ld a,l			;9c92
	cp 01bh			;9c93
	jr z,l9cdah		;9c95
	cp 01eh			;9c97
	jr z,l9ca7h		;9c99
	ld a,h			;9c9b
	cp 00fh			;9c9c
	jr z,l9ce6h		;9c9e
	cp 01eh			;9ca0
	jr z,l9cabh		;9ca2
	jp l9be5h		;9ca4
l9ca7h:
	ld e,000h		;9ca7
	jr l9cadh		;9ca9
l9cabh:
	ld e,001h		;9cab
l9cadh:
	ld a,(l9a01h)		;9cad
	ld d,a			;9cb0
	ld a,(l9a02h)		;9cb1
	add a,000h		;9cb4
	sbc a,00ah		;9cb6
	ld b,009h		;9cb8
l9cbah:
	dec a			;9cba
	jr nz,l9ccah		;9cbb
	push af			;9cbd
	ld a,e			;9cbe
	cp 000h			;9cbf
	jr z,l9cc7h		;9cc1
	set 7,d			;9cc3
	jr l9cc9h		;9cc5
l9cc7h:
	res 7,d			;9cc7
l9cc9h:
	pop af			;9cc9
l9ccah:
	rl d			;9cca
	djnz l9cbah		;9ccc
	ld a,d			;9cce
	ld (l9a01h),a		;9ccf
	jp l9b6bh		;9cd2
	nop			;9cd5
	nop			;9cd6
	nop			;9cd7
	nop			;9cd8
	nop			;9cd9
l9cdah:
	ld a,(l9a02h)		;9cda
	cp 012h			;9cdd
	jp z,l9be5h		;9cdf
	ld a,001h		;9ce2
	jr l9cf0h		;9ce4
l9ce6h:
	ld a,(l9a02h)		;9ce6
	cp 00bh			;9ce9
	jp z,l9be5h		;9ceb
	ld a,0ffh		;9cee
l9cf0h:
	ld d,a			;9cf0
	push de			;9cf1
	ld a,016h		;9cf2
	rst 10h			;9cf4
	ld a,007h		;9cf5
	rst 10h			;9cf7
	ld a,(l9a02h)		;9cf8
	rst 10h			;9cfb
	ld a,020h		;9cfc
	rst 10h			;9cfe
	pop de			;9cff
	ld a,(l9a02h)		;9d00
	add a,000h		;9d03
	add a,d			;9d05
	ld (l9a02h),a		;9d06
	call sub_9c6eh		;9d09
	jp l9be5h		;9d0c
	nop			;9d0f
	nop			;9d10
	nop			;9d11
	nop			;9d12
	nop			;9d13
	nop			;9d14
	ld hl,04000h		;9d15
	ld bc,01800h		;9d18
l9d1bh:
	ld a,(hl)		;9d1b
	xor 0ffh		;9d1c
	ld (hl),a		;9d1e
	inc hl			;9d1f
	dec bc			;9d20
	ld a,b			;9d21
	or c			;9d22
	jr nz,l9d1bh		;9d23
	ret			;9d25
	nop			;9d26
	nop			;9d27
	nop			;9d28
	nop			;9d29
sub_9d2ah:
	ld hl,08000h		;9d2a
	ld de,04000h		;9d2d
	ld bc,01800h		;9d30
	ldir			;9d33
	ret			;9d35
sub_9d36h:
	ld hl,04000h		;9d36
	ld de,08000h		;9d39
	ld bc,01800h		;9d3c
	ldir			;9d3f
	ret			;9d41
	nop			;9d42
	nop			;9d43
	nop			;9d44
	di			;9d45
	ld hl,0017dh		;9d46
	ld (l9d4fh+1),hl	;9d49
	ld hl,l9800h		;9d4c
l9d4fh:
	ld de,0fff9h		;9d4f
	ld a,(hl)		;9d52
	ld c,a			;9d53
	inc hl			;9d54
	ld a,(hl)		;9d55
	ld b,a			;9d56
	add hl,de		;9d57
	ld a,(hl)		;9d58
	ld e,a			;9d59
	inc hl			;9d5a
	ld a,(hl)		;9d5b
	ld d,a			;9d5c
	push de			;9d5d
	ld de,(l9d4fh+1)	;9d5e
	add a,000h		;9d62
	sbc hl,de		;9d64
	dec de			;9d66
	dec de			;9d67
	dec de			;9d68
	dec de			;9d69
	ld (l9d4fh+1),de	;9d6a
	pop de			;9d6e
	ld a,h			;9d6f
	cp 098h			;9d70
	jr nz,l9d7bh		;9d72
	ld a,l			;9d74
	cp 0c2h			;9d75
	jr nz,l9d7bh		;9d77
	ei			;9d79
	ret			;9d7a
l9d7bh:
	push hl			;9d7b
	ld h,020h		;9d7c
l9d7eh:
	ld a,(bc)		;9d7e
	ld l,a			;9d7f
	ld a,(de)		;9d80
	ld (bc),a		;9d81
	ld a,l			;9d82
	ld (de),a		;9d83
	inc de			;9d84
	inc bc			;9d85
	dec h			;9d86
	jr nz,l9d7eh		;9d87
	pop hl			;9d89
	jr l9d4fh		;9d8a
	nop			;9d8c
	nop			;9d8d
	nop			;9d8e
	nop			;9d8f
sub_9d90h:
	push af			;9d90
	add a,000h		;9d91
	ld d,000h		;9d93
	ld e,c			;9d95
	rl e			;9d96
	rl d			;9d98
	ld hl,l9800h		;9d9a
	add hl,de		;9d9d
	ld e,(hl)		;9d9e
	inc hl			;9d9f
	ld d,(hl)		;9da0
	ld a,b			;9da1
l9da2h:
	sub 008h		;9da2
	jr c,l9da9h		;9da4
	inc de			;9da6
	jr l9da2h		;9da7
l9da9h:
	add a,008h		;9da9
l9dabh:
	ld b,008h		;9dab
l9dadh:
	ld h,a			;9dad
	ld a,(de)		;9dae
	ld l,a			;9daf
	ld a,h			;9db0
l9db1h:
	inc a			;9db1
	dec a			;9db2
	jr z,l9dbbh		;9db3
	dec a			;9db5
	dec b			;9db6
	rlc l			;9db7
	jr l9db1h		;9db9
l9dbbh:
	pop af			;9dbb
	cp 000h			;9dbc
	jr nz,l9dc4h		;9dbe
	res 7,l			;9dc0
	jr l9dcfh		;9dc2
l9dc4h:
	cp 001h			;9dc4
	jr nz,l9dcch		;9dc6
	set 7,l			;9dc8
	jr l9dcfh		;9dca
l9dcch:
	bit 7,l			;9dcc
	ret			;9dce
l9dcfh:
	rlc l			;9dcf
	djnz l9dcfh		;9dd1
	ld a,l			;9dd3
	ld (de),a		;9dd4
	ret			;9dd5
	nop			;9dd6
	nop			;9dd7
	nop			;9dd8
	nop			;9dd9
	ld hl,00101h		;9dda
l9dddh:
	ld d,h			;9ddd
	ld e,l			;9dde
	call sub_9e20h		;9ddf
	jr z,l9e30h		;9de2
	dec d			;9de4
	dec e			;9de5
	call sub_9e20h		;9de6
	jr nz,l9e30h		;9de9
	inc d			;9deb
	call sub_9e20h		;9dec
	jr nz,l9e30h		;9def
	inc d			;9df1
	call sub_9e20h		;9df2
	jr nz,l9e30h		;9df5
	inc e			;9df7
	call sub_9e20h		;9df8
	jr nz,l9e30h		;9dfb
	inc e			;9dfd
	call sub_9e20h		;9dfe
	jr nz,l9e30h		;9e01
	dec d			;9e03
	call sub_9e20h		;9e04
	jr nz,l9e30h		;9e07
	dec d			;9e09
	call sub_9e20h		;9e0a
	jr nz,l9e30h		;9e0d
	dec e			;9e0f
	call sub_9e20h		;9e10
	jr nz,l9e30h		;9e13
	ld b,h			;9e15
	ld c,l			;9e16
	ld a,000h		;9e17
	push hl			;9e19
	call sub_9d90h		;9e1a
	pop hl			;9e1d
	jr l9e30h		;9e1e
sub_9e20h:
	ld b,d			;9e20
	ld c,e			;9e21
	ld a,0ffh		;9e22
	push hl			;9e24
	push de			;9e25
	call sub_9d90h		;9e26
	pop de			;9e29
	pop hl			;9e2a
	ret			;9e2b
	nop			;9e2c
	nop			;9e2d
	nop			;9e2e
	nop			;9e2f
l9e30h:
	inc h			;9e30
	ld a,h			;9e31
	cp 0feh			;9e32
	jr nz,l9dddh		;9e34
	ld h,001h		;9e36
	inc l			;9e38
	ld a,l			;9e39
	cp 0beh			;9e3a
	jr nz,l9dddh		;9e3c
	ret			;9e3e
	nop			;9e3f
	nop			;9e40
	nop			;9e41
	nop			;9e42
	nop			;9e43
l9e44h:
	rlca			;9e44
l9e45h:
	call c,01d18h		;9e45
l9e48h:
	daa			;9e48
l9e49h:
	ld l,(hl)		;9e49
l9e4ah:
	nop			;9e4a
	nop			;9e4b
l9e4ch:
	nop			;9e4c
	nop			;9e4d
l9e4eh:
	nop			;9e4e
	nop			;9e4f
sub_9e50h:
	ld hl,l9e4eh		;9e50
	ld c,(hl)		;9e53
	inc hl			;9e54
	ld b,(hl)		;9e55
l9e56h:
	ld d,b			;9e56
	ld e,c			;9e57
	push de			;9e58
	ld a,002h		;9e59
	call sub_9d90h		;9e5b
	pop de			;9e5e
	jr z,l9e66h		;9e5f
	ld hl,00100h		;9e61
	jr l9e69h		;9e64
l9e66h:
	ld hl,00001h		;9e66
l9e69h:
	ld a,l			;9e69
	ld b,d			;9e6a
	ld c,e			;9e6b
	push de			;9e6c
	push hl			;9e6d
	call sub_9d90h		;9e6e
	pop hl			;9e71
	pop de			;9e72
	ld b,030h		;9e73
l9e75h:
	ld c,080h		;9e75
l9e77h:
	dec c			;9e77
	jr nz,l9e77h		;9e78
	djnz l9e75h		;9e7a
	ld a,h			;9e7c
	ld b,d			;9e7d
	ld c,e			;9e7e
	push de			;9e7f
	call sub_9d90h		;9e80
	pop de			;9e83
	ld h,030h		;9e84
l9e86h:
	ld l,080h		;9e86
l9e88h:
	dec l			;9e88
	jr nz,l9e88h		;9e89
	dec h			;9e8b
	jr nz,l9e86h		;9e8c
	ld bc,0f7feh		;9e8e
	in a,(c)		;9e91
	bit 4,a			;9e93
	jr nz,l9e9dh		;9e95
	ld a,d			;9e97
	cp 000h			;9e98
	jr z,l9e9dh		;9e9a
	dec d			;9e9c
l9e9dh:
	ld bc,0effeh		;9e9d
	in a,(c)		;9ea0
	bit 2,a			;9ea2
	jr nz,l9eaeh		;9ea4
	push af			;9ea6
	ld a,d			;9ea7
	cp 0ffh			;9ea8
	jr z,l9eadh		;9eaa
	inc d			;9eac
l9eadh:
	pop af			;9ead
l9eaeh:
	bit 3,a			;9eae
	jr nz,l9ebah		;9eb0
	push af			;9eb2
	ld a,e			;9eb3
	cp 000h			;9eb4
	jr z,l9eb9h		;9eb6
	dec e			;9eb8
l9eb9h:
	pop af			;9eb9
l9ebah:
	bit 4,a			;9eba
	jr nz,l9ec4h		;9ebc
	ld a,e			;9ebe
	cp 0bfh			;9ebf
	jr z,l9ec4h		;9ec1
	inc e			;9ec3
l9ec4h:
	ld h,d			;9ec4
	ld l,e			;9ec5
	ld (l9e4eh),hl		;9ec6
	ld bc,07ffeh		;9ec9
	in a,(c)		;9ecc
	bit 0,a			;9ece
	ret z			;9ed0
	ld bc,0fefeh		;9ed1
	in a,(c)		;9ed4
	bit 2,a			;9ed6
	ret z			;9ed8
	ld b,h			;9ed9
	ld c,l			;9eda
	jp l9e56h		;9edb
l9edeh:
	ld hl,00000h		;9ede
	ld (l9e4eh),hl		;9ee1
	call sub_9d2ah		;9ee4
	call sub_9e50h		;9ee7
	ld (l9e4ch),hl		;9eea
	ld d,h			;9eed
	ld e,l			;9eee
	call sub_9f4ah		;9eef
	ld bc,07ffeh		;9ef2
l9ef5h:
	in a,(c)		;9ef5
	cp 01fh			;9ef7
	jr nz,l9ef5h		;9ef9
	call sub_9e50h		;9efb
	di			;9efe
	nop			;9eff
	ld (l9e4ah),hl		;9f00
	ld hl,l9e4ah		;9f03
	ld de,l9e4ch		;9f06
	ld c,(hl)		;9f09
	ld a,(de)		;9f0a
	cp c			;9f0b
	jr z,l9edeh		;9f0c
	jr nc,l9f11h		;9f0e
	ld c,a			;9f10
l9f11h:
	inc hl			;9f11
	inc de			;9f12
	ld b,(hl)		;9f13
	ld a,(de)		;9f14
	cp b			;9f15
	jr z,l9edeh		;9f16
	jr nc,l9f1bh		;9f18
	ld b,a			;9f1a
l9f1bh:
	ld (l9e48h),bc		;9f1b
	ld a,(hl)		;9f1f
	cp b			;9f20
	jr nz,l9f24h		;9f21
	ld a,(de)		;9f23
l9f24h:
	add a,000h		;9f24
	sbc a,b			;9f26
	ld (l9e45h+2),a		;9f27
	dec hl			;9f2a
	dec de			;9f2b
	ld a,(hl)		;9f2c
	cp c			;9f2d
	jr nz,l9f31h		;9f2e
	ld a,(de)		;9f30
l9f31h:
	add a,000h		;9f31
	sbc a,c			;9f33
	ld (l9e45h+1),a		;9f34
	ld hl,l9e4ch		;9f37
	ld e,(hl)		;9f3a
	inc hl			;9f3b
	ld d,(hl)		;9f3c
	call sub_9f4ah		;9f3d
	ld hl,l9e45h+1		;9f40
	ld c,(hl)		;9f43
	inc hl			;9f44
	ld b,(hl)		;9f45
	inc hl			;9f46
	jr l9f67h		;9f47
	nop			;9f49
sub_9f4ah:
	ld b,d			;9f4a
	ld c,e			;9f4b
	push de			;9f4c
	push hl			;9f4d
	ld a,002h		;9f4e
	call sub_9d90h		;9f50
	pop hl			;9f53
	pop de			;9f54
	jr z,l9f5bh		;9f55
	ld a,000h		;9f57
	jr l9f5dh		;9f59
l9f5bh:
	ld a,001h		;9f5b
l9f5dh:
	ld b,d			;9f5d
	ld c,e			;9f5e
	push de			;9f5f
	push hl			;9f60
	call sub_9d90h		;9f61
	pop hl			;9f64
	pop de			;9f65
	ret			;9f66
l9f67h:
	ld hl,l9e48h		;9f67
	ld e,(hl)		;9f6a
	inc hl			;9f6b
	ld d,(hl)		;9f6c
	ld h,b			;9f6d
	ld l,c			;9f6e
	inc h			;9f6f
	inc l			;9f70
l9f71h:
	dec h			;9f71
	jr z,l9f7ah		;9f72
	inc d			;9f74
	call sub_9f4ah		;9f75
	jr l9f71h		;9f78
l9f7ah:
	dec l			;9f7a
	jr z,l9f83h		;9f7b
	inc e			;9f7d
	call sub_9f4ah		;9f7e
	jr l9f7ah		;9f81
l9f83h:
	ld bc,l9e45h+1		;9f83
	ld a,(bc)		;9f86
	ld l,a			;9f87
	nop			;9f88
	nop			;9f89
	inc bc			;9f8a
	ld a,(bc)		;9f8b
	ld h,a			;9f8c
l9f8dh:
	dec d			;9f8d
	call sub_9f4ah		;9f8e
	dec h			;9f91
	jr z,l9f96h		;9f92
	jr l9f8dh		;9f94
l9f96h:
	dec e			;9f96
	call sub_9f4ah		;9f97
	dec l			;9f9a
	jr z,l9f9fh		;9f9b
	jr l9f96h		;9f9d
l9f9fh:
	call sub_9e50h		;9f9f
	cp 01bh			;9fa2
	jp z,l9edeh		;9fa4
	call sub_9d36h		;9fa7
l9faah:
	call sub_9980h		;9faa
l9fadh:
	ld bc,07ffeh		;9fad
	in a,(c)		;9fb0
	bit 0,a			;9fb2
	jr z,l9fc1h		;9fb4
	ld bc,0fefeh		;9fb6
	in a,(c)		;9fb9
	bit 2,a			;9fbb
	jr z,l9faah		;9fbd
	jr l9fadh		;9fbf
l9fc1h:
	ld hl,00000h		;9fc1
	ld (l9e4eh),hl		;9fc4
l9fc7h:
	ld bc,07ffeh		;9fc7
l9fcah:
	in a,(c)		;9fca
	bit 0,a			;9fcc
	jr z,l9fcah		;9fce
	call sub_9e50h		;9fd0
	inc d			;9fd3
	inc e			;9fd4
	ld hl,l9e45h+1		;9fd5
	add a,000h		;9fd8
	ld a,(hl)		;9fda
	add a,040h		;9fdb
	add a,e			;9fdd
	jr c,l9fc7h		;9fde
	add a,000h		;9fe0
	inc hl			;9fe2
	ld a,(hl)		;9fe3
	add a,d			;9fe4
	jr c,l9fc7h		;9fe5
	ex de,hl		;9fe7
	ld (0a04dh),hl		;9fe8
	ld (l9e44h),hl		;9feb
	ld bc,l9e48h		;9fee
	ld a,(bc)		;9ff1
	ld e,a			;9ff2
	inc bc			;9ff3
	ld a,(bc)		;9ff4
	ld d,a			;9ff5
	inc d			;9ff6
	inc e			;9ff7
	ld hl,l9e45h+1		;9ff8
	ld c,(hl)		;9ffb
	inc hl			;9ffc
	ld b,(hl)		;9ffd
	ld h,b			;9ffe
	ld l,c			;9fff
	dec h			;a000
	dec l			;a001
la002h:
	push hl			;a002
	ld hl,019c3h		;a003
	ld (l9da9h),hl		;a006
	ld hl,000a0h		;a009
	ld (l9dabh),hl		;a00c
	jr la02eh		;a00f
	nop			;a011
	nop			;a012
	nop			;a013
	nop			;a014
	nop			;a015
	nop			;a016
	nop			;a017
	nop			;a018
	push bc			;a019
	push hl			;a01a
	push af			;a01b
	ld h,d			;a01c
	ld l,e			;a01d
	ld bc,04000h		;a01e
	add hl,bc		;a021
	ld d,h			;a022
	ld e,l			;a023
	pop af			;a024
	pop hl			;a025
	pop bc			;a026
	add a,008h		;a027
	ld b,008h		;a029
	jp l9dadh		;a02b
la02eh:
	ld b,d			;a02e
	ld c,e			;a02f
	ld a,002h		;a030
	push de			;a032
	call sub_9d90h		;a033
	pop de			;a036
	jr z,la03dh		;a037
	ld b,001h		;a039
	jr la03fh		;a03b
la03dh:
	ld b,000h		;a03d
la03fh:
	ld hl,008c6h		;a03f
	ld (l9da9h),hl		;a042
	ld hl,00806h		;a045
	ld (l9dabh),hl		;a048
	ld a,b			;a04b
	ld bc,0dc1dh		;a04c
	push de			;a04f
	call sub_9d90h		;a050
	pop de			;a053
	ld hl,0a04eh		;a054
	inc (hl)		;a057
	pop hl			;a058
	dec h			;a059
	jr z,la05fh		;a05a
	inc d			;a05c
	jr la002h		;a05d
la05fh:
	ld a,(l9e45h+2)		;a05f
	ld h,a			;a062
	dec h			;a063
	ld a,(l9e49h)		;a064
	ld d,a			;a067
	inc d			;a068
	ld bc,l9e45h		;a069
	ld a,(bc)		;a06c
	ld bc,0a04eh		;a06d
	ld (bc),a		;a070
	dec l			;a071
	jr z,la07dh		;a072
	inc e			;a074
	ld bc,0a04dh		;a075
	ld a,(bc)		;a078
	inc a			;a079
	ld (bc),a		;a07a
	jr la002h		;a07b
la07dh:
	call sub_9d36h		;a07d
	ei			;a080
	ret			;a081
	nop			;a082
	nop			;a083
	nop			;a084
	nop			;a085
	nop			;a086
	nop			;a087
	nop			;a088
	nop			;a089
	nop			;a08a
	nop			;a08b
	nop			;a08c
	nop			;a08d
	nop			;a08e
	nop			;a08f
	di			;a090
	ld a,(l9a00h)		;a091
	set 3,a			;a094
	out (000h),a		;a096
	res 3,a			;a098
	out (000h),a		;a09a
	jp l99d5h		;a09c
	nop			;a09f
	ld hl,04000h		;a0a0
	ld bc,01800h		;a0a3
la0a6h:
	ld (hl),000h		;a0a6
	inc hl			;a0a8
	dec bc			;a0a9
	ld a,c			;a0aa
	or b			;a0ab
	jr nz,la0a6h		;a0ac
	call sub_9d36h		;a0ae
	nop			;a0b1
	nop			;a0b2
	nop			;a0b3
	ld a,(0998fh)		;a0b4
	ld (l9a03h),a		;a0b7
	ld a,(l9a01h)		;a0ba
	ld c,a			;a0bd
	ld b,008h		;a0be
la0c0h:
	bit 7,c			;a0c0
	jr nz,la0d2h		;a0c2
la0c4h:
	rl c			;a0c4
	djnz la0c0h		;a0c6
	call sub_9d2ah		;a0c8
la0cbh:
	ld a,(l9a03h)		;a0cb
	ld (0998fh),a		;a0ce
	ret			;a0d1
la0d2h:
	ld a,(l9a03h)		;a0d2
	ld e,a			;a0d5
	ld a,b			;a0d6
	add a,e			;a0d7
	dec a			;a0d8
	nop			;a0d9
	ld (0998fh),a		;a0da
	ld a,b			;a0dd
	dec a			;a0de
	ld (l9a00h),a		;a0df
	push bc			;a0e2
	call sub_9980h		;a0e3
	pop bc			;a0e6
	add a,000h		;a0e7
	ld hl,la130h		;a0e9
	ld e,b			;a0ec
	ld d,000h		;a0ed
	dec e			;a0ef
	rl e			;a0f0
	rl e			;a0f2
	rl e			;a0f4
	add hl,de		;a0f6
	push bc			;a0f7
	ld de,04000h		;a0f8
	ld c,007h		;a0fb
la0fdh:
	ld a,(de)		;a0fd
	ld b,(hl)		;a0fe
	and b			;a0ff
	push hl			;a100
	ld hl,04000h		;a101
	add hl,de		;a104
	ld b,(hl)		;a105
	or b			;a106
	ld (hl),a		;a107
	pop hl			;a108
	inc hl			;a109
	dec c			;a10a
	jr nz,la114h		;a10b
	ld bc,00007h		;a10d
	add a,000h		;a110
	sbc hl,bc		;a112
la114h:
	inc de			;a114
	ld a,d			;a115
	cp 058h			;a116
	jr nz,la0fdh		;a118
	call sub_9d2ah		;a11a
	ld bc,07ffeh		;a11d
	in a,(c)		;a120
	bit 0,a			;a122
	jr nz,la129h		;a124
	pop bc			;a126
	jr la0cbh		;a127
la129h:
	pop bc			;a129
	jr la0c4h		;a12a
	nop			;a12c
	nop			;a12d
	nop			;a12e
	nop			;a12f
la130h:
	nop			;a130
	add a,b			;a131
	nop			;a132
	nop			;a133
	djnz la136h		;a134
la136h:
	nop			;a136
	nop			;a137
	ld b,b			;a138
	add a,b			;a139
	ld (bc),a		;a13a
	djnz la15dh		;a13b
	nop			;a13d
	add hl,bc		;a13e
	nop			;a13f
	ld b,d			;a140
	add a,c			;a141
	inc d			;a142
	jr z,la189h		;a143
	adc a,b			;a145
	djnz la148h		;a146
la148h:
	ld d,d			;a148
	and h			;a149
	add hl,hl		;a14a
	call nz,0541ah		;a14b
	ret z			;a14e
	nop			;a14f
	ld l,d			;a150
	ld (hl),0c5h		;a151
	sub l			;a153
	ld a,(02dc9h)		;a154
	nop			;a157
	ld c,a			;a158
	cp d			;a159
	call p,sub_ad5bh	;a15a
la15dh:
	ld e,(hl)		;a15d
	and a			;a15e
	nop			;a15f
	ld (hl),a		;a160
	cp (hl)			;a161
	in a,(0edh)		;a162
	ld a,0f5h		;a164
	rst 8			;a166
	nop			;a167
	ld a,a			;a168
	cp 0dfh			;a169
	defb 0fdh,0bfh,0feh ;illegal sequence	;a16b
	rst 28h			;a16e
	nop			;a16f
	nop			;a170
	nop			;a171
	nop			;a172
	nop			;a173
	nop			;a174
	nop			;a175
	nop			;a176
	nop			;a177
	nop			;a178
	nop			;a179
	nop			;a17a
	nop			;a17b
	nop			;a17c
	nop			;a17d
	nop			;a17e
	nop			;a17f
	nop			;a180
	nop			;a181
	nop			;a182
	nop			;a183
	nop			;a184
	nop			;a185
	nop			;a186
	nop			;a187
	nop			;a188
la189h:
	nop			;a189
	nop			;a18a
	nop			;a18b
	nop			;a18c
	nop			;a18d
	nop			;a18e
	nop			;a18f
	nop			;a190
	nop			;a191
	nop			;a192
	nop			;a193
	nop			;a194
	nop			;a195
	nop			;a196
	nop			;a197
	nop			;a198
	nop			;a199
	nop			;a19a
	nop			;a19b
	nop			;a19c
	nop			;a19d
	nop			;a19e
	nop			;a19f
	nop			;a1a0
	nop			;a1a1
	nop			;a1a2
	nop			;a1a3
	nop			;a1a4
	nop			;a1a5
	nop			;a1a6
	nop			;a1a7
	nop			;a1a8
	nop			;a1a9
	nop			;a1aa
	nop			;a1ab
	nop			;a1ac
	nop			;a1ad
	nop			;a1ae
	nop			;a1af
	nop			;a1b0
	nop			;a1b1
	nop			;a1b2
	nop			;a1b3
	nop			;a1b4
	nop			;a1b5
	nop			;a1b6
	nop			;a1b7
	nop			;a1b8
	nop			;a1b9
	nop			;a1ba
	nop			;a1bb
	nop			;a1bc
	nop			;a1bd
	nop			;a1be
	nop			;a1bf
	nop			;a1c0
	nop			;a1c1
	nop			;a1c2
	nop			;a1c3
	nop			;a1c4
	nop			;a1c5
	nop			;a1c6
	nop			;a1c7
	nop			;a1c8
	nop			;a1c9
	nop			;a1ca
	nop			;a1cb
	nop			;a1cc
	nop			;a1cd
	nop			;a1ce
	nop			;a1cf
	nop			;a1d0
	nop			;a1d1
	nop			;a1d2
	nop			;a1d3
	nop			;a1d4
	nop			;a1d5
	nop			;a1d6
	nop			;a1d7
	nop			;a1d8
	nop			;a1d9
	nop			;a1da
	nop			;a1db
	nop			;a1dc
	nop			;a1dd
	nop			;a1de
	nop			;a1df
	nop			;a1e0
	nop			;a1e1
	nop			;a1e2
	nop			;a1e3
	nop			;a1e4
	nop			;a1e5
	nop			;a1e6
	nop			;a1e7
	nop			;a1e8
	nop			;a1e9
	nop			;a1ea
	nop			;a1eb
	nop			;a1ec
	nop			;a1ed
	nop			;a1ee
	nop			;a1ef
	nop			;a1f0
	nop			;a1f1
	nop			;a1f2
	nop			;a1f3
	nop			;a1f4
	nop			;a1f5
	nop			;a1f6
	nop			;a1f7
	nop			;a1f8
	nop			;a1f9
	nop			;a1fa
	nop			;a1fb
	nop			;a1fc
	nop			;a1fd
	nop			;a1fe
	nop			;a1ff
	nop			;a200
	nop			;a201
	nop			;a202
	nop			;a203
	nop			;a204
	nop			;a205
	nop			;a206
	nop			;a207
	nop			;a208
	nop			;a209
	nop			;a20a
	nop			;a20b
	nop			;a20c
	nop			;a20d
	nop			;a20e
	nop			;a20f
	nop			;a210
	nop			;a211
	nop			;a212
	nop			;a213
	nop			;a214
	nop			;a215
	nop			;a216
	nop			;a217
	nop			;a218
	nop			;a219
	nop			;a21a
	nop			;a21b
	nop			;a21c
	nop			;a21d
	nop			;a21e
	nop			;a21f
	nop			;a220
	nop			;a221
	nop			;a222
	nop			;a223
	nop			;a224
	nop			;a225
	nop			;a226
	nop			;a227
	nop			;a228
	nop			;a229
	nop			;a22a
	nop			;a22b
	nop			;a22c
	nop			;a22d
	nop			;a22e
	nop			;a22f
	nop			;a230
	nop			;a231
	nop			;a232
	nop			;a233
	nop			;a234
	nop			;a235
	nop			;a236
	nop			;a237
	nop			;a238
	nop			;a239
	nop			;a23a
	nop			;a23b
	nop			;a23c
	nop			;a23d
	nop			;a23e
	nop			;a23f
	nop			;a240
	nop			;a241
	nop			;a242
	nop			;a243
	nop			;a244
	nop			;a245
	nop			;a246
	nop			;a247
	nop			;a248
	nop			;a249
	nop			;a24a
	nop			;a24b
	nop			;a24c
	nop			;a24d
	nop			;a24e
	nop			;a24f
	nop			;a250
	nop			;a251
	nop			;a252
	nop			;a253
	nop			;a254
	nop			;a255
	nop			;a256
	nop			;a257
	nop			;a258
	nop			;a259
	nop			;a25a
	nop			;a25b
	nop			;a25c
	nop			;a25d
	nop			;a25e
	nop			;a25f
	nop			;a260
	nop			;a261
	nop			;a262
	nop			;a263
	nop			;a264
	nop			;a265
	nop			;a266
	nop			;a267
	nop			;a268
	nop			;a269
	nop			;a26a
	nop			;a26b
	nop			;a26c
	nop			;a26d
	nop			;a26e
	nop			;a26f
	nop			;a270
	nop			;a271
	nop			;a272
	nop			;a273
	nop			;a274
	nop			;a275
	nop			;a276
	nop			;a277
	nop			;a278
	nop			;a279
	nop			;a27a
	nop			;a27b
	nop			;a27c
	nop			;a27d
	nop			;a27e
	nop			;a27f
	nop			;a280
	nop			;a281
	nop			;a282
	nop			;a283
	nop			;a284
	nop			;a285
	nop			;a286
	nop			;a287
	nop			;a288
	nop			;a289
	nop			;a28a
	nop			;a28b
	nop			;a28c
	nop			;a28d
	nop			;a28e
	nop			;a28f
	nop			;a290
	nop			;a291
	nop			;a292
	nop			;a293
	nop			;a294
	nop			;a295
	nop			;a296
	nop			;a297
	nop			;a298
	nop			;a299
	nop			;a29a
	nop			;a29b
	nop			;a29c
	nop			;a29d
	nop			;a29e
	nop			;a29f
	nop			;a2a0
	nop			;a2a1
	nop			;a2a2
	nop			;a2a3
	nop			;a2a4
	nop			;a2a5
	nop			;a2a6
	nop			;a2a7
	nop			;a2a8
	nop			;a2a9
	nop			;a2aa
	nop			;a2ab
	nop			;a2ac
	nop			;a2ad
	nop			;a2ae
	nop			;a2af
	nop			;a2b0
	nop			;a2b1
	nop			;a2b2
	nop			;a2b3
	nop			;a2b4
	nop			;a2b5
	nop			;a2b6
	nop			;a2b7
	nop			;a2b8
	nop			;a2b9
	nop			;a2ba
	nop			;a2bb
	nop			;a2bc
	nop			;a2bd
	nop			;a2be
	nop			;a2bf
	nop			;a2c0
	nop			;a2c1
	nop			;a2c2
	nop			;a2c3
	nop			;a2c4
	nop			;a2c5
	nop			;a2c6
	nop			;a2c7
	nop			;a2c8
	nop			;a2c9
	nop			;a2ca
	nop			;a2cb
	nop			;a2cc
	nop			;a2cd
	nop			;a2ce
	nop			;a2cf
	nop			;a2d0
	nop			;a2d1
	nop			;a2d2
	nop			;a2d3
	nop			;a2d4
	nop			;a2d5
	nop			;a2d6
	nop			;a2d7
	nop			;a2d8
	nop			;a2d9
	nop			;a2da
	nop			;a2db
	nop			;a2dc
	nop			;a2dd
	nop			;a2de
	nop			;a2df
	nop			;a2e0
	nop			;a2e1
	nop			;a2e2
	nop			;a2e3
	nop			;a2e4
	nop			;a2e5
	nop			;a2e6
	nop			;a2e7
	nop			;a2e8
	nop			;a2e9
	nop			;a2ea
	nop			;a2eb
	nop			;a2ec
	nop			;a2ed
	nop			;a2ee
	nop			;a2ef
	nop			;a2f0
	nop			;a2f1
	nop			;a2f2
	nop			;a2f3
	nop			;a2f4
	nop			;a2f5
	nop			;a2f6
	nop			;a2f7
	nop			;a2f8
	nop			;a2f9
	nop			;a2fa
	nop			;a2fb
	nop			;a2fc
	nop			;a2fd
	nop			;a2fe
	nop			;a2ff
	nop			;a300
	nop			;a301
	nop			;a302
	nop			;a303
	nop			;a304
	nop			;a305
	nop			;a306
	nop			;a307
	nop			;a308
	nop			;a309
	nop			;a30a
	nop			;a30b
	nop			;a30c
	nop			;a30d
	nop			;a30e
	nop			;a30f
	nop			;a310
	nop			;a311
	nop			;a312
	nop			;a313
	nop			;a314
	nop			;a315
	nop			;a316
	nop			;a317
	nop			;a318
	nop			;a319
	nop			;a31a
	nop			;a31b
	nop			;a31c
	nop			;a31d
	nop			;a31e
	nop			;a31f
	nop			;a320
	nop			;a321
	nop			;a322
	nop			;a323
	nop			;a324
	nop			;a325
	nop			;a326
	nop			;a327
	nop			;a328
	nop			;a329
	nop			;a32a
	nop			;a32b
	nop			;a32c
	nop			;a32d
	nop			;a32e
	nop			;a32f
	nop			;a330
	nop			;a331
	nop			;a332
	nop			;a333
	nop			;a334
	nop			;a335
	nop			;a336
	nop			;a337
	nop			;a338
	nop			;a339
	nop			;a33a
	nop			;a33b
	nop			;a33c
	nop			;a33d
	nop			;a33e
	nop			;a33f
	nop			;a340
	nop			;a341
	nop			;a342
	nop			;a343
	nop			;a344
	nop			;a345
	nop			;a346
	nop			;a347
	nop			;a348
	nop			;a349
	nop			;a34a
	nop			;a34b
	nop			;a34c
	nop			;a34d
	nop			;a34e
	nop			;a34f
	nop			;a350
	nop			;a351
	nop			;a352
	nop			;a353
	nop			;a354
	nop			;a355
	nop			;a356
	nop			;a357
	nop			;a358
	nop			;a359
	nop			;a35a
	nop			;a35b
	nop			;a35c
	nop			;a35d
	nop			;a35e
	nop			;a35f
	nop			;a360
	nop			;a361
	nop			;a362
	nop			;a363
	nop			;a364
	nop			;a365
	nop			;a366
	nop			;a367
	nop			;a368
	nop			;a369
	nop			;a36a
	nop			;a36b
	nop			;a36c
	nop			;a36d
	nop			;a36e
	nop			;a36f
	nop			;a370
	nop			;a371
	nop			;a372
	nop			;a373
	nop			;a374
	nop			;a375
	nop			;a376
	nop			;a377
	nop			;a378
	nop			;a379
	nop			;a37a
	nop			;a37b
	nop			;a37c
	nop			;a37d
	nop			;a37e
	nop			;a37f
	nop			;a380
	nop			;a381
	nop			;a382
	nop			;a383
	nop			;a384
	nop			;a385
	nop			;a386
	nop			;a387
	nop			;a388
	nop			;a389
	nop			;a38a
	nop			;a38b
	nop			;a38c
	nop			;a38d
	nop			;a38e
	nop			;a38f
	nop			;a390
	nop			;a391
	nop			;a392
	nop			;a393
	nop			;a394
	nop			;a395
	nop			;a396
	nop			;a397
	nop			;a398
	nop			;a399
	nop			;a39a
	nop			;a39b
	nop			;a39c
	nop			;a39d
	nop			;a39e
	nop			;a39f
	nop			;a3a0
	nop			;a3a1
	nop			;a3a2
	nop			;a3a3
	nop			;a3a4
	nop			;a3a5
	nop			;a3a6
	nop			;a3a7
	nop			;a3a8
	nop			;a3a9
	nop			;a3aa
	nop			;a3ab
	nop			;a3ac
	nop			;a3ad
	nop			;a3ae
	nop			;a3af
	nop			;a3b0
	nop			;a3b1
	nop			;a3b2
	nop			;a3b3
	nop			;a3b4
	nop			;a3b5
	nop			;a3b6
	nop			;a3b7
	nop			;a3b8
	nop			;a3b9
	nop			;a3ba
	nop			;a3bb
	nop			;a3bc
	nop			;a3bd
	nop			;a3be
	nop			;a3bf
	nop			;a3c0
	nop			;a3c1
	nop			;a3c2
	nop			;a3c3
	nop			;a3c4
	nop			;a3c5
	nop			;a3c6
	nop			;a3c7
	nop			;a3c8
	nop			;a3c9
	nop			;a3ca
	nop			;a3cb
	nop			;a3cc
	nop			;a3cd
	nop			;a3ce
	nop			;a3cf
	nop			;a3d0
	nop			;a3d1
	nop			;a3d2
	nop			;a3d3
	nop			;a3d4
	nop			;a3d5
	nop			;a3d6
	nop			;a3d7
	nop			;a3d8
	nop			;a3d9
	nop			;a3da
	nop			;a3db
	nop			;a3dc
	nop			;a3dd
	nop			;a3de
	nop			;a3df
	nop			;a3e0
	nop			;a3e1
	nop			;a3e2
	nop			;a3e3
	nop			;a3e4
	nop			;a3e5
	nop			;a3e6
	nop			;a3e7
	nop			;a3e8
	nop			;a3e9
	nop			;a3ea
	nop			;a3eb
	nop			;a3ec
	nop			;a3ed
	nop			;a3ee
	nop			;a3ef
	nop			;a3f0
	nop			;a3f1
	nop			;a3f2
	nop			;a3f3
	nop			;a3f4
	nop			;a3f5
	nop			;a3f6
	nop			;a3f7
	nop			;a3f8
	nop			;a3f9
	nop			;a3fa
	nop			;a3fb
	nop			;a3fc
	nop			;a3fd
	nop			;a3fe
	nop			;a3ff
	nop			;a400
	nop			;a401
	nop			;a402
	nop			;a403
	nop			;a404
	nop			;a405
	nop			;a406
	nop			;a407
	nop			;a408
	nop			;a409
	nop			;a40a
	nop			;a40b
	nop			;a40c
	nop			;a40d
	nop			;a40e
	nop			;a40f
	nop			;a410
	nop			;a411
	nop			;a412
	nop			;a413
	nop			;a414
	nop			;a415
	nop			;a416
	nop			;a417
	nop			;a418
	nop			;a419
	nop			;a41a
	nop			;a41b
	nop			;a41c
	nop			;a41d
	nop			;a41e
	nop			;a41f
	nop			;a420
	nop			;a421
	nop			;a422
	nop			;a423
	nop			;a424
	nop			;a425
	nop			;a426
	nop			;a427
	nop			;a428
	nop			;a429
	nop			;a42a
	nop			;a42b
	nop			;a42c
	nop			;a42d
	nop			;a42e
	nop			;a42f
	nop			;a430
	nop			;a431
	nop			;a432
	nop			;a433
	nop			;a434
	nop			;a435
	nop			;a436
	nop			;a437
	nop			;a438
	nop			;a439
	nop			;a43a
	nop			;a43b
	nop			;a43c
	nop			;a43d
	nop			;a43e
	nop			;a43f
	nop			;a440
	nop			;a441
	nop			;a442
	nop			;a443
	nop			;a444
	nop			;a445
	nop			;a446
	nop			;a447
	nop			;a448
	nop			;a449
	nop			;a44a
	nop			;a44b
	nop			;a44c
	nop			;a44d
	nop			;a44e
	nop			;a44f
	nop			;a450
	nop			;a451
	nop			;a452
	nop			;a453
	nop			;a454
	nop			;a455
	nop			;a456
	nop			;a457
	nop			;a458
	nop			;a459
	nop			;a45a
	nop			;a45b
	nop			;a45c
	nop			;a45d
	nop			;a45e
	nop			;a45f
	nop			;a460
	nop			;a461
	nop			;a462
	nop			;a463
	nop			;a464
	nop			;a465
	nop			;a466
	nop			;a467
	nop			;a468
	nop			;a469
	nop			;a46a
	nop			;a46b
	nop			;a46c
	nop			;a46d
	nop			;a46e
	nop			;a46f
	nop			;a470
	nop			;a471
	nop			;a472
	nop			;a473
	nop			;a474
	nop			;a475
	nop			;a476
	nop			;a477
	nop			;a478
	nop			;a479
	nop			;a47a
	nop			;a47b
	nop			;a47c
	nop			;a47d
	nop			;a47e
	nop			;a47f
	nop			;a480
	nop			;a481
	nop			;a482
	nop			;a483
	nop			;a484
	nop			;a485
	nop			;a486
	nop			;a487
	nop			;a488
	nop			;a489
	nop			;a48a
	nop			;a48b
	nop			;a48c
	nop			;a48d
	nop			;a48e
	nop			;a48f
	nop			;a490
	nop			;a491
	nop			;a492
	nop			;a493
	nop			;a494
	nop			;a495
	nop			;a496
	nop			;a497
	nop			;a498
	nop			;a499
	nop			;a49a
	nop			;a49b
	nop			;a49c
	nop			;a49d
	nop			;a49e
	nop			;a49f
	nop			;a4a0
	nop			;a4a1
	nop			;a4a2
	nop			;a4a3
	nop			;a4a4
	nop			;a4a5
	nop			;a4a6
	nop			;a4a7
	nop			;a4a8
	nop			;a4a9
	nop			;a4aa
	nop			;a4ab
	nop			;a4ac
	nop			;a4ad
	nop			;a4ae
	nop			;a4af
	nop			;a4b0
	nop			;a4b1
	nop			;a4b2
	nop			;a4b3
	nop			;a4b4
	nop			;a4b5
	nop			;a4b6
	nop			;a4b7
	nop			;a4b8
	nop			;a4b9
	nop			;a4ba
	nop			;a4bb
	nop			;a4bc
	nop			;a4bd
	nop			;a4be
	nop			;a4bf
	nop			;a4c0
	nop			;a4c1
	nop			;a4c2
	nop			;a4c3
	nop			;a4c4
	nop			;a4c5
	nop			;a4c6
	nop			;a4c7
	nop			;a4c8
	nop			;a4c9
	nop			;a4ca
	nop			;a4cb
	nop			;a4cc
	nop			;a4cd
	nop			;a4ce
	nop			;a4cf
	nop			;a4d0
	nop			;a4d1
	nop			;a4d2
	nop			;a4d3
	nop			;a4d4
	nop			;a4d5
	nop			;a4d6
	nop			;a4d7
	nop			;a4d8
	nop			;a4d9
	nop			;a4da
	nop			;a4db
	nop			;a4dc
	nop			;a4dd
	nop			;a4de
	nop			;a4df
	nop			;a4e0
	nop			;a4e1
	nop			;a4e2
	nop			;a4e3
	nop			;a4e4
	nop			;a4e5
	nop			;a4e6
	nop			;a4e7
	nop			;a4e8
	nop			;a4e9
	nop			;a4ea
	nop			;a4eb
	nop			;a4ec
	nop			;a4ed
	nop			;a4ee
	nop			;a4ef
	nop			;a4f0
	nop			;a4f1
	nop			;a4f2
	nop			;a4f3
	nop			;a4f4
	nop			;a4f5
	nop			;a4f6
	nop			;a4f7
	nop			;a4f8
	nop			;a4f9
	nop			;a4fa
	nop			;a4fb
	nop			;a4fc
	nop			;a4fd
	nop			;a4fe
	nop			;a4ff
	nop			;a500
	nop			;a501
	nop			;a502
	nop			;a503
	nop			;a504
	nop			;a505
	nop			;a506
	nop			;a507
	nop			;a508
	nop			;a509
	nop			;a50a
	nop			;a50b
	nop			;a50c
	nop			;a50d
	nop			;a50e
	nop			;a50f
	nop			;a510
	nop			;a511
	nop			;a512
	nop			;a513
	nop			;a514
	nop			;a515
	nop			;a516
	nop			;a517
	nop			;a518
	nop			;a519
	nop			;a51a
	nop			;a51b
	nop			;a51c
	nop			;a51d
	nop			;a51e
	nop			;a51f
	nop			;a520
	nop			;a521
	nop			;a522
	nop			;a523
	nop			;a524
	nop			;a525
	nop			;a526
	nop			;a527
	nop			;a528
	nop			;a529
	nop			;a52a
	nop			;a52b
	nop			;a52c
	nop			;a52d
	nop			;a52e
	nop			;a52f
	nop			;a530
	nop			;a531
	nop			;a532
	nop			;a533
	nop			;a534
	nop			;a535
	nop			;a536
	nop			;a537
	nop			;a538
	nop			;a539
	nop			;a53a
	nop			;a53b
	nop			;a53c
	nop			;a53d
	nop			;a53e
	nop			;a53f
	nop			;a540
	nop			;a541
	nop			;a542
	nop			;a543
	nop			;a544
	nop			;a545
	nop			;a546
	nop			;a547
	nop			;a548
	nop			;a549
	nop			;a54a
	nop			;a54b
	nop			;a54c
	nop			;a54d
	nop			;a54e
	nop			;a54f
	nop			;a550
	nop			;a551
	nop			;a552
	nop			;a553
	nop			;a554
	nop			;a555
	nop			;a556
	nop			;a557
	nop			;a558
	nop			;a559
	nop			;a55a
	nop			;a55b
	nop			;a55c
	nop			;a55d
	nop			;a55e
	nop			;a55f
	nop			;a560
	nop			;a561
	nop			;a562
	nop			;a563
	nop			;a564
	nop			;a565
	nop			;a566
	nop			;a567
	nop			;a568
	nop			;a569
	nop			;a56a
	nop			;a56b
	nop			;a56c
	nop			;a56d
	nop			;a56e
	nop			;a56f
	nop			;a570
	nop			;a571
	nop			;a572
	nop			;a573
	nop			;a574
	nop			;a575
	nop			;a576
	nop			;a577
	nop			;a578
	nop			;a579
	nop			;a57a
	nop			;a57b
	nop			;a57c
	nop			;a57d
	nop			;a57e
	nop			;a57f
	nop			;a580
	nop			;a581
	nop			;a582
	nop			;a583
	nop			;a584
	nop			;a585
	nop			;a586
	nop			;a587
	nop			;a588
	nop			;a589
	nop			;a58a
	nop			;a58b
	nop			;a58c
	nop			;a58d
	nop			;a58e
	nop			;a58f
	nop			;a590
	nop			;a591
	nop			;a592
	nop			;a593
	nop			;a594
	nop			;a595
	nop			;a596
	nop			;a597
	nop			;a598
	nop			;a599
	nop			;a59a
	nop			;a59b
	nop			;a59c
	nop			;a59d
	nop			;a59e
	nop			;a59f
	nop			;a5a0
	nop			;a5a1
	nop			;a5a2
	nop			;a5a3
	nop			;a5a4
	nop			;a5a5
	nop			;a5a6
	nop			;a5a7
	nop			;a5a8
	nop			;a5a9
	nop			;a5aa
	nop			;a5ab
	nop			;a5ac
	nop			;a5ad
	nop			;a5ae
	nop			;a5af
	nop			;a5b0
	nop			;a5b1
	nop			;a5b2
	nop			;a5b3
	nop			;a5b4
	nop			;a5b5
	nop			;a5b6
	nop			;a5b7
	nop			;a5b8
	nop			;a5b9
	nop			;a5ba
	nop			;a5bb
	nop			;a5bc
	nop			;a5bd
	nop			;a5be
	nop			;a5bf
	nop			;a5c0
	nop			;a5c1
	nop			;a5c2
	nop			;a5c3
	nop			;a5c4
	nop			;a5c5
	nop			;a5c6
	nop			;a5c7
	nop			;a5c8
	nop			;a5c9
	nop			;a5ca
	nop			;a5cb
	nop			;a5cc
	nop			;a5cd
	nop			;a5ce
	nop			;a5cf
	nop			;a5d0
	nop			;a5d1
	nop			;a5d2
	nop			;a5d3
	nop			;a5d4
	nop			;a5d5
	nop			;a5d6
	nop			;a5d7
	nop			;a5d8
	nop			;a5d9
	nop			;a5da
	nop			;a5db
	nop			;a5dc
	nop			;a5dd
	nop			;a5de
	nop			;a5df
	nop			;a5e0
	nop			;a5e1
	nop			;a5e2
	nop			;a5e3
	nop			;a5e4
	nop			;a5e5
	nop			;a5e6
	nop			;a5e7
	nop			;a5e8
	nop			;a5e9
	nop			;a5ea
	nop			;a5eb
	nop			;a5ec
	nop			;a5ed
	nop			;a5ee
	nop			;a5ef
	nop			;a5f0
	nop			;a5f1
	nop			;a5f2
	nop			;a5f3
	nop			;a5f4
	nop			;a5f5
	nop			;a5f6
	nop			;a5f7
	nop			;a5f8
	nop			;a5f9
	nop			;a5fa
	nop			;a5fb
	nop			;a5fc
	nop			;a5fd
	nop			;a5fe
	nop			;a5ff
	nop			;a600
	nop			;a601
	nop			;a602
	nop			;a603
	nop			;a604
	nop			;a605
	nop			;a606
	nop			;a607
	nop			;a608
	nop			;a609
	nop			;a60a
	nop			;a60b
	nop			;a60c
	nop			;a60d
	nop			;a60e
	nop			;a60f
	nop			;a610
	nop			;a611
	nop			;a612
	nop			;a613
	nop			;a614
	nop			;a615
	nop			;a616
	nop			;a617
	nop			;a618
	nop			;a619
	nop			;a61a
	nop			;a61b
	nop			;a61c
	nop			;a61d
	nop			;a61e
	nop			;a61f
	nop			;a620
	nop			;a621
	nop			;a622
	nop			;a623
	nop			;a624
	nop			;a625
	nop			;a626
	nop			;a627
	nop			;a628
	nop			;a629
	nop			;a62a
	nop			;a62b
	nop			;a62c
	nop			;a62d
	nop			;a62e
	nop			;a62f
	nop			;a630
	nop			;a631
	nop			;a632
	nop			;a633
	nop			;a634
	nop			;a635
	nop			;a636
	nop			;a637
	nop			;a638
	nop			;a639
	nop			;a63a
	nop			;a63b
	nop			;a63c
	nop			;a63d
	nop			;a63e
	nop			;a63f
	nop			;a640
	nop			;a641
	nop			;a642
	nop			;a643
	nop			;a644
	nop			;a645
	nop			;a646
	nop			;a647
	nop			;a648
	nop			;a649
	nop			;a64a
	nop			;a64b
	nop			;a64c
	nop			;a64d
	nop			;a64e
	nop			;a64f
	nop			;a650
	nop			;a651
	nop			;a652
	nop			;a653
	nop			;a654
	nop			;a655
	nop			;a656
	nop			;a657
	nop			;a658
	nop			;a659
	nop			;a65a
	nop			;a65b
	nop			;a65c
	nop			;a65d
	nop			;a65e
	nop			;a65f
	nop			;a660
	nop			;a661
	nop			;a662
	nop			;a663
	nop			;a664
	nop			;a665
	nop			;a666
	nop			;a667
	nop			;a668
	nop			;a669
	nop			;a66a
	nop			;a66b
	nop			;a66c
	nop			;a66d
	nop			;a66e
	nop			;a66f
	nop			;a670
	nop			;a671
	nop			;a672
	nop			;a673
	nop			;a674
	nop			;a675
	nop			;a676
	nop			;a677
	nop			;a678
	nop			;a679
	nop			;a67a
	nop			;a67b
	nop			;a67c
	nop			;a67d
	nop			;a67e
	nop			;a67f
	nop			;a680
	nop			;a681
	nop			;a682
	nop			;a683
	nop			;a684
	nop			;a685
	nop			;a686
	nop			;a687
	nop			;a688
	nop			;a689
	nop			;a68a
	nop			;a68b
	nop			;a68c
	nop			;a68d
	nop			;a68e
	nop			;a68f
	nop			;a690
	nop			;a691
	nop			;a692
	nop			;a693
	nop			;a694
	nop			;a695
	nop			;a696
	nop			;a697
	nop			;a698
	nop			;a699
	nop			;a69a
	nop			;a69b
	nop			;a69c
	nop			;a69d
	nop			;a69e
	nop			;a69f
	nop			;a6a0
	nop			;a6a1
	nop			;a6a2
	nop			;a6a3
	nop			;a6a4
	nop			;a6a5
	nop			;a6a6
	nop			;a6a7
	nop			;a6a8
	nop			;a6a9
	nop			;a6aa
	nop			;a6ab
	nop			;a6ac
	nop			;a6ad
	nop			;a6ae
	nop			;a6af
	nop			;a6b0
	nop			;a6b1
	nop			;a6b2
	nop			;a6b3
	nop			;a6b4
	nop			;a6b5
	nop			;a6b6
	nop			;a6b7
	nop			;a6b8
	nop			;a6b9
	nop			;a6ba
	nop			;a6bb
	nop			;a6bc
	nop			;a6bd
	nop			;a6be
	nop			;a6bf
	nop			;a6c0
	nop			;a6c1
	nop			;a6c2
	nop			;a6c3
	nop			;a6c4
	nop			;a6c5
	nop			;a6c6
	nop			;a6c7
	nop			;a6c8
	nop			;a6c9
	nop			;a6ca
	nop			;a6cb
	nop			;a6cc
	nop			;a6cd
	nop			;a6ce
	nop			;a6cf
	nop			;a6d0
	nop			;a6d1
	nop			;a6d2
	nop			;a6d3
	nop			;a6d4
	nop			;a6d5
	nop			;a6d6
	nop			;a6d7
	nop			;a6d8
	nop			;a6d9
	nop			;a6da
	nop			;a6db
	nop			;a6dc
	nop			;a6dd
	nop			;a6de
	nop			;a6df
	nop			;a6e0
	nop			;a6e1
	nop			;a6e2
	nop			;a6e3
	nop			;a6e4
	nop			;a6e5
	nop			;a6e6
	nop			;a6e7
	nop			;a6e8
	nop			;a6e9
	nop			;a6ea
	nop			;a6eb
	nop			;a6ec
	nop			;a6ed
	nop			;a6ee
	nop			;a6ef
	nop			;a6f0
	nop			;a6f1
	nop			;a6f2
	nop			;a6f3
	nop			;a6f4
	nop			;a6f5
	nop			;a6f6
	nop			;a6f7
	nop			;a6f8
	nop			;a6f9
	nop			;a6fa
	nop			;a6fb
	nop			;a6fc
	nop			;a6fd
	nop			;a6fe
	nop			;a6ff
	nop			;a700
	nop			;a701
	nop			;a702
	nop			;a703
	nop			;a704
	nop			;a705
	nop			;a706
	nop			;a707
	nop			;a708
	nop			;a709
	nop			;a70a
	nop			;a70b
	nop			;a70c
	nop			;a70d
	nop			;a70e
	nop			;a70f
	nop			;a710
	nop			;a711
	nop			;a712
	nop			;a713
	nop			;a714
	nop			;a715
	nop			;a716
	nop			;a717
	nop			;a718
	nop			;a719
	nop			;a71a
	nop			;a71b
	nop			;a71c
	nop			;a71d
	nop			;a71e
	nop			;a71f
	nop			;a720
	nop			;a721
	nop			;a722
	nop			;a723
	nop			;a724
	nop			;a725
	nop			;a726
	nop			;a727
	nop			;a728
	nop			;a729
	nop			;a72a
	nop			;a72b
	nop			;a72c
	nop			;a72d
	nop			;a72e
	nop			;a72f
	nop			;a730
	nop			;a731
	nop			;a732
	nop			;a733
	nop			;a734
	nop			;a735
	nop			;a736
	nop			;a737
	nop			;a738
	nop			;a739
	nop			;a73a
	nop			;a73b
	nop			;a73c
	nop			;a73d
	nop			;a73e
	nop			;a73f
	nop			;a740
	nop			;a741
	nop			;a742
	nop			;a743
	nop			;a744
	nop			;a745
	nop			;a746
	nop			;a747
	nop			;a748
	nop			;a749
	nop			;a74a
	nop			;a74b
	nop			;a74c
	nop			;a74d
	nop			;a74e
	nop			;a74f
	nop			;a750
	nop			;a751
	nop			;a752
	nop			;a753
	nop			;a754
	nop			;a755
	nop			;a756
	nop			;a757
	nop			;a758
	nop			;a759
	nop			;a75a
	nop			;a75b
	nop			;a75c
	nop			;a75d
	nop			;a75e
	nop			;a75f
	nop			;a760
	nop			;a761
	nop			;a762
	nop			;a763
	nop			;a764
	nop			;a765
	nop			;a766
	nop			;a767
	nop			;a768
	nop			;a769
	nop			;a76a
	nop			;a76b
	nop			;a76c
	nop			;a76d
	nop			;a76e
	nop			;a76f
	nop			;a770
	nop			;a771
	nop			;a772
	nop			;a773
	nop			;a774
	nop			;a775
	nop			;a776
	nop			;a777
	nop			;a778
	nop			;a779
	nop			;a77a
	nop			;a77b
	nop			;a77c
	nop			;a77d
	nop			;a77e
	nop			;a77f
	nop			;a780
	nop			;a781
	nop			;a782
	nop			;a783
	nop			;a784
	nop			;a785
	nop			;a786
	nop			;a787
	nop			;a788
	nop			;a789
	nop			;a78a
	nop			;a78b
	nop			;a78c
	nop			;a78d
	nop			;a78e
	nop			;a78f
	nop			;a790
	nop			;a791
	nop			;a792
	nop			;a793
	nop			;a794
	nop			;a795
	nop			;a796
	nop			;a797
	nop			;a798
	nop			;a799
	nop			;a79a
	nop			;a79b
	nop			;a79c
	nop			;a79d
	nop			;a79e
	nop			;a79f
	nop			;a7a0
	nop			;a7a1
	nop			;a7a2
	nop			;a7a3
	nop			;a7a4
	nop			;a7a5
	nop			;a7a6
	nop			;a7a7
	nop			;a7a8
	nop			;a7a9
	nop			;a7aa
	nop			;a7ab
	nop			;a7ac
	nop			;a7ad
	nop			;a7ae
	nop			;a7af
	nop			;a7b0
	nop			;a7b1
	nop			;a7b2
	nop			;a7b3
	nop			;a7b4
	nop			;a7b5
	nop			;a7b6
	nop			;a7b7
	nop			;a7b8
	nop			;a7b9
	nop			;a7ba
	nop			;a7bb
	nop			;a7bc
	nop			;a7bd
	nop			;a7be
	nop			;a7bf
	nop			;a7c0
	nop			;a7c1
	nop			;a7c2
	nop			;a7c3
	nop			;a7c4
	nop			;a7c5
	nop			;a7c6
	nop			;a7c7
	nop			;a7c8
	nop			;a7c9
	nop			;a7ca
	nop			;a7cb
	nop			;a7cc
	nop			;a7cd
	nop			;a7ce
	nop			;a7cf
	nop			;a7d0
	nop			;a7d1
	nop			;a7d2
	nop			;a7d3
	nop			;a7d4
	nop			;a7d5
	nop			;a7d6
	nop			;a7d7
	nop			;a7d8
	nop			;a7d9
	nop			;a7da
	nop			;a7db
	nop			;a7dc
	nop			;a7dd
	nop			;a7de
	nop			;a7df
	nop			;a7e0
	nop			;a7e1
	nop			;a7e2
	nop			;a7e3
	nop			;a7e4
	nop			;a7e5
	nop			;a7e6
	nop			;a7e7
	nop			;a7e8
	nop			;a7e9
	nop			;a7ea
	nop			;a7eb
	nop			;a7ec
	nop			;a7ed
	nop			;a7ee
	nop			;a7ef
	nop			;a7f0
	nop			;a7f1
	nop			;a7f2
	nop			;a7f3
	nop			;a7f4
	nop			;a7f5
	nop			;a7f6
	nop			;a7f7
	nop			;a7f8
	nop			;a7f9
	nop			;a7fa
	nop			;a7fb
	nop			;a7fc
	nop			;a7fd
	nop			;a7fe
	nop			;a7ff
	nop			;a800
	nop			;a801
	nop			;a802
	nop			;a803
	nop			;a804
	nop			;a805
	nop			;a806
	nop			;a807
	nop			;a808
	nop			;a809
	nop			;a80a
	nop			;a80b
	nop			;a80c
	nop			;a80d
	nop			;a80e
	nop			;a80f
	nop			;a810
	nop			;a811
	nop			;a812
	nop			;a813
	nop			;a814
	nop			;a815
	nop			;a816
	nop			;a817
	nop			;a818
	nop			;a819
	nop			;a81a
	nop			;a81b
	nop			;a81c
	nop			;a81d
	nop			;a81e
	nop			;a81f
	nop			;a820
	nop			;a821
	nop			;a822
	nop			;a823
	nop			;a824
	nop			;a825
	nop			;a826
	nop			;a827
	nop			;a828
	nop			;a829
	nop			;a82a
	nop			;a82b
	nop			;a82c
	nop			;a82d
	nop			;a82e
	nop			;a82f
	nop			;a830
	nop			;a831
	nop			;a832
	nop			;a833
	nop			;a834
	nop			;a835
	nop			;a836
	nop			;a837
	nop			;a838
	nop			;a839
	nop			;a83a
	nop			;a83b
	nop			;a83c
	nop			;a83d
	nop			;a83e
	nop			;a83f
	nop			;a840
	nop			;a841
	nop			;a842
	nop			;a843
	nop			;a844
	nop			;a845
	nop			;a846
	nop			;a847
	nop			;a848
	nop			;a849
	nop			;a84a
	nop			;a84b
	nop			;a84c
	nop			;a84d
	nop			;a84e
	nop			;a84f
	nop			;a850
	nop			;a851
	nop			;a852
	nop			;a853
	nop			;a854
	nop			;a855
	nop			;a856
	nop			;a857
	nop			;a858
	nop			;a859
	nop			;a85a
	nop			;a85b
	nop			;a85c
	nop			;a85d
	nop			;a85e
	nop			;a85f
	nop			;a860
	nop			;a861
	nop			;a862
	nop			;a863
	nop			;a864
	nop			;a865
	nop			;a866
	nop			;a867
	nop			;a868
	nop			;a869
	nop			;a86a
	nop			;a86b
	nop			;a86c
	nop			;a86d
	nop			;a86e
	nop			;a86f
	nop			;a870
	nop			;a871
	nop			;a872
	nop			;a873
	nop			;a874
	nop			;a875
	nop			;a876
	nop			;a877
	nop			;a878
	nop			;a879
	nop			;a87a
	nop			;a87b
	nop			;a87c
	nop			;a87d
	nop			;a87e
	nop			;a87f
	nop			;a880
	nop			;a881
	nop			;a882
	nop			;a883
	nop			;a884
	nop			;a885
	nop			;a886
	nop			;a887
	nop			;a888
	nop			;a889
	nop			;a88a
	nop			;a88b
	nop			;a88c
	nop			;a88d
	nop			;a88e
	nop			;a88f
	nop			;a890
	nop			;a891
	nop			;a892
	nop			;a893
	nop			;a894
	nop			;a895
	nop			;a896
	nop			;a897
	nop			;a898
	nop			;a899
	nop			;a89a
	nop			;a89b
	nop			;a89c
	nop			;a89d
	nop			;a89e
	nop			;a89f
	nop			;a8a0
	nop			;a8a1
	nop			;a8a2
	nop			;a8a3
	nop			;a8a4
	nop			;a8a5
	nop			;a8a6
	nop			;a8a7
	nop			;a8a8
	nop			;a8a9
	nop			;a8aa
	nop			;a8ab
	nop			;a8ac
	nop			;a8ad
	nop			;a8ae
	nop			;a8af
	nop			;a8b0
	nop			;a8b1
	nop			;a8b2
	nop			;a8b3
	nop			;a8b4
	nop			;a8b5
	nop			;a8b6
	nop			;a8b7
	nop			;a8b8
	nop			;a8b9
	nop			;a8ba
	nop			;a8bb
	nop			;a8bc
	nop			;a8bd
	nop			;a8be
	nop			;a8bf
	nop			;a8c0
	nop			;a8c1
	nop			;a8c2
	nop			;a8c3
	nop			;a8c4
	nop			;a8c5
	nop			;a8c6
	nop			;a8c7
	nop			;a8c8
	nop			;a8c9
	nop			;a8ca
	nop			;a8cb
	nop			;a8cc
	nop			;a8cd
	nop			;a8ce
	nop			;a8cf
	nop			;a8d0
	nop			;a8d1
	nop			;a8d2
	nop			;a8d3
	nop			;a8d4
	nop			;a8d5
	nop			;a8d6
	nop			;a8d7
	nop			;a8d8
	nop			;a8d9
	nop			;a8da
	nop			;a8db
	nop			;a8dc
	nop			;a8dd
	nop			;a8de
	nop			;a8df
	nop			;a8e0
	nop			;a8e1
	nop			;a8e2
	nop			;a8e3
	nop			;a8e4
	nop			;a8e5
	nop			;a8e6
	nop			;a8e7
	nop			;a8e8
	nop			;a8e9
	nop			;a8ea
	nop			;a8eb
	nop			;a8ec
	nop			;a8ed
	nop			;a8ee
	nop			;a8ef
	nop			;a8f0
	nop			;a8f1
	nop			;a8f2
	nop			;a8f3
	nop			;a8f4
	nop			;a8f5
	nop			;a8f6
	nop			;a8f7
	nop			;a8f8
	nop			;a8f9
	nop			;a8fa
	nop			;a8fb
	nop			;a8fc
	nop			;a8fd
	nop			;a8fe
	nop			;a8ff
	nop			;a900
	nop			;a901
	nop			;a902
	nop			;a903
	nop			;a904
	nop			;a905
	nop			;a906
	nop			;a907
	nop			;a908
	nop			;a909
	nop			;a90a
	nop			;a90b
	nop			;a90c
	nop			;a90d
	nop			;a90e
	nop			;a90f
	nop			;a910
	nop			;a911
	nop			;a912
	nop			;a913
	nop			;a914
	nop			;a915
	nop			;a916
	nop			;a917
	nop			;a918
	nop			;a919
	nop			;a91a
	nop			;a91b
	nop			;a91c
	nop			;a91d
	nop			;a91e
	nop			;a91f
	nop			;a920
	nop			;a921
	nop			;a922
	nop			;a923
	nop			;a924
	nop			;a925
	nop			;a926
	nop			;a927
	nop			;a928
	nop			;a929
	nop			;a92a
	nop			;a92b
	nop			;a92c
	nop			;a92d
	nop			;a92e
	nop			;a92f
	nop			;a930
	nop			;a931
	nop			;a932
	nop			;a933
	nop			;a934
	nop			;a935
	nop			;a936
	nop			;a937
	nop			;a938
	nop			;a939
	nop			;a93a
	nop			;a93b
	nop			;a93c
	nop			;a93d
	nop			;a93e
	nop			;a93f
	nop			;a940
	nop			;a941
	nop			;a942
	nop			;a943
	nop			;a944
	nop			;a945
	nop			;a946
	nop			;a947
	nop			;a948
	nop			;a949
	nop			;a94a
	nop			;a94b
	nop			;a94c
	nop			;a94d
	nop			;a94e
	nop			;a94f
	nop			;a950
	nop			;a951
	nop			;a952
	nop			;a953
	nop			;a954
	nop			;a955
	nop			;a956
	nop			;a957
	nop			;a958
	nop			;a959
	nop			;a95a
	nop			;a95b
	nop			;a95c
	nop			;a95d
	nop			;a95e
	nop			;a95f
	nop			;a960
	nop			;a961
	nop			;a962
	nop			;a963
	nop			;a964
	nop			;a965
	nop			;a966
	nop			;a967
	nop			;a968
	nop			;a969
	nop			;a96a
	nop			;a96b
	nop			;a96c
	nop			;a96d
	nop			;a96e
	nop			;a96f
	nop			;a970
	nop			;a971
	nop			;a972
	nop			;a973
	nop			;a974
	nop			;a975
	nop			;a976
	nop			;a977
	nop			;a978
	nop			;a979
	nop			;a97a
	nop			;a97b
	nop			;a97c
	nop			;a97d
	nop			;a97e
	nop			;a97f
	nop			;a980
	nop			;a981
	nop			;a982
	nop			;a983
	nop			;a984
	nop			;a985
	nop			;a986
	nop			;a987
	nop			;a988
	nop			;a989
	nop			;a98a
	nop			;a98b
	nop			;a98c
	nop			;a98d
	nop			;a98e
	nop			;a98f
	nop			;a990
	nop			;a991
	nop			;a992
	nop			;a993
	nop			;a994
	nop			;a995
	nop			;a996
	nop			;a997
	nop			;a998
	nop			;a999
	nop			;a99a
	nop			;a99b
	nop			;a99c
	nop			;a99d
	nop			;a99e
	nop			;a99f
	nop			;a9a0
	nop			;a9a1
	nop			;a9a2
	nop			;a9a3
	nop			;a9a4
	nop			;a9a5
	nop			;a9a6
	nop			;a9a7
	nop			;a9a8
	nop			;a9a9
	nop			;a9aa
	nop			;a9ab
	nop			;a9ac
	nop			;a9ad
	nop			;a9ae
	nop			;a9af
	nop			;a9b0
	nop			;a9b1
	nop			;a9b2
	nop			;a9b3
	nop			;a9b4
	nop			;a9b5
	nop			;a9b6
	nop			;a9b7
	nop			;a9b8
	nop			;a9b9
	nop			;a9ba
	nop			;a9bb
	nop			;a9bc
	nop			;a9bd
	nop			;a9be
	nop			;a9bf
	nop			;a9c0
	nop			;a9c1
	nop			;a9c2
	nop			;a9c3
	nop			;a9c4
	nop			;a9c5
	nop			;a9c6
	nop			;a9c7
	nop			;a9c8
	nop			;a9c9
	nop			;a9ca
	nop			;a9cb
	nop			;a9cc
	nop			;a9cd
	nop			;a9ce
	nop			;a9cf
	nop			;a9d0
	nop			;a9d1
	nop			;a9d2
	nop			;a9d3
	nop			;a9d4
	nop			;a9d5
	nop			;a9d6
	nop			;a9d7
	nop			;a9d8
	nop			;a9d9
	nop			;a9da
	nop			;a9db
	nop			;a9dc
	nop			;a9dd
	nop			;a9de
	nop			;a9df
	nop			;a9e0
	nop			;a9e1
	nop			;a9e2
	nop			;a9e3
	nop			;a9e4
	nop			;a9e5
	nop			;a9e6
	nop			;a9e7
	nop			;a9e8
	nop			;a9e9
	nop			;a9ea
	nop			;a9eb
	nop			;a9ec
	nop			;a9ed
	nop			;a9ee
	nop			;a9ef
	nop			;a9f0
	nop			;a9f1
	nop			;a9f2
	nop			;a9f3
	nop			;a9f4
	nop			;a9f5
	nop			;a9f6
	nop			;a9f7
	nop			;a9f8
	nop			;a9f9
	nop			;a9fa
	nop			;a9fb
	nop			;a9fc
	nop			;a9fd
	nop			;a9fe
	nop			;a9ff
	nop			;aa00
	nop			;aa01
	nop			;aa02
	nop			;aa03
	nop			;aa04
	nop			;aa05
	nop			;aa06
	nop			;aa07
	nop			;aa08
	nop			;aa09
	nop			;aa0a
	nop			;aa0b
	nop			;aa0c
	nop			;aa0d
	nop			;aa0e
	nop			;aa0f
	nop			;aa10
	nop			;aa11
	nop			;aa12
	nop			;aa13
	nop			;aa14
	nop			;aa15
	nop			;aa16
	nop			;aa17
	nop			;aa18
	nop			;aa19
	nop			;aa1a
	nop			;aa1b
	nop			;aa1c
	nop			;aa1d
	nop			;aa1e
	nop			;aa1f
	nop			;aa20
	nop			;aa21
	nop			;aa22
	nop			;aa23
	nop			;aa24
	nop			;aa25
	nop			;aa26
	nop			;aa27
	nop			;aa28
	nop			;aa29
	nop			;aa2a
	nop			;aa2b
	nop			;aa2c
	nop			;aa2d
	nop			;aa2e
	nop			;aa2f
	nop			;aa30
	nop			;aa31
	nop			;aa32
	nop			;aa33
	nop			;aa34
	nop			;aa35
	nop			;aa36
	nop			;aa37
	nop			;aa38
	nop			;aa39
	nop			;aa3a
	nop			;aa3b
	nop			;aa3c
	nop			;aa3d
	nop			;aa3e
	nop			;aa3f
	nop			;aa40
	nop			;aa41
	nop			;aa42
	nop			;aa43
	nop			;aa44
	nop			;aa45
	nop			;aa46
	nop			;aa47
	nop			;aa48
	nop			;aa49
	nop			;aa4a
	nop			;aa4b
	nop			;aa4c
	nop			;aa4d
	nop			;aa4e
	nop			;aa4f
	nop			;aa50
	nop			;aa51
	nop			;aa52
	nop			;aa53
	nop			;aa54
	nop			;aa55
	nop			;aa56
	nop			;aa57
	nop			;aa58
	nop			;aa59
	nop			;aa5a
	nop			;aa5b
	nop			;aa5c
	nop			;aa5d
	nop			;aa5e
	nop			;aa5f
	nop			;aa60
	nop			;aa61
	nop			;aa62
	nop			;aa63
	nop			;aa64
	nop			;aa65
	nop			;aa66
	nop			;aa67
	nop			;aa68
	nop			;aa69
	nop			;aa6a
	nop			;aa6b
	nop			;aa6c
	nop			;aa6d
	nop			;aa6e
	nop			;aa6f
	nop			;aa70
	nop			;aa71
	nop			;aa72
	nop			;aa73
	nop			;aa74
	nop			;aa75
	nop			;aa76
	nop			;aa77
	nop			;aa78
	nop			;aa79
	nop			;aa7a
	nop			;aa7b
	nop			;aa7c
	nop			;aa7d
	nop			;aa7e
	nop			;aa7f
	nop			;aa80
	nop			;aa81
	nop			;aa82
	nop			;aa83
	nop			;aa84
	nop			;aa85
	nop			;aa86
	nop			;aa87
	nop			;aa88
	nop			;aa89
	nop			;aa8a
	nop			;aa8b
	nop			;aa8c
	nop			;aa8d
	nop			;aa8e
	nop			;aa8f
	nop			;aa90
	nop			;aa91
	nop			;aa92
	nop			;aa93
	nop			;aa94
	nop			;aa95
	nop			;aa96
	nop			;aa97
	nop			;aa98
	nop			;aa99
	nop			;aa9a
	nop			;aa9b
	nop			;aa9c
	nop			;aa9d
	nop			;aa9e
	nop			;aa9f
	nop			;aaa0
	nop			;aaa1
	nop			;aaa2
	nop			;aaa3
	nop			;aaa4
	nop			;aaa5
	nop			;aaa6
	nop			;aaa7
	nop			;aaa8
	nop			;aaa9
	nop			;aaaa
	nop			;aaab
	nop			;aaac
	nop			;aaad
	nop			;aaae
	nop			;aaaf
	nop			;aab0
	nop			;aab1
	nop			;aab2
	nop			;aab3
	nop			;aab4
	nop			;aab5
	nop			;aab6
	nop			;aab7
	nop			;aab8
	nop			;aab9
	nop			;aaba
	nop			;aabb
	nop			;aabc
	nop			;aabd
	nop			;aabe
	nop			;aabf
	nop			;aac0
	nop			;aac1
	nop			;aac2
	nop			;aac3
	nop			;aac4
	nop			;aac5
	nop			;aac6
	nop			;aac7
	nop			;aac8
	nop			;aac9
	nop			;aaca
	nop			;aacb
	nop			;aacc
	nop			;aacd
	nop			;aace
	nop			;aacf
	nop			;aad0
	nop			;aad1
	nop			;aad2
	nop			;aad3
	nop			;aad4
	nop			;aad5
	nop			;aad6
	nop			;aad7
	nop			;aad8
	nop			;aad9
	nop			;aada
	nop			;aadb
	nop			;aadc
	nop			;aadd
	nop			;aade
	nop			;aadf
	nop			;aae0
	nop			;aae1
	nop			;aae2
	nop			;aae3
	nop			;aae4
	nop			;aae5
	nop			;aae6
	nop			;aae7
	nop			;aae8
	nop			;aae9
	nop			;aaea
	nop			;aaeb
	nop			;aaec
	nop			;aaed
	nop			;aaee
	nop			;aaef
	nop			;aaf0
	nop			;aaf1
	nop			;aaf2
	nop			;aaf3
	nop			;aaf4
	nop			;aaf5
	nop			;aaf6
	nop			;aaf7
	nop			;aaf8
	nop			;aaf9
	nop			;aafa
	nop			;aafb
	nop			;aafc
	nop			;aafd
	nop			;aafe
	nop			;aaff
	nop			;ab00
	nop			;ab01
	nop			;ab02
	nop			;ab03
	nop			;ab04
	nop			;ab05
	nop			;ab06
	nop			;ab07
	nop			;ab08
	nop			;ab09
	nop			;ab0a
	nop			;ab0b
	nop			;ab0c
	nop			;ab0d
	nop			;ab0e
	nop			;ab0f
	nop			;ab10
	nop			;ab11
	nop			;ab12
	nop			;ab13
	nop			;ab14
	nop			;ab15
	nop			;ab16
	nop			;ab17
	nop			;ab18
	nop			;ab19
	nop			;ab1a
	nop			;ab1b
	nop			;ab1c
	nop			;ab1d
	nop			;ab1e
	nop			;ab1f
	nop			;ab20
	nop			;ab21
	nop			;ab22
	nop			;ab23
	nop			;ab24
	nop			;ab25
	nop			;ab26
	nop			;ab27
	nop			;ab28
	nop			;ab29
	nop			;ab2a
	nop			;ab2b
	nop			;ab2c
	nop			;ab2d
	nop			;ab2e
	nop			;ab2f
	nop			;ab30
	nop			;ab31
	nop			;ab32
	nop			;ab33
	nop			;ab34
	nop			;ab35
	nop			;ab36
	nop			;ab37
	nop			;ab38
	nop			;ab39
	nop			;ab3a
	nop			;ab3b
	nop			;ab3c
	nop			;ab3d
	nop			;ab3e
	nop			;ab3f
	nop			;ab40
	nop			;ab41
	nop			;ab42
	nop			;ab43
	nop			;ab44
	nop			;ab45
	nop			;ab46
	nop			;ab47
	nop			;ab48
	nop			;ab49
	nop			;ab4a
	nop			;ab4b
	nop			;ab4c
	nop			;ab4d
	nop			;ab4e
	nop			;ab4f
	nop			;ab50
	nop			;ab51
	nop			;ab52
	nop			;ab53
	nop			;ab54
	nop			;ab55
	nop			;ab56
	nop			;ab57
	nop			;ab58
	nop			;ab59
	nop			;ab5a
	nop			;ab5b
	nop			;ab5c
	nop			;ab5d
	nop			;ab5e
	nop			;ab5f
	nop			;ab60
	nop			;ab61
	nop			;ab62
	nop			;ab63
	nop			;ab64
	nop			;ab65
	nop			;ab66
	nop			;ab67
	nop			;ab68
	nop			;ab69
	nop			;ab6a
	nop			;ab6b
	nop			;ab6c
	nop			;ab6d
	nop			;ab6e
	nop			;ab6f
	nop			;ab70
	nop			;ab71
	nop			;ab72
	nop			;ab73
	nop			;ab74
	nop			;ab75
	nop			;ab76
	nop			;ab77
	nop			;ab78
	nop			;ab79
	nop			;ab7a
	nop			;ab7b
	nop			;ab7c
	nop			;ab7d
	nop			;ab7e
	nop			;ab7f
	nop			;ab80
	nop			;ab81
	nop			;ab82
	nop			;ab83
	nop			;ab84
	nop			;ab85
	nop			;ab86
	nop			;ab87
	nop			;ab88
	nop			;ab89
	nop			;ab8a
	nop			;ab8b
	nop			;ab8c
	nop			;ab8d
	nop			;ab8e
	nop			;ab8f
	nop			;ab90
	nop			;ab91
	nop			;ab92
	nop			;ab93
	nop			;ab94
	nop			;ab95
	nop			;ab96
	nop			;ab97
	nop			;ab98
	nop			;ab99
	nop			;ab9a
	nop			;ab9b
	nop			;ab9c
	nop			;ab9d
	nop			;ab9e
	nop			;ab9f
	nop			;aba0
	nop			;aba1
	nop			;aba2
	nop			;aba3
	nop			;aba4
	nop			;aba5
	nop			;aba6
	nop			;aba7
	nop			;aba8
	nop			;aba9
	nop			;abaa
	nop			;abab
	nop			;abac
	nop			;abad
	nop			;abae
	nop			;abaf
	nop			;abb0
	nop			;abb1
	nop			;abb2
	nop			;abb3
	nop			;abb4
	nop			;abb5
	nop			;abb6
	nop			;abb7
	nop			;abb8
	nop			;abb9
	nop			;abba
	nop			;abbb
	nop			;abbc
	nop			;abbd
	nop			;abbe
	nop			;abbf
	nop			;abc0
	nop			;abc1
	nop			;abc2
	nop			;abc3
	nop			;abc4
	nop			;abc5
	nop			;abc6
	nop			;abc7
	nop			;abc8
	nop			;abc9
	nop			;abca
	nop			;abcb
	nop			;abcc
	nop			;abcd
	nop			;abce
	nop			;abcf
	nop			;abd0
	nop			;abd1
	nop			;abd2
	nop			;abd3
	nop			;abd4
	nop			;abd5
	nop			;abd6
	nop			;abd7
	nop			;abd8
	nop			;abd9
	nop			;abda
	nop			;abdb
	nop			;abdc
	nop			;abdd
	nop			;abde
	nop			;abdf
	nop			;abe0
	nop			;abe1
	nop			;abe2
	nop			;abe3
	nop			;abe4
	nop			;abe5
	nop			;abe6
	nop			;abe7
	nop			;abe8
	nop			;abe9
	nop			;abea
	nop			;abeb
	nop			;abec
	nop			;abed
	nop			;abee
	nop			;abef
	nop			;abf0
	nop			;abf1
	nop			;abf2
	nop			;abf3
	nop			;abf4
	nop			;abf5
	nop			;abf6
	nop			;abf7
	nop			;abf8
	nop			;abf9
	nop			;abfa
	nop			;abfb
	nop			;abfc
	nop			;abfd
	nop			;abfe
	nop			;abff
	nop			;ac00
	nop			;ac01
	nop			;ac02
	nop			;ac03
	nop			;ac04
	nop			;ac05
	nop			;ac06
	nop			;ac07
	nop			;ac08
	nop			;ac09
	nop			;ac0a
	nop			;ac0b
	nop			;ac0c
	nop			;ac0d
	nop			;ac0e
	nop			;ac0f
	nop			;ac10
	nop			;ac11
	nop			;ac12
	nop			;ac13
	nop			;ac14
	nop			;ac15
	nop			;ac16
	nop			;ac17
	nop			;ac18
	nop			;ac19
	nop			;ac1a
	nop			;ac1b
	nop			;ac1c
	nop			;ac1d
	nop			;ac1e
	nop			;ac1f
	nop			;ac20
	nop			;ac21
	nop			;ac22
	nop			;ac23
	nop			;ac24
	nop			;ac25
	nop			;ac26
	nop			;ac27
	nop			;ac28
	nop			;ac29
	nop			;ac2a
	nop			;ac2b
	nop			;ac2c
	nop			;ac2d
	nop			;ac2e
	nop			;ac2f
	nop			;ac30
	nop			;ac31
	nop			;ac32
	nop			;ac33
	nop			;ac34
	nop			;ac35
	nop			;ac36
	nop			;ac37
	nop			;ac38
	nop			;ac39
	nop			;ac3a
	nop			;ac3b
	nop			;ac3c
	nop			;ac3d
	nop			;ac3e
	nop			;ac3f
	nop			;ac40
	nop			;ac41
	nop			;ac42
	nop			;ac43
	nop			;ac44
	nop			;ac45
	nop			;ac46
	nop			;ac47
	nop			;ac48
	nop			;ac49
	nop			;ac4a
	nop			;ac4b
	nop			;ac4c
	nop			;ac4d
	nop			;ac4e
	nop			;ac4f
	nop			;ac50
	nop			;ac51
	nop			;ac52
	nop			;ac53
	nop			;ac54
	nop			;ac55
	nop			;ac56
	nop			;ac57
	nop			;ac58
	nop			;ac59
	nop			;ac5a
	nop			;ac5b
	nop			;ac5c
	nop			;ac5d
	nop			;ac5e
	nop			;ac5f
	nop			;ac60
	nop			;ac61
	nop			;ac62
	nop			;ac63
	nop			;ac64
	nop			;ac65
	nop			;ac66
	nop			;ac67
	nop			;ac68
	nop			;ac69
	nop			;ac6a
	nop			;ac6b
	nop			;ac6c
	nop			;ac6d
	nop			;ac6e
	nop			;ac6f
	nop			;ac70
	nop			;ac71
	nop			;ac72
	nop			;ac73
	nop			;ac74
	nop			;ac75
	nop			;ac76
	nop			;ac77
	nop			;ac78
	nop			;ac79
	nop			;ac7a
	nop			;ac7b
	nop			;ac7c
	nop			;ac7d
	nop			;ac7e
	nop			;ac7f
	nop			;ac80
	nop			;ac81
	nop			;ac82
	nop			;ac83
	nop			;ac84
	nop			;ac85
	nop			;ac86
	nop			;ac87
	nop			;ac88
	nop			;ac89
	nop			;ac8a
	nop			;ac8b
	nop			;ac8c
	nop			;ac8d
	nop			;ac8e
	nop			;ac8f
	nop			;ac90
	nop			;ac91
	nop			;ac92
	nop			;ac93
	nop			;ac94
	nop			;ac95
	nop			;ac96
	nop			;ac97
	nop			;ac98
	nop			;ac99
	nop			;ac9a
	nop			;ac9b
	nop			;ac9c
	nop			;ac9d
	nop			;ac9e
	nop			;ac9f
	nop			;aca0
	nop			;aca1
	nop			;aca2
	nop			;aca3
	nop			;aca4
	nop			;aca5
	nop			;aca6
	nop			;aca7
	nop			;aca8
	nop			;aca9
	nop			;acaa
	nop			;acab
	nop			;acac
	nop			;acad
	nop			;acae
	nop			;acaf
	nop			;acb0
	nop			;acb1
	nop			;acb2
	nop			;acb3
	nop			;acb4
	nop			;acb5
	nop			;acb6
	nop			;acb7
	nop			;acb8
	nop			;acb9
	nop			;acba
	nop			;acbb
	nop			;acbc
	nop			;acbd
	nop			;acbe
	nop			;acbf
	nop			;acc0
	nop			;acc1
	nop			;acc2
	nop			;acc3
	nop			;acc4
	nop			;acc5
	nop			;acc6
	nop			;acc7
	nop			;acc8
	nop			;acc9
	nop			;acca
	nop			;accb
	nop			;accc
	nop			;accd
	nop			;acce
	nop			;accf
	nop			;acd0
	nop			;acd1
	nop			;acd2
	nop			;acd3
	nop			;acd4
	nop			;acd5
	nop			;acd6
	nop			;acd7
	nop			;acd8
	nop			;acd9
	nop			;acda
	nop			;acdb
	nop			;acdc
	nop			;acdd
	nop			;acde
	nop			;acdf
	nop			;ace0
	nop			;ace1
	nop			;ace2
	nop			;ace3
	nop			;ace4
	nop			;ace5
	nop			;ace6
	nop			;ace7
	nop			;ace8
	nop			;ace9
	nop			;acea
	nop			;aceb
	nop			;acec
	nop			;aced
	nop			;acee
	nop			;acef
	nop			;acf0
	nop			;acf1
	nop			;acf2
	nop			;acf3
	nop			;acf4
	nop			;acf5
	nop			;acf6
	nop			;acf7
	nop			;acf8
	nop			;acf9
	nop			;acfa
	nop			;acfb
	nop			;acfc
	nop			;acfd
	nop			;acfe
	nop			;acff
	nop			;ad00
	nop			;ad01
	nop			;ad02
	nop			;ad03
	nop			;ad04
	nop			;ad05
	nop			;ad06
	nop			;ad07
	nop			;ad08
	nop			;ad09
	nop			;ad0a
	nop			;ad0b
	nop			;ad0c
	nop			;ad0d
	nop			;ad0e
	nop			;ad0f
	nop			;ad10
	nop			;ad11
	nop			;ad12
	nop			;ad13
	nop			;ad14
	nop			;ad15
	nop			;ad16
	nop			;ad17
	nop			;ad18
	nop			;ad19
	nop			;ad1a
	nop			;ad1b
	nop			;ad1c
	nop			;ad1d
	nop			;ad1e
	nop			;ad1f
	nop			;ad20
	nop			;ad21
	nop			;ad22
	nop			;ad23
	nop			;ad24
	nop			;ad25
	nop			;ad26
	nop			;ad27
	nop			;ad28
	nop			;ad29
	nop			;ad2a
	nop			;ad2b
	nop			;ad2c
	nop			;ad2d
	nop			;ad2e
	nop			;ad2f
	nop			;ad30
	nop			;ad31
	nop			;ad32
	nop			;ad33
	nop			;ad34
	nop			;ad35
	nop			;ad36
	nop			;ad37
	nop			;ad38
	nop			;ad39
	nop			;ad3a
	nop			;ad3b
	nop			;ad3c
	nop			;ad3d
	nop			;ad3e
	nop			;ad3f
	nop			;ad40
	nop			;ad41
	nop			;ad42
	nop			;ad43
	nop			;ad44
	nop			;ad45
	nop			;ad46
	nop			;ad47
	nop			;ad48
	nop			;ad49
	nop			;ad4a
	nop			;ad4b
	nop			;ad4c
	nop			;ad4d
	nop			;ad4e
	nop			;ad4f
	nop			;ad50
	nop			;ad51
	nop			;ad52
	nop			;ad53
	nop			;ad54
	nop			;ad55
	nop			;ad56
	nop			;ad57
	nop			;ad58
	nop			;ad59
	nop			;ad5a
sub_ad5bh:
	nop			;ad5b
	nop			;ad5c
	nop			;ad5d
	nop			;ad5e
	nop			;ad5f
	nop			;ad60
	nop			;ad61
	nop			;ad62
	nop			;ad63
	nop			;ad64
	nop			;ad65
	nop			;ad66
	nop			;ad67
	nop			;ad68
	nop			;ad69
	nop			;ad6a
	nop			;ad6b
	nop			;ad6c
	nop			;ad6d
	nop			;ad6e
	nop			;ad6f
	nop			;ad70
	nop			;ad71
	nop			;ad72
	nop			;ad73
	nop			;ad74
	nop			;ad75
	nop			;ad76
	nop			;ad77
	nop			;ad78
	nop			;ad79
	nop			;ad7a
	nop			;ad7b
	nop			;ad7c
	nop			;ad7d
	nop			;ad7e
	nop			;ad7f
	nop			;ad80
	nop			;ad81
	nop			;ad82
	nop			;ad83
	nop			;ad84
	nop			;ad85
	nop			;ad86
	nop			;ad87
	nop			;ad88
	nop			;ad89
	nop			;ad8a
	nop			;ad8b
	nop			;ad8c
	nop			;ad8d
	nop			;ad8e
	nop			;ad8f
	nop			;ad90
	nop			;ad91
	nop			;ad92
	nop			;ad93
	nop			;ad94
	nop			;ad95
	nop			;ad96
	nop			;ad97
	nop			;ad98
	nop			;ad99
	nop			;ad9a
	nop			;ad9b
	nop			;ad9c
	nop			;ad9d
	nop			;ad9e
	nop			;ad9f
	nop			;ada0
	nop			;ada1
	nop			;ada2
	nop			;ada3
	nop			;ada4
	nop			;ada5
	nop			;ada6
	nop			;ada7
	nop			;ada8
	nop			;ada9
	nop			;adaa
	nop			;adab
	nop			;adac
	nop			;adad
	nop			;adae
	nop			;adaf
	nop			;adb0
	nop			;adb1
	nop			;adb2
	nop			;adb3
	nop			;adb4
	nop			;adb5
	nop			;adb6
	nop			;adb7
	nop			;adb8
	nop			;adb9
	nop			;adba
	nop			;adbb
	nop			;adbc
	nop			;adbd
	nop			;adbe
	nop			;adbf
	nop			;adc0
	nop			;adc1
	nop			;adc2
	nop			;adc3
	nop			;adc4
	nop			;adc5
	nop			;adc6
	nop			;adc7
	nop			;adc8
	nop			;adc9
	nop			;adca
	nop			;adcb
	nop			;adcc
	nop			;adcd
	nop			;adce
	nop			;adcf
	nop			;add0
	nop			;add1
	nop			;add2
	nop			;add3
	nop			;add4
	nop			;add5
	nop			;add6
	nop			;add7
	nop			;add8
	nop			;add9
	nop			;adda
	nop			;addb
	nop			;addc
	nop			;addd
	nop			;adde
	nop			;addf
	nop			;ade0
	nop			;ade1
	nop			;ade2
	nop			;ade3
	nop			;ade4
	nop			;ade5
	nop			;ade6
	nop			;ade7
	nop			;ade8
	nop			;ade9
	nop			;adea
	nop			;adeb
	nop			;adec
	nop			;aded
	nop			;adee
	nop			;adef
	nop			;adf0
	nop			;adf1
	nop			;adf2
	nop			;adf3
	nop			;adf4
	nop			;adf5
	nop			;adf6
	nop			;adf7
	nop			;adf8
	nop			;adf9
	nop			;adfa
	nop			;adfb
	nop			;adfc
	nop			;adfd
	nop			;adfe
	nop			;adff
	nop			;ae00
	nop			;ae01
	nop			;ae02
	nop			;ae03
	nop			;ae04
	nop			;ae05
	nop			;ae06
	nop			;ae07
	nop			;ae08
	nop			;ae09
	nop			;ae0a
	nop			;ae0b
	nop			;ae0c
	nop			;ae0d
	nop			;ae0e
	nop			;ae0f
	nop			;ae10
	nop			;ae11
	nop			;ae12
	nop			;ae13
	nop			;ae14
	nop			;ae15
	nop			;ae16
	nop			;ae17
	nop			;ae18
	nop			;ae19
	nop			;ae1a
	nop			;ae1b
	nop			;ae1c
	nop			;ae1d
	nop			;ae1e
	nop			;ae1f
	nop			;ae20
	nop			;ae21
	nop			;ae22
	nop			;ae23
	nop			;ae24
	nop			;ae25
	nop			;ae26
	nop			;ae27
	nop			;ae28
	nop			;ae29
	nop			;ae2a
	nop			;ae2b
	nop			;ae2c
	nop			;ae2d
	nop			;ae2e
	nop			;ae2f
	nop			;ae30
	nop			;ae31
	nop			;ae32
	nop			;ae33
	nop			;ae34
	nop			;ae35
	nop			;ae36
	nop			;ae37
	nop			;ae38
	nop			;ae39
	nop			;ae3a
	nop			;ae3b
	nop			;ae3c
	nop			;ae3d
	nop			;ae3e
	nop			;ae3f
	nop			;ae40
	nop			;ae41
	nop			;ae42
	nop			;ae43
	nop			;ae44
	nop			;ae45
	nop			;ae46
	nop			;ae47
	nop			;ae48
	nop			;ae49
	nop			;ae4a
	nop			;ae4b
	nop			;ae4c
	nop			;ae4d
	nop			;ae4e
	nop			;ae4f
	nop			;ae50
	nop			;ae51
	nop			;ae52
	nop			;ae53
	nop			;ae54
	nop			;ae55
	nop			;ae56
	nop			;ae57
	nop			;ae58
	nop			;ae59
	nop			;ae5a
	nop			;ae5b
	nop			;ae5c
	nop			;ae5d
	nop			;ae5e
	nop			;ae5f
	nop			;ae60
	nop			;ae61
	nop			;ae62
	nop			;ae63
	nop			;ae64
	nop			;ae65
	nop			;ae66
	nop			;ae67
	nop			;ae68
	nop			;ae69
	nop			;ae6a
	nop			;ae6b
	nop			;ae6c
	nop			;ae6d
	nop			;ae6e
	nop			;ae6f
	nop			;ae70
	nop			;ae71
	nop			;ae72
	nop			;ae73
	nop			;ae74
	nop			;ae75
	nop			;ae76
	nop			;ae77
	nop			;ae78
	nop			;ae79
	nop			;ae7a
	nop			;ae7b
	nop			;ae7c
	nop			;ae7d
	nop			;ae7e
	nop			;ae7f
	nop			;ae80
	nop			;ae81
	nop			;ae82
	nop			;ae83
	nop			;ae84
	nop			;ae85
	nop			;ae86
	nop			;ae87
	nop			;ae88
	nop			;ae89
	nop			;ae8a
	nop			;ae8b
	nop			;ae8c
	nop			;ae8d
	nop			;ae8e
	nop			;ae8f
	nop			;ae90
	nop			;ae91
	nop			;ae92
	nop			;ae93
	nop			;ae94
	nop			;ae95
	nop			;ae96
	nop			;ae97
	nop			;ae98
	nop			;ae99
	nop			;ae9a
	nop			;ae9b
	nop			;ae9c
	nop			;ae9d
	nop			;ae9e
	nop			;ae9f
	nop			;aea0
	nop			;aea1
	nop			;aea2
	nop			;aea3
	nop			;aea4
	nop			;aea5
	nop			;aea6
	nop			;aea7
	nop			;aea8
	nop			;aea9
	nop			;aeaa
	nop			;aeab
	nop			;aeac
	nop			;aead
	nop			;aeae
	nop			;aeaf
	nop			;aeb0
	nop			;aeb1
	nop			;aeb2
	nop			;aeb3
	nop			;aeb4
	nop			;aeb5
	nop			;aeb6
	nop			;aeb7
	nop			;aeb8
	nop			;aeb9
	nop			;aeba
	nop			;aebb
	nop			;aebc
	nop			;aebd
	nop			;aebe
	nop			;aebf
	nop			;aec0
	nop			;aec1
	nop			;aec2
	nop			;aec3
	nop			;aec4
	nop			;aec5
	nop			;aec6
	nop			;aec7
	nop			;aec8
	nop			;aec9
	nop			;aeca
	nop			;aecb
	nop			;aecc
	nop			;aecd
	nop			;aece
	nop			;aecf
	nop			;aed0
	nop			;aed1
	nop			;aed2
	nop			;aed3
	nop			;aed4
	nop			;aed5
	nop			;aed6
	nop			;aed7
	nop			;aed8
	nop			;aed9
	nop			;aeda
	nop			;aedb
	nop			;aedc
	nop			;aedd
	nop			;aede
	nop			;aedf
	nop			;aee0
	nop			;aee1
	nop			;aee2
	nop			;aee3
	nop			;aee4
	nop			;aee5
	nop			;aee6
	nop			;aee7
	nop			;aee8
	nop			;aee9
	nop			;aeea
	nop			;aeeb
	nop			;aeec
	nop			;aeed
	nop			;aeee
	nop			;aeef
	nop			;aef0
	nop			;aef1
	nop			;aef2
	nop			;aef3
	nop			;aef4
	nop			;aef5
	nop			;aef6
	nop			;aef7
	nop			;aef8
	nop			;aef9
	nop			;aefa
	nop			;aefb
	nop			;aefc
	nop			;aefd
	nop			;aefe
	nop			;aeff
	nop			;af00
	nop			;af01
	nop			;af02
	nop			;af03
	nop			;af04
	nop			;af05
	nop			;af06
	nop			;af07
	nop			;af08
	nop			;af09
	nop			;af0a
	nop			;af0b
	nop			;af0c
	nop			;af0d
	nop			;af0e
	nop			;af0f
	nop			;af10
	nop			;af11
	nop			;af12
	nop			;af13
	nop			;af14
	nop			;af15
	nop			;af16
	nop			;af17
	nop			;af18
	nop			;af19
	nop			;af1a
	nop			;af1b
	nop			;af1c
	nop			;af1d
	nop			;af1e
	nop			;af1f
	nop			;af20
	nop			;af21
	nop			;af22
	nop			;af23
	nop			;af24
	nop			;af25
	nop			;af26
	nop			;af27
	nop			;af28
	nop			;af29
	nop			;af2a
	nop			;af2b
	nop			;af2c
	nop			;af2d
	nop			;af2e
	nop			;af2f
	nop			;af30
	nop			;af31
	nop			;af32
	nop			;af33
	nop			;af34
	nop			;af35
	nop			;af36
	nop			;af37
	nop			;af38
	nop			;af39
	nop			;af3a
	nop			;af3b
	nop			;af3c
	nop			;af3d
	nop			;af3e
	nop			;af3f
	nop			;af40
	nop			;af41
	nop			;af42
	nop			;af43
	nop			;af44
	nop			;af45
	nop			;af46
	nop			;af47
	nop			;af48
	nop			;af49
	nop			;af4a
	nop			;af4b
	nop			;af4c
	nop			;af4d
	nop			;af4e
	nop			;af4f
	nop			;af50
	nop			;af51
	nop			;af52
	nop			;af53
	nop			;af54
	nop			;af55
	nop			;af56
	nop			;af57
	nop			;af58
	nop			;af59
	nop			;af5a
	nop			;af5b
	nop			;af5c
	nop			;af5d
	nop			;af5e
	nop			;af5f
	nop			;af60
	nop			;af61
	nop			;af62
	nop			;af63
	nop			;af64
	nop			;af65
	nop			;af66
	nop			;af67
	nop			;af68
	nop			;af69
	nop			;af6a
	nop			;af6b
	nop			;af6c
	nop			;af6d
	nop			;af6e
	nop			;af6f
	nop			;af70
	nop			;af71
	nop			;af72
	nop			;af73
	nop			;af74
	nop			;af75
	nop			;af76
	nop			;af77
	nop			;af78
	nop			;af79
	nop			;af7a
	nop			;af7b
	nop			;af7c
	nop			;af7d
	nop			;af7e
	nop			;af7f
	nop			;af80
	nop			;af81
	nop			;af82
	nop			;af83
	nop			;af84
	nop			;af85
	nop			;af86
	nop			;af87
	nop			;af88
	nop			;af89
	nop			;af8a
	nop			;af8b
	nop			;af8c
	nop			;af8d
	nop			;af8e
	nop			;af8f
	nop			;af90
	nop			;af91
	nop			;af92
	nop			;af93
	nop			;af94
	nop			;af95
	nop			;af96
	nop			;af97
	nop			;af98
	nop			;af99
	nop			;af9a
	nop			;af9b
	nop			;af9c
	nop			;af9d
	nop			;af9e
	nop			;af9f
	nop			;afa0
	nop			;afa1
	nop			;afa2
	nop			;afa3
	nop			;afa4
	nop			;afa5
	nop			;afa6
	nop			;afa7
	nop			;afa8
	nop			;afa9
	nop			;afaa
	nop			;afab
	nop			;afac
	nop			;afad
	nop			;afae
	nop			;afaf
	nop			;afb0
	nop			;afb1
	nop			;afb2
	nop			;afb3
	nop			;afb4
	nop			;afb5
	nop			;afb6
	nop			;afb7
	nop			;afb8
	nop			;afb9
	nop			;afba
	nop			;afbb
	nop			;afbc
	nop			;afbd
	nop			;afbe
	nop			;afbf
	nop			;afc0
	nop			;afc1
	nop			;afc2
	nop			;afc3
	nop			;afc4
	nop			;afc5
	nop			;afc6
	nop			;afc7
	nop			;afc8
	nop			;afc9
	nop			;afca
	nop			;afcb
	nop			;afcc
	nop			;afcd
	nop			;afce
	nop			;afcf
	nop			;afd0
	nop			;afd1
	nop			;afd2
	nop			;afd3
	nop			;afd4
	nop			;afd5
	nop			;afd6
	nop			;afd7
	nop			;afd8
	nop			;afd9
	nop			;afda
	nop			;afdb
	nop			;afdc
	nop			;afdd
	nop			;afde
	nop			;afdf
	nop			;afe0
	nop			;afe1
	nop			;afe2
	nop			;afe3
	nop			;afe4
	nop			;afe5
	nop			;afe6
	nop			;afe7
	nop			;afe8
	nop			;afe9
	nop			;afea
	nop			;afeb
	nop			;afec
	nop			;afed
	nop			;afee
	nop			;afef
	nop			;aff0
	nop			;aff1
	nop			;aff2
	nop			;aff3
	nop			;aff4
	nop			;aff5
	nop			;aff6
	nop			;aff7
	nop			;aff8
	nop			;aff9
	nop			;affa
	nop			;affb
	nop			;affc
	nop			;affd
	nop			;affe
	nop			;afff
	nop			;b000
	nop			;b001
	nop			;b002
	nop			;b003
	nop			;b004
	nop			;b005
	nop			;b006
	nop			;b007
	nop			;b008
	nop			;b009
	nop			;b00a
	nop			;b00b
	nop			;b00c
	nop			;b00d
	nop			;b00e
	nop			;b00f
	nop			;b010
	nop			;b011
	nop			;b012
	nop			;b013
	nop			;b014
	nop			;b015
	nop			;b016
	nop			;b017
	nop			;b018
	nop			;b019
	nop			;b01a
	nop			;b01b
	nop			;b01c
	nop			;b01d
	nop			;b01e
	nop			;b01f
	nop			;b020
	nop			;b021
	nop			;b022
	nop			;b023
	nop			;b024
	nop			;b025
	nop			;b026
	nop			;b027
	nop			;b028
	nop			;b029
	nop			;b02a
	nop			;b02b
	nop			;b02c
	nop			;b02d
	nop			;b02e
	nop			;b02f
	nop			;b030
	nop			;b031
	nop			;b032
	nop			;b033
	nop			;b034
	nop			;b035
	nop			;b036
	nop			;b037
	nop			;b038
	nop			;b039
	nop			;b03a
	nop			;b03b
	nop			;b03c
	nop			;b03d
	nop			;b03e
	nop			;b03f
	nop			;b040
	nop			;b041
	nop			;b042
	nop			;b043
	nop			;b044
	nop			;b045
	nop			;b046
	nop			;b047
	nop			;b048
	nop			;b049
	nop			;b04a
	nop			;b04b
	nop			;b04c
	nop			;b04d
	nop			;b04e
	nop			;b04f
	nop			;b050
	nop			;b051
	nop			;b052
	nop			;b053
	nop			;b054
	nop			;b055
	nop			;b056
	nop			;b057
	nop			;b058
	nop			;b059
	nop			;b05a
	nop			;b05b
	nop			;b05c
	nop			;b05d
	nop			;b05e
	nop			;b05f
	nop			;b060
	nop			;b061
	nop			;b062
	nop			;b063
	nop			;b064
	nop			;b065
	nop			;b066
	nop			;b067
	nop			;b068
	nop			;b069
	nop			;b06a
	nop			;b06b
	nop			;b06c
	nop			;b06d
	nop			;b06e
	nop			;b06f
	nop			;b070
	nop			;b071
	nop			;b072
	nop			;b073
	nop			;b074
	nop			;b075
	nop			;b076
	nop			;b077
	nop			;b078
	nop			;b079
	nop			;b07a
	nop			;b07b
	nop			;b07c
	nop			;b07d
	nop			;b07e
	nop			;b07f
	nop			;b080
	nop			;b081
	nop			;b082
	nop			;b083
	nop			;b084
	nop			;b085
	nop			;b086
	nop			;b087
	nop			;b088
	nop			;b089
	nop			;b08a
	nop			;b08b
	nop			;b08c
	nop			;b08d
	nop			;b08e
	nop			;b08f
	nop			;b090
	nop			;b091
	nop			;b092
	nop			;b093
	nop			;b094
	nop			;b095
	nop			;b096
	nop			;b097
	nop			;b098
	nop			;b099
	nop			;b09a
	nop			;b09b
	nop			;b09c
	nop			;b09d
	nop			;b09e
	nop			;b09f
	nop			;b0a0
	nop			;b0a1
	nop			;b0a2
	nop			;b0a3
	nop			;b0a4
	nop			;b0a5
	nop			;b0a6
	nop			;b0a7
	nop			;b0a8
	nop			;b0a9
	nop			;b0aa
	nop			;b0ab
	nop			;b0ac
	nop			;b0ad
	nop			;b0ae
	nop			;b0af
	nop			;b0b0
	nop			;b0b1
	nop			;b0b2
	nop			;b0b3
	nop			;b0b4
	nop			;b0b5
	nop			;b0b6
	nop			;b0b7
	nop			;b0b8
	nop			;b0b9
	nop			;b0ba
	nop			;b0bb
	nop			;b0bc
	nop			;b0bd
	nop			;b0be
	nop			;b0bf
	nop			;b0c0
	nop			;b0c1
	nop			;b0c2
	nop			;b0c3
	nop			;b0c4
	nop			;b0c5
	nop			;b0c6
	nop			;b0c7
	nop			;b0c8
	nop			;b0c9
	nop			;b0ca
	nop			;b0cb
	nop			;b0cc
	nop			;b0cd
	nop			;b0ce
	nop			;b0cf
	nop			;b0d0
	nop			;b0d1
	nop			;b0d2
	nop			;b0d3
	nop			;b0d4
	nop			;b0d5
	nop			;b0d6
	nop			;b0d7
	nop			;b0d8
	nop			;b0d9
	nop			;b0da
	nop			;b0db
	nop			;b0dc
	nop			;b0dd
	nop			;b0de
	nop			;b0df
	nop			;b0e0
	nop			;b0e1
	nop			;b0e2
	nop			;b0e3
	nop			;b0e4
	nop			;b0e5
	nop			;b0e6
	nop			;b0e7
	nop			;b0e8
	nop			;b0e9
	nop			;b0ea
	nop			;b0eb
	nop			;b0ec
	nop			;b0ed
	nop			;b0ee
	nop			;b0ef
	nop			;b0f0
	nop			;b0f1
	nop			;b0f2
	nop			;b0f3
	nop			;b0f4
	nop			;b0f5
	nop			;b0f6
	nop			;b0f7
	nop			;b0f8
	nop			;b0f9
	nop			;b0fa
	nop			;b0fb
	nop			;b0fc
	nop			;b0fd
	nop			;b0fe
	nop			;b0ff
	nop			;b100
	nop			;b101
	nop			;b102
	nop			;b103
	nop			;b104
	nop			;b105
	nop			;b106
	nop			;b107
	nop			;b108
	nop			;b109
	nop			;b10a
	nop			;b10b
	nop			;b10c
	nop			;b10d
	nop			;b10e
	nop			;b10f
	nop			;b110
	nop			;b111
	nop			;b112
	nop			;b113
	nop			;b114
	nop			;b115
	nop			;b116
	nop			;b117
	nop			;b118
	nop			;b119
	nop			;b11a
	nop			;b11b
	nop			;b11c
	nop			;b11d
	nop			;b11e
	nop			;b11f
	nop			;b120
	nop			;b121
	nop			;b122
	nop			;b123
	nop			;b124
	nop			;b125
	nop			;b126
	nop			;b127
	nop			;b128
	nop			;b129
	nop			;b12a
	nop			;b12b
	nop			;b12c
	nop			;b12d
	nop			;b12e
	nop			;b12f
	nop			;b130
	nop			;b131
	nop			;b132
	nop			;b133
	nop			;b134
	nop			;b135
	nop			;b136
	nop			;b137
	nop			;b138
	nop			;b139
	nop			;b13a
	nop			;b13b
	nop			;b13c
	nop			;b13d
	nop			;b13e
	nop			;b13f
	nop			;b140
	nop			;b141
	nop			;b142
	nop			;b143
	nop			;b144
	nop			;b145
	nop			;b146
	nop			;b147
	nop			;b148
	nop			;b149
	nop			;b14a
	nop			;b14b
	nop			;b14c
	nop			;b14d
	nop			;b14e
	nop			;b14f
	nop			;b150
	nop			;b151
	nop			;b152
	nop			;b153
	nop			;b154
	nop			;b155
	nop			;b156
	nop			;b157
	nop			;b158
	nop			;b159
	nop			;b15a
	nop			;b15b
	nop			;b15c
	nop			;b15d
	nop			;b15e
	nop			;b15f
	nop			;b160
	nop			;b161
	nop			;b162
	nop			;b163
	nop			;b164
	nop			;b165
	nop			;b166
	nop			;b167
	nop			;b168
	nop			;b169
	nop			;b16a
	nop			;b16b
	nop			;b16c
	nop			;b16d
	nop			;b16e
	nop			;b16f
	nop			;b170
	nop			;b171
	nop			;b172
	nop			;b173
	nop			;b174
	nop			;b175
	nop			;b176
	nop			;b177
	nop			;b178
	nop			;b179
	nop			;b17a
	nop			;b17b
	nop			;b17c
	nop			;b17d
	nop			;b17e
	nop			;b17f
	nop			;b180
	nop			;b181
	nop			;b182
	nop			;b183
	nop			;b184
	nop			;b185
	nop			;b186
	nop			;b187
	nop			;b188
	nop			;b189
	nop			;b18a
	nop			;b18b
	nop			;b18c
	nop			;b18d
	nop			;b18e
	nop			;b18f
	nop			;b190
	nop			;b191
	nop			;b192
	nop			;b193
	nop			;b194
	nop			;b195
	nop			;b196
	nop			;b197
	nop			;b198
	nop			;b199
	nop			;b19a
	nop			;b19b
	nop			;b19c
	nop			;b19d
	nop			;b19e
	nop			;b19f
	nop			;b1a0
	nop			;b1a1
	nop			;b1a2
	nop			;b1a3
	nop			;b1a4
	nop			;b1a5
	nop			;b1a6
	nop			;b1a7
	nop			;b1a8
	nop			;b1a9
	nop			;b1aa
	nop			;b1ab
	nop			;b1ac
	nop			;b1ad
	nop			;b1ae
	nop			;b1af
	nop			;b1b0
	nop			;b1b1
	nop			;b1b2
	nop			;b1b3
	nop			;b1b4
	nop			;b1b5
	nop			;b1b6
	nop			;b1b7
	nop			;b1b8
	nop			;b1b9
	nop			;b1ba
	nop			;b1bb
	nop			;b1bc
	nop			;b1bd
	nop			;b1be
	nop			;b1bf
	nop			;b1c0
	nop			;b1c1
	nop			;b1c2
	nop			;b1c3
	nop			;b1c4
	nop			;b1c5
	nop			;b1c6
	nop			;b1c7
	nop			;b1c8
	nop			;b1c9
	nop			;b1ca
	nop			;b1cb
	nop			;b1cc
	nop			;b1cd
	nop			;b1ce
	nop			;b1cf
	nop			;b1d0
	nop			;b1d1
	nop			;b1d2
	nop			;b1d3
	nop			;b1d4
	nop			;b1d5
	nop			;b1d6
	nop			;b1d7
	nop			;b1d8
	nop			;b1d9
	nop			;b1da
	nop			;b1db
	nop			;b1dc
	nop			;b1dd
	nop			;b1de
	nop			;b1df
	nop			;b1e0
	nop			;b1e1
	nop			;b1e2
	nop			;b1e3
	nop			;b1e4
	nop			;b1e5
	nop			;b1e6
	nop			;b1e7
	nop			;b1e8
	nop			;b1e9
	nop			;b1ea
	nop			;b1eb
	nop			;b1ec
	nop			;b1ed
	nop			;b1ee
	nop			;b1ef
	nop			;b1f0
	nop			;b1f1
	nop			;b1f2
	nop			;b1f3
	nop			;b1f4
	nop			;b1f5
	nop			;b1f6
	nop			;b1f7
	nop			;b1f8
	nop			;b1f9
	nop			;b1fa
	nop			;b1fb
	nop			;b1fc
	nop			;b1fd
	nop			;b1fe
	nop			;b1ff
	nop			;b200
	nop			;b201
	nop			;b202
	nop			;b203
	nop			;b204
	nop			;b205
	nop			;b206
	nop			;b207
	nop			;b208
	nop			;b209
	nop			;b20a
	nop			;b20b
	nop			;b20c
	nop			;b20d
	nop			;b20e
	nop			;b20f
	nop			;b210
	nop			;b211
	nop			;b212
	nop			;b213
	nop			;b214
	nop			;b215
	nop			;b216
	nop			;b217
	nop			;b218
	nop			;b219
	nop			;b21a
	nop			;b21b
	nop			;b21c
	nop			;b21d
	nop			;b21e
	nop			;b21f
	nop			;b220
	nop			;b221
	nop			;b222
	nop			;b223
	nop			;b224
	nop			;b225
	nop			;b226
	nop			;b227
	nop			;b228
	nop			;b229
	nop			;b22a
	nop			;b22b
	nop			;b22c
	nop			;b22d
	nop			;b22e
	nop			;b22f
	nop			;b230
	nop			;b231
	nop			;b232
	nop			;b233
	nop			;b234
	nop			;b235
	nop			;b236
	nop			;b237
	nop			;b238
	nop			;b239
	nop			;b23a
	nop			;b23b
	nop			;b23c
	nop			;b23d
	nop			;b23e
	nop			;b23f
	nop			;b240
	nop			;b241
	nop			;b242
	nop			;b243
	nop			;b244
	nop			;b245
	nop			;b246
	nop			;b247
	nop			;b248
	nop			;b249
	nop			;b24a
	nop			;b24b
	nop			;b24c
	nop			;b24d
	nop			;b24e
	nop			;b24f
	nop			;b250
	nop			;b251
	nop			;b252
	nop			;b253
	nop			;b254
	nop			;b255
	nop			;b256
	nop			;b257
	nop			;b258
	nop			;b259
	nop			;b25a
	nop			;b25b
	nop			;b25c
	nop			;b25d
	nop			;b25e
	nop			;b25f
	nop			;b260
	nop			;b261
	nop			;b262
	nop			;b263
	nop			;b264
	nop			;b265
	nop			;b266
	nop			;b267
	nop			;b268
	nop			;b269
	nop			;b26a
	nop			;b26b
	nop			;b26c
	nop			;b26d
	nop			;b26e
	nop			;b26f
	nop			;b270
	nop			;b271
	nop			;b272
	nop			;b273
	nop			;b274
	nop			;b275
	nop			;b276
	nop			;b277
	nop			;b278
	nop			;b279
	nop			;b27a
	nop			;b27b
	nop			;b27c
	nop			;b27d
	nop			;b27e
	nop			;b27f
	nop			;b280
	nop			;b281
	nop			;b282
	nop			;b283
	nop			;b284
	nop			;b285
	nop			;b286
	nop			;b287
	nop			;b288
	nop			;b289
	nop			;b28a
	nop			;b28b
	nop			;b28c
	nop			;b28d
	nop			;b28e
	nop			;b28f
	nop			;b290
	nop			;b291
	nop			;b292
	nop			;b293
	nop			;b294
	nop			;b295
	nop			;b296
	nop			;b297
	nop			;b298
	nop			;b299
	nop			;b29a
	nop			;b29b
	nop			;b29c
	nop			;b29d
	nop			;b29e
	nop			;b29f
	nop			;b2a0
	nop			;b2a1
	nop			;b2a2
	nop			;b2a3
	nop			;b2a4
	nop			;b2a5
	nop			;b2a6
	nop			;b2a7
	nop			;b2a8
	nop			;b2a9
	nop			;b2aa
	nop			;b2ab
	nop			;b2ac
	nop			;b2ad
	nop			;b2ae
	nop			;b2af
	nop			;b2b0
	nop			;b2b1
	nop			;b2b2
	nop			;b2b3
	nop			;b2b4
	nop			;b2b5
	nop			;b2b6
	nop			;b2b7
	nop			;b2b8
	nop			;b2b9
	nop			;b2ba
	nop			;b2bb
	nop			;b2bc
	nop			;b2bd
	nop			;b2be
	nop			;b2bf
	nop			;b2c0
	nop			;b2c1
	nop			;b2c2
	nop			;b2c3
	nop			;b2c4
	nop			;b2c5
	nop			;b2c6
	nop			;b2c7
	nop			;b2c8
	nop			;b2c9
	nop			;b2ca
	nop			;b2cb
	nop			;b2cc
	nop			;b2cd
	nop			;b2ce
	nop			;b2cf
	nop			;b2d0
	nop			;b2d1
	nop			;b2d2
	nop			;b2d3
	nop			;b2d4
	nop			;b2d5
	nop			;b2d6
	nop			;b2d7
	nop			;b2d8
	nop			;b2d9
	nop			;b2da
	nop			;b2db
	nop			;b2dc
	nop			;b2dd
	nop			;b2de
	nop			;b2df
	nop			;b2e0
	nop			;b2e1
	nop			;b2e2
	nop			;b2e3
	nop			;b2e4
	nop			;b2e5
	nop			;b2e6
	nop			;b2e7
	nop			;b2e8
	nop			;b2e9
	nop			;b2ea
	nop			;b2eb
	nop			;b2ec
	nop			;b2ed
	nop			;b2ee
	nop			;b2ef
	nop			;b2f0
	nop			;b2f1
	nop			;b2f2
	nop			;b2f3
	nop			;b2f4
	nop			;b2f5
	nop			;b2f6
	nop			;b2f7
	nop			;b2f8
	nop			;b2f9
	nop			;b2fa
	nop			;b2fb
	nop			;b2fc
	nop			;b2fd
	nop			;b2fe
	nop			;b2ff
	nop			;b300
	nop			;b301
	nop			;b302
	nop			;b303
	nop			;b304
	nop			;b305
	nop			;b306
	nop			;b307
	nop			;b308
	nop			;b309
	nop			;b30a
	nop			;b30b
	nop			;b30c
	nop			;b30d
	nop			;b30e
	nop			;b30f
	nop			;b310
	nop			;b311
	nop			;b312
	nop			;b313
	nop			;b314
	nop			;b315
	nop			;b316
	nop			;b317
	nop			;b318
	nop			;b319
	nop			;b31a
	nop			;b31b
	nop			;b31c
	nop			;b31d
	nop			;b31e
	nop			;b31f
	nop			;b320
	nop			;b321
	nop			;b322
	nop			;b323
	nop			;b324
	nop			;b325
	nop			;b326
	nop			;b327
	nop			;b328
	nop			;b329
	nop			;b32a
	nop			;b32b
	nop			;b32c
	nop			;b32d
	nop			;b32e
	nop			;b32f
	nop			;b330
	nop			;b331
	nop			;b332
	nop			;b333
	nop			;b334
	nop			;b335
	nop			;b336
	nop			;b337
	nop			;b338
	nop			;b339
	nop			;b33a
	nop			;b33b
	nop			;b33c
	nop			;b33d
	nop			;b33e
	nop			;b33f
	nop			;b340
	nop			;b341
	nop			;b342
	nop			;b343
	nop			;b344
	nop			;b345
	nop			;b346
	nop			;b347
	nop			;b348
	nop			;b349
	nop			;b34a
	nop			;b34b
	nop			;b34c
	nop			;b34d
	nop			;b34e
	nop			;b34f
	nop			;b350
	nop			;b351
	nop			;b352
	nop			;b353
	nop			;b354
	nop			;b355
	nop			;b356
	nop			;b357
	nop			;b358
	nop			;b359
	nop			;b35a
	nop			;b35b
	nop			;b35c
	nop			;b35d
	nop			;b35e
	nop			;b35f
	nop			;b360
	nop			;b361
	nop			;b362
	nop			;b363
	nop			;b364
	nop			;b365
	nop			;b366
	nop			;b367
	nop			;b368
	nop			;b369
	nop			;b36a
	nop			;b36b
	nop			;b36c
	nop			;b36d
	nop			;b36e
	nop			;b36f
	nop			;b370
	nop			;b371
	nop			;b372
	nop			;b373
	nop			;b374
	nop			;b375
	nop			;b376
	nop			;b377
	nop			;b378
	nop			;b379
	nop			;b37a
	nop			;b37b
	nop			;b37c
	nop			;b37d
	nop			;b37e
	nop			;b37f
	nop			;b380
	nop			;b381
	nop			;b382
	nop			;b383
	nop			;b384
	nop			;b385
	nop			;b386
	nop			;b387
	nop			;b388
	nop			;b389
	nop			;b38a
	nop			;b38b
	nop			;b38c
	nop			;b38d
	nop			;b38e
	nop			;b38f
	nop			;b390
	nop			;b391
	nop			;b392
	nop			;b393
	nop			;b394
	nop			;b395
	nop			;b396
	nop			;b397
	nop			;b398
	nop			;b399
	nop			;b39a
	nop			;b39b
	nop			;b39c
	nop			;b39d
	nop			;b39e
	nop			;b39f
	nop			;b3a0
	nop			;b3a1
	nop			;b3a2
	nop			;b3a3
	nop			;b3a4
	nop			;b3a5
	nop			;b3a6
	nop			;b3a7
	nop			;b3a8
	nop			;b3a9
	nop			;b3aa
	nop			;b3ab
	nop			;b3ac
	nop			;b3ad
	nop			;b3ae
	nop			;b3af
	nop			;b3b0
	nop			;b3b1
	nop			;b3b2
	nop			;b3b3
	nop			;b3b4
	nop			;b3b5
	nop			;b3b6
	nop			;b3b7
	nop			;b3b8
	nop			;b3b9
	nop			;b3ba
	nop			;b3bb
	nop			;b3bc
	nop			;b3bd
	nop			;b3be
	nop			;b3bf
	nop			;b3c0
	nop			;b3c1
	nop			;b3c2
	nop			;b3c3
	nop			;b3c4
	nop			;b3c5
	nop			;b3c6
	nop			;b3c7
	nop			;b3c8
	nop			;b3c9
	nop			;b3ca
	nop			;b3cb
	nop			;b3cc
	nop			;b3cd
	nop			;b3ce
	nop			;b3cf
	nop			;b3d0
	nop			;b3d1
	nop			;b3d2
	nop			;b3d3
	nop			;b3d4
	nop			;b3d5
	nop			;b3d6
	nop			;b3d7
	nop			;b3d8
	nop			;b3d9
	nop			;b3da
	nop			;b3db
	nop			;b3dc
	nop			;b3dd
	nop			;b3de
	nop			;b3df
	nop			;b3e0
	nop			;b3e1
	nop			;b3e2
	nop			;b3e3
	nop			;b3e4
	nop			;b3e5
	nop			;b3e6
	nop			;b3e7
	nop			;b3e8
	nop			;b3e9
	nop			;b3ea
	nop			;b3eb
	nop			;b3ec
	nop			;b3ed
	nop			;b3ee
	nop			;b3ef
	nop			;b3f0
	nop			;b3f1
	nop			;b3f2
	nop			;b3f3
	nop			;b3f4
	nop			;b3f5
	nop			;b3f6
	nop			;b3f7
	nop			;b3f8
	nop			;b3f9
	nop			;b3fa
	nop			;b3fb
	nop			;b3fc
	nop			;b3fd
	nop			;b3fe
	nop			;b3ff
	nop			;b400
	nop			;b401
	nop			;b402
	nop			;b403
	nop			;b404
	nop			;b405
	nop			;b406
	nop			;b407
	nop			;b408
	nop			;b409
	nop			;b40a
	nop			;b40b
	nop			;b40c
	nop			;b40d
	nop			;b40e
	nop			;b40f
	nop			;b410
	nop			;b411
	nop			;b412
	nop			;b413
	nop			;b414
	nop			;b415
	nop			;b416
	nop			;b417
	nop			;b418
	nop			;b419
	nop			;b41a
	nop			;b41b
	nop			;b41c
	nop			;b41d
	nop			;b41e
	nop			;b41f
	nop			;b420
	nop			;b421
	nop			;b422
	nop			;b423
	nop			;b424
	nop			;b425
	nop			;b426
	nop			;b427
	nop			;b428
	nop			;b429
	nop			;b42a
	nop			;b42b
	nop			;b42c
	nop			;b42d
	nop			;b42e
	nop			;b42f
	nop			;b430
	nop			;b431
	nop			;b432
	nop			;b433
	nop			;b434
	nop			;b435
	nop			;b436
	nop			;b437
	nop			;b438
	nop			;b439
	nop			;b43a
	nop			;b43b
	nop			;b43c
	nop			;b43d
	nop			;b43e
	nop			;b43f
	nop			;b440
	nop			;b441
	nop			;b442
	nop			;b443
	nop			;b444
	nop			;b445
	nop			;b446
	nop			;b447
	nop			;b448
	nop			;b449
	nop			;b44a
	nop			;b44b
	nop			;b44c
	nop			;b44d
	nop			;b44e
	nop			;b44f
	nop			;b450
	nop			;b451
	nop			;b452
	nop			;b453
	nop			;b454
	nop			;b455
	nop			;b456
	nop			;b457
	nop			;b458
	nop			;b459
	nop			;b45a
	nop			;b45b
	nop			;b45c
	nop			;b45d
	nop			;b45e
	nop			;b45f
	nop			;b460
	nop			;b461
	nop			;b462
	nop			;b463
	nop			;b464
	nop			;b465
	nop			;b466
	nop			;b467
	nop			;b468
	nop			;b469
	nop			;b46a
	nop			;b46b
	nop			;b46c
	nop			;b46d
	nop			;b46e
	nop			;b46f
	nop			;b470
	nop			;b471
	nop			;b472
	nop			;b473
	nop			;b474
	nop			;b475
	nop			;b476
	nop			;b477
	nop			;b478
	nop			;b479
	nop			;b47a
	nop			;b47b
	nop			;b47c
	nop			;b47d
	nop			;b47e
	nop			;b47f
	nop			;b480
	nop			;b481
	nop			;b482
	nop			;b483
	nop			;b484
	nop			;b485
	nop			;b486
	nop			;b487
	nop			;b488
	nop			;b489
	nop			;b48a
	nop			;b48b
	nop			;b48c
	nop			;b48d
	nop			;b48e
	nop			;b48f
	nop			;b490
	nop			;b491
	nop			;b492
	nop			;b493
	nop			;b494
	nop			;b495
	nop			;b496
	nop			;b497
	nop			;b498
	nop			;b499
	nop			;b49a
	nop			;b49b
	nop			;b49c
	nop			;b49d
	nop			;b49e
	nop			;b49f
	nop			;b4a0
	nop			;b4a1
	nop			;b4a2
	nop			;b4a3
	nop			;b4a4
	nop			;b4a5
	nop			;b4a6
	nop			;b4a7
	nop			;b4a8
	nop			;b4a9
	nop			;b4aa
	nop			;b4ab
	nop			;b4ac
	nop			;b4ad
	nop			;b4ae
	nop			;b4af
	nop			;b4b0
	nop			;b4b1
	nop			;b4b2
	nop			;b4b3
	nop			;b4b4
	nop			;b4b5
	nop			;b4b6
	nop			;b4b7
	nop			;b4b8
	nop			;b4b9
	nop			;b4ba
	nop			;b4bb
	nop			;b4bc
	nop			;b4bd
	nop			;b4be
	nop			;b4bf
	nop			;b4c0
	nop			;b4c1
	nop			;b4c2
	nop			;b4c3
	nop			;b4c4
	nop			;b4c5
	nop			;b4c6
	nop			;b4c7
	nop			;b4c8
	nop			;b4c9
	nop			;b4ca
	nop			;b4cb
	nop			;b4cc
	nop			;b4cd
	nop			;b4ce
	nop			;b4cf
	nop			;b4d0
	nop			;b4d1
	nop			;b4d2
	nop			;b4d3
	nop			;b4d4
	nop			;b4d5
	nop			;b4d6
	nop			;b4d7
	nop			;b4d8
	nop			;b4d9
	nop			;b4da
	nop			;b4db
	nop			;b4dc
	nop			;b4dd
	nop			;b4de
	nop			;b4df
	nop			;b4e0
	nop			;b4e1
	nop			;b4e2
	nop			;b4e3
	nop			;b4e4
	nop			;b4e5
	nop			;b4e6
	nop			;b4e7
	nop			;b4e8
	nop			;b4e9
	nop			;b4ea
	nop			;b4eb
	nop			;b4ec
	nop			;b4ed
	nop			;b4ee
	nop			;b4ef
	nop			;b4f0
	nop			;b4f1
	nop			;b4f2
	nop			;b4f3
	nop			;b4f4
	nop			;b4f5
	nop			;b4f6
	nop			;b4f7
	nop			;b4f8
	nop			;b4f9
	nop			;b4fa
	nop			;b4fb
	nop			;b4fc
	nop			;b4fd
	nop			;b4fe
	nop			;b4ff
	nop			;b500
	nop			;b501
	nop			;b502
	nop			;b503
	nop			;b504
	nop			;b505
	nop			;b506
	nop			;b507
	nop			;b508
	nop			;b509
	nop			;b50a
	nop			;b50b
	nop			;b50c
	nop			;b50d
	nop			;b50e
	nop			;b50f
	nop			;b510
	nop			;b511
	nop			;b512
	nop			;b513
	nop			;b514
	nop			;b515
	nop			;b516
	nop			;b517
	nop			;b518
	nop			;b519
	nop			;b51a
	nop			;b51b
	nop			;b51c
	nop			;b51d
	nop			;b51e
	nop			;b51f
	nop			;b520
	nop			;b521
	nop			;b522
	nop			;b523
	nop			;b524
	nop			;b525
	nop			;b526
	nop			;b527
	nop			;b528
	nop			;b529
	nop			;b52a
	nop			;b52b
	nop			;b52c
	nop			;b52d
	nop			;b52e
	nop			;b52f
	nop			;b530
	nop			;b531
	nop			;b532
	nop			;b533
	nop			;b534
	nop			;b535
	nop			;b536
	nop			;b537
	nop			;b538
	nop			;b539
	nop			;b53a
	nop			;b53b
	nop			;b53c
	nop			;b53d
	nop			;b53e
	nop			;b53f
	nop			;b540
	nop			;b541
	nop			;b542
	nop			;b543
	nop			;b544
	nop			;b545
	nop			;b546
	nop			;b547
	nop			;b548
	nop			;b549
	nop			;b54a
	nop			;b54b
	nop			;b54c
	nop			;b54d
	nop			;b54e
	nop			;b54f
	nop			;b550
	nop			;b551
	nop			;b552
	nop			;b553
	nop			;b554
	nop			;b555
	nop			;b556
	nop			;b557
	nop			;b558
	nop			;b559
	nop			;b55a
	nop			;b55b
	nop			;b55c
	nop			;b55d
	nop			;b55e
	nop			;b55f
	nop			;b560
	nop			;b561
	nop			;b562
	nop			;b563
	nop			;b564
	nop			;b565
	nop			;b566
	nop			;b567
	nop			;b568
	nop			;b569
	nop			;b56a
	nop			;b56b
	nop			;b56c
	nop			;b56d
	nop			;b56e
	nop			;b56f
	nop			;b570
	nop			;b571
	nop			;b572
	nop			;b573
	nop			;b574
	nop			;b575
	nop			;b576
	nop			;b577
	nop			;b578
	nop			;b579
	nop			;b57a
	nop			;b57b
	nop			;b57c
	nop			;b57d
	nop			;b57e
	nop			;b57f
	nop			;b580
	nop			;b581
	nop			;b582
	nop			;b583
	nop			;b584
	nop			;b585
	nop			;b586
	nop			;b587
	nop			;b588
	nop			;b589
	nop			;b58a
	nop			;b58b
	nop			;b58c
	nop			;b58d
	nop			;b58e
	nop			;b58f
	nop			;b590
	nop			;b591
	nop			;b592
	nop			;b593
	nop			;b594
	nop			;b595
	nop			;b596
	nop			;b597
	nop			;b598
	nop			;b599
	nop			;b59a
	nop			;b59b
	nop			;b59c
	nop			;b59d
	nop			;b59e
	nop			;b59f
	nop			;b5a0
	nop			;b5a1
	nop			;b5a2
	nop			;b5a3
	nop			;b5a4
	nop			;b5a5
	nop			;b5a6
	nop			;b5a7
	nop			;b5a8
	nop			;b5a9
	nop			;b5aa
	nop			;b5ab
	nop			;b5ac
	nop			;b5ad
	nop			;b5ae
	nop			;b5af
	nop			;b5b0
	nop			;b5b1
	nop			;b5b2
	nop			;b5b3
	nop			;b5b4
	nop			;b5b5
	nop			;b5b6
	nop			;b5b7
	nop			;b5b8
	nop			;b5b9
	nop			;b5ba
	nop			;b5bb
	nop			;b5bc
	nop			;b5bd
	nop			;b5be
	nop			;b5bf
	nop			;b5c0
	nop			;b5c1
	nop			;b5c2
	nop			;b5c3
	nop			;b5c4
	nop			;b5c5
	nop			;b5c6
	nop			;b5c7
	nop			;b5c8
	nop			;b5c9
	nop			;b5ca
	nop			;b5cb
	nop			;b5cc
	nop			;b5cd
	nop			;b5ce
	nop			;b5cf
	nop			;b5d0
	nop			;b5d1
	nop			;b5d2
	nop			;b5d3
	nop			;b5d4
	nop			;b5d5
	nop			;b5d6
	nop			;b5d7
	nop			;b5d8
	nop			;b5d9
	nop			;b5da
	nop			;b5db
	nop			;b5dc
	nop			;b5dd
	nop			;b5de
	nop			;b5df
	nop			;b5e0
	nop			;b5e1
	nop			;b5e2
	nop			;b5e3
	nop			;b5e4
	nop			;b5e5
	nop			;b5e6
	nop			;b5e7
	nop			;b5e8
	nop			;b5e9
	nop			;b5ea
	nop			;b5eb
	nop			;b5ec
	nop			;b5ed
	nop			;b5ee
	nop			;b5ef
	nop			;b5f0
	nop			;b5f1
	nop			;b5f2
	nop			;b5f3
	nop			;b5f4
	nop			;b5f5
	nop			;b5f6
	nop			;b5f7
	nop			;b5f8
	nop			;b5f9
	nop			;b5fa
	nop			;b5fb
	nop			;b5fc
	nop			;b5fd
	nop			;b5fe
	nop			;b5ff
	nop			;b600
	nop			;b601
	nop			;b602
	nop			;b603
	nop			;b604
	nop			;b605
	nop			;b606
	nop			;b607
	nop			;b608
	nop			;b609
	nop			;b60a
	nop			;b60b
	nop			;b60c
	nop			;b60d
	nop			;b60e
	nop			;b60f
	nop			;b610
	nop			;b611
	nop			;b612
	nop			;b613
	nop			;b614
	nop			;b615
	nop			;b616
	nop			;b617
	nop			;b618
	nop			;b619
	nop			;b61a
	nop			;b61b
	nop			;b61c
	nop			;b61d
	nop			;b61e
	nop			;b61f
	nop			;b620
	nop			;b621
	nop			;b622
	nop			;b623
	nop			;b624
	nop			;b625
	nop			;b626
	nop			;b627
	nop			;b628
	nop			;b629
	nop			;b62a
	nop			;b62b
	nop			;b62c
	nop			;b62d
	nop			;b62e
	nop			;b62f
	nop			;b630
	nop			;b631
	nop			;b632
	nop			;b633
	nop			;b634
	nop			;b635
	nop			;b636
	nop			;b637
	nop			;b638
	nop			;b639
	nop			;b63a
	nop			;b63b
	nop			;b63c
	nop			;b63d
	nop			;b63e
	nop			;b63f
	nop			;b640
	nop			;b641
	nop			;b642
	nop			;b643
	nop			;b644
	nop			;b645
	nop			;b646
	nop			;b647
	nop			;b648
	nop			;b649
	nop			;b64a
	nop			;b64b
	nop			;b64c
	nop			;b64d
	nop			;b64e
	nop			;b64f
	nop			;b650
	nop			;b651
	nop			;b652
	nop			;b653
	nop			;b654
	nop			;b655
	nop			;b656
	nop			;b657
	nop			;b658
	nop			;b659
	nop			;b65a
	nop			;b65b
	nop			;b65c
	nop			;b65d
	nop			;b65e
	nop			;b65f
	nop			;b660
	nop			;b661
	nop			;b662
	nop			;b663
	nop			;b664
	nop			;b665
	nop			;b666
	nop			;b667
	nop			;b668
	nop			;b669
	nop			;b66a
	nop			;b66b
	nop			;b66c
	nop			;b66d
	nop			;b66e
	nop			;b66f
	nop			;b670
	nop			;b671
	nop			;b672
	nop			;b673
	nop			;b674
	nop			;b675
	nop			;b676
	nop			;b677
	nop			;b678
	nop			;b679
	nop			;b67a
	nop			;b67b
	nop			;b67c
	nop			;b67d
	nop			;b67e
	nop			;b67f
	nop			;b680
	nop			;b681
	nop			;b682
	nop			;b683
	nop			;b684
	nop			;b685
	nop			;b686
	nop			;b687
	nop			;b688
	nop			;b689
	nop			;b68a
	nop			;b68b
	nop			;b68c
	nop			;b68d
	nop			;b68e
	nop			;b68f
	nop			;b690
	nop			;b691
	nop			;b692
	nop			;b693
	nop			;b694
	nop			;b695
	nop			;b696
	nop			;b697
	nop			;b698
	nop			;b699
	nop			;b69a
	nop			;b69b
	nop			;b69c
	nop			;b69d
	nop			;b69e
	nop			;b69f
	nop			;b6a0
	nop			;b6a1
	nop			;b6a2
	nop			;b6a3
	nop			;b6a4
	nop			;b6a5
	nop			;b6a6
	nop			;b6a7
	nop			;b6a8
	nop			;b6a9
	nop			;b6aa
	nop			;b6ab
	nop			;b6ac
	nop			;b6ad
	nop			;b6ae
	nop			;b6af
	nop			;b6b0
	nop			;b6b1
	nop			;b6b2
	nop			;b6b3
	nop			;b6b4
	nop			;b6b5
	nop			;b6b6
	nop			;b6b7
	nop			;b6b8
	nop			;b6b9
	nop			;b6ba
	nop			;b6bb
	nop			;b6bc
	nop			;b6bd
	nop			;b6be
	nop			;b6bf
	nop			;b6c0
	nop			;b6c1
	nop			;b6c2
	nop			;b6c3
	nop			;b6c4
	nop			;b6c5
	nop			;b6c6
	nop			;b6c7
	nop			;b6c8
	nop			;b6c9
	nop			;b6ca
	nop			;b6cb
	nop			;b6cc
	nop			;b6cd
	nop			;b6ce
	nop			;b6cf
	nop			;b6d0
	nop			;b6d1
	nop			;b6d2
	nop			;b6d3
	nop			;b6d4
	nop			;b6d5
	nop			;b6d6
	nop			;b6d7
	nop			;b6d8
	nop			;b6d9
	nop			;b6da
	nop			;b6db
	nop			;b6dc
	nop			;b6dd
	nop			;b6de
	nop			;b6df
	nop			;b6e0
	nop			;b6e1
	nop			;b6e2
	nop			;b6e3
	nop			;b6e4
	nop			;b6e5
	nop			;b6e6
	nop			;b6e7
	nop			;b6e8
	nop			;b6e9
	nop			;b6ea
	nop			;b6eb
	nop			;b6ec
	nop			;b6ed
	nop			;b6ee
	nop			;b6ef
	nop			;b6f0
	nop			;b6f1
	nop			;b6f2
	nop			;b6f3
	nop			;b6f4
	nop			;b6f5
	nop			;b6f6
	nop			;b6f7
	nop			;b6f8
	nop			;b6f9
	nop			;b6fa
	nop			;b6fb
	nop			;b6fc
	nop			;b6fd
	nop			;b6fe
	nop			;b6ff
	nop			;b700
	nop			;b701
	nop			;b702
	nop			;b703
	nop			;b704
	nop			;b705
	nop			;b706
	nop			;b707
	nop			;b708
	nop			;b709
	nop			;b70a
	nop			;b70b
	nop			;b70c
	nop			;b70d
	nop			;b70e
	nop			;b70f
	nop			;b710
	nop			;b711
	nop			;b712
	nop			;b713
	nop			;b714
	nop			;b715
	nop			;b716
	nop			;b717
	nop			;b718
	nop			;b719
	nop			;b71a
	nop			;b71b
	nop			;b71c
	nop			;b71d
	nop			;b71e
	nop			;b71f
	nop			;b720
	nop			;b721
	nop			;b722
	nop			;b723
	nop			;b724
	nop			;b725
	nop			;b726
	nop			;b727
	nop			;b728
	nop			;b729
	nop			;b72a
	nop			;b72b
	nop			;b72c
	nop			;b72d
	nop			;b72e
	nop			;b72f
	nop			;b730
	nop			;b731
	nop			;b732
	nop			;b733
	nop			;b734
	nop			;b735
	nop			;b736
	nop			;b737
	nop			;b738
	nop			;b739
	nop			;b73a
	nop			;b73b
	nop			;b73c
	nop			;b73d
	nop			;b73e
	nop			;b73f
	nop			;b740
	nop			;b741
	nop			;b742
	nop			;b743
	nop			;b744
	nop			;b745
	nop			;b746
	nop			;b747
	nop			;b748
	nop			;b749
	nop			;b74a
	nop			;b74b
	nop			;b74c
	nop			;b74d
	nop			;b74e
	nop			;b74f
	nop			;b750
	nop			;b751
	nop			;b752
	nop			;b753
	nop			;b754
	nop			;b755
	nop			;b756
	nop			;b757
	nop			;b758
	nop			;b759
	nop			;b75a
	nop			;b75b
	nop			;b75c
	nop			;b75d
	nop			;b75e
	nop			;b75f
	nop			;b760
	nop			;b761
	nop			;b762
	nop			;b763
	nop			;b764
	nop			;b765
	nop			;b766
	nop			;b767
	nop			;b768
	nop			;b769
	nop			;b76a
	nop			;b76b
	nop			;b76c
	nop			;b76d
	nop			;b76e
	nop			;b76f
	nop			;b770
	nop			;b771
	nop			;b772
	nop			;b773
	nop			;b774
	nop			;b775
	nop			;b776
	nop			;b777
	nop			;b778
	nop			;b779
	nop			;b77a
	nop			;b77b
	nop			;b77c
	nop			;b77d
	nop			;b77e
	nop			;b77f
	nop			;b780
	nop			;b781
	nop			;b782
	nop			;b783
	nop			;b784
	nop			;b785
	nop			;b786
	nop			;b787
	nop			;b788
	nop			;b789
	nop			;b78a
	nop			;b78b
	nop			;b78c
	nop			;b78d
	nop			;b78e
	nop			;b78f
	nop			;b790
	nop			;b791
	nop			;b792
	nop			;b793
	nop			;b794
	nop			;b795
	nop			;b796
	nop			;b797
	nop			;b798
	nop			;b799
	nop			;b79a
	nop			;b79b
	nop			;b79c
	nop			;b79d
	nop			;b79e
	nop			;b79f
	nop			;b7a0
	nop			;b7a1
	nop			;b7a2
	nop			;b7a3
	nop			;b7a4
	nop			;b7a5
	nop			;b7a6
	nop			;b7a7
	nop			;b7a8
	nop			;b7a9
	nop			;b7aa
	nop			;b7ab
	nop			;b7ac
	nop			;b7ad
	nop			;b7ae
	nop			;b7af
	nop			;b7b0
	nop			;b7b1
	nop			;b7b2
	nop			;b7b3
	nop			;b7b4
	nop			;b7b5
	nop			;b7b6
	nop			;b7b7
	nop			;b7b8
	nop			;b7b9
	nop			;b7ba
	nop			;b7bb
	nop			;b7bc
	nop			;b7bd
	nop			;b7be
	nop			;b7bf
	nop			;b7c0
	nop			;b7c1
	nop			;b7c2
	nop			;b7c3
	nop			;b7c4
	nop			;b7c5
	nop			;b7c6
	nop			;b7c7
	nop			;b7c8
	nop			;b7c9
	nop			;b7ca
	nop			;b7cb
	nop			;b7cc
	nop			;b7cd
	nop			;b7ce
	nop			;b7cf
	nop			;b7d0
	nop			;b7d1
	nop			;b7d2
	nop			;b7d3
	nop			;b7d4
	nop			;b7d5
	nop			;b7d6
	nop			;b7d7
	nop			;b7d8
	nop			;b7d9
	nop			;b7da
	nop			;b7db
	nop			;b7dc
	nop			;b7dd
	nop			;b7de
	nop			;b7df
	nop			;b7e0
	nop			;b7e1
	nop			;b7e2
	nop			;b7e3
	nop			;b7e4
	nop			;b7e5
	nop			;b7e6
	nop			;b7e7
	nop			;b7e8
	nop			;b7e9
	nop			;b7ea
	nop			;b7eb
	nop			;b7ec
	nop			;b7ed
	nop			;b7ee
	nop			;b7ef
	nop			;b7f0
	nop			;b7f1
	nop			;b7f2
	nop			;b7f3
	nop			;b7f4
	nop			;b7f5
	nop			;b7f6
	nop			;b7f7
	nop			;b7f8
	nop			;b7f9
	nop			;b7fa
	nop			;b7fb
	nop			;b7fc
	nop			;b7fd
	nop			;b7fe
	nop			;b7ff
