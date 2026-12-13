Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165534;
	b=F1vTNuzZRj6nhV8HRAZRuzMfexCYUNcuTBUVsrcrsxzppSNCON9syhueoTd/tFX2ETLc
	 zrU1VGkv1I3RkHOsDqv5XgPXBdbjP9s/eYua9fD8KQ8rEABLiqEELUHV/A2ukRak/Nmnq
	 rZ2ZxNN3YO/39GbKydxltaKrjNP4F+k9YqeWwq/Oi78TQF684eJxfH2o2VEe4kbmH5w7l
	 SCPjXzus1ILJRjDipviXD0XCkI80scpJr2Eq5ubBHcfSFBKnUqUUjS/5k7PO4roYvizU2
	 XLbJM/rRsn+V+64FZElV6THDFpsJLgTCS6BUHxmhDWzEzHICm8IuJlwl+H1acedVhfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZsNvgMQhaHAfv9m11WRS6z238iPHgip/MRcjcO7Ugmc=;
	b=M9uD80obRscUzw8KpX4IJYxbM3FR8O0RCBcnMVeMVNFg/t/SPNs/y/v5iSavWqIievd1
	 R52+7HTrKR2p3EjmQC4e8HzJYUm48UuTFB0aLg5NNfHbeU0NAFz1pl6kUaTxVHYEMNgib
	 3Msz4zIkyGrDVZVjOOCiBCa2rWl+k+a8enCN7wcoTY5XtQhU/X5ziGxKnLSr50deD8s3C
	 rq2mRNoOG+twaY36WOPMk6MXPAnh+xK6aSfnryEAmzqAwf5d9yuEX3e5WZKRKDSwQTs4L
	 GXJoxR/o+2IjKA2oEt0FChBtVmExZBIEYxVb16B8zoiQ/5ej6UutjA95dnQqDE3hlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgbR46iG;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B48CB606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:38:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B48CB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgbR46iG
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55435ba668so381010166b.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:38:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165532; x=1797770332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsNvgMQhaHAfv9m11WRS6z238iPHgip/MRcjcO7Ugmc=;
        b=TgbR46iGUbyttr/Ws5gBeaVU+3/4tKb+XKkDlAcfBXi4rrTBtSN4KlwcQb+Y9F7yes
         962LZNtAIqHtyb58Kj5omFnC56Ql+4ZHw/Ff2zj+tW+eXMnjHto8lgqMyu+zYix2CZTb
         g7+ccV4mQipBlxD8ntFapo2yPZV+mJZmK0cZ3xkP0Nj0FDVuPS/1IfiiBWNfEoebhCoN
         GkECYX7XyGUj5+6U9VWm1lUbfrBiZxr4phqjI1FPxwCYphOmpguRrhhehPWFOXipEuGt
         oLkrmQcWxLqIbJBX8Y47SjWY8vhrmcZ0ftm6CROjyoKRH0A2X3PslsRA5SLvgWbLngbv
         23rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165532; x=1797770332;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsNvgMQhaHAfv9m11WRS6z238iPHgip/MRcjcO7Ugmc=;
        b=w1qkq7t8g3hhuPtsnQXtTMvkmKIGIw4ItxJTD9X5y7pGhhRef5UXy3lt/AEMgTs9I7
         2sjwMlbVspAot4SGMI47CLYti25fAOS3XndF0w2cYh58V8K+pSXxqx966GG9WAKbl63P
         4fRW4DrdenvE8er9ZuFf9tOpb7t910s3nPRNzmxC5YFVxI/7gE+zkwoDW9loXkVx6eCe
         e0VKJZ9vmaoqlwOmqDdxSrvfx0enrgDFkeK7/0Py6Ih9sVoez4kRdlyUir+iADnKo0Fi
         AyHlXwbnlEJ+/A9StgZKn62B4RzLzir8CveWRXZaW762fzpwY9uUbQ6FLBX8v1BufakG
         Kv6Q==
X-Forwarded-Encrypted: i=1; AL+hErHPO7oZhKSCpDUXG9nczW5ANVT1FJlwwtNn8VYqNeFzE/Dfcyo6KByTJa2wLVU4cEG5/2gFCQRYl1WbYbc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UoyRgu6i8a38gbXrM+qCwuKm7s33qnXgpKBr1xRROJKUUkV/L
	O0VbyhMblYanv8KDRvvcOouA/gPTjD2CCQ+L5PgLBz1EIre/dBZ9DR8G
