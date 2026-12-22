Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955009;
	b=F6t1cHOt3xfhYacoc1zQbGEL1PWV/5Daueun0ycsKXdGY/IL3dmz7pmbej3TxOL/R61C
	 e6SidtpjvJRyi2Im9wBaJkWVv3p90Uh3xHVAjfbF5oU2e7L96EPk82eyBCV4sfOb244J/
	 msSHUGMzplFJSKxTkov0b4guJgJIhDCKk8RNffoxGkmq6Spw7/LhQXUTqP7LSVOQZPXV+
	 2tFajIDU93cQ7CYuPEssEeaHgEvtmoS2LtkcjNd7tPs2FafUsbfg/j22jzSJrUJpn3ZWb
	 EGsMzZtYxIJ6XYLMGK5k4w0Jj1ihHw5MsdE5jkMob+ineRpI5Mx0EaOnKNV3FDoXSbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FVLEctDgrIBn4ysyW8aC5Xg8/rNPdFj0cYyjsT+nw6Y=;
	b=pPUPlDoLGaQNqwrFnlY9ymQEhrTr3uqRlT/Z1EdpH/XJLv9SjJhkK2oUzGd2jFlFv8EE
	 WBneojO6aRa6Z9rI/xqgq9lyYNMjGURO6+KJjBkBJRJuq/UFLEEm4f27kAlN86Kbf6fV5
	 se2TmlTEQ2SL2sop8grc9FPk2iZpCi/UeSQca7f003hgKlHvKDkt9CHDCjHOU3AISPs1q
	 K3nYQd9DHDieusg8+c3twjGFPSfMq3nM9BTja7gBeKGFAmvdKRH2+sl5j94+7zsewfoV5
	 NhuHHLYzF6U634DEAtegyQDYhxT+DXt1Hn+b9r/N0M2RyyVLpBSy2lH2qiWegYz6PRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMjbV5Qh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC814606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EMjbV5Qh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EAF91F000D9;
	Tue, 22 Dec 2026 15:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797955009;
	bh=FVLEctDgrIBn4ysyW8aC5Xg8/rNPdFj0cYyjsT+nw6Y=;
	h=From:To:Cc:Subject:Date;
	b=EMjbV5QhM8wjw3gER7X+h/JFiMV+iay8JXsZXWZCf071tqmRTRMoalBY7Y5DV90K8
	 E5VHvpgfvi25DiVCwPjwEqMbV5oybZ0KEqycruK2FgXShjIE54GY18RSnP7ASSdxB5
	 jw7IkcL/lOPu5ovdHmDYkpG1o+Cvby149+VASkvj+/69fMXNYfhHMu8Dmh8ErnITpv
	 6AIJlWNhOy+QHHzfuGUynIKWP7vdJaCEDeSMRRh740UHgSgeYktJq4xyRt+zrnx1tk
	 u6XHjdo1fOvLOkhmlNfJORGfagEsBXP36HTJNWWc35Igv2VEwbKtIlmR3hy6NDuuZ9
	 vn+83IZ5haVfA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Jaewon Jung <jaewon8868@gmail.com>, Rosen Penev <rosenp@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-kernel@vger.kernel.org
Subject: [GIT PULL] probes: Updates for v7.5
Date: Wed, 23 Dec 2026 00:56:46 +0900
Message-ID: <undine-1797955006248075349-584f1073c1626ae8@undined.local>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Linus,


Probes updates for v7.5:

- kprobes: Optprobe queue tracking, trampoline cleanup, and KUnit tests
  * Track the optprobe queue state in struct optimized_kprobe so
    optprobe_queued_*() checks run in O(1) instead of scanning all
    generations' lists under kprobe_mutex.
  * Introduce CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE for the six architectures
    with kprobe-based trampolines, provide a nokprobe_inline stub in
    include/linux/kprobes.h, and remove seven out-of-line dummy stubs.
  * Add KUnit regression tests covering unregistered kretprobe cleanup,
    active kretprobe re-registration, ftrace post_handler ops switching,
    and re-arming an unoptimizing optprobe.

- tracing/probes: Validation, symstr support, and error propagation fixes
  * Allow FETCH_OP_EDATA to be formatted as symstr so function entry
    arguments in return probes can use the symstr type.
  * Reject empty fetch expressions for %pd and %pD upfront before dentry
    argument expansion to avoid out-of-range error positions.
  * Validate trailing characters after the command prefix in kprobe,
    uprobe, and eprobe creation instead of silently ignoring them.
  * Propagate actual helper and registration error codes (such as -ENOMEM
    or -EEXIST) in eprobe and fprobe creation instead of returning -EINVAL.

- uprobes: Use flexible array for xol_area bitmap
  Embed the XOL slot bitmap directly inside struct xol_area instead of
  allocating it separately, simplifying allocation and error cleanup while
  keeping the bitmap zero-initialized.

- selftests/ftrace: Add debugfs requirement suffix
  Add a :debugfs requirement suffix to check debugfs interfaces and use it
  in kprobe_opt_types.tc so the test reports UNSUPPORTED rather than FAIL
  when debugfs is unavailable.

Please pull the latest probes-v7.5 tree, which can be found at:

  git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git
probes-v7.5

Tag SHA1: a0944b85b84d6d1b65f0e281a135ad961a2f6c3e
Head SHA1: 2bfe7e5b87100719a75135550618cd19798bb589


Jaewon Jung (1):
      selftests/ftrace: Add debugfs requirement suffix

Masami Hiramatsu (Google) (7):
      kprobes: Add KUnit test cases for kprobes regressions
      tracing/probes: Allow symstr type for function entry arguments in return probes
      tracing/probes: Reject empty fetch expression for %pd and %pD
      tracing/probes: Validate command prefix in kprobe, uprobe, and eprobe
      tracing/probes: Propagate error codes in eprobe and fprobe creation
      kprobes: Track optprobe queue state in struct optimized_kprobe
      kprobes: Inline dummy arch_trampoline_kprobe() implementations

