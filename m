Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886507;
	b=DTVvCa+oBs7Fem1bZKmL2Jby1USLq8vtVDLgDpUx0rTY+LssDUTpjUfscrgsU3J6Ytt2
	 q7z9ycgat3wlUVu/UQWTFEpSvHy/vJeGJ9sKvqvGUVRU39R9pUphNKe5J3i/OApnwWVkZ
	 xN9bUJl7IMlUF6/+DL0kC6pOZ8zv7chiLhcP/BocJMk5xLU58pH5PC8v9fLRx82vjpzKk
	 bDbiCzGRaxpBGDGxM6vlQ2m/fxoaurgzTdhfum7zsLvrqdGy0JbSo2y9DgPjBZE/xxJhM
	 iopXkX11L9h0dIZN3BdUGRSGyyv4Z2aenssQ36bTsbSg04PU5GjsGOUm3frK6uCfbKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886507;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=2VbG2cr5M5aU3Gx5u6Bl5HDCcGdSwxFpgLtnQjC9T4k=;
	b=OxlP7cUMvMBybOnotHvhzErblnBW/GUNAwHSWxGNBUkYBtxWDlolg97V0Dgfw6USWESo
	 tr11/9KOTC8yJnlRHQvR2AT0nDqMl8+QqKadqQWbAj/9tmytqlYpjqQAmFAFT6HaM8Dl3
	 GfKvgACNV/t7PtKPzj/WaHoPm8ONbeNesGF0dLPIIX/srSqntoMVygaqKwOwzR9Juwzuh
	 ENrhz1Bj1Qdd8RNfiJWDmvBuH0y7Y/e8UohrFSK73h7CU6b5mOWiIM14y3d51+529nOM+
	 HCNQqUVXC8ngxAM/523TeX8OMHaWq3iShecLnNy7FF9P54qETGWSh1z0kVDl/BxYIgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A60B606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A60B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8Cxf9PgTxpr+00nAA--.43605S3;
	Thu, 10 Dec 2026 15:08:16 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJAx3c7fTxprMHU7AA--.50412S2;
	Thu, 10 Dec 2026 15:08:15 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: George Guo <guodongtai@kylinos.cn>,
	loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()
Date: Thu, 10 Dec 2026 15:08:14 +0800
Message-ID: <20261210070814.7447-1-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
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
X-CM-TRANSID:qMiowJAx3c7fTxprMHU7AA--.50412S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoW3AF1xJrykWw17AF43Ar4DWrX_yoW7ZF4kpF
	ZxZrn7KrWkGr1DW3W3Gw1UAa1ayr9Y9w47W3y0y34YvwsIgryFqrn2ywnFqFW5K3s5Xa4S
	qr1Fv3WS9F45J3XCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU8zwZ7UUUUU==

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
v3:
  - Based on the latest loongarch-next tree.
  - Move SIGTRAP delivery into the TIF_SINGLESTEP branch.
  - Update the subject and commit message accordingly.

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
index 790db6c1926e..6e32f338d6cf 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -821,8 +821,6 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs)
 #ifndef CONFIG_HAVE_HW_BREAKPOINT
 	pr_warn("Hardware watch point handler not implemented!\n");
 #else
-	bool need_sigtrap = !!current->ptrace;
-
 	if (kgdb_breakpoint_handler(regs))
 		goto out;
 
@@ -858,13 +856,13 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs)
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

