Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655991;
	b=KLvCouy84zGvtvQGd+tlOtzKzTi6VDI/FfhmqsfagAXjtIS1bXUL9Hb79Vume4PeDJBr
	 Cx+hTnMGFAIL8NJg382jpUGodHV1SCMJJDiHH+DUXAeSCHJg44zto98T5iobhkDCYzHY9
	 UQeRukHCZ65OzCoyExfFnlnFYirkzEhEWdKN+1ovg2dPZT43S02OvLX9b6V6hxZ/Y5h4p
	 bADmDHGKLa+iK0kS4yJA9Uh8bIvlEi3UcqaMV9m4diImqEpjOLB9IBTQS/C6uaobsC/UC
	 EHwn7A0Hr9dbUvHhq/f4G63WBjRTxg6Vnf9bH9PwOHo5UJqhhxT8uEL9KWg/UKflywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655991;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Content-Type:
	 Date:X-Original-From:X-Lms-Return-Path:To:Cc:Received:In-Reply-To:
	 Message-Id:Mime-Version:References:X-Mailer:From:Subject;
	bh=qHXTKQqjyPJrselljzzK+d867q1o+kIXQ8SHQxCN2GI=;
	b=Qy4IVVg/eP4dbCRkbndv+0d9RIRhIU9e7OuRymhwtMfgvyLSpzKTswtm95e+RN+hiF+y
	 D9jC88YtHdKh79FUkk+CrLmC4Klher6Ha0dT7Nwm7hgqqMvnKjzTNGmYEajh+bXnfD5TK
	 qfTjJhlpZg4MRRe7ODWEVkzQO5KtsArKpFpi+wA12av3X7DN4qCGWiSyrmwsdXQriLbTh
	 +wkOUSJ0TvTO6Skisn5hwDXPfYCBSVJVw0hhk3FCMY333F1E0MBtcVNaxhdjYhx9TeR0g
	 5KDHVb8OZWoDQ+2SoMhzYD4sJj7wCJac02hdphfAJEyPpj4TLSCY/DVk02weSezMMiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=picoheart.com;
	spf=pass smtp.mailfrom=picoheart.com;
	dkim=pass header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=RSY595zg;
	arc=none smtp.remote-ip=209.127.231.38
Received: from va-2-38.ptr.blmpb.com (va-2-38.ptr.blmpb.com [209.127.231.38])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864B3606A69E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 864B3606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=picoheart.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=picoheart.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=picoheart.com header.i=@picoheart.com header.a=rsa-sha256 header.s=feishu2604151535 header.b=RSY595zg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604151535; d=picoheart.com; t=1796655978; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=qHXTKQqjyPJrselljzzK+d867q1o+kIXQ8SHQxCN2GI=;
 b=RSY595zgxJisIob4wVJtpGrGjC1V7+IqZeCcFCWENvmS+m4HwqmwUUEqGlAj+vbfJ3c7fd
 ka95iyQCLyCeLpKvZh687Jss7G/z0feJ6QE6B2TyyxpT6B3SIxUJc3wtO+uQExO8lS5bK0
 P8OCXsH0qaT1eXj6RdpXHuWz1W1ivqPctoLNRnY/NWMp4EDH8EMz5YJ7kVTsCyThUvcZ0J
 PAERGkvKD6a2gtPgeqH0hLcLqvgX8JdLal6d4+Y1s8OzPJ3V/X3YUV9lL3/in2+4abAUd5
 jIPMK9xuntbCCmQpglICK6VLWAIwn8yCiuzasiAHDeAwR0PnXIHR1D+AZaqlgQ==
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Date: Mon,  7 Dec 2026 23:06:04 +0800
X-Original-From: Yicong Yang <yang.yicong@picoheart.com>
X-Lms-Return-Path: <lba+26b16cb68+afec0c+vger.kernel.org+yang.yicong@picoheart.com>
To: <pjw@kernel.org>, <palmer@dabbelt.com>, <aou@eecs.berkeley.edu>, 
	<linux-riscv@lists.infradead.org>
Cc: <conor@kernel.org>, <wangruikang@iscas.ac.cn>, <ganboing@gmail.com>, 
	<alex@ghiti.fr>, <cleger@meta.com>, <geshijian@picoheart.com>, 
	<niehaitao@picoheart.com>, <cuiyunhui@bytedance.com>, 
	<gaohan@iscas.ac.cn>, <yang.yicong@picoheart.com>, <jszhang@kernel.org>, 
	<linux-kernel@vger.kernel.org>