Rosen Penev (1):
      uprobes: Use flexible array for xol_area bitmap

----
 arch/Kconfig                                       |   6 +
 arch/arc/Kconfig                                   |   1 +
 arch/arm/probes/kprobes/core.c                     |   5 -
 arch/arm64/kernel/probes/kprobes.c                 |   5 -
 arch/csky/kernel/probes/kprobes.c                  |   5 -
 arch/loongarch/kernel/kprobes.c                    |   6 -
 arch/mips/Kconfig                                  |   1 +
 arch/parisc/Kconfig                                |   1 +
 arch/powerpc/Kconfig                               |   1 +
 arch/riscv/kernel/probes/kprobes.c                 |   5 -
 arch/s390/kernel/kprobes.c                         |   6 -
 arch/sh/Kconfig                                    |   1 +
 arch/sparc/Kconfig                                 |   1 +
 arch/x86/kernel/kprobes/core.c                     |   5 -
 include/linux/kprobes.h                            |  23 +++-
 kernel/events/uprobes.c                            |  12 +-
 kernel/kprobes.c                                   | 127 ++++++++++---------
 kernel/trace/trace_eprobe.c                        |  12 +-
 kernel/trace/trace_fprobe.c                        |   4 +-
 kernel/trace/trace_kprobe.c                        |   3 +
 kernel/trace/trace_probe.c                         |  13 +-
 kernel/trace/trace_uprobe.c                        |  12 +-
 lib/tests/test_kprobes.c                           | 139 +++++++++++++++++++++
 tools/testing/selftests/ftrace/test.d/functions    |  10 ++
 .../ftrace/test.d/kprobe/kprobe_opt_types.tc       |   4 +-
 tools/testing/selftests/ftrace/test.d/template     |   1 +
 26 files changed, 286 insertions(+), 123 deletions(-)
---------------------------
diff --git a/arch/Kconfig b/arch/Kconfig
index 1163736de1f9..a1a52e2e00a8 100644
--- a/arch/Kconfig
+++ b/arch/Kconfig
@@ -291,6 +291,12 @@ config HAVE_OPTPROBES
 config HAVE_KPROBES_ON_FTRACE
 	bool
 
+config HAVE_ARCH_TRAMPOLINE_KPROBE
+	bool
+	help
+	  Select this if the architecture implements a kretprobe or rethook
+	  trampoline using a kprobe and provides arch_trampoline_kprobe().
+
 config ARCH_CORRECT_STACKTRACE_ON_KRETPROBE
 	bool
 	help
diff --git a/arch/arc/Kconfig b/arch/arc/Kconfig
index 80e61175bf52..0123274b6adf 100644
--- a/arch/arc/Kconfig
+++ b/arch/arc/Kconfig
@@ -41,6 +41,7 @@ config ARC
 	select HAVE_KERNEL_LZMA
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_REGS_AND_STACK_ACCESS_API
 	select HAVE_MOD_ARCH_SPECIFIC
 	select HAVE_PERF_EVENTS
diff --git a/arch/arm/probes/kprobes/core.c b/arch/arm/probes/kprobes/core.c
index 9fd877c87a38..49fe2a71e67a 100644
--- a/arch/arm/probes/kprobes/core.c
+++ b/arch/arm/probes/kprobes/core.c
@@ -427,11 +427,6 @@ void __kprobes arch_prepare_kretprobe(struct kretprobe_instance *ri,
 	regs->ARM_lr = (unsigned long)&__kretprobe_trampoline;
 }
 