X-Gm-Gg: AZFdTZeCxflDwNiZtj/G+ZGdcIG4p3Va5S/qMyfC0rh+aKxLKCno4tPuOcCuRDnb+ML
	2eV2QOgE7vRa/CuOlNZ/WcGbaCVHQyJEqvX7ygSJroiBDnTvNvcljnznZdRrDuMXp2EJWxpcEpZ
	Rw2j5O7eWieSaw6vlyUAkHGKD6NpqHuBdpBQXskuUUQo5Jfz6PLMauppGrQ8Zzm2Yg9v6BSxoW8
	VdQBBSf0+QiD1okLxOpkcHDG6/TbjmVKUMvZlTGRArPiJMZdNBGf5WrppUVF1wvJiRk3sTX904T
	IVWHXgBIjgpue+NYTuC9ZkEOBzr74ZU3+twsGV9PYktg0CGxL39K4zIfp08Tb3RigzXs84jgn2/
	47M9RoXEVZabPoxIDzqmbU9s4TStImL9g/Zy5529cdpAkUGALZJwSMBHLIWK3wBrPD2ISsyQeU7
	kvTsvOJWNBD1g7xF5I3+e4VXkzHj+gnKW+5s3H0OrrBZfJ1C0H8DhERGCQNez8ovsTbhDglRv8g
	MZclwejxR1FWTYxKi8e0AeklUeC+JHwP/jCvgbH/AwZbmPJl5IOVJMWydLMGimS5K4XnSI3xqVU
	PgQD7L757skz/j+iVfFnd5npCMTXRThOIvXymbim4ylZ1BVjzlG0MtEVd+SQkPPEU7wodBVc+Oy
	A6OasD5VPAajX1nPs
X-Received: by 2002:a17:907:3e1a:b0:c55:8a3a:6410 with SMTP id a640c23a62f3a-c55edd68d93mr214924666b.12.1797165531890;
        Sun, 13 Dec 2026 04:38:51 -0800 (PST)
Received: from buildhost.darklands.se ([2001:9b1:ff:d701:51eb:176f:63d9:53f8])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017be6cdsm60076366b.62.2026.12.13.04.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:38:51 -0800 (PST)
From: Magnus Lindholm <linmag7@gmail.com>
To: davem@davemloft.net,
	andreas@gaisler.com
Cc: sam@ravnborg.org,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linmag7@gmail.com
Subject: [RFC PATCH] sparc32: run interrupt handlers on per-CPU stacks
Date: Sun, 13 Dec 2026 13:38:19 +0100
Message-ID: <20261213123841.2744997-1-linmag7@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A nested SCSI interrupt overran the 8 KiB task stack during direct
reclaim on a dual LEON4 and overwrote thread_info.

Give hard IRQs and softirqs run from do_softirq() or irq_exit() one
16 KiB stack per configured CPU (512 KiB at NR_CPUS=32). Nested IRQs
use the live stack pointer and ksoftirqd keeps its task stack.

Keep pt_regs on the interrupted stack and link back to its frame
through the saved register window. Let show_stack() accept aligned,
complete windows on the current CPU's IRQ stack when tracing current.

Leave the PCIC NMI entry on the interrupted stack. Its recovery path
only records the failed access and advances the saved PC and nPC.

Signed-off-by: Magnus Lindholm <linmag7@gmail.com>
---
This RFC applies on top of "sparc32: pass the trap registers to
sun4m_nmi()" [1]. That fix stands alone and supplies the missing pt_regs
argument in the call's delay slot. This RFC changes the same call site
to compute the pointer from the interrupted stack before call_irq
switches stacks.

[1] https://lore.kernel.org/sparclinux/20261213122129.2744904-1-linmag7@gmail.com/

Would allocating stacks at boot for possible CPUs be
preferable to reserving 16 KiB per configured CPU?

On the dual GR-LEON4-ITX, v7.4-rc1 with the LEON fixes and CASA/futex
emulation booted Gentoo from SCSI. EDCL showed both CPUs online and
both IRQ stacks in use. On a four-CPU QEMU SS-20, breakpoint samples
placed the timer, generic IRQ and softirq handlers on the IRQ stack.