Received: from G9WYR9K0VW.ramaxel.com ([61.141.241.108]) by smtp.feishu.cn with ESMTPS; Mon, 07 Dec 2026 23:06:16 +0800
In-Reply-To: <20261207150604.44872-1-yang.yicong@picoheart.com>
Message-Id: <20261207150604.44872-5-yang.yicong@picoheart.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261207150604.44872-1-yang.yicong@picoheart.com>
X-Mailer: git-send-email 2.54.0
From: "Yicong Yang" <yang.yicong@picoheart.com>
Subject: [PATCH v8 4/4] riscv: errata: picoheart: Add workaround for cbo.clean errata

cbo.clean may fail to write back the cacheline in a few very corner
cases on the affected Picoheart SoCs. Since cbo.flush is not affected,
the problem could be solved by promoting cbo.clean to cbo.flush to
keep the data coherent. So Implement and register Picoheart specific
riscv_nonstd_cache_ops. Implement riscv_nonstd_cache_ops->wback with
cbo.flush. The remaining operations use the standard Zicbom implementation.

This could solve the issue in the kernel space. For userspace, clear
the xenvcfg.CBCFE to trap the cbo.{clean, flush} and emulate
the cbo.clean with cbo.flush in the kernel space to avoid the issue.

Signed-off-by: Yicong Yang <yang.yicong@picoheart.com>
---
 arch/riscv/Kconfig.errata            |  13 +++
 arch/riscv/errata/picoheart/errata.c | 168 +++++++++++++++++++++++++++
 arch/riscv/include/asm/errata_list.h |  23 ++++
 arch/riscv/kernel/cpufeature.c       |   3 +
 arch/riscv/kernel/traps.c            |   4 +
 5 files changed, 211 insertions(+)

diff --git a/arch/riscv/Kconfig.errata b/arch/riscv/Kconfig.errata
index 3713e88bb446..c75dec4b0ba7 100644
--- a/arch/riscv/Kconfig.errata
+++ b/arch/riscv/Kconfig.errata
@@ -189,4 +189,17 @@ config ERRATA_PICOHEART
 
 	  Otherwise, please say "N" here to avoid unnecessary overhead.
 
+config ERRATA_PICOHEART_CBO_CLEAN
+	bool "Apply Picoheart cbo.clean errata"
+	depends on ERRATA_PICOHEART && MMU
+	select RISCV_NONSTANDARD_CACHE_OPS
+	select JUMP_LABEL
+	default y
+	help
+	   This will apply the cbo.clean errata workaround on the affected
+	   Picoheart SoCs where cbo.clean instructions may fail to write back
+	   the cacheline in few corner cases.
+
+	   If you don't know what to do here, say "Y".
+
 endmenu # "CPU errata selection"
diff --git a/arch/riscv/errata/picoheart/errata.c b/arch/riscv/errata/picoheart/errata.c
index 29084bb186f3..14089e7ed80e 100644
--- a/arch/riscv/errata/picoheart/errata.c
+++ b/arch/riscv/errata/picoheart/errata.c
@@ -5,20 +5,188 @@
  * Author: Yicong Yang <yang.yicong@picoheart.com>
  */
 
+#include <linux/align.h>
 #include <linux/cacheflush.h>
 #include <linux/cleanup.h>
+#include <linux/jump_label.h>
 #include <linux/kernel.h>
 #include <linux/memory.h>
+#include <linux/mm_types.h>
+#include <linux/mmap_lock.h>
+#include <linux/signal.h>
 #include <linux/string.h>
+#include <asm/asm-extable.h>
 #include <asm/alternative.h>
+#include <asm/cpufeature.h>
+#include <asm/dma-noncoherent.h>
+#include <asm/entry-common.h>
 #include <asm/errata_list.h>
+#include <asm/insn.h>
+#include <asm/insn-def.h>
 #include <asm/text-patching.h>
+#include <asm/uaccess.h>
 #include <asm/vendor_extensions.h>
 #include <asm/vendorid_list.h>
 