-int __kprobes arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-
 #ifdef CONFIG_THUMB2_KERNEL
 
 static struct undef_hook kprobes_thumb16_break_hook = {
diff --git a/arch/arm64/kernel/probes/kprobes.c b/arch/arm64/kernel/probes/kprobes.c
index 4e0efad5caf2..ff2212ac9e23 100644
--- a/arch/arm64/kernel/probes/kprobes.c
+++ b/arch/arm64/kernel/probes/kprobes.c
@@ -458,11 +458,6 @@ void __kprobes arch_prepare_kretprobe(struct kretprobe_instance *ri,
 	regs->regs[30] = (long)&__kretprobe_trampoline;
 }
 
-int __kprobes arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-
 int __init arch_init_kprobes(void)
 {
 	return 0;
diff --git a/arch/csky/kernel/probes/kprobes.c b/arch/csky/kernel/probes/kprobes.c
index 3c6e5c725d81..938746f7053d 100644
--- a/arch/csky/kernel/probes/kprobes.c
+++ b/arch/csky/kernel/probes/kprobes.c
@@ -401,11 +401,6 @@ void __kprobes arch_prepare_kretprobe(struct kretprobe_instance *ri,
 	regs->lr = (unsigned long) &__kretprobe_trampoline;
 }
 
-int __kprobes arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-
 int __init arch_init_kprobes(void)
 {
 	return 0;
diff --git a/arch/loongarch/kernel/kprobes.c b/arch/loongarch/kernel/kprobes.c
index ddfefea17472..5870ceb6b889 100644
--- a/arch/loongarch/kernel/kprobes.c
+++ b/arch/loongarch/kernel/kprobes.c
@@ -335,9 +335,3 @@ int __init arch_init_kprobes(void)
 {
 	return 0;
 }
-
-int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-NOKPROBE_SYMBOL(arch_trampoline_kprobe);
diff --git a/arch/mips/Kconfig b/arch/mips/Kconfig
index dac3ec5120a3..9c0b721df345 100644
--- a/arch/mips/Kconfig
+++ b/arch/mips/Kconfig
@@ -79,6 +79,7 @@ config MIPS
 	select HAVE_IRQ_TIME_ACCOUNTING
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_LD_DEAD_CODE_DATA_ELIMINATION if !FTRACE_MCOUNT_USE_RECORDMCOUNT
 	select HAVE_MOD_ARCH_SPECIFIC
 	select HAVE_NMI
diff --git a/arch/parisc/Kconfig b/arch/parisc/Kconfig
index 77f67028ad89..85840b4bbe7a 100644
--- a/arch/parisc/Kconfig
+++ b/arch/parisc/Kconfig
@@ -85,6 +85,7 @@ config PARISC
 	select HAVE_ARCH_KGDB
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_DYNAMIC_FTRACE if $(cc-option,-fpatchable-function-entry=1,1)
 	select FTRACE_MCOUNT_USE_PATCHABLE_FUNCTION_ENTRY if DYNAMIC_FTRACE
 	select HAVE_KPROBES_ON_FTRACE
diff --git a/arch/powerpc/Kconfig b/arch/powerpc/Kconfig
index c3b6cd655606..735a8d26b8c4 100644
--- a/arch/powerpc/Kconfig
+++ b/arch/powerpc/Kconfig
@@ -267,6 +267,7 @@ config PPC
 	select HAVE_KPROBES
 	select HAVE_KPROBES_ON_FTRACE
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_LD_DEAD_CODE_DATA_ELIMINATION if HAVE_OBJTOOL_MCOUNT && (!ARCH_USING_PATCHABLE_FUNCTION_ENTRY || (!CC_IS_GCC || GCC_VERSION >= 110100))
 	select HAVE_LIVEPATCH			if HAVE_DYNAMIC_FTRACE_WITH_REGS
 	select HAVE_MOD_ARCH_SPECIFIC
diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
index 9e2afabf94e8..5efa64e19c3d 100644
--- a/arch/riscv/kernel/probes/kprobes.c
+++ b/arch/riscv/kernel/probes/kprobes.c
@@ -363,11 +363,6 @@ int __init arch_populate_kprobe_blacklist(void)
 	return ret;
 }
 
-int __kprobes arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-
 int __init arch_init_kprobes(void)
 {
 	return 0;
diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
index e806b124e4ba..337e4e053285 100644
--- a/arch/s390/kernel/kprobes.c
+++ b/arch/s390/kernel/kprobes.c
@@ -498,9 +498,3 @@ int __init arch_populate_kprobe_blacklist(void)
 	return kprobe_add_area_blacklist((unsigned long)__irqentry_text_start,
 					 (unsigned long)__irqentry_text_end);
 }
-
-int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
-NOKPROBE_SYMBOL(arch_trampoline_kprobe);
diff --git a/arch/sh/Kconfig b/arch/sh/Kconfig
index 5512f446eed1..9d64e16be68d 100644
--- a/arch/sh/Kconfig
+++ b/arch/sh/Kconfig
@@ -51,6 +51,7 @@ config SUPERH
 	select HAVE_KERNEL_XZ
 	select HAVE_KPROBES
 	select HAVE_KRETPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_MIXED_BREAKPOINTS_REGS
 	select HAVE_MOD_ARCH_SPECIFIC if DWARF_UNWINDER
 	select HAVE_NMI
diff --git a/arch/sparc/Kconfig b/arch/sparc/Kconfig
index 742ffff8c37f..993969321d9f 100644
--- a/arch/sparc/Kconfig
+++ b/arch/sparc/Kconfig
@@ -76,6 +76,7 @@ config SPARC64
 	select HAVE_FUNCTION_GRAPH_TRACER
 	select HAVE_KRETPROBES
 	select HAVE_KPROBES
+	select HAVE_ARCH_TRAMPOLINE_KPROBE
 	select HAVE_ARCH_TLB_REMOVE_TABLE
 	select MMU_GATHER_MERGE_VMAS
 	select MMU_GATHER_NO_FLUSH_CACHE
diff --git a/arch/x86/kernel/kprobes/core.c b/arch/x86/kernel/kprobes/core.c
index 133ff20caccd..0abd8740b2c0 100644
--- a/arch/x86/kernel/kprobes/core.c
+++ b/arch/x86/kernel/kprobes/core.c
@@ -1070,8 +1070,3 @@ int __init arch_init_kprobes(void)
 {
 	return 0;
 }
-
-int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
diff --git a/include/linux/kprobes.h b/include/linux/kprobes.h
index e6de7ae55bda..fb9a173337ce 100644
--- a/include/linux/kprobes.h
+++ b/include/linux/kprobes.h
@@ -191,9 +191,17 @@ DECLARE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
 extern void kprobe_busy_begin(void);
 extern void kprobe_busy_end(void);
 
-#ifdef CONFIG_KRETPROBES
+#if defined(CONFIG_KRETPROBES) && defined(CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE)
 /* Check whether @p is used for implementing a trampoline. */
 extern int arch_trampoline_kprobe(struct kprobe *p);
+#else
+static nokprobe_inline int arch_trampoline_kprobe(struct kprobe *p)
+{
+	return 0;
+}
+#endif
+
+#ifdef CONFIG_KRETPROBES
 
 #ifdef CONFIG_KRETPROBE_ON_RETHOOK
 static nokprobe_inline struct kretprobe *get_kretprobe(struct kretprobe_instance *ri)
@@ -258,10 +266,6 @@ static inline void arch_prepare_kretprobe(struct kretprobe *rp,
 					struct pt_regs *regs)
 {
 }
-static inline int arch_trampoline_kprobe(struct kprobe *p)
-{
-	return 0;
-}
 #endif /* CONFIG_KRETPROBES */
 
 /* Markers of '_kprobe_blacklist' section */
@@ -333,12 +337,21 @@ static inline bool is_kprobe_##__name##_slot(unsigned long addr)	\
 DEFINE_INSN_CACHE_OPS(insn);
 
 #ifdef CONFIG_OPTPROBES
+enum optprobe_queue_state {
+	OPTPROBE_QUEUE_NONE = 0,
+	OPTPROBE_QUEUE_OPT,
+	OPTPROBE_QUEUE_UNOPT,
+	OPTPROBE_QUEUE_COOLING,
+	OPTPROBE_QUEUE_FREEING,
+};
+
 /*
  * Internal structure for direct jump optimized probe
  */
 struct optimized_kprobe {
 	struct kprobe kp;
 	struct list_head list;	/* list for optimizing queue */
+	enum optprobe_queue_state queue_state;
 	struct arch_optimized_insn optinsn;
 };
 
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..b8948ecc4e50 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -108,7 +108,6 @@ static LIST_HEAD(delayed_uprobe_list);
  */
 struct xol_area {
 	wait_queue_head_t		wq;		/* if all slots are busy */
-	unsigned long			*bitmap;	/* 0 = free slot */
 
 	struct page			*page;
 	/*
@@ -117,6 +116,7 @@ struct xol_area {
 	 * the vma go away, and we must handle that reasonably gracefully.
 	 */
 	unsigned long			vaddr;		/* Page(s) of instruction slots */
+	unsigned long			bitmap[BITS_TO_LONGS(UINSNS_PER_PAGE)];	/* 0 = free slot */
 };
 
 static void uprobe_warn(struct task_struct *t, const char *msg)
@@ -1780,14 +1780,9 @@ static struct xol_area *__create_xol_area(unsigned long vaddr)
 	if (unlikely(!area))
 		goto out;
 
-	area->bitmap = kcalloc(BITS_TO_LONGS(UINSNS_PER_PAGE), sizeof(long),
-			       GFP_KERNEL);
-	if (!area->bitmap)
-		goto free_area;
-
 	area->page = alloc_page(GFP_HIGHUSER | __GFP_ZERO);
 	if (!area->page)
-		goto free_bitmap;
+		goto free_area;
 
 	area->vaddr = vaddr;
 	init_waitqueue_head(&area->wq);
@@ -1800,8 +1795,6 @@ static struct xol_area *__create_xol_area(unsigned long vaddr)
 		return area;
 
 	__free_page(area->page);
- free_bitmap:
-	kfree(area->bitmap);
  free_area:
 	kfree(area);
  out:
@@ -1842,7 +1835,6 @@ void uprobe_clear_state(struct mm_struct *mm)
 		return;
 
 	put_page(area->page);
-	kfree(area->bitmap);
 	kfree(area);
 }
 
diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index e5867faeac6f..0b59334ec908 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -599,6 +599,28 @@ static bool optprobe_optimizer_busy(void)
 	return optprobe_has_queued_probes() || (optprobe_active_gens_count() > 0);
 }
 
