Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.224
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833989;
	b=2edzeXwGuKFyfhDxS0ABbANlJ7aLp8d+Cbz7g3asmoaM3hT0YxeCe45lJhe1Wn4Oeb/u
	 TkWlOEvgOYcLAN1C+88I5sP338+jp+pLTVmr7ChDurEFQItg31dmGBNnuWXKfyUAdDqh+
	 CZN3OzkjcOmG+wD6vnd9OYVJfqgOpAB/GnhuHJG18DkThV8j3OxB42aC03wIzAe46tBQA
	 TCE2axL9n3dmqn/9jYWzS7tqsIBTTAl5mGMyzbaNKY2K7qw3m/jqfn+6vxz9VedNRAv/r
	 S3Vbluw6FZnsZ+Dg7TOkzW1rqcRteBA5lqUHPBT2PcMcUhKtmx1j8XzxlFRxpjAC9iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833989;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=YhCm9xgOzFjOjplfB+kGj5befM5TH/G+kqjQO7+xfh4=;
	b=25sjkwAlk78HxRThO3+tJnYEyTINUAEIPS6mBwI/ccQnXsUN/HoF2Zb8yz6LbIuE1oe3
	 DSyZqzqRuupEJ4ZYZX1zW8CHgcaJw1+Cm1nGEsh5n92OlDmEJUHobSXu5mUgSH0or2gUH
	 keiiWda5I8osYGwCOWmkceDnft3YI8uBz6mBKOoiI3OWLhSJzWnh+VXV+JGnegj1H20oo
	 xl5/PFJ5KLPTjTQOz3MiGT6/xeWBtGIWrlzBsOUomJ/8yt3Ep6rsI8XgcVt7uNqBBMVLD
	 wWcAi7xvxK5nl19HDBZIgCSLUdavzY+C+oB97YGy6y0AbhQwaD3VMu9GvdkjAMz8eog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=tYdNxUq1;
	arc=none smtp.remote-ip=113.46.200.224
Received: from canpmsgout09.his.huawei.com (canpmsgout09.his.huawei.com [113.46.200.224])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B92606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1B92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=tYdNxUq1
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=YhCm9xgOzFjOjplfB+kGj5befM5TH/G+kqjQO7+xfh4=;
	b=tYdNxUq1vepCsLO7hZgHCBCj+MHHT8CCRCL8OAYqmBx6tInArQp2Zp7Vz4ap7/nAY5KNd4R1M
	jU/dVUYDdfdIAAvg3g3Cr3xB6Pd6/HUsqkjaDkqp+JTSoi1GrPFFFQ4QPmo7suibbZW5Mg5kCpV
	CJIyFNfgcKiYLceYy2Va7vo=
Received: from mail.maildlp.com (unknown [172.19.163.163])
	by canpmsgout09.his.huawei.com (SkyGuard) with ESMTPS id 4jt7NV2cbGz1cyQl;
	Mon, 21 Dec 2026 14:18:02 +0800 (CST)
Received: from kwepemk200008.china.huawei.com (unknown [7.202.194.74])
	by mail.maildlp.com (Postfix) with ESMTPS id 2821740588;
	Mon, 21 Dec 2026 14:19:44 +0800 (CST)
Received: from huawei.com (10.90.53.73) by kwepemk200008.china.huawei.com
 (7.202.194.74) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 21 Dec
 2026 14:19:43 +0800
From: Jinjie Ruan <ruanjinjie@huawei.com>
To: <catalin.marinas@arm.com>, <will@kernel.org>, <mark.rutland@arm.com>,
	<kevin.brodsky@arm.com>, <linusw@kernel.org>, <james.morse@arm.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>
CC: <ruanjinjie@huawei.com>
Subject: [PATCH v15] arm64: Use generic TIF bits for common thread flags
Date: Mon, 21 Dec 2026 14:20:01 +0800
Message-ID: <20261221062001.1790731-1-ruanjinjie@huawei.com>
X-Mailer: git-send-email 2.34.1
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems100001.china.huawei.com (7.221.188.238) To
 kwepemk200008.china.huawei.com (7.202.194.74)

Use the generic TIF bits defined in <asm-generic/thread_info_tif.h> for
standard thread flags (TIF_SIGPENDING, TIF_NEED_RESCHED, TIF_NOTIFY_RESUME,
TIF_RESTORE_SIGMASK, etc.) instead of defining them locally.

