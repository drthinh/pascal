.section .text.TProfileOverride_Create,"ax",@progbits
.globl TProfileOverride_Create
TProfileOverride_Create:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rsi, %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %r15
	movq -8(%rbp), %r15
	addq $8, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $16, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $24, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $32, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $40, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $48, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	xorl %eax, %eax
	movq -8(%rbp), %rcx
	addq $56, %rcx
	movl %eax, (%rcx)
	movq -8(%rbp), %rcx
	addq $60, %rcx
	movl %eax, (%rcx)
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $64, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $72, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $80, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $88, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
.Lexit0:
	leave
	ret
.type TProfileOverride_Create, @function
.section .text.TProfileOverride_Destroy,"ax",@progbits
.globl TProfileOverride_Destroy
TProfileOverride_Destroy:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	movq %rdi, -8(%rbp)
	movq %rdi, %rax
	leaq 88(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 80(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 72(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 64(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
.Lexit1:
	leave
	ret
.type TProfileOverride_Destroy, @function
.section .text.TProjectCfg_Create,"ax",@progbits
.globl TProjectCfg_Create
TProjectCfg_Create:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	movq %rdi, -8(%rbp)
	leaq __s1 + 24(%rip), %rax
	pushq %r15
	movq %rdi, %r15
	addq $112, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s2 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $120, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $128, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $136, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $144, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $96, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $104, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s3 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $152, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s3 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $160, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $168, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	leaq __s0 + 24(%rip), %rax
	pushq %r15
	movq -8(%rbp), %r15
	addq $176, %r15
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq (%r15), %rdi
	callq _StringRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	xorl %eax, %eax
	movq -8(%rbp), %rcx
	addq $184, %rcx
	movl %eax, (%rcx)
	movq -8(%rbp), %rcx
	addq $188, %rcx
	movl %eax, (%rcx)
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $208, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $216, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $224, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $232, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $240, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $248, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $256, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $264, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $272, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $280, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $288, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %r15
	movq -8(%rbp), %r15
	addq $296, %r15
	pushq %rax
	movq (%r15), %rdi
	callq _ClassRelease
	popq %rax
	movq %rax, (%r15)
	popq %r15
	movq -8(%rbp), %rdx
	addq $304, %rdx
	pushq %rdx
	xorl %eax, %eax
	popq %rdx
	pushq %rdx
	subq $8, %rsp
	movq %rax, %rsi
	movq (%rdx), %rdi
	movl $8, %edx
	leaq _DynElemsClass(%rip), %rcx
	callq _DynArraySetLengthM
	addq $8, %rsp
	popq %rdx
	movq %rax, (%rdx)
.Lexit2:
	leave
	ret
.type TProjectCfg_Create, @function
.section .text.TProjectCfg_Destroy,"ax",@progbits
.globl TProjectCfg_Destroy
TProjectCfg_Destroy:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %rbx, -32(%rbp)
	movq %r14, -40(%rbp)
	movq %rdi, -8(%rbp)
	xorl %ebx, %ebx
	xorl %eax, %eax
	movq %rdi, %rcx
	addq $304, %rcx
	movq (%rcx), %rax
	movq %rax, %rdi
	callq _DynArrayLength
	decq %rax
	movq %rax, %r14
	movq %rbx, %rax
	movq %r14, %rcx
	cmpq %rcx, %rax
	jg .Lfend14
.Lfbody11:
	movq -8(%rbp), %rcx
	addq $304, %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rbx, %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail15
	cmpq -8(%rcx), %rax
	jb .Lrngok16
.Lrngfail15:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok16:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq %rax, %rdx
	pushq %rdx
	movq (%rdx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rdx
	movq $0, (%rdx)
.Lfnext12:
	movq %rbx, %rax
	movq %r14, %rcx
	cmpq %rcx, %rax
	je .Lflast13
	incq %rax
	movq %rax, %rbx
	jmp .Lfbody11
.Lflast13:
	incq %rax
	movq %rax, %rbx
.Lfend14:
	movq -8(%rbp), %rdx
	addq $304, %rdx
	pushq %rdx
	xorl %eax, %eax
	popq %rdx
	pushq %rdx
	subq $8, %rsp
	movq %rax, %rsi
	movq (%rdx), %rdi
	movl $8, %edx
	leaq _DynElemsClass(%rip), %rcx
	callq _DynArraySetLengthM
	addq $8, %rsp
	popq %rdx
	movq %rax, (%rdx)
	movq -8(%rbp), %rax
	leaq 296(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 288(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 280(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 272(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 264(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 136(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 256(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 248(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 240(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 232(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 224(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 216(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
	movq -8(%rbp), %rax
	leaq 208(%rax), %rax
	pushq %rax
	movq (%rax), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq $0, (%rax)
.Lexit10:
	movq -32(%rbp), %rbx
	movq -40(%rbp), %r14
	leave
	ret
.type TProjectCfg_Destroy, @function
.section .text.TProjectCfg_FindProfile,"ax",@progbits
.globl TProjectCfg_FindProfile
TProjectCfg_FindProfile:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %rbx, -48(%rbp)
	movq %r14, -56(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	xorl %ebx, %ebx
	movq %rdi, %rcx
	addq $304, %rcx
	movq (%rcx), %rax
	movq %rax, %rdi
	callq _DynArrayLength
	decq %rax
	movq %rax, %r14
	movq %rbx, %rax
	movq %r14, %rcx
	cmpq %rcx, %rax
	jg .Lfend32
.Lfbody29:
	subq $32, %rsp
	movq -8(%rbp), %rcx
	addq $304, %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rbx, %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail35
	cmpq -8(%rcx), %rax
	jb .Lrngok36
.Lrngfail35:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok36:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rcx
	leaq 8(%rcx), %rcx
	movq (%rcx), %rax
	movq %rax, (%rsp)
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testq %rax, %rax
	je .Lifend34
.Lthen33:
	movq -8(%rbp), %rcx
	addq $304, %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rbx, %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail37
	cmpq -8(%rcx), %rax
	jb .Lrngok38
.Lrngfail37:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok38:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	jmp .Lexit28
.Lifend34:
.Lfnext30:
	movq %rbx, %rax
	movq %r14, %rcx
	cmpq %rcx, %rax
	je .Lflast31
	incq %rax
	movq %rax, %rbx
	jmp .Lfbody29
.Lflast31:
	incq %rax
	movq %rax, %rbx
.Lfend32:
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq $0, -24(%rbp)
.Lexit28:
	movq -24(%rbp), %rax
	movq -48(%rbp), %rbx
	movq -56(%rbp), %r14
	leave
	ret
.type TProjectCfg_FindProfile, @function
.section .text.TProjectCfg_EnsureProfile,"ax",@progbits
.globl TProjectCfg_EnsureProfile
TProjectCfg_EnsureProfile:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %r14, -40(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	xorl %r14d, %r14d
	movq %rsi, %rax
	pushq %rax
	movq %rdi, %r10
	popq %rsi
	callq TProjectCfg_FindProfile
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	testq %rax, %rax
	jne .Lexit46
.Lifend48:
	movl $96, %edi
	leaq _FieldCleanup_TProfileOverride(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_TProfileOverride(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movq %rbx, %rdi
	subq $8, %rsp
	callq TProfileOverride_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	movq -8(%rbp), %rcx
	addq $304, %rcx
	movq (%rcx), %rax
	movq %rax, %rdi
	callq _DynArrayLength
	movq %rax, %r14
	movq -8(%rbp), %rdx
	addq $304, %rdx
	pushq %rdx
	movq %r14, %rax
	addq $1, %rax
	popq %rdx
	pushq %rdx
	subq $8, %rsp
	movq %rax, %rsi
	movq (%rdx), %rdi
	movl $8, %edx
	leaq _DynElemsClass(%rip), %rcx
	callq _DynArraySetLengthM
	addq $8, %rsp
	popq %rdx
	movq %rax, (%rdx)
	movq %r14, %rax
	movq -8(%rbp), %rcx
	movq 304(%rcx), %rcx
	testq %rcx, %rcx
	je .Lrngfail49
	cmpq -8(%rcx), %rax
	jb .Lrngok50
.Lrngfail49:
	callq _Raise_RangeError
.Lrngok50:
	movq %rax, -64(%rbp)
	movq -24(%rbp), %rax
	pushq %rax
	movq -64(%rbp), %rax
	movq -8(%rbp), %rcx
	movq 304(%rcx), %rcx
	testq %rcx, %rcx
	je .Lrngfail51
	cmpq -8(%rcx), %rax
	jb .Lrngok52
.Lrngfail51:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok52:
	imulq $8, %rax
	addq %rcx, %rax
	movq %rax, %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _ClassAddRef
	movq (%rsp), %rcx
	movq (%rcx), %rdi
	callq _ClassRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
.Lexit46:
	movq -24(%rbp), %rax
	movq -40(%rbp), %r14
	leave
	ret
.type TProjectCfg_EnsureProfile, @function
.section .text.TListEnumerator_String_Create,"ax",@progbits
.weak TListEnumerator_String_Create
TListEnumerator_String_Create:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %rbx, -32(%rbp)
	movq %r14, -40(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, %rbx
	movq %rdx, %r14
	movq %rbx, %rax
	pushq %rax
	movq %rdi, %rcx
	popq %rax
	movq %rax, 8(%rcx)
	movl $1, %eax
	negq %rax
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movq %rax, 16(%rcx)
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movq %rax, 24(%rcx)
.Lexit54:
	movq -32(%rbp), %rbx
	movq -40(%rbp), %r14
	leave
	ret
.type TListEnumerator_String_Create, @function
.section .text.TListEnumerator_String_MoveNext,"ax",@progbits
.weak TListEnumerator_String_MoveNext
TListEnumerator_String_MoveNext:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %r13, -32(%rbp)
	movq %rbx, -24(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movb %al, %bl
	movq %rdi, %rcx
	movq 16(%rcx), %rax
	addq $1, %rax
	movq %rax, 16(%rcx)
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %r13
	movq 24(%rcx), %rax
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	setl %al
	movzbl %al, %eax
	movb %al, %bl
.Lexit56:
	movzbq %bl, %rax
	movq -24(%rbp), %rbx
	movq -32(%rbp), %r13
	leave
	ret
.type TListEnumerator_String_MoveNext, @function
.section .text.TListEnumerator_String_GetCurrent,"ax",@progbits
.weak TListEnumerator_String_GetCurrent
TListEnumerator_String_GetCurrent:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %r13, -40(%rbp)
	movq %rbx, -32(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	xorl %ebx, %ebx
	movq %rdi, %rcx
	movq 8(%rcx), %rax
	movq %rax, %r13
	movq 16(%rcx), %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movq %rax, %rbx
	movq %rax, %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
.Lexit58:
	movq -32(%rbp), %rbx
	movq -40(%rbp), %r13
	leave
	ret
.type TListEnumerator_String_GetCurrent, @function
.section .text.TList_String_Grow,"ax",@progbits
.weak TList_String_Grow
TList_String_Grow:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %r13, -48(%rbp)
	movq %rbx, -32(%rbp)
	movq %r14, -40(%rbp)
	movq %rdi, -8(%rbp)
	xorl %ebx, %ebx
	xorl %r14d, %r14d
	movq %rdi, %rcx
	movq 24(%rcx), %rax
	movq %rax, %r14
	testq %rax, %rax
	jne .Lelse66
.Lthen64:
	movl $4, %eax
	movq %rax, %rbx
	jmp .Lifend65
.Lelse66:
	movq %r14, %rax
	imulq $2, %rax, %rax
	movq %rax, %rbx
.Lifend65:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %r13
	movl $8, %eax
	movq %rax, %rcx
	movq %r13, %rax
	imulq %rcx, %rax
	movq %rax, %rsi
	popq %rdi
	callq _BlaiseReallocMem
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movq %rax, 8(%rcx)
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %r13
	movq %r14, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	pushq %rax
	movq %rbx, %rax
	movq %r14, %rcx
	subq %rcx, %rax
	movq %rax, %r13
	movl $8, %eax
	movq %rax, %rcx
	movq %r13, %rax
	imulq %rcx, %rax
	movq %rax, %rdx
	popq %rdi
	xorl %esi, %esi
	callq memset
	movq %rbx, %rax
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movq %rax, 24(%rcx)
.Lexit63:
	movq -32(%rbp), %rbx
	movq -40(%rbp), %r14
	movq -48(%rbp), %r13
	leave
	ret
.type TList_String_Grow, @function
.section .text.TList_String_From,"ax",@progbits
.weak TList_String_From
TList_String_From:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %r14, -48(%rbp)
	movq %r15, -56(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	xorl %r14d, %r14d
	movl $32, %edi
	leaq _FieldCleanup_TList_String(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_TList_String(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	xorl %eax, %eax
	movq %rax, %r14
	movq -16(%rbp), %rax
	movq %rax, %r15
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jg .Lfend77
.Lfbody74:
	movq -8(%rbp), %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movq -16(%rbp), %rax
	leaq 1(%rax), %r11
	popq %rax
	cmpq %r11, %rax
	jb .Lrngok78
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok78:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -24(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq TList_String_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lfnext75:
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	je .Lflast76
	incq %rax
	movq %rax, %r14
	jmp .Lfbody74
.Lflast76:
	incq %rax
	movq %rax, %r14
.Lfend77:
.Lexit73:
	movq -24(%rbp), %rax
	movq -48(%rbp), %r14
	movq -56(%rbp), %r15
	leave
	ret
.type TList_String_From, @function
.section .text.TList_String_Add,"ax",@progbits
.weak TList_String_Add
TList_String_Add:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %r13, -40(%rbp)
	movq %rbx, -32(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %ebx, %ebx
	movq %rsi, %rdi
	callq _StringAddRef
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %r13
	movq 24(%rcx), %rax
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	jne .Lifend84
.Lthen83:
	movq -8(%rbp), %r10
	movq %r10, %rdi
	callq TList_String_Grow
.Lifend84:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %r13
	movq 16(%rcx), %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movq %rax, %rbx
	movq -16(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq %rbx, %rax
	pushq %rax
	movq (%rax), %rdi
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	incq %rax
	movq %rax, 16(%rcx)
.Lexit82:
	movq -16(%rbp), %rdi
	callq _StringRelease
	movq -32(%rbp), %rbx
	movq -40(%rbp), %r13
	leave
	ret
.type TList_String_Add, @function
.section .text.TList_String_Get,"ax",@progbits
.weak TList_String_Get
TList_String_Get:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %r13, -56(%rbp)
	movq %r14, -40(%rbp)
	movq %r15, -48(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, %r14
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	xorl %r15d, %r15d
	movq %r14, %rax
	cmpq $0, %rax
	setl %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end92
	movq %r14, %rax
	movq %rax, %r13
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	setge %al
	movzbl %al, %eax
.Lsc_end92:
	testq %rax, %rax
	je .Lifend91
.Lthen90:
	movl $16, %edi
	leaq _FieldCleanup_SysUtils_EListError(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_SysUtils_EListError(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	subq $32, %rsp
	leaq __s4 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq %r14, %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _Int64ToStr
	addq $8, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 8(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	movq %rax, %rsi
	movq %rbx, %rdi
	callq SysUtils_Exception_Create
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	movq %rax, %rdi
	callq _Raise
.Lifend91:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %r13
	movq %r14, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movq %rax, %r15
	movq %rax, %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
.Lexit89:
	movq -40(%rbp), %r14
	movq -48(%rbp), %r15
	movq -56(%rbp), %r13
	leave
	ret
.type TList_String_Get, @function
.section .text.TList_String_SetItem,"ax",@progbits
.weak TList_String_SetItem
TList_String_SetItem:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %r13, -56(%rbp)
	movq %r14, -40(%rbp)
	movq %r15, -48(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, %r14
	movq %rdx, -24(%rbp)
	xorl %r15d, %r15d
	movq %rdx, %rdi
	callq _StringAddRef
	movq %r14, %rax
	cmpq $0, %rax
	setl %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end100
	movq %r14, %rax
	movq %rax, %r13
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	setge %al
	movzbl %al, %eax
.Lsc_end100:
	testq %rax, %rax
	je .Lifend99
.Lthen98:
	movl $16, %edi
	leaq _FieldCleanup_SysUtils_EListError(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_SysUtils_EListError(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	subq $32, %rsp
	leaq __s4 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq %r14, %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _Int64ToStr
	addq $8, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 8(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	movq %rax, %rsi
	movq %rbx, %rdi
	callq SysUtils_Exception_Create
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	movq %rax, %rdi
	callq _Raise
.Lifend99:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %r13
	movq %r14, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movq %rax, %r15
	movq -24(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq %r15, %rax
	pushq %rax
	movq (%rax), %rdi
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
.Lexit97:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -40(%rbp), %r14
	movq -48(%rbp), %r15
	movq -56(%rbp), %r13
	leave
	ret
.type TList_String_SetItem, @function
.section .text.TList_String_IndexOf,"ax",@progbits
.weak TList_String_IndexOf
TList_String_IndexOf:
	pushq %rbp
	movq %rsp, %rbp
	subq $80, %rsp
	movq %r13, -72(%rbp)
	movq %rbx, -48(%rbp)
	movq %r14, -56(%rbp)
	movq %r15, -64(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, %r14
	xorl %ebx, %ebx
	xorl %r15d, %r15d
	movl $1, %eax
	negq %rax
	movq %rax, %r14
	xorl %eax, %eax
	movq %rax, %rbx
	jmp .Lwcond108
.Lwbody109:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %r13
	movq %rbx, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movq %rax, %r15
	movq %rax, %rcx
	movq (%rcx), %rax
	pushq %rax
	movq -16(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend112
.Lthen111:
	movq %rbx, %rax
	movq %rax, %r14
	jmp .Lwend110
.Lifend112:
	movq %rbx, %rax
	incq %rax
	movq %rax, %rbx
.Lwcond108:
	movq %rbx, %rax
	movq %rax, %r13
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	jl .Lwbody109
.Lwend110:
.Lexit107:
	movq %r14, %rax
	movq -48(%rbp), %rbx
	movq -56(%rbp), %r14
	movq -64(%rbp), %r15
	movq -72(%rbp), %r13
	leave
	ret
.type TList_String_IndexOf, @function
.section .text.TList_String_Insert,"ax",@progbits
.weak TList_String_Insert
TList_String_Insert:
	pushq %rbp
	movq %rsp, %rbp
	subq $80, %rsp
	movq %r14, -56(%rbp)
	movq %r15, -64(%rbp)
	movq %r12, -72(%rbp)
	movq %r13, -80(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, %r15
	movq %rdx, -24(%rbp)
	xorl %r13d, %r13d
	xorl %r12d, %r12d
	xorl %r14d, %r14d
	movq %rdx, %rdi
	callq _StringAddRef
	movq %r15, %rax
	cmpq $0, %rax
	setl %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end123
	movq %r15, %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rcx
	popq %rax
	cmpq %rcx, %rax
	setg %al
	movzbl %al, %eax
.Lsc_end123:
	testq %rax, %rax
	je .Lifend122
.Lthen121:
	movl $16, %edi
	leaq _FieldCleanup_SysUtils_EListError(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_SysUtils_EListError(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	subq $32, %rsp
	leaq __s4 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq %r15, %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _Int64ToStr
	addq $8, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 8(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	movq %rax, %rsi
	movq %rbx, %rdi
	callq SysUtils_Exception_Create
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	movq %rax, %rdi
	callq _Raise
.Lifend122:
	movq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Add
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	decq %rax
	movq %rax, %r14
	jmp .Lwcond124
.Lwbody125:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movq %rax, %r12
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %r14, %rax
	subq $1, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movq %rax, %r13
	movq %rax, %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq %r12, %rax
	pushq %rax
	movq (%rax), %rdi
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
	movq %r14, %rax
	decq %rax
	movq %rax, %r14
.Lwcond124:
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jg .Lwbody125
.Lwend126:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %r15, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movq %rax, %r12
	movq -24(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq %r12, %rax
	pushq %rax
	movq (%rax), %rdi
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
.Lexit120:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %r14
	movq -64(%rbp), %r15
	movq -72(%rbp), %r12
	movq -80(%rbp), %r13
	leave
	ret
.type TList_String_Insert, @function
.section .text.TList_String_AddRange,"ax",@progbits
.weak TList_String_AddRange
TList_String_AddRange:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %r14, -48(%rbp)
	movq %r15, -56(%rbp)
	movq %r12, -64(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %r14d, %r14d
	xorl %r15d, %r15d
	movq %rsi, %rdi
	callq _ClassAddRef
	movq -16(%rbp), %rax
	testq %rax, %rax
	je .Lexit134
.Lifend136:
	movq -16(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %r15
	xorl %eax, %eax
	movq %rax, %r14
	movq %r15, %rax
	decq %rax
	movq %rax, %r12
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	jg .Lfend140
.Lfbody137:
	movq %r14, %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq TList_String_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lfnext138:
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	je .Lflast139
	incq %rax
	movq %rax, %r14
	jmp .Lfbody137
.Lflast139:
	incq %rax
	movq %rax, %r14
.Lfend140:
.Lexit134:
	movq -16(%rbp), %rdi
	callq _ClassRelease
	movq -48(%rbp), %r14
	movq -56(%rbp), %r15
	movq -64(%rbp), %r12
	leave
	ret
.type TList_String_AddRange, @function
.section .text.TList_String_Delete,"ax",@progbits
.weak TList_String_Delete
TList_String_Delete:
	pushq %rbp
	movq %rsp, %rbp
	subq $80, %rsp
	movq %r14, -56(%rbp)
	movq %r15, -64(%rbp)
	movq %r12, -72(%rbp)
	movq %r13, -80(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, %r15
	xorl %r13d, %r13d
	xorl %r12d, %r12d
	xorl %r14d, %r14d
	movq $0, -48(%rbp)
	movq %r15, %rax
	cmpq $0, %rax
	setl %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end151
	movq %r15, %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rcx
	popq %rax
	cmpq %rcx, %rax
	setge %al
	movzbl %al, %eax
.Lsc_end151:
	testq %rax, %rax
	je .Lifend150
.Lthen149:
	movl $16, %edi
	leaq _FieldCleanup_SysUtils_EListError(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_SysUtils_EListError(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	subq $32, %rsp
	leaq __s4 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq %r15, %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _Int64ToStr
	addq $8, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 8(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	movq %rax, %rsi
	movq %rbx, %rdi
	callq SysUtils_Exception_Create
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	movq %rax, %rdi
	callq _Raise
.Lifend150:
	movq %r15, %rax
	movq %rax, %r14
	jmp .Lwcond152
.Lwbody153:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movq %rax, %r12
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %r14, %rax
	addq $1, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movq %rax, %r13
	movq %rax, %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq %r12, %rax
	pushq %rax
	movq (%rax), %rdi
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
	movq %r14, %rax
	incq %rax
	movq %rax, %r14
.Lwcond152:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	decq %rax
	movq %rax, %rcx
	popq %rax
	cmpq %rcx, %rax
	jl .Lwbody153
.Lwend154:
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	subq $1, %rax
	movq %rax, 16(%rcx)
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq 16(%rcx), %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movq %rax, %r12
	movq -48(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq %r12, %rax
	pushq %rax
	movq (%rax), %rdi
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
.Lexit148:
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %r14
	movq -64(%rbp), %r15
	movq -72(%rbp), %r12
	movq -80(%rbp), %r13
	leave
	ret
.type TList_String_Delete, @function
.section .text.TList_String_Clear,"ax",@progbits
.weak TList_String_Clear
TList_String_Clear:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %r13, -56(%rbp)
	movq %rbx, -40(%rbp)
	movq %r14, -48(%rbp)
	movq %rdi, -8(%rbp)
	xorl %ebx, %ebx
	xorl %r14d, %r14d
	movq $0, -32(%rbp)
	xorl %eax, %eax
	jmp .Lwcond160
.Lwbody161:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %r13
	movq %rbx, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movq %rax, %r14
	movq -32(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movq (%rax), %rdi
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
	movq %rbx, %rax
	incq %rax
	movq %rax, %rbx
.Lwcond160:
	movq %rbx, %rax
	movq %rax, %r13
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	jl .Lwbody161
.Lwend162:
	xorl %eax, %eax
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movq %rax, 16(%rcx)
.Lexit159:
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -40(%rbp), %rbx
	movq -48(%rbp), %r14
	movq -56(%rbp), %r13
	leave
	ret
.type TList_String_Clear, @function
.section .text.TList_String_Destroy,"ax",@progbits
.weak TList_String_Destroy
TList_String_Destroy:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %r13, -56(%rbp)
	movq %rbx, -40(%rbp)
	movq %r14, -48(%rbp)
	movq %rdi, -8(%rbp)
	xorl %ebx, %ebx
	xorl %r14d, %r14d
	movq $0, -32(%rbp)
	xorl %eax, %eax
	jmp .Lwcond168
.Lwbody169:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %r13
	movq %rbx, %rax
	pushq %rax
	movl $8, %eax
	movq %rax, %rcx
	popq %rax
	imulq %rcx, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movq %rax, %r14
	movq -32(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movq (%rax), %rdi
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, (%rcx)
	movq %rbx, %rax
	incq %rax
	movq %rax, %rbx
.Lwcond168:
	movq %rbx, %rax
	movq %rax, %r13
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	jl .Lwbody169
.Lwend170:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %rdi
	callq _BlaiseFreeMem
	xorl %eax, %eax
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movq %rax, 8(%rcx)
	xorl %eax, %eax
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movq %rax, 16(%rcx)
	xorl %eax, %eax
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movq %rax, 24(%rcx)
.Lexit167:
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -40(%rbp), %rbx
	movq -48(%rbp), %r14
	movq -56(%rbp), %r13
	leave
	ret
.type TList_String_Destroy, @function
.section .text.TList_String_GetEnumerator,"ax",@progbits
.weak TList_String_GetEnumerator
TList_String_GetEnumerator:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	movl $32, %edi
	leaq _FieldCleanup_TListEnumerator_String(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_TListEnumerator_String(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq 16(%rcx), %rax
	movq %rax, %rdx
	popq %rsi
	movq %rbx, %rdi
	subq $8, %rsp
	callq TListEnumerator_String_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
.Lexit171:
	leave
	ret
.type TList_String_GetEnumerator, @function
.section .text.TList_String_Where,"ax",@progbits
.weak TList_String_Where
TList_String_Where:
	pushq %rbp
	movq %rsp, %rbp
	subq $80, %rsp
	movq $0, -72(%rbp)
	movq %r14, -56(%rbp)
	movq %r15, -64(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -24(%rbp)
	leaq -24(%rbp), %rdx
	movq (%rsi), %rax
	movq 8(%rsi), %rcx
	movq %rax, (%rdx)
	movq %rcx, 8(%rdx)
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	xorl %r14d, %r14d
	movl $32, %edi
	leaq _FieldCleanup_TList_String(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_TList_String(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	xorl %eax, %eax
	movq %rax, %r14
	movq -8(%rbp), %rcx
	addq $16, %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r15
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jg .Lfend183
.Lfbody180:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	subq $16, %rsp
	movq 16(%rsp), %rax
	movq %rax, 0(%rsp)
	leaq -24(%rbp), %r11
	movq 8(%r11), %rax
	pushq %rax
	movq %rax, %rdi
	callq _ClassAddRef
	popq %rax
	movq %rax, -72(%rbp)
	movq 0(%rsp), %rsi
	leaq -24(%rbp), %r11
	movq (%r11), %r10
	movq 8(%r11), %rdi
	subq $8, %rsp
	callq *%r10
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 56(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $24, %rsp
	movzbq %al, %rax
	pushq %rax
	movq -72(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -72(%rbp)
	popq %rax
	testq %rax, %rax
	je .Lifend185
.Lthen184:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -32(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq TList_String_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend185:
.Lfnext181:
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	je .Lflast182
	incq %rax
	movq %rax, %r14
	jmp .Lfbody180
.Lflast182:
	incq %rax
	movq %rax, %r14
.Lfend183:
.Lexit179:
	movq -32(%rbp), %rax
	movq -56(%rbp), %r14
	movq -64(%rbp), %r15
	leave
	ret
.type TList_String_Where, @function
.section .text.TList_String_ForEach,"ax",@progbits
.weak TList_String_ForEach
TList_String_ForEach:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq $0, -64(%rbp)
	movq %r14, -48(%rbp)
	movq %r15, -56(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -24(%rbp)
	leaq -24(%rbp), %rdx
	movq (%rsi), %rax
	movq 8(%rsi), %rcx
	movq %rax, (%rdx)
	movq %rcx, 8(%rdx)
	xorl %r14d, %r14d
	xorl %eax, %eax
	movq -8(%rbp), %rcx
	addq $16, %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r15
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jg .Lfend195
.Lfbody192:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	subq $16, %rsp
	movq 16(%rsp), %rax
	movq %rax, 0(%rsp)
	leaq -24(%rbp), %r11
	movq 8(%r11), %rax
	pushq %rax
	movq %rax, %rdi
	callq _ClassAddRef
	popq %rax
	movq %rax, -64(%rbp)
	movq 0(%rsp), %rsi
	leaq -24(%rbp), %r11
	movq (%r11), %r10
	movq 8(%r11), %rdi
	subq $8, %rsp
	callq *%r10
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 56(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $24, %rsp
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq $0, -64(%rbp)
.Lfnext193:
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	je .Lflast194
	incq %rax
	movq %rax, %r14
	jmp .Lfbody192
.Lflast194:
	incq %rax
	movq %rax, %r14
.Lfend195:
.Lexit191:
	movq -48(%rbp), %r14
	movq -56(%rbp), %r15
	leave
	ret
.type TList_String_ForEach, @function
.section .text.TList_String_Any,"ax",@progbits
.weak TList_String_Any
TList_String_Any:
	pushq %rbp
	movq %rsp, %rbp
	subq $80, %rsp
	movq $0, -80(%rbp)
	movq %r14, -56(%rbp)
	movq %r15, -64(%rbp)
	movq %r12, -72(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -24(%rbp)
	leaq -24(%rbp), %rdx
	movq (%rsi), %rax
	movq 8(%rsi), %rcx
	movq %rax, (%rdx)
	movq %rcx, 8(%rdx)
	xorl %eax, %eax
	movb %al, %r15b
	xorl %r14d, %r14d
	movb %al, %r15b
	movq -8(%rbp), %rcx
	addq $16, %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r12
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	jg .Lfend207
.Lfbody204:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	subq $16, %rsp
	movq 16(%rsp), %rax
	movq %rax, 0(%rsp)
	leaq -24(%rbp), %r11
	movq 8(%r11), %rax
	pushq %rax
	movq %rax, %rdi
	callq _ClassAddRef
	popq %rax
	movq %rax, -80(%rbp)
	movq 0(%rsp), %rsi
	leaq -24(%rbp), %r11
	movq (%r11), %r10
	movq 8(%r11), %rdi
	subq $8, %rsp
	callq *%r10
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 56(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $24, %rsp
	movzbq %al, %rax
	pushq %rax
	movq -80(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -80(%rbp)
	popq %rax
	testq %rax, %rax
	je .Lifend209
.Lthen208:
	movl $1, %eax
	movb %al, %r15b
	jmp .Lexit203
.Lifend209:
.Lfnext205:
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	je .Lflast206
	incq %rax
	movq %rax, %r14
	jmp .Lfbody204
.Lflast206:
	incq %rax
	movq %rax, %r14
.Lfend207:
.Lexit203:
	movzbq %r15b, %rax
	movq -56(%rbp), %r14
	movq -64(%rbp), %r15
	movq -72(%rbp), %r12
	leave
	ret
.type TList_String_Any, @function
.section .text.TList_String_All,"ax",@progbits
.weak TList_String_All
TList_String_All:
	pushq %rbp
	movq %rsp, %rbp
	subq $80, %rsp
	movq $0, -80(%rbp)
	movq %r14, -56(%rbp)
	movq %r15, -64(%rbp)
	movq %r12, -72(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -24(%rbp)
	leaq -24(%rbp), %rdx
	movq (%rsi), %rax
	movq 8(%rsi), %rcx
	movq %rax, (%rdx)
	movq %rcx, 8(%rdx)
	xorl %eax, %eax
	movb %al, %r15b
	xorl %r14d, %r14d
	movl $1, %eax
	movb %al, %r15b
	xorl %eax, %eax
	movq -8(%rbp), %rcx
	addq $16, %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r12
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	jg .Lfend221
.Lfbody218:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	subq $16, %rsp
	movq 16(%rsp), %rax
	movq %rax, 0(%rsp)
	leaq -24(%rbp), %r11
	movq 8(%r11), %rax
	pushq %rax
	movq %rax, %rdi
	callq _ClassAddRef
	popq %rax
	movq %rax, -80(%rbp)
	movq 0(%rsp), %rsi
	leaq -24(%rbp), %r11
	movq (%r11), %r10
	movq 8(%r11), %rdi
	subq $8, %rsp
	callq *%r10
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 56(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $24, %rsp
	movzbq %al, %rax
	xorl $1, %eax
	pushq %rax
	movq -80(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -80(%rbp)
	popq %rax
	testq %rax, %rax
	je .Lifend223
.Lthen222:
	xorl %eax, %eax
	movb %al, %r15b
	jmp .Lexit217
.Lifend223:
.Lfnext219:
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	je .Lflast220
	incq %rax
	movq %rax, %r14
	jmp .Lfbody218
.Lflast220:
	incq %rax
	movq %rax, %r14
.Lfend221:
.Lexit217:
	movzbq %r15b, %rax
	movq -56(%rbp), %r14
	movq -64(%rbp), %r15
	movq -72(%rbp), %r12
	leave
	ret
.type TList_String_All, @function
.section .text.TList_String_Find,"ax",@progbits
.weak TList_String_Find
TList_String_Find:
	pushq %rbp
	movq %rsp, %rbp
	subq $96, %rsp
	movq $0, -88(%rbp)
	movq %r14, -64(%rbp)
	movq %r15, -72(%rbp)
	movq %r12, -80(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -24(%rbp)
	movq %rdx, -32(%rbp)
	movq -24(%rbp), %rsi
	leaq -24(%rbp), %rdx
	movq (%rsi), %rax
	movq 8(%rsi), %rcx
	movq %rax, (%rdx)
	movq %rcx, 8(%rdx)
	xorl %eax, %eax
	movb %al, %r15b
	xorl %r14d, %r14d
	movb %al, %r15b
	movq -8(%rbp), %rcx
	addq $16, %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r12
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	jg .Lfend235
.Lfbody232:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	subq $16, %rsp
	movq 16(%rsp), %rax
	movq %rax, 0(%rsp)
	leaq -24(%rbp), %r11
	movq 8(%r11), %rax
	pushq %rax
	movq %rax, %rdi
	callq _ClassAddRef
	popq %rax
	movq %rax, -88(%rbp)
	movq 0(%rsp), %rsi
	leaq -24(%rbp), %r11
	movq (%r11), %r10
	movq 8(%r11), %rdi
	subq $8, %rsp
	callq *%r10
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 56(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $24, %rsp
	movzbq %al, %rax
	pushq %rax
	movq -88(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -88(%rbp)
	popq %rax
	testq %rax, %rax
	je .Lifend237
.Lthen236:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	movq -32(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq -32(%rbp), %rcx
	movq %rax, (%rcx)
	movl $1, %eax
	movb %al, %r15b
	jmp .Lexit231
.Lifend237:
.Lfnext233:
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	je .Lflast234
	incq %rax
	movq %rax, %r14
	jmp .Lfbody232
.Lflast234:
	incq %rax
	movq %rax, %r14
.Lfend235:
.Lexit231:
	movzbq %r15b, %rax
	movq -64(%rbp), %r14
	movq -72(%rbp), %r15
	movq -80(%rbp), %r12
	leave
	ret
.type TList_String_Find, @function
.section .text.TList_String_Sort,"ax",@progbits
.weak TList_String_Sort
TList_String_Sort:
	pushq %rbp
	movq %rsp, %rbp
	subq $96, %rsp
	movq $0, -88(%rbp)
	movq %r14, -64(%rbp)
	movq %r15, -72(%rbp)
	movq %r12, -80(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -24(%rbp)
	leaq -24(%rbp), %rdx
	movq (%rsi), %rax
	movq 8(%rsi), %rcx
	movq %rax, (%rdx)
	movq %rcx, 8(%rdx)
	xorl %r15d, %r15d
	xorl %r14d, %r14d
	movq $0, -48(%rbp)
	movl $1, %eax
	movq %rax, %r15
	movq -8(%rbp), %rcx
	addq $16, %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r12
	movq %r15, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	jg .Lfend251
.Lfbody248:
	movq %r15, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	movq %r15, %rax
	decq %rax
	movq %rax, %r14
	jmp .Lwcond252
.Lwbody253:
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	movq %r14, %rax
	addq $1, %rax
	pushq %rax
	movq 8(%rsp), %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rdx
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq TList_String_SetItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %r14, %rax
	decq %rax
	movq %rax, %r14
.Lwcond252:
	movq %r14, %rax
	cmpq $0, %rax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end255
	movq %r14, %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	subq $16, %rsp
	movq 16(%rsp), %rax
	movq %rax, 0(%rsp)
	movq -48(%rbp), %rax
	movq %rax, 8(%rsp)
	leaq -24(%rbp), %r11
	movq 8(%r11), %rax
	pushq %rax
	movq %rax, %rdi
	callq _ClassAddRef
	popq %rax
	movq %rax, -88(%rbp)
	movq 0(%rsp), %rsi
	movq 8(%rsp), %rdx
	leaq -24(%rbp), %r11
	movq (%r11), %r10
	movq 8(%r11), %rdi
	subq $8, %rsp
	callq *%r10
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 56(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $24, %rsp
	movslq %eax, %rax
	cmpl $0, %eax
	setg %al
	movzbl %al, %eax
.Lsc_end255:
	pushq %rax
	movq -88(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -88(%rbp)
	popq %rax
	testq %rax, %rax
	jne .Lwbody253
.Lwend254:
	movq %r14, %rax
	addq $1, %rax
	pushq %rax
	movq -48(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rdx
	popq %rsi
	movq %r10, %rdi
	callq TList_String_SetItem
.Lfnext249:
	movq %r15, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	je .Lflast250
	incq %rax
	movq %rax, %r15
	jmp .Lfbody248
.Lflast250:
	incq %rax
	movq %rax, %r15
.Lfend251:
.Lexit247:
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -64(%rbp), %r14
	movq -72(%rbp), %r15
	movq -80(%rbp), %r12
	leave
	ret
.type TList_String_Sort, @function
.section .text.TList_String_BinarySearch,"ax",@progbits
.weak TList_String_BinarySearch
TList_String_BinarySearch:
	pushq %rbp
	movq %rsp, %rbp
	subq $128, %rsp
	movq $0, -120(%rbp)
	movq %r14, -88(%rbp)
	movq %r15, -96(%rbp)
	movq %r12, -104(%rbp)
	movq %r13, -112(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -32(%rbp)
	movq %rcx, -40(%rbp)
	movq -32(%rbp), %rsi
	leaq -32(%rbp), %rdx
	movq (%rsi), %rax
	movq 8(%rsi), %rcx
	movq %rax, (%rdx)
	movq %rcx, 8(%rdx)
	xorl %eax, %eax
	movb %al, %r13b
	xorl %r14d, %r14d
	xorl %r15d, %r15d
	xorl %r12d, %r12d
	movq $0, -80(%rbp)
	movq -16(%rbp), %rdi
	callq _StringAddRef
	xorl %eax, %eax
	movb %al, %r13b
	movq %rax, %r14
	movq -8(%rbp), %rcx
	addq $16, %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r15
	jmp .Lwcond267
.Lwbody268:
	movq %r14, %rax
	movq %r15, %rcx
	addq %rcx, %rax
	movl $2, %ecx
	testq %rcx, %rcx
	jne .Ldivok270
	callq _DivByZero
	xorl %ecx, %ecx
.Ldivok270:
	cqto
	idivq %rcx
	movq %rax, %r12
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TList_String_Get
	pushq %rax
	subq $16, %rsp
	movq 16(%rsp), %rax
	movq %rax, 0(%rsp)
	movq -16(%rbp), %rax
	movq %rax, 8(%rsp)
	leaq -32(%rbp), %r11
	movq 8(%r11), %rax
	pushq %rax
	movq %rax, %rdi
	callq _ClassAddRef
	popq %rax
	movq %rax, -120(%rbp)
	movq 0(%rsp), %rsi
	movq 8(%rsp), %rdx
	leaq -32(%rbp), %r11
	movq (%r11), %r10
	movq 8(%r11), %rdi
	subq $8, %rsp
	callq *%r10
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 56(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $24, %rsp
	movslq %eax, %rax
	movq %rax, -80(%rbp)
	movq -120(%rbp), %rdi
	callq _ClassRelease
	movq $0, -120(%rbp)
	movq -80(%rbp), %rax
	testq %rax, %rax
	jne .Lifend272
.Lthen271:
	movq %r12, %rax
	movq -40(%rbp), %rcx
	movq %rax, (%rcx)
	movl $1, %eax
	movb %al, %r13b
	jmp .Lexit266
.Lifend272:
	movq -80(%rbp), %rax
	testq %rax, %rax
	jge .Lelse275
.Lthen273:
	movq %r12, %rax
	incq %rax
	movq %rax, %r14
	jmp .Lifend274
.Lelse275:
	movq %r12, %rax
	decq %rax
	movq %rax, %r15
.Lifend274:
.Lwcond267:
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jle .Lwbody268
.Lwend269:
	movq %r14, %rax
	movq -40(%rbp), %rcx
	movq %rax, (%rcx)
.Lexit266:
	movq -16(%rbp), %rdi
	callq _StringRelease
	movzbq %r13b, %rax
	movq -88(%rbp), %r14
	movq -96(%rbp), %r15
	movq -104(%rbp), %r12
	movq -112(%rbp), %r13
	leave
	ret
.type TList_String_BinarySearch, @function
.section .text.TList_String_IsEmpty,"ax",@progbits
.weak TList_String_IsEmpty
TList_String_IsEmpty:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rbx, -24(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movb %al, %bl
	movq %rdi, %rcx
	movq 16(%rcx), %rax
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
	movb %al, %bl
.Lexit277:
	movzbq %bl, %rax
	movq -24(%rbp), %rbx
	leave
	ret
.type TList_String_IsEmpty, @function
.section .text.Utf8ToWide,"ax",@progbits
.globl Utf8ToWide
Utf8ToWide:
	pushq %rbp
	movq %rsp, %rbp
	subq $192, %rsp
	movq %rbx, -96(%rbp)
	movq %r14, -104(%rbp)
	movq %r15, -112(%rbp)
	movq %r12, -120(%rbp)
	movq %r13, -128(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	xorl %ebx, %ebx
	xorl %r13d, %r13d
	movq $0, -40(%rbp)
	xorl %r14d, %r14d
	movl $0, -56(%rbp)
	xorl %r12d, %r12d
	movl $0, -72(%rbp)
	movl $0, -80(%rbp)
	xorl %r15d, %r15d
	movq %rdi, %rax
	callq _StringLength
	movq %rax, %r13
	addq $2, %rax
	movq %rax, -40(%rbp)
	movq %rax, %rsi
	movq -16(%rbp), %rdi
	movl $2, %edx
	callq _DynArraySetLength
	movq %rax, -16(%rbp)
	xorl %eax, %eax
	movq %rax, %r14
	movq %rax, %rbx
	jmp .Lwcond345
.Lwbody346:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail348
	cmpq -8(%rcx), %rax
	jb .Lrngok349
.Lrngfail348:
	callq _Raise_RangeError
.Lrngok349:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %eax
	movl %eax, -56(%rbp)
	movl -56(%rbp), %eax
	cmpl $128, %eax
	jae .Lelse352
.Lthen350:
	movl -56(%rbp), %eax
	movl %eax, %r15d
	movq %rbx, %rax
	incq %rax
	movq %rax, %rbx
	jmp .Lifend351
.Lelse352:
	movl -56(%rbp), %eax
	andq $224, %rax
	cmpq $192, %rax
	jne .Lelse355
.Lthen353:
	movq %rbx, %rax
	incq %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jge .Lelse358
.Lthen356:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	incq %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail359
	cmpq -8(%rcx), %rax
	jb .Lrngok360
.Lrngfail359:
	callq _Raise_RangeError
.Lrngok360:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %eax
	andq $63, %rax
	movl %eax, %r12d
	jmp .Lifend357
.Lelse358:
	xorl %eax, %eax
	movl %eax, %r12d
.Lifend357:
	movl -56(%rbp), %eax
	andq $31, %rax
	shlq $6, %rax
	movl %r12d, %ecx
	orq %rcx, %rax
	movl %eax, %r15d
	movq %rbx, %rax
	addq $2, %rax
	movq %rax, %rbx
	jmp .Lifend354
.Lelse355:
	movl -56(%rbp), %eax
	andq $240, %rax
	cmpq $224, %rax
	jne .Lelse363
.Lthen361:
	movq %rbx, %rax
	incq %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jge .Lelse366
.Lthen364:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	incq %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail367
	cmpq -8(%rcx), %rax
	jb .Lrngok368
.Lrngfail367:
	callq _Raise_RangeError
.Lrngok368:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %eax
	andq $63, %rax
	movl %eax, %r12d
	jmp .Lifend365
.Lelse366:
	xorl %eax, %eax
	movl %eax, %r12d
.Lifend365:
	movq %rbx, %rax
	addq $2, %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jge .Lelse371
.Lthen369:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	addq $2, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail372
	cmpq -8(%rcx), %rax
	jb .Lrngok373
.Lrngfail372:
	callq _Raise_RangeError
.Lrngok373:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %eax
	andq $63, %rax
	movl %eax, -72(%rbp)
	jmp .Lifend370
.Lelse371:
	xorl %eax, %eax
	movl %eax, -72(%rbp)
.Lifend370:
	movl -56(%rbp), %eax
	andq $15, %rax
	shlq $12, %rax
	pushq %rax
	movl %r12d, %eax
	shlq $6, %rax
	movl %eax, %eax
	movq %rax, %rcx
	popq %rax
	orq %rcx, %rax
	movl -72(%rbp), %ecx
	orq %rcx, %rax
	movl %eax, %r15d
	movq %rbx, %rax
	addq $3, %rax
	movq %rax, %rbx
	jmp .Lifend362
.Lelse363:
	movq %rbx, %rax
	incq %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jge .Lelse376
.Lthen374:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	incq %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail377
	cmpq -8(%rcx), %rax
	jb .Lrngok378
.Lrngfail377:
	callq _Raise_RangeError
.Lrngok378:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %eax
	andq $63, %rax
	movl %eax, %r12d
	jmp .Lifend375
.Lelse376:
	xorl %eax, %eax
	movl %eax, %r12d
.Lifend375:
	movq %rbx, %rax
	addq $2, %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jge .Lelse381
.Lthen379:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	addq $2, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail382
	cmpq -8(%rcx), %rax
	jb .Lrngok383
.Lrngfail382:
	callq _Raise_RangeError
.Lrngok383:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %eax
	andq $63, %rax
	movl %eax, -72(%rbp)
	jmp .Lifend380
.Lelse381:
	xorl %eax, %eax
	movl %eax, -72(%rbp)
.Lifend380:
	movq %rbx, %rax
	addq $3, %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jge .Lelse386
.Lthen384:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	addq $3, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail387
	cmpq -8(%rcx), %rax
	jb .Lrngok388
.Lrngfail387:
	callq _Raise_RangeError
.Lrngok388:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %eax
	andq $63, %rax
	movl %eax, -80(%rbp)
	jmp .Lifend385
.Lelse386:
	xorl %eax, %eax
	movl %eax, -80(%rbp)
.Lifend385:
	movl -56(%rbp), %eax
	andq $7, %rax
	shlq $18, %rax
	pushq %rax
	movl %r12d, %eax
	shlq $12, %rax
	movl %eax, %eax
	movq %rax, %rcx
	popq %rax
	orq %rcx, %rax
	pushq %rax
	movl -72(%rbp), %eax
	shlq $6, %rax
	movl %eax, %eax
	movq %rax, %rcx
	popq %rax
	orq %rcx, %rax
	movl -80(%rbp), %ecx
	orq %rcx, %rax
	movl %eax, %r15d
	movq %rbx, %rax
	addq $4, %rax
	movq %rax, %rbx
.Lifend362:
.Lifend354:
.Lifend351:
	movq %r14, %rax
	addq $3, %rax
	movq -40(%rbp), %rcx
	cmpq %rcx, %rax
	jl .Lifend390
.Lthen389:
	movq -40(%rbp), %rax
	imulq $2, %rax, %rax
	movq %rax, -40(%rbp)
	movq %rax, %rsi
	movq -16(%rbp), %rdi
	movl $2, %edx
	callq _DynArraySetLength
	movq %rax, -16(%rbp)
.Lifend390:
	movl %r15d, %eax
	cmpl $65536, %eax
	jae .Lelse393
.Lthen391:
	movq %r14, %rax
	movq -16(%rbp), %rcx
	testq %rcx, %rcx
	je .Lrngfail394
	cmpq -8(%rcx), %rax
	jb .Lrngok395
.Lrngfail394:
	callq _Raise_RangeError
.Lrngok395:
	movq %rax, -144(%rbp)
	movl %r15d, %eax
	movzwq %ax, %rax
	pushq %rax
	movq -144(%rbp), %rax
	movq -16(%rbp), %rcx
	testq %rcx, %rcx
	je .Lrngfail396
	cmpq -8(%rcx), %rax
	jb .Lrngok397
.Lrngfail396:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok397:
	imulq $2, %rax
	addq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	movw %ax, (%rcx)
	movq %r14, %rax
	incq %rax
	movq %rax, %r14
	jmp .Lifend392
.Lelse393:
	movl %r15d, %eax
	subq $65536, %rax
	movl %eax, %r15d
	movq %r14, %rax
	movq -16(%rbp), %rcx
	testq %rcx, %rcx
	je .Lrngfail398
	cmpq -8(%rcx), %rax
	jb .Lrngok399
.Lrngfail398:
	callq _Raise_RangeError
.Lrngok399:
	movq %rax, -160(%rbp)
	movl $55296, %eax
	pushq %rax
	movl %r15d, %eax
	movl %eax, %eax
	shrq $10, %rax
	movl %eax, %eax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movzwq %ax, %rax
	pushq %rax
	movq -160(%rbp), %rax
	movq -16(%rbp), %rcx
	testq %rcx, %rcx
	je .Lrngfail400
	cmpq -8(%rcx), %rax
	jb .Lrngok401
.Lrngfail400:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok401:
	imulq $2, %rax
	addq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	movw %ax, (%rcx)
	movq %r14, %rax
	incq %rax
	movq -16(%rbp), %rcx
	testq %rcx, %rcx
	je .Lrngfail402
	cmpq -8(%rcx), %rax
	jb .Lrngok403
.Lrngfail402:
	callq _Raise_RangeError
.Lrngok403:
	movq %rax, -176(%rbp)
	movl $56320, %eax
	pushq %rax
	movl %r15d, %eax
	andq $1023, %rax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movzwq %ax, %rax
	pushq %rax
	movq -176(%rbp), %rax
	movq -16(%rbp), %rcx
	testq %rcx, %rcx
	je .Lrngfail404
	cmpq -8(%rcx), %rax
	jb .Lrngok405
.Lrngfail404:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok405:
	imulq $2, %rax
	addq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	movw %ax, (%rcx)
	movq %r14, %rax
	addq $2, %rax
	movq %rax, %r14
.Lifend392:
.Lwcond345:
	movq %rbx, %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jl .Lwbody346
.Lwend347:
	movq %r14, %rax
	movq -16(%rbp), %rcx
	testq %rcx, %rcx
	je .Lrngfail406
	cmpq -8(%rcx), %rax
	jb .Lrngok407
.Lrngfail406:
	callq _Raise_RangeError
.Lrngok407:
	movq %rax, -192(%rbp)
	xorl %eax, %eax
	pushq %rax
	movq -192(%rbp), %rax
	movq -16(%rbp), %rcx
	testq %rcx, %rcx
	je .Lrngfail408
	cmpq -8(%rcx), %rax
	jb .Lrngok409
.Lrngfail408:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok409:
	imulq $2, %rax
	addq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	movw %ax, (%rcx)
	movq %r14, %rax
	incq %rax
	movq %rax, %rsi
	movq -16(%rbp), %rdi
	movl $2, %edx
	callq _DynArraySetLength
	movq %rax, -16(%rbp)
.Lexit344:
	movq -96(%rbp), %rbx
	movq -104(%rbp), %r14
	movq -112(%rbp), %r15
	movq -120(%rbp), %r12
	movq -128(%rbp), %r13
	leave
	ret
.type Utf8ToWide, @function
.section .text.WideArrToUtf8,"ax",@progbits
.globl WideArrToUtf8
WideArrToUtf8:
	pushq %rbp
	movq %rsp, %rbp
	subq $96, %rsp
	movq %r13, -96(%rbp)
	movq %rbx, -64(%rbp)
	movq %r14, -72(%rbp)
	movq %r15, -80(%rbp)
	movq %r12, -88(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	xorl %r14d, %r14d
	xorl %r12d, %r12d
	xorl %ebx, %ebx
	xorl %r15d, %r15d
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	movq -16(%rbp), %rax
	incq %rax
	movq %rax, %r12
	xorl %eax, %eax
	movq %rax, %r14
	jmp .Lwcond437
.Lwbody438:
	movq -8(%rbp), %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movq -16(%rbp), %rax
	leaq 1(%rax), %r11
	popq %rax
	cmpq %r11, %rax
	jb .Lrngok440
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok440:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movzwq (%rax), %rax
	movl %eax, %eax
	movl %eax, %ebx
	movq %r14, %rax
	incq %rax
	movq %rax, %r14
	movl %ebx, %eax
	cmpl $55296, %eax
	setae %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end445
	movl %ebx, %eax
	cmpl $56320, %eax
	setb %al
	movzbl %al, %eax
.Lsc_end445:
	testl %eax, %eax
	jz .Lsc_end444
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	setl %al
	movzbl %al, %eax
.Lsc_end444:
	testl %eax, %eax
	jz .Lsc_end443
	movq -8(%rbp), %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movq -16(%rbp), %rax
	leaq 1(%rax), %r11
	popq %rax
	cmpq %r11, %rax
	jb .Lrngok446
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok446:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movzwq (%rax), %rax
	cmpl $0, %eax
	setne %al
	movzbl %al, %eax
.Lsc_end443:
	testq %rax, %rax
	je .Lifend442
.Lthen441:
	movq -8(%rbp), %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movq -16(%rbp), %rax
	leaq 1(%rax), %r11
	popq %rax
	cmpq %r11, %rax
	jb .Lrngok447
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok447:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movzwq (%rax), %rax
	movl %eax, %eax
	movl %eax, %r15d
	movl %r15d, %eax
	cmpl $56320, %eax
	setae %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end450
	movl %r15d, %eax
	cmpl $57344, %eax
	setb %al
	movzbl %al, %eax
.Lsc_end450:
	testq %rax, %rax
	je .Lifend449
.Lthen448:
	movl $65536, %eax
	movq %rax, %r13
	movl %ebx, %eax
	subq $55296, %rax
	shlq $10, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movq %rax, %r13
	movl %r15d, %eax
	subq $56320, %rax
	movq %rax, %rcx
	movq %r13, %rax
	addq %rcx, %rax
	movl %eax, %ebx
	movq %r14, %rax
	incq %rax
	movq %rax, %r14
.Lifend449:
.Lifend442:
	movl %ebx, %eax
	cmpl $128, %eax
	jae .Lelse453
.Lthen451:
	subq $16, %rsp
	movl %ebx, %eax
	movl %eax, %edi
	callq _Chr
	movq %rax, (%rsp)
	movq %rax, %rsi
	leaq -24(%rbp), %rdi
	callq _StringAppend
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	addq $16, %rsp
	jmp .Lifend452
.Lelse453:
	movl %ebx, %eax
	cmpl $2048, %eax
	jae .Lelse456
.Lthen454:
	subq $32, %rsp
	subq $32, %rsp
	movq -24(%rbp), %rax
	movq %rax, (%rsp)
	movl $192, %eax
	movq %rax, %r13
	movl %ebx, %eax
	movl %eax, %eax
	shrq $6, %rax
	movl %eax, %eax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movl $128, %eax
	movq %rax, %r13
	movl %ebx, %eax
	andq $63, %rax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	jmp .Lifend455
.Lelse456:
	movl %ebx, %eax
	cmpl $65536, %eax
	jae .Lelse459
.Lthen457:
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -24(%rbp), %rax
	movq %rax, (%rsp)
	movl $224, %eax
	movq %rax, %r13
	movl %ebx, %eax
	movl %eax, %eax
	shrq $12, %rax
	movl %eax, %eax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movl $128, %eax
	movq %rax, %r13
	movl %ebx, %eax
	movl %eax, %eax
	shrq $6, %rax
	movl %eax, %eax
	andq $63, %rax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movl $128, %eax
	movq %rax, %r13
	movl %ebx, %eax
	andq $63, %rax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	jmp .Lifend458
.Lelse459:
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -24(%rbp), %rax
	movq %rax, (%rsp)
	movl $240, %eax
	movq %rax, %r13
	movl %ebx, %eax
	movl %eax, %eax
	shrq $18, %rax
	movl %eax, %eax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movl $128, %eax
	movq %rax, %r13
	movl %ebx, %eax
	movl %eax, %eax
	shrq $12, %rax
	movl %eax, %eax
	andq $63, %rax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movl $128, %eax
	movq %rax, %r13
	movl %ebx, %eax
	movl %eax, %eax
	shrq $6, %rax
	movl %eax, %eax
	andq $63, %rax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movl $128, %eax
	movq %rax, %r13
	movl %ebx, %eax
	andq $63, %rax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
.Lifend458:
.Lifend455:
.Lifend452:
.Lwcond437:
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	setl %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end460
	movq -8(%rbp), %rax
	pushq %rax
	movq %r14, %rax
	pushq %rax
	movq -16(%rbp), %rax
	leaq 1(%rax), %r11
	popq %rax
	cmpq %r11, %rax
	jb .Lrngok461
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok461:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movzwq (%rax), %rax
	cmpl $0, %eax
	setne %al
	movzbl %al, %eax
.Lsc_end460:
	testq %rax, %rax
	jne .Lwbody438
.Lwend439:
.Lexit436:
	movq -24(%rbp), %rax
	movq -64(%rbp), %rbx
	movq -72(%rbp), %r14
	movq -80(%rbp), %r15
	movq -88(%rbp), %r12
	movq -96(%rbp), %r13
	leave
	ret
.type WideArrToUtf8, @function
.section .text.GetFileMTimeU64,"ax",@progbits
.globl GetFileMTimeU64
GetFileMTimeU64:
	pushq %rbp
	movq %rsp, %rbp
	subq $80, %rsp
	movq %r13, -80(%rbp)
	movq %rbx, -72(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, %rbx
	movq $0, -24(%rbp)
	leaq -64(%rbp), %rdi
	xorl %esi, %esi
	movl $36, %edx
	callq memset
	movq -8(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend471
.Lthen470:
	xorl %eax, %eax
	movq %rax, %rbx
	jmp .Lexit469
.Lifend471:
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	subq $64, %rsp
	pushq %rax
	xorl %eax, %eax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail474
	cmpq -8(%rcx), %rax
	jb .Lrngok475
.Lrngfail474:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok475:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movq %rax, 32(%rsp)
	xorl %eax, %eax
	movq %rax, 40(%rsp)
	leaq -64(%rbp), %rax
	movq %rax, 48(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	movq 48(%rsp), %r8
	callq GetFileAttributesExW
	addq $64, %rsp
	movslq %eax, %rax
	cmpl $0, %eax
	sete %al
	movzbl %al, %eax
	testq %rax, %rax
	je .Lifend473
.Lthen472:
	xorl %eax, %eax
	movq %rax, %rbx
	jmp .Lexit469
.Lifend473:
	leaq -64(%rbp), %rcx
	movl 24(%rcx), %eax
	shlq $32, %rax
	movq %rax, %r13
	leaq -64(%rbp), %rcx
	movl 20(%rcx), %eax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movq %rax, %rbx
.Lexit469:
	movq -24(%rbp), %rdi
	callq _DynArrayRelease
	movq %rbx, %rax
	movq -72(%rbp), %rbx
	movq -80(%rbp), %r13
	leave
	ret
.type GetFileMTimeU64, @function
.section .text.CopyFileWin,"ax",@progbits
.globl CopyFileWin
CopyFileWin:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %rbx, -48(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movb %al, %bl
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	movq %rsi, %rax
	movq %rax, %rdi
	callq SysUtils_ExpandFileName
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFilePath
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ForceDirectories
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	subq $64, %rsp
	movq -32(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail482
	cmpq -8(%rcx), %rax
	jb .Lrngok483
.Lrngfail482:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok483:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movq %rax, 32(%rsp)
	movq -40(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail484
	cmpq -8(%rcx), %rax
	jb .Lrngok485
.Lrngfail484:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok485:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movq %rax, 40(%rsp)
	xorl %eax, %eax
	movq %rax, 48(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	movq 48(%rsp), %r8
	callq CopyFileW
	addq $64, %rsp
	movslq %eax, %rax
	cmpl $0, %eax
	setne %al
	movzbl %al, %eax
	movb %al, %bl
.Lexit481:
	movq -32(%rbp), %rdi
	callq _DynArrayRelease
	movq -40(%rbp), %rdi
	callq _DynArrayRelease
	movzbq %bl, %rax
	movq -48(%rbp), %rbx
	leave
	ret
.type CopyFileWin, @function
.section .text.DeleteTree,"ax",@progbits
.globl DeleteTree
DeleteTree:
	pushq %rbp
	movq %rsp, %rbp
	subq $656, %rsp
	movq %rbx, -648(%rbp)
	movq %rdi, -8(%rbp)
	movq $0, -16(%rbp)
	movq $0, -24(%rbp)
	movq $0, -32(%rbp)
	leaq -624(%rbp), %rdi
	xorl %esi, %esi
	movl $592, %edx
	callq memset
	xorl %ebx, %ebx
	movq $0, -640(%rbp)
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _DirectoryExists
	xorl $1, %eax
	testq %rax, %rax
	jne .Lexit504
.Lifend506:
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s5 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	subq $48, %rsp
	pushq %rax
	xorl %eax, %eax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail507
	cmpq -8(%rcx), %rax
	jb .Lrngok508
.Lrngfail507:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok508:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movq %rax, 32(%rsp)
	leaq -624(%rbp), %rax
	movq %rax, 40(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	callq FindFirstFileW
	addq $48, %rsp
	movq %rax, %rbx
	cmpq $-1, %rax
	je .Lifend510
.Lthen509:
.Lrbody511:
	leaq -624(%rbp), %rax
	addq $44, %rax
	pushq %rax
	pushq $259
	popq %rsi
	popq %rdi
	callq WideArrToUtf8
	pushq %rax
	movq -640(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -640(%rbp)
	pushq %rax
	leaq __s6 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end516
	movq -640(%rbp), %rax
	pushq %rax
	leaq __s7 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end516:
	testq %rax, %rax
	je .Lifend515
.Lthen514:
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	movq -640(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	leaq -624(%rbp), %rcx
	movl 0(%rcx), %eax
	andq $16, %rax
	testq %rax, %rax
	je .Lelse519
.Lthen517:
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq DeleteTree
	jmp .Lifend518
.Lelse519:
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _DeleteFile
.Lifend518:
.Lifend515:
.Lrcond512:
	subq $48, %rsp
	movq %rbx, %rax
	movq %rax, 32(%rsp)
	leaq -624(%rbp), %rax
	movq %rax, 40(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	callq FindNextFileW
	addq $48, %rsp
	movslq %eax, %rax
	cmpl $0, %eax
	sete %al
	movzbl %al, %eax
	testq %rax, %rax
	je .Lrbody511
.Lrend513:
	subq $48, %rsp
	movq %rbx, %rax
	movq %rax, 32(%rsp)
	movq %rax, %rcx
	callq FindClose
	addq $48, %rsp
.Lifend510:
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	subq $48, %rsp
	pushq %rax
	xorl %eax, %eax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail520
	cmpq -8(%rcx), %rax
	jb .Lrngok521
.Lrngfail520:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok521:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movq %rax, 32(%rsp)
	movq %rax, %rcx
	callq RemoveDirectoryW
	addq $48, %rsp
.Lexit504:
	movq -16(%rbp), %rdi
	callq _StringRelease
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -32(%rbp), %rdi
	callq _DynArrayRelease
	movq -640(%rbp), %rdi
	callq _StringRelease
	movq -648(%rbp), %rbx
	leave
	ret
.type DeleteTree, @function
.section .text.IsWatchedSourceExt,"ax",@progbits
.globl IsWatchedSourceExt
IsWatchedSourceExt:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rbx, -32(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movb %al, %bl
	movq $0, -24(%rbp)
	movq %rdi, %rax
	callq _ExtractFileExt
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	pushq %rax
	leaq __s8 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end537
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s9 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end537:
	testl %eax, %eax
	jnz .Lsc_end536
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s10 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end536:
	testl %eax, %eax
	jnz .Lsc_end535
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s11 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end535:
	testl %eax, %eax
	jnz .Lsc_end534
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s12 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end534:
	testl %eax, %eax
	jnz .Lsc_end533
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s13 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end533:
	testl %eax, %eax
	jnz .Lsc_end532
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s14 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end532:
	testl %eax, %eax
	jnz .Lsc_end531
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, (%rsp)
	leaq __s15 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end531:
	movb %al, %bl
.Lexit530:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movzbq %bl, %rax
	movq -32(%rbp), %rbx
	leave
	ret
.type IsWatchedSourceExt, @function
.section .text.MaxDirSourceMTime,"ax",@progbits
.globl MaxDirSourceMTime
MaxDirSourceMTime:
	pushq %rbp
	movq %rsp, %rbp
	subq $704, %rsp
	movq %r13, -704(%rbp)
	movq %rbx, -672(%rbp)
	movq %r14, -680(%rbp)
	movq %r15, -688(%rbp)
	movq %r12, -696(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, %r12
	xorl %eax, %eax
	movq %rax, %rbx
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	leaq -648(%rbp), %rdi
	xorl %esi, %esi
	movl $592, %edx
	callq memset
	xorl %r15d, %r15d
	xorl %r14d, %r14d
	xorl %eax, %eax
	movq %rax, %rbx
	movq %r12, %rax
	cmpq $0, %rax
	setl %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end570
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _DirectoryExists
	xorl $1, %eax
.Lsc_end570:
	testq %rax, %rax
	jne .Lexit567
.Lifend569:
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s5 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	subq $48, %rsp
	pushq %rax
	xorl %eax, %eax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail571
	cmpq -8(%rcx), %rax
	jb .Lrngok572
.Lrngfail571:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok572:
	imulq $2, %rax
	popq %rcx
	addq %rcx, %rax
	movq %rax, 32(%rsp)
	leaq -648(%rbp), %rax
	movq %rax, 40(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	callq FindFirstFileW
	addq $48, %rsp
	movq %rax, %r15
	cmpq $-1, %rax
	je .Lexit567
.Lifend574:
.Lrbody575:
	leaq -648(%rbp), %rax
	addq $44, %rax
	pushq %rax
	pushq $259
	popq %rsi
	popq %rdi
	callq WideArrToUtf8
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	pushq %rax
	leaq __s6 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end580
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s7 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end580:
	testq %rax, %rax
	je .Lifend579
.Lthen578:
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq -648(%rbp), %rax
	addq $44, %rax
	pushq %rax
	pushq $259
	popq %rsi
	popq %rdi
	callq WideArrToUtf8
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	leaq -648(%rbp), %rcx
	movl 0(%rcx), %eax
	andq $16, %rax
	testq %rax, %rax
	je .Lelse583
.Lthen581:
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s16 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end588
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s17 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end588:
	testl %eax, %eax
	jz .Lsc_end587
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s18 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end587:
	testl %eax, %eax
	jz .Lsc_end586
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s19 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end586:
	testq %rax, %rax
	je .Lifend582
.Lthen584:
	movq -40(%rbp), %rax
	pushq %rax
	movq %r12, %rax
	decq %rax
	movq %rax, %rsi
	popq %rdi
	callq MaxDirSourceMTime
	movq %rax, %r14
	movq %rbx, %rcx
	cmpq %rcx, %rax
	jbe .Lifend590
.Lthen589:
	movq %r14, %rax
	movq %rax, %rbx
.Lifend590:
.Lifend585:
	jmp .Lifend582
.Lelse583:
	movq -48(%rbp), %rax
	movq %rax, %rdi
	callq IsWatchedSourceExt
	movzbq %al, %rax
	testl %eax, %eax
	jz .Lsc_end593
	leaq __s20 + 24(%rip), %rax
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringPos
	cmpq $0, %rax
	setl %al
	movzbl %al, %eax
.Lsc_end593:
	testq %rax, %rax
	je .Lifend592
.Lthen591:
	leaq -648(%rbp), %rcx
	movl 24(%rcx), %eax
	shlq $32, %rax
	movq %rax, %r13
	leaq -648(%rbp), %rcx
	movl 20(%rcx), %eax
	movq %rax, %rcx
	movq %r13, %rax
	orq %rcx, %rax
	movq %rax, %r14
	movq %rbx, %rcx
	cmpq %rcx, %rax
	jbe .Lifend595
.Lthen594:
	movq %r14, %rax
	movq %rax, %rbx
.Lifend595:
.Lifend592:
.Lifend582:
.Lifend579:
.Lrcond576:
	subq $48, %rsp
	movq %r15, %rax
	movq %rax, 32(%rsp)
	leaq -648(%rbp), %rax
	movq %rax, 40(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	callq FindNextFileW
	addq $48, %rsp
	movslq %eax, %rax
	cmpl $0, %eax
	sete %al
	movzbl %al, %eax
	testq %rax, %rax
	je .Lrbody575
.Lrend577:
	subq $48, %rsp
	movq %r15, %rax
	movq %rax, 32(%rsp)
	movq %rax, %rcx
	callq FindClose
	addq $48, %rsp
.Lexit567:
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -40(%rbp), %rdi
	callq _StringRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _DynArrayRelease
	movq %rbx, %rax
	movq -672(%rbp), %rbx
	movq -680(%rbp), %r14
	movq -688(%rbp), %r15
	movq -696(%rbp), %r12
	movq -704(%rbp), %r13
	leave
	ret
.type MaxDirSourceMTime, @function
.section .text.GetSelfDir,"ax",@progbits
.globl GetSelfDir
GetSelfDir:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %r14, -40(%rbp)
	xorl %eax, %eax
	movq %rax, -8(%rbp)
	movq $0, -16(%rbp)
	xorl %r14d, %r14d
	movq $0, -32(%rbp)
	pushq %rax
	movl $1024, %eax
	movq %rax, %rsi
	popq %rdi
	callq _StringSetLength
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	subq $64, %rsp
	xorl %eax, %eax
	movq %rax, 32(%rsp)
	movq -16(%rbp), %rax
	movq %rax, 40(%rsp)
	movl $1024, %eax
	movq %rax, 48(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	movq 48(%rsp), %r8
	callq GetModuleFileNameA
	addq $64, %rsp
	movl %eax, %eax
	movl %eax, %r14d
	movl %r14d, %eax
	cmpl $0, %eax
	jbe .Lelse603
.Lthen601:
	movq -16(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	pushq %rax
	movl %r14d, %eax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	jmp .Lifend602
.Lelse603:
	xorl %eax, %eax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq SysUtils_ExpandFileName
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
.Lifend602:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFilePath
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -8(%rbp)
.Lexit600:
	movq -16(%rbp), %rdi
	callq _StringRelease
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -8(%rbp), %rax
	movq -40(%rbp), %r14
	leave
	ret
.type GetSelfDir, @function
.section .text.FindSiblingExe,"ax",@progbits
.globl FindSiblingExe
FindSiblingExe:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	movq $0, -24(%rbp)
	subq $32, %rsp
	callq GetSelfDir
	movq %rax, (%rsp)
	movq -8(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	je .Lifend606
.Lthen605:
	movq -24(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	jmp .Lexit604
.Lifend606:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
.Lexit604:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -16(%rbp), %rax
	leave
	ret
.type FindSiblingExe, @function
.section .text.StripBom,"ax",@progbits
.globl StripBom
StripBom:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	movq %rdi, %rax
	callq _StringLength
	cmpq $3, %rax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end613
	movq -8(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail614
	cmpq -8(%rcx), %rax
	jb .Lrngok615
.Lrngfail614:
	callq _Raise_RangeError
.Lrngok615:
	addq %rcx, %rax
	movzbl (%rax), %eax
	cmpl $239, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end613:
	testl %eax, %eax
	jz .Lsc_end612
	movq -8(%rbp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail616
	cmpq -8(%rcx), %rax
	jb .Lrngok617
.Lrngfail616:
	callq _Raise_RangeError
.Lrngok617:
	addq %rcx, %rax
	movzbl (%rax), %eax
	cmpl $187, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end612:
	testl %eax, %eax
	jz .Lsc_end611
	movq -8(%rbp), %rax
	pushq %rax
	movl $2, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail618
	cmpq -8(%rcx), %rax
	jb .Lrngok619
.Lrngfail618:
	callq _Raise_RangeError
.Lrngok619:
	addq %rcx, %rax
	movzbl (%rax), %eax
	cmpl $191, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end611:
	testq %rax, %rax
	je .Lelse610
.Lthen608:
	movq -8(%rbp), %rax
	pushq %rax
	movl $3, %eax
	pushq %rax
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	subq $3, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	jmp .Lifend609
.Lelse610:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
.Lifend609:
.Lexit607:
	movq -16(%rbp), %rax
	leave
	ret
.type StripBom, @function
.section .text.ResolveProjPath,"ax",@progbits
.globl ResolveProjPath
ResolveProjPath:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	movq $0, -32(%rbp)
	movq %rsi, %rax
	movq %rax, %rdi
	callq _StringTrim
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend622
.Lthen621:
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	jmp .Lexit620
.Lifend622:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	cmpq $2, %rax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end625
	movq -32(%rbp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail626
	cmpq -8(%rcx), %rax
	jb .Lrngok627
.Lrngfail626:
	callq _Raise_RangeError
.Lrngok627:
	addq %rcx, %rax
	movzbl (%rax), %eax
	pushq %rax
	leaq __s21 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	subq $8, %rsp
	callq _OrdAt
	addq $8, %rsp
	movslq %eax, %rax
	movq %rax, %rcx
	popq %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end625:
	testq %rax, %rax
	je .Lifend624
.Lthen623:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq SysUtils_ExpandFileName
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	jmp .Lexit620
.Lifend624:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	cmpq $1, %rax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end630
	movq -32(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail632
	cmpq -8(%rcx), %rax
	jb .Lrngok633
.Lrngfail632:
	callq _Raise_RangeError
.Lrngok633:
	addq %rcx, %rax
	movzbl (%rax), %eax
	pushq %rax
	leaq __s22 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	subq $8, %rsp
	callq _OrdAt
	addq $8, %rsp
	movslq %eax, %rax
	movq %rax, %rcx
	popq %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end631
	movq -32(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail634
	cmpq -8(%rcx), %rax
	jb .Lrngok635
.Lrngfail634:
	callq _Raise_RangeError
.Lrngok635:
	addq %rcx, %rax
	movzbl (%rax), %eax
	pushq %rax
	leaq __s23 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	subq $8, %rsp
	callq _OrdAt
	addq $8, %rsp
	movslq %eax, %rax
	movq %rax, %rcx
	popq %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end631:
.Lsc_end630:
	testq %rax, %rax
	je .Lifend629
.Lthen628:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq SysUtils_ExpandFileName
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	jmp .Lexit620
.Lifend629:
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	movq -32(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq SysUtils_ExpandFileName
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
.Lexit620:
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -24(%rbp), %rax
	leave
	ret
.type ResolveProjPath, @function
.section .text.ResolveIniFile,"ax",@progbits
.globl ResolveIniFile
ResolveIniFile:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	movq $0, -24(%rbp)
	movq %rdi, %rax
	callq _StringTrim
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	jmp .Lwcond637
.Lwbody638:
	movq -24(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	decq %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
.Lwcond637:
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	cmpq $0, %rax
	setg %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end640
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	subq $1, %rax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	popq %rsi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail641
	cmpq -8(%rcx), %rax
	jb .Lrngok642
.Lrngfail641:
	callq _Raise_RangeError
.Lrngok642:
	addq %rcx, %rax
	movzbl (%rax), %eax
	pushq %rax
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	subq $8, %rsp
	callq _OrdAt
	addq $8, %rsp
	movslq %eax, %rax
	movq %rax, %rcx
	popq %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end640:
	testq %rax, %rax
	jne .Lwbody638
.Lwend639:
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend644
.Lthen643:
	leaq __s6 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
.Lifend644:
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _DirectoryExists
	testq %rax, %rax
	je .Lelse647
.Lthen645:
	subq $32, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s15 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq SysUtils_ExpandFileName
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	jmp .Lifend646
.Lelse647:
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq SysUtils_ExpandFileName
	pushq %rax
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
.Lifend646:
.Lexit636:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -16(%rbp), %rax
	leave
	ret
.type ResolveIniFile, @function
.section .text.AddUniqueItem,"ax",@progbits
.globl AddUniqueItem
AddUniqueItem:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %rbx, -40(%rbp)
	movq %r14, -48(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %ebx, %ebx
	callq _ClassAddRef
	movq -8(%rbp), %rax
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end661
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end661:
	testq %rax, %rax
	jne .Lexit658
.Lifend660:
	xorl %eax, %eax
	movq %rax, %rbx
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, %r14
	movq %rbx, %rax
	movq %r14, %rcx
	cmpq %rcx, %rax
	jg .Lfend665
.Lfbody662:
	subq $32, %rsp
	movq -8(%rbp), %rdi
	pushq %rdi
	movq %rbx, %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, (%rsp)
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testq %rax, %rax
	jne .Lexit658
.Lifend667:
.Lfnext663:
	movq %rbx, %rax
	movq %r14, %rcx
	cmpq %rcx, %rax
	je .Lflast664
	incq %rax
	movq %rax, %rbx
	jmp .Lfbody662
.Lflast664:
	incq %rax
	movq %rax, %rbx
.Lfend665:
	movq -16(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lexit658:
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -40(%rbp), %rbx
	movq -48(%rbp), %r14
	leave
	ret
.type AddUniqueItem, @function
.section .text.AddSplitList,"ax",@progbits
.globl AddSplitList
AddSplitList:
	pushq %rbp
	movq %rsp, %rbp
	subq $80, %rsp
	movq %r13, -80(%rbp)
	movq %rbx, -64(%rbp)
	movq %r14, -72(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	movb %cl, %r14b
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	xorl %ebx, %ebx
	callq _ClassAddRef
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	jmp .Lwcond680
.Lwbody681:
	leaq __s25 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringPos
	movq %rax, %rbx
	testq %rax, %rax
	jl .Lelse685
.Lthen683:
	movq -40(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	movq -40(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	incq %rax
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	movq %rax, %r13
	movq %rbx, %rax
	addq $1, %rax
	movq %rax, %rcx
	movq %r13, %rax
	subq %rcx, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	jmp .Lifend684
.Lelse685:
	movq -40(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
.Lifend684:
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lwcond680
.Lifend687:
	movzbq %r14b, %rax
	testq %rax, %rax
	je .Lifend689
.Lthen688:
	movq -24(%rbp), %rax
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq ResolveProjPath
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
.Lifend689:
	movq -8(%rbp), %rax
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq AddUniqueItem
.Lwcond680:
	movq -40(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	jne .Lwbody681
.Lwend682:
.Lexit679:
	movq -40(%rbp), %rdi
	callq _StringRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -64(%rbp), %rbx
	movq -72(%rbp), %r14
	movq -80(%rbp), %r13
	leave
	ret
.type AddSplitList, @function
.section .text.UnquoteIniVal,"ax",@progbits
.globl UnquoteIniVal
UnquoteIniVal:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rbx, -32(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	xorl %ebx, %ebx
	movq %rdi, %rax
	callq _StringTrim
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	movq %rax, %rdi
	callq _StringLength
	movq %rax, %rbx
	cmpq $2, %rax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end703
	movq -16(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail704
	cmpq -8(%rcx), %rax
	jb .Lrngok705
.Lrngfail704:
	callq _Raise_RangeError
.Lrngok705:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movzbq %al, %rax
	cmpl $34, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end703:
	testl %eax, %eax
	jz .Lsc_end702
	movq -16(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	decq %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail706
	cmpq -8(%rcx), %rax
	jb .Lrngok707
.Lrngfail706:
	callq _Raise_RangeError
.Lrngok707:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movzbq %al, %rax
	cmpl $34, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end702:
	testq %rax, %rax
	je .Lifend701
.Lthen700:
	movq -16(%rbp), %rax
	pushq %rax
	movl $1, %eax
	pushq %rax
	movq %rbx, %rax
	subq $2, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
.Lifend701:
.Lexit699:
	movq -16(%rbp), %rax
	movq -32(%rbp), %rbx
	leave
	ret
.type UnquoteIniVal, @function
.section .text.AddSplitArgs,"ax",@progbits
.globl AddSplitArgs
AddSplitArgs:
	pushq %rbp
	movq %rsp, %rbp
	subq $96, %rsp
	movq %r13, -88(%rbp)
	movq %rbx, -64(%rbp)
	movq %r14, -72(%rbp)
	movq %r15, -80(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq $0, -24(%rbp)
	movq $0, -32(%rbp)
	xorl %ebx, %ebx
	xorl %r15d, %r15d
	xorl %r14d, %r14d
	callq _ClassAddRef
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	movq %rax, %r15
	xorl %eax, %eax
	movb %al, %r14b
	movq %rax, %rbx
	jmp .Lwcond736
.Lwbody737:
	movq -24(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail742
	cmpq -8(%rcx), %rax
	jb .Lrngok743
.Lrngfail742:
	callq _Raise_RangeError
.Lrngok743:
	addq %rcx, %rax
	movzbl (%rax), %eax
	cmpl $34, %eax
	jne .Lelse741
.Lthen739:
	movzbq %r14b, %rax
	xorl $1, %eax
	movb %al, %r14b
	jmp .Lifend740
.Lelse741:
	movzbq %r14b, %rax
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end747
	movq -24(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail750
	cmpq -8(%rcx), %rax
	jb .Lrngok751
.Lrngfail750:
	callq _Raise_RangeError
.Lrngok751:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movq %rax, %r13
	leaq __s25 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	callq _OrdAt
	movslq %eax, %rax
	movq %rax, %rcx
	movq %r13, %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end749
	movq -24(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail752
	cmpq -8(%rcx), %rax
	jb .Lrngok753
.Lrngfail752:
	callq _Raise_RangeError
.Lrngok753:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movq %rax, %r13
	leaq __s26 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	callq _OrdAt
	movslq %eax, %rax
	movq %rax, %rcx
	movq %r13, %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end749:
	testl %eax, %eax
	jnz .Lsc_end748
	movq -24(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail754
	cmpq -8(%rcx), %rax
	jb .Lrngok755
.Lrngfail754:
	callq _Raise_RangeError
.Lrngok755:
	addq %rcx, %rax
	movzbl (%rax), %eax
	cmpl $9, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end748:
.Lsc_end747:
	testq %rax, %rax
	je .Lelse746
.Lthen744:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend745
.Lthen756:
	movq -32(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
.Lifend757:
	jmp .Lifend745
.Lelse746:
	subq $16, %rsp
	movq -24(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail758
	cmpq -8(%rcx), %rax
	jb .Lrngok759
.Lrngfail758:
	callq _Raise_RangeError
.Lrngok759:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %edi
	callq _Chr
	movq %rax, (%rsp)
	movq %rax, %rsi
	leaq -32(%rbp), %rdi
	callq _StringAppend
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	addq $16, %rsp
.Lifend745:
.Lifend740:
	movq %rbx, %rax
	incq %rax
	movq %rax, %rbx
.Lwcond736:
	movq %rbx, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jl .Lwbody737
.Lwend738:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend761
.Lthen760:
	movq -32(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend761:
.Lexit735:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -64(%rbp), %rbx
	movq -72(%rbp), %r14
	movq -80(%rbp), %r15
	movq -88(%rbp), %r13
	leave
	ret
.type AddSplitArgs, @function
.section .text.AddModesList,"ax",@progbits
.globl AddModesList
AddModesList:
	pushq %rbp
	movq %rsp, %rbp
	subq $96, %rsp
	movq %r13, -88(%rbp)
	movq %rbx, -64(%rbp)
	movq %r14, -72(%rbp)
	movq %r15, -80(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq $0, -24(%rbp)
	movq $0, -32(%rbp)
	xorl %ebx, %ebx
	xorl %r14d, %r14d
	callq _ClassAddRef
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	movq %rax, %r14
	xorl %eax, %eax
	movq %rax, %rbx
	movq %r14, %rax
	decq %rax
	movq %rax, %r15
	movq %rbx, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jg .Lfend785
.Lfbody782:
	movq -24(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail790
	cmpq -8(%rcx), %rax
	jb .Lrngok791
.Lrngfail790:
	callq _Raise_RangeError
.Lrngok791:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movq %rax, %r13
	leaq __s25 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	callq _OrdAt
	movslq %eax, %rax
	movq %rax, %rcx
	movq %r13, %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end789
	movq -24(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail792
	cmpq -8(%rcx), %rax
	jb .Lrngok793
.Lrngfail792:
	callq _Raise_RangeError
.Lrngok793:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movq %rax, %r13
	leaq __s27 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	callq _OrdAt
	movslq %eax, %rax
	movq %rax, %rcx
	movq %r13, %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end789:
	testq %rax, %rax
	je .Lelse788
.Lthen786:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend795
.Lthen794:
	movq -8(%rbp), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq AddUniqueItem
.Lifend795:
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	jmp .Lifend787
.Lelse788:
	subq $16, %rsp
	movq -24(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail796
	cmpq -8(%rcx), %rax
	jb .Lrngok797
.Lrngfail796:
	callq _Raise_RangeError
.Lrngok797:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movl %eax, %edi
	callq _Chr
	movq %rax, (%rsp)
	movq %rax, %rsi
	leaq -32(%rbp), %rdi
	callq _StringAppend
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	addq $16, %rsp
.Lifend787:
.Lfnext783:
	movq %rbx, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	je .Lflast784
	incq %rax
	movq %rax, %rbx
	jmp .Lfbody782
.Lflast784:
	incq %rax
	movq %rax, %rbx
.Lfend785:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend799
.Lthen798:
	movq -8(%rbp), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq AddUniqueItem
.Lifend799:
.Lexit781:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -64(%rbp), %rbx
	movq -72(%rbp), %r14
	movq -80(%rbp), %r15
	movq -88(%rbp), %r13
	leave
	ret
.type AddModesList, @function
.section .text.NormalizeProjType,"ax",@progbits
.globl NormalizeProjType
NormalizeProjType:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	movq %rdi, %rax
	callq _StringLowerCase
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	pushq %rax
	leaq __s28 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end804
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s29 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end804:
	testq %rax, %rax
	je .Lelse803
.Lthen801:
	leaq __s30 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	jmp .Lifend802
.Lelse803:
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s31 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end808
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s32 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end808:
	testq %rax, %rax
	je .Lelse807
.Lthen805:
	leaq __s33 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	jmp .Lifend806
.Lelse807:
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s34 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end811
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s35 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end811:
	testq %rax, %rax
	je .Lifend810
.Lthen809:
	leaq __s36 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
.Lifend810:
.Lifend806:
.Lifend802:
.Lexit800:
	movq -16(%rbp), %rax
	leave
	ret
.type NormalizeProjType, @function
.section .text.ApplyIniKey,"ax",@progbits
.globl ApplyIniKey
ApplyIniKey:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	callq _ClassAddRef
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq UnquoteIniVal
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	cmpq $8, %rax
	setg %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end815
	subq $32, %rsp
	movq -16(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	pushq %rax
	movl $8, %eax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, (%rsp)
	leaq __s37 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end815:
	testq %rax, %rax
	je .Lifend814
.Lthen813:
	movq -16(%rbp), %rax
	pushq %rax
	movl $8, %eax
	pushq %rax
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	subq $8, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TProjectCfg_EnsureProfile
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s38 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse818
.Lthen816:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -40(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 16(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 16(%rcx)
	jmp .Lexit812
.Lelse818:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s39 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse821
.Lthen819:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -40(%rbp), %rcx
	movq 24(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 24(%rcx)
	jmp .Lifend820
.Lelse821:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s40 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end825
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s41 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end825:
	testq %rax, %rax
	je .Lelse824
.Lthen822:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -40(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 32(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 32(%rcx)
	jmp .Lifend823
.Lelse824:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s42 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse828
.Lthen826:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -40(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 40(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 40(%rcx)
	jmp .Lifend827
.Lelse828:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s43 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end832
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s44 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end832:
	testq %rax, %rax
	je .Lelse831
.Lthen829:
	movq -56(%rbp), %rax
	pushq %rax
	movq -40(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 48(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 48(%rcx)
	jmp .Lifend830
.Lelse831:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s45 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end837
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s46 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end837:
	testl %eax, %eax
	jnz .Lsc_end836
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s47 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end836:
	testq %rax, %rax
	je .Lelse835
.Lthen833:
	movq -56(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	callq SysUtils_StrToIntDef
	pushq %rax
	movq -40(%rbp), %rcx
	popq %rax
	movl %eax, 56(%rcx)
	jmp .Lifend834
.Lelse835:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s48 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse840
.Lthen838:
	movq -56(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	callq SysUtils_StrToIntDef
	pushq %rax
	movq -40(%rbp), %rcx
	popq %rax
	movl %eax, 60(%rcx)
	jmp .Lifend839
.Lelse840:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s49 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse843
.Lthen841:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rcx
	movq 64(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend842
.Lelse843:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s33 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse846
.Lthen844:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rcx
	movq 72(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend845
.Lelse846:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s50 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse849
.Lthen847:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rcx
	movq 80(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend848
.Lelse849:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s51 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend851
.Lthen850:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rcx
	movq 88(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend851:
.Lifend848:
.Lifend845:
.Lifend842:
.Lifend839:
.Lifend834:
.Lifend830:
.Lifend827:
.Lifend823:
.Lifend820:
.Lifend817:
	jmp .Lexit812
.Lifend814:
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s40 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend853
.Lthen852:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s41 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end858
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s40 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end858:
	testl %eax, %eax
	jnz .Lsc_end857
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s52 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end857:
	testq %rax, %rax
	je .Lelse856
.Lthen854:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 152(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 152(%rcx)
	jmp .Lexit812
.Lelse856:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s48 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend860
.Lthen859:
	movq -56(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	callq SysUtils_StrToIntDef
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movl %eax, 188(%rcx)
.Lifend860:
.Lifend855:
	jmp .Lexit812
.Lifend853:
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s42 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend862
.Lthen861:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s41 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end867
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s42 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end867:
	testl %eax, %eax
	jnz .Lsc_end866
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s53 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end866:
	testq %rax, %rax
	je .Lelse865
.Lthen863:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 160(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 160(%rcx)
	jmp .Lexit812
.Lelse865:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s44 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end871
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s43 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end871:
	testq %rax, %rax
	je .Lelse870
.Lthen868:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 176(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 176(%rcx)
	jmp .Lifend869
.Lelse870:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s54 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end875
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s55 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end875:
	testq %rax, %rax
	je .Lelse874
.Lthen872:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -8(%rbp), %rcx
	movq 168(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 168(%rcx)
	jmp .Lifend873
.Lelse874:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s46 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end879
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s45 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end879:
	testl %eax, %eax
	jnz .Lsc_end878
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s47 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end878:
	testq %rax, %rax
	je .Lifend877
.Lthen876:
	movq -56(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	callq SysUtils_StrToIntDef
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movl %eax, 184(%rcx)
.Lifend877:
.Lifend873:
.Lifend869:
.Lifend864:
	jmp .Lexit812
.Lifend862:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s56 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse882
.Lthen880:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 24(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 24(%rcx)
	jmp .Lifend881
.Lelse882:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s57 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse885
.Lthen883:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 32(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 32(%rcx)
	jmp .Lifend884
.Lelse885:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s58 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse888
.Lthen886:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 40(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 40(%rcx)
	jmp .Lifend887
.Lelse888:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s59 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse891
.Lthen889:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 48(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 48(%rcx)
	jmp .Lifend890
.Lelse891:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s60 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse894
.Lthen892:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 56(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 56(%rcx)
	jmp .Lifend893
.Lelse894:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s61 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse897
.Lthen895:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 64(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 64(%rcx)
	jmp .Lifend896
.Lelse897:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s62 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse900
.Lthen898:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 72(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 72(%rcx)
	jmp .Lifend899
.Lelse900:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s63 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse903
.Lthen901:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -8(%rbp), %rcx
	movq 80(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 80(%rcx)
	jmp .Lifend902
.Lelse903:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s39 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse906
.Lthen904:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -8(%rbp), %rcx
	movq 88(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 88(%rcx)
	jmp .Lifend905
.Lelse906:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s64 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse909
.Lthen907:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -8(%rbp), %rcx
	movq 96(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 96(%rcx)
	jmp .Lifend908
.Lelse909:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s65 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse912
.Lthen910:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -8(%rbp), %rcx
	movq 104(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 104(%rcx)
	jmp .Lifend911
.Lelse912:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s66 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse915
.Lthen913:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq NormalizeProjType
	pushq %rax
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 112(%rcx)
	jmp .Lifend914
.Lelse915:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s38 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse918
.Lthen916:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 120(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 120(%rcx)
	jmp .Lifend917
.Lelse918:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s41 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse921
.Lthen919:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 128(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 128(%rcx)
	jmp .Lifend920
.Lelse921:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s67 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse924
.Lthen922:
	movq -8(%rbp), %rcx
	movq 136(%rcx), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq AddModesList
	jmp .Lifend923
.Lelse924:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s68 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse927
.Lthen925:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 144(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 144(%rcx)
	jmp .Lifend926
.Lelse927:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s40 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end932
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s52 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end932:
	testl %eax, %eax
	jnz .Lsc_end931
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s69 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end931:
	testq %rax, %rax
	je .Lelse930
.Lthen928:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 152(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 152(%rcx)
	jmp .Lifend929
.Lelse930:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s42 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end937
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s53 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end937:
	testl %eax, %eax
	jnz .Lsc_end936
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s70 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end936:
	testq %rax, %rax
	je .Lelse935
.Lthen933:
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 160(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 160(%rcx)
	jmp .Lifend934
.Lelse935:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s55 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end941
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s71 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end941:
	testq %rax, %rax
	je .Lelse940
.Lthen938:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -8(%rbp), %rcx
	movq 168(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 168(%rcx)
	jmp .Lifend939
.Lelse940:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s43 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end945
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s72 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end945:
	testq %rax, %rax
	je .Lelse944
.Lthen942:
	movq -56(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 176(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 176(%rcx)
	jmp .Lifend943
.Lelse944:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s45 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end950
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s46 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end950:
	testl %eax, %eax
	jnz .Lsc_end949
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s47 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end949:
	testq %rax, %rax
	je .Lelse948
.Lthen946:
	movq -56(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	callq SysUtils_StrToIntDef
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movl %eax, 184(%rcx)
	jmp .Lifend947
.Lelse948:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s48 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse953
.Lthen951:
	movq -56(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	callq SysUtils_StrToIntDef
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movl %eax, 188(%rcx)
	jmp .Lifend952
.Lelse953:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s73 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse956
.Lthen954:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -8(%rbp), %rcx
	movq 192(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 192(%rcx)
	jmp .Lifend955
.Lelse956:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s74 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse959
.Lthen957:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -8(%rbp), %rcx
	movq 200(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 200(%rcx)
	jmp .Lifend958
.Lelse959:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s75 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse962
.Lthen960:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 208(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend961
.Lelse962:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s76 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse965
.Lthen963:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 216(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend964
.Lelse965:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s77 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end969
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s78 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end969:
	testq %rax, %rax
	je .Lelse968
.Lthen966:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 224(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend967
.Lelse968:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s79 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse972
.Lthen970:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend971
.Lelse972:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s33 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse975
.Lthen973:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend974
.Lelse975:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s49 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse978
.Lthen976:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 248(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend977
.Lelse978:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s80 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse981
.Lthen979:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 256(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend980
.Lelse981:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s81 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse984
.Lthen982:
	movq -8(%rbp), %rcx
	movq 264(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq AddSplitArgs
	jmp .Lifend983
.Lelse984:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s82 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse987
.Lthen985:
	movq -8(%rbp), %rcx
	movq 272(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq AddSplitArgs
	jmp .Lifend986
.Lelse987:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s50 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end991
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s83 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end991:
	testq %rax, %rax
	je .Lelse990
.Lthen988:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 280(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend989
.Lelse990:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s51 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end995
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s84 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end995:
	testq %rax, %rax
	je .Lelse994
.Lthen992:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 288(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend993
.Lelse994:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s85 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend997
.Lthen996:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 296(%rcx), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq AddSplitList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend997:
.Lifend993:
.Lifend989:
.Lifend986:
.Lifend983:
.Lifend980:
.Lifend977:
.Lifend974:
.Lifend971:
.Lifend967:
.Lifend964:
.Lifend961:
.Lifend958:
.Lifend955:
.Lifend952:
.Lifend947:
.Lifend943:
.Lifend939:
.Lifend934:
.Lifend929:
.Lifend926:
.Lifend923:
.Lifend920:
.Lifend917:
.Lifend914:
.Lifend911:
.Lifend908:
.Lifend905:
.Lifend902:
.Lifend899:
.Lifend896:
.Lifend893:
.Lifend890:
.Lifend887:
.Lifend884:
.Lifend881:
.Lexit812:
	movq -40(%rbp), %rdi
	callq _ClassRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _StringRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	leave
	ret
.type ApplyIniKey, @function
.section .text.LoadProjectCfg,"ax",@progbits
.globl LoadProjectCfg
LoadProjectCfg:
	pushq %rbp
	movq %rsp, %rbp
	subq $208, %rsp
	movq %r15, -208(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	movq $0, -24(%rbp)
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	movq $0, -88(%rbp)
	movq $0, -96(%rbp)
	movq %rdi, %rax
	callq ResolveIniFile
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1000
.Lthen999:
	leaq __s86 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movq -24(%rbp), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movl $2, %edi
	callq _SysWriteNewline
	movl $1, %eax
	movl %eax, %edi
	callq exit
.Lifend1000:
	movl $312, %edi
	leaq _FieldCleanup_TProjectCfg(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_TProjectCfg(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq TProjectCfg_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	movq -24(%rbp), %rax
	pushq %rax
	movq -16(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 16(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 16(%rcx)
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFilePath
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq -16(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 8(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 8(%rcx)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -72(%rbp)
	leaq -192(%rbp), %rdi
	callq _PushExcFrame
	leaq -192(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1002
.Ltry_body1001:
	movq -24(%rbp), %rax
	pushq %rax
	movq -72(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_LoadFromFile
	xorl %eax, %eax
	movq %rax, -80(%rbp)
	movq -72(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, -200(%rbp)
	xorl %eax, %eax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1007
.Lfbody1004:
	movq -72(%rbp), %rdi
	pushq %rdi
	movq -80(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq -80(%rbp), %rax
	testq %rax, %rax
	jne .Lifend1009
.Lthen1008:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq StripBom
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
.Lifend1009:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lfnext1005
.Lifend1011:
	movq -32(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail1015
	cmpq -8(%rcx), %rax
	jb .Lrngok1016
.Lrngfail1015:
	callq _Raise_RangeError
.Lrngok1016:
	addq %rcx, %rax
	movzbl (%rax), %eax
	pushq %rax
	leaq __s87 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	subq $8, %rsp
	callq _OrdAt
	addq $8, %rsp
	movslq %eax, %rax
	movq %rax, %rcx
	popq %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end1014
	movq -32(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail1017
	cmpq -8(%rcx), %rax
	jb .Lrngok1018
.Lrngfail1017:
	callq _Raise_RangeError
.Lrngok1018:
	addq %rcx, %rax
	movzbl (%rax), %eax
	pushq %rax
	leaq __s25 + 24(%rip), %rax
	movq %rax, %rdi
	xorl %esi, %esi
	subq $8, %rsp
	callq _OrdAt
	addq $8, %rsp
	movslq %eax, %rax
	movq %rax, %rcx
	popq %rax
	movslq %eax, %rax
	cmpq %rcx, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end1014:
	testq %rax, %rax
	jne .Lfnext1005
.Lifend1013:
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	movq %rax, -96(%rbp)
	movq -32(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail1022
	cmpq -8(%rcx), %rax
	jb .Lrngok1023
.Lrngfail1022:
	callq _Raise_RangeError
.Lrngok1023:
	addq %rcx, %rax
	movzbl (%rax), %eax
	cmpl $91, %eax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1021
	movq -32(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %rax
	decq %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail1024
	cmpq -8(%rcx), %rax
	jb .Lrngok1025
.Lrngfail1024:
	callq _Raise_RangeError
.Lrngok1025:
	addq %rcx, %rax
	movzbl (%rax), %eax
	cmpl $93, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end1021:
	testq %rax, %rax
	je .Lifend1020
.Lthen1019:
	movq -32(%rbp), %rax
	pushq %rax
	movl $1, %eax
	pushq %rax
	movq -96(%rbp), %rax
	subq $2, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	jmp .Lfnext1005
.Lifend1020:
	leaq __s88 + 24(%rip), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringPos
	movq %rax, -88(%rbp)
	testq %rax, %rax
	jle .Lfnext1005
.Lifend1027:
	movq -32(%rbp), %rax
	pushq %rax
	xorl %eax, %eax
	pushq %rax
	movq -88(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	movq -32(%rbp), %rax
	pushq %rax
	movq -88(%rbp), %rax
	addq $1, %rax
	pushq %rax
	movq -96(%rbp), %rax
	pushq %rax
	movq -88(%rbp), %rax
	addq $1, %rax
	movq %rax, %rcx
	popq %rax
	subq %rcx, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	movq -16(%rbp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	pushq %rax
	movq -40(%rbp), %rax
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	callq ApplyIniKey
.Lfnext1005:
	movq -80(%rbp), %rax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1006
	incq %rax
	movq %rax, -80(%rbp)
	jmp .Lfbody1004
.Lflast1006:
	incq %rax
	movq %rax, -80(%rbp)
.Lfend1007:
	callq _PopExcFrame
	movq -72(%rbp), %rdi
	callq _ClassRelease
	movq $0, -72(%rbp)
	jmp .Lfin_end1003
.Lfin_exc1002:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -72(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -72(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1003:
	movq -16(%rbp), %rcx
	movq 80(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1029
.Lthen1028:
	leaq __s89 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movq -24(%rbp), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movl $2, %edi
	callq _SysWriteNewline
	movq -16(%rbp), %rdi
	callq _ClassRelease
	movq $0, -16(%rbp)
	movl $1, %eax
	movl %eax, %edi
	callq exit
.Lifend1029:
	subq $32, %rsp
	movq -16(%rbp), %rcx
	movq 80(%rcx), %rax
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, (%rsp)
	leaq __s0 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _ChangeFileExt
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	movq -16(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1031
.Lthen1030:
	movq -64(%rbp), %rax
	pushq %rax
	movq -16(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 24(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 24(%rcx)
.Lifend1031:
	movq -16(%rbp), %rcx
	movq 88(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1033
.Lthen1032:
	movq -16(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s30 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1036
.Lthen1034:
	movq -16(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	leaq __s90 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s28 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq ResolveProjPath
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	pushq %rax
	movq -16(%rbp), %rcx
	movq 88(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 88(%rcx)
	jmp .Lifend1035
.Lelse1036:
	movq -16(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s33 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1039
.Lthen1037:
	movq -16(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	leaq __s91 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s31 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq ResolveProjPath
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	pushq %rax
	movq -16(%rbp), %rcx
	movq 88(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 88(%rcx)
	jmp .Lifend1038
.Lelse1039:
	movq -16(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s36 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1042
.Lthen1040:
	movq -16(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	leaq __s90 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s34 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq ResolveProjPath
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	pushq %rax
	movq -16(%rbp), %rcx
	movq 88(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 88(%rcx)
	jmp .Lifend1041
.Lelse1042:
	movq -16(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	leaq __s90 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s92 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq ResolveProjPath
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	pushq %rax
	movq -16(%rbp), %rcx
	movq 88(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 88(%rcx)
.Lifend1041:
.Lifend1038:
.Lifend1035:
.Lifend1033:
.Lexit998:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -40(%rbp), %rdi
	callq _StringRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _StringRelease
	movq -64(%rbp), %rdi
	callq _StringRelease
	movq -72(%rbp), %rdi
	callq _ClassRelease
	movq -16(%rbp), %rax
	movq -208(%rbp), %r15
	leave
	ret
.type LoadProjectCfg, @function
.section .text.RunTool,"ax",@progbits
.globl RunTool
RunTool:
	pushq %rbp
	movq %rsp, %rbp
	subq $176, %rsp
	movq $0, -168(%rbp)
	movq %r15, -160(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movq %rsi, %rdi
	callq _ClassAddRef
	movl $32, %edi
	leaq _FieldCleanup_Process_TProcess(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Process_TProcess(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	xorl %eax, %eax
	movq %rax, %rsi
	movq %rbx, %rdi
	subq $8, %rsp
	callq Process_TProcess_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	leaq -144(%rbp), %rdi
	callq _PushExcFrame
	leaq -144(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1045
.Ltry_body1044:
	movq -8(%rbp), %rax
	pushq %rax
	movq -32(%rbp), %rcx
	pushq %rcx
	movq 8(%rsp), %rdi
	callq _StringAddRef
	popq %rcx
	movq 16(%rcx), %rdi
	pushq %rcx
	callq _StringRelease
	popq %rcx
	popq %rax
	movq %rax, 16(%rcx)
	movq -16(%rbp), %rax
	testq %rax, %rax
	je .Lifend1048
.Lthen1047:
	xorl %eax, %eax
	movq %rax, -40(%rbp)
	movq -16(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, -152(%rbp)
	xorl %eax, %eax
	movq -152(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1052
.Lfbody1049:
	movq -16(%rbp), %rdi
	pushq %rdi
	movq -40(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	movq %rax, %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, -168(%rbp)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq TList_String_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -168(%rbp), %rdi
	callq _ClassRelease
	movq $0, -168(%rbp)
.Lfnext1050:
	movq -40(%rbp), %rax
	movq -152(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1051
	incq %rax
	movq %rax, -40(%rbp)
	jmp .Lfbody1049
.Lflast1051:
	incq %rax
	movq %rax, -40(%rbp)
.Lfend1052:
.Lifend1048:
	movq -32(%rbp), %r10
	movq %r10, %rdi
	callq Process_TProcess_Execute
.Lrbody1053:
	movq -32(%rbp), %r10
	movq %r10, %rdi
	callq Process_TProcess_ReadOutput
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1057
.Lthen1056:
	movq -48(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
.Lifend1057:
.Lrcond1054:
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end1058
	movq -32(%rbp), %rdi
	callq Process_TProcess_GetRunning
	xorl $1, %eax
.Lsc_end1058:
	testq %rax, %rax
	je .Lrbody1053
.Lrend1055:
	movq -32(%rbp), %r10
	movq %r10, %rdi
	callq Process_TProcess_WaitOnExit
	movq -32(%rbp), %rdi
	callq Process_TProcess_GetExitCode
	movq %rax, -24(%rbp)
	callq _PopExcFrame
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq $0, -32(%rbp)
	jmp .Lfin_end1046
.Lfin_exc1045:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -32(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -32(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1046:
.Lexit1043:
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -16(%rbp), %rdi
	callq _ClassRelease
	movq -24(%rbp), %rax
	movq -160(%rbp), %r15
	leave
	ret
.type RunTool, @function
.section .text.WriteTextNoBom,"ax",@progbits
.globl WriteTextNoBom
WriteTextNoBom:
	pushq %rbp
	movq %rsp, %rbp
	subq $144, %rsp
	movq %r15, -136(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq $0, -24(%rbp)
	movq %rdi, %rax
	callq SysUtils_ExpandFileName
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFilePath
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ForceDirectories
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movl $14, %edi
	leaq _FieldCleanup_Streams_TFileOutputStream(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Streams_TFileOutputStream(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rax
	movq %rax, %rsi
	movq %rbx, %rdi
	subq $8, %rsp
	callq Streams_TFileOutputStream_Create_D_S
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	leaq -128(%rbp), %rdi
	callq _PushExcFrame
	leaq -128(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1061
.Ltry_body1060:
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	testq %rax, %rax
	jle .Lifend1064
.Lthen1063:
	movq -16(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringLength
	addq $8, %rsp
	pushq %rax
	movq -24(%rbp), %r10
	popq %rdx
	popq %rsi
	movq %r10, %rdi
	movq (%rdi), %rax
	movq 32(%rax), %rax
	callq *%rax
.Lifend1064:
	callq _PopExcFrame
	movq -24(%rbp), %r10
	movq %r10, %rdi
	movq (%rdi), %rax
	movq 48(%rax), %rax
	callq *%rax
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq $0, -24(%rbp)
	jmp .Lfin_end1062
.Lfin_exc1061:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -24(%rbp), %r10
	movq %r10, %rdi
	movq (%rdi), %rax
	movq 48(%rax), %rax
	subq $8, %rsp
	callq *%rax
	addq $8, %rsp
	movq -24(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -24(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1062:
.Lexit1059:
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq -136(%rbp), %r15
	leave
	ret
.type WriteTextNoBom, @function
.section .text.ReadTextSafe,"ax",@progbits
.globl ReadTextSafe
ReadTextSafe:
	pushq %rbp
	movq %rsp, %rbp
	subq $144, %rsp
	movq %r15, -136(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	movq $0, -24(%rbp)
	movq $0, -32(%rbp)
	movq %rdi, %rax
	callq _FileExists
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1067
.Lthen1066:
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	jmp .Lexit1065
.Lifend1067:
	movl $14, %edi
	leaq _FieldCleanup_Streams_TFileInputStream(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Streams_TFileInputStream(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rax
	movq %rax, %rsi
	movq %rbx, %rdi
	subq $8, %rsp
	callq Streams_TFileInputStream_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	leaq -128(%rbp), %rdi
	callq _PushExcFrame
	leaq -128(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1069
.Ltry_body1068:
	movq -24(%rbp), %r10
	movq %r10, %rdi
	callq Streams_TFileInputStream_Size
	movq %rax, -32(%rbp)
	testq %rax, %rax
	jg .Lifend1072
.Lthen1071:
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	callq _PopExcFrame
	movq -24(%rbp), %r10
	movq %r10, %rdi
	movq (%rdi), %rax
	movq 40(%rax), %rax
	callq *%rax
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq $0, -24(%rbp)
	jmp .Lexit1065
.Lifend1072:
	movq -16(%rbp), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringSetLength
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq -24(%rbp), %r10
	popq %rdx
	popq %rsi
	movq %r10, %rdi
	movq (%rdi), %rax
	movq 32(%rax), %rax
	callq *%rax
	callq _PopExcFrame
	movq -24(%rbp), %r10
	movq %r10, %rdi
	movq (%rdi), %rax
	movq 40(%rax), %rax
	callq *%rax
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq $0, -24(%rbp)
	jmp .Lfin_end1070
.Lfin_exc1069:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -24(%rbp), %r10
	movq %r10, %rdi
	movq (%rdi), %rax
	movq 40(%rax), %rax
	subq $8, %rsp
	callq *%rax
	addq $8, %rsp
	movq -24(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -24(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1070:
.Lexit1065:
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq -16(%rbp), %rax
	movq -136(%rbp), %r15
	leave
	ret
.type ReadTextSafe, @function
.section .text.EffectiveModeName,"ax",@progbits
.globl EffectiveModeName
EffectiveModeName:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %rbx, -40(%rbp)
	movq %rdi, -8(%rbp)
	movb %sil, %bl
	movq %rdx, -24(%rbp)
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	callq _ClassAddRef
	movzbq %bl, %rax
	testq %rax, %rax
	je .Lifend1082
.Lthen1081:
	leaq __s93 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	jmp .Lexit1080
.Lifend1082:
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1084
.Lthen1083:
	movq -8(%rbp), %rcx
	movq 128(%rcx), %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
.Lifend1084:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1086
.Lthen1085:
	leaq __s94 + 24(%rip), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 120(%rcx), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
.Lifend1086:
.Lexit1080:
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -32(%rbp), %rax
	movq -40(%rbp), %rbx
	leave
	ret
.type EffectiveModeName, @function
.section .text.ComputeInputsMaxMTime_Bump,"ax",@progbits
ComputeInputsMaxMTime_Bump:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %r13, -32(%rbp)
	movq %rbx, -24(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, %rbx
	movq %rbx, %rax
	movq %rax, %r13
	movq %rdi, %rcx
	movq (%rcx), %rax
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	jbe .Lifend1092
.Lthen1091:
	movq %rbx, %rax
	movq -8(%rbp), %rcx
	movq %rax, (%rcx)
.Lifend1092:
.Lexit1090:
	movq -24(%rbp), %rbx
	movq -32(%rbp), %r13
	leave
	ret
.type ComputeInputsMaxMTime_Bump, @function
.section .text.ComputeInputsMaxMTime,"ax",@progbits
.globl ComputeInputsMaxMTime
ComputeInputsMaxMTime:
	pushq %rbp
	movq %rsp, %rbp
	subq $144, %rsp
	movq $0, -144(%rbp)
	movq %r14, -96(%rbp)
	movq %r15, -104(%rbp)
	movq %r12, -112(%rbp)
	movq %r13, -120(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	xorl %r14d, %r14d
	xorl %r15d, %r15d
	callq _ClassAddRef
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	pushq %rax
	movl $4, %eax
	movq %rax, %rsi
	popq %rdi
	callq MaxDirSourceMTime
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 16(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 80(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 192(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 200(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	xorl %eax, %eax
	movq %rax, %r14
	movq -8(%rbp), %rcx
	movq 224(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r12
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	jg .Lfend1124
.Lfbody1121:
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 224(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	callq _ClassAddRef
	popq %rdi
	movq %rdi, %rax
	movq %rax, -144(%rbp)
	pushq %rdi
	movq %r14, %rax
	popq %rdi
	movq %rax, %rsi
	subq $8, %rsp
	callq Classes_TStringList_Get
	addq $8, %rsp
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	movq -144(%rbp), %rdi
	callq _ClassRelease
	movq $0, -144(%rbp)
.Lfnext1122:
	movq %r14, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	je .Lflast1123
	incq %rax
	movq %rax, %r14
	jmp .Lfbody1121
.Lflast1123:
	incq %rax
	movq %rax, %r14
.Lfend1124:
	xorl %eax, %eax
	movq %rax, %r14
	movq -8(%rbp), %rcx
	movq 216(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r13
	movq %r14, %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jg .Lfend1128
.Lfbody1125:
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 216(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	callq _ClassAddRef
	popq %rdi
	movq %rdi, %rax
	movq %rax, -144(%rbp)
	pushq %rdi
	movq %r14, %rax
	popq %rdi
	movq %rax, %rsi
	subq $8, %rsp
	callq Classes_TStringList_Get
	addq $8, %rsp
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	movq -144(%rbp), %rdi
	callq _ClassRelease
	movq $0, -144(%rbp)
.Lfnext1126:
	movq %r14, %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	je .Lflast1127
	incq %rax
	movq %rax, %r14
	jmp .Lfbody1125
.Lflast1127:
	incq %rax
	movq %rax, %r14
.Lfend1128:
	xorl %eax, %eax
	movq %rax, %r14
	movq -8(%rbp), %rcx
	movq 208(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -64(%rbp)
	movq %r14, %rax
	movq -64(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1132
.Lfbody1129:
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 208(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	callq _ClassAddRef
	popq %rdi
	movq %rdi, %rax
	movq %rax, -144(%rbp)
	pushq %rdi
	movq %r14, %rax
	popq %rdi
	movq %rax, %rsi
	subq $8, %rsp
	callq Classes_TStringList_Get
	addq $8, %rsp
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	movq -144(%rbp), %rdi
	callq _ClassRelease
	movq $0, -144(%rbp)
.Lfnext1130:
	movq %r14, %rax
	movq -64(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1131
	incq %rax
	movq %rax, %r14
	jmp .Lfbody1129
.Lflast1131:
	incq %rax
	movq %rax, %r14
.Lfend1132:
	xorl %eax, %eax
	movq %rax, %r14
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -72(%rbp)
	movq %r14, %rax
	movq -72(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1136
.Lfbody1133:
	leaq -24(%rbp), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	callq _ClassAddRef
	popq %rdi
	movq %rdi, %rax
	movq %rax, -144(%rbp)
	pushq %rdi
	movq %r14, %rax
	popq %rdi
	movq %rax, %rsi
	subq $8, %rsp
	callq Classes_TStringList_Get
	addq $8, %rsp
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	movq -144(%rbp), %rdi
	callq _ClassRelease
	movq $0, -144(%rbp)
.Lfnext1134:
	movq %r14, %rax
	movq -72(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1135
	incq %rax
	movq %rax, %r14
	jmp .Lfbody1133
.Lflast1135:
	incq %rax
	movq %rax, %r14
.Lfend1136:
	xorl %eax, %eax
	movq %rax, %r14
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -80(%rbp)
	movq %r14, %rax
	movq -80(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1140
.Lfbody1137:
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -144(%rbp)
	pushq %rdi
	movq %r14, %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movl $2, %eax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq MaxDirSourceMTime
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %r15
	movq -144(%rbp), %rdi
	callq _ClassRelease
	movq $0, -144(%rbp)
	leaq -24(%rbp), %rax
	pushq %rax
	movq %r15, %rax
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
.Lfnext1138:
	movq %r14, %rax
	movq -80(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1139
	incq %rax
	movq %rax, %r14
	jmp .Lfbody1137
.Lflast1139:
	incq %rax
	movq %rax, %r14
.Lfend1140:
	movq -16(%rbp), %rax
	testq %rax, %rax
	je .Lifend1142
.Lthen1141:
	xorl %eax, %eax
	movq %rax, %r14
	movq -16(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, -88(%rbp)
	movq %r14, %rax
	movq -88(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1146
.Lfbody1143:
	leaq -24(%rbp), %rax
	pushq %rax
	movq -16(%rbp), %rdi
	pushq %rdi
	callq _ClassAddRef
	popq %rdi
	movq %rdi, %rax
	movq %rax, -144(%rbp)
	pushq %rdi
	movq %r14, %rax
	popq %rdi
	movq %rax, %rsi
	subq $8, %rsp
	callq Classes_TStringList_Get
	addq $8, %rsp
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime_Bump
	movq -144(%rbp), %rdi
	callq _ClassRelease
	movq $0, -144(%rbp)
.Lfnext1144:
	movq %r14, %rax
	movq -88(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1145
	incq %rax
	movq %rax, %r14
	jmp .Lfbody1143
.Lflast1145:
	incq %rax
	movq %rax, %r14
.Lfend1146:
.Lifend1142:
.Lexit1120:
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -24(%rbp), %rax
	movq -96(%rbp), %r14
	movq -104(%rbp), %r15
	movq -112(%rbp), %r12
	movq -120(%rbp), %r13
	leave
	ret
.type ComputeInputsMaxMTime, @function
.section .text.RunPasFmtForProject,"ax",@progbits
.globl RunPasFmtForProject
RunPasFmtForProject:
	pushq %rbp
	movq %rsp, %rbp
	subq $160, %rsp
	movq %r15, -152(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	callq _ClassAddRef
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1150
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s3 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1150:
	testq %rax, %rax
	je .Lifend1149
.Lthen1148:
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	jmp .Lexit1147
.Lifend1149:
	leaq __s95 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1152
.Lthen1151:
	leaq __s96 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movl $2, %edi
	callq _SysWriteNewline
	xorl %eax, %eax
	movq %rax, -24(%rbp)
	jmp .Lexit1147
.Lifend1152:
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	leaq -144(%rbp), %rdi
	callq _PushExcFrame
	leaq -144(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1154
.Ltry_body1153:
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s97 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1158
.Lthen1156:
	leaq __s98 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1157
.Lelse1158:
	leaq __s99 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1157:
	movq -8(%rbp), %rcx
	movslq 188(%rcx), %rax
	testl %eax, %eax
	jle .Lifend1160
.Lthen1159:
	leaq __s100 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movslq 188(%rcx), %rax
	movl %eax, %edi
	callq _IntToStr
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1160:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -32(%rbp), %rax
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunTool
	movq %rax, -24(%rbp)
	callq _PopExcFrame
	movq -40(%rbp), %rdi
	callq _ClassRelease
	movq $0, -40(%rbp)
	jmp .Lfin_end1155
.Lfin_exc1154:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -40(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -40(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1155:
.Lexit1147:
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -40(%rbp), %rdi
	callq _ClassRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -24(%rbp), %rax
	movq -152(%rbp), %r15
	leave
	ret
.type RunPasFmtForProject, @function
.section .text.ReplaceSubstr,"ax",@progbits
.globl ReplaceSubstr
ReplaceSubstr:
	pushq %rbp
	movq %rsp, %rbp
	subq $96, %rsp
	movq %r13, -88(%rbp)
	movq %rbx, -64(%rbp)
	movq %r14, -72(%rbp)
	movq %r15, -80(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	xorl %r14d, %r14d
	xorl %ebx, %ebx
	xorl %r15d, %r15d
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	movq %rax, %r15
	testq %rax, %rax
	jne .Lifend1171
.Lthen1170:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	jmp .Lexit1169
.Lifend1171:
	xorl %eax, %eax
	movq %rax, %rbx
	jmp .Lwcond1172
.Lwbody1173:
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, (%rsp)
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	pushq %rax
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	movq %rbx, %rcx
	subq %rcx, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringPos
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, %r14
	testq %rax, %rax
	jge .Lifend1176
.Lthen1175:
	subq $16, %rsp
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	pushq %rax
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	movq %rbx, %rcx
	subq %rcx, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, (%rsp)
	movq %rax, %rsi
	leaq -32(%rbp), %rdi
	callq _StringAppend
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	addq $16, %rsp
	jmp .Lwend1174
.Lifend1176:
	subq $32, %rsp
	subq $32, %rsp
	movq -32(%rbp), %rax
	movq %rax, (%rsp)
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	pushq %rax
	movq %r14, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq %rbx, %rax
	movq %r14, %rcx
	addq %rcx, %rax
	movq %r15, %rcx
	addq %rcx, %rax
	movq %rax, %rbx
.Lwcond1172:
	movq %rbx, %rax
	movq %rax, %r13
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	movq %rax, %rcx
	movq %r13, %rax
	cmpq %rcx, %rax
	jl .Lwbody1173
.Lwend1174:
.Lexit1169:
	movq -32(%rbp), %rax
	movq -64(%rbp), %rbx
	movq -72(%rbp), %r14
	movq -80(%rbp), %r15
	movq -88(%rbp), %r13
	leave
	ret
.type ReplaceSubstr, @function
.section .text.ExpandHookVars,"ax",@progbits
.globl ExpandHookVars
ExpandHookVars:
	pushq %rbp
	movq %rsp, %rbp
	subq $64, %rsp
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	movq %r8, -40(%rbp)
	movq %r9, -48(%rbp)
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	movq $0, -64(%rbp)
	movq %rdx, %rax
	movq %rax, %rdi
	callq SysUtils_ExpandFileName
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFilePath
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	movq -8(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -56(%rbp), %rax
	pushq %rax
	leaq __s101 + 24(%rip), %rax
	pushq %rax
	movq 16(%rsp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq ReplaceSubstr
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	pushq %rax
	leaq __s102 + 24(%rip), %rax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq ReplaceSubstr
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	pushq %rax
	leaq __s103 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq ReplaceSubstr
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	pushq %rax
	leaq __s104 + 24(%rip), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq ReplaceSubstr
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	pushq %rax
	leaq __s105 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq ReplaceSubstr
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	pushq %rax
	leaq __s106 + 24(%rip), %rax
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq ReplaceSubstr
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
.Lexit1177:
	movq -64(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rax
	leave
	ret
.type ExpandHookVars, @function
.section .text.RunShellHookList,"ax",@progbits
.globl RunShellHookList
RunShellHookList:
	pushq %rbp
	movq %rsp, %rbp
	subq $224, %rsp
	movq %r15, -224(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	movq %r8, -40(%rbp)
	movq %r9, -48(%rbp)
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	movq $0, -88(%rbp)
	movq $0, -96(%rbp)
	movq $0, -104(%rbp)
	callq _ClassAddRef
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	movq -8(%rbp), %rax
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end1181
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end1181:
	testq %rax, %rax
	je .Lifend1180
.Lthen1179:
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	jmp .Lexit1178
.Lifend1180:
	leaq __s107 + 24(%rip), %rax
	movq %rax, %rdi
	callq _GetEnvVar
	pushq %rax
	movq -80(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -80(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1183
.Lthen1182:
	leaq __s108 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -80(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -80(%rbp)
.Lifend1183:
	xorl %eax, %eax
	movq %rax, -64(%rbp)
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, -216(%rbp)
	xorl %eax, %eax
	movq -216(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1187
.Lfbody1184:
	movq -8(%rbp), %rdi
	pushq %rdi
	movq -64(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -16(%rbp), %rax
	pushq %rax
	movq -24(%rbp), %rax
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq -40(%rbp), %rax
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %r9
	popq %r8
	popq %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq ExpandHookVars
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -88(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -88(%rbp)
	leaq __s109 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq 16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s110 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -88(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s111 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -64(%rbp), %rax
	movq %rax, %rdi
	callq _Int64ToStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s112 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -96(%rbp)
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s113 + 24(%rip), %rax
	pushq %rax
	leaq __s114 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	movq %rax, (%rsp)
	leaq __s115 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s116 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -32(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -88(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -96(%rbp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq WriteTextNoBom
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -104(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -104(%rbp)
	leaq -208(%rbp), %rdi
	callq _PushExcFrame
	leaq -208(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1189
.Ltry_body1188:
	leaq __s117 + 24(%rip), %rax
	pushq %rax
	movq -104(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s118 + 24(%rip), %rax
	pushq %rax
	movq -104(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -96(%rbp), %rax
	pushq %rax
	movq -104(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -80(%rbp), %rax
	pushq %rax
	movq -104(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunTool
	movq %rax, -72(%rbp)
	testq %rax, %rax
	je .Lifend1192
.Lthen1191:
	movq -72(%rbp), %rax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq -104(%rbp), %rdi
	callq _ClassRelease
	movq $0, -104(%rbp)
	movq -96(%rbp), %rax
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	je .Lexit1178
.Lthen1193:
	movq -96(%rbp), %rax
	movq %rax, %rdi
	callq _DeleteFile
.Lifend1194:
	jmp .Lexit1178
.Lifend1192:
	callq _PopExcFrame
	movq -104(%rbp), %rdi
	callq _ClassRelease
	movq $0, -104(%rbp)
	movq -96(%rbp), %rax
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	je .Lfin_end1190
.Lthen1195:
	movq -96(%rbp), %rax
	movq %rax, %rdi
	callq _DeleteFile
.Lifend1196:
	jmp .Lfin_end1190
.Lfin_exc1189:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -104(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -104(%rbp)
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _FileExists
	addq $8, %rsp
	testq %rax, %rax
	je .Lifend1198
.Lthen1197:
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DeleteFile
	addq $8, %rsp
.Lifend1198:
	popq %rdi
	callq _Reraise
.Lfin_end1190:
.Lfnext1185:
	movq -64(%rbp), %rax
	movq -216(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1186
	incq %rax
	movq %rax, -64(%rbp)
	jmp .Lfbody1184
.Lflast1186:
	incq %rax
	movq %rax, -64(%rbp)
.Lfend1187:
.Lexit1178:
	movq -80(%rbp), %rdi
	callq _StringRelease
	movq -88(%rbp), %rdi
	callq _StringRelease
	movq -96(%rbp), %rdi
	callq _StringRelease
	movq -104(%rbp), %rdi
	callq _ClassRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -56(%rbp), %rax
	movq -224(%rbp), %r15
	leave
	ret
.type RunShellHookList, @function
.section .text.CopyDirAssetsWorker,"ax",@progbits
.globl CopyDirAssetsWorker
CopyDirAssetsWorker:
	pushq %rbp
	movq %rsp, %rbp
	subq $784, %rsp
	movq %r15, -776(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	leaq -608(%rbp), %rdi
	xorl %esi, %esi
	movl $592, %edx
	callq memset
	movq $0, -616(%rbp)
	movq $0, -624(%rbp)
	movq $0, -632(%rbp)
	movq $0, -640(%rbp)
	movq $0, -648(%rbp)
	movq $0, -656(%rbp)
	movq $0, -664(%rbp)
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _ForceDirectories
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s5 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq Utf8ToWide
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -624(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -624(%rbp)
	subq $48, %rsp
	movq %rax, 32(%rsp)
	leaq -608(%rbp), %rax
	movq %rax, 40(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	callq FindFirstFileW
	addq $48, %rsp
	movq %rax, -616(%rbp)
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end1202
	movq -616(%rbp), %rax
	cmpq $-1, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end1202:
	testq %rax, %rax
	jne .Lexit1199
.Lifend1201:
	leaq -768(%rbp), %rdi
	callq _PushExcFrame
	leaq -768(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1204
.Ltry_body1203:
.Lrbody1206:
	leaq -608(%rbp), %rax
	addq $44, %rax
	pushq %rax
	pushq $259
	popq %rsi
	popq %rdi
	callq WideArrToUtf8
	pushq %rax
	movq -648(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -648(%rbp)
	pushq %rax
	leaq __s6 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1211
	movq -648(%rbp), %rax
	pushq %rax
	leaq __s7 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1211:
	testq %rax, %rax
	jne .Lrcond1207
.Lifend1210:
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	movq -648(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -656(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -656(%rbp)
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	movq -648(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -664(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -664(%rbp)
	leaq -608(%rbp), %rcx
	movl 0(%rcx), %eax
	andq $16, %rax
	testq %rax, %rax
	je .Lelse1214
.Lthen1212:
	movq -656(%rbp), %rax
	pushq %rax
	movq -664(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq CopyDirAssetsWorker
	jmp .Lifend1213
.Lelse1214:
	movq -656(%rbp), %rax
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -632(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -632(%rbp)
	movq -664(%rbp), %rax
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -640(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -640(%rbp)
	subq $64, %rsp
	movq -632(%rbp), %rax
	movq %rax, 32(%rsp)
	movq -640(%rbp), %rax
	movq %rax, 40(%rsp)
	xorl %eax, %eax
	movq %rax, 48(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	movq 48(%rsp), %r8
	callq CopyFileW
	addq $64, %rsp
.Lifend1213:
.Lrcond1207:
	subq $48, %rsp
	movq -616(%rbp), %rax
	movq %rax, 32(%rsp)
	leaq -608(%rbp), %rax
	movq %rax, 40(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	callq FindNextFileW
	addq $48, %rsp
	movslq %eax, %rax
	cmpl $0, %eax
	sete %al
	movzbl %al, %eax
	testq %rax, %rax
	je .Lrbody1206
.Lrend1208:
	callq _PopExcFrame
	subq $48, %rsp
	movq -616(%rbp), %rax
	movq %rax, 32(%rsp)
	movq %rax, %rcx
	callq FindClose
	addq $48, %rsp
	jmp .Lfin_end1205
.Lfin_exc1204:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	subq $40, %rsp
	movq -616(%rbp), %rax
	movq %rax, 32(%rsp)
	movq %rax, %rcx
	callq FindClose
	addq $40, %rsp
	popq %rdi
	callq _Reraise
.Lfin_end1205:
.Lexit1199:
	movq -624(%rbp), %rdi
	callq _DynArrayRelease
	movq -632(%rbp), %rdi
	callq _DynArrayRelease
	movq -640(%rbp), %rdi
	callq _DynArrayRelease
	movq -648(%rbp), %rdi
	callq _StringRelease
	movq -656(%rbp), %rdi
	callq _StringRelease
	movq -664(%rbp), %rdi
	callq _StringRelease
	movq -776(%rbp), %r15
	leave
	ret
.type CopyDirAssetsWorker, @function
.section .text.RunCopyAssets,"ax",@progbits
.globl RunCopyAssets
RunCopyAssets:
	pushq %rbp
	movq %rsp, %rbp
	subq $96, %rsp
	movq $0, -96(%rbp)
	movq %r14, -80(%rbp)
	movq %r15, -88(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	xorl %r14d, %r14d
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	movq $0, -64(%rbp)
	callq _ClassAddRef
	movq -8(%rbp), %rcx
	movq 296(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end1234
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1234:
	testq %rax, %rax
	jne .Lexit1231
.Lifend1233:
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _ForceDirectories
	xorl %eax, %eax
	movq %rax, %r14
	movq -8(%rbp), %rcx
	movq 296(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, %r15
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jg .Lfend1238
.Lfbody1235:
	movq -8(%rbp), %rcx
	movq 296(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -96(%rbp)
	pushq %rdi
	movq %r14, %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq -96(%rbp), %rdi
	callq _ClassRelease
	movq $0, -96(%rbp)
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lfnext1236
.Lifend1240:
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq ResolveProjPath
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	movq %rax, %rdi
	callq _DirectoryExists
	testq %rax, %rax
	je .Lelse1243
.Lthen1241:
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	movq -40(%rbp), %rax
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	movq -40(%rbp), %rax
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq CopyDirAssetsWorker
	leaq __s119 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -48(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	jmp .Lifend1242
.Lelse1243:
	movq -40(%rbp), %rax
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	je .Lelse1246
.Lthen1244:
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	movq -40(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	movq -40(%rbp), %rax
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movq -48(%rbp), %rax
	movq %rax, %rdi
	callq Utf8ToWide
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	subq $64, %rsp
	movq -56(%rbp), %rax
	movq %rax, 32(%rsp)
	movq -64(%rbp), %rax
	movq %rax, 40(%rsp)
	xorl %eax, %eax
	movq %rax, 48(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	movq 48(%rsp), %r8
	callq CopyFileW
	addq $64, %rsp
	leaq __s120 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -48(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	jmp .Lifend1245
.Lelse1246:
	leaq __s121 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movq -40(%rbp), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movl $2, %edi
	callq _SysWriteNewline
.Lifend1245:
.Lifend1242:
.Lfnext1236:
	movq %r14, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	je .Lflast1237
	incq %rax
	movq %rax, %r14
	jmp .Lfbody1235
.Lflast1237:
	incq %rax
	movq %rax, %r14
.Lfend1238:
.Lexit1231:
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -40(%rbp), %rdi
	callq _StringRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _DynArrayRelease
	movq -64(%rbp), %rdi
	callq _DynArrayRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -80(%rbp), %r14
	movq -88(%rbp), %r15
	leave
	ret
.type RunCopyAssets, @function
.section .text.HasAppMetadata,"ax",@progbits
.globl HasAppMetadata
HasAppMetadata:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rbx, -24(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movb %al, %bl
	callq _ClassAddRef
	movq -8(%rbp), %rcx
	movq 32(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jnz .Lsc_end1256
	movq -8(%rbp), %rcx
	movq 40(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1256:
	testl %eax, %eax
	jnz .Lsc_end1255
	movq -8(%rbp), %rcx
	movq 48(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1255:
	testl %eax, %eax
	jnz .Lsc_end1254
	movq -8(%rbp), %rcx
	movq 56(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1254:
	testl %eax, %eax
	jnz .Lsc_end1253
	movq -8(%rbp), %rcx
	movq 64(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1253:
	movb %al, %bl
.Lexit1252:
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movzbq %bl, %rax
	movq -24(%rbp), %rbx
	leave
	ret
.type HasAppMetadata, @function
.section .text.FormatRcVersionTuple,"ax",@progbits
.globl FormatRcVersionTuple
FormatRcVersionTuple:
	pushq %rbp
	movq %rsp, %rbp
	subq $144, %rsp
	movq %rbx, -104(%rbp)
	movq %r14, -112(%rbp)
	movq %r15, -120(%rbp)
	movq %r12, -128(%rbp)
	movq %r13, -136(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	leaq -48(%rbp), %rdi
	xorl %esi, %esi
	movl $32, %edx
	callq memset
	xorl %r14d, %r14d
	xorl %ebx, %ebx
	xorl %r15d, %r15d
	xorl %r12d, %r12d
	xorl %eax, %eax
	movl $3, %eax
	movq %rax, -88(%rbp)
.Lfbody1283:
	xorl %eax, %eax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %r11
	movabsq $0, %r10
	subq %r10, %r11
	movabsq $3, %r10
	cmpq %r10, %r11
	jbe .Lrngok1287
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok1287:
	imulq $8, %rax
	leaq -48(%rbp), %rcx
	addq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	movq %rax, (%rcx)
.Lfnext1284:
	movq %rbx, %rax
	movq -88(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1285
	incq %rax
	movq %rax, %rbx
	jmp .Lfbody1283
.Lflast1285:
	incq %rax
	movq %rax, %rbx
.Lfend1286:
	xorl %eax, %eax
	movq %rax, %r14
	movq %rax, %r15
	movq %rax, %rbx
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	decq %rax
	movq %rax, %r13
	movq %rbx, %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	jg .Lfend1291
.Lfbody1288:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail1292
	cmpq -8(%rcx), %rax
	jb .Lrngok1293
.Lrngfail1292:
	callq _Raise_RangeError
.Lrngok1293:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movzbq %al, %rax
	movb %al, %r12b
	movzbq %r12b, %rax
	cmpl $48, %eax
	setae %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1297
	movzbq %r12b, %rax
	cmpl $57, %eax
	setbe %al
	movzbl %al, %eax
.Lsc_end1297:
	testq %rax, %rax
	je .Lelse1296
.Lthen1294:
	movq %r15, %rax
	imulq $10, %rax, %rax
	pushq %rax
	movzbq %r12b, %rax
	subq $48, %rax
	movq %rax, %rcx
	popq %rax
	addq %rcx, %rax
	movq %rax, %r15
	jmp .Lifend1295
.Lelse1296:
	movzbq %r12b, %rax
	cmpl $46, %eax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end1300
	movzbq %r12b, %rax
	cmpl $44, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end1300:
	testq %rax, %rax
	je .Lifend1299
.Lthen1298:
	movq %r14, %rax
	cmpq $4, %rax
	jge .Lifend1302
.Lthen1301:
	movq %r15, %rax
	pushq %rax
	movq %r14, %rax
	movq %rax, %r11
	movabsq $0, %r10
	subq %r10, %r11
	movabsq $3, %r10
	cmpq %r10, %r11
	jbe .Lrngok1303
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok1303:
	imulq $8, %rax
	leaq -48(%rbp), %rcx
	addq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	movq %rax, (%rcx)
.Lifend1302:
	movq %r14, %rax
	incq %rax
	movq %rax, %r14
	xorl %eax, %eax
	movq %rax, %r15
.Lifend1299:
.Lifend1295:
.Lfnext1289:
	movq %rbx, %rax
	movq %r13, %rcx
	cmpq %rcx, %rax
	je .Lflast1290
	incq %rax
	movq %rax, %rbx
	jmp .Lfbody1288
.Lflast1290:
	incq %rax
	movq %rax, %rbx
.Lfend1291:
	movq %r14, %rax
	cmpq $4, %rax
	jge .Lifend1305
.Lthen1304:
	movq %r15, %rax
	pushq %rax
	movq %r14, %rax
	movq %rax, %r11
	movabsq $0, %r10
	subq %r10, %r11
	movabsq $3, %r10
	cmpq %r10, %r11
	jbe .Lrngok1306
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok1306:
	imulq $8, %rax
	leaq -48(%rbp), %rcx
	addq %rcx, %rax
	movq %rax, %rcx
	popq %rax
	movq %rax, (%rcx)
.Lifend1305:
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq -48(%rbp), %rax
	pushq %rax
	movl $0, %eax
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rdi
	callq _Int64ToStr
	movq %rax, (%rsp)
	leaq __s27 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq -48(%rbp), %rax
	pushq %rax
	movl $1, %eax
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rdi
	callq _Int64ToStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s27 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq -48(%rbp), %rax
	pushq %rax
	movl $2, %eax
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rdi
	callq _Int64ToStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s27 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq -48(%rbp), %rax
	pushq %rax
	movl $3, %eax
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rdi
	callq _Int64ToStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
.Lexit1282:
	movq -104(%rbp), %rbx
	movq -112(%rbp), %r14
	movq -120(%rbp), %r15
	movq -128(%rbp), %r12
	movq -136(%rbp), %r13
	leave
	ret
.type FormatRcVersionTuple, @function
.section .text.RcEscapeStr,"ax",@progbits
.globl RcEscapeStr
RcEscapeStr:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %rbx, -40(%rbp)
	movq %r14, -48(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	xorl %ebx, %ebx
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	xorl %eax, %eax
	movq %rax, %rbx
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _StringLength
	decq %rax
	movq %rax, %r14
	movq %rbx, %rax
	movq %r14, %rcx
	cmpq %rcx, %rax
	jg .Lfend1321
.Lfbody1318:
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail1325
	cmpq -8(%rcx), %rax
	jb .Lrngok1326
.Lrngfail1325:
	callq _Raise_RangeError
.Lrngok1326:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movzbq %al, %rax
	cmpl $34, %eax
	jne .Lelse1324
.Lthen1322:
	subq $16, %rsp
	leaq __s122 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq %rax, %rsi
	leaq -16(%rbp), %rdi
	callq _StringAppend
	addq $16, %rsp
	jmp .Lifend1323
.Lelse1324:
	subq $16, %rsp
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	pushq %rax
	movl $1, %eax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, (%rsp)
	movq %rax, %rsi
	leaq -16(%rbp), %rdi
	callq _StringAppend
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	addq $16, %rsp
.Lifend1323:
.Lfnext1319:
	movq %rbx, %rax
	movq %r14, %rcx
	cmpq %rcx, %rax
	je .Lflast1320
	incq %rax
	movq %rax, %rbx
	jmp .Lfbody1318
.Lflast1320:
	incq %rax
	movq %rax, %rbx
.Lfend1321:
.Lexit1317:
	movq -16(%rbp), %rax
	movq -40(%rbp), %rbx
	movq -48(%rbp), %r14
	leave
	ret
.type RcEscapeStr, @function
.section .text.EnsureAutoVersionRes,"ax",@progbits
.globl EnsureAutoVersionRes
EnsureAutoVersionRes:
	pushq %rbp
	movq %rsp, %rbp
	subq $224, %rsp
	movq %r15, -216(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	movq $0, -88(%rbp)
	movq $0, -96(%rbp)
	movq $0, -104(%rbp)
	callq _ClassAddRef
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq -24(%rbp), %rcx
	movq %rax, (%rcx)
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq HasAppMetadata
	movzbq %al, %rax
	xorl $1, %eax
	testl %eax, %eax
	jnz .Lsc_end1330
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s123 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end1332
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s1 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1332:
	testl %eax, %eax
	jz .Lsc_end1331
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s36 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1331:
.Lsc_end1330:
	testq %rax, %rax
	je .Lifend1329
.Lthen1328:
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	jmp .Lexit1327
.Lifend1329:
	leaq __s124 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1334
.Lthen1333:
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	jmp .Lexit1327
.Lifend1334:
	movq -8(%rbp), %rcx
	movq 32(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1337
.Lthen1335:
	movq -8(%rbp), %rcx
	movq 32(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	jmp .Lifend1336
.Lelse1337:
	leaq __s125 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
.Lifend1336:
	movq -64(%rbp), %rax
	movq %rax, %rdi
	callq FormatRcVersionTuple
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movq -8(%rbp), %rcx
	movq 48(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1340
.Lthen1338:
	movq -8(%rbp), %rcx
	movq 48(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -72(%rbp)
	jmp .Lifend1339
.Lelse1340:
	movq -8(%rbp), %rcx
	movq 40(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -72(%rbp)
.Lifend1339:
	movq -8(%rbp), %rcx
	movq 56(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1343
.Lthen1341:
	movq -8(%rbp), %rcx
	movq 56(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -80(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -80(%rbp)
	jmp .Lifend1342
.Lelse1343:
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -80(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -80(%rbp)
.Lifend1342:
	movq -8(%rbp), %rcx
	movq 64(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1346
.Lthen1344:
	movq -8(%rbp), %rcx
	movq 64(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -88(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -88(%rbp)
	jmp .Lifend1345
.Lelse1346:
	movq -8(%rbp), %rcx
	movq 40(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1349
.Lthen1347:
	leaq __s126 + 24(%rip), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	movq 40(%rcx), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -88(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -88(%rbp)
	jmp .Lifend1348
.Lelse1349:
	leaq __s127 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -88(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -88(%rbp)
.Lifend1348:
.Lifend1345:
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s128 + 24(%rip), %rax
	pushq %rax
	leaq __s129 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	movq %rax, (%rsp)
	leaq __s130 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -56(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s131 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -56(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s132 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s133 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s134 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s135 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s136 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s137 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -72(%rbp), %rax
	movq %rax, %rdi
	callq RcEscapeStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s138 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -80(%rbp), %rax
	movq %rax, %rdi
	callq RcEscapeStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s139 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -64(%rbp), %rax
	movq %rax, %rdi
	callq RcEscapeStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s140 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -88(%rbp), %rax
	movq %rax, %rdi
	callq RcEscapeStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s141 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq RcEscapeStr
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s142 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -64(%rbp), %rax
	movq %rax, %rdi
	callq RcEscapeStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s143 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s144 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s145 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s134 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s146 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s144 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s147 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -96(%rbp)
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s148 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s149 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq -24(%rbp), %rcx
	movq %rax, (%rcx)
	movq -24(%rbp), %rcx
	movq (%rcx), %rax
	movq %rax, %rdi
	callq _FileExists
	testl %eax, %eax
	jz .Lsc_end1352
	subq $32, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	callq ReadTextSafe
	movq %rax, (%rsp)
	movq -96(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1352:
	testq %rax, %rax
	je .Lifend1351
.Lthen1350:
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	jmp .Lexit1327
.Lifend1351:
	movq -48(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -104(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -104(%rbp)
	leaq -208(%rbp), %rdi
	callq _PushExcFrame
	leaq -208(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1354
.Ltry_body1353:
	movq -48(%rbp), %rax
	pushq %rax
	movq -104(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -24(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -104(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -40(%rbp), %rax
	pushq %rax
	movq -104(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunTool
	movq %rax, -32(%rbp)
	callq _PopExcFrame
	movq -104(%rbp), %rdi
	callq _ClassRelease
	movq $0, -104(%rbp)
	jmp .Lfin_end1355
.Lfin_exc1354:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -104(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -104(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1355:
.Lexit1327:
	movq -40(%rbp), %rdi
	callq _StringRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _StringRelease
	movq -64(%rbp), %rdi
	callq _StringRelease
	movq -72(%rbp), %rdi
	callq _StringRelease
	movq -80(%rbp), %rdi
	callq _StringRelease
	movq -88(%rbp), %rdi
	callq _StringRelease
	movq -96(%rbp), %rdi
	callq _StringRelease
	movq -104(%rbp), %rdi
	callq _ClassRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -32(%rbp), %rax
	movq -216(%rbp), %r15
	leave
	ret
.type EnsureAutoVersionRes, @function
.section .text.EnsureCachedRcFiles,"ax",@progbits
.globl EnsureCachedRcFiles
EnsureCachedRcFiles:
	pushq %rbp
	movq %rsp, %rbp
	subq $224, %rsp
	movq $0, -216(%rbp)
	movq %r15, -208(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	xorl %eax, %eax
	movq %rax, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	movq $0, -88(%rbp)
	movq $0, -96(%rbp)
	callq _ClassAddRef
	movq -24(%rbp), %rdi
	callq _ClassAddRef
	movq -32(%rbp), %rdi
	callq _ClassAddRef
	xorl %eax, %eax
	movq %rax, -40(%rbp)
	leaq __s124 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	xorl %eax, %eax
	movq %rax, -80(%rbp)
	movq -8(%rbp), %rcx
	movq 216(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -200(%rbp)
	xorl %eax, %eax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1360
.Lfbody1357:
	movq -8(%rbp), %rcx
	movq 216(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -216(%rbp)
	pushq %rdi
	movq -80(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movq -216(%rbp), %rdi
	callq _ClassRelease
	movq $0, -216(%rbp)
	movq -48(%rbp), %rax
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
	testl %eax, %eax
	jnz .Lsc_end1363
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
.Lsc_end1363:
	testq %rax, %rax
	je .Lifend1362
.Lthen1361:
	movq -56(%rbp), %rax
	pushq %rax
	movq -32(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lfnext1358
.Lifend1362:
	subq $32, %rsp
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, (%rsp)
	leaq __s0 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _ChangeFileExt
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -72(%rbp)
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s150 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -80(%rbp), %rax
	movq %rax, %rdi
	callq _Int64ToStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s151 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -72(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s12 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	movq %rax, %rdi
	callq GetFileMTimeU64
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end1366
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq GetFileMTimeU64
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	cmpq %rcx, %rax
	seta %al
	movzbl %al, %eax
.Lsc_end1366:
	testq %rax, %rax
	je .Lifend1365
.Lthen1364:
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -96(%rbp)
	leaq -192(%rbp), %rdi
	callq _PushExcFrame
	leaq -192(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1368
.Ltry_body1367:
	movq -56(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -64(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -48(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunTool
	movq %rax, -88(%rbp)
	testq %rax, %rax
	je .Lifend1371
.Lthen1370:
	movq -88(%rbp), %rax
	movq %rax, -40(%rbp)
	callq _PopExcFrame
	movq -96(%rbp), %rdi
	callq _ClassRelease
	movq $0, -96(%rbp)
	jmp .Lexit1356
.Lifend1371:
	callq _PopExcFrame
	movq -96(%rbp), %rdi
	callq _ClassRelease
	movq $0, -96(%rbp)
	jmp .Lfin_end1369
.Lfin_exc1368:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -96(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -96(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1369:
.Lifend1365:
	movq -64(%rbp), %rax
	pushq %rax
	movq -24(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lfnext1358:
	movq -80(%rbp), %rax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1359
	incq %rax
	movq %rax, -80(%rbp)
	jmp .Lfbody1357
.Lflast1359:
	incq %rax
	movq %rax, -80(%rbp)
.Lfend1360:
.Lexit1356:
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _StringRelease
	movq -64(%rbp), %rdi
	callq _StringRelease
	movq -72(%rbp), %rdi
	callq _StringRelease
	movq -96(%rbp), %rdi
	callq _ClassRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq -40(%rbp), %rax
	movq -208(%rbp), %r15
	leave
	ret
.type EnsureCachedRcFiles, @function
.section .text.EnsureCachedFrmFiles,"ax",@progbits
.globl EnsureCachedFrmFiles
EnsureCachedFrmFiles:
	pushq %rbp
	movq %rsp, %rbp
	subq $224, %rsp
	movq $0, -216(%rbp)
	movq %r15, -208(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	xorl %eax, %eax
	movq %rax, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	movq $0, -88(%rbp)
	movq $0, -96(%rbp)
	callq _ClassAddRef
	movq -32(%rbp), %rdi
	callq _ClassAddRef
	xorl %eax, %eax
	movq %rax, -40(%rbp)
	movq -24(%rbp), %rcx
	movb %al, (%rcx)
	leaq __s152 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	xorl %eax, %eax
	movq %rax, -80(%rbp)
	movq -8(%rbp), %rcx
	movq 224(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -200(%rbp)
	xorl %eax, %eax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1376
.Lfbody1373:
	movq -8(%rbp), %rcx
	movq 224(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -216(%rbp)
	pushq %rdi
	movq -80(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movq -216(%rbp), %rdi
	callq _ClassRelease
	movq $0, -216(%rbp)
	movq -48(%rbp), %rax
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
	testl %eax, %eax
	jnz .Lsc_end1379
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
.Lsc_end1379:
	testq %rax, %rax
	je .Lifend1378
.Lthen1377:
	movq -56(%rbp), %rax
	pushq %rax
	movq -32(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lfnext1374
.Lifend1378:
	subq $32, %rsp
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, (%rsp)
	leaq __s0 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _ChangeFileExt
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	subq $32, %rsp
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	movq -64(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s20 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -72(%rbp)
	movq %rax, %rdi
	callq GetFileMTimeU64
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end1382
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq GetFileMTimeU64
	pushq %rax
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq GetFileMTimeU64
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	cmpq %rcx, %rax
	seta %al
	movzbl %al, %eax
.Lsc_end1382:
	testq %rax, %rax
	je .Lifend1381
.Lthen1380:
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -96(%rbp)
	leaq -192(%rbp), %rdi
	callq _PushExcFrame
	leaq -192(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1384
.Ltry_body1383:
	movq -56(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -72(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -48(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunTool
	movq %rax, -88(%rbp)
	testq %rax, %rax
	je .Lifend1387
.Lthen1386:
	movq -88(%rbp), %rax
	movq %rax, -40(%rbp)
	callq _PopExcFrame
	movq -96(%rbp), %rdi
	callq _ClassRelease
	movq $0, -96(%rbp)
	jmp .Lexit1372
.Lifend1387:
	callq _PopExcFrame
	movq -96(%rbp), %rdi
	callq _ClassRelease
	movq $0, -96(%rbp)
	jmp .Lfin_end1385
.Lfin_exc1384:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -96(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -96(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1385:
.Lifend1381:
	movl $1, %eax
	movq -24(%rbp), %rcx
	movb %al, (%rcx)
.Lfnext1374:
	movq -80(%rbp), %rax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1375
	incq %rax
	movq %rax, -80(%rbp)
	jmp .Lfbody1373
.Lflast1375:
	incq %rax
	movq %rax, -80(%rbp)
.Lfend1376:
.Lexit1372:
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _StringRelease
	movq -64(%rbp), %rdi
	callq _StringRelease
	movq -72(%rbp), %rdi
	callq _StringRelease
	movq -96(%rbp), %rdi
	callq _ClassRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq -40(%rbp), %rax
	movq -208(%rbp), %r15
	leave
	ret
.type EnsureCachedFrmFiles, @function
.section .text.Fnv1a64Hex,"ax",@progbits
.globl Fnv1a64Hex
Fnv1a64Hex:
	pushq %rbp
	movq %rsp, %rbp
	subq $96, %rsp
	movq %r13, -88(%rbp)
	movq %rbx, -56(%rbp)
	movq %r14, -64(%rbp)
	movq %r15, -72(%rbp)
	movq %r12, -80(%rbp)
	movq %rdi, -8(%rbp)
	xorl %eax, %eax
	movq %rax, -16(%rbp)
	xorl %r14d, %r14d
	xorl %ebx, %ebx
	movabsq $-3750763034362895579, %rax
	movq %rax, %r14
	xorl %eax, %eax
	movq %rdi, %rax
	callq _StringLength
	decq %rax
	movq %rax, %r15
	movq %rbx, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	jg .Lfend1405
.Lfbody1402:
	movq %r14, %rax
	movq %rax, %r13
	movq -8(%rbp), %rax
	pushq %rax
	movq %rbx, %rax
	movq %rax, %rsi
	popq %rdi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail1406
	cmpq -8(%rcx), %rax
	jb .Lrngok1407
.Lrngfail1406:
	callq _Raise_RangeError
.Lrngok1407:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movzbq %al, %rax
	movq %rax, %rcx
	movq %r13, %rax
	xorq %rcx, %rax
	movq %rax, %r13
	movabsq $1099511628211, %rax
	movq %rax, %rcx
	movq %r13, %rax
	imulq %rcx, %rax
	movq %rax, %r14
.Lfnext1403:
	movq %rbx, %rax
	movq %r15, %rcx
	cmpq %rcx, %rax
	je .Lflast1404
	incq %rax
	movq %rax, %rbx
	jmp .Lfbody1402
.Lflast1404:
	incq %rax
	movq %rax, %rbx
.Lfend1405:
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	movl $15, %eax
	movq %rax, %rbx
	xorl %eax, %eax
	movq %rax, %r12
.Lfbody1408:
	subq $16, %rsp
	movq %r14, %rax
	movq %rax, %r13
	movq %rbx, %rax
	imulq $4, %rax, %rax
	movq %rax, %rcx
	movq %r13, %rax
	shrq %cl, %rax
	andq $15, %rax
	pushq %rax
	leaq __s153 + 24(%rip), %rax
	movq %rax, %rdi
	popq %rsi
	movq %rsi, %rax
	movq %rdi, %rcx
	testq %rcx, %rcx
	je .Lrngfail1412
	cmpq -8(%rcx), %rax
	jb .Lrngok1413
.Lrngfail1412:
	callq _Raise_RangeError
.Lrngok1413:
	addq %rcx, %rax
	movzbl (%rax), %eax
	movzbq %al, %rax
	movl %eax, %edi
	callq _Chr
	movq %rax, (%rsp)
	movq %rax, %rsi
	leaq -16(%rbp), %rdi
	callq _StringAppend
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	addq $16, %rsp
.Lfnext1409:
	movq %rbx, %rax
	movq %r12, %rcx
	cmpq %rcx, %rax
	je .Lflast1410
	decq %rax
	movq %rax, %rbx
	jmp .Lfbody1408
.Lflast1410:
	subq $1, %rax
	movq %rax, %rbx
.Lfend1411:
.Lexit1401:
	movq -16(%rbp), %rax
	movq -56(%rbp), %rbx
	movq -64(%rbp), %r14
	movq -72(%rbp), %r15
	movq -80(%rbp), %r12
	movq -88(%rbp), %r13
	leave
	ret
.type Fnv1a64Hex, @function
.section .text.ComputeConfigStamp,"ax",@progbits
.globl ComputeConfigStamp
ComputeConfigStamp:
	pushq %rbp
	movq %rsp, %rbp
	subq $272, %rsp
	movq $0, -272(%rbp)
	movq %r15, -264(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	movq %r8, -40(%rbp)
	movq %r9, -48(%rbp)
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	callq _ClassAddRef
	movq 24(%rbp), %rdi
	callq _ClassAddRef
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	leaq -176(%rbp), %rdi
	callq _PushExcFrame
	leaq -176(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1416
.Ltry_body1415:
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -24(%rbp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -32(%rbp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 32(%rcx), %rax
	pushq %rax
	leaq __s154 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 48(%rcx), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 56(%rcx), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 64(%rcx), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 192(%rcx), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 200(%rcx), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -40(%rbp), %rax
	pushq %rax
	leaq __s154 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	movq %rax, (%rsp)
	movq -48(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movslq 16(%rbp), %rax
	movl %eax, %edi
	callq _IntToStr
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 96(%rcx), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 144(%rcx), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 264(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	callq Classes_TStringList_GetText
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 248(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -184(%rbp)
	xorl %eax, %eax
	movq -184(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1421
.Lfbody1418:
	subq $32, %rsp
	leaq __s155 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 248(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1419:
	movq -72(%rbp), %rax
	movq -184(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1420
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1418
.Lflast1420:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1421:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -192(%rbp)
	xorl %eax, %eax
	movq -192(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1425
.Lfbody1422:
	subq $32, %rsp
	leaq __s156 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1423:
	movq -72(%rbp), %rax
	movq -192(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1424
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1422
.Lflast1424:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1425:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -200(%rbp)
	xorl %eax, %eax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1429
.Lfbody1426:
	subq $32, %rsp
	leaq __s157 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1427:
	movq -72(%rbp), %rax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1428
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1426
.Lflast1428:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1429:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 216(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -208(%rbp)
	xorl %eax, %eax
	movq -208(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1433
.Lfbody1430:
	subq $32, %rsp
	leaq __s158 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 216(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1431:
	movq -72(%rbp), %rax
	movq -208(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1432
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1430
.Lflast1432:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1433:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 208(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -216(%rbp)
	xorl %eax, %eax
	movq -216(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1437
.Lfbody1434:
	subq $32, %rsp
	leaq __s159 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 208(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1435:
	movq -72(%rbp), %rax
	movq -216(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1436
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1434
.Lflast1436:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1437:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 224(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -224(%rbp)
	xorl %eax, %eax
	movq -224(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1441
.Lfbody1438:
	subq $32, %rsp
	leaq __s160 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 224(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1439:
	movq -72(%rbp), %rax
	movq -224(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1440
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1438
.Lflast1440:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1441:
	movq 24(%rbp), %rax
	testq %rax, %rax
	je .Lifend1443
.Lthen1442:
	subq $32, %rsp
	leaq __s161 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq 24(%rbp), %rcx
	movq 24(%rcx), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq 24(%rbp), %rcx
	movq 64(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -232(%rbp)
	xorl %eax, %eax
	movq -232(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1447
.Lfbody1444:
	subq $32, %rsp
	leaq __s162 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq 24(%rbp), %rcx
	movq 64(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1445:
	movq -72(%rbp), %rax
	movq -232(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1446
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1444
.Lflast1446:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1447:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq 24(%rbp), %rcx
	movq 72(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -240(%rbp)
	xorl %eax, %eax
	movq -240(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1451
.Lfbody1448:
	subq $32, %rsp
	leaq __s163 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq 24(%rbp), %rcx
	movq 72(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1449:
	movq -72(%rbp), %rax
	movq -240(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1450
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1448
.Lflast1450:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1451:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq 24(%rbp), %rcx
	movq 80(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -248(%rbp)
	xorl %eax, %eax
	movq -248(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1455
.Lfbody1452:
	subq $32, %rsp
	leaq __s164 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq 24(%rbp), %rcx
	movq 80(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1453:
	movq -72(%rbp), %rax
	movq -248(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1454
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1452
.Lflast1454:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1455:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq 24(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -256(%rbp)
	xorl %eax, %eax
	movq -256(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1459
.Lfbody1456:
	subq $32, %rsp
	leaq __s165 + 24(%rip), %rax
	movq %rax, (%rsp)
	movq 24(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -272(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -272(%rbp), %rdi
	callq _ClassRelease
	movq $0, -272(%rbp)
.Lfnext1457:
	movq -72(%rbp), %rax
	movq -256(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1458
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1456
.Lflast1458:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1459:
.Lifend1443:
	movq -64(%rbp), %rdi
	callq Classes_TStringList_GetText
	pushq %rax
	movq -80(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -80(%rbp)
	callq _PopExcFrame
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq $0, -64(%rbp)
	jmp .Lfin_end1417
.Lfin_exc1416:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -64(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -64(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1417:
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s154 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -80(%rbp), %rax
	movq %rax, %rdi
	callq Fnv1a64Hex
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
.Lexit1414:
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq -80(%rbp), %rdi
	callq _StringRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq 24(%rbp), %rdi
	callq _ClassRelease
	movq -56(%rbp), %rax
	movq -264(%rbp), %r15
	leave
	ret
.type ComputeConfigStamp, @function
.section .text.CollectDebugSdkArgs,"ax",@progbits
.globl CollectDebugSdkArgs
CollectDebugSdkArgs:
	pushq %rbp
	movq %rsp, %rbp
	subq $752, %rsp
	movq %r15, -744(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq $0, -24(%rbp)
	leaq -616(%rbp), %rdi
	xorl %esi, %esi
	movl $592, %edx
	callq memset
	movq $0, -624(%rbp)
	movq $0, -632(%rbp)
	movq $0, -640(%rbp)
	movq -16(%rbp), %rdi
	callq _ClassAddRef
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFilePath
	movq %rax, (%rsp)
	leaq __s166 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq SysUtils_ExpandFileName
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	pushq %rax
	leaq __s167 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _FileExists
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	xorl $1, %eax
	testq %rax, %rax
	jne .Lexit1460
.Lifend1462:
	leaq __s168 + 24(%rip), %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -24(%rbp), %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s169 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq Utf8ToWide
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -632(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -632(%rbp)
	subq $48, %rsp
	movq %rax, 32(%rsp)
	leaq -616(%rbp), %rax
	movq %rax, 40(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	callq FindFirstFileW
	addq $48, %rsp
	movq %rax, -624(%rbp)
	cmpq $0, %rax
	sete %al
	movzbl %al, %eax
	testl %eax, %eax
	jnz .Lsc_end1465
	movq -624(%rbp), %rax
	cmpq $-1, %rax
	sete %al
	movzbl %al, %eax
.Lsc_end1465:
	testq %rax, %rax
	jne .Lexit1460
.Lifend1464:
	leaq -736(%rbp), %rdi
	callq _PushExcFrame
	leaq -736(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1467
.Ltry_body1466:
.Lrbody1469:
	leaq -616(%rbp), %rax
	addq $44, %rax
	pushq %rax
	pushq $259
	popq %rsi
	popq %rdi
	callq WideArrToUtf8
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -640(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -640(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end1475
	movq -640(%rbp), %rax
	pushq %rax
	leaq __s170 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1475:
	testl %eax, %eax
	jz .Lsc_end1474
	movq -640(%rbp), %rax
	pushq %rax
	leaq __s171 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1474:
	testq %rax, %rax
	je .Lifend1473
.Lthen1472:
	leaq __s172 + 24(%rip), %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	subq $32, %rsp
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s22 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	movq %rax, (%rsp)
	leaq -616(%rbp), %rax
	addq $44, %rax
	pushq %rax
	pushq $259
	popq %rsi
	popq %rdi
	callq WideArrToUtf8
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1473:
.Lrcond1470:
	subq $48, %rsp
	movq -624(%rbp), %rax
	movq %rax, 32(%rsp)
	leaq -616(%rbp), %rax
	movq %rax, 40(%rsp)
	movq 32(%rsp), %rcx
	movq 40(%rsp), %rdx
	callq FindNextFileW
	addq $48, %rsp
	movslq %eax, %rax
	cmpl $0, %eax
	sete %al
	movzbl %al, %eax
	testq %rax, %rax
	je .Lrbody1469
.Lrend1471:
	callq _PopExcFrame
	subq $48, %rsp
	movq -624(%rbp), %rax
	movq %rax, 32(%rsp)
	movq %rax, %rcx
	callq FindClose
	addq $48, %rsp
	jmp .Lfin_end1468
.Lfin_exc1467:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	subq $40, %rsp
	movq -624(%rbp), %rax
	movq %rax, 32(%rsp)
	movq %rax, %rcx
	callq FindClose
	addq $40, %rsp
	popq %rdi
	callq _Reraise
.Lfin_end1468:
.Lexit1460:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -632(%rbp), %rdi
	callq _DynArrayRelease
	movq -640(%rbp), %rdi
	callq _StringRelease
	movq -16(%rbp), %rdi
	callq _ClassRelease
	movq -744(%rbp), %r15
	leave
	ret
.type CollectDebugSdkArgs, @function
.section .text.RunProjectLint,"ax",@progbits
.globl RunProjectLint
RunProjectLint:
	pushq %rbp
	movq %rsp, %rbp
	subq $224, %rsp
	movq $0, -216(%rbp)
	movq %r15, -208(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	xorl %eax, %eax
	movq %rax, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movl $0, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	callq _ClassAddRef
	leaq __s173 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	movq GCliLintDisable(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1479
.Lthen1477:
	movq GCliLintDisable(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	jmp .Lifend1478
.Lelse1479:
	movq -8(%rbp), %rcx
	movq 176(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
.Lifend1478:
	movslq GCliLintMaxLines(%rip), %rax
	testl %eax, %eax
	jle .Lelse1482
.Lthen1480:
	movslq GCliLintMaxLines(%rip), %rax
	movl %eax, -56(%rbp)
	jmp .Lifend1481
.Lelse1482:
	movq -8(%rbp), %rcx
	movslq 184(%rcx), %rax
	movl %eax, -56(%rbp)
.Lifend1481:
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	leaq -176(%rbp), %rdi
	callq _PushExcFrame
	leaq -176(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1484
.Ltry_body1483:
	leaq __s99 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s174 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1488
.Lthen1486:
	leaq __s175 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1487
.Lelse1488:
	leaq __s176 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1487:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1490
.Lthen1489:
	leaq __s177 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -24(%rbp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1490:
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1492
.Lthen1491:
	leaq __s178 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -48(%rbp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1492:
	movslq -56(%rbp), %rax
	testl %eax, %eax
	jle .Lifend1494
.Lthen1493:
	leaq __s179 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movslq -56(%rbp), %rax
	movl %eax, %edi
	callq _IntToStr
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1494:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -184(%rbp)
	xorl %eax, %eax
	movq -184(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1498
.Lfbody1495:
	leaq __s180 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -216(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -216(%rbp), %rdi
	callq _ClassRelease
	movq $0, -216(%rbp)
.Lfnext1496:
	movq -72(%rbp), %rax
	movq -184(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1497
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1495
.Lflast1497:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1498:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -192(%rbp)
	xorl %eax, %eax
	movq -192(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1502
.Lfbody1499:
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -216(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFileExt
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, (%rsp)
	leaq __s28 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq -216(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -216(%rbp)
	popq %rax
	testq %rax, %rax
	je .Lelse1505
.Lthen1503:
	leaq __s180 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -216(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFilePath
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -216(%rbp), %rdi
	callq _ClassRelease
	movq $0, -216(%rbp)
	jmp .Lifend1504
.Lelse1505:
	leaq __s172 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -216(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -216(%rbp), %rdi
	callq _ClassRelease
	movq $0, -216(%rbp)
.Lifend1504:
.Lfnext1500:
	movq -72(%rbp), %rax
	movq -192(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1501
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1499
.Lflast1501:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1502:
	xorl %eax, %eax
	movq %rax, -72(%rbp)
	movq -8(%rbp), %rcx
	movq 248(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -200(%rbp)
	xorl %eax, %eax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1509
.Lfbody1506:
	leaq __s181 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 248(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -216(%rbp)
	pushq %rdi
	movq -72(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -216(%rbp), %rdi
	callq _ClassRelease
	movq $0, -216(%rbp)
.Lfnext1507:
	movq -72(%rbp), %rax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1508
	incq %rax
	movq %rax, -72(%rbp)
	jmp .Lfbody1506
.Lflast1508:
	incq %rax
	movq %rax, -72(%rbp)
.Lfend1509:
	leaq __s182 + 24(%rip), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 80(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	leaq __s183 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s184 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -8(%rbp), %rcx
	movq 80(%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	movq -40(%rbp), %rax
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunTool
	movq %rax, -32(%rbp)
	callq _PopExcFrame
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq $0, -64(%rbp)
	jmp .Lfin_end1485
.Lfin_exc1484:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -64(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -64(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1485:
.Lexit1476:
	movq -40(%rbp), %rdi
	callq _StringRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -32(%rbp), %rax
	movq -208(%rbp), %r15
	leave
	ret
.type RunProjectLint, @function
.section .text.AddOptFlagsForMode,"ax",@progbits
.globl AddOptFlagsForMode
AddOptFlagsForMode:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %rbx, -48(%rbp)
	movq %rdi, -8(%rbp)
	movb %sil, %bl
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	movq %r8, -40(%rbp)
	callq _ClassAddRef
	movq -40(%rbp), %rdi
	callq _ClassAddRef
	movzbq %bl, %rax
	testq %rax, %rax
	je .Lelse1565
.Lthen1563:
	leaq __s185 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s186 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s187 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1564
.Lelse1565:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s93 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1568
.Lthen1566:
	leaq __s185 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s186 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s187 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s181 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s188 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1567
.Lelse1568:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s189 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1573
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s190 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1573:
	testl %eax, %eax
	jnz .Lsc_end1572
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s191 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1572:
	testq %rax, %rax
	je .Lelse1571
.Lthen1569:
	leaq __s192 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s181 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s193 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1570
.Lelse1571:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s194 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1576
.Lthen1574:
	leaq __s195 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s181 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s193 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1575
.Lelse1576:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s196 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1580
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s197 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1580:
	testq %rax, %rax
	je .Lelse1579
.Lthen1577:
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s30 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1583
.Lthen1581:
	leaq __s198 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1582
.Lelse1583:
	leaq __s192 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1582:
	leaq __s181 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s193 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1578
.Lelse1579:
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s199 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1587
	movq -24(%rbp), %rax
	pushq %rax
	leaq __s2 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1587:
	testq %rax, %rax
	je .Lelse1586
.Lthen1584:
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s30 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1590
.Lthen1588:
	leaq __s200 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1589
.Lelse1590:
	leaq __s195 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1589:
	leaq __s181 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s193 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1585
.Lelse1586:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s201 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1594
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s202 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1594:
	testq %rax, %rax
	je .Lelse1593
.Lthen1591:
	leaq __s185 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1592
.Lelse1593:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s203 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1597
.Lthen1595:
	leaq __s204 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1596
.Lelse1597:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s205 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1600
.Lthen1598:
	leaq __s195 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1599
.Lelse1600:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s206 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1603
.Lthen1601:
	leaq __s192 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1602
.Lelse1603:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s207 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1606
.Lthen1604:
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s30 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lelse1609
.Lthen1607:
	leaq __s198 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1605
.Lelse1609:
	leaq __s192 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1608:
	jmp .Lifend1605
.Lelse1606:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s2 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1613
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s208 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1613:
	testl %eax, %eax
	jz .Lsc_end1612
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s30 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1612:
	testq %rax, %rax
	je .Lifend1611
.Lthen1610:
	leaq __s200 + 24(%rip), %rax
	pushq %rax
	movq -40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1611:
.Lifend1605:
.Lifend1602:
.Lifend1599:
.Lifend1596:
.Lifend1592:
.Lifend1585:
.Lifend1578:
.Lifend1575:
.Lifend1570:
.Lifend1567:
.Lifend1564:
.Lexit1562:
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq -40(%rbp), %rdi
	callq _ClassRelease
	movq -48(%rbp), %rbx
	leave
	ret
.type AddOptFlagsForMode, @function
.section .text.AddProjectLibArg,"ax",@progbits
.globl AddProjectLibArg
AddProjectLibArg:
	pushq %rbp
	movq %rsp, %rbp
	subq $16, %rsp
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rsi, %rdi
	callq _ClassAddRef
	subq $32, %rsp
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFileExt
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, (%rsp)
	leaq __s28 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testq %rax, %rax
	je .Lelse1617
.Lthen1615:
	leaq __s180 + 24(%rip), %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFilePath
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend1616
.Lelse1617:
	leaq __s172 + 24(%rip), %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rax
	pushq %rax
	movq -16(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1616:
.Lexit1614:
	movq -16(%rbp), %rdi
	callq _ClassRelease
	leave
	ret
.type AddProjectLibArg, @function
.section .text.BuildSingleProject,"ax",@progbits
.globl BuildSingleProject
BuildSingleProject:
	pushq %rbp
	movq %rsp, %rbp
	subq $432, %rsp
	movq $0, -424(%rbp)
	movq %r15, -416(%rbp)
	movq %rdi, -8(%rbp)
	movb %sil, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	movq %r8, -40(%rbp)
	movq %r9, -48(%rbp)
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	movq $0, -88(%rbp)
	movq $0, -96(%rbp)
	movq $0, -104(%rbp)
	movq $0, -112(%rbp)
	movq $0, -120(%rbp)
	movq $0, -128(%rbp)
	movq $0, -136(%rbp)
	movq $0, -144(%rbp)
	movq $0, -152(%rbp)
	movq $0, -160(%rbp)
	movq $0, -168(%rbp)
	movq $0, -176(%rbp)
	movq $0, -184(%rbp)
	movq $0, -192(%rbp)
	movq $0, -200(%rbp)
	movl $0, -208(%rbp)
	movq $0, -216(%rbp)
	movq $0, -224(%rbp)
	movq $0, -232(%rbp)
	movl $0, -240(%rbp)
	callq _ClassAddRef
	movq 40(%rbp), %rdi
	callq _ClassAddRef
	leaq __s173 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	movq -8(%rbp), %rax
	pushq %rax
	movzbq -16(%rbp), %rax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq EffectiveModeName
	pushq %rax
	movq -80(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -80(%rbp)
	pushq %rax
	movq -8(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq TProjectCfg_FindProfile
	pushq %rax
	movq -232(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -232(%rbp)
	cmpq $0, %rax
	setne %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1622
	movq -232(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1622:
	testq %rax, %rax
	je .Lelse1621
.Lthen1619:
	movq -232(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 48(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq 48(%rbp), %rcx
	movq %rax, (%rcx)
	jmp .Lifend1620
.Lelse1621:
	movq -80(%rbp), %rax
	pushq %rax
	leaq __s93 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end1626
	movq -8(%rbp), %rcx
	movq 96(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
.Lsc_end1626:
	testq %rax, %rax
	je .Lelse1625
.Lthen1623:
	movq -8(%rbp), %rcx
	movq 96(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 48(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq 48(%rbp), %rcx
	movq %rax, (%rcx)
	jmp .Lifend1624
.Lelse1625:
	movq -80(%rbp), %rax
	pushq %rax
	leaq __s93 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end1630
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 128(%rcx), %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, (%rsp)
	leaq __s93 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	xorl $1, %eax
.Lsc_end1630:
	testq %rax, %rax
	je .Lelse1629
.Lthen1627:
	subq $32, %rsp
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 88(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _ChangeFileExt
	movq %rax, (%rsp)
	leaq __s209 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rdi
	callq _ExtractFileExt
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 48(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq 48(%rbp), %rcx
	movq %rax, (%rcx)
	jmp .Lifend1628
.Lelse1629:
	movzbq 24(%rbp), %rax
	testl %eax, %eax
	jz .Lsc_end1634
	movzbq 32(%rbp), %rax
	xorl $1, %eax
.Lsc_end1634:
	testq %rax, %rax
	je .Lelse1633
.Lthen1631:
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 88(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _ChangeFileExt
	movq %rax, (%rsp)
	leaq __s151 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -80(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rdi
	callq _ExtractFileExt
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 48(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq 48(%rbp), %rcx
	movq %rax, (%rcx)
	jmp .Lifend1632
.Lelse1633:
	movq -8(%rbp), %rcx
	movq 88(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 48(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq 48(%rbp), %rcx
	movq %rax, (%rcx)
.Lifend1632:
.Lifend1628:
.Lifend1624:
.Lifend1620:
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	movq %rax, %rdi
	callq _ExtractFilePath
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -72(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1636
.Lthen1635:
	movq -72(%rbp), %rax
	movq %rax, %rdi
	callq _ForceDirectories
.Lifend1636:
	movq -8(%rbp), %rcx
	movq 120(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -112(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -112(%rbp)
	movq -8(%rbp), %rcx
	movq 152(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -88(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -88(%rbp)
	movq -8(%rbp), %rcx
	movq 160(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -96(%rbp)
	movq -8(%rbp), %rcx
	movq 168(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -104(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -104(%rbp)
	movq -8(%rbp), %rcx
	movq 176(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -120(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -120(%rbp)
	movq -8(%rbp), %rcx
	movslq 184(%rcx), %rax
	movl %eax, -208(%rbp)
	movq -232(%rbp), %rax
	testq %rax, %rax
	je .Lifend1638
.Lthen1637:
	movq -232(%rbp), %rcx
	movq 16(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1640
.Lthen1639:
	movq -232(%rbp), %rcx
	movq 16(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -112(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -112(%rbp)
.Lifend1640:
	movq -232(%rbp), %rcx
	movq 32(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1642
.Lthen1641:
	movq -232(%rbp), %rcx
	movq 32(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -88(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -88(%rbp)
.Lifend1642:
	movq -232(%rbp), %rcx
	movq 40(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1644
.Lthen1643:
	movq -232(%rbp), %rcx
	movq 40(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -96(%rbp)
.Lifend1644:
	movq -232(%rbp), %rcx
	movq 48(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1646
.Lthen1645:
	movq -232(%rbp), %rcx
	movq 48(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -120(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -120(%rbp)
.Lifend1646:
	movq -232(%rbp), %rcx
	movslq 56(%rcx), %rax
	testl %eax, %eax
	jle .Lifend1648
.Lthen1647:
	movq -232(%rbp), %rcx
	movslq 56(%rcx), %rax
	movl %eax, -208(%rbp)
.Lifend1648:
	movq -232(%rbp), %rcx
	movslq 60(%rcx), %rax
	cmpl $0, %eax
	setg %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1651
	movq -8(%rbp), %rcx
	movslq 188(%rcx), %rax
	cmpl $0, %eax
	sete %al
	movzbl %al, %eax
.Lsc_end1651:
	testq %rax, %rax
	je .Lifend1650
.Lthen1649:
	movq -232(%rbp), %rcx
	movslq 60(%rcx), %rax
	pushq %rax
	movq -8(%rbp), %rcx
	popq %rax
	movl %eax, 188(%rcx)
.Lifend1650:
.Lifend1638:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1653
.Lthen1652:
	movq -32(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -88(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -88(%rbp)
.Lifend1653:
	movq -40(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1655
.Lthen1654:
	movq -40(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -96(%rbp)
.Lifend1655:
	movq -48(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1657
.Lthen1656:
	movq -48(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -104(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -104(%rbp)
.Lifend1657:
	movq GCliLintDisable(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1659
.Lthen1658:
	movq GCliLintDisable(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -120(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -120(%rbp)
.Lifend1659:
	movslq GCliLintMaxLines(%rip), %rax
	testl %eax, %eax
	jle .Lifend1661
.Lthen1660:
	movslq GCliLintMaxLines(%rip), %rax
	movl %eax, -208(%rbp)
.Lifend1661:
	movq -104(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end1664
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1665
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s3 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1665:
.Lsc_end1664:
	testq %rax, %rax
	je .Lifend1663
.Lthen1662:
	leaq __s210 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -96(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -96(%rbp)
.Lifend1663:
	movq -8(%rbp), %rax
	pushq %rax
	movq -88(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunPasFmtForProject
	movq %rax, -200(%rbp)
	testq %rax, %rax
	je .Lifend1667
.Lthen1666:
	movq -200(%rbp), %rax
	movq %rax, -56(%rbp)
	jmp .Lexit1618
.Lifend1667:
	subq $32, %rsp
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s211 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -80(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -128(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -128(%rbp)
	pushq %rax
	leaq __s212 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -136(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -136(%rbp)
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $64, %rsp
	movq -8(%rbp), %rax
	movq %rax, 0(%rsp)
	movq 64(%rsp), %rax
	movq %rax, 8(%rsp)
	movq -80(%rbp), %rax
	movq %rax, 16(%rsp)
	movq -112(%rbp), %rax
	movq %rax, 24(%rsp)
	movq -96(%rbp), %rax
	movq %rax, 32(%rsp)
	movq -120(%rbp), %rax
	movq %rax, 40(%rsp)
	movslq -208(%rbp), %rax
	movq %rax, 48(%rsp)
	movq -232(%rbp), %rax
	movq %rax, 56(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $24, %rsp
	movq 72(%rsp), %rax
	movq %rax, 0(%rsp)
	movq 80(%rsp), %rax
	movq %rax, 8(%rsp)
	callq ComputeConfigStamp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 128(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $96, %rsp
	pushq %rax
	movq -144(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -144(%rbp)
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq GetFileMTimeU64
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, -216(%rbp)
	movzbq 16(%rbp), %rax
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end1672
	movzbq -16(%rbp), %rax
	xorl $1, %eax
.Lsc_end1672:
	testl %eax, %eax
	jz .Lsc_end1671
	movq -216(%rbp), %rax
	cmpq $0, %rax
	seta %al
	movzbl %al, %eax
.Lsc_end1671:
	testl %eax, %eax
	jz .Lsc_end1670
	subq $32, %rsp
	movq -136(%rbp), %rax
	movq %rax, %rdi
	callq ReadTextSafe
	movq %rax, (%rsp)
	movq -144(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1670:
	testq %rax, %rax
	je .Lifend1669
.Lthen1668:
	movq -8(%rbp), %rax
	pushq %rax
	movq 40(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq ComputeInputsMaxMTime
	movq %rax, -224(%rbp)
	cmpq $0, %rax
	seta %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1675
	movq -216(%rbp), %rax
	movq -224(%rbp), %rcx
	cmpq %rcx, %rax
	setae %al
	movzbl %al, %eax
.Lsc_end1675:
	testq %rax, %rax
	je .Lifend1674
.Lthen1673:
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s210 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1678
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s174 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1678:
	testq %rax, %rax
	je .Lifend1677
.Lthen1676:
	movq -8(%rbp), %rax
	pushq %rax
	movq -96(%rbp), %rax
	pushq %rax
	movq -104(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq RunProjectLint
	movq %rax, -200(%rbp)
	testq %rax, %rax
	je .Lifend1680
.Lthen1679:
	movq -200(%rbp), %rax
	movq %rax, -56(%rbp)
	jmp .Lexit1618
.Lifend1680:
.Lifend1677:
	leaq __s213 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	jmp .Lexit1618
.Lifend1674:
.Lifend1669:
	movzbq 16(%rbp), %rax
	testq %rax, %rax
	je .Lifend1682
.Lthen1681:
	movq -128(%rbp), %rax
	movq %rax, %rdi
	callq DeleteTree
.Lifend1682:
	movq -128(%rbp), %rax
	movq %rax, %rdi
	callq _ForceDirectories
	callq GetSelfDir
	pushq %rax
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	subq $64, %rsp
	movq -8(%rbp), %rcx
	movq 280(%rcx), %rax
	movq %rax, 0(%rsp)
	movq 88(%rsp), %rax
	movq %rax, 8(%rsp)
	movq 80(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 72(%rsp), %rax
	movq %rax, 24(%rsp)
	movq -80(%rbp), %rax
	movq %rax, 32(%rsp)
	movq 64(%rsp), %rax
	movq %rax, 40(%rsp)
	leaq __s50 + 24(%rip), %rax
	movq %rax, 48(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $16, %rsp
	movq 64(%rsp), %rax
	movq %rax, 0(%rsp)
	callq RunShellHookList
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 144(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 136(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 128(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 120(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $112, %rsp
	movq %rax, -200(%rbp)
	testq %rax, %rax
	je .Lifend1684
.Lthen1683:
	movq -200(%rbp), %rax
	movq %rax, -56(%rbp)
	jmp .Lexit1618
.Lifend1684:
	movq -232(%rbp), %rax
	testq %rax, %rax
	je .Lifend1686
.Lthen1685:
	callq GetSelfDir
	pushq %rax
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	subq $64, %rsp
	movq -232(%rbp), %rcx
	movq 80(%rcx), %rax
	movq %rax, 0(%rsp)
	movq 88(%rsp), %rax
	movq %rax, 8(%rsp)
	movq 80(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 72(%rsp), %rax
	movq %rax, 24(%rsp)
	movq -80(%rbp), %rax
	movq %rax, 32(%rsp)
	movq 64(%rsp), %rax
	movq %rax, 40(%rsp)
	leaq __s50 + 24(%rip), %rax
	movq %rax, 48(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $16, %rsp
	movq 64(%rsp), %rax
	movq %rax, 0(%rsp)
	callq RunShellHookList
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 144(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 136(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 128(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 120(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $112, %rsp
	movq %rax, -200(%rbp)
	testq %rax, %rax
	je .Lifend1688
.Lthen1687:
	movq -200(%rbp), %rax
	movq %rax, -56(%rbp)
	jmp .Lexit1618
.Lifend1688:
.Lifend1686:
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -160(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -160(%rbp)
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -168(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -168(%rbp)
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -176(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -176(%rbp)
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -184(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -184(%rbp)
	leaq -336(%rbp), %rdi
	callq _PushExcFrame
	leaq -336(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1690
.Ltry_body1689:
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s123 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1694
.Lthen1692:
	leaq __s214 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1693
.Lelse1694:
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s36 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1696
.Lthen1695:
	leaq __s215 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1696:
.Lifend1693:
	movq -8(%rbp), %rax
	pushq %rax
	movzbq -16(%rbp), %rax
	pushq %rax
	movq -80(%rbp), %rax
	pushq %rax
	movq -112(%rbp), %rax
	pushq %rax
	movq -160(%rbp), %rax
	movq %rax, %r8
	popq %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	callq AddOptFlagsForMode
	movq -128(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	pushq %rax
	leaq -152(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq EnsureAutoVersionRes
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, -200(%rbp)
	testq %rax, %rax
	je .Lifend1698
.Lthen1697:
	movq -200(%rbp), %rax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq -184(%rbp), %rdi
	callq _ClassRelease
	movq $0, -184(%rbp)
	movq -176(%rbp), %rdi
	callq _ClassRelease
	movq $0, -176(%rbp)
	movq -168(%rbp), %rdi
	callq _ClassRelease
	movq $0, -168(%rbp)
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	jmp .Lexit1618
.Lifend1698:
	movq -152(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1700
.Lthen1699:
	leaq __s216 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -152(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1700:
	movq -8(%rbp), %rax
	pushq %rax
	movq -128(%rbp), %rax
	pushq %rax
	movq -168(%rbp), %rax
	pushq %rax
	movq -176(%rbp), %rax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	callq EnsureCachedRcFiles
	movq %rax, -200(%rbp)
	testq %rax, %rax
	je .Lifend1702
.Lthen1701:
	movq -200(%rbp), %rax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq -184(%rbp), %rdi
	callq _ClassRelease
	movq $0, -184(%rbp)
	movq -176(%rbp), %rdi
	callq _ClassRelease
	movq $0, -176(%rbp)
	movq -168(%rbp), %rdi
	callq _ClassRelease
	movq $0, -168(%rbp)
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	jmp .Lexit1618
.Lifend1702:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -168(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, -344(%rbp)
	xorl %eax, %eax
	movq -344(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1706
.Lfbody1703:
	leaq __s216 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -168(%rbp), %rdi
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lfnext1704:
	movq -192(%rbp), %rax
	movq -344(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1705
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1703
.Lflast1705:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1706:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -176(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, -352(%rbp)
	xorl %eax, %eax
	movq -352(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1710
.Lfbody1707:
	leaq __s217 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -176(%rbp), %rdi
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lfnext1708:
	movq -192(%rbp), %rax
	movq -352(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1709
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1707
.Lflast1709:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1710:
	movq -8(%rbp), %rax
	pushq %rax
	movq -128(%rbp), %rax
	pushq %rax
	leaq -240(%rbp), %rax
	pushq %rax
	movq -184(%rbp), %rax
	movq %rax, %rcx
	popq %rdx
	popq %rsi
	popq %rdi
	callq EnsureCachedFrmFiles
	movq %rax, -200(%rbp)
	testq %rax, %rax
	je .Lifend1712
.Lthen1711:
	movq -200(%rbp), %rax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq -184(%rbp), %rdi
	callq _ClassRelease
	movq $0, -184(%rbp)
	movq -176(%rbp), %rdi
	callq _ClassRelease
	movq $0, -176(%rbp)
	movq -168(%rbp), %rdi
	callq _ClassRelease
	movq $0, -168(%rbp)
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	jmp .Lexit1618
.Lifend1712:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -184(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, -360(%rbp)
	xorl %eax, %eax
	movq -360(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1716
.Lfbody1713:
	leaq __s218 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -184(%rbp), %rdi
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lfnext1714:
	movq -192(%rbp), %rax
	movq -360(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1715
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1713
.Lflast1715:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1716:
	movzbq -240(%rbp), %rax
	testq %rax, %rax
	je .Lifend1718
.Lthen1717:
	leaq __s180 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -128(%rbp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1718:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -8(%rbp), %rcx
	movq 208(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -368(%rbp)
	xorl %eax, %eax
	movq -368(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1722
.Lfbody1719:
	leaq __s216 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 208(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -424(%rbp)
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -424(%rbp), %rdi
	callq _ClassRelease
	movq $0, -424(%rbp)
.Lfnext1720:
	movq -192(%rbp), %rax
	movq -368(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1721
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1719
.Lflast1721:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1722:
	movq -8(%rbp), %rcx
	movq 192(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1724
.Lthen1723:
	leaq __s219 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 192(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1724:
	movq -8(%rbp), %rcx
	movq 200(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1726
.Lthen1725:
	leaq __s220 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 200(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1726:
	movq -80(%rbp), %rax
	pushq %rax
	leaq __s93 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1729
	movzbq -16(%rbp), %rax
.Lsc_end1729:
	testq %rax, %rax
	je .Lifend1728
.Lthen1727:
	movq -64(%rbp), %rax
	pushq %rax
	movq -160(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq CollectDebugSdkArgs
.Lifend1728:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -376(%rbp)
	xorl %eax, %eax
	movq -376(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1733
.Lfbody1730:
	leaq __s180 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 232(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -424(%rbp)
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -424(%rbp), %rdi
	callq _ClassRelease
	movq $0, -424(%rbp)
.Lfnext1731:
	movq -192(%rbp), %rax
	movq -376(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1732
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1730
.Lflast1732:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1733:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -384(%rbp)
	xorl %eax, %eax
	movq -384(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1737
.Lfbody1734:
	movq -8(%rbp), %rcx
	movq 240(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -424(%rbp)
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddProjectLibArg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -424(%rbp), %rdi
	callq _ClassRelease
	movq $0, -424(%rbp)
.Lfnext1735:
	movq -192(%rbp), %rax
	movq -384(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1736
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1734
.Lflast1736:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1737:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -8(%rbp), %rcx
	movq 248(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -392(%rbp)
	xorl %eax, %eax
	movq -392(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1741
.Lfbody1738:
	leaq __s181 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 248(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -424(%rbp)
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -424(%rbp), %rdi
	callq _ClassRelease
	movq $0, -424(%rbp)
.Lfnext1739:
	movq -192(%rbp), %rax
	movq -392(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1740
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1738
.Lflast1740:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1741:
	movq -232(%rbp), %rax
	testq %rax, %rax
	je .Lifend1743
.Lthen1742:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -232(%rbp), %rcx
	movq 72(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -400(%rbp)
	xorl %eax, %eax
	movq -400(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1747
.Lfbody1744:
	movq -232(%rbp), %rcx
	movq 72(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -424(%rbp)
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddProjectLibArg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -424(%rbp), %rdi
	callq _ClassRelease
	movq $0, -424(%rbp)
.Lfnext1745:
	movq -192(%rbp), %rax
	movq -400(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1746
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1744
.Lflast1746:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1747:
	xorl %eax, %eax
	movq %rax, -192(%rbp)
	movq -232(%rbp), %rcx
	movq 64(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -408(%rbp)
	xorl %eax, %eax
	movq -408(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1751
.Lfbody1748:
	leaq __s181 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -232(%rbp), %rcx
	movq 64(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -424(%rbp)
	pushq %rdi
	movq -192(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -424(%rbp), %rdi
	callq _ClassRelease
	movq $0, -424(%rbp)
.Lfnext1749:
	movq -192(%rbp), %rax
	movq -408(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1750
	incq %rax
	movq %rax, -192(%rbp)
	jmp .Lfbody1748
.Lflast1750:
	incq %rax
	movq %rax, -192(%rbp)
.Lfend1751:
.Lifend1743:
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s210 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1754
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s174 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1754:
	testq %rax, %rax
	je .Lifend1753
.Lthen1752:
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s174 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1757
.Lthen1755:
	leaq __s175 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	jmp .Lifend1756
.Lelse1757:
	leaq __s176 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1756:
	movq -104(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1759
.Lthen1758:
	leaq __s177 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -104(%rbp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1759:
	movq -120(%rbp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1761
.Lthen1760:
	leaq __s178 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -120(%rbp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1761:
	movslq -208(%rbp), %rax
	testl %eax, %eax
	jle .Lifend1763
.Lthen1762:
	leaq __s179 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movslq -208(%rbp), %rax
	movl %eax, %edi
	callq _IntToStr
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1763:
.Lifend1753:
	leaq __s182 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -8(%rbp), %rcx
	movq 80(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s33 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1766
.Lthen1764:
	leaq __s221 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -128(%rbp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq __s222 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend1765
.Lelse1766:
	movq -8(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s30 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	je .Lifend1768
.Lthen1767:
	leaq __s221 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq -128(%rbp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
.Lifend1768:
	leaq __s223 + 24(%rip), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -160(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1765:
	leaq __s224 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s225 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -80(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s226 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	movq -64(%rbp), %rax
	pushq %rax
	movq -160(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunTool
	movq %rax, -56(%rbp)
	testq %rax, %rax
	jne .Lifend1770
.Lthen1769:
	movq -8(%rbp), %rax
	pushq %rax
	movq -72(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunCopyAssets
	callq GetSelfDir
	pushq %rax
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	subq $64, %rsp
	movq -8(%rbp), %rcx
	movq 288(%rcx), %rax
	movq %rax, 0(%rsp)
	movq 88(%rsp), %rax
	movq %rax, 8(%rsp)
	movq 80(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 72(%rsp), %rax
	movq %rax, 24(%rsp)
	movq -80(%rbp), %rax
	movq %rax, 32(%rsp)
	movq 64(%rsp), %rax
	movq %rax, 40(%rsp)
	leaq __s51 + 24(%rip), %rax
	movq %rax, 48(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $16, %rsp
	movq 64(%rsp), %rax
	movq %rax, 0(%rsp)
	callq RunShellHookList
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 144(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 136(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 128(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 120(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $112, %rsp
	movq %rax, -200(%rbp)
	testq %rax, %rax
	jne .Lifend1772
.Lthen1771:
	movq -232(%rbp), %rax
	testq %rax, %rax
	je .Lifend1774
.Lthen1773:
	callq GetSelfDir
	pushq %rax
	movq 48(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq -8(%rbp), %rcx
	movq 8(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -8(%rbp), %rcx
	movq 24(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	subq $64, %rsp
	movq -232(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, 0(%rsp)
	movq 88(%rsp), %rax
	movq %rax, 8(%rsp)
	movq 80(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 72(%rsp), %rax
	movq %rax, 24(%rsp)
	movq -80(%rbp), %rax
	movq %rax, 32(%rsp)
	movq 64(%rsp), %rax
	movq %rax, 40(%rsp)
	leaq __s51 + 24(%rip), %rax
	movq %rax, 48(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $16, %rsp
	movq 64(%rsp), %rax
	movq %rax, 0(%rsp)
	callq RunShellHookList
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 144(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 136(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 128(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 120(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $112, %rsp
	movq %rax, -200(%rbp)
.Lifend1774:
.Lifend1772:
	movq -200(%rbp), %rax
	testq %rax, %rax
	je .Lelse1777
.Lthen1775:
	movq -200(%rbp), %rax
	movq %rax, -56(%rbp)
	jmp .Lifend1776
.Lelse1777:
	movq -136(%rbp), %rax
	pushq %rax
	movq -144(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
.Lifend1776:
.Lifend1770:
	callq _PopExcFrame
	movq -184(%rbp), %rdi
	callq _ClassRelease
	movq $0, -184(%rbp)
	movq -176(%rbp), %rdi
	callq _ClassRelease
	movq $0, -176(%rbp)
	movq -168(%rbp), %rdi
	callq _ClassRelease
	movq $0, -168(%rbp)
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	jmp .Lfin_end1691
.Lfin_exc1690:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -184(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -184(%rbp)
	movq -176(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -176(%rbp)
	movq -168(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -168(%rbp)
	movq -160(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -160(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1691:
.Lexit1618:
	movq -64(%rbp), %rdi
	callq _StringRelease
	movq -72(%rbp), %rdi
	callq _StringRelease
	movq -80(%rbp), %rdi
	callq _StringRelease
	movq -88(%rbp), %rdi
	callq _StringRelease
	movq -96(%rbp), %rdi
	callq _StringRelease
	movq -104(%rbp), %rdi
	callq _StringRelease
	movq -112(%rbp), %rdi
	callq _StringRelease
	movq -120(%rbp), %rdi
	callq _StringRelease
	movq -128(%rbp), %rdi
	callq _StringRelease
	movq -136(%rbp), %rdi
	callq _StringRelease
	movq -144(%rbp), %rdi
	callq _StringRelease
	movq -152(%rbp), %rdi
	callq _StringRelease
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq -168(%rbp), %rdi
	callq _ClassRelease
	movq -176(%rbp), %rdi
	callq _ClassRelease
	movq -184(%rbp), %rdi
	callq _ClassRelease
	movq -232(%rbp), %rdi
	callq _ClassRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	movq 40(%rbp), %rdi
	callq _ClassRelease
	movq -56(%rbp), %rax
	movq -416(%rbp), %r15
	leave
	ret
.type BuildSingleProject, @function
.section .text.BuildWithDeps,"ax",@progbits
.globl BuildWithDeps
BuildWithDeps:
	pushq %rbp
	movq %rsp, %rbp
	subq $384, %rsp
	movq $0, -384(%rbp)
	movq %r15, -376(%rbp)
	movq %rdi, -8(%rbp)
	movb %sil, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq %rcx, -32(%rbp)
	movq %r8, -40(%rbp)
	movq %r9, -48(%rbp)
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	movq $0, -88(%rbp)
	movq $0, -96(%rbp)
	movq $0, -104(%rbp)
	movq $0, -112(%rbp)
	movq $0, -120(%rbp)
	movq $0, -128(%rbp)
	movq $0, -136(%rbp)
	movq $0, -144(%rbp)
	movq $0, -152(%rbp)
	movq $0, -160(%rbp)
	movq 40(%rbp), %rdi
	callq _ClassAddRef
	movq 48(%rbp), %rdi
	callq _ClassAddRef
	movq 56(%rbp), %rdi
	callq _ClassAddRef
	movq 64(%rbp), %rdi
	callq _ClassAddRef
	movq 72(%rbp), %rdi
	callq _ClassAddRef
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq LoadProjectCfg
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -152(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -152(%rbp)
	movl $72, %edi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq -160(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -160(%rbp)
	leaq -256(%rbp), %rdi
	callq _PushExcFrame
	leaq -256(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1780
.Ltry_body1779:
	movq -64(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -72(%rbp)
	pushq %rax
	movq 40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_IndexOf
	cmpq $0, %rax
	setge %al
	movzbl %al, %eax
	testq %rax, %rax
	je .Lifend1783
.Lthen1782:
	leaq __s227 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movq -64(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movl $2, %edi
	callq _SysWriteNewline
	movl $1, %eax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	movq -152(%rbp), %rdi
	callq _ClassRelease
	movq $0, -152(%rbp)
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq $0, -64(%rbp)
	jmp .Lexit1778
.Lifend1783:
	movq -72(%rbp), %rax
	pushq %rax
	movq 48(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_IndexOf
	movq %rax, -136(%rbp)
	testq %rax, %rax
	jl .Lifend1785
.Lthen1784:
	movq 56(%rbp), %rdi
	pushq %rdi
	movq -136(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 80(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq 80(%rbp), %rcx
	movq %rax, (%rcx)
	movq 64(%rbp), %rdi
	pushq %rdi
	movq -136(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 88(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq 88(%rbp), %rcx
	movq %rax, (%rcx)
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	movq -152(%rbp), %rdi
	callq _ClassRelease
	movq $0, -152(%rbp)
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq $0, -64(%rbp)
	jmp .Lexit1778
.Lifend1785:
	movq -72(%rbp), %rax
	pushq %rax
	movq 40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	leaq -352(%rbp), %rdi
	callq _PushExcFrame
	leaq -352(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1787
.Ltry_body1786:
	xorl %eax, %eax
	movq %rax, -120(%rbp)
	movq -64(%rbp), %rcx
	movq 256(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -360(%rbp)
	xorl %eax, %eax
	movq -360(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1792
.Lfbody1789:
	movq -64(%rbp), %rcx
	movq 256(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -384(%rbp)
	pushq %rdi
	movq -120(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq ResolveIniFile
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -80(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -80(%rbp)
	movq -384(%rbp), %rdi
	callq _ClassRelease
	movq $0, -384(%rbp)
	movq -80(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	subq $128, %rsp
	movq 136(%rsp), %rax
	movq %rax, 0(%rsp)
	xorl %eax, %eax
	movq %rax, 8(%rsp)
	movq 128(%rsp), %rax
	movq %rax, 16(%rsp)
	leaq __s0 + 24(%rip), %rax
	movq %rax, 24(%rsp)
	leaq __s0 + 24(%rip), %rax
	movq %rax, 32(%rsp)
	leaq __s0 + 24(%rip), %rax
	movq %rax, 40(%rsp)
	movzbq 16(%rbp), %rax
	movq %rax, 48(%rsp)
	xorl %eax, %eax
	movq %rax, 56(%rsp)
	movl $1, %eax
	movq %rax, 64(%rsp)
	movq 40(%rbp), %rax
	movq %rax, 72(%rsp)
	movq 48(%rbp), %rax
	movq %rax, 80(%rsp)
	movq 56(%rbp), %rax
	movq %rax, 88(%rsp)
	movq 64(%rbp), %rax
	movq %rax, 96(%rsp)
	movq 72(%rbp), %rax
	movq %rax, 104(%rsp)
	leaq -88(%rbp), %rax
	movq %rax, 112(%rsp)
	leaq -96(%rbp), %rax
	movq %rax, 120(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $80, %rsp
	movq 128(%rsp), %rax
	movq %rax, 0(%rsp)
	movq 136(%rsp), %rax
	movq %rax, 8(%rsp)
	movq 144(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 152(%rsp), %rax
	movq %rax, 24(%rsp)
	movq 160(%rsp), %rax
	movq %rax, 32(%rsp)
	movq 168(%rsp), %rax
	movq %rax, 40(%rsp)
	movq 176(%rsp), %rax
	movq %rax, 48(%rsp)
	movq 184(%rsp), %rax
	movq %rax, 56(%rsp)
	movq 192(%rsp), %rax
	movq %rax, 64(%rsp)
	movq 200(%rsp), %rax
	movq %rax, 72(%rsp)
	callq BuildWithDeps
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 256(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 248(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $224, %rsp
	movq %rax, -144(%rbp)
	testq %rax, %rax
	je .Lifend1794
.Lthen1793:
	movq -144(%rbp), %rax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq 40(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	pushq %rax
	movq 40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Delete
	callq _PopExcFrame
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	movq -152(%rbp), %rdi
	callq _ClassRelease
	movq $0, -152(%rbp)
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq $0, -64(%rbp)
	jmp .Lexit1778
.Lifend1794:
	movq -88(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq -152(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s30 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1797
.Lthen1795:
	movq -88(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFilePath
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rcx
	movq 232(%rcx), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddUniqueItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend1796
.Lelse1797:
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s33 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lelse1800
.Lthen1798:
	movq -88(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rcx
	movq 240(%rcx), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddUniqueItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend1799
.Lelse1800:
	movq -96(%rbp), %rax
	pushq %rax
	leaq __s36 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1802
.Lthen1801:
	movq -88(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -160(%rbp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddUniqueItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend1802:
.Lifend1799:
.Lifend1796:
.Lfnext1790:
	movq -120(%rbp), %rax
	movq -360(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1791
	incq %rax
	movq %rax, -120(%rbp)
	jmp .Lfbody1789
.Lflast1791:
	incq %rax
	movq %rax, -120(%rbp)
.Lfend1792:
	movq -24(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -32(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq -40(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	subq $96, %rsp
	movq -64(%rbp), %rax
	movq %rax, 0(%rsp)
	movzbq -16(%rbp), %rax
	movq %rax, 8(%rsp)
	movq 120(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 112(%rsp), %rax
	movq %rax, 24(%rsp)
	movq 104(%rsp), %rax
	movq %rax, 32(%rsp)
	movq 96(%rsp), %rax
	movq %rax, 40(%rsp)
	movzbq 16(%rbp), %rax
	movq %rax, 48(%rsp)
	movzbq 24(%rbp), %rax
	movq %rax, 56(%rsp)
	movzbq 32(%rbp), %rax
	movq %rax, 64(%rsp)
	movq -152(%rbp), %rax
	movq %rax, 72(%rsp)
	movq 80(%rbp), %rax
	movq %rax, 80(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $48, %rsp
	movq 96(%rsp), %rax
	movq %rax, 0(%rsp)
	movq 104(%rsp), %rax
	movq %rax, 8(%rsp)
	movq 112(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 120(%rsp), %rax
	movq %rax, 24(%rsp)
	movq 128(%rsp), %rax
	movq %rax, 32(%rsp)
	callq BuildSingleProject
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 208(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 200(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 192(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 184(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $176, %rsp
	movq %rax, -144(%rbp)
	testq %rax, %rax
	je .Lifend1804
.Lthen1803:
	movq -144(%rbp), %rax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq 40(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	pushq %rax
	movq 40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Delete
	callq _PopExcFrame
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	movq -152(%rbp), %rdi
	callq _ClassRelease
	movq $0, -152(%rbp)
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq $0, -64(%rbp)
	jmp .Lexit1778
.Lifend1804:
	movq -64(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 88(%rbp), %rcx
	movq (%rcx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq 88(%rbp), %rcx
	movq %rax, (%rcx)
	movq -64(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s1 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1807
	movq -64(%rbp), %rcx
	movq 112(%rcx), %rax
	pushq %rax
	leaq __s123 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1807:
	testq %rax, %rax
	je .Lifend1806
.Lthen1805:
	movq 80(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq SysUtils_ExpandFileName
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFilePath
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -112(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -112(%rbp)
	xorl %eax, %eax
	movq %rax, -128(%rbp)
	movq -160(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	movq %rax, -368(%rbp)
	xorl %eax, %eax
	movq -368(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1811
.Lfbody1808:
	subq $32, %rsp
	movq -112(%rbp), %rax
	movq %rax, (%rsp)
	movq -160(%rbp), %rdi
	pushq %rdi
	movq -128(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -104(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -104(%rbp)
	subq $32, %rsp
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, (%rsp)
	movq -160(%rbp), %rdi
	pushq %rdi
	movq -128(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end1814
	movq -104(%rbp), %rax
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
	testl %eax, %eax
	jnz .Lsc_end1815
	movq -160(%rbp), %rdi
	pushq %rdi
	movq -128(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq GetFileMTimeU64
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq -104(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq GetFileMTimeU64
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	cmpq %rcx, %rax
	seta %al
	movzbl %al, %eax
.Lsc_end1815:
.Lsc_end1814:
	testq %rax, %rax
	je .Lifend1813
.Lthen1812:
	movq -160(%rbp), %rdi
	pushq %rdi
	movq -128(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -104(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq CopyFileWin
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movzbq %al, %rax
	testq %rax, %rax
	je .Lifend1817
.Lthen1816:
	leaq __s228 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -104(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend1817:
.Lifend1813:
.Lfnext1809:
	movq -128(%rbp), %rax
	movq -368(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1810
	incq %rax
	movq %rax, -128(%rbp)
	jmp .Lfbody1808
.Lflast1810:
	incq %rax
	movq %rax, -128(%rbp)
.Lfend1811:
.Lifend1806:
	movq -72(%rbp), %rax
	pushq %rax
	movq 48(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq 80(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq 56(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq 88(%rbp), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq 64(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	xorl %eax, %eax
	movq %rax, -56(%rbp)
	callq _PopExcFrame
	movq 40(%rbp), %rcx
	movq 24(%rcx), %rax
	decq %rax
	pushq %rax
	movq 40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Delete
	jmp .Lfin_end1788
.Lfin_exc1787:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq 40(%rbp), %rcx
	movq 24(%rcx), %rax
	subq $1, %rax
	pushq %rax
	movq 40(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Delete
	addq $8, %rsp
	popq %rdi
	callq _Reraise
.Lfin_end1788:
	callq _PopExcFrame
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq $0, -160(%rbp)
	movq -152(%rbp), %rdi
	callq _ClassRelease
	movq $0, -152(%rbp)
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq $0, -64(%rbp)
	jmp .Lfin_end1781
.Lfin_exc1780:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -160(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -160(%rbp)
	movq -152(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -152(%rbp)
	movq -64(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -64(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1781:
.Lexit1778:
	movq -64(%rbp), %rdi
	callq _ClassRelease
	movq -72(%rbp), %rdi
	callq _StringRelease
	movq -80(%rbp), %rdi
	callq _StringRelease
	movq -88(%rbp), %rdi
	callq _StringRelease
	movq -96(%rbp), %rdi
	callq _StringRelease
	movq -104(%rbp), %rdi
	callq _StringRelease
	movq -112(%rbp), %rdi
	callq _StringRelease
	movq -152(%rbp), %rdi
	callq _ClassRelease
	movq -160(%rbp), %rdi
	callq _ClassRelease
	movq 40(%rbp), %rdi
	callq _ClassRelease
	movq 48(%rbp), %rdi
	callq _ClassRelease
	movq 56(%rbp), %rdi
	callq _ClassRelease
	movq 64(%rbp), %rdi
	callq _ClassRelease
	movq 72(%rbp), %rdi
	callq _ClassRelease
	movq -56(%rbp), %rax
	movq -376(%rbp), %r15
	leave
	ret
.type BuildWithDeps, @function
.section .text.PrintGraphNode,"ax",@progbits
.globl PrintGraphNode
PrintGraphNode:
	pushq %rbp
	movq %rsp, %rbp
	subq $192, %rsp
	movq $0, -184(%rbp)
	movq %r15, -176(%rbp)
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	movq %rdx, %rdi
	callq _ClassAddRef
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq LoadProjectCfg
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	leaq -160(%rbp), %rdi
	callq _PushExcFrame
	leaq -160(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1820
.Ltry_body1819:
	movq -32(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -32(%rbp), %rcx
	movq 24(%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s229 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -32(%rbp), %rcx
	movq 112(%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s230 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -32(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rdi
	callq _ExtractFileName
	pushq %rax
	movq %rax, %rsi
	movl $1, %edi
	subq $8, %rsp
	callq _SysWriteStr
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	popq %rdi
	callq _StringRelease
	movl $1, %edi
	callq _SysWriteNewline
	movq -48(%rbp), %rax
	pushq %rax
	movq -24(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_IndexOf
	cmpq $0, %rax
	setge %al
	movzbl %al, %eax
	testq %rax, %rax
	je .Lifend1823
.Lthen1822:
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s231 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	callq _PopExcFrame
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq $0, -32(%rbp)
	jmp .Lexit1818
.Lifend1823:
	movq -48(%rbp), %rax
	pushq %rax
	movq -24(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	xorl %eax, %eax
	movq %rax, -40(%rbp)
	movq -32(%rbp), %rcx
	movq 256(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -168(%rbp)
	xorl %eax, %eax
	movq -168(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1827
.Lfbody1824:
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s232 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movq -32(%rbp), %rcx
	movq 256(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -184(%rbp)
	pushq %rdi
	movq -40(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq -56(%rbp), %rax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq PrintGraphNode
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -184(%rbp), %rdi
	callq _ClassRelease
	movq $0, -184(%rbp)
.Lfnext1825:
	movq -40(%rbp), %rax
	movq -168(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1826
	incq %rax
	movq %rax, -40(%rbp)
	jmp .Lfbody1824
.Lflast1826:
	incq %rax
	movq %rax, -40(%rbp)
.Lfend1827:
	callq _PopExcFrame
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq $0, -32(%rbp)
	jmp .Lfin_end1821
.Lfin_exc1820:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -32(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -32(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1821:
.Lexit1818:
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _StringRelease
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq -176(%rbp), %r15
	leave
	ret
.type PrintGraphNode, @function
.section .text.CleanModeSuffixFile,"ax",@progbits
.globl CleanModeSuffixFile
CleanModeSuffixFile:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rdi, -8(%rbp)
	movq %rsi, -16(%rbp)
	movq $0, -24(%rbp)
	callq _ClassAddRef
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	movq -8(%rbp), %rcx
	movq 88(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _ChangeFileExt
	movq %rax, (%rsp)
	leaq __s151 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -16(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -8(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rdi
	callq _ExtractFileExt
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rdi
	callq _StringAddRef
	movq 8(%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	je .Lifend1830
.Lthen1829:
	movq -24(%rbp), %rax
	movq %rax, %rdi
	callq _DeleteFile
	leaq __s233 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -24(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend1830:
.Lexit1828:
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -8(%rbp), %rdi
	callq _ClassRelease
	leave
	ret
.type CleanModeSuffixFile, @function
.section .text.CleanProject,"ax",@progbits
.globl CleanProject
CleanProject:
	pushq %rbp
	movq %rsp, %rbp
	subq $240, %rsp
	movq $0, -240(%rbp)
	movq %r15, -232(%rbp)
	movq %rdi, -8(%rbp)
	movb %sil, -16(%rbp)
	movq %rdx, -24(%rbp)
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	movq $0, -48(%rbp)
	movq $0, -56(%rbp)
	movq $0, -64(%rbp)
	movq $0, -72(%rbp)
	movq $0, -80(%rbp)
	movq $0, -88(%rbp)
	movq $0, -96(%rbp)
	movq %rdx, %rdi
	callq _ClassAddRef
	movq -8(%rbp), %rax
	movq %rax, %rdi
	callq LoadProjectCfg
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	leaq -192(%rbp), %rdi
	callq _PushExcFrame
	leaq -192(%rbp), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1833
.Ltry_body1832:
	movq -32(%rbp), %rcx
	movq 16(%rcx), %rax
	movq %rax, %rdi
	callq _StringLowerCase
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -80(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -80(%rbp)
	pushq %rax
	movq -24(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_IndexOf
	cmpq $0, %rax
	setge %al
	movzbl %al, %eax
	testq %rax, %rax
	je .Lifend1836
.Lthen1835:
	callq _PopExcFrame
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq $0, -32(%rbp)
	jmp .Lexit1831
.Lifend1836:
	movq -80(%rbp), %rax
	pushq %rax
	movq -24(%rbp), %r10
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movzbq -16(%rbp), %rax
	testq %rax, %rax
	je .Lifend1838
.Lthen1837:
	xorl %eax, %eax
	movq %rax, -96(%rbp)
	movq -32(%rbp), %rcx
	movq 256(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -200(%rbp)
	xorl %eax, %eax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1842
.Lfbody1839:
	movq -32(%rbp), %rcx
	movq 256(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -240(%rbp)
	pushq %rdi
	movq -96(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movl $1, %eax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq CleanProject
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -240(%rbp), %rdi
	callq _ClassRelease
	movq $0, -240(%rbp)
.Lfnext1840:
	movq -96(%rbp), %rax
	movq -200(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1841
	incq %rax
	movq %rax, -96(%rbp)
	jmp .Lfbody1839
.Lflast1841:
	incq %rax
	movq %rax, -96(%rbp)
.Lfend1842:
.Lifend1838:
	movq -32(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	je .Lifend1844
.Lthen1843:
	movq -32(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rdi
	callq _DeleteFile
	leaq __s233 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -32(%rbp), %rcx
	movq 88(%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend1844:
	movq -32(%rbp), %rcx
	movq 96(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end1847
	movq -32(%rbp), %rcx
	movq 96(%rcx), %rax
	movq %rax, %rdi
	callq _FileExists
.Lsc_end1847:
	testq %rax, %rax
	je .Lifend1846
.Lthen1845:
	movq -32(%rbp), %rcx
	movq 96(%rcx), %rax
	movq %rax, %rdi
	callq _DeleteFile
	leaq __s233 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -32(%rbp), %rcx
	movq 96(%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend1846:
	xorl %eax, %eax
	movq %rax, -96(%rbp)
	movq -32(%rbp), %rcx
	movq 304(%rcx), %rax
	movq %rax, %rdi
	callq _DynArrayLength
	decq %rax
	movq %rax, -208(%rbp)
	movq -96(%rbp), %rax
	movq -208(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1851
.Lfbody1848:
	movq -32(%rbp), %rcx
	movq 304(%rcx), %rcx
	pushq %rcx
	movq -96(%rbp), %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail1855
	cmpq -8(%rcx), %rax
	jb .Lrngok1856
.Lrngfail1855:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok1856:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end1854
	movq -32(%rbp), %rcx
	movq 304(%rcx), %rcx
	pushq %rcx
	movq -96(%rbp), %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail1857
	cmpq -8(%rcx), %rax
	jb .Lrngok1858
.Lrngfail1857:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok1858:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	movq %rax, %rdi
	callq _FileExists
.Lsc_end1854:
	testq %rax, %rax
	je .Lifend1853
.Lthen1852:
	movq -32(%rbp), %rcx
	movq 304(%rcx), %rcx
	pushq %rcx
	movq -96(%rbp), %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail1859
	cmpq -8(%rcx), %rax
	jb .Lrngok1860
.Lrngfail1859:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok1860:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	movq %rax, %rdi
	callq _DeleteFile
	leaq __s233 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -32(%rbp), %rcx
	movq 304(%rcx), %rcx
	pushq %rcx
	movq -96(%rbp), %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail1861
	cmpq -8(%rcx), %rax
	jb .Lrngok1862
.Lrngfail1861:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok1862:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend1853:
.Lfnext1849:
	movq -96(%rbp), %rax
	movq -208(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1850
	incq %rax
	movq %rax, -96(%rbp)
	jmp .Lfbody1848
.Lflast1850:
	incq %rax
	movq %rax, -96(%rbp)
.Lfend1851:
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s234 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq CleanModeSuffixFile
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s194 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq CleanModeSuffixFile
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s199 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq CleanModeSuffixFile
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s196 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq CleanModeSuffixFile
	movq -32(%rbp), %rax
	pushq %rax
	leaq __s189 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq CleanModeSuffixFile
	xorl %eax, %eax
	movq %rax, -96(%rbp)
	movq -32(%rbp), %rcx
	movq 136(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -216(%rbp)
	xorl %eax, %eax
	movq -216(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1866
.Lfbody1863:
	movq -32(%rbp), %rcx
	movq 136(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -240(%rbp)
	pushq %rdi
	movq -96(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq -32(%rbp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq CleanModeSuffixFile
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq -240(%rbp), %rdi
	callq _ClassRelease
	movq $0, -240(%rbp)
.Lfnext1864:
	movq -96(%rbp), %rax
	movq -216(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1865
	incq %rax
	movq %rax, -96(%rbp)
	jmp .Lfbody1863
.Lflast1865:
	incq %rax
	movq %rax, -96(%rbp)
.Lfend1866:
	movq -32(%rbp), %rcx
	movq 88(%rcx), %rax
	pushq %rax
	leaq __s235 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	je .Lifend1868
.Lthen1867:
	movq -40(%rbp), %rax
	movq %rax, %rdi
	callq _DeleteFile
	leaq __s233 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -40(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend1868:
	subq $32, %rsp
	movq -32(%rbp), %rcx
	movq 8(%rcx), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s17 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -88(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -88(%rbp)
	movq %rax, %rdi
	callq _DirectoryExists
	testq %rax, %rax
	je .Lifend1870
.Lthen1869:
	movq -88(%rbp), %rax
	movq %rax, %rdi
	callq DeleteTree
	leaq __s233 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -88(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend1870:
	xorl %eax, %eax
	movq %rax, -96(%rbp)
	movq -32(%rbp), %rcx
	movq 224(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	decq %rax
	movq %rax, -224(%rbp)
	xorl %eax, %eax
	movq -224(%rbp), %rcx
	cmpq %rcx, %rax
	jg .Lfend1874
.Lfbody1871:
	movq -32(%rbp), %rcx
	movq 224(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, -240(%rbp)
	pushq %rdi
	movq -96(%rbp), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq -56(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -56(%rbp)
	movq -240(%rbp), %rdi
	callq _ClassRelease
	movq $0, -240(%rbp)
	subq $32, %rsp
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, (%rsp)
	leaq __s0 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _ChangeFileExt
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -64(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -64(%rbp)
	movq -56(%rbp), %rax
	movq %rax, %rdi
	callq _ExtractFilePath
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -72(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -72(%rbp)
	subq $32, %rsp
	pushq %rax
	movq -64(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	movq %rax, (%rsp)
	leaq __s20 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -48(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -48(%rbp)
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	je .Lifend1876
.Lthen1875:
	movq -48(%rbp), %rax
	movq %rax, %rdi
	callq _DeleteFile
	leaq __s233 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -48(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend1876:
.Lfnext1872:
	movq -96(%rbp), %rax
	movq -224(%rbp), %rcx
	cmpq %rcx, %rax
	je .Lflast1873
	incq %rax
	movq %rax, -96(%rbp)
	jmp .Lfbody1871
.Lflast1873:
	incq %rax
	movq %rax, -96(%rbp)
.Lfend1874:
	callq _PopExcFrame
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq $0, -32(%rbp)
	jmp .Lfin_end1834
.Lfin_exc1833:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq -32(%rbp), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, -32(%rbp)
	popq %rdi
	callq _Reraise
.Lfin_end1834:
.Lexit1831:
	movq -32(%rbp), %rdi
	callq _ClassRelease
	movq -40(%rbp), %rdi
	callq _StringRelease
	movq -48(%rbp), %rdi
	callq _StringRelease
	movq -56(%rbp), %rdi
	callq _StringRelease
	movq -64(%rbp), %rdi
	callq _StringRelease
	movq -72(%rbp), %rdi
	callq _StringRelease
	movq -80(%rbp), %rdi
	callq _StringRelease
	movq -88(%rbp), %rdi
	callq _StringRelease
	movq -24(%rbp), %rdi
	callq _ClassRelease
	movq -232(%rbp), %r15
	leave
	ret
.type CleanProject, @function
.section .text.ScaffoldGui,"ax",@progbits
.globl ScaffoldGui
ScaffoldGui:
	pushq %rbp
	movq %rsp, %rbp
	subq $48, %rsp
	movq %rdi, -8(%rbp)
	movq $0, -16(%rbp)
	movq $0, -24(%rbp)
	movq $0, -32(%rbp)
	movq $0, -40(%rbp)
	movq %rdi, %rax
	callq SysUtils_ExpandFileName
	pushq %rax
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	movq %rax, %rdi
	callq _ForceDirectories
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1879
.Lthen1878:
	leaq __s236 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
.Lifend1879:
	leaq __s173 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	leaq __s237 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -40(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -40(%rbp)
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s238 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s239 + 24(%rip), %rax
	pushq %rax
	leaq __s129 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s240 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s241 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s242 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s243 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s92 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s244 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s245 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s246 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s247 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s248 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s249 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s250 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s251 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s252 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s253 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s254 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s255 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s256 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s257 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s258 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s259 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s260 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s261 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s262 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s263 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s264 + 24(%rip), %rax
	pushq %rax
	leaq __s129 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s265 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s122 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s266 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s267 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s268 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s269 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s270 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s271 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s272 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s273 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s274 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s275 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s269 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s276 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s277 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s278 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s279 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s280 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s281 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s274 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s282 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s283 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s128 + 24(%rip), %rax
	pushq %rax
	leaq __s129 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s284 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s285 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s132 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s133 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s134 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s135 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s136 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s286 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s138 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s287 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s141 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s288 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s143 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s144 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s145 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s134 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s146 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s144 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s147 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s289 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s290 + 24(%rip), %rax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s25 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s291 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s292 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s293 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s294 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s295 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s66 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s296 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s297 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s298 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s299 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s300 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s301 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s302 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s303 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s304 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s305 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s306 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s307 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s308 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s303 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s309 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s310 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s311 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s312 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s313 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s314 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s315 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s316 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s317 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s318 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s274 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s319 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s313 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s320 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s321 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s301 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s322 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s323 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s113 + 24(%rip), %rax
	pushq %rax
	leaq __s114 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s115 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -40(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s324 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s325 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	leaq __s326 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s327 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s328 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s329 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s330 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s331 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s332 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s333 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s334 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lexit1877:
	movq -16(%rbp), %rdi
	callq _StringRelease
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -32(%rbp), %rdi
	callq _StringRelease
	movq -40(%rbp), %rdi
	callq _StringRelease
	leave
	ret
.type ScaffoldGui, @function
.section .text.ScaffoldConsole,"ax",@progbits
.globl ScaffoldConsole
ScaffoldConsole:
	pushq %rbp
	movq %rsp, %rbp
	subq $32, %rsp
	movq %rdi, -8(%rbp)
	movq $0, -16(%rbp)
	movq $0, -24(%rbp)
	movq $0, -32(%rbp)
	movq %rdi, %rax
	callq SysUtils_ExpandFileName
	pushq %rax
	movq -16(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -16(%rbp)
	movq %rax, %rdi
	callq _ForceDirectories
	movq -16(%rbp), %rax
	movq %rax, %rdi
	callq _ExcludeTrailingPathDelimiter
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _ExtractFileName
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	je .Lifend1882
.Lthen1881:
	leaq __s335 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq -24(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -24(%rbp)
.Lifend1882:
	leaq __s237 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq -32(%rbp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, -32(%rbp)
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s238 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s336 + 24(%rip), %rax
	pushq %rax
	leaq __s129 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s240 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s241 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s242 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s243 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s92 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s337 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s245 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s249 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s250 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s251 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s338 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s339 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s254 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s255 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s256 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s257 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s259 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s260 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s289 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s290 + 24(%rip), %rax
	pushq %rax
	movq -24(%rbp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s25 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s340 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s303 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s341 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -24(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s342 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s322 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s129 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	movq -16(%rbp), %rax
	pushq %rax
	leaq __s323 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringConcat
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	subq $32, %rsp
	leaq __s113 + 24(%rip), %rax
	pushq %rax
	leaq __s114 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, (%rsp)
	leaq __s115 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s24 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	movq -32(%rbp), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s324 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s325 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	movq %rax, (%rsp)
	leaq __s114 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	subq $8, %rsp
	callq _StringConcat
	addq $8, %rsp
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq (%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq 8(%rsp), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	callq WriteTextNoBom
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	leaq __s343 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s327 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s344 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s345 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s346 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s347 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s331 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq -16(%rbp), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s348 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lexit1880:
	movq -16(%rbp), %rdi
	callq _StringRelease
	movq -24(%rbp), %rdi
	callq _StringRelease
	movq -32(%rbp), %rdi
	callq _StringRelease
	leave
	ret
.type ScaffoldConsole, @function
.section .text.PrintCreateProjectGuide,"ax",@progbits
.globl PrintCreateProjectGuide
PrintCreateProjectGuide:
	pushq %rbp
	movq %rsp, %rbp
	leaq __s349 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s350 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s349 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s351 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s352 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s353 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s354 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s355 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s356 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s357 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s358 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s359 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s360 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s361 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s362 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s363 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s364 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s365 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s366 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s367 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s368 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s369 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s370 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s371 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lexit1883:
	leave
	ret
.type PrintCreateProjectGuide, @function
.section .text.PrintHelp,"ax",@progbits
.globl PrintHelp
PrintHelp:
	pushq %rbp
	movq %rsp, %rbp
	leaq __s372 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s373 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s374 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s375 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s376 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s377 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s378 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s379 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s380 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s381 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s382 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s383 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s384 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s385 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s386 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s387 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s388 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s389 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s390 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s391 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s392 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s393 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s394 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s395 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s396 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s397 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s398 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s399 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s400 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s401 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s402 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s403 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s404 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lexit1884:
	leave
	ret
.type PrintHelp, @function
.section .text.main,"ax",@progbits
.globl main
main:
	pushq %rbp
	movq %rsp, %rbp
	callq _SetArgs
	callq rtl.platform.layout.windows_init
	callq SysUtils_init
	callq Classes_init
	subq $48, %rsp
	movl $65001, %eax
	movq %rax, 32(%rsp)
	movq 32(%rsp), %rcx
	callq SetConsoleOutputCP
	addq $48, %rsp
	leaq __s405 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Cmd(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cmd(%rip)
	leaq __s6 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Target(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Target(%rip)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq FmtOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, FmtOverride(%rip)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOverride(%rip)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOutOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOutOverride(%rip)
	movl $0, %eax
	movb %al, HasCmd(%rip)
	movl $0, %eax
	movb %al, HasTarget(%rip)
	movl $0, %eax
	movb %al, ForceBuild(%rip)
	movl $0, %eax
	movb %al, CleanAll(%rip)
	movl $0, %eax
	movb %al, FmtCheckFlag(%rip)
	movl $0, %eax
	movb %al, AllModesFlag(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq CliModes(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, CliModes(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq TargetModes(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, TargetModes(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq SummaryModes(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, SummaryModes(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq SummaryBins(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, SummaryBins(%rip)
	callq _ParamCount
	cmpl $1, %eax
	jge .Lthen1886
	jmp .Lifend1887
.Lthen1886:
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s406 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testl %eax, %eax
	jnz .Lsc_end1890
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s407 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1890:
	testq %rax, %rax
	jne .Lthen1888
	jmp .Lifend1889
.Lthen1888:
	leaq __s372 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s373 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s374 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s375 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s376 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	movl $0, %eax
	movl %eax, %edi
	callq exit
.Lifend1889:
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s408 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testl %eax, %eax
	jnz .Lsc_end1893
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s409 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1893:
	testq %rax, %rax
	jne .Lthen1891
	jmp .Lifend1892
.Lthen1891:
	callq PrintHelp
	movl $0, %eax
	movl %eax, %edi
	callq exit
.Lifend1892:
.Lifend1887:
	leaq __s405 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Cmd(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cmd(%rip)
	leaq __s6 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Target(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Target(%rip)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq FmtOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, FmtOverride(%rip)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOverride(%rip)
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOutOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOutOverride(%rip)
	movl $0, %eax
	movb %al, HasCmd(%rip)
	movl $0, %eax
	movb %al, HasTarget(%rip)
	movl $0, %eax
	movb %al, ForceBuild(%rip)
	movl $0, %eax
	movb %al, CleanAll(%rip)
	movl $0, %eax
	movb %al, FmtCheckFlag(%rip)
	callq _ParamCount
	cmpl $1, %eax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1896
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s410 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1896:
	testq %rax, %rax
	jne .Lthen1894
	jmp .Lifend1895
.Lthen1894:
	leaq __s411 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq InfoExe(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, InfoExe(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq InfoArgs(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, InfoArgs(%rip)
	leaq _exc_frame_0(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_0(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1898
.Ltry_body1897:
	callq _ParamCount
	cmpl $2, %eax
	jl .Lthen1900
	jmp .Lelse1902
.Lthen1900:
	leaq __s412 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	jmp .Lifend1901
.Lelse1902:
	leaq __s413 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	movl $2, %eax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lifend1901:
	movq InfoExe(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq RunTool
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq InfoArgs(%rip), %rdi
	callq _ClassRelease
	movq $0, InfoArgs(%rip)
	jmp .Lfin_end1899
.Lfin_exc1898:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq InfoArgs(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, InfoArgs(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end1899:
.Lifend1895:
	callq _ParamCount
	cmpl $1, %eax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1905
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s414 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1905:
	testq %rax, %rax
	jne .Lthen1903
	jmp .Lifend1904
.Lthen1903:
	callq PrintCreateProjectGuide
	movl $0, %eax
	movl %eax, %edi
	callq exit
.Lifend1904:
	callq _ParamCount
	cmpl $1, %eax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1908
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s415 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1908:
	testq %rax, %rax
	jne .Lthen1906
	jmp .Lifend1907
.Lthen1906:
	leaq __s411 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq InfoExe(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, InfoExe(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq InfoArgs(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, InfoArgs(%rip)
	leaq _exc_frame_1(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_1(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1910
.Ltry_body1909:
	movl $2, %eax
	movq %rax, K(%rip)
	callq _ParamCount
	movq %rax, .Lforend1912(%rip)
	movq K(%rip), %rax
	movq .Lforend1912(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend1916
.Lfbody1913:
	movq K(%rip), %rax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lfnext1914:
	movq K(%rip), %rax
	movq .Lforend1912(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast1915
	addq $1, %rax
	movq %rax, K(%rip)
	jmp .Lfbody1913
.Lflast1915:
	addq $1, %rax
	movq %rax, K(%rip)
.Lfend1916:
	movq InfoExe(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq RunTool
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq InfoArgs(%rip), %rdi
	callq _ClassRelease
	movq $0, InfoArgs(%rip)
	jmp .Lfin_end1911
.Lfin_exc1910:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq InfoArgs(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, InfoArgs(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end1911:
.Lifend1907:
	callq _ParamCount
	cmpl $1, %eax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1919
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s416 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1919:
	testq %rax, %rax
	jne .Lthen1917
	jmp .Lifend1918
.Lthen1917:
	leaq __s411 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq InfoExe(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, InfoExe(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq InfoArgs(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, InfoArgs(%rip)
	leaq _exc_frame_2(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_2(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1921
.Ltry_body1920:
	callq _ParamCount
	cmpl $2, %eax
	jl .Lthen1923
	jmp .Lelse1925
.Lthen1923:
	leaq __s417 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	leaq __s418 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	leaq __s419 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	jmp .Lifend1924
.Lelse1925:
	callq _ParamCount
	cmpl $2, %eax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1929
	subq $32, %rsp
	movl $2, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s420 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1929:
	testq %rax, %rax
	jne .Lthen1926
	jmp .Lelse1928
.Lthen1926:
	leaq __s417 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	leaq __s421 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	callq _ParamCount
	cmpl $3, %eax
	jge .Lthen1930
	jmp .Lelse1932
.Lthen1930:
	movl $3, %eax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	jmp .Lifend1931
.Lelse1932:
	leaq __s422 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lifend1931:
	jmp .Lifend1927
.Lelse1928:
	movl $2, %eax
	movq %rax, K(%rip)
	callq _ParamCount
	movq %rax, .Lforend1933(%rip)
	movq K(%rip), %rax
	movq .Lforend1933(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend1937
.Lfbody1934:
	movq K(%rip), %rax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lfnext1935:
	movq K(%rip), %rax
	movq .Lforend1933(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast1936
	addq $1, %rax
	movq %rax, K(%rip)
	jmp .Lfbody1934
.Lflast1936:
	addq $1, %rax
	movq %rax, K(%rip)
.Lfend1937:
.Lifend1927:
.Lifend1924:
	movq InfoExe(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq RunTool
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq InfoArgs(%rip), %rdi
	callq _ClassRelease
	movq $0, InfoArgs(%rip)
	jmp .Lfin_end1922
.Lfin_exc1921:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq InfoArgs(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, InfoArgs(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end1922:
.Lifend1918:
	callq _ParamCount
	cmpl $1, %eax
	setge %al
	movzbl %al, %eax
	testl %eax, %eax
	jz .Lsc_end1940
	subq $32, %rsp
	movl $1, %eax
	movl %eax, %edi
	callq _ParamStr
	movq %rax, (%rsp)
	leaq __s123 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
.Lsc_end1940:
	testq %rax, %rax
	jne .Lthen1938
	jmp .Lifend1939
.Lthen1938:
	leaq __s423 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq InfoExe(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, InfoExe(%rip)
	movq InfoExe(%rip), %rax
	movq %rax, %rdi
	callq _FileExists
	xorl $1, %eax
	testq %rax, %rax
	jne .Lthen1941
	jmp .Lifend1942
.Lthen1941:
	leaq __s424 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movl $2, %edi
	callq _SysWriteNewline
	movl $1, %eax
	movl %eax, %edi
	callq exit
.Lifend1942:
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq InfoArgs(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, InfoArgs(%rip)
	leaq _exc_frame_3(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_3(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc1944
.Ltry_body1943:
	leaq __s425 + 24(%rip), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	callq _ParamCount
	cmpl $2, %eax
	jge .Lthen1946
	jmp .Lelse1948
.Lthen1946:
	movl $2, %eax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq SysUtils_ExpandFileName
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	jmp .Lifend1947
.Lelse1948:
	leaq __s15 + 24(%rip), %rax
	movq %rax, %rdi
	callq SysUtils_ExpandFileName
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lifend1947:
	movq InfoExe(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq InfoArgs(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq RunTool
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq InfoArgs(%rip), %rdi
	callq _ClassRelease
	movq $0, InfoArgs(%rip)
	jmp .Lfin_end1945
.Lfin_exc1944:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq InfoArgs(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, InfoArgs(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end1945:
.Lifend1939:
	movl $1, %eax
	movq %rax, K(%rip)
	jmp .Lwcond1949
.Lwbody1950:
	movq K(%rip), %rax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq Arg(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Arg(%rip)
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s426 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end1955
	movq K(%rip), %rax
	pushq %rax
	subq $8, %rsp
	callq _ParamCount
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	movslq %ecx, %rcx
	cmpq %rcx, %rax
	setl %al
	movzbl %al, %eax
.Lsc_end1955:
	testq %rax, %rax
	jne .Lthen1952
	jmp .Lelse1954
.Lthen1952:
	movq K(%rip), %rax
	addq $1, %rax
	movq %rax, K(%rip)
	movq K(%rip), %rax
	movl %eax, %edi
	callq _ParamStr
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	jmp .Lifend1953
.Lelse1954:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s427 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end1959
	movq K(%rip), %rax
	pushq %rax
	subq $8, %rsp
	callq _ParamCount
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	movslq %ecx, %rcx
	cmpq %rcx, %rax
	setl %al
	movzbl %al, %eax
.Lsc_end1959:
	testq %rax, %rax
	jne .Lthen1956
	jmp .Lelse1958
.Lthen1956:
	movq K(%rip), %rax
	addq $1, %rax
	movq %rax, K(%rip)
	movq K(%rip), %rax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq CliModes(%rip), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddModesList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend1957
.Lelse1958:
	subq $32, %rsp
	movq Arg(%rip), %rax
	pushq %rax
	movl $0, %eax
	pushq %rax
	movl $8, %eax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, (%rsp)
	leaq __s428 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testq %rax, %rax
	jne .Lthen1960
	jmp .Lelse1962
.Lthen1960:
	movq Arg(%rip), %rax
	pushq %rax
	movl $8, %eax
	pushq %rax
	movq Arg(%rip), %rax
	movq %rax, %rdi
	callq _StringLength
	subq $8, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq CliModes(%rip), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddModesList
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	jmp .Lifend1961
.Lelse1962:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s429 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1963
	jmp .Lelse1965
.Lthen1963:
	movl $1, %eax
	movb %al, AllModesFlag(%rip)
	jmp .Lifend1964
.Lelse1965:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s186 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1966
	jmp .Lelse1968
.Lthen1966:
	leaq __s93 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	jmp .Lifend1967
.Lelse1968:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s430 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1969
	jmp .Lelse1971
.Lthen1969:
	leaq __s194 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	jmp .Lifend1970
.Lelse1971:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s431 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1975
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s432 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1975:
	testq %rax, %rax
	jne .Lthen1972
	jmp .Lelse1974
.Lthen1972:
	leaq __s189 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	jmp .Lifend1973
.Lelse1974:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s433 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1976
	jmp .Lelse1978
.Lthen1976:
	leaq __s199 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	jmp .Lifend1977
.Lelse1978:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s434 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1979
	jmp .Lelse1981
.Lthen1979:
	leaq __s196 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	jmp .Lifend1980
.Lelse1981:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s435 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1982
	jmp .Lelse1984
.Lthen1982:
	leaq __s436 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq FmtOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, FmtOverride(%rip)
	jmp .Lifend1983
.Lelse1984:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s437 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1985
	jmp .Lelse1987
.Lthen1985:
	leaq __s97 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq FmtOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, FmtOverride(%rip)
	jmp .Lifend1986
.Lelse1987:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s176 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1988
	jmp .Lelse1990
.Lthen1988:
	movq LintOverride(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen1991
	jmp .Lifend1992
.Lthen1991:
	leaq __s210 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOverride(%rip)
.Lifend1992:
	jmp .Lifend1989
.Lelse1990:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s175 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end1996
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s438 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end1996:
	testq %rax, %rax
	jne .Lthen1993
	jmp .Lelse1995
.Lthen1993:
	leaq __s174 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOverride(%rip)
	jmp .Lifend1994
.Lelse1995:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s177 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end2000
	movq K(%rip), %rax
	pushq %rax
	subq $8, %rsp
	callq _ParamCount
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	movslq %ecx, %rcx
	cmpq %rcx, %rax
	setl %al
	movzbl %al, %eax
.Lsc_end2000:
	testq %rax, %rax
	jne .Lthen1997
	jmp .Lelse1999
.Lthen1997:
	movq K(%rip), %rax
	addq $1, %rax
	movq %rax, K(%rip)
	movq K(%rip), %rax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq SysUtils_ExpandFileName
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq LintOutOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOutOverride(%rip)
	jmp .Lifend1998
.Lelse1999:
	subq $32, %rsp
	movq Arg(%rip), %rax
	pushq %rax
	movl $0, %eax
	pushq %rax
	movl $11, %eax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, (%rsp)
	leaq __s439 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testq %rax, %rax
	jne .Lthen2001
	jmp .Lelse2003
.Lthen2001:
	movq Arg(%rip), %rax
	pushq %rax
	movl $11, %eax
	pushq %rax
	movq Arg(%rip), %rax
	movq %rax, %rdi
	callq _StringLength
	subq $11, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq SysUtils_ExpandFileName
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq LintOutOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOutOverride(%rip)
	jmp .Lifend2002
.Lelse2003:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s178 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end2007
	movq K(%rip), %rax
	pushq %rax
	subq $8, %rsp
	callq _ParamCount
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	movslq %ecx, %rcx
	cmpq %rcx, %rax
	setl %al
	movzbl %al, %eax
.Lsc_end2007:
	testq %rax, %rax
	jne .Lthen2004
	jmp .Lelse2006
.Lthen2004:
	movq K(%rip), %rax
	addq $1, %rax
	movq %rax, K(%rip)
	movq K(%rip), %rax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq GCliLintDisable(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, GCliLintDisable(%rip)
	jmp .Lifend2005
.Lelse2006:
	subq $32, %rsp
	movq Arg(%rip), %rax
	pushq %rax
	movl $0, %eax
	pushq %rax
	movl $15, %eax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, (%rsp)
	leaq __s440 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testq %rax, %rax
	jne .Lthen2008
	jmp .Lelse2010
.Lthen2008:
	movq Arg(%rip), %rax
	pushq %rax
	movl $15, %eax
	pushq %rax
	movq Arg(%rip), %rax
	movq %rax, %rdi
	callq _StringLength
	subq $15, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq GCliLintDisable(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, GCliLintDisable(%rip)
	jmp .Lifend2009
.Lelse2010:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s179 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end2014
	movq K(%rip), %rax
	pushq %rax
	subq $8, %rsp
	callq _ParamCount
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	movslq %ecx, %rcx
	cmpq %rcx, %rax
	setl %al
	movzbl %al, %eax
.Lsc_end2014:
	testq %rax, %rax
	jne .Lthen2011
	jmp .Lelse2013
.Lthen2011:
	movq K(%rip), %rax
	addq $1, %rax
	movq %rax, K(%rip)
	movq K(%rip), %rax
	movl %eax, %edi
	callq _ParamStr
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movl $0, %eax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq SysUtils_StrToIntDef
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movl %eax, GCliLintMaxLines(%rip)
	jmp .Lifend2012
.Lelse2013:
	subq $32, %rsp
	movq Arg(%rip), %rax
	pushq %rax
	movl $0, %eax
	pushq %rax
	movl $17, %eax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	movq %rax, (%rsp)
	leaq __s441 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	testq %rax, %rax
	jne .Lthen2015
	jmp .Lelse2017
.Lthen2015:
	movq Arg(%rip), %rax
	pushq %rax
	movl $17, %eax
	pushq %rax
	movq Arg(%rip), %rax
	movq %rax, %rdi
	callq _StringLength
	subq $17, %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq _StringCopy
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movl $0, %eax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq SysUtils_StrToIntDef
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movl %eax, GCliLintMaxLines(%rip)
	jmp .Lifend2016
.Lelse2017:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s99 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2018
	jmp .Lelse2020
.Lthen2018:
	movl $1, %eax
	movb %al, FmtCheckFlag(%rip)
	jmp .Lifend2019
.Lelse2020:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s442 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end2024
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s443 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2024:
	testq %rax, %rax
	jne .Lthen2021
	jmp .Lelse2023
.Lthen2021:
	movl $1, %eax
	movb %al, ForceBuild(%rip)
	jmp .Lifend2022
.Lelse2023:
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s417 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2025
	jmp .Lelse2027
.Lthen2025:
	movl $1, %eax
	movb %al, CleanAll(%rip)
	jmp .Lifend2026
.Lelse2027:
	movzbq HasCmd(%rip), %rax
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end2031
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s405 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jnz .Lsc_end2041
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s444 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2041:
	testl %eax, %eax
	jnz .Lsc_end2040
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s445 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2040:
	testl %eax, %eax
	jnz .Lsc_end2039
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s446 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2039:
	testl %eax, %eax
	jnz .Lsc_end2038
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s93 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2038:
	testl %eax, %eax
	jnz .Lsc_end2037
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s447 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2037:
	testl %eax, %eax
	jnz .Lsc_end2036
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s448 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2036:
	testl %eax, %eax
	jnz .Lsc_end2035
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s40 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2035:
	testl %eax, %eax
	jnz .Lsc_end2034
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s42 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2034:
	testl %eax, %eax
	jnz .Lsc_end2033
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s449 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2033:
	testl %eax, %eax
	jnz .Lsc_end2032
	movq Arg(%rip), %rax
	pushq %rax
	leaq __s450 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2032:
.Lsc_end2031:
	testq %rax, %rax
	jne .Lthen2028
	jmp .Lelse2030
.Lthen2028:
	movq Arg(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Cmd(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cmd(%rip)
	movl $1, %eax
	movb %al, HasCmd(%rip)
	jmp .Lifend2029
.Lelse2030:
	movzbq HasTarget(%rip), %rax
	xorl $1, %eax
	testq %rax, %rax
	jne .Lthen2042
	jmp .Lifend2043
.Lthen2042:
	movq Arg(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Target(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Target(%rip)
	movl $1, %eax
	movb %al, HasTarget(%rip)
.Lifend2043:
.Lifend2029:
.Lifend2026:
.Lifend2022:
.Lifend2019:
.Lifend2016:
.Lifend2012:
.Lifend2009:
.Lifend2005:
.Lifend2002:
.Lifend1998:
.Lifend1994:
.Lifend1989:
.Lifend1986:
.Lifend1983:
.Lifend1980:
.Lifend1977:
.Lifend1973:
.Lifend1970:
.Lifend1967:
.Lifend1964:
.Lifend1961:
.Lifend1957:
.Lifend1953:
	movq K(%rip), %rax
	addq $1, %rax
	movq %rax, K(%rip)
.Lwcond1949:
	movq K(%rip), %rax
	pushq %rax
	subq $8, %rsp
	callq _ParamCount
	addq $8, %rsp
	movq %rax, %rcx
	popq %rax
	movslq %ecx, %rcx
	cmpq %rcx, %rax
	jle .Lwbody1950
.Lwend1951:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s444 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2044
	jmp .Lifend2045
.Lthen2044:
	leaq __s405 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Cmd(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cmd(%rip)
	movl $1, %eax
	movb %al, ForceBuild(%rip)
.Lifend2045:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s449 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2046
	jmp .Lifend2047
.Lthen2046:
	movq Target(%rip), %rax
	pushq %rax
	leaq __s6 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2048
	jmp .Lifend2049
.Lthen2048:
	leaq __s236 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Target(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Target(%rip)
.Lifend2049:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq ScaffoldGui
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movl $0, %eax
	movl %eax, %edi
	callq exit
.Lifend2047:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s450 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2050
	jmp .Lifend2051
.Lthen2050:
	movq Target(%rip), %rax
	pushq %rax
	leaq __s6 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2052
	jmp .Lifend2053
.Lthen2052:
	leaq __s335 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq Target(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Target(%rip)
.Lifend2053:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq ScaffoldConsole
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movl $0, %eax
	movl %eax, %edi
	callq exit
.Lifend2051:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s447 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2054
	jmp .Lifend2055
.Lthen2054:
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq Visited(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Visited(%rip)
	leaq _exc_frame_4(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_4(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2057
.Ltry_body2056:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	pushq %rax
	movq Visited(%rip), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq PrintGraphNode
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	callq _PopExcFrame
	movq Visited(%rip), %rdi
	callq _ClassRelease
	movq $0, Visited(%rip)
	jmp .Lfin_end2058
.Lfin_exc2057:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq Visited(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Visited(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2058:
	movl $0, %eax
	movl %eax, %edi
	callq exit
.Lifend2055:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s448 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2059
	jmp .Lifend2060
.Lthen2059:
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq Visited(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Visited(%rip)
	leaq _exc_frame_5(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_5(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2062
.Ltry_body2061:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movzbq CleanAll(%rip), %rax
	pushq %rax
	movq Visited(%rip), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	subq $8, %rsp
	callq CleanProject
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	callq _PopExcFrame
	movq Visited(%rip), %rdi
	callq _ClassRelease
	movq $0, Visited(%rip)
	jmp .Lfin_end2063
.Lfin_exc2062:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq Visited(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Visited(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2063:
	movl $0, %eax
	movl %eax, %edi
	callq exit
.Lifend2060:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s40 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2064
	jmp .Lifend2065
.Lthen2064:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq LoadProjectCfg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq Cfg(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cfg(%rip)
	leaq _exc_frame_6(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_6(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2067
.Ltry_body2066:
	movzbq FmtCheckFlag(%rip), %rax
	testl %eax, %eax
	jnz .Lsc_end2072
	movq FmtOverride(%rip), %rax
	pushq %rax
	leaq __s436 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2072:
	testq %rax, %rax
	jne .Lthen2069
	jmp .Lelse2071
.Lthen2069:
	movq Cfg(%rip), %rax
	pushq %rax
	leaq __s436 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunPasFmtForProject
	movq %rax, Rc(%rip)
	jmp .Lifend2070
.Lelse2071:
	movq Cfg(%rip), %rax
	pushq %rax
	leaq __s97 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq RunPasFmtForProject
	movq %rax, Rc(%rip)
.Lifend2070:
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq Cfg(%rip), %rdi
	callq _ClassRelease
	movq $0, Cfg(%rip)
	jmp .Lfin_end2068
.Lfin_exc2067:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq Cfg(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Cfg(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2068:
.Lifend2065:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s42 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2073
	jmp .Lifend2074
.Lthen2073:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq LoadProjectCfg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq Cfg(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cfg(%rip)
	leaq _exc_frame_7(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_7(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2076
.Ltry_body2075:
	movq LintOverride(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2078
	jmp .Lifend2079
.Lthen2078:
	movq Cfg(%rip), %rcx
	movq 160(%rcx), %rax
	pushq %rax
	leaq __s174 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2080
	jmp .Lelse2082
.Lthen2080:
	leaq __s174 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOverride(%rip)
	jmp .Lifend2081
.Lelse2082:
	leaq __s210 + 24(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOverride(%rip)
.Lifend2081:
.Lifend2079:
	movq LintOutOverride(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2083
	jmp .Lifend2084
.Lthen2083:
	movq Cfg(%rip), %rcx
	movq 168(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOutOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, LintOutOverride(%rip)
.Lifend2084:
	movq LintOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOutOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq Cfg(%rip), %rax
	pushq %rax
	movq 16(%rsp), %rax
	pushq %rax
	movq 16(%rsp), %rax
	movq %rax, %rdx
	popq %rsi
	popq %rdi
	callq RunProjectLint
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 48(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $16, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq Cfg(%rip), %rdi
	callq _ClassRelease
	movq $0, Cfg(%rip)
	jmp .Lfin_end2077
.Lfin_exc2076:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq Cfg(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Cfg(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2077:
.Lifend2074:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s446 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end2087
	movq ModeOverride(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2087:
	testq %rax, %rax
	jne .Lthen2085
	jmp .Lifend2086
.Lthen2085:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq LoadProjectCfg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq Cfg(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cfg(%rip)
	leaq _exc_frame_8(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_8(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2089
.Ltry_body2088:
	movq Cfg(%rip), %rcx
	movq 144(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	jne .Lthen2091
	jmp .Lifend2092
.Lthen2091:
	movq Cfg(%rip), %rcx
	movq 144(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
.Lifend2092:
	callq _PopExcFrame
	movq Cfg(%rip), %rdi
	callq _ClassRelease
	movq $0, Cfg(%rip)
	jmp .Lfin_end2090
.Lfin_exc2089:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq Cfg(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Cfg(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2090:
.Lifend2086:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq LoadProjectCfg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq Cfg(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cfg(%rip)
	leaq _exc_frame_9(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_9(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2094
.Ltry_body2093:
	movq CliModes(%rip), %rcx
	movq 24(%rcx), %rax
	cmpq $0, %rax
	jg .Lthen2096
	jmp .Lelse2098
.Lthen2096:
	movl $0, %eax
	movq %rax, K(%rip)
	movq CliModes(%rip), %rcx
	movq 24(%rcx), %rax
	subq $1, %rax
	movq %rax, .Lforend2099(%rip)
	movq K(%rip), %rax
	movq .Lforend2099(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend2103
.Lfbody2100:
	movq CliModes(%rip), %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq K(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq TargetModes(%rip), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddUniqueItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lfnext2101:
	movq K(%rip), %rax
	movq .Lforend2099(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast2102
	addq $1, %rax
	movq %rax, K(%rip)
	jmp .Lfbody2100
.Lflast2102:
	addq $1, %rax
	movq %rax, K(%rip)
.Lfend2103:
	jmp .Lifend2097
.Lelse2098:
	movzbq AllModesFlag(%rip), %rax
	testq %rax, %rax
	jne .Lthen2104
	jmp .Lelse2106
.Lthen2104:
	subq $32, %rsp
	movq Cfg(%rip), %rcx
	movq 128(%rcx), %rax
	movq %rax, %rdi
	callq _StringTrim
	movq %rax, (%rsp)
	leaq __s0 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringEquals
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	xorl $1, %eax
	testq %rax, %rax
	jne .Lthen2107
	jmp .Lifend2108
.Lthen2107:
	movq Cfg(%rip), %rcx
	movq 128(%rcx), %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq TargetModes(%rip), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddUniqueItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend2108:
	movl $0, %eax
	movq %rax, K(%rip)
	movq Cfg(%rip), %rcx
	movq 136(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	subq $1, %rax
	movq %rax, .Lforend2109(%rip)
	movq K(%rip), %rax
	movq .Lforend2109(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend2113
.Lfbody2110:
	movq Cfg(%rip), %rcx
	movq 136(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq K(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq TargetModes(%rip), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddUniqueItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lfnext2111:
	movq K(%rip), %rax
	movq .Lforend2109(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast2112
	addq $1, %rax
	movq %rax, K(%rip)
	jmp .Lfbody2110
.Lflast2112:
	addq $1, %rax
	movq %rax, K(%rip)
.Lfend2113:
	movl $0, %eax
	movq %rax, K(%rip)
	movq Cfg(%rip), %rcx
	movq 304(%rcx), %rax
	movq %rax, %rdi
	callq _DynArrayLength
	subq $1, %rax
	movq %rax, .Lforend2114(%rip)
	movq K(%rip), %rax
	movq .Lforend2114(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend2118
.Lfbody2115:
	movq Cfg(%rip), %rcx
	addq $304, %rcx
	movq (%rcx), %rcx
	pushq %rcx
	movq K(%rip), %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail2121
	cmpq -8(%rcx), %rax
	jb .Lrngok2122
.Lrngfail2121:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok2122:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rcx
	leaq 8(%rcx), %rcx
	movq (%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	jne .Lthen2119
	jmp .Lifend2120
.Lthen2119:
	movq Cfg(%rip), %rcx
	addq $304, %rcx
	movq (%rcx), %rcx
	pushq %rcx
	movq K(%rip), %rax
	movq (%rsp), %rcx
	testq %rcx, %rcx
	je .Lrngfail2123
	cmpq -8(%rcx), %rax
	jb .Lrngok2124
.Lrngfail2123:
	subq $8, %rsp
	callq _Raise_RangeError
	addq $8, %rsp
.Lrngok2124:
	imulq $8, %rax
	popq %rcx
	addq %rcx, %rax
	movq (%rax), %rax
	movq %rax, %rcx
	leaq 8(%rcx), %rcx
	movq (%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq TargetModes(%rip), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddUniqueItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
.Lifend2120:
.Lfnext2116:
	movq K(%rip), %rax
	movq .Lforend2114(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast2117
	addq $1, %rax
	movq %rax, K(%rip)
	jmp .Lfbody2115
.Lflast2117:
	addq $1, %rax
	movq %rax, K(%rip)
.Lfend2118:
	movq TargetModes(%rip), %rcx
	movq 24(%rcx), %rax
	cmpq $0, %rax
	je .Lthen2125
	jmp .Lifend2126
.Lthen2125:
	leaq __s199 + 24(%rip), %rax
	pushq %rax
	movq TargetModes(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lifend2126:
	jmp .Lifend2105
.Lelse2106:
	movq ModeOverride(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end2131
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s405 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2131:
	testl %eax, %eax
	jz .Lsc_end2130
	movq Cfg(%rip), %rcx
	movq 136(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	cmpq $0, %rax
	setg %al
	movzbl %al, %eax
.Lsc_end2130:
	testq %rax, %rax
	jne .Lthen2127
	jmp .Lelse2129
.Lthen2127:
	movl $0, %eax
	movq %rax, K(%rip)
	movq Cfg(%rip), %rcx
	movq 136(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	subq $1, %rax
	movq %rax, .Lforend2132(%rip)
	movq K(%rip), %rax
	movq .Lforend2132(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend2136
.Lfbody2133:
	movq Cfg(%rip), %rcx
	movq 136(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq K(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq TargetModes(%rip), %rax
	pushq %rax
	movq 8(%rsp), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq AddUniqueItem
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lfnext2134:
	movq K(%rip), %rax
	movq .Lforend2132(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast2135
	addq $1, %rax
	movq %rax, K(%rip)
	jmp .Lfbody2133
.Lflast2135:
	addq $1, %rax
	movq %rax, K(%rip)
.Lfend2136:
	jmp .Lifend2128
.Lelse2129:
	movq ModeOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq TargetModes(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lifend2128:
.Lifend2105:
.Lifend2097:
	movq Cfg(%rip), %rcx
	movq 128(%rcx), %rax
	movq %rax, %rdi
	callq _StringTrim
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _StringLowerCase
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq PrimaryMode(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, PrimaryMode(%rip)
	movq PrimaryMode(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end2139
	movq TargetModes(%rip), %rcx
	movq 24(%rcx), %rax
	cmpq $0, %rax
	setg %al
	movzbl %al, %eax
.Lsc_end2139:
	testq %rax, %rax
	jne .Lthen2137
	jmp .Lifend2138
.Lthen2137:
	movq TargetModes(%rip), %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movl $0, %eax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq PrimaryMode(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, PrimaryMode(%rip)
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lifend2138:
	callq _PopExcFrame
	movq Cfg(%rip), %rdi
	callq _ClassRelease
	movq $0, Cfg(%rip)
	jmp .Lfin_end2095
.Lfin_exc2094:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq Cfg(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Cfg(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2095:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s405 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testl %eax, %eax
	jz .Lsc_end2140
	movq TargetModes(%rip), %rcx
	movq 24(%rcx), %rax
	cmpq $1, %rax
	setg %al
	movzbl %al, %eax
.Lsc_end2140:
	movb %al, IsMulti(%rip)
	movzbq IsMulti(%rip), %rax
	xorl $1, %eax
	testl %eax, %eax
	jz .Lsc_end2144
	movq TargetModes(%rip), %rcx
	movq 24(%rcx), %rax
	cmpq $1, %rax
	setge %al
	movzbl %al, %eax
.Lsc_end2144:
	testl %eax, %eax
	jz .Lsc_end2143
	movq ModeOverride(%rip), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
.Lsc_end2143:
	testq %rax, %rax
	jne .Lthen2141
	jmp .Lifend2142
.Lthen2141:
	movq TargetModes(%rip), %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movl $0, %eax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq ModeOverride(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeOverride(%rip)
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lifend2142:
	movzbq IsMulti(%rip), %rax
	testq %rax, %rax
	jne .Lthen2145
	jmp .Lifend2146
.Lthen2145:
	movl $0, %eax
	movq %rax, MI(%rip)
	movq TargetModes(%rip), %rcx
	movq 24(%rcx), %rax
	subq $1, %rax
	movq %rax, .Lforend2147(%rip)
	movq MI(%rip), %rax
	movq .Lforend2147(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend2151
.Lfbody2148:
	movq TargetModes(%rip), %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq MI(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq ModeTok(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ModeTok(%rip)
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq ActiveStack(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ActiveStack(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq BuiltKeys(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, BuiltKeys(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq BuiltBins(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, BuiltBins(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq BuiltTypes(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, BuiltTypes(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq BuiltDlls(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, BuiltDlls(%rip)
	leaq _exc_frame_10(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_10(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2153
.Ltry_body2152:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeTok(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq FmtOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq LintOutOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $128, %rsp
	movq 160(%rsp), %rax
	movq %rax, 0(%rsp)
	movl $0, %eax
	movq %rax, 8(%rsp)
	movq 152(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 144(%rsp), %rax
	movq %rax, 24(%rsp)
	movq 136(%rsp), %rax
	movq %rax, 32(%rsp)
	movq 128(%rsp), %rax
	movq %rax, 40(%rsp)
	movzbq ForceBuild(%rip), %rax
	movq %rax, 48(%rsp)
	movl $1, %eax
	movq %rax, 56(%rsp)
	movq ModeTok(%rip), %rax
	pushq %rax
	movq PrimaryMode(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringSameText
	addq $8, %rsp
	movslq %eax, %rax
	movq %rax, 64(%rsp)
	movq ActiveStack(%rip), %rax
	movq %rax, 72(%rsp)
	movq BuiltKeys(%rip), %rax
	movq %rax, 80(%rsp)
	movq BuiltBins(%rip), %rax
	movq %rax, 88(%rsp)
	movq BuiltTypes(%rip), %rax
	movq %rax, 96(%rsp)
	movq BuiltDlls(%rip), %rax
	movq %rax, 104(%rsp)
	leaq OutBin(%rip), %rax
	movq %rax, 112(%rsp)
	leaq OutType(%rip), %rax
	movq %rax, 120(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $88, %rsp
	movq 136(%rsp), %rax
	movq %rax, 0(%rsp)
	movq 144(%rsp), %rax
	movq %rax, 8(%rsp)
	movq 152(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 160(%rsp), %rax
	movq %rax, 24(%rsp)
	movq 168(%rsp), %rax
	movq %rax, 32(%rsp)
	movq 176(%rsp), %rax
	movq %rax, 40(%rsp)
	movq 184(%rsp), %rax
	movq %rax, 48(%rsp)
	movq 192(%rsp), %rax
	movq %rax, 56(%rsp)
	movq 200(%rsp), %rax
	movq %rax, 64(%rsp)
	movq 208(%rsp), %rax
	movq %rax, 72(%rsp)
	callq BuildWithDeps
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 288(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 280(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 272(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 264(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 256(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $256, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	cmpq $0, %rax
	jne .Lthen2155
	jmp .Lifend2156
.Lthen2155:
	leaq __s451 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movq ModeTok(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	leaq __s452 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movq Rc(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteInt64
	leaq __s453 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movl $2, %edi
	callq _SysWriteNewline
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
.Lifend2156:
	movq ModeTok(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq SummaryModes(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	movq OutBin(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq SummaryBins(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	callq _PopExcFrame
	movq BuiltDlls(%rip), %rdi
	callq _ClassRelease
	movq $0, BuiltDlls(%rip)
	movq BuiltTypes(%rip), %rdi
	callq _ClassRelease
	movq $0, BuiltTypes(%rip)
	movq BuiltBins(%rip), %rdi
	callq _ClassRelease
	movq $0, BuiltBins(%rip)
	movq BuiltKeys(%rip), %rdi
	callq _ClassRelease
	movq $0, BuiltKeys(%rip)
	movq ActiveStack(%rip), %rdi
	callq _ClassRelease
	movq $0, ActiveStack(%rip)
	jmp .Lfin_end2154
.Lfin_exc2153:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq BuiltDlls(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, BuiltDlls(%rip)
	movq BuiltTypes(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, BuiltTypes(%rip)
	movq BuiltBins(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, BuiltBins(%rip)
	movq BuiltKeys(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, BuiltKeys(%rip)
	movq ActiveStack(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, ActiveStack(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2154:
.Lfnext2149:
	movq MI(%rip), %rax
	movq .Lforend2147(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast2150
	addq $1, %rax
	movq %rax, MI(%rip)
	jmp .Lfbody2148
.Lflast2150:
	addq $1, %rax
	movq %rax, MI(%rip)
.Lfend2151:
	movl $0, %eax
	movq %rax, MI(%rip)
	movq SummaryModes(%rip), %rcx
	movq 24(%rcx), %rax
	subq $1, %rax
	movq %rax, .Lforend2157(%rip)
	movq MI(%rip), %rax
	movq .Lforend2157(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend2161
.Lfbody2158:
	movl $0, %eax
	movl %eax, BinSz(%rip)
	movq SummaryBins(%rip), %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq MI(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rax, %rdi
	callq _FileExists
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	callq _StringRelease
	movq 8(%rsp), %rax
	addq $16, %rsp
	pushq %rax
	movq _pendrel_0(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, _pendrel_0(%rip)
	popq %rax
	testq %rax, %rax
	jne .Lthen2162
	jmp .Lifend2163
.Lthen2162:
	movq $14, %rdi
	leaq _FieldCleanup_Streams_TFileInputStream(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Streams_TFileInputStream(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq SummaryBins(%rip), %rdi
	pushq %rdi
	callq _ClassAddRef
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq MI(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	subq $8, %rsp
	callq Classes_TStringList_Get
	addq $8, %rsp
	pushq %rax
	movq 0(%rsp), %rax
	movq %rax, %rsi
	movq %rbx, %rdi
	callq Streams_TFileInputStream_Create
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq FSz(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, FSz(%rip)
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	leaq _exc_frame_11(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_11(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2165
.Ltry_body2164:
	movq FSz(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	movq %r10, %rdi
	callq Streams_TFileInputStream_Size
	movl %eax, %eax
	movl %eax, BinSz(%rip)
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	callq _PopExcFrame
	movq FSz(%rip), %rdi
	callq _ClassRelease
	movq $0, FSz(%rip)
	jmp .Lfin_end2166
.Lfin_exc2165:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq FSz(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, FSz(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2166:
.Lifend2163:
	leaq __s454 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq SummaryModes(%rip), %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq MI(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq %rax, %rsi
	movl $1, %edi
	subq $8, %rsp
	callq _SysWriteStr
	addq $8, %rsp
	popq %rdi
	callq _StringRelease
	leaq __s184 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq SummaryBins(%rip), %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_1(%rip)
	pushq %rdi
	movq MI(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq %rax, %rsi
	movl $1, %edi
	subq $8, %rsp
	callq _SysWriteStr
	addq $8, %rsp
	popq %rdi
	callq _StringRelease
	leaq __s225 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl BinSz(%rip), %eax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteUInt64
	leaq __s455 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	movq _pendrel_1(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_1(%rip)
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lfnext2159:
	movq MI(%rip), %rax
	movq .Lforend2157(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast2160
	addq $1, %rax
	movq %rax, MI(%rip)
	jmp .Lfbody2158
.Lflast2160:
	addq $1, %rax
	movq %rax, MI(%rip)
.Lfend2161:
	movq SummaryBins(%rip), %rdi
	callq _ClassRelease
	movq $0, SummaryBins(%rip)
	movq SummaryModes(%rip), %rdi
	callq _ClassRelease
	movq $0, SummaryModes(%rip)
	movq TargetModes(%rip), %rdi
	callq _ClassRelease
	movq $0, TargetModes(%rip)
	movq CliModes(%rip), %rdi
	callq _ClassRelease
	movq $0, CliModes(%rip)
	movl $0, %eax
	movl %eax, %edi
	callq exit
.Lifend2146:
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq ActiveStack(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, ActiveStack(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq BuiltKeys(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, BuiltKeys(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq BuiltBins(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, BuiltBins(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq BuiltTypes(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, BuiltTypes(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq BuiltDlls(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, BuiltDlls(%rip)
	leaq _exc_frame_12(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_12(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2168
.Ltry_body2167:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq ModeOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq FmtOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq LintOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	callq _StringAddRef
	movq LintOutOverride(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	subq $128, %rsp
	movq 160(%rsp), %rax
	movq %rax, 0(%rsp)
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s93 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq _StringEquals
	addq $8, %rsp
	movq %rax, 8(%rsp)
	movq 152(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 144(%rsp), %rax
	movq %rax, 24(%rsp)
	movq 136(%rsp), %rax
	movq %rax, 32(%rsp)
	movq 128(%rsp), %rax
	movq %rax, 40(%rsp)
	movzbq ForceBuild(%rip), %rax
	movq %rax, 48(%rsp)
	movl $0, %eax
	movq %rax, 56(%rsp)
	movl $1, %eax
	movq %rax, 64(%rsp)
	movq ActiveStack(%rip), %rax
	movq %rax, 72(%rsp)
	movq BuiltKeys(%rip), %rax
	movq %rax, 80(%rsp)
	movq BuiltBins(%rip), %rax
	movq %rax, 88(%rsp)
	movq BuiltTypes(%rip), %rax
	movq %rax, 96(%rsp)
	movq BuiltDlls(%rip), %rax
	movq %rax, 104(%rsp)
	leaq OutBin(%rip), %rax
	movq %rax, 112(%rsp)
	leaq OutType(%rip), %rax
	movq %rax, 120(%rsp)
	movq 0(%rsp), %rdi
	movq 8(%rsp), %rsi
	movq 16(%rsp), %rdx
	movq 24(%rsp), %rcx
	movq 32(%rsp), %r8
	movq 40(%rsp), %r9
	subq $88, %rsp
	movq 136(%rsp), %rax
	movq %rax, 0(%rsp)
	movq 144(%rsp), %rax
	movq %rax, 8(%rsp)
	movq 152(%rsp), %rax
	movq %rax, 16(%rsp)
	movq 160(%rsp), %rax
	movq %rax, 24(%rsp)
	movq 168(%rsp), %rax
	movq %rax, 32(%rsp)
	movq 176(%rsp), %rax
	movq %rax, 40(%rsp)
	movq 184(%rsp), %rax
	movq %rax, 48(%rsp)
	movq 192(%rsp), %rax
	movq %rax, 56(%rsp)
	movq 200(%rsp), %rax
	movq %rax, 64(%rsp)
	movq 208(%rsp), %rax
	movq %rax, 72(%rsp)
	callq BuildWithDeps
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 288(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 280(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 272(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 264(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 256(%rsp), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $256, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	cmpq $0, %rax
	jne .Lthen2170
	jmp .Lifend2171
.Lthen2170:
	leaq __s456 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movq Rc(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteInt64
	leaq __s453 + 24(%rip), %rax
	movq %rax, %rsi
	movl $2, %edi
	callq _SysWriteStr
	movl $2, %edi
	callq _SysWriteNewline
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
.Lifend2171:
	callq _PopExcFrame
	movq BuiltDlls(%rip), %rdi
	callq _ClassRelease
	movq $0, BuiltDlls(%rip)
	movq BuiltTypes(%rip), %rdi
	callq _ClassRelease
	movq $0, BuiltTypes(%rip)
	movq BuiltBins(%rip), %rdi
	callq _ClassRelease
	movq $0, BuiltBins(%rip)
	movq BuiltKeys(%rip), %rdi
	callq _ClassRelease
	movq $0, BuiltKeys(%rip)
	movq ActiveStack(%rip), %rdi
	callq _ClassRelease
	movq $0, ActiveStack(%rip)
	movq SummaryBins(%rip), %rdi
	callq _ClassRelease
	movq $0, SummaryBins(%rip)
	movq SummaryModes(%rip), %rdi
	callq _ClassRelease
	movq $0, SummaryModes(%rip)
	movq TargetModes(%rip), %rdi
	callq _ClassRelease
	movq $0, TargetModes(%rip)
	movq CliModes(%rip), %rdi
	callq _ClassRelease
	movq $0, CliModes(%rip)
	jmp .Lfin_end2169
.Lfin_exc2168:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq BuiltDlls(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, BuiltDlls(%rip)
	movq BuiltTypes(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, BuiltTypes(%rip)
	movq BuiltBins(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, BuiltBins(%rip)
	movq BuiltKeys(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, BuiltKeys(%rip)
	movq ActiveStack(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, ActiveStack(%rip)
	movq SummaryBins(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, SummaryBins(%rip)
	movq SummaryModes(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, SummaryModes(%rip)
	movq TargetModes(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, TargetModes(%rip)
	movq CliModes(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, CliModes(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2169:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s445 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2172
	jmp .Lifend2173
.Lthen2172:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq LoadProjectCfg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq Cfg(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cfg(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq RunArgs(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, RunArgs(%rip)
	leaq _exc_frame_13(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_13(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2175
.Ltry_body2174:
	movl $0, %eax
	movq %rax, K(%rip)
	movq Cfg(%rip), %rcx
	movq 264(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	subq $1, %rax
	movq %rax, .Lforend2177(%rip)
	movq K(%rip), %rax
	movq .Lforend2177(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend2181
.Lfbody2178:
	movq Cfg(%rip), %rcx
	movq 264(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq K(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq RunArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_1(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_1(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_1(%rip)
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lfnext2179:
	movq K(%rip), %rax
	movq .Lforend2177(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast2180
	addq $1, %rax
	movq %rax, K(%rip)
	jmp .Lfbody2178
.Lflast2180:
	addq $1, %rax
	movq %rax, K(%rip)
.Lfend2181:
	leaq __s457 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq OutBin(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	movq RunArgs(%rip), %rcx
	movq 24(%rcx), %rax
	cmpq $0, %rax
	jg .Lthen2182
	jmp .Lelse2184
.Lthen2182:
	movq OutBin(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq RunArgs(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq RunTool
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, Rc(%rip)
	jmp .Lifend2183
.Lelse2184:
	movq OutBin(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	xorl %eax, %eax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq RunTool
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, Rc(%rip)
.Lifend2183:
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq RunArgs(%rip), %rdi
	callq _ClassRelease
	movq $0, RunArgs(%rip)
	movq Cfg(%rip), %rdi
	callq _ClassRelease
	movq $0, Cfg(%rip)
	jmp .Lfin_end2176
.Lfin_exc2175:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq RunArgs(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, RunArgs(%rip)
	movq Cfg(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Cfg(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2176:
.Lifend2173:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s446 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2185
	jmp .Lifend2186
.Lthen2185:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq LoadProjectCfg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq Cfg(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cfg(%rip)
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq RunArgs(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, RunArgs(%rip)
	leaq _exc_frame_14(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_14(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2188
.Ltry_body2187:
	movl $0, %eax
	movq %rax, K(%rip)
	movq Cfg(%rip), %rcx
	movq 272(%rcx), %rax
	movq %rax, %rcx
	leaq 24(%rcx), %rcx
	movq (%rcx), %rax
	subq $1, %rax
	movq %rax, .Lforend2190(%rip)
	movq K(%rip), %rax
	movq .Lforend2190(%rip), %rcx
	cmpq %rcx, %rax
	jg .Lfend2194
.Lfbody2191:
	movq Cfg(%rip), %rcx
	movq 272(%rcx), %rax
	movq %rax, %rdi
	pushq %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rdi
	movq %rdi, %rax
	movq %rax, _pendrel_0(%rip)
	pushq %rdi
	movq K(%rip), %rax
	popq %rdi
	movq %rax, %rsi
	callq Classes_TStringList_Get
	pushq %rax
	movq 0(%rsp), %rax
	pushq %rax
	movq RunArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_1(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_1(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_1(%rip)
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
.Lfnext2192:
	movq K(%rip), %rax
	movq .Lforend2190(%rip), %rcx
	cmpq %rcx, %rax
	je .Lflast2193
	addq $1, %rax
	movq %rax, K(%rip)
	jmp .Lfbody2191
.Lflast2193:
	addq $1, %rax
	movq %rax, K(%rip)
.Lfend2194:
	leaq __s458 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq OutBin(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	movq OutBin(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq RunArgs(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq RunTool
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq RunArgs(%rip), %rdi
	callq _ClassRelease
	movq $0, RunArgs(%rip)
	movq Cfg(%rip), %rdi
	callq _ClassRelease
	movq $0, Cfg(%rip)
	jmp .Lfin_end2189
.Lfin_exc2188:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq RunArgs(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, RunArgs(%rip)
	movq Cfg(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Cfg(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2189:
.Lifend2186:
	movq Cmd(%rip), %rax
	pushq %rax
	leaq __s93 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	testq %rax, %rax
	jne .Lthen2195
	jmp .Lifend2196
.Lthen2195:
	movq Target(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq LoadProjectCfg
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	pushq %rax
	movq Cfg(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, Cfg(%rip)
	leaq _exc_frame_15(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_15(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2198
.Ltry_body2197:
	leaq __s459 + 24(%rip), %rax
	movq %rax, %rdi
	callq FindSiblingExe
	pushq %rax
	movq PdrExe(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, PdrExe(%rip)
	movq Cfg(%rip), %rcx
	movq 104(%rcx), %rax
	pushq %rax
	leaq __s0 + 24(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	callq _StringEquals
	xorl $1, %eax
	testq %rax, %rax
	jne .Lthen2200
	jmp .Lelse2202
.Lthen2200:
	movq Cfg(%rip), %rcx
	movq 104(%rcx), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq DbgScript(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, DbgScript(%rip)
	jmp .Lifend2201
.Lelse2202:
	subq $32, %rsp
	movq Cfg(%rip), %rcx
	movq 8(%rcx), %rax
	movq %rax, %rdi
	callq _IncludeTrailingPathDelimiter
	movq %rax, (%rsp)
	leaq __s460 + 24(%rip), %rax
	movq %rax, 8(%rsp)
	movq (%rsp), %rdi
	movq 8(%rsp), %rsi
	callq _StringConcat
	movq %rax, 16(%rsp)
	movq (%rsp), %rdi
	callq _StringAddRef
	movq (%rsp), %rdi
	callq _StringRelease
	movq 16(%rsp), %rax
	addq $32, %rsp
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq DbgScript(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	popq %rax
	movq %rax, DbgScript(%rip)
.Lifend2201:
	movq DbgScript(%rip), %rax
	movq %rax, %rdi
	callq _FileExists
	testq %rax, %rax
	jne .Lthen2203
	jmp .Lelse2205
.Lthen2203:
	movq $72, %rdi
	leaq _FieldCleanup_Classes_TStringList(%rip), %rsi
	callq _ClassAlloc
	leaq vtable_Classes_TStringList(%rip), %rcx
	movq %rcx, (%rax)
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %rax
	pushq %rbx
	movq %rax, %rbx
	subq $16, %rsp
	movq %rax, (%rsp)
	movq %rbx, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Create
	addq $8, %rsp
	addq $16, %rsp
	movq %rbx, %rax
	popq %rbx
	pushq %rax
	movq PdrArgs(%rip), %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	popq %rax
	movq %rax, PdrArgs(%rip)
	leaq _exc_frame_16(%rip), %rdi
	callq _PushExcFrame
	leaq _exc_frame_16(%rip), %rdi
	callq _blaise_setjmp
	testl %eax, %eax
	jnz .Lfin_exc2207
.Ltry_body2206:
	leaq __s461 + 24(%rip), %rax
	pushq %rax
	movq PdrArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	leaq __s182 + 24(%rip), %rax
	pushq %rax
	movq PdrArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	callq _ClassAddRef
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	callq Classes_TStringList_Add
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	movq DbgScript(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq PdrArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	movq OutBin(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq PdrArgs(%rip), %r10
	pushq %r10
	movq %r10, %rdi
	subq $8, %rsp
	callq _ClassAddRef
	addq $8, %rsp
	popq %r10
	movq %r10, %rax
	movq %rax, _pendrel_0(%rip)
	popq %rsi
	movq %r10, %rdi
	subq $8, %rsp
	callq Classes_TStringList_Add
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq _pendrel_0(%rip), %rdi
	callq _ClassRelease
	movq $0, _pendrel_0(%rip)
	leaq __s462 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq DbgScript(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	movq PdrExe(%rip), %rax
	pushq %rax
	movq %rax, %rdi
	subq $8, %rsp
	callq _StringAddRef
	addq $8, %rsp
	movq 0(%rsp), %rax
	pushq %rax
	movq PdrArgs(%rip), %rax
	movq %rax, %rsi
	popq %rdi
	subq $8, %rsp
	callq RunTool
	addq $8, %rsp
	subq $40, %rsp
	movq %rax, 0(%rsp)
	movq %rdx, 8(%rsp)
	movq %rbx, 16(%rsp)
	movsd %xmm0, 24(%rsp)
	movsd %xmm1, 32(%rsp)
	movq 40(%rsp), %rdi
	callq _StringRelease
	movq 0(%rsp), %rax
	movq 8(%rsp), %rdx
	movq 16(%rsp), %rbx
	movsd 24(%rsp), %xmm0
	movsd 32(%rsp), %xmm1
	addq $40, %rsp
	addq $8, %rsp
	movq %rax, Rc(%rip)
	movq Rc(%rip), %rax
	movl %eax, %edi
	callq exit
	callq _PopExcFrame
	movq PdrArgs(%rip), %rdi
	callq _ClassRelease
	movq $0, PdrArgs(%rip)
	jmp .Lfin_end2208
.Lfin_exc2207:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq PdrArgs(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, PdrArgs(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2208:
	jmp .Lifend2204
.Lelse2205:
	leaq __s463 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq OutBin(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
	leaq __s464 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq PdrExe(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s465 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movq OutBin(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	leaq __s24 + 24(%rip), %rax
	movq %rax, %rsi
	movl $1, %edi
	callq _SysWriteStr
	movl $1, %edi
	callq _SysWriteNewline
.Lifend2204:
	callq _PopExcFrame
	movq Cfg(%rip), %rdi
	callq _ClassRelease
	movq $0, Cfg(%rip)
	jmp .Lfin_end2199
.Lfin_exc2198:
	callq _CurrentException
	pushq %rax
	subq $8, %rsp
	callq _PopExcFrame
	addq $8, %rsp
	movq Cfg(%rip), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, Cfg(%rip)
	popq %rdi
	callq _Reraise
.Lfin_end2199:
.Lifend2196:
.Lmain_exit1885:
	callq _RunThreadVarsFiniHook
	movq GCliLintDisable(%rip), %rdi
	callq _StringRelease
	movq Cmd(%rip), %rdi
	callq _StringRelease
	movq Target(%rip), %rdi
	callq _StringRelease
	movq OutBin(%rip), %rdi
	callq _StringRelease
	movq OutType(%rip), %rdi
	callq _StringRelease
	movq DbgScript(%rip), %rdi
	callq _StringRelease
	movq PdrExe(%rip), %rdi
	callq _StringRelease
	movq InfoExe(%rip), %rdi
	callq _StringRelease
	movq ModeOverride(%rip), %rdi
	callq _StringRelease
	movq Arg(%rip), %rdi
	callq _StringRelease
	movq PrimaryMode(%rip), %rdi
	callq _StringRelease
	movq ModeTok(%rip), %rdi
	callq _StringRelease
	movq FmtOverride(%rip), %rdi
	callq _StringRelease
	movq LintOverride(%rip), %rdi
	callq _StringRelease
	movq LintOutOverride(%rip), %rdi
	callq _StringRelease
	movq Cfg(%rip), %rdi
	callq _ClassRelease
	movq PdrArgs(%rip), %rdi
	callq _ClassRelease
	movq InfoArgs(%rip), %rdi
	callq _ClassRelease
	movq RunArgs(%rip), %rdi
	callq _ClassRelease
	movq ActiveStack(%rip), %rdi
	callq _ClassRelease
	movq BuiltKeys(%rip), %rdi
	callq _ClassRelease
	movq BuiltBins(%rip), %rdi
	callq _ClassRelease
	movq BuiltTypes(%rip), %rdi
	callq _ClassRelease
	movq BuiltDlls(%rip), %rdi
	callq _ClassRelease
	movq Visited(%rip), %rdi
	callq _ClassRelease
	movq CliModes(%rip), %rdi
	callq _ClassRelease
	movq TargetModes(%rip), %rdi
	callq _ClassRelease
	movq SummaryModes(%rip), %rdi
	callq _ClassRelease
	movq SummaryBins(%rip), %rdi
	callq _ClassRelease
	movq FSz(%rip), %rdi
	callq _ClassRelease
	callq Streams_fini
	callq Classes_fini
	callq rtl.platform_fini
	callq SysUtils_fini
	callq _RunStaticSlotsFiniHook
	movl $0, %eax
	leave
	ret
.type main, @function
.section .note.GNU-stack,"",@progbits
.section .data.GCliLintDisable,"aw",@progbits
.balign 8
.globl GCliLintDisable
GCliLintDisable:
	.quad __s0 + 24
.section .data.GCliLintMaxLines,"aw",@progbits
.balign 4
.globl GCliLintMaxLines
GCliLintMaxLines:
	.long 0
.section .bss.Cmd,"aw",@nobits
.balign 8
.globl Cmd
Cmd:
	.skip 8
.section .bss.Target,"aw",@nobits
.balign 8
.globl Target
Target:
	.skip 8
.section .bss.OutBin,"aw",@nobits
.balign 8
.globl OutBin
OutBin:
	.skip 8
.section .bss.OutType,"aw",@nobits
.balign 8
.globl OutType
OutType:
	.skip 8
.section .bss.DbgScript,"aw",@nobits
.balign 8
.globl DbgScript
DbgScript:
	.skip 8
.section .bss.PdrExe,"aw",@nobits
.balign 8
.globl PdrExe
PdrExe:
	.skip 8
.section .bss.InfoExe,"aw",@nobits
.balign 8
.globl InfoExe
InfoExe:
	.skip 8
.section .bss.ModeOverride,"aw",@nobits
.balign 8
.globl ModeOverride
ModeOverride:
	.skip 8
.section .bss.Arg,"aw",@nobits
.balign 8
.globl Arg
Arg:
	.skip 8
.section .bss.PrimaryMode,"aw",@nobits
.balign 8
.globl PrimaryMode
PrimaryMode:
	.skip 8
.section .bss.ModeTok,"aw",@nobits
.balign 8
.globl ModeTok
ModeTok:
	.skip 8
.section .bss.FmtOverride,"aw",@nobits
.balign 8
.globl FmtOverride
FmtOverride:
	.skip 8
.section .bss.LintOverride,"aw",@nobits
.balign 8
.globl LintOverride
LintOverride:
	.skip 8
.section .bss.LintOutOverride,"aw",@nobits
.balign 8
.globl LintOutOverride
LintOutOverride:
	.skip 8
.section .bss.Cfg,"aw",@nobits
.balign 8
.globl Cfg
Cfg:
	.skip 8
.section .bss.Rc,"aw",@nobits
.balign 8
.globl Rc
Rc:
	.skip 8
.section .bss.K,"aw",@nobits
.balign 8
.globl K
K:
	.skip 8
.section .bss.MI,"aw",@nobits
.balign 8
.globl MI
MI:
	.skip 8
.section .bss.PdrArgs,"aw",@nobits
.balign 8
.globl PdrArgs
PdrArgs:
	.skip 8
.section .bss.InfoArgs,"aw",@nobits
.balign 8
.globl InfoArgs
InfoArgs:
	.skip 8
.section .bss.RunArgs,"aw",@nobits
.balign 8
.globl RunArgs
RunArgs:
	.skip 8
.section .bss.ActiveStack,"aw",@nobits
.balign 8
.globl ActiveStack
ActiveStack:
	.skip 8
.section .bss.BuiltKeys,"aw",@nobits
.balign 8
.globl BuiltKeys
BuiltKeys:
	.skip 8
.section .bss.BuiltBins,"aw",@nobits
.balign 8
.globl BuiltBins
BuiltBins:
	.skip 8
.section .bss.BuiltTypes,"aw",@nobits
.balign 8
.globl BuiltTypes
BuiltTypes:
	.skip 8
.section .bss.BuiltDlls,"aw",@nobits
.balign 8
.globl BuiltDlls
BuiltDlls:
	.skip 8
.section .bss.Visited,"aw",@nobits
.balign 8
.globl Visited
Visited:
	.skip 8
.section .bss.CliModes,"aw",@nobits
.balign 8
.globl CliModes
CliModes:
	.skip 8
.section .bss.TargetModes,"aw",@nobits
.balign 8
.globl TargetModes
TargetModes:
	.skip 8
.section .bss.SummaryModes,"aw",@nobits
.balign 8
.globl SummaryModes
SummaryModes:
	.skip 8
.section .bss.SummaryBins,"aw",@nobits
.balign 8
.globl SummaryBins
SummaryBins:
	.skip 8
.section .bss.HasCmd,"aw",@nobits
.balign 1
.globl HasCmd
HasCmd:
	.skip 1
.section .bss.HasTarget,"aw",@nobits
.balign 1
.globl HasTarget
HasTarget:
	.skip 1
.section .bss.ForceBuild,"aw",@nobits
.balign 1
.globl ForceBuild
ForceBuild:
	.skip 1
.section .bss.CleanAll,"aw",@nobits
.balign 1
.globl CleanAll
CleanAll:
	.skip 1
.section .bss.FmtCheckFlag,"aw",@nobits
.balign 1
.globl FmtCheckFlag
FmtCheckFlag:
	.skip 1
.section .bss.AllModesFlag,"aw",@nobits
.balign 1
.globl AllModesFlag
AllModesFlag:
	.skip 1
.section .bss.IsMulti,"aw",@nobits
.balign 1
.globl IsMulti
IsMulti:
	.skip 1
.section .bss.BinSz,"aw",@nobits
.balign 4
.globl BinSz
BinSz:
	.skip 4
.section .bss.FSz,"aw",@nobits
.balign 8
.globl FSz
FSz:
	.skip 8
.section .bss..Lforend1912,"aw",@nobits
.balign 8
.Lforend1912:
	.skip 8
.section .bss..Lforend1933,"aw",@nobits
.balign 8
.Lforend1933:
	.skip 8
.section .bss..Lforend2099,"aw",@nobits
.balign 8
.Lforend2099:
	.skip 8
.section .bss..Lforend2109,"aw",@nobits
.balign 8
.Lforend2109:
	.skip 8
.section .bss..Lforend2114,"aw",@nobits
.balign 8
.Lforend2114:
	.skip 8
.section .bss..Lforend2132,"aw",@nobits
.balign 8
.Lforend2132:
	.skip 8
.section .bss..Lforend2147,"aw",@nobits
.balign 8
.Lforend2147:
	.skip 8
.section .bss..Lforend2157,"aw",@nobits
.balign 8
.Lforend2157:
	.skip 8
.section .bss..Lforend2177,"aw",@nobits
.balign 8
.Lforend2177:
	.skip 8
.section .bss..Lforend2190,"aw",@nobits
.balign 8
.Lforend2190:
	.skip 8
.section .bss._exc_frame_0,"aw",@nobits
.balign 16
_exc_frame_0:
	.skip 96
.section .bss._exc_frame_1,"aw",@nobits
.balign 16
_exc_frame_1:
	.skip 96
.section .bss._exc_frame_2,"aw",@nobits
.balign 16
_exc_frame_2:
	.skip 96
.section .bss._exc_frame_3,"aw",@nobits
.balign 16
_exc_frame_3:
	.skip 96
.section .bss._exc_frame_4,"aw",@nobits
.balign 16
_exc_frame_4:
	.skip 96
.section .bss._exc_frame_5,"aw",@nobits
.balign 16
_exc_frame_5:
	.skip 96
.section .bss._exc_frame_6,"aw",@nobits
.balign 16
_exc_frame_6:
	.skip 96
.section .bss._exc_frame_7,"aw",@nobits
.balign 16
_exc_frame_7:
	.skip 96
.section .bss._exc_frame_8,"aw",@nobits
.balign 16
_exc_frame_8:
	.skip 96
.section .bss._exc_frame_9,"aw",@nobits
.balign 16
_exc_frame_9:
	.skip 96
.section .bss._exc_frame_10,"aw",@nobits
.balign 16
_exc_frame_10:
	.skip 96
.section .bss._exc_frame_11,"aw",@nobits
.balign 16
_exc_frame_11:
	.skip 96
.section .bss._exc_frame_12,"aw",@nobits
.balign 16
_exc_frame_12:
	.skip 96
.section .bss._exc_frame_13,"aw",@nobits
.balign 16
_exc_frame_13:
	.skip 96
.section .bss._exc_frame_14,"aw",@nobits
.balign 16
_exc_frame_14:
	.skip 96
.section .bss._exc_frame_15,"aw",@nobits
.balign 16
_exc_frame_15:
	.skip 96
.section .bss._exc_frame_16,"aw",@nobits
.balign 16
_exc_frame_16:
	.skip 96
.section .bss._pendrel_0,"aw",@nobits
.balign 8
_pendrel_0:
	.skip 8
.section .bss._pendrel_1,"aw",@nobits
.balign 8
_pendrel_1:
	.skip 8
.section .rodata.__s0,"a",@progbits
.balign 8
__s0:
	.quad 0
	.long 0
	.long -1
	.quad 0
	.byte 0
.section .rodata.__s1,"a",@progbits
.balign 8
__s1:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "console"
	.byte 0
.section .rodata.__s2,"a",@progbits
.balign 8
__s2:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "size"
	.byte 0
.section .rodata.__s3,"a",@progbits
.balign 8
__s3:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "off"
	.byte 0
.section .rodata.__s4,"a",@progbits
.balign 8
__s4:
	.quad 26
	.long 0
	.long -1
	.quad 26
	.ascii "TList index out of range: "
	.byte 0
.section .rodata.__s5,"a",@progbits
.balign 8
__s5:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "*"
	.byte 0
.section .rodata.__s6,"a",@progbits
.balign 8
__s6:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "."
	.byte 0
.section .rodata.__s7,"a",@progbits
.balign 8
__s7:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii ".."
	.byte 0
.section .rodata.__s8,"a",@progbits
.balign 8
__s8:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".pas"
	.byte 0
.section .rodata.__s9,"a",@progbits
.balign 8
__s9:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".inc"
	.byte 0
.section .rodata.__s10,"a",@progbits
.balign 8
__s10:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".frm"
	.byte 0
.section .rodata.__s11,"a",@progbits
.balign 8
__s11:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii ".rc"
	.byte 0
.section .rodata.__s12,"a",@progbits
.balign 8
__s12:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".res"
	.byte 0
.section .rodata.__s13,"a",@progbits
.balign 8
__s13:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".ico"
	.byte 0
.section .rodata.__s14,"a",@progbits
.balign 8
__s14:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".xml"
	.byte 0
.section .rodata.__s15,"a",@progbits
.balign 8
__s15:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "project.ini"
	.byte 0
.section .rodata.__s16,"a",@progbits
.balign 8
__s16:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "bin"
	.byte 0
.section .rodata.__s17,"a",@progbits
.balign 8
__s17:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii ".pbuild-cache"
	.byte 0
.section .rodata.__s18,"a",@progbits
.balign 8
__s18:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "_obj_cache"
	.byte 0
.section .rodata.__s19,"a",@progbits
.balign 8
__s19:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".git"
	.byte 0
.section .rodata.__s20,"a",@progbits
.balign 8
__s20:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "_ui.pas"
	.byte 0
.section .rodata.__s21,"a",@progbits
.balign 8
__s21:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii ":"
	.byte 0
.section .rodata.__s22,"a",@progbits
.balign 8
__s22:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "\\"
	.byte 0
.section .rodata.__s23,"a",@progbits
.balign 8
__s23:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "/"
	.byte 0
.section .rodata.__s24,"a",@progbits
.balign 8
__s24:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "\""
	.byte 0
.section .rodata.__s25,"a",@progbits
.balign 8
__s25:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii ";"
	.byte 0
.section .rodata.__s26,"a",@progbits
.balign 8
__s26:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii " "
	.byte 0
.section .rodata.__s27,"a",@progbits
.balign 8
__s27:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii ","
	.byte 0
.section .rodata.__s28,"a",@progbits
.balign 8
__s28:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii ".o"
	.byte 0
.section .rodata.__s29,"a",@progbits
.balign 8
__s29:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "object"
	.byte 0
.section .rodata.__s30,"a",@progbits
.balign 8
__s30:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "obj"
	.byte 0
.section .rodata.__s31,"a",@progbits
.balign 8
__s31:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii ".a"
	.byte 0
.section .rodata.__s32,"a",@progbits
.balign 8
__s32:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "static"
	.byte 0
.section .rodata.__s33,"a",@progbits
.balign 8
__s33:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "lib"
	.byte 0
.section .rodata.__s34,"a",@progbits
.balign 8
__s34:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".dll"
	.byte 0
.section .rodata.__s35,"a",@progbits
.balign 8
__s35:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "shared"
	.byte 0
.section .rodata.__s36,"a",@progbits
.balign 8
__s36:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "dll"
	.byte 0
.section .rodata.__s37,"a",@progbits
.balign 8
__s37:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "profile."
	.byte 0
.section .rodata.__s38,"a",@progbits
.balign 8
__s38:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "optimize"
	.byte 0
.section .rodata.__s39,"a",@progbits
.balign 8
__s39:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "output"
	.byte 0
.section .rodata.__s40,"a",@progbits
.balign 8
__s40:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "fmt"
	.byte 0
.section .rodata.__s41,"a",@progbits
.balign 8
__s41:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "mode"
	.byte 0
.section .rodata.__s42,"a",@progbits
.balign 8
__s42:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "lint"
	.byte 0
.section .rodata.__s43,"a",@progbits
.balign 8
__s43:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "lint-disable"
	.byte 0
.section .rodata.__s44,"a",@progbits
.balign 8
__s44:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "disable"
	.byte 0
.section .rodata.__s45,"a",@progbits
.balign 8
__s45:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "max-routine-lines"
	.byte 0
.section .rodata.__s46,"a",@progbits
.balign 8
__s46:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "max-lines"
	.byte 0
.section .rodata.__s47,"a",@progbits
.balign 8
__s47:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii "lint-max-lines"
	.byte 0
.section .rodata.__s48,"a",@progbits
.balign 8
__s48:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "long-line"
	.byte 0
.section .rodata.__s49,"a",@progbits
.balign 8
__s49:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "define"
	.byte 0
.section .rodata.__s50,"a",@progbits
.balign 8
__s50:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "pre-build"
	.byte 0
.section .rodata.__s51,"a",@progbits
.balign 8
__s51:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "post-build"
	.byte 0
.section .rodata.__s52,"a",@progbits
.balign 8
__s52:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "fmt-mode"
	.byte 0
.section .rodata.__s53,"a",@progbits
.balign 8
__s53:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "lint-mode"
	.byte 0
.section .rodata.__s54,"a",@progbits
.balign 8
__s54:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "out"
	.byte 0
.section .rodata.__s55,"a",@progbits
.balign 8
__s55:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "lint-out"
	.byte 0
.section .rodata.__s56,"a",@progbits
.balign 8
__s56:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "name"
	.byte 0
.section .rodata.__s57,"a",@progbits
.balign 8
__s57:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "version"
	.byte 0
.section .rodata.__s58,"a",@progbits
.balign 8
__s58:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "author"
	.byte 0
.section .rodata.__s59,"a",@progbits
.balign 8
__s59:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "company"
	.byte 0
.section .rodata.__s60,"a",@progbits
.balign 8
__s60:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "description"
	.byte 0
.section .rodata.__s61,"a",@progbits
.balign 8
__s61:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "copyright"
	.byte 0
.section .rodata.__s62,"a",@progbits
.balign 8
__s62:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "license"
	.byte 0
.section .rodata.__s63,"a",@progbits
.balign 8
__s63:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "main"
	.byte 0
.section .rodata.__s64,"a",@progbits
.balign 8
__s64:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "debug-output"
	.byte 0
.section .rodata.__s65,"a",@progbits
.balign 8
__s65:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "debug-script"
	.byte 0
.section .rodata.__s66,"a",@progbits
.balign 8
__s66:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "type"
	.byte 0
.section .rodata.__s67,"a",@progbits
.balign 8
__s67:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "modes"
	.byte 0
.section .rodata.__s68,"a",@progbits
.balign 8
__s68:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "test-mode"
	.byte 0
.section .rodata.__s69,"a",@progbits
.balign 8
__s69:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "fmt.mode"
	.byte 0
.section .rodata.__s70,"a",@progbits
.balign 8
__s70:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "lint.mode"
	.byte 0
.section .rodata.__s71,"a",@progbits
.balign 8
__s71:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "lint.out"
	.byte 0
.section .rodata.__s72,"a",@progbits
.balign 8
__s72:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "lint.disable"
	.byte 0
.section .rodata.__s73,"a",@progbits
.balign 8
__s73:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "icon"
	.byte 0
.section .rodata.__s74,"a",@progbits
.balign 8
__s74:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "manifest"
	.byte 0
.section .rodata.__s75,"a",@progbits
.balign 8
__s75:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "res"
	.byte 0
.section .rodata.__s76,"a",@progbits
.balign 8
__s76:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "rc"
	.byte 0
.section .rodata.__s77,"a",@progbits
.balign 8
__s77:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "frm"
	.byte 0
.section .rodata.__s78,"a",@progbits
.balign 8
__s78:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "form"
	.byte 0
.section .rodata.__s79,"a",@progbits
.balign 8
__s79:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "unit-path"
	.byte 0
.section .rodata.__s80,"a",@progbits
.balign 8
__s80:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "deps"
	.byte 0
.section .rodata.__s81,"a",@progbits
.balign 8
__s81:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "run-args"
	.byte 0
.section .rodata.__s82,"a",@progbits
.balign 8
__s82:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "test-args"
	.byte 0
.section .rodata.__s83,"a",@progbits
.balign 8
__s83:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "hooks.pre-build"
	.byte 0
.section .rodata.__s84,"a",@progbits
.balign 8
__s84:
	.quad 16
	.long 0
	.long -1
	.quad 16
	.ascii "hooks.post-build"
	.byte 0
.section .rodata.__s85,"a",@progbits
.balign 8
__s85:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "copy-assets"
	.byte 0
.section .rodata.__s86,"a",@progbits
.balign 8
__s86:
	.quad 37
	.long 0
	.long -1
	.quad 37
	.ascii "pbuild error: project.ini not found: "
	.byte 0
.section .rodata.__s87,"a",@progbits
.balign 8
__s87:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "#"
	.byte 0
.section .rodata.__s88,"a",@progbits
.balign 8
__s88:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "="
	.byte 0
.section .rodata.__s89,"a",@progbits
.balign 8
__s89:
	.quad 35
	.long 0
	.long -1
	.quad 35
	.ascii "pbuild error: main= is required in "
	.byte 0
.section .rodata.__s90,"a",@progbits
.balign 8
__s90:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "bin\\"
	.byte 0
.section .rodata.__s91,"a",@progbits
.balign 8
__s91:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "bin\\lib"
	.byte 0
.section .rodata.__s92,"a",@progbits
.balign 8
__s92:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".exe"
	.byte 0
.section .rodata.__s93,"a",@progbits
.balign 8
__s93:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "debug"
	.byte 0
.section .rodata.__s94,"a",@progbits
.balign 8
__s94:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "opt_"
	.byte 0
.section .rodata.__s95,"a",@progbits
.balign 8
__s95:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "pasfmt.exe"
	.byte 0
.section .rodata.__s96,"a",@progbits
.balign 8
__s96:
	.quad 68
	.long 0
	.long -1
	.quad 68
	.ascii "pbuild warning: pasfmt.exe not found beside pbuild.exe; skipping fmt"
	.byte 0
.section .rodata.__s97,"a",@progbits
.balign 8
__s97:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "fix"
	.byte 0
.section .rodata.__s98,"a",@progbits
.balign 8
__s98:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "--fix"
	.byte 0
.section .rodata.__s99,"a",@progbits
.balign 8
__s99:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "--check"
	.byte 0
.section .rodata.__s100,"a",@progbits
.balign 8
__s100:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "--long-line"
	.byte 0
.section .rodata.__s101,"a",@progbits
.balign 8
__s101:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "${BIN_DIR}"
	.byte 0
.section .rodata.__s102,"a",@progbits
.balign 8
__s102:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "${OUTPUT}"
	.byte 0
.section .rodata.__s103,"a",@progbits
.balign 8
__s103:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "${OUT_DIR}"
	.byte 0
.section .rodata.__s104,"a",@progbits
.balign 8
__s104:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "${BASE_DIR}"
	.byte 0
.section .rodata.__s105,"a",@progbits
.balign 8
__s105:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "${MODE}"
	.byte 0
.section .rodata.__s106,"a",@progbits
.balign 8
__s106:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "${NAME}"
	.byte 0
.section .rodata.__s107,"a",@progbits
.balign 8
__s107:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "COMSPEC"
	.byte 0
.section .rodata.__s108,"a",@progbits
.balign 8
__s108:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "cmd.exe"
	.byte 0
.section .rodata.__s109,"a",@progbits
.balign 8
__s109:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "[pbuild] "
	.byte 0
.section .rodata.__s110,"a",@progbits
.balign 8
__s110:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii ": "
	.byte 0
.section .rodata.__s111,"a",@progbits
.balign 8
__s111:
	.quad 20
	.long 0
	.long -1
	.quad 20
	.ascii ".pbuild-cache\\_hook_"
	.byte 0
.section .rodata.__s112,"a",@progbits
.balign 8
__s112:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii ".cmd"
	.byte 0
.section .rodata.__s113,"a",@progbits
.balign 8
__s113:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "@echo off"
	.byte 0
.section .rodata.__s114,"a",@progbits
.balign 8
__s114:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "\015\012"
	.byte 0
.section .rodata.__s115,"a",@progbits
.balign 8
__s115:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "chcp 65001 >nul"
	.byte 0
.section .rodata.__s116,"a",@progbits
.balign 8
__s116:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "cd /d \""
	.byte 0
.section .rodata.__s117,"a",@progbits
.balign 8
__s117:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "/d"
	.byte 0
.section .rodata.__s118,"a",@progbits
.balign 8
__s118:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "/c"
	.byte 0
.section .rodata.__s119,"a",@progbits
.balign 8
__s119:
	.quad 29
	.long 0
	.long -1
	.quad 29
	.ascii "[pbuild] Copied asset dir -> "
	.byte 0
.section .rodata.__s120,"a",@progbits
.balign 8
__s120:
	.quad 25
	.long 0
	.long -1
	.quad 25
	.ascii "[pbuild] Copied asset -> "
	.byte 0
.section .rodata.__s121,"a",@progbits
.balign 8
__s121:
	.quad 46
	.long 0
	.long -1
	.quad 46
	.ascii "[pbuild] warning: copy-assets path not found: "
	.byte 0
.section .rodata.__s122,"a",@progbits
.balign 8
__s122:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "'"
	.byte 0
.section .rodata.__s123,"a",@progbits
.balign 8
__s123:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "gui"
	.byte 0
.section .rodata.__s124,"a",@progbits
.balign 8
__s124:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "rcc.exe"
	.byte 0
.section .rodata.__s125,"a",@progbits
.balign 8
__s125:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "1.0.0.0"
	.byte 0
.section .rodata.__s126,"a",@progbits
.balign 8
__s126:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii "Copyright (c) "
	.byte 0
.section .rodata.__s127,"a",@progbits
.balign 8
__s127:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "Copyright (c)"
	.byte 0
.section .rodata.__s128,"a",@progbits
.balign 8
__s128:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "1 VERSIONINFO"
	.byte 0
.section .rodata.__s129,"a",@progbits
.balign 8
__s129:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "\012"
	.byte 0
.section .rodata.__s130,"a",@progbits
.balign 8
__s130:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "FILEVERSION "
	.byte 0
.section .rodata.__s131,"a",@progbits
.balign 8
__s131:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "PRODUCTVERSION "
	.byte 0
.section .rodata.__s132,"a",@progbits
.balign 8
__s132:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "BEGIN"
	.byte 0
.section .rodata.__s133,"a",@progbits
.balign 8
__s133:
	.quad 24
	.long 0
	.long -1
	.quad 24
	.ascii "  BLOCK \"StringFileInfo\""
	.byte 0
.section .rodata.__s134,"a",@progbits
.balign 8
__s134:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "  BEGIN"
	.byte 0
.section .rodata.__s135,"a",@progbits
.balign 8
__s135:
	.quad 20
	.long 0
	.long -1
	.quad 20
	.ascii "    BLOCK \"040904B0\""
	.byte 0
.section .rodata.__s136,"a",@progbits
.balign 8
__s136:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "    BEGIN"
	.byte 0
.section .rodata.__s137,"a",@progbits
.balign 8
__s137:
	.quad 28
	.long 0
	.long -1
	.quad 28
	.ascii "      VALUE \"CompanyName\", \""
	.byte 0
.section .rodata.__s138,"a",@progbits
.balign 8
__s138:
	.quad 32
	.long 0
	.long -1
	.quad 32
	.ascii "      VALUE \"FileDescription\", \""
	.byte 0
.section .rodata.__s139,"a",@progbits
.balign 8
__s139:
	.quad 28
	.long 0
	.long -1
	.quad 28
	.ascii "      VALUE \"FileVersion\", \""
	.byte 0
.section .rodata.__s140,"a",@progbits
.balign 8
__s140:
	.quad 31
	.long 0
	.long -1
	.quad 31
	.ascii "      VALUE \"LegalCopyright\", \""
	.byte 0
.section .rodata.__s141,"a",@progbits
.balign 8
__s141:
	.quad 28
	.long 0
	.long -1
	.quad 28
	.ascii "      VALUE \"ProductName\", \""
	.byte 0
.section .rodata.__s142,"a",@progbits
.balign 8
__s142:
	.quad 31
	.long 0
	.long -1
	.quad 31
	.ascii "      VALUE \"ProductVersion\", \""
	.byte 0
.section .rodata.__s143,"a",@progbits
.balign 8
__s143:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "    END"
	.byte 0
.section .rodata.__s144,"a",@progbits
.balign 8
__s144:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "  END"
	.byte 0
.section .rodata.__s145,"a",@progbits
.balign 8
__s145:
	.quad 21
	.long 0
	.long -1
	.quad 21
	.ascii "  BLOCK \"VarFileInfo\""
	.byte 0
.section .rodata.__s146,"a",@progbits
.balign 8
__s146:
	.quad 37
	.long 0
	.long -1
	.quad 37
	.ascii "    VALUE \"Translation\", 0x0409, 1200"
	.byte 0
.section .rodata.__s147,"a",@progbits
.balign 8
__s147:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "END"
	.byte 0
.section .rodata.__s148,"a",@progbits
.balign 8
__s148:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "auto_version.rc"
	.byte 0
.section .rodata.__s149,"a",@progbits
.balign 8
__s149:
	.quad 16
	.long 0
	.long -1
	.quad 16
	.ascii "auto_version.res"
	.byte 0
.section .rodata.__s150,"a",@progbits
.balign 8
__s150:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "rc_"
	.byte 0
.section .rodata.__s151,"a",@progbits
.balign 8
__s151:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "_"
	.byte 0
.section .rodata.__s152,"a",@progbits
.balign 8
__s152:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "frm2pas.exe"
	.byte 0
.section .rodata.__s153,"a",@progbits
.balign 8
__s153:
	.quad 16
	.long 0
	.long -1
	.quad 16
	.ascii "0123456789abcdef"
	.byte 0
.section .rodata.__s154,"a",@progbits
.balign 8
__s154:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii "|"
	.byte 0
.section .rodata.__s155,"a",@progbits
.balign 8
__s155:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "D:"
	.byte 0
.section .rodata.__s156,"a",@progbits
.balign 8
__s156:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "L:"
	.byte 0
.section .rodata.__s157,"a",@progbits
.balign 8
__s157:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "U:"
	.byte 0
.section .rodata.__s158,"a",@progbits
.balign 8
__s158:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "RC:"
	.byte 0
.section .rodata.__s159,"a",@progbits
.balign 8
__s159:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "RES:"
	.byte 0
.section .rodata.__s160,"a",@progbits
.balign 8
__s160:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "FRM:"
	.byte 0
.section .rodata.__s161,"a",@progbits
.balign 8
__s161:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "PO:"
	.byte 0
.section .rodata.__s162,"a",@progbits
.balign 8
__s162:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "PD:"
	.byte 0
.section .rodata.__s163,"a",@progbits
.balign 8
__s163:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "PL:"
	.byte 0
.section .rodata.__s164,"a",@progbits
.balign 8
__s164:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "PPRE:"
	.byte 0
.section .rodata.__s165,"a",@progbits
.balign 8
__s165:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "PPOST:"
	.byte 0
.section .rodata.__s166,"a",@progbits
.balign 8
__s166:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "..\\lib-debug"
	.byte 0
.section .rodata.__s167,"a",@progbits
.balign 8
__s167:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "\\librtl.a"
	.byte 0
.section .rodata.__s168,"a",@progbits
.balign 8
__s168:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "--rtl-lib"
	.byte 0
.section .rodata.__s169,"a",@progbits
.balign 8
__s169:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "\\*.a"
	.byte 0
.section .rodata.__s170,"a",@progbits
.balign 8
__s170:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii "librtl_start.a"
	.byte 0
.section .rodata.__s171,"a",@progbits
.balign 8
__s171:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "librtl_start_min.a"
	.byte 0
.section .rodata.__s172,"a",@progbits
.balign 8
__s172:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "--lib"
	.byte 0
.section .rodata.__s173,"a",@progbits
.balign 8
__s173:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "pascal.exe"
	.byte 0
.section .rodata.__s174,"a",@progbits
.balign 8
__s174:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "strict"
	.byte 0
.section .rodata.__s175,"a",@progbits
.balign 8
__s175:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "--lint-strict"
	.byte 0
.section .rodata.__s176,"a",@progbits
.balign 8
__s176:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "--lint"
	.byte 0
.section .rodata.__s177,"a",@progbits
.balign 8
__s177:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "--lint-out"
	.byte 0
.section .rodata.__s178,"a",@progbits
.balign 8
__s178:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii "--lint-disable"
	.byte 0
.section .rodata.__s179,"a",@progbits
.balign 8
__s179:
	.quad 16
	.long 0
	.long -1
	.quad 16
	.ascii "--lint-max-lines"
	.byte 0
.section .rodata.__s180,"a",@progbits
.balign 8
__s180:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "--unit-path"
	.byte 0
.section .rodata.__s181,"a",@progbits
.balign 8
__s181:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "-d"
	.byte 0
.section .rodata.__s182,"a",@progbits
.balign 8
__s182:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "--source"
	.byte 0
.section .rodata.__s183,"a",@progbits
.balign 8
__s183:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "[pbuild] Linting "
	.byte 0
.section .rodata.__s184,"a",@progbits
.balign 8
__s184:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii " -> "
	.byte 0
.section .rodata.__s185,"a",@progbits
.balign 8
__s185:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "-O0"
	.byte 0
.section .rodata.__s186,"a",@progbits
.balign 8
__s186:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "--debug"
	.byte 0
.section .rodata.__s187,"a",@progbits
.balign 8
__s187:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "--debug-opdf"
	.byte 0
.section .rodata.__s188,"a",@progbits
.balign 8
__s188:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "DEBUG"
	.byte 0
.section .rodata.__s189,"a",@progbits
.balign 8
__s189:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "fast"
	.byte 0
.section .rodata.__s190,"a",@progbits
.balign 8
__s190:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "speed"
	.byte 0
.section .rodata.__s191,"a",@progbits
.balign 8
__s191:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "perf"
	.byte 0
.section .rodata.__s192,"a",@progbits
.balign 8
__s192:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "-O3"
	.byte 0
.section .rodata.__s193,"a",@progbits
.balign 8
__s193:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "RELEASE"
	.byte 0
.section .rodata.__s194,"a",@progbits
.balign 8
__s194:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "release"
	.byte 0
.section .rodata.__s195,"a",@progbits
.balign 8
__s195:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "-O2"
	.byte 0
.section .rodata.__s196,"a",@progbits
.balign 8
__s196:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "tiny"
	.byte 0
.section .rodata.__s197,"a",@progbits
.balign 8
__s197:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "minsize"
	.byte 0
.section .rodata.__s198,"a",@progbits
.balign 8
__s198:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "-Oz"
	.byte 0
.section .rodata.__s199,"a",@progbits
.balign 8
__s199:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "minimal"
	.byte 0
.section .rodata.__s200,"a",@progbits
.balign 8
__s200:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "-Os"
	.byte 0
.section .rodata.__s201,"a",@progbits
.balign 8
__s201:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "none"
	.byte 0
.section .rodata.__s202,"a",@progbits
.balign 8
__s202:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "o0"
	.byte 0
.section .rodata.__s203,"a",@progbits
.balign 8
__s203:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "o1"
	.byte 0
.section .rodata.__s204,"a",@progbits
.balign 8
__s204:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "-O1"
	.byte 0
.section .rodata.__s205,"a",@progbits
.balign 8
__s205:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "o2"
	.byte 0
.section .rodata.__s206,"a",@progbits
.balign 8
__s206:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "o3"
	.byte 0
.section .rodata.__s207,"a",@progbits
.balign 8
__s207:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "oz"
	.byte 0
.section .rodata.__s208,"a",@progbits
.balign 8
__s208:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "os"
	.byte 0
.section .rodata.__s209,"a",@progbits
.balign 8
__s209:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "_dbg"
	.byte 0
.section .rodata.__s210,"a",@progbits
.balign 8
__s210:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "on"
	.byte 0
.section .rodata.__s211,"a",@progbits
.balign 8
__s211:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii ".pbuild-cache\\"
	.byte 0
.section .rodata.__s212,"a",@progbits
.balign 8
__s212:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "\\build.stamp"
	.byte 0
.section .rodata.__s213,"a",@progbits
.balign 8
__s213:
	.quad 21
	.long 0
	.long -1
	.quad 21
	.ascii "[pbuild] Up-to-date: "
	.byte 0
.section .rodata.__s214,"a",@progbits
.balign 8
__s214:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "--gui"
	.byte 0
.section .rodata.__s215,"a",@progbits
.balign 8
__s215:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "--shared"
	.byte 0
.section .rodata.__s216,"a",@progbits
.balign 8
__s216:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "--res"
	.byte 0
.section .rodata.__s217,"a",@progbits
.balign 8
__s217:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "--rc"
	.byte 0
.section .rodata.__s218,"a",@progbits
.balign 8
__s218:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "--frm"
	.byte 0
.section .rodata.__s219,"a",@progbits
.balign 8
__s219:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "--icon"
	.byte 0
.section .rodata.__s220,"a",@progbits
.balign 8
__s220:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "--manifest"
	.byte 0
.section .rodata.__s221,"a",@progbits
.balign 8
__s221:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "--unit-cache"
	.byte 0
.section .rodata.__s222,"a",@progbits
.balign 8
__s222:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "--emit-lib"
	.byte 0
.section .rodata.__s223,"a",@progbits
.balign 8
__s223:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "--output"
	.byte 0
.section .rodata.__s224,"a",@progbits
.balign 8
__s224:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "[pbuild] Building "
	.byte 0
.section .rodata.__s225,"a",@progbits
.balign 8
__s225:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii " ("
	.byte 0
.section .rodata.__s226,"a",@progbits
.balign 8
__s226:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii ") -> "
	.byte 0
.section .rodata.__s227,"a",@progbits
.balign 8
__s227:
	.quad 43
	.long 0
	.long -1
	.quad 43
	.ascii "pbuild error: dependency cycle detected at "
	.byte 0
.section .rodata.__s228,"a",@progbits
.balign 8
__s228:
	.quad 21
	.long 0
	.long -1
	.quad 21
	.ascii "[pbuild] Copied DLL: "
	.byte 0
.section .rodata.__s229,"a",@progbits
.balign 8
__s229:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii " ["
	.byte 0
.section .rodata.__s230,"a",@progbits
.balign 8
__s230:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "] -> "
	.byte 0
.section .rodata.__s231,"a",@progbits
.balign 8
__s231:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "  (already listed)"
	.byte 0
.section .rodata.__s232,"a",@progbits
.balign 8
__s232:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "  +-- "
	.byte 0
.section .rodata.__s233,"a",@progbits
.balign 8
__s233:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "[pbuild] Removed "
	.byte 0
.section .rodata.__s234,"a",@progbits
.balign 8
__s234:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "dbg"
	.byte 0
.section .rodata.__s235,"a",@progbits
.balign 8
__s235:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii ".opdf"
	.byte 0
.section .rodata.__s236,"a",@progbits
.balign 8
__s236:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "MyGuiApp"
	.byte 0
.section .rodata.__s237,"a",@progbits
.balign 8
__s237:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "pbuild.exe"
	.byte 0
.section .rodata.__s238,"a",@progbits
.balign 8
__s238:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "\\project.ini"
	.byte 0
.section .rodata.__s239,"a",@progbits
.balign 8
__s239:
	.quad 41
	.long 0
	.long -1
	.quad 41
	.ascii "# Object Pascal GUI Project (Windows x64)"
	.byte 0
.section .rodata.__s240,"a",@progbits
.balign 8
__s240:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "[project]"
	.byte 0
.section .rodata.__s241,"a",@progbits
.balign 8
__s241:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "name="
	.byte 0
.section .rodata.__s242,"a",@progbits
.balign 8
__s242:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "main=main.pas"
	.byte 0
.section .rodata.__s243,"a",@progbits
.balign 8
__s243:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "output=bin\\"
	.byte 0
.section .rodata.__s244,"a",@progbits
.balign 8
__s244:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "type=gui"
	.byte 0
.section .rodata.__s245,"a",@progbits
.balign 8
__s245:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "mode=minimal"
	.byte 0
.section .rodata.__s246,"a",@progbits
.balign 8
__s246:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "form=main.frm"
	.byte 0
.section .rodata.__s247,"a",@progbits
.balign 8
__s247:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "rc=app.rc"
	.byte 0
.section .rodata.__s248,"a",@progbits
.balign 8
__s248:
	.quad 16
	.long 0
	.long -1
	.quad 16
	.ascii "test-args=--test"
	.byte 0
.section .rodata.__s249,"a",@progbits
.balign 8
__s249:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "[metadata]"
	.byte 0
.section .rodata.__s250,"a",@progbits
.balign 8
__s250:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "version=1.0.0.0"
	.byte 0
.section .rodata.__s251,"a",@progbits
.balign 8
__s251:
	.quad 26
	.long 0
	.long -1
	.quad 26
	.ascii "author=T\303\241c gi\341\272\243 d\341\273\261 \303\241n"
	.byte 0
.section .rodata.__s252,"a",@progbits
.balign 8
__s252:
	.quad 29
	.long 0
	.long -1
	.quad 29
	.ascii "description=\341\273\250ng d\341\273\245ng GUI "
	.byte 0
.section .rodata.__s253,"a",@progbits
.balign 8
__s253:
	.quad 33
	.long 0
	.long -1
	.quad 33
	.ascii " vi\341\272\277t b\341\272\261ng Pascal Windows x64"
	.byte 0
.section .rodata.__s254,"a",@progbits
.balign 8
__s254:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "[fmt]"
	.byte 0
.section .rodata.__s255,"a",@progbits
.balign 8
__s255:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "mode=off"
	.byte 0
.section .rodata.__s256,"a",@progbits
.balign 8
__s256:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "[lint]"
	.byte 0
.section .rodata.__s257,"a",@progbits
.balign 8
__s257:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "mode=on"
	.byte 0
.section .rodata.__s258,"a",@progbits
.balign 8
__s258:
	.quad 16
	.long 0
	.long -1
	.quad 16
	.ascii "disable=LINT-004"
	.byte 0
.section .rodata.__s259,"a",@progbits
.balign 8
__s259:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "[profile.debug]"
	.byte 0
.section .rodata.__s260,"a",@progbits
.balign 8
__s260:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "define=VERBOSE_LOG"
	.byte 0
.section .rodata.__s261,"a",@progbits
.balign 8
__s261:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "[profile.release]"
	.byte 0
.section .rodata.__s262,"a",@progbits
.balign 8
__s262:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "define=PROD_BUILD"
	.byte 0
.section .rodata.__s263,"a",@progbits
.balign 8
__s263:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "\\main.frm"
	.byte 0
.section .rodata.__s264,"a",@progbits
.balign 8
__s264:
	.quad 26
	.long 0
	.long -1
	.quad 26
	.ascii "object MainForm: TMainForm"
	.byte 0
.section .rodata.__s265,"a",@progbits
.balign 8
__s265:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "  Caption = '"
	.byte 0
.section .rodata.__s266,"a",@progbits
.balign 8
__s266:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "  Width = 440"
	.byte 0
.section .rodata.__s267,"a",@progbits
.balign 8
__s267:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii "  Height = 260"
	.byte 0
.section .rodata.__s268,"a",@progbits
.balign 8
__s268:
	.quad 24
	.long 0
	.long -1
	.quad 24
	.ascii "  object LblInfo: TLabel"
	.byte 0
.section .rodata.__s269,"a",@progbits
.balign 8
__s269:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "    Left = 20"
	.byte 0
.section .rodata.__s270,"a",@progbits
.balign 8
__s270:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "    Top = 20"
	.byte 0
.section .rodata.__s271,"a",@progbits
.balign 8
__s271:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "    Width = 380"
	.byte 0
.section .rodata.__s272,"a",@progbits
.balign 8
__s272:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "    Height = 24"
	.byte 0
.section .rodata.__s273,"a",@progbits
.balign 8
__s273:
	.quad 62
	.long 0
	.long -1
	.quad 62
	.ascii "    Caption = 'Xin ch\303\240o t\341\273\253 \341\273\251ng d\341\273\245ng GUI Object Pascal!'"
	.byte 0
.section .rodata.__s274,"a",@progbits
.balign 8
__s274:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "  end"
	.byte 0
.section .rodata.__s275,"a",@progbits
.balign 8
__s275:
	.quad 26
	.long 0
	.long -1
	.quad 26
	.ascii "  object BtnHello: TButton"
	.byte 0
.section .rodata.__s276,"a",@progbits
.balign 8
__s276:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "    Top = 62"
	.byte 0
.section .rodata.__s277,"a",@progbits
.balign 8
__s277:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "    Width = 148"
	.byte 0
.section .rodata.__s278,"a",@progbits
.balign 8
__s278:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "    Height = 32"
	.byte 0
.section .rodata.__s279,"a",@progbits
.balign 8
__s279:
	.quad 27
	.long 0
	.long -1
	.quad 27
	.ascii "    Caption = 'B\341\272\245m th\341\273\255'"
	.byte 0
.section .rodata.__s280,"a",@progbits
.balign 8
__s280:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "    Default = True"
	.byte 0
.section .rodata.__s281,"a",@progbits
.balign 8
__s281:
	.quad 27
	.long 0
	.long -1
	.quad 27
	.ascii "    OnClick = BtnHelloClick"
	.byte 0
.section .rodata.__s282,"a",@progbits
.balign 8
__s282:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "end"
	.byte 0
.section .rodata.__s283,"a",@progbits
.balign 8
__s283:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "\\app.rc"
	.byte 0
.section .rodata.__s284,"a",@progbits
.balign 8
__s284:
	.quad 19
	.long 0
	.long -1
	.quad 19
	.ascii "FILEVERSION 1,0,0,0"
	.byte 0
.section .rodata.__s285,"a",@progbits
.balign 8
__s285:
	.quad 22
	.long 0
	.long -1
	.quad 22
	.ascii "PRODUCTVERSION 1,0,0,0"
	.byte 0
.section .rodata.__s286,"a",@progbits
.balign 8
__s286:
	.quad 52
	.long 0
	.long -1
	.quad 52
	.ascii "      VALUE \"CompanyName\", \"Nguy\341\273\205n \304\220\341\273\251c Th\341\273\213nh\""
	.byte 0
.section .rodata.__s287,"a",@progbits
.balign 8
__s287:
	.quad 36
	.long 0
	.long -1
	.quad 36
	.ascii "      VALUE \"FileVersion\", \"1.0.0.0\""
	.byte 0
.section .rodata.__s288,"a",@progbits
.balign 8
__s288:
	.quad 39
	.long 0
	.long -1
	.quad 39
	.ascii "      VALUE \"ProductVersion\", \"1.0.0.0\""
	.byte 0
.section .rodata.__s289,"a",@progbits
.balign 8
__s289:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "\\main.pas"
	.byte 0
.section .rodata.__s290,"a",@progbits
.balign 8
__s290:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "program "
	.byte 0
.section .rodata.__s291,"a",@progbits
.balign 8
__s291:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii "{$APPTYPE GUI}"
	.byte 0
.section .rodata.__s292,"a",@progbits
.balign 8
__s292:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "{$R main.frm}"
	.byte 0
.section .rodata.__s293,"a",@progbits
.balign 8
__s293:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "{$R app.rc}"
	.byte 0
.section .rodata.__s294,"a",@progbits
.balign 8
__s294:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "uses"
	.byte 0
.section .rodata.__s295,"a",@progbits
.balign 8
__s295:
	.quad 73
	.long 0
	.long -1
	.quad 73
	.ascii "  gui.win32, gui.classes, gui.controls, gui.stdctrls, gui.forms, main_ui;"
	.byte 0
.section .rodata.__s296,"a",@progbits
.balign 8
__s296:
	.quad 33
	.long 0
	.long -1
	.quad 33
	.ascii "  TAppForm = class(TMainFormBase)"
	.byte 0
.section .rodata.__s297,"a",@progbits
.balign 8
__s297:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "  private"
	.byte 0
.section .rodata.__s298,"a",@progbits
.balign 8
__s298:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "    FCount: Int32;"
	.byte 0
.section .rodata.__s299,"a",@progbits
.balign 8
__s299:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "  public"
	.byte 0
.section .rodata.__s300,"a",@progbits
.balign 8
__s300:
	.quad 55
	.long 0
	.long -1
	.quad 55
	.ascii "    procedure BtnHelloClick(Sender: TObject); override;"
	.byte 0
.section .rodata.__s301,"a",@progbits
.balign 8
__s301:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "  end;"
	.byte 0
.section .rodata.__s302,"a",@progbits
.balign 8
__s302:
	.quad 50
	.long 0
	.long -1
	.quad 50
	.ascii "procedure TAppForm.BtnHelloClick(Sender: TObject);"
	.byte 0
.section .rodata.__s303,"a",@progbits
.balign 8
__s303:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "begin"
	.byte 0
.section .rodata.__s304,"a",@progbits
.balign 8
__s304:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii "  Inc(FCount);"
	.byte 0
.section .rodata.__s305,"a",@progbits
.balign 8
__s305:
	.quad 70
	.long 0
	.long -1
	.quad 70
	.ascii "  LblInfo.Caption := '\304\220\303\243 b\341\272\245m ' + IntToStrTiny(FCount) + ' l\341\272\247n!';"
	.byte 0
.section .rodata.__s306,"a",@progbits
.balign 8
__s306:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "end;"
	.byte 0
.section .rodata.__s307,"a",@progbits
.balign 8
__s307:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "var"
	.byte 0
.section .rodata.__s308,"a",@progbits
.balign 8
__s308:
	.quad 21
	.long 0
	.long -1
	.quad 21
	.ascii "  MainForm: TAppForm;"
	.byte 0
.section .rodata.__s309,"a",@progbits
.balign 8
__s309:
	.quad 27
	.long 0
	.long -1
	.quad 27
	.ascii "  Application.Initialize();"
	.byte 0
.section .rodata.__s310,"a",@progbits
.balign 8
__s310:
	.quad 35
	.long 0
	.long -1
	.quad 35
	.ascii "  MainForm := TAppForm.Create(nil);"
	.byte 0
.section .rodata.__s311,"a",@progbits
.balign 8
__s311:
	.quad 35
	.long 0
	.long -1
	.quad 35
	.ascii "  Application.MainForm := MainForm;"
	.byte 0
.section .rodata.__s312,"a",@progbits
.balign 8
__s312:
	.quad 33
	.long 0
	.long -1
	.quad 33
	.ascii "  if CmdLineHasArg('--test') then"
	.byte 0
.section .rodata.__s313,"a",@progbits
.balign 8
__s313:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "  begin"
	.byte 0
.section .rodata.__s314,"a",@progbits
.balign 8
__s314:
	.quad 46
	.long 0
	.long -1
	.quad 46
	.ascii "    MainForm.BtnHelloClick(MainForm.BtnHello);"
	.byte 0
.section .rodata.__s315,"a",@progbits
.balign 8
__s315:
	.quad 32
	.long 0
	.long -1
	.quad 32
	.ascii "    Application.MainForm := nil;"
	.byte 0
.section .rodata.__s316,"a",@progbits
.balign 8
__s316:
	.quad 20
	.long 0
	.long -1
	.quad 20
	.ascii "    MainForm := nil;"
	.byte 0
.section .rodata.__s317,"a",@progbits
.balign 8
__s317:
	.quad 23
	.long 0
	.long -1
	.quad 23
	.ascii "    Application := nil;"
	.byte 0
.section .rodata.__s318,"a",@progbits
.balign 8
__s318:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "    Screen := nil;"
	.byte 0
.section .rodata.__s319,"a",@progbits
.balign 8
__s319:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "  else"
	.byte 0
.section .rodata.__s320,"a",@progbits
.balign 8
__s320:
	.quad 20
	.long 0
	.long -1
	.quad 20
	.ascii "    MainForm.Show();"
	.byte 0
.section .rodata.__s321,"a",@progbits
.balign 8
__s321:
	.quad 22
	.long 0
	.long -1
	.quad 22
	.ascii "    Application.Run();"
	.byte 0
.section .rodata.__s322,"a",@progbits
.balign 8
__s322:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "end."
	.byte 0
.section .rodata.__s323,"a",@progbits
.balign 8
__s323:
	.quad 10
	.long 0
	.long -1
	.quad 10
	.ascii "\\build.bat"
	.byte 0
.section .rodata.__s324,"a",@progbits
.balign 8
__s324:
	.quad 26
	.long 0
	.long -1
	.quad 26
	.ascii "\" build \"%~dp0project.ini\""
	.byte 0
.section .rodata.__s325,"a",@progbits
.balign 8
__s325:
	.quad 20
	.long 0
	.long -1
	.quad 20
	.ascii "exit /b %errorlevel%"
	.byte 0
.section .rodata.__s326,"a",@progbits
.balign 8
__s326:
	.quad 41
	.long 0
	.long -1
	.quad 41
	.ascii "[pbuild] Created GUI project template in "
	.byte 0
.section .rodata.__s327,"a",@progbits
.balign 8
__s327:
	.quad 29
	.long 0
	.long -1
	.quad 29
	.ascii "Huong dan nhanh (Quickstart):"
	.byte 0
.section .rodata.__s328,"a",@progbits
.balign 8
__s328:
	.quad 42
	.long 0
	.long -1
	.quad 42
	.ascii "  1) Bien dich nhanh      : pbuild build \""
	.byte 0
.section .rodata.__s329,"a",@progbits
.balign 8
__s329:
	.quad 49
	.long 0
	.long -1
	.quad 49
	.ascii "  2) Chay & test (--debug): pbuild test --debug \""
	.byte 0
.section .rodata.__s330,"a",@progbits
.balign 8
__s330:
	.quad 40
	.long 0
	.long -1
	.quad 40
	.ascii "  3) Kiem tra style/lint  : pbuild fmt \""
	.byte 0
.section .rodata.__s331,"a",@progbits
.balign 8
__s331:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "\" && pbuild lint \""
	.byte 0
.section .rodata.__s332,"a",@progbits
.balign 8
__s332:
	.quad 40
	.long 0
	.long -1
	.quad 40
	.ascii "  4) Chinh sua project.ini: pbuild gui \""
	.byte 0
.section .rodata.__s333,"a",@progbits
.balign 8
__s333:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "\\project.ini\""
	.byte 0
.section .rodata.__s334,"a",@progbits
.balign 8
__s334:
	.quad 40
	.long 0
	.long -1
	.quad 40
	.ascii "  5) Xem huong dan day du : pbuild guide"
	.byte 0
.section .rodata.__s335,"a",@progbits
.balign 8
__s335:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "MyConsoleApp"
	.byte 0
.section .rodata.__s336,"a",@progbits
.balign 8
__s336:
	.quad 45
	.long 0
	.long -1
	.quad 45
	.ascii "# Object Pascal Console Project (Windows x64)"
	.byte 0
.section .rodata.__s337,"a",@progbits
.balign 8
__s337:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "type=console"
	.byte 0
.section .rodata.__s338,"a",@progbits
.balign 8
__s338:
	.quad 33
	.long 0
	.long -1
	.quad 33
	.ascii "description=\341\273\250ng d\341\273\245ng Console "
	.byte 0
.section .rodata.__s339,"a",@progbits
.balign 8
__s339:
	.quad 19
	.long 0
	.long -1
	.quad 19
	.ascii " tr\303\252n Blaise Win64"
	.byte 0
.section .rodata.__s340,"a",@progbits
.balign 8
__s340:
	.quad 18
	.long 0
	.long -1
	.quad 18
	.ascii "{$APPTYPE CONSOLE}"
	.byte 0
.section .rodata.__s341,"a",@progbits
.balign 8
__s341:
	.quad 22
	.long 0
	.long -1
	.quad 22
	.ascii "  WriteLn('Hello from "
	.byte 0
.section .rodata.__s342,"a",@progbits
.balign 8
__s342:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "!');"
	.byte 0
.section .rodata.__s343,"a",@progbits
.balign 8
__s343:
	.quad 45
	.long 0
	.long -1
	.quad 45
	.ascii "[pbuild] Created console project template in "
	.byte 0
.section .rodata.__s344,"a",@progbits
.balign 8
__s344:
	.quad 40
	.long 0
	.long -1
	.quad 40
	.ascii "  1) Bien dich          : pbuild build \""
	.byte 0
.section .rodata.__s345,"a",@progbits
.balign 8
__s345:
	.quad 38
	.long 0
	.long -1
	.quad 38
	.ascii "  2) Chay ung dung      : pbuild run \""
	.byte 0
.section .rodata.__s346,"a",@progbits
.balign 8
__s346:
	.quad 40
	.long 0
	.long -1
	.quad 40
	.ascii "  3) Debug voi lib-debug: pbuild debug \""
	.byte 0
.section .rodata.__s347,"a",@progbits
.balign 8
__s347:
	.quad 38
	.long 0
	.long -1
	.quad 38
	.ascii "  4) Chuan hoa & lint   : pbuild fmt \""
	.byte 0
.section .rodata.__s348,"a",@progbits
.balign 8
__s348:
	.quad 38
	.long 0
	.long -1
	.quad 38
	.ascii "  5) Huong dan chi tiet : pbuild guide"
	.byte 0
.section .rodata.__s349,"a",@progbits
.balign 8
__s349:
	.quad 73
	.long 0
	.long -1
	.quad 73
	.ascii "========================================================================="
	.byte 0
.section .rodata.__s350,"a",@progbits
.balign 8
__s350:
	.quad 67
	.long 0
	.long -1
	.quad 67
	.ascii "  HUONG DAN TAO & QUAN LY DU AN VOI pbuild (Blaise Windows x64 SDK)"
	.byte 0
.section .rodata.__s351,"a",@progbits
.balign 8
__s351:
	.quad 21
	.long 0
	.long -1
	.quad 21
	.ascii "1. Tao du an mau moi:"
	.byte 0
.section .rodata.__s352,"a",@progbits
.balign 8
__s352:
	.quad 54
	.long 0
	.long -1
	.quad 54
	.ascii "   - Ung dung Console : pbuild init-console DuAnCuaToi"
	.byte 0
.section .rodata.__s353,"a",@progbits
.balign 8
__s353:
	.quad 68
	.long 0
	.long -1
	.quad 68
	.ascii "   - Ung dung GUI     : pbuild init-gui DuAnGui  (co san .frm + .rc)"
	.byte 0
.section .rodata.__s354,"a",@progbits
.balign 8
__s354:
	.quad 87
	.long 0
	.long -1
	.quad 87
	.ascii "2. Cau truc file project.ini chuan (ho tro dau cach sau dau \"=\", v.d. author=Nguyen A):"
	.byte 0
.section .rodata.__s355,"a",@progbits
.balign 8
__s355:
	.quad 94
	.long 0
	.long -1
	.quad 94
	.ascii "   [project]    name, main, output, debug-output, debug-script, type (gui|console|dll|lib|obj)"
	.byte 0
.section .rodata.__s356,"a",@progbits
.balign 8
__s356:
	.quad 107
	.long 0
	.long -1
	.quad 107
	.ascii "                mode (debug|release|fast|minimal|tiny), modes=minimal;debug, test-mode, run-args, test-args"
	.byte 0
.section .rodata.__s357,"a",@progbits
.balign 8
__s357:
	.quad 108
	.long 0
	.long -1
	.quad 108
	.ascii "                form=main.frm; sub.frm | rc=app.rc | res=... | icon=... | unit-path=... | lib=... | deps=..."
	.byte 0
.section .rodata.__s358,"a",@progbits
.balign 8
__s358:
	.quad 106
	.long 0
	.long -1
	.quad 106
	.ascii "   [metadata]   version=1.0.0.0 | author=... | company=... | description=... | copyright=... | license=..."
	.byte 0
.section .rodata.__s359,"a",@progbits
.balign 8
__s359:
	.quad 100
	.long 0
	.long -1
	.quad 100
	.ascii "                (pbuild tu dong sinh VERSIONINFO resource tu [metadata] va cache tai .pbuild-cache\\)"
	.byte 0
.section .rodata.__s360,"a",@progbits
.balign 8
__s360:
	.quad 50
	.long 0
	.long -1
	.quad 50
	.ascii "   [fmt]        mode=off|check|fix | long-line=120"
	.byte 0
.section .rodata.__s361,"a",@progbits
.balign 8
__s361:
	.quad 86
	.long 0
	.long -1
	.quad 86
	.ascii "   [lint]       mode=off|on|strict | out=report.txt | disable=LINT-004 | max-lines=180"
	.byte 0
.section .rodata.__s362,"a",@progbits
.balign 8
__s362:
	.quad 79
	.long 0
	.long -1
	.quad 79
	.ascii "   [hooks]      pre-build=... | post-build=... | copy-assets=assets\\;config.ini"
	.byte 0
.section .rodata.__s363,"a",@progbits
.balign 8
__s363:
	.quad 93
	.long 0
	.long -1
	.quad 93
	.ascii "                (bien hook: ${BIN_DIR}, ${OUTPUT}, ${OUT_DIR}, ${BASE_DIR}, ${MODE}, ${NAME})"
	.byte 0
.section .rodata.__s364,"a",@progbits
.balign 8
__s364:
	.quad 98
	.long 0
	.long -1
	.quad 98
	.ascii "   [profile.<mode>]  Ghi de output, optimize, define, lib, lint, pre-build, post-build theo che do"
	.byte 0
.section .rodata.__s365,"a",@progbits
.balign 8
__s365:
	.quad 48
	.long 0
	.long -1
	.quad 48
	.ascii "3. Quy trinh build / debug / kiem tra hang ngay:"
	.byte 0
.section .rodata.__s366,"a",@progbits
.balign 8
__s366:
	.quad 90
	.long 0
	.long -1
	.quad 90
	.ascii "   - Build tang toc (incremental cache .rc/.res/.frm/.o + hash build.stamp):  pbuild build"
	.byte 0
.section .rodata.__s367,"a",@progbits
.balign 8
__s367:
	.quad 118
	.long 0
	.long -1
	.quad 118
	.ascii "   - Debug sau vao SDK/RTL (xuat ra *_dbg.exe hoac debug-output=):            pbuild debug  hoac  pbuild build --debug"
	.byte 0
.section .rodata.__s368,"a",@progbits
.balign 8
__s368:
	.quad 114
	.long 0
	.long -1
	.quad 114
	.ascii "   - Format ma nguon theo CODING_STYLE:                                      pbuild fmt  (hoac pbuild fmt --check)"
	.byte 0
.section .rodata.__s369,"a",@progbits
.balign 8
__s369:
	.quad 117
	.long 0
	.long -1
	.quad 117
	.ascii "   - Kiem tra AST/semantic LINT-001..015:                                    pbuild lint --strict --lint-out=lint.txt"
	.byte 0
.section .rodata.__s370,"a",@progbits
.balign 8
__s370:
	.quad 133
	.long 0
	.long -1
	.quad 133
	.ascii "   - Tra cuu nguyen nhan loi & code mau:                                     pbuild explain <MA_LOI>  (v.d. LINT-006, EDatabaseError)"
	.byte 0
.section .rodata.__s371,"a",@progbits
.balign 8
__s371:
	.quad 87
	.long 0
	.long -1
	.quad 87
	.ascii "   - Mo giao dien cau hinh truc quan trong pascal_ide:                       pbuild gui"
	.byte 0
.section .rodata.__s372,"a",@progbits
.balign 8
__s372:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "pbuild "
	.byte 0
.section .rodata.__s373,"a",@progbits
.balign 8
__s373:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "2.2.0"
	.byte 0
.section .rodata.__s374,"a",@progbits
.balign 8
__s374:
	.quad 46
	.long 0
	.long -1
	.quad 46
	.ascii " - Object Pascal Project Builder (Windows x64)"
	.byte 0
.section .rodata.__s375,"a",@progbits
.balign 8
__s375:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "Author: "
	.byte 0
.section .rodata.__s376,"a",@progbits
.balign 8
__s376:
	.quad 53
	.long 0
	.long -1
	.quad 53
	.ascii "Nguy\341\273\205n \304\220\341\273\251c Th\341\273\213nh (dr.nguyenducthinh@gmail.com)"
	.byte 0
.section .rodata.__s377,"a",@progbits
.balign 8
__s377:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "Usage:"
	.byte 0
.section .rodata.__s378,"a",@progbits
.balign 8
__s378:
	.quad 78
	.long 0
	.long -1
	.quad 78
	.ascii "  pbuild build   [mode] [--force] [dir|ini]  Incremental build + resolve deps="
	.byte 0
.section .rodata.__s379,"a",@progbits
.balign 8
__s379:
	.quad 64
	.long 0
	.long -1
	.quad 64
	.ascii "  pbuild rebuild [mode] [dir|ini]            Force clean rebuild"
	.byte 0
.section .rodata.__s380,"a",@progbits
.balign 8
__s380:
	.quad 76
	.long 0
	.long -1
	.quad 76
	.ascii "  pbuild run     [mode] [dir|ini]            Build and run output executable"
	.byte 0
.section .rodata.__s381,"a",@progbits
.balign 8
__s381:
	.quad 74
	.long 0
	.long -1
	.quad 74
	.ascii "  pbuild test    [mode] [dir|ini]            Build and run with test-args="
	.byte 0
.section .rodata.__s382,"a",@progbits
.balign 8
__s382:
	.quad 104
	.long 0
	.long -1
	.quad 104
	.ascii "  pbuild debug   [dir|ini]                   Build -O0 --debug --debug-opdf (uses lib-debug\\ if present)"
	.byte 0
.section .rodata.__s383,"a",@progbits
.balign 8
__s383:
	.quad 73
	.long 0
	.long -1
	.quad 73
	.ascii "  pbuild graph   [dir|ini]                   Print project dependency DAG"
	.byte 0
.section .rodata.__s384,"a",@progbits
.balign 8
__s384:
	.quad 89
	.long 0
	.long -1
	.quad 89
	.ascii "  pbuild fmt     [--check] [dir|ini]         Format/check project Pascal files via pasfmt"
	.byte 0
.section .rodata.__s385,"a",@progbits
.balign 8
__s385:
	.quad 98
	.long 0
	.long -1
	.quad 98
	.ascii "  pbuild lint    [--strict] [--lint-out=f] [dir|ini]  Run AST style linter (pascal --check --lint)"
	.byte 0
.section .rodata.__s386,"a",@progbits
.balign 8
__s386:
	.quad 76
	.long 0
	.long -1
	.quad 76
	.ascii "  pbuild clean   [--all] [dir|ini]           Remove outputs, cache, *_ui.pas"
	.byte 0
.section .rodata.__s387,"a",@progbits
.balign 8
__s387:
	.quad 89
	.long 0
	.long -1
	.quad 89
	.ascii "  pbuild inspect [libinfo args...]           Inspect .a / .o declarations via libinfo.exe"
	.byte 0
.section .rodata.__s388,"a",@progbits
.balign 8
__s388:
	.quad 98
	.long 0
	.long -1
	.quad 98
	.ascii "  pbuild explain [code|keyword|all]          Explain errors/lint rules with fix examples (libinfo)"
	.byte 0
.section .rodata.__s389,"a",@progbits
.balign 8
__s389:
	.quad 87
	.long 0
	.long -1
	.quad 87
	.ascii "  pbuild docs    [--html [dir] | libinfo]    Export SDK Markdown/Text/Javadoc HTML docs"
	.byte 0
.section .rodata.__s390,"a",@progbits
.balign 8
__s390:
	.quad 92
	.long 0
	.long -1
	.quad 92
	.ascii "  pbuild gui     [dir|project.ini]           Open visual Project Options dialog (pascal_ide)"
	.byte 0
.section .rodata.__s391,"a",@progbits
.balign 8
__s391:
	.quad 105
	.long 0
	.long -1
	.quad 105
	.ascii "  pbuild init-gui <dir>                      Scaffold GUI project ([project]+[metadata]+[lint]+[profile])"
	.byte 0
.section .rodata.__s392,"a",@progbits
.balign 8
__s392:
	.quad 91
	.long 0
	.long -1
	.quad 91
	.ascii "  pbuild init-console <dir>                  Scaffold Console project with quickstart guide"
	.byte 0
.section .rodata.__s393,"a",@progbits
.balign 8
__s393:
	.quad 91
	.long 0
	.long -1
	.quad 91
	.ascii "  pbuild guide                               Show step-by-step project creation & CLI guide"
	.byte 0
.section .rodata.__s394,"a",@progbits
.balign 8
__s394:
	.quad 27
	.long 0
	.long -1
	.quad 27
	.ascii "  pbuild --version | --help"
	.byte 0
.section .rodata.__s395,"a",@progbits
.balign 8
__s395:
	.quad 113
	.long 0
	.long -1
	.quad 113
	.ascii "Overrides (CLI): --debug | --release | --fast | --minimal | --tiny | --mode <name> | --modes=<list> | --all-modes"
	.byte 0
.section .rodata.__s396,"a",@progbits
.balign 8
__s396:
	.quad 128
	.long 0
	.long -1
	.quad 128
	.ascii "Style flags:     --fmt-check | --fmt-fix | --lint | --lint-strict | --lint-out <f> | --lint-disable <csv> | --lint-max-lines <N>"
	.byte 0
.section .rodata.__s397,"a",@progbits
.balign 8
__s397:
	.quad 84
	.long 0
	.long -1
	.quad 84
	.ascii "project.ini sections & keys (supports spaces after \"=\", \";\" lists, or repeat lines):"
	.byte 0
.section .rodata.__s398,"a",@progbits
.balign 8
__s398:
	.quad 106
	.long 0
	.long -1
	.quad 106
	.ascii "  [project]  name, main, output, debug-output, debug-script, type, mode, modes, test-mode, optimize, deps,"
	.byte 0
.section .rodata.__s399,"a",@progbits
.balign 8
__s399:
	.quad 91
	.long 0
	.long -1
	.quad 91
	.ascii "             form/frm, rc, res, icon, manifest, unit-path, lib, define, run-args, test-args"
	.byte 0
.section .rodata.__s400,"a",@progbits
.balign 8
__s400:
	.quad 90
	.long 0
	.long -1
	.quad 90
	.ascii "  [metadata] version, author, company, description, copyright, license -> auto VERSIONINFO"
	.byte 0
.section .rodata.__s401,"a",@progbits
.balign 8
__s401:
	.quad 46
	.long 0
	.long -1
	.quad 46
	.ascii "  [fmt]      mode=off|check|fix, long-line=120"
	.byte 0
.section .rodata.__s402,"a",@progbits
.balign 8
__s402:
	.quad 73
	.long 0
	.long -1
	.quad 73
	.ascii "  [lint]     mode=off|on|strict, out=<file>, disable=<csv>, max-lines=180"
	.byte 0
.section .rodata.__s403,"a",@progbits
.balign 8
__s403:
	.quad 115
	.long 0
	.long -1
	.quad 115
	.ascii "  [hooks]    pre-build, post-build, copy-assets (vars: ${BIN_DIR},${OUTPUT},${OUT_DIR},${BASE_DIR},${MODE},${NAME})"
	.byte 0
.section .rodata.__s404,"a",@progbits
.balign 8
__s404:
	.quad 102
	.long 0
	.long -1
	.quad 102
	.ascii "  [profile.<mode>] output, optimize, fmt, lint, disable, max-lines, define, lib, pre-build, post-build"
	.byte 0
.section .rodata.__s405,"a",@progbits
.balign 8
__s405:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "build"
	.byte 0
.section .rodata.__s406,"a",@progbits
.balign 8
__s406:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "--version"
	.byte 0
.section .rodata.__s407,"a",@progbits
.balign 8
__s407:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "-v"
	.byte 0
.section .rodata.__s408,"a",@progbits
.balign 8
__s408:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "--help"
	.byte 0
.section .rodata.__s409,"a",@progbits
.balign 8
__s409:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "-h"
	.byte 0
.section .rodata.__s410,"a",@progbits
.balign 8
__s410:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "explain"
	.byte 0
.section .rodata.__s411,"a",@progbits
.balign 8
__s411:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "libinfo.exe"
	.byte 0
.section .rodata.__s412,"a",@progbits
.balign 8
__s412:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "--list-errors"
	.byte 0
.section .rodata.__s413,"a",@progbits
.balign 8
__s413:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "--explain"
	.byte 0
.section .rodata.__s414,"a",@progbits
.balign 8
__s414:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "guide"
	.byte 0
.section .rodata.__s415,"a",@progbits
.balign 8
__s415:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "inspect"
	.byte 0
.section .rodata.__s416,"a",@progbits
.balign 8
__s416:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "docs"
	.byte 0
.section .rodata.__s417,"a",@progbits
.balign 8
__s417:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "--all"
	.byte 0
.section .rodata.__s418,"a",@progbits
.balign 8
__s418:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "--export-md"
	.byte 0
.section .rodata.__s419,"a",@progbits
.balign 8
__s419:
	.quad 20
	.long 0
	.long -1
	.quad 20
	.ascii "sdk_api_reference.md"
	.byte 0
.section .rodata.__s420,"a",@progbits
.balign 8
__s420:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "--html"
	.byte 0
.section .rodata.__s421,"a",@progbits
.balign 8
__s421:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "--export-html"
	.byte 0
.section .rodata.__s422,"a",@progbits
.balign 8
__s422:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "docs\\html"
	.byte 0
.section .rodata.__s423,"a",@progbits
.balign 8
__s423:
	.quad 14
	.long 0
	.long -1
	.quad 14
	.ascii "pascal_ide.exe"
	.byte 0
.section .rodata.__s424,"a",@progbits
.balign 8
__s424:
	.quad 56
	.long 0
	.long -1
	.quad 56
	.ascii "pbuild error: pascal_ide.exe not found beside pbuild.exe"
	.byte 0
.section .rodata.__s425,"a",@progbits
.balign 8
__s425:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "--project-options"
	.byte 0
.section .rodata.__s426,"a",@progbits
.balign 8
__s426:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "--mode"
	.byte 0
.section .rodata.__s427,"a",@progbits
.balign 8
__s427:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "--modes"
	.byte 0
.section .rodata.__s428,"a",@progbits
.balign 8
__s428:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "--modes="
	.byte 0
.section .rodata.__s429,"a",@progbits
.balign 8
__s429:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "--all-modes"
	.byte 0
.section .rodata.__s430,"a",@progbits
.balign 8
__s430:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "--release"
	.byte 0
.section .rodata.__s431,"a",@progbits
.balign 8
__s431:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "--fast"
	.byte 0
.section .rodata.__s432,"a",@progbits
.balign 8
__s432:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "--speed"
	.byte 0
.section .rodata.__s433,"a",@progbits
.balign 8
__s433:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "--minimal"
	.byte 0
.section .rodata.__s434,"a",@progbits
.balign 8
__s434:
	.quad 6
	.long 0
	.long -1
	.quad 6
	.ascii "--tiny"
	.byte 0
.section .rodata.__s435,"a",@progbits
.balign 8
__s435:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "--fmt-check"
	.byte 0
.section .rodata.__s436,"a",@progbits
.balign 8
__s436:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "check"
	.byte 0
.section .rodata.__s437,"a",@progbits
.balign 8
__s437:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "--fmt-fix"
	.byte 0
.section .rodata.__s438,"a",@progbits
.balign 8
__s438:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "--strict"
	.byte 0
.section .rodata.__s439,"a",@progbits
.balign 8
__s439:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "--lint-out="
	.byte 0
.section .rodata.__s440,"a",@progbits
.balign 8
__s440:
	.quad 15
	.long 0
	.long -1
	.quad 15
	.ascii "--lint-disable="
	.byte 0
.section .rodata.__s441,"a",@progbits
.balign 8
__s441:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "--lint-max-lines="
	.byte 0
.section .rodata.__s442,"a",@progbits
.balign 8
__s442:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "--force"
	.byte 0
.section .rodata.__s443,"a",@progbits
.balign 8
__s443:
	.quad 2
	.long 0
	.long -1
	.quad 2
	.ascii "-f"
	.byte 0
.section .rodata.__s444,"a",@progbits
.balign 8
__s444:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "rebuild"
	.byte 0
.section .rodata.__s445,"a",@progbits
.balign 8
__s445:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "run"
	.byte 0
.section .rodata.__s446,"a",@progbits
.balign 8
__s446:
	.quad 4
	.long 0
	.long -1
	.quad 4
	.ascii "test"
	.byte 0
.section .rodata.__s447,"a",@progbits
.balign 8
__s447:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "graph"
	.byte 0
.section .rodata.__s448,"a",@progbits
.balign 8
__s448:
	.quad 5
	.long 0
	.long -1
	.quad 5
	.ascii "clean"
	.byte 0
.section .rodata.__s449,"a",@progbits
.balign 8
__s449:
	.quad 8
	.long 0
	.long -1
	.quad 8
	.ascii "init-gui"
	.byte 0
.section .rodata.__s450,"a",@progbits
.balign 8
__s450:
	.quad 12
	.long 0
	.long -1
	.quad 12
	.ascii "init-console"
	.byte 0
.section .rodata.__s451,"a",@progbits
.balign 8
__s451:
	.quad 30
	.long 0
	.long -1
	.quad 30
	.ascii "[pbuild] Build failed in mode "
	.byte 0
.section .rodata.__s452,"a",@progbits
.balign 8
__s452:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii " (exit "
	.byte 0
.section .rodata.__s453,"a",@progbits
.balign 8
__s453:
	.quad 1
	.long 0
	.long -1
	.quad 1
	.ascii ")"
	.byte 0
.section .rodata.__s454,"a",@progbits
.balign 8
__s454:
	.quad 29
	.long 0
	.long -1
	.quad 29
	.ascii "[pbuild] Multi-mode summary: "
	.byte 0
.section .rodata.__s455,"a",@progbits
.balign 8
__s455:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii " B)"
	.byte 0
.section .rodata.__s456,"a",@progbits
.balign 8
__s456:
	.quad 28
	.long 0
	.long -1
	.quad 28
	.ascii "[pbuild] Build failed (exit "
	.byte 0
.section .rodata.__s457,"a",@progbits
.balign 8
__s457:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "[pbuild] Running "
	.byte 0
.section .rodata.__s458,"a",@progbits
.balign 8
__s458:
	.quad 17
	.long 0
	.long -1
	.quad 17
	.ascii "[pbuild] Testing "
	.byte 0
.section .rodata.__s459,"a",@progbits
.balign 8
__s459:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "pdr.exe"
	.byte 0
.section .rodata.__s460,"a",@progbits
.balign 8
__s460:
	.quad 9
	.long 0
	.long -1
	.quad 9
	.ascii "debug.pdr"
	.byte 0
.section .rodata.__s461,"a",@progbits
.balign 8
__s461:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "--batch"
	.byte 0
.section .rodata.__s462,"a",@progbits
.balign 8
__s462:
	.quad 24
	.long 0
	.long -1
	.quad 24
	.ascii "[pbuild] Debugging with "
	.byte 0
.section .rodata.__s463,"a",@progbits
.balign 8
__s463:
	.quad 29
	.long 0
	.long -1
	.quad 29
	.ascii "[pbuild] Debug binary ready: "
	.byte 0
.section .rodata.__s464,"a",@progbits
.balign 8
__s464:
	.quad 36
	.long 0
	.long -1
	.quad 36
	.ascii "[pbuild] Run interactive debugger: \""
	.byte 0
.section .rodata.__s465,"a",@progbits
.balign 8
__s465:
	.quad 3
	.long 0
	.long -1
	.quad 3
	.ascii "\" \""
	.byte 0
.section .data.__cn_TObject,"aw",@progbits
.balign 8
__cn_TObject:
	.quad 7
	.long 0
	.long -1
	.quad 7
	.ascii "TObject"
	.byte 0
.section .data.__cn_TCustomAttribute,"aw",@progbits
.balign 8
__cn_TCustomAttribute:
	.quad 16
	.long 0
	.long -1
	.quad 16
	.ascii "TCustomAttribute"
	.byte 0
.section .data.__cn_TProfileOverride,"aw",@progbits
.balign 8
__cn_TProfileOverride:
	.quad 16
	.long 0
	.long -1
	.quad 16
	.ascii "TProfileOverride"
	.byte 0
.section .data.__cn_TProjectCfg,"aw",@progbits
.balign 8
__cn_TProjectCfg:
	.quad 11
	.long 0
	.long -1
	.quad 11
	.ascii "TProjectCfg"
	.byte 0
.section .data.__cn_TListEnumerator_String,"aw",@progbits
.balign 8
__cn_TListEnumerator_String:
	.quad 23
	.long 0
	.long -1
	.quad 23
	.ascii "TListEnumerator<String>"
	.byte 0
.section .data.__cn_TList_String,"aw",@progbits
.balign 8
__cn_TList_String:
	.quad 13
	.long 0
	.long -1
	.quad 13
	.ascii "TList<String>"
	.byte 0
.section .data.typeinfo_TObject,"aw",@progbits
.balign 8
.globl typeinfo_TObject
typeinfo_TObject:
	.quad 0
	.quad 0
	.quad __cn_TObject + 24
	.quad 0
	.quad 8
	.quad _FieldCleanup_TObject
	.quad vtable_TObject
	.quad 0
	.quad 0
.section .data.typeinfo_TCustomAttribute,"aw",@progbits
.balign 8
.globl typeinfo_TCustomAttribute
typeinfo_TCustomAttribute:
	.quad typeinfo_TObject
	.quad 0
	.quad __cn_TCustomAttribute + 24
	.quad 0
	.quad 8
	.quad _FieldCleanup_TCustomAttribute
	.quad vtable_TCustomAttribute
	.quad 0
	.quad 0
.section .data.typeinfo_TProfileOverride,"aw",@progbits
.balign 8
.globl typeinfo_TProfileOverride
typeinfo_TProfileOverride:
	.quad typeinfo_TObject
	.quad 0
	.quad __cn_TProfileOverride + 24
	.quad 0
	.quad 96
	.quad _FieldCleanup_TProfileOverride
	.quad vtable_TProfileOverride
	.quad 0
	.quad 0
.section .data.typeinfo_TProjectCfg,"aw",@progbits
.balign 8
.globl typeinfo_TProjectCfg
typeinfo_TProjectCfg:
	.quad typeinfo_TObject
	.quad 0
	.quad __cn_TProjectCfg + 24
	.quad 0
	.quad 312
	.quad _FieldCleanup_TProjectCfg
	.quad vtable_TProjectCfg
	.quad 0
	.quad 0
.section .data.typeinfo_TListEnumerator_String,"aw",@progbits
.balign 8
.weak typeinfo_TListEnumerator_String
typeinfo_TListEnumerator_String:
	.quad typeinfo_TObject
	.quad 0
	.quad __cn_TListEnumerator_String + 24
	.quad 0
	.quad 32
	.quad _FieldCleanup_TListEnumerator_String
	.quad vtable_TListEnumerator_String
	.quad 0
	.quad 0
.section .data.typeinfo_TList_String,"aw",@progbits
.balign 8
.weak typeinfo_TList_String
typeinfo_TList_String:
	.quad typeinfo_TObject
	.quad 0
	.quad __cn_TList_String + 24
	.quad 0
	.quad 32
	.quad _FieldCleanup_TList_String
	.quad vtable_TList_String
	.quad 0
	.quad 0
.section .text._FieldCleanup_TObject,"ax",@progbits
.globl _FieldCleanup_TObject
_FieldCleanup_TObject:
	pushq %rbp
	movq %rsp, %rbp
	pushq %rbx
	movq %rdi, %rbx
	popq %rbx
	leave
	ret
.type _FieldCleanup_TObject, @function
.section .text._FieldCleanup_TCustomAttribute,"ax",@progbits
.globl _FieldCleanup_TCustomAttribute
_FieldCleanup_TCustomAttribute:
	pushq %rbp
	movq %rsp, %rbp
	pushq %rbx
	movq %rdi, %rbx
	popq %rbx
	leave
	ret
.type _FieldCleanup_TCustomAttribute, @function
.section .text._FieldCleanup_TProfileOverride,"ax",@progbits
.globl _FieldCleanup_TProfileOverride
_FieldCleanup_TProfileOverride:
	pushq %rbp
	movq %rsp, %rbp
	pushq %rbx
	movq %rdi, %rbx
	subq $8, %rsp
	callq TProfileOverride_Destroy
	addq $8, %rsp
	movq 8(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 8(%rbx)
	movq 16(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 16(%rbx)
	movq 24(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 24(%rbx)
	movq 32(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 32(%rbx)
	movq 40(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 40(%rbx)
	movq 48(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 48(%rbx)
	movq 64(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 64(%rbx)
	movq 72(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 72(%rbx)
	movq 80(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 80(%rbx)
	movq 88(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 88(%rbx)
	popq %rbx
	leave
	ret
.type _FieldCleanup_TProfileOverride, @function
.section .text._FieldCleanup_TProjectCfg,"ax",@progbits
.globl _FieldCleanup_TProjectCfg
_FieldCleanup_TProjectCfg:
	pushq %rbp
	movq %rsp, %rbp
	pushq %rbx
	movq %rdi, %rbx
	subq $8, %rsp
	callq TProjectCfg_Destroy
	addq $8, %rsp
	movq 8(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 8(%rbx)
	movq 16(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 16(%rbx)
	movq 24(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 24(%rbx)
	movq 32(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 32(%rbx)
	movq 40(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 40(%rbx)
	movq 48(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 48(%rbx)
	movq 56(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 56(%rbx)
	movq 64(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 64(%rbx)
	movq 72(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 72(%rbx)
	movq 80(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 80(%rbx)
	movq 88(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 88(%rbx)
	movq 96(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 96(%rbx)
	movq 104(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 104(%rbx)
	movq 112(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 112(%rbx)
	movq 120(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 120(%rbx)
	movq 128(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 128(%rbx)
	movq 136(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 136(%rbx)
	movq 144(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 144(%rbx)
	movq 152(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 152(%rbx)
	movq 160(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 160(%rbx)
	movq 168(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 168(%rbx)
	movq 176(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 176(%rbx)
	movq 192(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 192(%rbx)
	movq 200(%rbx), %rdi
	subq $8, %rsp
	callq _StringRelease
	addq $8, %rsp
	movq $0, 200(%rbx)
	movq 208(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 208(%rbx)
	movq 216(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 216(%rbx)
	movq 224(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 224(%rbx)
	movq 232(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 232(%rbx)
	movq 240(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 240(%rbx)
	movq 248(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 248(%rbx)
	movq 256(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 256(%rbx)
	movq 264(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 264(%rbx)
	movq 272(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 272(%rbx)
	movq 280(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 280(%rbx)
	movq 288(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 288(%rbx)
	movq 296(%rbx), %rdi
	subq $8, %rsp
	callq _ClassRelease
	addq $8, %rsp
	movq $0, 296(%rbx)
	movq 304(%rbx), %rdi
	subq $8, %rsp
	callq _DynArrayRelease
	addq $8, %rsp
	movq $0, 304(%rbx)
	popq %rbx
	leave
	ret
.type _FieldCleanup_TProjectCfg, @function
.section .text._FieldCleanup_TListEnumerator_String,"ax",@progbits
.weak _FieldCleanup_TListEnumerator_String
_FieldCleanup_TListEnumerator_String:
	pushq %rbp
	movq %rsp, %rbp
	pushq %rbx
	movq %rdi, %rbx
	popq %rbx
	leave
	ret
.type _FieldCleanup_TListEnumerator_String, @function
.section .text._FieldCleanup_TList_String,"ax",@progbits
.weak _FieldCleanup_TList_String
_FieldCleanup_TList_String:
	pushq %rbp
	movq %rsp, %rbp
	pushq %rbx
	movq %rdi, %rbx
	subq $8, %rsp
	callq TList_String_Destroy
	addq $8, %rsp
	popq %rbx
	leave
	ret
.type _FieldCleanup_TList_String, @function
.section .data.vtable_TObject,"aw",@progbits
.balign 8
.globl vtable_TObject
vtable_TObject:
	.quad typeinfo_TObject
	.quad TObject_Destroy
	.quad TObject_ToString
	.quad TObject_AfterConstruction
.section .data.vtable_TCustomAttribute,"aw",@progbits
.balign 8
.globl vtable_TCustomAttribute
vtable_TCustomAttribute:
	.quad typeinfo_TCustomAttribute
	.quad TObject_Destroy
	.quad TObject_ToString
	.quad TObject_AfterConstruction
.section .data.vtable_TProfileOverride,"aw",@progbits
.balign 8
.globl vtable_TProfileOverride
vtable_TProfileOverride:
	.quad typeinfo_TProfileOverride
	.quad TProfileOverride_Destroy
	.quad TObject_ToString
	.quad TObject_AfterConstruction
	.quad TProfileOverride_Create
.section .data.vtable_TProjectCfg,"aw",@progbits
.balign 8
.globl vtable_TProjectCfg
vtable_TProjectCfg:
	.quad typeinfo_TProjectCfg
	.quad TProjectCfg_Destroy
	.quad TObject_ToString
	.quad TObject_AfterConstruction
	.quad TProjectCfg_Create
.section .data.vtable_TListEnumerator_String,"aw",@progbits
.balign 8
.weak vtable_TListEnumerator_String
vtable_TListEnumerator_String:
	.quad typeinfo_TListEnumerator_String
	.quad TObject_Destroy
	.quad TObject_ToString
	.quad TObject_AfterConstruction
	.quad TListEnumerator_String_Create
.section .data.vtable_TList_String,"aw",@progbits
.balign 8
.weak vtable_TList_String
vtable_TList_String:
	.quad typeinfo_TList_String
	.quad TList_String_Destroy
	.quad TObject_ToString
	.quad TObject_AfterConstruction
.section .blaise.imports,"",@progbits
	.ascii "CopyFileW"
	.byte 0
	.ascii "kernel32"
	.byte 0
	.ascii "FindClose"
	.byte 0
	.ascii "kernel32"
	.byte 0
	.ascii "FindFirstFileW"
	.byte 0
	.ascii "kernel32"
	.byte 0
	.ascii "FindNextFileW"
	.byte 0
	.ascii "kernel32"
	.byte 0
	.ascii "GetFileAttributesExW"
	.byte 0
	.ascii "kernel32"
	.byte 0
	.ascii "GetModuleFileNameA"
	.byte 0
	.ascii "kernel32"
	.byte 0
	.ascii "RemoveDirectoryW"
	.byte 0
	.ascii "kernel32"
	.byte 0
	.ascii "SetConsoleOutputCP"
	.byte 0
	.ascii "kernel32"
	.byte 0