+static inline void optprobe_queue_add(struct optimized_kprobe *op,
+				      struct list_head *head,
+				      enum optprobe_queue_state state)
+{
+	op->queue_state = state;
+	list_add(&op->list, head);
+}
+
+static inline void optprobe_queue_move(struct optimized_kprobe *op,
+				       struct list_head *head,
+				       enum optprobe_queue_state state)
+{
+	op->queue_state = state;
+	list_move(&op->list, head);
+}
+
+static inline void optprobe_queue_del(struct optimized_kprobe *op)
+{
+	op->queue_state = OPTPROBE_QUEUE_NONE;
+	list_del_init(&op->list);
+}
+
 /*
  * Unoptimize (replace a jump with a breakpoint and remove the breakpoint
  * if need) kprobes listed on 'unopt_list'.
@@ -648,14 +670,14 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 			 * (reclaiming is done by do_free_cleaned_kprobes().)
 			 */
 			hlist_del_init_rcu(&op->kp.hlist);
-			list_move(&op->list, free_list);
+			optprobe_queue_move(op, free_list, OPTPROBE_QUEUE_FREEING);
 		} else {
 			/*
 			 * Keep on cooling_list until the quiescence period
 			 * completes so that kprobe_disarmed() remains false and
 			 * unregister_kprobes() does not prematurely free it.
 			 */
-			list_move(&op->list, cooling_list);
+			optprobe_queue_move(op, cooling_list, OPTPROBE_QUEUE_COOLING);
 		}
 	}
 }
@@ -668,7 +690,7 @@ static void do_free_cleaned_kprobes(struct list_head *free_list)
 	list_for_each_entry_safe(op, tmp, free_list, list) {
 		struct kprobe *_p;
 
-		list_del_init(&op->list);
+		optprobe_queue_del(op);
 		if (WARN_ON_ONCE(!kprobe_unused(&op->kp))) {
 			/*
 			 * This must not happen, but if there is a kprobe
@@ -712,8 +734,11 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
 
 		/* Optimization never be done when disarmed */
 		if (!kprobes_all_disarmed && kprobes_allow_optimization &&
-		    !list_empty(&gen->optimizing_list))
+		    !list_empty(&gen->optimizing_list)) {
+			list_for_each_entry(op, &gen->optimizing_list, list)
+				op->queue_state = OPTPROBE_QUEUE_NONE;
 			arch_optimize_kprobes(&gen->optimizing_list);
+		}
 	}
 
 	/* Free cleaned kprobes after quiescence period */
@@ -728,13 +753,15 @@ static void optprobe_finalize_generation(struct optprobe_generation *gen)
 			 * it will be reclaimed after the next quiescence period.
 			 */
 			hlist_del_init_rcu(&op->kp.hlist);