Arm64-specific bits (TIF_FOREIGN_FPSTATE, TIF_MTE_ASYNC_FAULT, TIF_SVE,
TIF_SSBD, etc.) are renumbered to start at bit 16 to avoid conflicts.

This enables RSEQ optimizations which require CONFIG_HAVE_GENERIC_TIF_BITS
combined with the generic entry infrastructure (already used by arm64).

By the way, remove TIF_FREEZE because this flag became unused since
commit d88e4cb67197 ("freezer: remove now unused TIF_FREEZE").

With CONFIG_RSEQ_SLICE_EXTENSION=y, the rseq slice extension selftest
passes in a Firecracker microVM (KVM, pinned vCPUs) with 2, 4 and 8
vCPUs (3 runs each):

        # ./run_timeslice_test.sh
        TAP version 13
        1..3
        # Starting 3 tests from 3 test cases.
        #  RUN           slice_ext.n2_2_50.slice_test ...
        # Total          1870468
        # Success        1839771
        # Yielded          30603
        # Aborted              0
        # Scheduled           94
        # Raced                1
        #            OK  slice_ext.n2_2_50.slice_test
        ok 1 slice_ext.n2_2_50.slice_test
        #  RUN           slice_ext.n50_2_50.slice_test ...
        # Total            78696
        # Success          46447
        # Yielded          31022
        # Aborted              0
        # Scheduled         1227
        # Raced                4
        #            OK  slice_ext.n50_2_50.slice_test
        ok 2 slice_ext.n50_2_50.slice_test
        #  RUN           slice_ext.n2_2_50_no_yield.slice_test ...
        # Total          1845725
        # Success        1812030
        # Yielded              0
        # Aborted          33612
        # Scheduled           83
        # Raced                0
        #            OK  slice_ext.n2_2_50_no_yield.slice_test
        ok 3 slice_ext.n2_2_50_no_yield.slice_test
        # PASSED: 3 / 3 tests passed.
        # Totals: pass:3 fail:0 xfail:0 xpass:0 skip:0 error:0

Cc: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Kevin Brodsky <kevin.brodsky@arm.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>
Acked-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
---
Changes in v15:
- Drop "s390: Rename TIF_SINGLE_STEP to TIF_SINGLESTEP" and
  "asm-generic: Move TIF_SINGLESTEP to generic TIF bits"; keep
  TIF_SINGLESTEP arm64-specific (Mark Rutland).
- Drop "selftests: sud_test: Support aarch64"; it is posted with the
  Syscall User Dispatch series.
- Rebased on arm64 for-next/entry.
- Add rseq slice extension selftest results in a Firecracker microVM
  at 2, 4 and 8 vCPUs.
- Link to v14: https://lore.kernel.org/all/20260320104222.1381274-1-ruanjinjie@huawei.com/
---
 arch/arm64/Kconfig                   |  1 +
 arch/arm64/include/asm/thread_info.h | 61 ++++++++++++----------------
 2 files changed, 27 insertions(+), 35 deletions(-)

diff --git a/arch/arm64/Kconfig b/arch/arm64/Kconfig
index 860d8ae035de..e09a97715ad5 100644
--- a/arch/arm64/Kconfig
+++ b/arch/arm64/Kconfig
@@ -200,6 +200,7 @@ config ARM64
 	select HAVE_BUILDTIME_MCOUNT_SORT
 	select HAVE_EFFICIENT_UNALIGNED_ACCESS
 	select HAVE_EXIT_THREAD
+	select HAVE_GENERIC_TIF_BITS
 	select HAVE_GUP_FAST
 	select HAVE_FTRACE_GRAPH_FUNC
 	select HAVE_FUNCTION_TRACER
diff --git a/arch/arm64/include/asm/thread_info.h b/arch/arm64/include/asm/thread_info.h
index 855c8fd13f81..e406a0fd606a 100644
--- a/arch/arm64/include/asm/thread_info.h
+++ b/arch/arm64/include/asm/thread_info.h
@@ -57,42 +57,33 @@ void arch_setup_new_exec(void);
 
 #endif
 
