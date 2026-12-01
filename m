Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126000;
	b=OLI6sYbrKZlPeTgG86yaXNe+eWaueXsFUu1gztk0iQQwKMMgiaDOCTHYMT0aJirn9tQs
	 kWyNcSPZypkFXETYvhsSIWRKnFShIyH3I58YjzmljXFZ/HB/V630ieCi6veN8OcjuckMJ
	 Dsryrd4JAe+YqgqCV2tPqzRt1Qq0tgt+zsdPw22M5AqOrTQF6vYiII+JolZ2pcBuSUpoU
	 YpS7Urv8rLirPOJntF1H0ZnTWLEsY0j3iI6Dnnj/BB6SaFh78mwMZMkNM3YbAy01Hoz+3
	 Z4qPXQe7y2s3FhKmhHcx5vZL53RC0oETP0Q1wl2GRBZEVyAk6XQzpYNLjatKqKuqjNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126000;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=iLaUwzqDLLpuNgemeHCfU4CXLKuNxuT39K21OAJvb9s=;
	b=m68P28oB8yrM8IlpS70FrmX3+1bYl8Ht2lRvlg+bCsvHgiitJH034P2B0VjTTm33Eur5
	 UVRucvfX8oP8pY2VfLpd0ZBk4DVfi/KlpqRwBvcGHl1qruRGPPWBi8GRI2xP4lgIjwFi2
	 WVdCxdtdLjUxR60KPP0uyoCq+TpJF4y9DOCF9WKcxBriyjwzHhJsCbM18AMxAMmMrbuDu
	 PHsnqmbiZ8obpxyFUlXoTsFG5Jf5guAo2e/XWwXiz1Ezlj6B87Llh4NDAewxw8Vi4CSWt
	 6iVMb+WXS1kJaDbWgtkxxvhUaKLr5dVaX7kJiTHNKIfVPcq619JgDfsQI75Tv+VNTtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21387606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21387606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8DxpvAstQ5r46okAA--.37551S3;
	Tue, 01 Dec 2026 19:53:16 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxTs8otQ5rF4I4AA--.45772S2;
	Tue, 01 Dec 2026 19:53:12 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1] LoongArch: Show AVEC interrupts in /proc/interrupts
Date: Tue,  1 Dec 2026 19:53:11 +0800
Message-ID: <20261201115311.24038-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxTs8otQ5rF4I4AA--.45772S2
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxGr43XFyrCry3Cr18Cw45Jwc_yoW5Gr1xpF
	9rCFsrWr48Wr1kX3srtanavrsxJF98Gw12ganIkayfGF47Xr1DXwn3JF9rXFyjk395uay0
	qFySg3yjqFWUXwcCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUk2b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r106r15M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x0267AK
	xVW8Jr0_Cr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx
	1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv
	67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2
	Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1Y6r17MIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxU7XTmDUUUU

Currently, AVEC (Advanced Vector Interrupt) shares the "PCH-" MSI
parent domain prefix with legacy PCH-MSI controllers, making it
difficult for userspace to tell whether AVEC is actually enabled
by firmware and active on the system, or to observe per-CPU AVEC
interrupt distribution.

Add a per-CPU avec_irqs counter in irq_cpustat_t, increment it in
do_vint() when handling the INT_AVEC exception vector, and display
the AVEC line in /proc/interrupts via arch_show_interrupts() when
cpu_has_avecint is true.

Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 arch/loongarch/include/asm/hardirq.h | 1 +
 arch/loongarch/kernel/irq.c          | 8 ++++++++
 arch/loongarch/kernel/traps.c        | 3 +++
 3 files changed, 12 insertions(+)

diff --git a/arch/loongarch/include/asm/hardirq.h b/arch/loongarch/include/asm/hardirq.h
index 10da8d6961cb..e6152d2044e7 100644
--- a/arch/loongarch/include/asm/hardirq.h
+++ b/arch/loongarch/include/asm/hardirq.h
@@ -24,6 +24,7 @@ enum ipi_msg_type {
 typedef struct {
 	unsigned int ipi_irqs[NR_IPI];
 	unsigned int __softirq_pending;
+	unsigned int avec_irqs;
 	atomic_t message ____cacheline_aligned_in_smp;
 } ____cacheline_aligned irq_cpustat_t;
 
diff --git a/arch/loongarch/kernel/irq.c b/arch/loongarch/kernel/irq.c
index 29e0f2baaa8c..c250d1601e75 100644
--- a/arch/loongarch/kernel/irq.c
+++ b/arch/loongarch/kernel/irq.c
@@ -47,9 +47,17 @@ asmlinkage void spurious_interrupt(void)
 
 int arch_show_interrupts(struct seq_file *p, int prec)
 {
+	unsigned int cpu;
+
 #ifdef CONFIG_SMP
 	show_ipi_list(p, prec);
 #endif
+	if (cpu_has_avecint) {
+		seq_printf(p, "%*s:", prec, "AVEC");
+		for_each_online_cpu(cpu)
+			seq_put_decimal_ull_width(p, " ", per_cpu(irq_stat, cpu).avec_irqs, 10);
+		seq_puts(p, " LoongArch  Advanced Vector Interrupts\n");
+	}
 	seq_printf(p, "%*s: %10u\n", prec, "ERR", atomic_read(&irq_err_count));
 	return 0;
 }
diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 20ce2c8d77a1..df650b4bff43 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -1113,6 +1113,9 @@ asmlinkage void noinstr do_vint(struct pt_regs *regs, unsigned long sp)
 	register unsigned long stack;
 	irqentry_state_t state = irqentry_enter(regs);
 
+	if (regs->csr_estat & ECFGF(INT_AVEC))
+		__this_cpu_inc(irq_stat.avec_irqs);
+
 	cpu = smp_processor_id();
 
 	if (on_irq_stack(cpu, sp))
-- 
2.42.0

