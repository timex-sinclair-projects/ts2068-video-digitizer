; z80dasm 1.2.0
; command line: z80dasm -a -l -t -g 0xf800 -o asm/vdtext.asm bin/VDTEXT.C1.bin

	org 0f800h

lf800h:
	nop			;f800	00		.
	ld b,b			;f801	40		@
	nop			;f802	00		.
	ld b,c			;f803	41		A
	nop			;f804	00		.
	ld b,d			;f805	42		B
	nop			;f806	00		.
	ld b,e			;f807	43		C
	nop			;f808	00		.
	ld b,h			;f809	44		D
	nop			;f80a	00		.
	ld b,l			;f80b	45		E
	nop			;f80c	00		.
	ld b,(hl)		;f80d	46		F
	nop			;f80e	00		.
	ld b,a			;f80f	47		G
	jr nz,lf852h		;f810	20 40		  @
	jr nz,lf855h		;f812	20 41		  A
	jr nz,lf858h		;f814	20 42		  B
	jr nz,lf85bh		;f816	20 43		  C
	jr nz,lf85eh		;f818	20 44		  D
	jr nz,lf861h		;f81a	20 45		  E
	jr nz,lf864h		;f81c	20 46		  F
	jr nz,lf867h		;f81e	20 47		  G
	ld b,b			;f820	40		@
	ld b,b			;f821	40		@
	ld b,b			;f822	40		@
	ld b,c			;f823	41		A
	ld b,b			;f824	40		@
	ld b,d			;f825	42		B
	ld b,b			;f826	40		@
	ld b,e			;f827	43		C
	ld b,b			;f828	40		@
	ld b,h			;f829	44		D
	ld b,b			;f82a	40		@
	ld b,l			;f82b	45		E
	ld b,b			;f82c	40		@
	ld b,(hl)		;f82d	46		F
	ld b,b			;f82e	40		@
	ld b,a			;f82f	47		G
	ld h,b			;f830	60		`
	ld b,b			;f831	40		@
	ld h,b			;f832	60		`
	ld b,c			;f833	41		A
	ld h,b			;f834	60		`
	ld b,d			;f835	42		B
	ld h,b			;f836	60		`
	ld b,e			;f837	43		C
	ld h,b			;f838	60		`
	ld b,h			;f839	44		D
	ld h,b			;f83a	60		`
	ld b,l			;f83b	45		E
	ld h,b			;f83c	60		`
	ld b,(hl)		;f83d	46		F
	ld h,b			;f83e	60		`
	ld b,a			;f83f	47		G
	add a,b			;f840	80		.
	ld b,b			;f841	40		@
	add a,b			;f842	80		.
	ld b,c			;f843	41		A
	add a,b			;f844	80		.
	ld b,d			;f845	42		B
	add a,b			;f846	80		.
	ld b,e			;f847	43		C
	add a,b			;f848	80		.
	ld b,h			;f849	44		D
	add a,b			;f84a	80		.
	ld b,l			;f84b	45		E
	add a,b			;f84c	80		.
	ld b,(hl)		;f84d	46		F
	add a,b			;f84e	80		.
	ld b,a			;f84f	47		G
	and b			;f850	a0		.
	ld b,b			;f851	40		@
lf852h:
	and b			;f852	a0		.
	ld b,c			;f853	41		A
	and b			;f854	a0		.
lf855h:
	ld b,d			;f855	42		B
	and b			;f856	a0		.
	ld b,e			;f857	43		C
lf858h:
	and b			;f858	a0		.
	ld b,h			;f859	44		D
	and b			;f85a	a0		.
lf85bh:
	ld b,l			;f85b	45		E
	and b			;f85c	a0		.
	ld b,(hl)		;f85d	46		F
lf85eh:
	and b			;f85e	a0		.
	ld b,a			;f85f	47		G
	ret nz			;f860	c0		.
lf861h:
	ld b,b			;f861	40		@
	ret nz			;f862	c0		.
	ld b,c			;f863	41		A
lf864h:
	ret nz			;f864	c0		.
	ld b,d			;f865	42		B
	ret nz			;f866	c0		.