-#define TIF_SIGPENDING		0	/* signal pending */
-#define TIF_NEED_RESCHED	1	/* rescheduling necessary */
-#define TIF_NEED_RESCHED_LAZY	2	/* Lazy rescheduling needed */
-#define TIF_NOTIFY_RESUME	3	/* callback before returning to user */
-#define TIF_FOREIGN_FPSTATE	4	/* CPU's FP state is not current's */
-#define TIF_UPROBE		5	/* uprobe breakpoint or singlestep */
-#define TIF_MTE_ASYNC_FAULT	6	/* MTE Asynchronous Tag Check Fault */
-#define TIF_NOTIFY_SIGNAL	7	/* signal notifications exist */
-#define TIF_PATCH_PENDING	13	/* pending live patching update */
-#define TIF_MEMDIE		18	/* is terminating due to OOM killer */
-#define TIF_FREEZE		19
-#define TIF_RESTORE_SIGMASK	20
-#define TIF_SINGLESTEP		21
-#define TIF_32BIT		22	/* 32bit process */
-#define TIF_SVE			23	/* Scalable Vector Extension in use */
-#define TIF_SVE_VL_INHERIT	24	/* Inherit SVE vl_onexec across exec */
-#define TIF_SSBD		25	/* Wants SSB mitigation */
-#define TIF_TAGGED_ADDR		26	/* Allow tagged user addresses */
-#define TIF_SME			27	/* SME in use */
-#define TIF_SME_VL_INHERIT	28	/* Inherit SME vl_onexec across exec */
-#define TIF_KERNEL_FPSTATE	29	/* Task is in a kernel mode FPSIMD section */
-#define TIF_TSC_SIGSEGV		30	/* SIGSEGV on counter-timer access */
-#define TIF_LAZY_MMU_PENDING	31	/* Ops pending for lazy mmu mode exit */
+/*
+ * Tell the generic TIF infrastructure which bits arm64 supports
+ */
+#define HAVE_TIF_NEED_RESCHED_LAZY
+#define HAVE_TIF_RESTORE_SIGMASK
+
+#include <asm-generic/thread_info_tif.h>
+
+#define TIF_FOREIGN_FPSTATE	16	/* CPU's FP state is not current's */
+#define TIF_MTE_ASYNC_FAULT	17	/* MTE Asynchronous Tag Check Fault */
+#define TIF_SINGLESTEP		18	/* Single stepping active */
+#define TIF_32BIT		19	/* 32bit process */
+#define TIF_SVE			20	/* Scalable Vector Extension in use */
+#define TIF_SVE_VL_INHERIT	21	/* Inherit SVE vl_onexec across exec */
+#define TIF_SSBD		22	/* Wants SSB mitigation */
+#define TIF_TAGGED_ADDR		23	/* Allow tagged user addresses */
+#define TIF_SME			24	/* SME in use */
+#define TIF_SME_VL_INHERIT	25	/* Inherit SME vl_onexec across exec */
+#define TIF_KERNEL_FPSTATE	26	/* Task is in a kernel mode FPSIMD section */
+#define TIF_TSC_SIGSEGV		27	/* SIGSEGV on counter-timer access */
+#define TIF_LAZY_MMU_PENDING	28	/* Ops pending for lazy mmu mode exit */
 
-#define _TIF_SIGPENDING		(1 << TIF_SIGPENDING)
-#define _TIF_NEED_RESCHED	(1 << TIF_NEED_RESCHED)
-#define _TIF_NEED_RESCHED_LAZY	(1 << TIF_NEED_RESCHED_LAZY)
-#define _TIF_NOTIFY_RESUME	(1 << TIF_NOTIFY_RESUME)
-#define _TIF_FOREIGN_FPSTATE	(1 << TIF_FOREIGN_FPSTATE)
-#define _TIF_PATCH_PENDING	(1 << TIF_PATCH_PENDING)
-#define _TIF_UPROBE		(1 << TIF_UPROBE)
-#define _TIF_32BIT		(1 << TIF_32BIT)
-#define _TIF_SVE		(1 << TIF_SVE)
-#define _TIF_MTE_ASYNC_FAULT	(1 << TIF_MTE_ASYNC_FAULT)
-#define _TIF_NOTIFY_SIGNAL	(1 << TIF_NOTIFY_SIGNAL)
-#define _TIF_TSC_SIGSEGV	(1 << TIF_TSC_SIGSEGV)
+#define _TIF_FOREIGN_FPSTATE	BIT(TIF_FOREIGN_FPSTATE)
+#define _TIF_32BIT		BIT(TIF_32BIT)
+#define _TIF_SVE		BIT(TIF_SVE)
+#define _TIF_MTE_ASYNC_FAULT	BIT(TIF_MTE_ASYNC_FAULT)
+#define _TIF_TSC_SIGSEGV	BIT(TIF_TSC_SIGSEGV)
 
 #ifdef CONFIG_SHADOW_CALL_STACK
 #define INIT_SCS							\
-- 
2.34.1