-			list_move(&op->list, &optprobe_gens[optprobe_cur_gen].freeing_list);
+			optprobe_queue_move(op,
+					    &optprobe_gens[optprobe_cur_gen].freeing_list,
+					    OPTPROBE_QUEUE_FREEING);
 			kick_kprobe_optimizer();
 		} else {
 			struct kprobe *_p;
 
 			/* Still in use; now safely disarmed */
-			list_del_init(&op->list);
+			optprobe_queue_del(op);
 			if (!kprobe_disabled(&op->kp)) {
 				optimize_kprobe(&op->kp);
 			} else {
@@ -781,7 +808,8 @@ static bool optprobe_dispatch_generation(void)
 	list_for_each_entry_safe(op, tmp, &gen->cooling_list, list) {
 		if (kprobe_unused(&op->kp)) {
 			hlist_del_init_rcu(&op->kp.hlist);
-			list_move(&op->list, &gen->freeing_list);
+			optprobe_queue_move(op, &gen->freeing_list,
+					    OPTPROBE_QUEUE_FREEING);
 		}
 	}
 
@@ -925,47 +953,20 @@ void wait_for_kprobe_optimizer(void)
 
 bool optprobe_queued_unopt(struct optimized_kprobe *op)
 {
-	struct optimized_kprobe *_op;
-	int i;
-
-	for (i = 0; i < OPTPROBE_GEN_MAX; i++) {
-		list_for_each_entry(_op, &optprobe_gens[i].unoptimizing_list, list) {
-			if (op == _op)
-				return true;
-		}
-	}
-
-	return false;
+	return !list_empty(&op->list) &&
+	       op->queue_state == OPTPROBE_QUEUE_UNOPT;
 }
 
 static bool optprobe_queued_freeing(struct optimized_kprobe *op)
 {
-	struct optimized_kprobe *_op;
-	int i;
-
-	for (i = 0; i < OPTPROBE_GEN_MAX; i++) {
-		list_for_each_entry(_op, &optprobe_gens[i].freeing_list, list) {
-			if (op == _op)
-				return true;
-		}
-	}
-
-	return false;
+	return !list_empty(&op->list) &&
+	       op->queue_state == OPTPROBE_QUEUE_FREEING;
 }
 
 static bool optprobe_queued_cooling(struct optimized_kprobe *op)
 {
-	struct optimized_kprobe *_op;
-	int i;
-
-	for (i = 0; i < OPTPROBE_GEN_MAX; i++) {
-		list_for_each_entry(_op, &optprobe_gens[i].cooling_list, list) {
-			if (op == _op)
-				return true;
-		}
-	}
-
-	return false;
+	return !list_empty(&op->list) &&
+	       op->queue_state == OPTPROBE_QUEUE_COOLING;
 }
 
 /* Optimize kprobe if p is ready to be optimized */
@@ -992,7 +993,7 @@ static void optimize_kprobe(struct kprobe *p)
 	if (op->kp.flags & KPROBE_FLAG_OPTIMIZED) {
 		if (optprobe_queued_unopt(op)) {
 			/* This is under unoptimizing. Just dequeue the probe */
-			list_del_init(&op->list);
+			optprobe_queue_del(op);
 		}
 		return;
 	}
@@ -1003,7 +1004,7 @@ static void optimize_kprobe(struct kprobe *p)
 	}
 
 	if (optprobe_queued_freeing(op))
-		list_del_init(&op->list);
+		optprobe_queue_del(op);
 
 	op->kp.flags |= KPROBE_FLAG_OPTIMIZED;
 
@@ -1014,7 +1015,8 @@ static void optimize_kprobe(struct kprobe *p)
 	if (WARN_ON_ONCE(!list_empty(&op->list)))
 		return;
 
-	list_add(&op->list, &optprobe_gens[optprobe_cur_gen].optimizing_list);
+	optprobe_queue_add(op, &optprobe_gens[optprobe_cur_gen].optimizing_list,
+			   OPTPROBE_QUEUE_OPT);
 	kick_kprobe_optimizer();
 }
 
@@ -1065,9 +1067,11 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 				}
 				if (kprobe_unused(&op->kp)) {
 					hlist_del_init_rcu(&op->kp.hlist);
-					list_move(&op->list, &cur->freeing_list);
+					optprobe_queue_move(op, &cur->freeing_list,
+							    OPTPROBE_QUEUE_FREEING);
 				} else {
-					list_move(&op->list, &cur->cooling_list);
+					optprobe_queue_move(op, &cur->cooling_list,
+							    OPTPROBE_QUEUE_COOLING);
 				}
 				kick_kprobe_optimizer();
 			}
@@ -1082,7 +1086,8 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 					disarmed = true;
 				}
 				hlist_del_init_rcu(&op->kp.hlist);
-				list_move(&op->list, &cur->freeing_list);
+				optprobe_queue_move(op, &cur->freeing_list,
+						    OPTPROBE_QUEUE_FREEING);
 				kick_kprobe_optimizer();
 			}
 		} else if (!optprobe_queued_freeing(op)) {
@@ -1095,7 +1100,8 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 			 * grace period completes.
 			 */
 			op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
-			list_move(&op->list, &cur->cooling_list);
+			optprobe_queue_move(op, &cur->cooling_list,
+					    OPTPROBE_QUEUE_COOLING);
 			kick_kprobe_optimizer();
 		}
 		return disarmed;
@@ -1108,9 +1114,11 @@ static bool unoptimize_kprobe(struct kprobe *p, bool force)
 	if (force) {
 		/* Forcibly update the code: this is a special case */
 		force_unoptimize_kprobe(op);
-		list_add(&op->list, &cur->cooling_list);
+		optprobe_queue_add(op, &cur->cooling_list,
+				   OPTPROBE_QUEUE_COOLING);
 	} else {
-		list_add(&op->list, &cur->unoptimizing_list);
+		optprobe_queue_add(op, &cur->unoptimizing_list,
+				   OPTPROBE_QUEUE_UNOPT);
 	}
 	kick_kprobe_optimizer();
 	return false;
@@ -1141,8 +1149,9 @@ static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 		force_unoptimize_kprobe(op);
 		if (!kprobe_gone(ap))
 			arch_disarm_kprobe(ap);
-		list_move(&op->list,
-			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		optprobe_queue_move(op,
+				    &optprobe_gens[optprobe_cur_gen].cooling_list,
+				    OPTPROBE_QUEUE_COOLING);
 		kick_kprobe_optimizer();
 		return 0;
 	}
@@ -1171,10 +1180,11 @@ static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 	 * rejected it), forcibly fall back to an armed normal breakpoint and
 	 * cool down the detour buffer.
 	 */
