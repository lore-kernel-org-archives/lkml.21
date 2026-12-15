Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318388;
	b=LXBocYwn8du8zwEmCUJJfIBuDQz8WN+RB/IekPyApjfFyd8PRlmcYARexVacjnGL8Vk0
	 MaJi4rPJSpUd2ld4ipEWU/tYmfxWsZGrnfj9qilZlosXQeh7zRwoTWrQneba1OP128yVe
	 TTh8aLbd89tJrO3vCznBhjkM8I/yO2JaKWuqfiNzzK6PsoAOJzhDiCXXUISuuCvDQOkXR
	 +Y50Gj52Ru8GlOZg8rOROJsCcspFZe7hYgNCifrtT6bhuP1c+4PYLuvW2tcUqlH7095V3
	 FH8uEVQ08JT88QJKWi5W+IWATkN9ts3NVQeu/pUYr+lzbxbFhLnd8qVLkMn2JQO9KfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318388;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=BAbukoo/nRrdeftUZd8Mf96ZaKKj3r5JCLp5Oor8l3g=;
	b=0DLzNJHiRd6hmqqYkH03dpTUIIKztqx3Ug7UQ+QG+ZlJ11cy/87VuAGXi7dU5Ta+UhBP
	 9pLJhNua3VyfD2IFlePnnF2lFr6k/FaXopl1kMRhjCWO68lkv1v8vAIaWiwCnOtttVeMS
	 /EMNUsZszVFh/PHzipcq6Z20cNxcjBG3EcYY5lIvjyXU5Gi327Wm+uwY/pjyg1e4rqsss
	 ci4UFRCqvkJFIcqrfp0Gr2uKVwbWQifQBlF+pobd8emkMYbUjrg8gRfyRHhzhTN1ORpoU
	 E0LUrBwYBQZqQc46Jn4rK3m2XQBBITzaDuiqrSBEjifktxTK1TGZU4P77Mey2iJrWTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FD12606A32F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Cx_9Lr5iBr6KQoAA--.5983S3;
	Tue, 15 Dec 2026 15:06:19 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxg8zg5iBr0yA9AA--.26215S4;
	Tue, 15 Dec 2026 15:06:16 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/2] LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()
Date: Tue, 15 Dec 2026 15:06:07 +0800
Message-ID: <20261215070607.28522-3-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261215070607.28522-1-yangtiezhu@loongson.cn>
References: <20261215070607.28522-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxg8zg5iBr0yA9AA--.26215S4
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW3AF1xJrykWw17WFykXF4xAFc_yoW7CryfpF
	ZxZrn7KrWkGr1DW3W3Gw1UAa13tr9Y9w47W3y0y34Fvws0grWFqrn2ywnFqFW5K3s8XFyS
	qr1Fv3WS9F45J3XCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU9Yb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1q
	6rW5McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64
	vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_
	Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxU4AhLUUUUU