On an earlier v7.3-rc1 LEON4 build with the same stack switch, GDB was
still compiling at 14.4 hours of uptime. In another run, both CPUs
stalled on a dentry lock at about 37 hours. The task stacks unwound
cleanly. The lock owner and cause remain unknown. A five-minute run
with DEBUG_SPINLOCK did not reproduce the stall.

 arch/sparc/Kconfig                      |  1 +
 arch/sparc/include/asm/thread_info_32.h |  8 ++
 arch/sparc/kernel/entry.S               | 98 +++++++++++++++++++------
 arch/sparc/kernel/irq_32.c              |  2 +
 arch/sparc/kernel/process_32.c          | 11 ++-
 5 files changed, 93 insertions(+), 27 deletions(-)

diff --git a/arch/sparc/Kconfig b/arch/sparc/Kconfig
index 29efac409a1a..5e4bfa1841b2 100644
--- a/arch/sparc/Kconfig
+++ b/arch/sparc/Kconfig
@@ -61,6 +61,7 @@ config SPARC32
 	select GENERIC_ATOMIC64
 	select GENERIC_LIB_CMPDI2
 	select GENERIC_LIB_UCMPDI2
+	select HAVE_SOFTIRQ_ON_OWN_STACK
 	select HAVE_UID16
 	select HAVE_PAGE_SIZE_4KB
 	select LOCK_MM_AND_FIND_VMA
diff --git a/arch/sparc/include/asm/thread_info_32.h b/arch/sparc/include/asm/thread_info_32.h
index b51b080f1810..0fa98a8c2c0c 100644
--- a/arch/sparc/include/asm/thread_info_32.h
+++ b/arch/sparc/include/asm/thread_info_32.h
@@ -74,6 +74,14 @@ register struct thread_info *current_thread_info_reg asm("g6");
 
 #endif /* __ASSEMBLER__ */
 
+/* Hard IRQs and synchronous softirqs share one aligned stack per CPU. */
+#define IRQ_STACK_SHIFT		(PAGE_SHIFT + 2)
+#define IRQ_STACK_SIZE		(1 << IRQ_STACK_SHIFT)
+
+#ifndef __ASSEMBLER__
+extern unsigned char sparc32_irq_stack[][IRQ_STACK_SIZE];
+#endif
+
 /* Size of kernel stack for each process */
 #define THREAD_SIZE		(2 * PAGE_SIZE)
 
diff --git a/arch/sparc/kernel/entry.S b/arch/sparc/kernel/entry.S
index 5844e1093ce6..02f49917042c 100644
--- a/arch/sparc/kernel/entry.S
+++ b/arch/sparc/kernel/entry.S
@@ -44,6 +44,64 @@
 
 	.text
 
+/*
+ * This macro requires traps enabled and local IRQs masked and clobbers
+ * %o4, %o5 and the condition codes before save.
+ */
+	.macro irq_stack_save
+	set	sparc32_irq_stack, %o4
+#ifdef CONFIG_SMP
+	ld	[%g6 + TI_CPU], %o5
+	sll	%o5, IRQ_STACK_SHIFT, %o5
+	add	%o4, %o5, %o4
+#endif
+	xor	%sp, %o4, %o5
+	srl	%o5, IRQ_STACK_SHIFT, %o5
+	tst	%o5
+	be,a	1f
+	 mov	%sp, %o4
+	sethi	%hi(IRQ_STACK_SIZE), %o5
+	add	%o4, %o5, %o4
+1:	save	%o4, -STACKFRAME_SZ, %sp
+	.endm
+
+	.type	sparc32_handle_irq, #function
+sparc32_handle_irq:
+	irq_stack_save
+	mov	%i0, %o0
+patch_handler_irq:			! sun4d patches this call at boot
+	call	handler_irq
+	 mov	%i1, %o1
+	ret
+	 restore
+	.size	sparc32_handle_irq, .-sparc32_handle_irq
+
+/* %o3 carries the handler address into the bridge window. */
+	.macro call_irq handler
+	sethi	%hi(\handler), %o3
+	call	sparc32_call_irq
+	 or	%o3, %lo(\handler), %o3
+	.endm
+
+	.type	sparc32_call_irq, #function
+sparc32_call_irq:
+	irq_stack_save
+	mov	%i0, %o0
+	mov	%i1, %o1
+	jmpl	%i3, %o7
+	 mov	%i2, %o2
+	ret
+	 restore
+	.size	sparc32_call_irq, .-sparc32_call_irq
+
+#ifdef CONFIG_SOFTIRQ_ON_OWN_STACK
+ENTRY(do_softirq_own_stack)
+	sethi	%hi(__do_softirq), %o3
+	ba	sparc32_call_irq
+	 or	%o3, %lo(__do_softirq), %o3
+ENDPROC(do_softirq_own_stack)
+#endif
+
 #ifdef CONFIG_KGDB
 	.align	4
 	.globl		arch_kgdb_breakpoint