-	if (!list_empty(&op->list) && optprobe_queued_unopt(op)) {
+	if (optprobe_queued_unopt(op)) {
 		force_unoptimize_kprobe(op);
-		list_move(&op->list,
-			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		optprobe_queue_move(op,
+				    &optprobe_gens[optprobe_cur_gen].cooling_list,
+				    OPTPROBE_QUEUE_COOLING);
 		kick_kprobe_optimizer();
 	}
 	return 0;
@@ -1190,14 +1200,15 @@ static void kill_optimized_kprobe(struct kprobe *p)
 		if (kprobe_unused(p)) {
 			if (optprobe_queued_unopt(op) || optprobe_queued_cooling(op)) {
 				hlist_del_init_rcu(&op->kp.hlist);
-				list_move(&op->list,
-					  &optprobe_gens[optprobe_cur_gen].freeing_list);
+				optprobe_queue_move(op,
+						    &optprobe_gens[optprobe_cur_gen].freeing_list,
+						    OPTPROBE_QUEUE_FREEING);
 				kick_kprobe_optimizer();
 			} else if (!optprobe_queued_freeing(op)) {
-				list_del_init(&op->list);
+				optprobe_queue_del(op);
 			}
 		} else {
-			list_del_init(&op->list);
+			optprobe_queue_del(op);
 		}
 	}
 	op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
diff --git a/kernel/trace/trace_eprobe.c b/kernel/trace/trace_eprobe.c
index 7ea0d0189a83..71326502734b 100644
--- a/kernel/trace/trace_eprobe.c
+++ b/kernel/trace/trace_eprobe.c
@@ -849,12 +849,18 @@ static int __trace_eprobe_create(int argc, const char *argv[])
 
 	trlog = trace_probe_log_init("event_probe", argc, argv);
 
-	event = strchr(&argv[0][1], ':');
+	if (argv[0][1] != '\0') {
+		if (argv[0][1] != ':') {
+			trace_probe_log_set_index(0);
+			trace_probe_log_err(1, BAD_MAXACT);
+			return -EINVAL;
+		}
+		event = &argv[0][2];
+	}
 	if (event) {
 		gbuf = kmalloc(MAX_EVENT_NAME_LEN, GFP_KERNEL);
 		if (!gbuf)
 			return -ENOMEM;
-		event++;
 		ret = traceprobe_parse_event_name(&event, &group, gbuf,
 						  event - argv[0]);
 		if (ret)
@@ -914,7 +920,7 @@ static int __trace_eprobe_create(int argc, const char *argv[])
 		trace_probe_log_set_index(filter_idx);
 		ret = trace_eprobe_parse_filter(ep, filter_cnt, argv + filter_idx);
 		if (ret)
-			return -EINVAL;
+			return ret;
 	} else
 		ep->filter_str = NULL;
 
diff --git a/kernel/trace/trace_fprobe.c b/kernel/trace/trace_fprobe.c
index 0b8af2c22363..15cb6f3dd5e1 100644
--- a/kernel/trace/trace_fprobe.c
+++ b/kernel/trace/trace_fprobe.c
@@ -1282,7 +1282,7 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 	/* a symbol(or tracepoint) must be specified */
 	ret = parse_symbol_and_return(argc, argv, &symbol, &is_return, is_tracepoint);
 	if (ret < 0)
-		return -EINVAL;
+		return ret;
 
 	trace_probe_log_set_index(0);
 	if (event) {
@@ -1398,7 +1398,7 @@ static int trace_fprobe_create_internal(int argc, const char *argv[],
 			trace_probe_log_err(0, BAD_PROBE_ADDR);
 		else if (ret != -ENOMEM && ret != -EEXIST)
 			trace_probe_log_err(0, FAIL_REG_PROBE);
-		return -EINVAL;
+		return ret;
 	}
 
 	/* 'tf' is successfully registered. To avoid freeing, assign NULL. */
diff --git a/kernel/trace/trace_kprobe.c b/kernel/trace/trace_kprobe.c
index 50c94e7d7358..da80ccd0182a 100644
--- a/kernel/trace/trace_kprobe.c
+++ b/kernel/trace/trace_kprobe.c
@@ -943,6 +943,9 @@ static int trace_kprobe_create_internal(int argc, const char *argv[],
 			trace_probe_log_err(1, MAXACT_TOO_BIG);
 			return -EINVAL;
 		}
+	} else if (argv[0][1] != '\0' && argv[0][1] != ':') {
+		trace_probe_log_err(1, BAD_MAXACT);
+		return -EINVAL;
 	}
 
 	/* try to parse an address. if that fails, try to read the
diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index c249256dea80..5a3a016a318b 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -1962,7 +1962,8 @@ static int finalize_fetch_insn(struct fetch_insn *code,
 		if (!strcmp(parg->type->name, "symstr")) {
 			if (code->op != FETCH_OP_REG && code->op != FETCH_OP_STACK &&
 			    code->op != FETCH_OP_RETVAL && code->op != FETCH_OP_ARG &&
-			    code->op != FETCH_OP_DEREF && code->op != FETCH_OP_TP_ARG) {
+			    code->op != FETCH_OP_DEREF && code->op != FETCH_OP_TP_ARG &&
+			    code->op != FETCH_OP_EDATA) {
 				trace_probe_log_err(ctx->offset + type_offset,
 						    BAD_SYMSTRING);
 				return -EINVAL;
@@ -2437,11 +2438,17 @@ int traceprobe_expand_dentry_args(int argc, const char *argv[], char **buf)
 		if (!tmp)
 			return -ENOMEM;
 
+		arg_len = strlen(argv[i]);
+		tmp[arg_len - 4] = '\0';
 		equal = strchr(tmp, '=');
 		if (equal)
 			*equal = '\0';
-		arg_len = strlen(argv[i]);
-		tmp[arg_len - 4] = '\0';
+		if (*(equal ? equal + 1 : tmp) == '\0') {
+			trace_probe_log_set_index(i + 2);
+			trace_probe_log_err(equal ? equal + 1 - tmp : 0,
+					    BAD_FETCH_ARG);
+			return -EINVAL;
+		}
 		if (argv[i][arg_len - 1] == 'd')
 			ret = snprintf(tmpbuf + used, bufsize - used,
 				       "%s%s+0x0(+0x%zx(%s)):string",
diff --git a/kernel/trace/trace_uprobe.c b/kernel/trace/trace_uprobe.c
index fb7991543db7..9f8f81a36192 100644
--- a/kernel/trace/trace_uprobe.c
+++ b/kernel/trace/trace_uprobe.c
@@ -616,9 +616,6 @@ static int __trace_uprobe_create(int argc, const char **argv)
 		return -E2BIG;
 	}
 
-	if (argv[0][1] == ':')
-		event = &argv[0][2];
-
 	if (!strchr(argv[1], '/'))
 		return -ECANCELED;
 
@@ -631,6 +628,15 @@ static int __trace_uprobe_create(int argc, const char **argv)
 	if (!arg || !isdigit(arg[1]))
 		return -ECANCELED;
 
+	if (argv[0][1] != '\0') {
+		if (argv[0][1] != ':') {
+			trace_probe_log_set_index(0);
+			trace_probe_log_err(1, BAD_MAXACT);
+			return -EINVAL;
+		}
+		event = &argv[0][2];
+	}
+
 	trace_probe_log_set_index(1);	/* filename is the 2nd argument */
 
 	*arg++ = '\0';
diff --git a/lib/tests/test_kprobes.c b/lib/tests/test_kprobes.c
index 06e729e4de05..df3f080b1852 100644
--- a/lib/tests/test_kprobes.c
+++ b/lib/tests/test_kprobes.c
@@ -358,8 +358,136 @@ static void test_stacktrace_on_nested_kretprobe(struct kunit *test)
 }
 #endif /* CONFIG_ARCH_CORRECT_STACKTRACE_ON_KRETPROBE */
 