lf867h:
	ld b,e			;f867	43		C
	ret nz			;f868	c0		.
	ld b,h			;f869	44		D
	ret nz			;f86a	c0		.
	ld b,l			;f86b	45		E
	ret nz			;f86c	c0		.
	ld b,(hl)		;f86d	46		F
	ret nz			;f86e	c0		.
	ld b,a			;f86f	47		G
	ret po			;f870	e0		.
	ld b,b			;f871	40		@
	ret po			;f872	e0		.
	ld b,c			;f873	41		A
	ret po			;f874	e0		.
	ld b,d			;f875	42		B
	ret po			;f876	e0		.
	ld b,e			;f877	43		C
	ret po			;f878	e0		.
	ld b,h			;f879	44		D
	ret po			;f87a	e0		.
	ld b,l			;f87b	45		E
	ret po			;f87c	e0		.
	ld b,(hl)		;f87d	46		F
	ret po			;f87e	e0		.
	ld b,a			;f87f	47		G
	nop			;f880	00		.
	ld c,b			;f881	48		H
	nop			;f882	00		.
	ld c,c			;f883	49		I
	nop			;f884	00		.
	ld c,d			;f885	4a		J
	nop			;f886	00		.
	ld c,e			;f887	4b		K
	nop			;f888	00		.
	ld c,h			;f889	4c		L
	nop			;f88a	00		.
	ld c,l			;f88b	4d		M
	nop			;f88c	00		.
	ld c,(hl)		;f88d	4e		N
	nop			;f88e	00		.
	ld c,a			;f88f	4f		O
	jr nz,lf8dah		;f890	20 48		  H
	jr nz,lf8ddh		;f892	20 49		  I
	jr nz,lf8e0h		;f894	20 4a		  J
	jr nz,lf8e3h		;f896	20 4b		  K
	jr nz,lf8e6h		;f898	20 4c		  L
	jr nz,lf8e9h		;f89a	20 4d		  M
	jr nz,lf8ech		;f89c	20 4e		  N
	jr nz,lf8efh		;f89e	20 4f		  O
	ld b,b			;f8a0	40		@
	ld c,b			;f8a1	48		H
	ld b,b			;f8a2	40		@
	ld c,c			;f8a3	49		I
	ld b,b			;f8a4	40		@
	ld c,d			;f8a5	4a		J
	ld b,b			;f8a6	40		@
	ld c,e			;f8a7	4b		K
	ld b,b			;f8a8	40		@
	ld c,h			;f8a9	4c		L
	ld b,b			;f8aa	40		@
	ld c,l			;f8ab	4d		M
	ld b,b			;f8ac	40		@
	ld c,(hl)		;f8ad	4e		N
	ld b,b			;f8ae	40		@
	ld c,a			;f8af	4f		O
	ld h,b			;f8b0	60		`
	ld c,b			;f8b1	48		H
	ld h,b			;f8b2	60		`
	ld c,c			;f8b3	49		I
	ld h,b			;f8b4	60		`
	ld c,d			;f8b5	4a		J
	ld h,b			;f8b6	60		`
	ld c,e			;f8b7	4b		K
	ld h,b			;f8b8	60		`
	ld c,h			;f8b9	4c		L
	ld h,b			;f8ba	60		`
	ld c,l			;f8bb	4d		M
	ld h,b			;f8bc	60		`
	ld c,(hl)		;f8bd	4e		N
	ld h,b			;f8be	60		`
	ld c,a			;f8bf	4f		O
	add a,b			;f8c0	80		.
	ld c,b			;f8c1	48		H
	add a,b			;f8c2	80		.
	ld c,c			;f8c3	49		I
	add a,b			;f8c4	80		.
	ld c,d			;f8c5	4a		J
	add a,b			;f8c6	80		.
	ld c,e			;f8c7	4b		K
	add a,b			;f8c8	80		.
	ld c,h			;f8c9	4c		L
	add a,b			;f8ca	80		.
	ld c,l			;f8cb	4d		M
	add a,b			;f8cc	80		.
	ld c,(hl)		;f8cd	4e		N
	add a,b			;f8ce	80		.
	ld c,a			;f8cf	4f		O
	and b			;f8d0	a0		.
	ld c,b			;f8d1	48		H
	and b			;f8d2	a0		.
	ld c,c			;f8d3	49		I
	and b			;f8d4	a0		.
	ld c,d			;f8d5	4a		J
	and b			;f8d6	a0		.
	ld c,e			;f8d7	4b		K
	and b			;f8d8	a0		.
	ld c,h			;f8d9	4c		L
lf8dah:
	and b			;f8da	a0		.
	ld c,l			;f8db	4d		M
	and b			;f8dc	a0		.
lf8ddh:
	ld c,(hl)		;f8dd	4e		N
	and b			;f8de	a0		.
	ld c,a			;f8df	4f		O
lf8e0h:
	ret nz			;f8e0	c0		.
	ld c,b			;f8e1	48		H
	ret nz			;f8e2	c0		.
lf8e3h:
	ld c,c			;f8e3	49		I
	ret nz			;f8e4	c0		.
	ld c,d			;f8e5	4a		J
lf8e6h:
	ret nz			;f8e6	c0		.
	ld c,e			;f8e7	4b		K
	ret nz			;f8e8	c0		.
lf8e9h:
	ld c,h			;f8e9	4c		L
	ret nz			;f8ea	c0		.
	ld c,l			;f8eb	4d		M
lf8ech:
	ret nz			;f8ec	c0		.
	ld c,(hl)		;f8ed	4e		N
	ret nz			;f8ee	c0		.