+#ifdef CONFIG_ERRATA_PICOHEART_CBO_CLEAN
+
+static bool insn_is_cbo_clean_flush(u32 insn_buf)
+{
+	u32 rd, opcode, funct3, funct12;
+
+	/* CBO instructions don't have compressed variants */
+	if (GET_INSN_LENGTH(insn_buf) != 4)
+		return false;
+
+	rd = RV_EXTRACT_RD_REG(insn_buf);
+	opcode = insn_buf & __INSN_OPCODE_MASK;
+	funct3 = insn_buf & RV_INSN_FUNCT3_MASK;
+	funct12 = insn_buf & RV_INSN_FUNCT12_MASK;
+
+	if (rd != 0 || opcode != RVG_OPCODE_MISC_MEM ||
+	    funct3 != RV_ENCODE_FUNCT3(CBO) ||
+	    (funct12 != RV_ENCODE_FUNCT12(CBO_CLEAN) &&
+	     funct12 != RV_ENCODE_FUNCT12(CBO_FLUSH)))
+		return false;
+
+	return true;
+}
+
+static void cbo_clean_fault_sigsegv(struct pt_regs *regs, unsigned long addr,
+				    unsigned long cause, int code)
+{
+	regs->badaddr = addr;
+	regs->cause = cause;
+	current->thread.bad_cause = cause;
+	do_trap(regs, SIGSEGV, code, addr);
+}
+
+bool riscv_picoheart_illegal_insn_handler(struct pt_regs *regs)
+{
+	unsigned long insn = regs->badaddr;
+	unsigned long addr, cause, flags;
+	unsigned long epc = regs->epc;
+	void __user *line_addr;
+	int ret = 0;
+	u32 rs1;
+
+	if (!insn) {
+		if (get_insn(regs, epc, &insn))
+			return false;
+	}
+
+	if (!insn_is_cbo_clean_flush(insn))
+		return false;
+
+	rs1 = RV_EXTRACT_RS1_REG(insn);
+	addr = rs1 ? ((unsigned long *)regs)[rs1] : 0;
+	line_addr = (void __user *)ALIGN_DOWN(addr, riscv_cbom_block_size);
+
+	/*
+	 * The affected CPU revision lacks Supm, so rs1 already holds the
+	 * effective address. Check that the entire cache block is in the
+	 * user address range.
+	 */
+	if (!access_ok(line_addr, riscv_cbom_block_size)) {
+		cbo_clean_fault_sigsegv(regs, addr, EXC_STORE_PAGE_FAULT, SEGV_MAPERR);
+		return true;
+	}
+
+	/*
+	 * Disable the page fault as the nofault path records the cause before
+	 * the fixup. Otherwise a stale cause could be record if a fatal signal
+	 * arrives during the page fault.
+	 */
+	local_irq_save(flags);
+	pagefault_disable();
+	__enable_user_access();
+	asm volatile("\n"
+		"1:	\n"
+		CBO_FLUSH(%[addr])
+		"2:	\n"
+		_ASM_EXTABLE_UACCESS_ERR(1b, 2b, %[err])
+	: [err] "+r" (ret)
+	: [addr] "r" (untagged_addr(addr))
+	: "memory");
+	__disable_user_access();
+
+	/* Save the cause when interrupt is disabled to avoid override */
+	if (ret)
+		cause = current->thread.bad_cause;
+
+	pagefault_enable();
+	local_irq_restore(flags);
+
+	if (!ret) {
+		/* Resume after a successful emulation */
+		regs->epc += GET_INSN_LENGTH(insn);
+		return true;
+	} else if (cause == EXC_STORE_ACCESS) {
+		cbo_clean_fault_sigsegv(regs, addr, cause, SEGV_ACCERR);
+		return true;
+	} else if (cause == EXC_STORE_PAGE_FAULT) {
+		/* For other fault cases reuse the general fault routine to help */
+		regs->badaddr = addr;
+		regs->cause = cause;
+		handle_page_fault(regs);
+		return true;
+	}
+
+	return false;
+}
+
+static void picoheart_errata_cache_wback(phys_addr_t paddr, size_t size)
+{
+	void *vaddr = phys_to_virt(paddr);
+
+	ALT_CMO_OP(FLUSH, vaddr, size, riscv_cbom_block_size);
+}
+
+/*
+ * The errata only affects the cbo.clean (wback) so use standard operations
+ * for other semantic.
+ */
+static const struct riscv_nonstd_cache_ops picoheart_errata_cmo_ops = {
+	.wback = &picoheart_errata_cache_wback,
+};
+
+DEFINE_STATIC_KEY_FALSE(has_picoheart_cbo_clean_errata);
+
+static void picoheart_errata_probe_cbo_clean(unsigned int stage,
+					     unsigned long archid,
+					     unsigned long impid)
+{
+	if (stage != RISCV_ALTERNATIVES_BOOT)
+		return;
+
+	if (!riscv_isa_extension_available(NULL, ZICBOM))
+		return;
+
+	if (archid != 0x804a555049544552 || impid != 0x100)
+		return;
+
+	/* Provide cache ops only when Zicbom is enabled in kernel space */
+	if (IS_ENABLED(CONFIG_RISCV_ISA_ZICBOM)) {
+		riscv_noncoherent_supported();
+		riscv_noncoherent_register_cache_ops(&picoheart_errata_cmo_ops);
+	}
+
+	static_branch_enable(&has_picoheart_cbo_clean_errata);
+}
+
+#else /* CONFIG_ERRATA_PICOHEART_CBO_CLEAN */
+
+static void picoheart_errata_probe_cbo_clean(unsigned int stage,
+					     unsigned long archid,
+					     unsigned long impid)
+{ }
+
+#endif /* CONFIG_ERRATA_PICOHEART_CBO_CLEAN */
+
 static u32 picoheart_errata_probe(unsigned int stage, unsigned long archid,
 				  unsigned long impid)
 {
+	picoheart_errata_probe_cbo_clean(stage, archid, impid);
 	return 0;
 }
 