This partially reverts commit f087903018e3 ("LoongArch: Only send
SIGTRAP signal if necessary in do_watch()"), removing the redundant
need_sigtrap variable and moving the ptrace SIGTRAP delivery into
the TIF_SINGLESTEP branch where it is actually needed to notify the
debugger after a single-step exception.

Previously, the main aim of adding attr.sigtrap checks was to avoid
forcing a SIGTRAP signal when attr.sigtrap is 0 so that normal perf
tests could run properly.

However, it mistakenly assumed that perf_bp_event() would not send
a signal when attr.sigtrap is 1, which led to adding the redundant
checks in breakpoint_handler() and watchpoint_handler().

The signals are already properly delivered through the functions
{breakpoint,watchpoint}_handler() -> perf_bp_event() in the else
branch (which handles hardware breakpoints and watchpoints):

(1) For ptrace breakpoints and watchpoints, ptrace_hbptriggered()
calls force_sig_ptrace_errno_trap() to send SIGTRAP with si_code
TRAP_HWBKPT.
(2) For perf events with attr.sigtrap set, send_sig_perf() sends
SIGTRAP with si_code TRAP_PERF.

Sending an extra SIGTRAP with si_code SI_KERNEL in do_watch() for
the else branch is redundant, and breaks perf_event semantics by
delivering unexpected si_code SI_KERNEL instead of TRAP_PERF,
causing the BPF selftest "perf_skip" to fail.

Remove the redundant attr.sigtrap handling, and only send SIGTRAP
for ptrace single-step in do_watch().

Before:
  $ sudo ./test_progs -t perf_skip
  ...
  handle_sigtrap:FAIL:si_code unexpected si_code: actual 128 != expected 6
  ...
  Summary: 0/0 PASSED, 0 SKIPPED, 1/0 FAILED

After:
  $ sudo ./test_progs -t perf_skip
  ...
  Summary: 1/0 PASSED, 0 SKIPPED, 0/0 FAILED

Cc: stable@vger.kernel.org
Fixes: f087903018e3 ("LoongArch: Only send SIGTRAP signal if necessary in do_watch()")
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/include/asm/hw_breakpoint.h |  4 ++--
 arch/loongarch/kernel/hw_breakpoint.c      | 18 ++----------------
 arch/loongarch/kernel/traps.c              | 12 +++++-------
 3 files changed, 9 insertions(+), 25 deletions(-)

diff --git a/arch/loongarch/include/asm/hw_breakpoint.h b/arch/loongarch/include/asm/hw_breakpoint.h
index f4478936787d..c8a9aa264080 100644
--- a/arch/loongarch/include/asm/hw_breakpoint.h
+++ b/arch/loongarch/include/asm/hw_breakpoint.h
@@ -116,8 +116,8 @@ extern void arch_uninstall_hw_breakpoint(struct perf_event *bp);
 extern int hw_breakpoint_slots(int type);
 extern void hw_breakpoint_pmu_read(struct perf_event *bp);
 
-bool breakpoint_handler(struct pt_regs *regs);
-bool watchpoint_handler(struct pt_regs *regs);
+void breakpoint_handler(struct pt_regs *regs);
+void watchpoint_handler(struct pt_regs *regs);
 
 #ifdef CONFIG_HAVE_HW_BREAKPOINT
 extern void ptrace_hw_copy_thread(struct task_struct *task);
diff --git a/arch/loongarch/kernel/hw_breakpoint.c b/arch/loongarch/kernel/hw_breakpoint.c
index df149ff06dd5..ad677c985a38 100644
--- a/arch/loongarch/kernel/hw_breakpoint.c
+++ b/arch/loongarch/kernel/hw_breakpoint.c
@@ -485,11 +485,10 @@ NOKPROBE_SYMBOL(update_bp_registers);
 /*
  * Debug exception handlers.
  */
-bool breakpoint_handler(struct pt_regs *regs)
+void breakpoint_handler(struct pt_regs *regs)
 {
 	int i;
 	unsigned int clear_mask = 0;
-	bool need_sigtrap = false;
 	struct perf_event *bp, **slots;
 
 	slots = this_cpu_ptr(bp_on_reg);
@@ -499,27 +498,20 @@ bool breakpoint_handler(struct pt_regs *regs)
 			bp = slots[i];
 			if (bp == NULL)
 				continue;
-
 			perf_bp_event(bp, regs);
-			if (bp->attr.sigtrap)
-				need_sigtrap = true;
-
 			clear_mask |= (0x1 << i);
 		}
 	}
 
 	if (clear_mask)
 		csr_write32(clear_mask | CSR_FWPS_SKIP, LOONGARCH_CSR_FWPS);
-
-	return need_sigtrap;
 }
 NOKPROBE_SYMBOL(breakpoint_handler);
 
-bool watchpoint_handler(struct pt_regs *regs)
+void watchpoint_handler(struct pt_regs *regs)
 {
 	int i;
 	unsigned int clear_mask = 0;
-	bool need_sigtrap = false;
 	struct perf_event *wp, **slots;
 
 	slots = this_cpu_ptr(wp_on_reg);
@@ -529,19 +521,13 @@ bool watchpoint_handler(struct pt_regs *regs)
 			wp = slots[i];
 			if (wp == NULL)
 				continue;
-
 			perf_bp_event(wp, regs);
-			if (wp->attr.sigtrap)
-				need_sigtrap = true;
-
 			clear_mask |= (0x1 << i);
 		}
 	}
 
 	if (clear_mask)
 		csr_write32(clear_mask | CSR_MWPS_SKIP, LOONGARCH_CSR_MWPS);
-
-	return need_sigtrap;
 }
 NOKPROBE_SYMBOL(watchpoint_handler);
 
diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 20ce2c8d77a1..f79e13706456 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -815,8 +815,6 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs)
 #ifndef CONFIG_HAVE_HW_BREAKPOINT
 	pr_warn("Hardware watch point handler not implemented!\n");
 #else
-	bool need_sigtrap = !!current->ptrace;
-
 	if (kgdb_breakpoint_handler(regs))
 		goto out;
 
@@ -852,13 +850,13 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs)
 				goto out;
 			}
 		}
+
+		if (current->ptrace)
+			force_sig(SIGTRAP);
 	} else {
-		need_sigtrap |= breakpoint_handler(regs);
-		need_sigtrap |= watchpoint_handler(regs);
+		breakpoint_handler(regs);
+		watchpoint_handler(regs);
 	}
-
-	if (need_sigtrap)
-		force_sig(SIGTRAP);
 out:
 #endif
 	irqentry_exit(regs, state);
-- 
2.42.0