lf8efh:
	ld c,a			;f8ef	4f		O
	ret po			;f8f0	e0		.
	ld c,b			;f8f1	48		H
	ret po			;f8f2	e0		.
	ld c,c			;f8f3	49		I
	ret po			;f8f4	e0		.
	ld c,d			;f8f5	4a		J
	ret po			;f8f6	e0		.
	ld c,e			;f8f7	4b		K
	ret po			;f8f8	e0		.
	ld c,h			;f8f9	4c		L
	ret po			;f8fa	e0		.
	ld c,l			;f8fb	4d		M
	ret po			;f8fc	e0		.
	ld c,(hl)		;f8fd	4e		N
	ret po			;f8fe	e0		.
	ld c,a			;f8ff	4f		O
	nop			;f900	00		.
	ld d,b			;f901	50		P
	nop			;f902	00		.
	ld d,c			;f903	51		Q
	nop			;f904	00		.
	ld d,d			;f905	52		R
	nop			;f906	00		.
	ld d,e			;f907	53		S
	nop			;f908	00		.
	ld d,h			;f909	54		T
	nop			;f90a	00		.
	ld d,l			;f90b	55		U
	nop			;f90c	00		.
	ld d,(hl)		;f90d	56		V
	nop			;f90e	00		.
	ld d,a			;f90f	57		W
	jr nz,lf962h		;f910	20 50		  P
	jr nz,lf965h		;f912	20 51		  Q
	jr nz,lf968h		;f914	20 52		  R
	jr nz,lf96bh		;f916	20 53		  S
	jr nz,lf96eh		;f918	20 54		  T
	jr nz,lf971h		;f91a	20 55		  U
	jr nz,lf974h		;f91c	20 56		  V
	jr nz,lf977h		;f91e	20 57		  W
	ld b,b			;f920	40		@
	ld d,b			;f921	50		P
	ld b,b			;f922	40		@
	ld d,c			;f923	51		Q
	ld b,b			;f924	40		@
	ld d,d			;f925	52		R
	ld b,b			;f926	40		@
	ld d,e			;f927	53		S
	ld b,b			;f928	40		@
	ld d,h			;f929	54		T
	ld b,b			;f92a	40		@
	ld d,l			;f92b	55		U
	ld b,b			;f92c	40		@
	ld d,(hl)		;f92d	56		V
	ld b,b			;f92e	40		@
	ld d,a			;f92f	57		W
	ld h,b			;f930	60		`
	ld d,b			;f931	50		P
	ld h,b			;f932	60		`
	ld d,c			;f933	51		Q
	ld h,b			;f934	60		`
	ld d,d			;f935	52		R
	ld h,b			;f936	60		`
	ld d,e			;f937	53		S
	ld h,b			;f938	60		`
	ld d,h			;f939	54		T
	ld h,b			;f93a	60		`
	ld d,l			;f93b	55		U
	ld h,b			;f93c	60		`
	ld d,(hl)		;f93d	56		V
	ld h,b			;f93e	60		`
	ld d,a			;f93f	57		W
	add a,b			;f940	80		.
	ld d,b			;f941	50		P
	add a,b			;f942	80		.
	ld d,c			;f943	51		Q
	add a,b			;f944	80		.
	ld d,d			;f945	52		R
	add a,b			;f946	80		.
	ld d,e			;f947	53		S
	add a,b			;f948	80		.
	ld d,h			;f949	54		T
	add a,b			;f94a	80		.
	ld d,l			;f94b	55		U
	add a,b			;f94c	80		.
	ld d,(hl)		;f94d	56		V
	add a,b			;f94e	80		.
	ld d,a			;f94f	57		W
	and b			;f950	a0		.
	ld d,b			;f951	50		P
	and b			;f952	a0		.
	ld d,c			;f953	51		Q
	and b			;f954	a0		.
	ld d,d			;f955	52		R
	and b			;f956	a0		.
	ld d,e			;f957	53		S
	and b			;f958	a0		.
	ld d,h			;f959	54		T
	and b			;f95a	a0		.
	ld d,l			;f95b	55		U
	and b			;f95c	a0		.
	ld d,(hl)		;f95d	56		V
	and b			;f95e	a0		.
	ld d,a			;f95f	57		W
	ret nz			;f960	c0		.
	ld d,b			;f961	50		P
lf962h:
	ret nz			;f962	c0		.
	ld d,c			;f963	51		Q
	ret nz			;f964	c0		.
lf965h:
	ld d,d			;f965	52		R
	ret nz			;f966	c0		.
	ld d,e			;f967	53		S
lf968h:
	ret nz			;f968	c0		.
	ld d,h			;f969	54		T
	ret nz			;f96a	c0		.
lf96bh:
	ld d,l			;f96b	55		U
	ret nz			;f96c	c0		.
	ld d,(hl)		;f96d	56		V
lf96eh:
	ret nz			;f96e	c0		.
	ld d,a			;f96f	57		W
	ret po			;f970	e0		.
lf971h:
	ld d,b			;f971	50		P
	ret po			;f972	e0		.
	ld d,c			;f973	51		Q
lf974h:
	ret po			;f974	e0		.
	ld d,d			;f975	52		R
	ret po			;f976	e0		.
lf977h:
	ld d,e			;f977	53		S
	ret po			;f978	e0		.
	ld d,h			;f979	54		T
	ret po			;f97a	e0		.
	ld d,l			;f97b	55		U
	ret po			;f97c	e0		.
	ld d,(hl)		;f97d	56		V
	ret po			;f97e	e0		.
	ld d,a			;f97f	57		W
	di			;f980	f3		.
	ld a,007h		;f981	3e 07		> .
	set 3,a			;f983	cb df		. .
	out (000h),a		;f985	d3 00		. .
	ld hl,00000h		;f987	21 00 00	! . .
	ld (0f9a4h),hl		;f98a	22 a4 f9	" . .
	ld d,05fh		;f98d	16 5f		. _
lf98fh:
	call sub_f9e4h		;f98f	cd e4 f9	. . .
	dec d			;f992	15		.
	jr nz,lf98fh		;f993	20 fa		  .
lf995h:
	ld e,080h		;f995	1e 80		. .