diff --git a/arch/riscv/include/asm/errata_list.h b/arch/riscv/include/asm/errata_list.h
index 6fdb445c0f45..90fbf918fb4a 100644
--- a/arch/riscv/include/asm/errata_list.h
+++ b/arch/riscv/include/asm/errata_list.h
@@ -154,6 +154,29 @@ asm volatile(ALTERNATIVE(						\
 #define THEAD_C9XX_RV_IRQ_PMU			17
 #define THEAD_C9XX_CSR_SCOUNTEROF		0x5c5
 
+#ifdef CONFIG_ERRATA_PICOHEART_CBO_CLEAN
+
+#include <linux/jump_label.h>
+
+DECLARE_STATIC_KEY_FALSE(has_picoheart_cbo_clean_errata);
+
+static inline bool riscv_has_picoheart_zicbom_errata(void)
+{
+	return static_branch_unlikely(&has_picoheart_cbo_clean_errata);
+}
+
+bool riscv_picoheart_illegal_insn_handler(struct pt_regs *regs);
+
+#else /* !CONFIG_ERRATA_PICOHEART_CBO_CLEAN */
+
+static inline bool riscv_has_picoheart_zicbom_errata(void) { return false; }
+static inline bool riscv_picoheart_illegal_insn_handler(struct pt_regs *regs)
+{
+	return false;
+}
+
+#endif /* CONFIG_ERRATA_PICOHEART_CBO_CLEAN */
+
 #endif /* __ASSEMBLER__ */
 
 #endif
diff --git a/arch/riscv/kernel/cpufeature.c b/arch/riscv/kernel/cpufeature.c
index b4ce5221a26c..aeb7e75eab88 100644
--- a/arch/riscv/kernel/cpufeature.c
+++ b/arch/riscv/kernel/cpufeature.c
@@ -1289,6 +1289,9 @@ void __init riscv_user_isa_enable(void)
 	if (!riscv_has_extension_unlikely(RISCV_ISA_EXT_ZICBOP) &&
 	    any_cpu_has_zicbop)
 		pr_warn("Zicbop disabled as it is unavailable on some harts\n");
+
+	if (riscv_has_picoheart_zicbom_errata())
+		current->thread.envcfg &= ~ENVCFG_CBCFE;
 }
 
 void riscv_clear_hypervisor_csr(void)
diff --git a/arch/riscv/kernel/traps.c b/arch/riscv/kernel/traps.c
index f8292adda099..a103203622ff 100644
--- a/arch/riscv/kernel/traps.c
+++ b/arch/riscv/kernel/traps.c
@@ -176,6 +176,10 @@ asmlinkage __visible __trap_section void do_trap_insn_illegal(struct pt_regs *re
 		local_irq_enable();
 
 		handled = riscv_v_first_use_handler(regs);
+
+		if (!handled && riscv_has_picoheart_zicbom_errata())
+			handled = riscv_picoheart_illegal_insn_handler(regs);
+
 		if (!handled)
 			do_trap_error(regs, SIGILL, ILL_ILLOPC, regs->epc,
 				      "Oops - illegal instruction");
-- 
2.54.0 (Apple Git-157)