@@ -185,8 +243,8 @@ floppy_dosoftint:
 
 	mov	11, %o0			! floppy irq level (unused anyway)
 	mov	%g0, %o1		! devid is not used in fast interrupts
-	call	sparc_floppy_irq
-	 add	%sp, STACKFRAME_SZ, %o2	! struct pt_regs *regs
+	add	%sp, STACKFRAME_SZ, %o2
+	call_irq sparc_floppy_irq
 
 	RESTORE_ALL
 	
@@ -232,8 +290,7 @@ real_irq_continue:
 	wr	%g2, PSR_ET, %psr
 	WRITE_PAUSE
 	mov	%l7, %o0		! irq level
-patch_handler_irq:
-	call	handler_irq
+	call	sparc32_handle_irq
 	 add	%sp, STACKFRAME_SZ, %o1	! pt_regs ptr
 	or	%l0, PSR_PIL, %g2	! restore PIL after handler_irq
 	wr	%g2, PSR_ET, %psr	! keep ET up
@@ -250,8 +307,8 @@ smp4m_ticker:
 	WRITE_PAUSE
 	wr	%g2, PSR_ET, %psr
 	WRITE_PAUSE
-	call	smp4m_percpu_timer_interrupt
-	 add	%sp, STACKFRAME_SZ, %o0
+	add	%sp, STACKFRAME_SZ, %o0
+	call_irq smp4m_percpu_timer_interrupt
 	or	%l0, PSR_PIL, %g2	! keep PIL raised until rett
 	wr	%g2, PSR_ET, %psr
 	WRITE_PAUSE
@@ -294,21 +351,18 @@ maybe_smp4m_msg_check_single:
 	andcc	%o2, 0x1, %g0
 	beq,a	maybe_smp4m_msg_check_mask
 	 andcc	%o2, 0x2, %g0
-	call	smp_call_function_single_interrupt
-	 nop
+	call_irq smp_call_function_single_interrupt
 	andcc	%o2, 0x2, %g0
 maybe_smp4m_msg_check_mask:
 	beq,a	maybe_smp4m_msg_check_resched
 	 andcc	%o2, 0x4, %g0
-	call	smp_call_function_interrupt
-	 nop
+	call_irq smp_call_function_interrupt
 	andcc	%o2, 0x4, %g0
 maybe_smp4m_msg_check_resched:
 	/* rescheduling is done in RESTORE_ALL regardless, but incr stats */
 	beq,a	maybe_smp4m_msg_out
 	 nop
-	call	smp_resched_interrupt
-	 nop
+	call_irq smp_resched_interrupt
 maybe_smp4m_msg_out:
 	RESTORE_ALL
 
@@ -334,8 +388,7 @@ linux_trap_ipi15_sun4m:
 	WRITE_PAUSE
 	wr	%l4, PSR_ET, %psr
 	WRITE_PAUSE
-	call	smp4m_cross_call_irq
-	 nop
+	call_irq smp4m_cross_call_irq
 	b	ret_trap_lockless_ipi
 	 clr	%l6
 
@@ -352,8 +405,8 @@ smp4d_ticker:
 	WRITE_PAUSE
 	wr	%g2, PSR_ET, %psr
 	WRITE_PAUSE
-	call	smp4d_percpu_timer_interrupt
-	 add	%sp, STACKFRAME_SZ, %o0
+	add	%sp, STACKFRAME_SZ, %o0
+	call_irq smp4d_percpu_timer_interrupt
 	or	%l0, PSR_PIL, %g2	! keep PIL raised until rett
 	wr	%g2, PSR_ET, %psr
 	WRITE_PAUSE