+/* Test for: kprobes: Fix double free and NULL deref in unregister_kretprobes() */
+static void test_kretprobe_unregistered_cleanup(struct kunit *test)
+{
+	struct kretprobe unreg_rp = {
+		.kp.symbol_name = "kprobe_target",
+	};
+
+	current_test = test;
+
+	/* Unregistering a probe that was never registered must return cleanly */
+	unregister_kretprobe(&unreg_rp);
+
+	/* Double unregister of a valid registered probe */
+	KUNIT_ASSERT_EQ(test, 0, register_kretprobe(&unreg_rp));
+	unregister_kretprobe(&unreg_rp);
+	/* Second unregister must not cause double-free or NULL pointer dereference */
+	unregister_kretprobe(&unreg_rp);
+}
+
+/* Test for: kprobes: Validate re-registration earlier in register_kretprobe() */
+static void test_kretprobe_rereg_by_symbol(struct kunit *test)
+{
+	struct kretprobe test_rp = {
+		.kp.symbol_name = "kprobe_target",
+		.handler = return_handler,
+		.entry_handler = entry_handler,
+	};
+
+	current_test = test;
+	KUNIT_ASSERT_EQ(test, 0, register_kretprobe(&test_rp));
+
+	/* Verify the probe is live and functional */
+	krph_val = 0;
+	target(rand1);
+	KUNIT_EXPECT_EQ(test, krph_val, rand1);
+
+	/*
+	 * Attempt re-registration with symbol_name (with kp.addr cleared).
+	 * Must fail with -EINVAL and NOT destroy the live probe's rethook.
+	 */
+	test_rp.kp.addr = NULL;
+	KUNIT_EXPECT_EQ(test, -EINVAL, register_kretprobe(&test_rp));
+
+	/* The original kretprobe must still be functional */
+	krph_val = 0;
+	target(rand1);
+	KUNIT_EXPECT_EQ(test, krph_val, rand1);
+
+	unregister_kretprobe(&test_rp);
+}
+
 #endif /* CONFIG_KRETPROBES */
 
+#if defined(CONFIG_KPROBES_ON_FTRACE)
+/* Test for: kprobes: Switch ftrace ops when adding probe with post_handler */
+static void test_kprobe_ftrace_post_handler_switch(struct kunit *test)
+{
+	struct kprobe kp_entry = {
+		.symbol_name = "kprobe_target",
+		.pre_handler = kp_pre_handler,
+	};
+	struct kprobe kp_post = {
+		.symbol_name = "kprobe_target",
+		.post_handler = kp_post_handler,
+	};
+	int ret;
+
+	current_test = test;
+
+	/* 1. Register first probe without post_handler (armed with kprobe_ftrace_ops) */
+	KUNIT_ASSERT_EQ(test, 0, register_kprobe(&kp_entry));
+
+	/* 2. Register second probe with post_handler at same IP (must switch ops) */
+	ret = register_kprobe(&kp_post);
+	KUNIT_EXPECT_EQ(test, 0, ret);
+	if (!ret) {
+		/* 3. Execute target function to trigger both */
+		preh_val = 0;
+		posth_val = 0;
+		target(rand1);
+		KUNIT_EXPECT_NE(test, 0, preh_val);
+		KUNIT_EXPECT_NE(test, 0, posth_val);
+
+		/* 4. Unregistering must successfully disarm without -ENOENT */
+		unregister_kprobe(&kp_post);
+	}
+	unregister_kprobe(&kp_entry);
+}
+#endif
+
+#if defined(CONFIG_OPTPROBES) && !IS_MODULE(CONFIG_KPROBES_SANITY_TEST)
+static u32 (*opt_target)(u32 value);
+
+static noinline notrace u32 kprobe_opt_target(u32 value)
+{
+	return (value / div_factor) + 2;
+}
+
+/* Test for: kprobes: Do not overwrite jump instruction when re-arming unoptimizing probe */
+static void test_optprobe_rearm_unoptimizing(struct kunit *test)
+{
+	struct kprobe opt_kp = {
+		.symbol_name = "kprobe_opt_target",
+		.pre_handler = kp_pre_handler,
+	};
+	kprobe_opcode_t jmp_op;
+
+	current_test = test;
+	KUNIT_ASSERT_EQ(test, 0, register_kprobe(&opt_kp));
+
+	/* Allow background optimizer thread to jump-optimize the probe */
+	wait_for_kprobe_optimizer();
+	jmp_op = READ_ONCE(*opt_kp.addr);
+
+	/* Temporarily disable probe (queues on unoptimizing_list, leaves jump) */
+	KUNIT_EXPECT_EQ(test, 0, disable_kprobe(&opt_kp));
+
+	/* Immediately re-enable (re-arm) before optimizer thread unoptimizes */
+	KUNIT_EXPECT_EQ(test, 0, enable_kprobe(&opt_kp));
+
+	/* Verify jump opcode was not overwritten by a breakpoint on re-arm */
+	KUNIT_EXPECT_EQ(test, jmp_op, READ_ONCE(*opt_kp.addr));
+	preh_val = 0;
+	opt_target(rand1);
+	KUNIT_EXPECT_NE(test, 0, preh_val);
+
+	unregister_kprobe(&opt_kp);
+}
+#endif
+
 static int kprobes_test_init(struct kunit *test)
 {
 	KP_CLEAR(kp);
@@ -380,6 +508,9 @@ static int kprobes_test_init(struct kunit *test)
 	stacktrace_target = kprobe_stacktrace_target;
 	internal_target = kprobe_stacktrace_internal_target;
 	stacktrace_driver = kprobe_stacktrace_driver;
+#if defined(CONFIG_OPTPROBES) && !IS_MODULE(CONFIG_KPROBES_SANITY_TEST)
+	opt_target = kprobe_opt_target;
+#endif
 	rand1 = get_random_u32_above(div_factor);
 	return 0;
 }