lf997h:
	ld d,0c0h		;f997	16 c0		. .
	call sub_f9e4h		;f999	cd e4 f9	. . .
	ld hl,lf800h		;f99c	21 00 f8	! . .
lf99fh:
	ld c,(hl)		;f99f	4e		N
	inc hl			;f9a0	23		#
	ld b,(hl)		;f9a1	46		F
	push hl			;f9a2	e5		.
	ld hl,00020h		;f9a3	21 20 00	!   .
	add hl,bc		;f9a6	09		.
lf9a7h:
	in a,(000h)		;f9a7	db 00		. .
	bit 0,a			;f9a9	cb 47		. G
	jr nz,lf9a7h		;f9ab	20 fa		  .
	bit 1,a			;f9ad	cb 4f		. O
	jr z,lf9b9h		;f9af	28 08		( .
	ld a,e			;f9b1	7b		{
	xor 0ffh		;f9b2	ee ff		. .
	ld b,a			;f9b4	47		G
	ld a,(hl)		;f9b5	7e		~
	and b			;f9b6	a0		.
	jr lf9bbh		;f9b7	18 02		. .
lf9b9h:
	ld a,(hl)		;f9b9	7e		~
	or e			;f9ba	b3		.
lf9bbh:
	ld (hl),a		;f9bb	77		w
	pop hl			;f9bc	e1		.
	inc hl			;f9bd	23		#
	dec d			;f9be	15		.
	jr nz,lf99fh		;f9bf	20 de		  .
	rr e			;f9c1	cb 1b		. .
	jr nc,lf997h		;f9c3	30 d2		0 .
	ld a,(0f9a4h)		;f9c5	3a a4 f9	: . .
	inc a			;f9c8	3c		<
	ld (0f9a4h),a		;f9c9	32 a4 f9	2 . .
	cp 020h			;f9cc	fe 20		.  
	jr nz,lf995h		;f9ce	20 c5		  .
	ld a,000h		;f9d0	3e 00		> .
	out (000h),a		;f9d2	d3 00		. .
lf9d4h:
	ld b,004h		;f9d4	06 04		. .
lf9d6h:
	ld c,0ffh		;f9d6	0e ff		. .
lf9d8h:
	ld a,0ffh		;f9d8	3e ff		> .
lf9dah:
	dec a			;f9da	3d		=
	jr nz,lf9dah		;f9db	20 fd		  .
	dec c			;f9dd	0d		.
	jr nz,lf9d8h		;f9de	20 f8		  .
	djnz lf9d6h		;f9e0	10 f4		. .
	ei			;f9e2	fb		.
	ret			;f9e3	c9		.
sub_f9e4h:
	in a,(000h)		;f9e4	db 00		. .
	bit 0,a			;f9e6	cb 47		. G
	jr nz,sub_f9e4h		;f9e8	20 fa		  .
	ld a,004h		;f9ea	3e 04		> .
lf9ech:
	dec a			;f9ec	3d		=
	jr nz,lf9ech		;f9ed	20 fd		  .
	in a,(000h)		;f9ef	db 00		. .
	bit 0,a			;f9f1	cb 47		. G
	jr nz,sub_f9e4h		;f9f3	20 ef		  .
	ld b,004h		;f9f5	06 04		. .
lf9f7h:
	ld a,0bbh		;f9f7	3e bb		> .
lf9f9h:
	dec a			;f9f9	3d		=
	jr nz,lf9f9h		;f9fa	20 fd		  .
	djnz lf9f7h		;f9fc	10 f9		. .
	ret			;f9fe	c9		.
	di			;f9ff	f3		.
	ld a,(0f982h)		;fa00	3a 82 f9	: . .
	set 3,a			;fa03	cb df		. .
	out (000h),a		;fa05	d3 00		. .
	res 3,a			;fa07	cb 9f		. .
	out (000h),a		;fa09	d3 00		. .
	jr lf9d4h		;fa0b	18 c7		. .
	ld a,000h		;fa0d	3e 00		> .
	ld hl,09800h		;fa0f	21 00 98	! . .
	ld b,080h		;fa12	06 80		. .
lfa14h:
	ld c,0c0h		;fa14	0e c0		. .
lfa16h:
	ld (hl),a		;fa16	77		w
	inc hl			;fa17	23		#
	dec c			;fa18	0d		.
	jr nz,lfa16h		;fa19	20 fb		  .
	dec b			;fa1b	05		.
	jr nz,lfa14h		;fa1c	20 f6		  .
	ret			;fa1e	c9		.
lfa1fh:
	nop			;fa1f	00		.
	ld de,09800h		;fa20	11 00 98	. . .
	ld c,000h		;fa23	0e 00		. .
lfa25h:
	ld b,0c0h		;fa25	06 c0		. .
lfa27h:
	call sub_fa51h		;fa27	cd 51 fa	. Q .
	dec b			;fa2a	05		.
	call sub_fa51h		;fa2b	cd 51 fa	. Q .
	ld a,(hl)		;fa2e	7e		~
	cp 003h			;fa2f	fe 03		. .
	jr z,lfa46h		;fa31	28 13		( .
	cp 002h			;fa33	fe 02		. .
	jr nz,lfa3bh		;fa35	20 04		  .
	ld a,003h		;fa37	3e 03		> .
	jr lfa45h		;fa39	18 0a		. .
lfa3bh:
	cp 001h			;fa3b	fe 01		. .
	jr nz,lfa43h		;fa3d	20 04		  .
	ld a,030h		;fa3f	3e 30		> 0
	jr lfa45h		;fa41	18 02		. .
lfa43h:
	ld a,033h		;fa43	3e 33		> 3
lfa45h:
	ld (de),a		;fa45	12		.
lfa46h:
	ld a,000h		;fa46	3e 00		> .
	ld (hl),a		;fa48	77		w
	inc de			;fa49	13		.
	dec b			;fa4a	05		.
	jr nz,lfa27h		;fa4b	20 da		  .
	inc c			;fa4d	0c		.
	jr nz,lfa25h		;fa4e	20 d5		  .
	ret			;fa50	c9		.
sub_fa51h:
	push bc			;fa51	c5		.
	ld a,0c0h		;fa52	3e c0		> .
	sub b			;fa54	90		.
	ccf			;fa55	3f		?
	jr nc,lfa62h		;fa56	30 0a		0 .
	call 02609h		;fa58	cd 09 26	. . &
	ld b,a			;fa5b	47		G
	inc b			;fa5c	04		.
	ld a,(hl)		;fa5d	7e		~
lfa5eh:
	rlca			;fa5e	07		.
	djnz lfa5eh		;fa5f	10 fd		. .
	rra			;fa61	1f		.
lfa62h:
	ld hl,lfa1fh		;fa62	21 1f fa	! . .
	rl (hl)			;fa65	cb 16		. .
	pop bc			;fa67	c1		.
	ret			;fa68	c9		.
	ld hl,04000h		;fa69	21 00 40	! . @
	ld bc,01800h		;fa6c	01 00 18	. . .
lfa6fh:
	ld a,(hl)		;fa6f	7e		~
	xor 0ffh		;fa70	ee ff		. .
	ld (hl),a		;fa72	77		w
	inc hl			;fa73	23		#
	dec bc			;fa74	0b		.
	ld a,b			;fa75	78		x
	or c			;fa76	b1		.
	jr nz,lfa6fh		;fa77	20 f6		  .
	ret			;fa79	c9		.
	ld hl,04000h		;fa7a	21 00 40	! . @
	ld d,0c0h		;fa7d	16 c0		. .
lfa7fh:
	ld e,020h		;fa7f	1e 20		.  
lfa81h:
	ld b,008h		;fa81	06 08		. .
	ld a,(hl)		;fa83	7e		~
lfa84h:
	bit 0,a			;fa84	cb 47		. G
	jr z,lfa8ch		;fa86	28 04		( .
	set 7,c			;fa88	cb f9		. .
	jr lfa8eh		;fa8a	18 02		. .
lfa8ch:
	res 7,c			;fa8c	cb b9		. .
lfa8eh:
	rra			;fa8e	1f		.
	rl c			;fa8f	cb 11		. .
	djnz lfa84h		;fa91	10 f1		. .
	ld (hl),c		;fa93	71		q
	inc hl			;fa94	23		#
	dec e			;fa95	1d		.
	jr nz,lfa81h		;fa96	20 e9		  .
	dec hl			;fa98	2b		+
	ld bc,0001fh		;fa99	01 1f 00	. . .
lfa9ch:
	ld a,(hl)		;fa9c	7e		~
	add a,000h		;fa9d	c6 00		. .
	sbc hl,bc		;fa9f	ed 42		. B
	ld e,(hl)		;faa1	5e		^
	ld (hl),a		;faa2	77		w
	add hl,bc		;faa3	09		.
	ld (hl),e		;faa4	73		s
	dec hl			;faa5	2b		+
	dec bc			;faa6	0b		.
	dec bc			;faa7	0b		.
	ld a,c			;faa8	79		y
	cp 0ffh			;faa9	fe ff		. .
	jr nz,lfa9ch		;faab	20 ef		  .
	ld bc,00011h		;faad	01 11 00	. . .
	add hl,bc		;fab0	09		.
	dec d			;fab1	15		.
	jr nz,lfa7fh		;fab2	20 cb		  .
	ret			;fab4	c9		.
	di			;fab5	f3		.
	exx			;fab6	d9		.
	push hl			;fab7	e5		.
	push de			;fab8	d5		.
	push bc			;fab9	c5		.
	ld d,003h		;faba	16 03		. .
	ld a,00ch		;fabc	3e 0c		> .
	ld c,a			;fabe	4f		O
	sub d			;fabf	92		.
	ld b,000h		;fac0	06 00		. .
lfac2h:
	inc b			;fac2	04		.
	sub 003h		;fac3	d6 03		. .
	jr nz,lfac2h		;fac5	20 fb		  .
	ld a,d			;fac7	7a		z
	add a,b			;fac8	80		.
	ld e,a			;fac9	5f		_
	add a,b			;faca	80		.
	ld b,a			;facb	47		G
	ld hl,0ffffh		;facc	21 ff ff	! . .
	exx			;facf	d9		.
	ld ix,09800h		;fad0	dd 21 00 98	. ! . .
	ld hl,04000h		;fad4	21 00 40	! . @
	ld e,000h		;fad7	1e 00		. .
	ld b,000h		;fad9	06 00		. .
	ld d,080h		;fadb	16 80		. .
lfaddh:
	push hl			;fadd	e5		.
	push bc			;fade	c5		.
	bit 0,b			;fadf	cb 40		. @
	exx			;fae1	d9		.
	jr z,lfae8h		;fae2	28 04		( .
	ld h,0d0h		;fae4	26 d0		& .
	jr lfaeah		;fae6	18 02		. .
lfae8h:
	ld h,0a8h		;fae8	26 a8		& .
lfaeah:
	exx			;faea	d9		.
	call sub_fb04h		;faeb	cd 04 fb	. . .
	pop bc			;faee	c1		.
	pop hl			;faef	e1		.
	inc e			;faf0	1c		.
	inc b			;faf1	04		.
	jr z,lfafdh		;faf2	28 09		( .
	rrc d			;faf4	cb 0a		. .
	jr nc,lfaddh		;faf6	30 e5		0 .
	inc hl			;faf8	23		#
	ld d,080h		;faf9	16 80		. .
	jr lfaddh		;fafb	18 e0		. .
lfafdh:
	exx			;fafd	d9		.
	pop bc			;fafe	c1		.
	pop de			;faff	d1		.
	pop hl			;fb00	e1		.
	exx			;fb01	d9		.
	ei			;fb02	fb		.
	ret			;fb03	c9		.
sub_fb04h:
	ld bc,00107h		;fb04	01 07 01	. . .
	ld a,(sub_fb04h+1)	;fb07	3a 05 fb	: . .
	cp 007h			;fb0a	fe 07		. .
	jr nz,lfb17h		;fb0c	20 09		  .
	ld b,002h		;fb0e	06 02		. .
lfb10h:
	ld a,(sub_fb04h+1)	;fb10	3a 05 fb	: . .
	cp 007h			;fb13	fe 07		. .
	jr z,lfb61h		;fb15	28 4a		( J
lfb17h:
	ld a,(ix+000h)		;fb17	dd 7e 00	. ~ .
	bit 0,h			;fb1a	cb 44		. D
	jr nz,lfb28h		;fb1c	20 0a		  .
	srl a			;fb1e	cb 3f		. ?
	srl a			;fb20	cb 3f		. ?
	srl a			;fb22	cb 3f		. ?
	srl a			;fb24	cb 3f		. ?
	jr lfb2ah		;fb26	18 02		. .
lfb28h:
	inc ix			;fb28	dd 23		. #
lfb2ah:
	and 00fh		;fb2a	e6 0f		. .
	sub c			;fb2c	91		.
	jr nc,lfb34h		;fb2d	30 05		0 .
lfb2fh:
	ld a,d			;fb2f	7a		z
	or (hl)			;fb30	b6		.
	ld (hl),a		;fb31	77		w
	jr lfb3fh		;fb32	18 0b		. .
lfb34h:
	sub b			;fb34	90		.
	jr nc,lfb3bh		;fb35	30 04		0 .
	bit 0,e			;fb37	cb 43		. C
	jr nz,lfb2fh		;fb39	20 f4		  .
lfb3bh:
	ld a,d			;fb3b	7a		z
	cpl			;fb3c	2f		/
	and (hl)		;fb3d	a6		.
	ld (hl),a		;fb3e	77		w
lfb3fh:
	inc e			;fb3f	1c		.
	inc h			;fb40	24		$
	ld a,h			;fb41	7c		|
	and 007h		;fb42	e6 07		. .
	jr nz,lfb10h		;fb44	20 ca		  .
	ld a,l			;fb46	7d		}
	and 0e0h		;fb47	e6 e0		. .
	cp 0e0h			;fb49	fe e0		. .
	jr z,lfb57h		;fb4b	28 0a		( .
	ld a,020h		;fb4d	3e 20		>  
	add a,l			;fb4f	85		.
	ld l,a			;fb50	6f		o
	ld a,h			;fb51	7c		|
	sub 008h		;fb52	d6 08		. .
	ld h,a			;fb54	67		g
	jr lfb10h		;fb55	18 b9		. .
lfb57h:
	ld a,h			;fb57	7c		|
	cp 058h			;fb58	fe 58		. X
	ret z			;fb5a	c8		.
	ld a,l			;fb5b	7d		}
	and 01fh		;fb5c	e6 1f		. .
	ld l,a			;fb5e	6f		o
	jr lfb10h		;fb5f	18 af		. .
lfb61h:
	ld a,(ix+000h)		;fb61	dd 7e 00	. ~ .
	bit 0,h			;fb64	cb 44		. D
	jr nz,lfb72h		;fb66	20 0a		  .
	srl a			;fb68	cb 3f		. ?
	srl a			;fb6a	cb 3f		. ?
	srl a			;fb6c	cb 3f		. ?
	srl a			;fb6e	cb 3f		. ?
	jr lfb74h		;fb70	18 02		. .
lfb72h:
	inc ix			;fb72	dd 23		. #
lfb74h:
	and 00fh		;fb74	e6 0f		. .
	exx			;fb76	d9		.
	inc l			;fb77	2c		,
	cp d			;fb78	ba		.
	jp p,lfb7fh		;fb79	f2 7f fb	. . .
	exx			;fb7c	d9		.
	jr lfb2fh		;fb7d	18 b0		. .
lfb7fh:
	cp c			;fb7f	b9		.
	jp m,lfb86h		;fb80	fa 86 fb	. . .
	exx			;fb83	d9		.
	jr lfb3bh		;fb84	18 b5		. .
lfb86h:
	cp e			;fb86	bb		.
	jp m,lfbb3h		;fb87	fa b3 fb	. . .
	cp b			;fb8a	b8		.
	jp m,lfba0h		;fb8b	fa a0 fb	. . .
	bit 0,l			;fb8e	cb 45		. E
	jr z,lfb99h		;fb90	28 07		( .
	bit 2,h			;fb92	cb 54		. T
	exx			;fb94	d9		.
	jr z,lfb3bh		;fb95	28 a4		( .
	jr lfb2fh		;fb97	18 96		. .
lfb99h:
	bit 3,h			;fb99	cb 5c		. \
	exx			;fb9b	d9		.
	jr z,lfb3bh		;fb9c	28 9d		( .
	jr lfb2fh		;fb9e	18 8f		. .
lfba0h:
	bit 0,l			;fba0	cb 45		. E
	jr z,lfbabh		;fba2	28 07		( .
	bit 4,h			;fba4	cb 64		. d
	exx			;fba6	d9		.
	jr z,lfb3bh		;fba7	28 92		( .
	jr lfb2fh		;fba9	18 84		. .
lfbabh:
	bit 5,h			;fbab	cb 6c		. l
	exx			;fbad	d9		.
	jr z,lfb3bh		;fbae	28 8b		( .
	jp lfb2fh		;fbb0	c3 2f fb	. / .
lfbb3h:
	bit 0,l			;fbb3	cb 45		. E
	jr z,lfbc0h		;fbb5	28 09		( .
	bit 6,h			;fbb7	cb 74		. t
	exx			;fbb9	d9		.
	jp z,lfb3bh		;fbba	ca 3b fb	. ; .
	jp lfb2fh		;fbbd	c3 2f fb	. / .
lfbc0h:
	bit 7,h			;fbc0	cb 7c		. |
	exx			;fbc2	d9		.
	jp z,lfb3bh		;fbc3	ca 3b fb	. ; .
	jp lfb2fh		;fbc6	c3 2f fb	. / .
	inc bc			;fbc9	03		.
	inc c			;fbca	0c		.
	nop			;fbcb	00		.
	ld bc,00704h		;fbcc	01 04 07	. . .
	ld (bc),a		;fbcf	02		.
	dec b			;fbd0	05		.
	rlca			;fbd1	07		.
	inc bc			;fbd2	03		.
	ld b,007h		;fbd3	06 07		. .
	ld bc,0070ah		;fbd5	01 0a 07	. . .
	ld (bc),a		;fbd8	02		.
	dec bc			;fbd9	0b		.
	rlca			;fbda	07		.
	inc bc			;fbdb	03		.
	inc c			;fbdc	0c		.
	rlca			;fbdd	07		.
	inc b			;fbde	04		.
	dec c			;fbdf	0d		.
	rlca			;fbe0	07		.
	dec b			;fbe1	05		.
	ld c,007h		;fbe2	0e 07		. .
	add hl,bc		;fbe4	09		.
	inc c			;fbe5	0c		.
	rlca			;fbe6	07		.
	ld a,(bc)		;fbe7	0a		.
	dec c			;fbe8	0d		.
	rlca			;fbe9	07		.
	dec bc			;fbea	0b		.
	ld c,007h		;fbeb	0e 07		. .
	inc bc			;fbed	03		.
	inc c			;fbee	0c		.
	ld c,0f3h		;fbef	0e f3		. .
	ld b,0c0h		;fbf1	06 c0		. .
	jp 00a05h		;fbf3	c3 05 0a	. . .
	ld de,07d00h		;fbf6	11 00 7d	. . }
	ld hl,04000h		;fbf9	21 00 40	! . @
	ld bc,01b00h		;fbfc	01 00 1b	. . .
	ldir			;fbff	ed b0		. .
	ret			;fc01	c9		.
	ld hl,07d00h		;fc02	21 00 7d	! . }
	ld de,04000h		;fc05	11 00 40	. . @
	ld bc,01b00h		;fc08	01 00 1b	. . .
	ldir			;fc0b	ed b0		. .
	ret			;fc0d	c9		.
	ld de,0fd00h		;fc0e	11 00 fd	. . .
	push de			;fc11	d5		.
	ld bc,00300h		;fc12	01 00 03	. . .
	ld hl,03c00h		;fc15	21 00 3c	! . <
	inc h			;fc18	24		$
lfc19h:
	ld a,(hl)		;fc19	7e		~
	and a			;fc1a	a7		.
	rra			;fc1b	1f		.
	or (hl)			;fc1c	b6		.
	ld (de),a		;fc1d	12		.
	inc hl			;fc1e	23		#
	inc de			;fc1f	13		.
	dec c			;fc20	0d		.
	jr nz,lfc19h		;fc21	20 f6		  .
	djnz lfc19h		;fc23	10 f4		. .
	pop hl			;fc25	e1		.
	dec h			;fc26	25		%
	ld (05c36h),hl		;fc27	22 36 5c	" 6 \
	ret			;fc2a	c9		.
	ld hl,00101h		;fc2b	21 01 01	! . .
lfc2eh:
	ld d,h			;fc2e	54		T
	ld e,l			;fc2f	5d		]
	call sub_fc71h		;fc30	cd 71 fc	. q .
	jr z,lfc7dh		;fc33	28 48		( H
	dec d			;fc35	15		.
	dec e			;fc36	1d		.
	call sub_fc71h		;fc37	cd 71 fc	. q .
	jr nz,lfc7dh		;fc3a	20 41		  A
	inc d			;fc3c	14		.
	call sub_fc71h		;fc3d	cd 71 fc	. q .
	jr nz,lfc7dh		;fc40	20 3b		  ;
	inc d			;fc42	14		.
	call sub_fc71h		;fc43	cd 71 fc	. q .
	jr nz,lfc7dh		;fc46	20 35		  5
	inc e			;fc48	1c		.
	call sub_fc71h		;fc49	cd 71 fc	. q .
	jr nz,lfc7dh		;fc4c	20 2f		  /
	inc e			;fc4e	1c		.
	call sub_fc71h		;fc4f	cd 71 fc	. q .
	jr nz,lfc7dh		;fc52	20 29		  )
	dec d			;fc54	15		.
	call sub_fc71h		;fc55	cd 71 fc	. q .
	jr nz,lfc7dh		;fc58	20 23		  #
	dec d			;fc5a	15		.
	call sub_fc71h		;fc5b	cd 71 fc	. q .
	jr nz,lfc7dh		;fc5e	20 1d		  .
	dec e			;fc60	1d		.
	call sub_fc71h		;fc61	cd 71 fc	. q .
	jr nz,lfc7dh		;fc64	20 17		  .
	ld b,h			;fc66	44		D
	ld c,l			;fc67	4d		M
	ld a,000h		;fc68	3e 00		> .
	push hl			;fc6a	e5		.
	call sub_fc8ch		;fc6b	cd 8c fc	. . .
	pop hl			;fc6e	e1		.
	jr lfc7dh		;fc6f	18 0c		. .
sub_fc71h:
	ld b,d			;fc71	42		B
	ld c,e			;fc72	4b		K
	ld a,0ffh		;fc73	3e ff		> .
	push hl			;fc75	e5		.
	push de			;fc76	d5		.
	call sub_fc8ch		;fc77	cd 8c fc	. . .
	pop de			;fc7a	d1		.
	pop hl			;fc7b	e1		.
	ret			;fc7c	c9		.
lfc7dh:
	inc h			;fc7d	24		$
	ld a,h			;fc7e	7c		|
	cp 0ffh			;fc7f	fe ff		. .
	jr nz,lfc2eh		;fc81	20 ab		  .
	ld h,001h		;fc83	26 01		& .
	inc l			;fc85	2c		,
	ld a,l			;fc86	7d		}
	cp 0bfh			;fc87	fe bf		. .
	jr nz,lfc2eh		;fc89	20 a3		  .
	ret			;fc8b	c9		.
sub_fc8ch:
	push af			;fc8c	f5		.
	add a,000h		;fc8d	c6 00		. .
	ld d,000h		;fc8f	16 00		. .
	ld e,c			;fc91	59		Y
	rl e			;fc92	cb 13		. .
	rl d			;fc94	cb 12		. .
	ld hl,lf800h		;fc96	21 00 f8	! . .
	add hl,de		;fc99	19		.
	ld e,(hl)		;fc9a	5e		^
	inc hl			;fc9b	23		#
	ld d,(hl)		;fc9c	56		V
	ld a,b			;fc9d	78		x
lfc9eh:
	sub 008h		;fc9e	d6 08		. .
	jr c,lfca5h		;fca0	38 03		8 .
	inc de			;fca2	13		.
	jr lfc9eh		;fca3	18 f9		. .
lfca5h:
	add a,008h		;fca5	c6 08		. .
	ld b,008h		;fca7	06 08		. .
	ld h,a			;fca9	67		g
	ld a,(de)		;fcaa	1a		.
	ld l,a			;fcab	6f		o
	ld a,h			;fcac	7c		|
lfcadh:
	inc a			;fcad	3c		<
	dec a			;fcae	3d		=
	jr z,lfcb7h		;fcaf	28 06		( .
	dec a			;fcb1	3d		=
	dec b			;fcb2	05		.
	rlc l			;fcb3	cb 05		. .
	jr lfcadh		;fcb5	18 f6		. .
lfcb7h:
	pop af			;fcb7	f1		.
	cp 000h			;fcb8	fe 00		. .
	jr nz,lfcc0h		;fcba	20 04		  .
	res 7,l			;fcbc	cb bd		. .
	jr lfccbh		;fcbe	18 0b		. .
lfcc0h:
	cp 001h			;fcc0	fe 01		. .
	jr nz,lfcc8h		;fcc2	20 04		  .
	set 7,l			;fcc4	cb fd		. .
	jr lfccbh		;fcc6	18 03		. .
lfcc8h:
	bit 7,l			;fcc8	cb 7d		. }
	ret			;fcca	c9		.
lfccbh:
	rlc l			;fccb	cb 05		. .
	djnz lfccbh		;fccd	10 fc		. .
	ld a,l			;fccf	7d		}
	ld (de),a		;fcd0	12		.
	ret			;fcd1	c9		.