@@ -381,8 +434,7 @@ linux_trap_ipi15_sun4d:
 	WRITE_PAUSE
 	wr	%l4, PSR_ET, %psr
 	WRITE_PAUSE
-	call	smp4d_cross_call_irq
-	 nop
+	call_irq smp4d_cross_call_irq
 	b	ret_trap_lockless_ipi
 	 clr	%l6
 
@@ -407,8 +459,7 @@ smpleon_ipi:
 	WRITE_PAUSE
 	wr	%g2, PSR_ET, %psr
 	WRITE_PAUSE
-	call	leonsmp_ipi_interrupt
-	 add	%sp, STACKFRAME_SZ, %o1 ! pt_regs
+	call_irq leonsmp_ipi_interrupt
 	or	%l0, PSR_PIL, %g2	! keep PIL raised until rett
 	wr	%g2, PSR_ET, %psr
 	WRITE_PAUSE
@@ -423,8 +474,7 @@ linux_trap_ipi15_leon:
 	WRITE_PAUSE
 	wr	%l4, PSR_ET, %psr
 	WRITE_PAUSE
-	call	leon_cross_call_irq
-	 nop
+	call_irq leon_cross_call_irq
 	b	ret_trap_lockless_ipi
 	 clr	%l6
 
@@ -748,8 +798,8 @@ sun4m_nmi_error:
 	WRITE_PAUSE
 	wr	%l4, PSR_ET, %psr
 	WRITE_PAUSE
-	call	sun4m_nmi
-	 add	%sp, STACKFRAME_SZ, %o0
+	add	%sp, STACKFRAME_SZ, %o0
+	call_irq sun4m_nmi
 	st	%l4, [%l5 + 0x08]	! sun4m_irq_global->mask_clear=0x80000000
 	WRITE_PAUSE
 	ld	[%l5 + 0x00], %g0	! sun4m_irq_global->pending
diff --git a/arch/sparc/kernel/irq_32.c b/arch/sparc/kernel/irq_32.c
index 22db727652ba..fcec8a8f688f 100644
--- a/arch/sparc/kernel/irq_32.c
+++ b/arch/sparc/kernel/irq_32.c
@@ -25,6 +25,8 @@
 #include "kernel.h"
 #include "irq.h"
 
+unsigned char sparc32_irq_stack[NR_CPUS][IRQ_STACK_SIZE] __aligned(IRQ_STACK_SIZE);
+
 /* platform specific irq setup */
 struct sparc_config sparc_config;
 
diff --git a/arch/sparc/kernel/process_32.c b/arch/sparc/kernel/process_32.c
index dd8c6c02b0f1..540e507cb2c6 100644
--- a/arch/sparc/kernel/process_32.c
+++ b/arch/sparc/kernel/process_32.c
@@ -145,7 +145,7 @@ void show_regs(struct pt_regs *r)
 void show_stack(struct task_struct *tsk, unsigned long *_ksp, const char *loglvl)
 {
 	unsigned long pc, fp;
-	unsigned long task_base;
+	unsigned long task_base, irq_base;
 	struct reg_window32 *rw;
 	int count = 0;
 
@@ -156,11 +156,16 @@ void show_stack(struct task_struct *tsk, unsigned long *_ksp, const char *loglvl
 		__asm__ __volatile__("mov	%%fp, %0" : "=r" (_ksp));
 
 	task_base = (unsigned long) task_stack_page(tsk);
+	irq_base = (unsigned long)sparc32_irq_stack[task_thread_info(tsk)->cpu];
 	fp = (unsigned long) _ksp;
 	do {
 		/* Bogus frame pointer? */
-		if (fp < (task_base + sizeof(struct thread_info)) ||
-		    fp >= (task_base + (PAGE_SIZE << 1)))
+		if (fp & 7)
+			break;
+		if ((fp < task_base + sizeof(struct thread_info) ||
+		     fp > task_base + THREAD_SIZE - sizeof(*rw)) &&
+		    (tsk != current || fp < irq_base ||
+		     fp > irq_base + IRQ_STACK_SIZE - sizeof(*rw)))
 			break;
 		rw = (struct reg_window32 *) fp;
 		pc = rw->ins[7];

base-commit: c95443b98771a74c6689f5e7bbc56794fe95f550
prerequisite-patch-id: a8374b61cc0527efeb4784422058e5e1e13cd869
-- 
2.43.0