@@ -391,10 +522,18 @@ static struct kunit_case kprobes_testcases[] = {
 #ifdef CONFIG_KRETPROBES
 	KUNIT_CASE(test_kretprobe),
 	KUNIT_CASE(test_kretprobes),
+	KUNIT_CASE(test_kretprobe_unregistered_cleanup),
+	KUNIT_CASE(test_kretprobe_rereg_by_symbol),
 #ifdef CONFIG_ARCH_CORRECT_STACKTRACE_ON_KRETPROBE
 	KUNIT_CASE(test_stacktrace_on_kretprobe),
 	KUNIT_CASE(test_stacktrace_on_nested_kretprobe),
 #endif
+#endif
+#if defined(CONFIG_KPROBES_ON_FTRACE)
+	KUNIT_CASE(test_kprobe_ftrace_post_handler_switch),
+#endif
+#if defined(CONFIG_OPTPROBES) && !IS_MODULE(CONFIG_KPROBES_SANITY_TEST)
+	KUNIT_CASE(test_optprobe_rearm_unoptimizing),
 #endif
 	{}
 };
diff --git a/tools/testing/selftests/ftrace/test.d/functions b/tools/testing/selftests/ftrace/test.d/functions
index 826141e299e5..3cf8ac5fb4d4 100644
--- a/tools/testing/selftests/ftrace/test.d/functions
+++ b/tools/testing/selftests/ftrace/test.d/functions
@@ -145,6 +145,7 @@ check_requires() { # Check required files and tracers
 	p=${i%:program}
         r=${i%:README}
         t=${i%:tracer}
+	d=${i%:debugfs}
 	if [ "$p" != "$i" ]; then
 	    if ! which "$p" ; then
                 echo "Required program $p is not found."
@@ -166,6 +167,15 @@ check_requires() { # Check required files and tracers
                 echo "Required feature pattern \"$r\" is not in README."
                 exit_unsupported
             fi
+	elif [ "$d" != "$i" ]; then
+	    DEBUGFS_DIR=$(awk '$3 == "debugfs" { print $2; exit }' /proc/mounts)
+	    if [ -z "$DEBUGFS_DIR" ]; then
+		echo "Required filesystem debugfs is not mounted."
+		exit_unsupported
+	    elif [ ! -e "$DEBUGFS_DIR/$d" ]; then
+		echo "Required debugfs interface $d doesn't exist."
+		exit_unsupported
+	    fi
         elif [ ! -e "$i" ]; then
             echo "Required feature interface $i doesn't exist."
             exit_unsupported
diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_opt_types.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_opt_types.tc
index 9f5d99328086..25f7192f887b 100644
--- a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_opt_types.tc
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_opt_types.tc
@@ -2,7 +2,7 @@
 # SPDX-License-Identifier: GPL-2.0-or-later
 # Copyright (C) 2023 Akanksha J N, IBM corporation
 # description: Register/unregister optimized probe
-# requires: kprobe_events
+# requires: kprobe_events kprobes/list:debugfs
 
 case `uname -m` in
 x86_64)
@@ -22,7 +22,7 @@ for i in `seq 0 255`; do
         echo  "p:testprobe $FUNCTION_FORK+${i}" > kprobe_events || continue
         echo 1 > events/kprobes/enable || continue
         (echo "forked")
-	PROBE=$(grep $FUNCTION_FORK /sys/kernel/debug/kprobes/list)
+	PROBE=$(grep $FUNCTION_FORK "$DEBUGFS_DIR/kprobes/list")
         echo 0 > events/kprobes/enable
         echo > kprobe_events
 	if echo $PROBE | grep -q OPTIMIZED; then
diff --git a/tools/testing/selftests/ftrace/test.d/template b/tools/testing/selftests/ftrace/test.d/template
index 2cd8947edf72..d4a2500498f6 100644
--- a/tools/testing/selftests/ftrace/test.d/template
+++ b/tools/testing/selftests/ftrace/test.d/template
@@ -5,6 +5,7 @@
 # The required tracer needs :tracer suffix, e.g. function:tracer
 # The required README string needs :README suffix, e.g. "x8/16/32/64":README
 # and the README string is treated as a fixed-string instead of regexp pattern.
+# The required debugfs interface needs :debugfs suffix, e.g. kprobes/list:debugfs
 # you have to add ".tc" extention for your testcase file
 # Note that all tests are run with "errexit" option.
 

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

