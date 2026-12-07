Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611080;
	b=lG7PYxeCgShuvMOFW9i05npRaaNHHqMV3EtzeTLLcF+1luxHSaZQzFuE2oPYb+XmQxzS
	 s19GamGeO55wDQ6PO+iKw+oW0xNlWlqf7AFWr4+t7mB4NX2csLFQo5AodjR8xaEPFRy1D
	 vSS51k1DTQKVTE9B/WuTqumYPAVaguaBNB7omZPfgw0fZ7fpOuJ7oYs/HYwsqNRWg4OJU
	 E9hUtdnjlGA+izTwFsEx5xLHNIMwb7HbaCh1FkE0JDwlmenAoXYmgupPJSVTwrQLxYyGt
	 uMVmQiaJgMCzuE03q5iCGuvk2HpNp35eQG+C8yCUZ9RgHjwRnWSsbdYm+57H9nRQscg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
	b=eqaMfcwbJ9ctrGe5HPgc1tiHwKsb6ydrWqeVj2XBHLQKkS/YR58MZ7WMXF1eSaptPGYe
	 ukRV+2Lhgla+YW9uuhgWO7zbUmu9zzxWPYgxfiFpwzx3310hzVlASoZ5k6aod53URH96L
	 DnuUzI7pMltIO2aPvJdXaYje59Z3Fqb+0kLPZV8A/QLbGa0jJ+tF4EbIDcmyqW1SgiLPr
	 MFfxaagNLT4HDMGAfP+Gi2L4dAz4HF9Tn1a3ySKT/FAkukct3cQ2vKnw8Xq2tIqj9wU+R
	 7HN6jstYHlqI+UQpxU7ZX/ZAMHNOqhiQEZyiuTBMKWPr0VPaA2fLU6hcddoqvhh+zSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dv6ikg0w;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C14C3606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C14C3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dv6ikg0w
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so4064154eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611079; x=1797215879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
        b=dv6ikg0wcF86xcyV6ryVYx88wOq1ApQcPM5cf8PAspyW8Sijqv7sDZtHlYdwNHLQZy
         d6lKvcWY7xqwYmgbnP8VeWuRCaF4L+avEKqZ0d8E8MjxCRxQm466+9tlODQ0T8a+zHgW
         rIyZb+RIbGdFpbnPnFVf0TtyrNRgwfgg3KQDELvuFCLcgB5thuoV9F3o1FwxURgRj6p7
         oiHcwDEQx3nWw3YXYGMs11FidcguP+lv2E9i8sPmC/Cijf74slDFdc9J/4sT5NrDOsK+
         nefqBF2Z78xclpsRGzkLDw6usWbmx4YYhBhl28LMAFkKRBf2HiU5hJVGcOOjx04xqL20
         FjnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611079; x=1797215879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f9ipNOFCeCY8lpJ9taZk7NVbHKTAw6+TdJMPxeadMKE=;
        b=IqPXRPiTJd4q05o1BIFPBefJ9FQEihXk9V6ajOOmq8RFiLvTS9dpdb2DxmtCrAARMI
         kjsaKoQL736LQXFXhy0dprW9svaIsT/mpZcXMP0fQ6wG5Osob2OnPFl1zMX6pm/5W0pv
         tXuC4fbVX33ZKFIs0+C41mooB7F6iFgejEm0F/kczpIFcpzOmMGXU6E+vSVb+KePVTC9
         o5g0QzkRqtQldy4dPgFzXQoKLkxvWiQKP0kB0aqYvlaHcgW/nwMrggSMr/9is8Z+E088
         HEjh4HXG1WXSMlUO43Sd+VsB46Ru/tvTWc+i1dbF6fjQzvfmBl3NjQkse2C5INstZ6/j
         wgkA==
X-Forwarded-Encrypted: i=1; AL+hErGJYW2Q0HazshAd59Wn4rmwuJW699bs3GK6txTzsnYmDyGM85cUg9vlV8fIGwHEVdh65gDh9bUxNeI/F0E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpDRoVfGdDLf+LjBL6AuLT8B+eLaCGNYNcNm5B9alxPLG0Bvzb
	gmp+CxAcjvXXF51jQFYT2AfArhGHd92J+ZqkC9k1t3/TpMi5b+k7nCAauTGEHXwu3B8=
X-Gm-Gg: AZFdTZfdLPiFiGpoHAUidOCcjy+0zIt4chdltaqfP3HU/wZsdaYWNOp6J1VUUiz+pVd
	ulnPJNOopmzFSp+6pH/PJiMWFZaD/FqdryqS35nKqGeTR+uAfEf9Es41qdhpN7G/EsXJ5OPWB0q
	P43fNEREgOd/Q/++NhxKZM26M/9VXKOqvdMDo+eB4sgykjqn4lGOXgMUVmOTKNXzpp/OBPwQcKk
	h50hJDTx8h25V8I9IHpHLI4RAQ9lbXkSxZJMSyWQpBcRYN6YnavO7zF7PlcRs9SDicFj41xok/t
	b9t04raNO+lZ7XXtWHSZyBGbKtJfe+zq/ZpvJxh1QXGp9+KDxhERwQLrj8zaWN2RxZfCAc3X2/5
	39Vhc6ozzc4zeLVJK4quWrVfMAWP0O6jikUdgLZq5c+CqhQ5q5GiniPKBX4zW6YxAhbpMLcqbAL
	DoaPAdfsnSWsCA6h+ra8WieU8HdY4ffYPvuZzGeXgqe9T1mHIiHMyejERDuORgXxrA99ZGd1Mby
	vjzI8Mq0fB8W0JhStDaiTiF2+M9Y9eE4tvPX+LV2TiyXsjO4zpR3i8q08NZ3Mp71QzwhQ7zZc6Y
	iRKDG4WGTC74SRtuJ7tAqRoybVqS76wSox24BOu2BOF2CM5o1fUXnLjePn0NTHMDGNL8s/CZCPV
	nYz8trQ9L+SYtIg==
X-Received: by 2002:a05:693c:65cf:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-3875220da8fmr8863750eec.37.1796611078787;
        Sun, 06 Dec 2026 18:37:58 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.37.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:37:58 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v13 01/10] riscv: store percpu offset into thread_info
Date: Mon,  7 Dec 2026 10:35:44 +0800
Message-Id: <20261207023553.4591-2-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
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

RISC-V currently derives the current per-CPU offset from the CPU number
and __per_cpu_offset[]. Cache it in thread_info so per-CPU accesses can
load the offset directly.

Initialize the cached offset for the boot and secondary CPUs, and
propagate it across context switches. Set it before each secondary CPU
startup, including parallel bringup and CPU hotplug.

Link: https://lists.riscv.org/g/tech-privileged/topic/risc_v_tech_arch_review/113437553?page=2
Link: https://lore.kernel.org/r/20260826012457.ig3rfmji7vywf6kc@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/asm.h         |  6 +-----
 arch/riscv/include/asm/percpu.h      | 16 ++++++++++++++++
 arch/riscv/include/asm/switch_to.h   |  9 +++++++++
 arch/riscv/include/asm/thread_info.h |  5 ++++-
 arch/riscv/kernel/asm-offsets.c      |  4 +++-
 arch/riscv/kernel/smpboot.c          | 10 +++++++++-
 arch/riscv/net/bpf_jit_comp64.c      | 15 ++-------------
 7 files changed, 44 insertions(+), 21 deletions(-)
 create mode 100644 arch/riscv/include/asm/percpu.h

diff --git a/arch/riscv/include/asm/asm.h b/arch/riscv/include/asm/asm.h
index b8bf842d4c136..06ac38f733b0a 100644
--- a/arch/riscv/include/asm/asm.h
+++ b/arch/riscv/include/asm/asm.h
@@ -92,11 +92,7 @@
 
 #ifdef CONFIG_SMP
 .macro asm_per_cpu dst sym tmp
-	lw    \tmp, TASK_TI_CPU_NUM(tp)
-	slli  \tmp, \tmp, RISCV_LGPTR
-	la    \dst, __per_cpu_offset
-	add   \dst, \dst, \tmp
-	REG_L \tmp, 0(\dst)
+	REG_L \tmp, TASK_TI_PCPU_OFFSET(tp)
 	la    \dst, \sym
 	add   \dst, \dst, \tmp
 .endm
diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
new file mode 100644
index 0000000000000..bbb88a42b48f8
--- /dev/null
+++ b/arch/riscv/include/asm/percpu.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef __ASM_PERCPU_H
+#define __ASM_PERCPU_H
+
+#include <linux/thread_info.h>
+
+#include <asm/current.h>
+
+#ifdef CONFIG_SMP
+#define __my_cpu_offset (((struct thread_info *)current)->pcpu_offset)
+#endif
+
+#include <asm-generic/percpu.h>
+
+#endif /* __ASM_PERCPU_H */
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f89935f0ee..1b11c79847610 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -107,6 +107,14 @@ static inline void __switch_to_envcfg(struct task_struct *next)
 			:: "r" (next->thread.envcfg) : "memory");
 }
 
+static inline void __switch_to_pcpu_offset(struct task_struct *prev,
+					   struct task_struct *next)
+{
+#ifdef CONFIG_SMP
+	next->thread_info.pcpu_offset = prev->thread_info.pcpu_offset;
+#endif
+}
+
 extern struct task_struct *__switch_to(struct task_struct *,
 				       struct task_struct *);
 
@@ -143,6 +151,7 @@ do {							\
 	if (switch_to_should_flush_icache(__next))	\
 		local_flush_icache_all();		\
 	__switch_to_envcfg(__next);			\
+	__switch_to_pcpu_offset(__prev, __next);		\
 	((last) = __switch_to(__prev, __next));		\
 } while (0)
 
diff --git a/arch/riscv/include/asm/thread_info.h b/arch/riscv/include/asm/thread_info.h
index 55019fdfa9eca..523e95c1eedb8 100644
--- a/arch/riscv/include/asm/thread_info.h
+++ b/arch/riscv/include/asm/thread_info.h
@@ -53,6 +53,7 @@
 struct thread_info {
 	unsigned long		flags;		/* low level flags */
 	int                     preempt_count;  /* 0=>preemptible, <0=>BUG */
+	int			cpu;
 	/*
 	 * These stack pointers are overwritten on every system call or
 	 * exception.  SP is also saved to the stack it can be recovered when
@@ -60,8 +61,10 @@ struct thread_info {
 	 */
 	long			kernel_sp;	/* Kernel stack pointer */
 	long			user_sp;	/* User stack pointer */
-	int			cpu;
 	unsigned long		syscall_work;	/* SYSCALL_WORK_ flags */
+#ifdef CONFIG_SMP
+	unsigned long		pcpu_offset;
+#endif
 #ifdef CONFIG_SHADOW_CALL_STACK
 	void			*scs_base;
 	void			*scs_sp;
diff --git a/arch/riscv/kernel/asm-offsets.c b/arch/riscv/kernel/asm-offsets.c
index a75f0cfea1e9f..50fdfe75eaf78 100644
--- a/arch/riscv/kernel/asm-offsets.c
+++ b/arch/riscv/kernel/asm-offsets.c
@@ -38,6 +38,9 @@ void asm_offsets(void)
 	OFFSET(TASK_THREAD_SUM, task_struct, thread.sum);
 
 	OFFSET(TASK_TI_CPU, task_struct, thread_info.cpu);
+#ifdef CONFIG_SMP
+	OFFSET(TASK_TI_PCPU_OFFSET, task_struct, thread_info.pcpu_offset);
+#endif
 	OFFSET(TASK_TI_PREEMPT_COUNT, task_struct, thread_info.preempt_count);
 	OFFSET(TASK_TI_KERNEL_SP, task_struct, thread_info.kernel_sp);
 	OFFSET(TASK_TI_USER_SP, task_struct, thread_info.user_sp);
@@ -50,7 +53,6 @@ void asm_offsets(void)
 	OFFSET(TASK_TI_A2, task_struct, thread_info.a2);
 #endif
 
-	OFFSET(TASK_TI_CPU_NUM, task_struct, thread_info.cpu);
 #ifdef CONFIG_RISCV_USER_CFI
 	OFFSET(TASK_TI_CFI_STATE, task_struct, thread_info.user_cfi_state);
 	OFFSET(TASK_TI_USER_SSP, task_struct, thread_info.user_cfi_state.user_shdw_stk);
diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
index 6436cf1fac067..a40f0c47a238d 100644
--- a/arch/riscv/kernel/smpboot.c
+++ b/arch/riscv/kernel/smpboot.c
@@ -177,6 +177,10 @@ void __init setup_smp(void)
 
 static int start_secondary_cpu(int cpu, struct task_struct *tidle)
 {
+	/* The idle task is reused across CPU hotplug. */
+	tidle->thread_info.cpu = cpu;
+	tidle->thread_info.pcpu_offset = per_cpu_offset(cpu);
+
 	if (cpu_ops->cpu_start)
 		return cpu_ops->cpu_start(cpu, tidle);
 
@@ -192,7 +196,6 @@ int arch_cpuhp_kick_ap_alive(unsigned int cpu, struct task_struct *tidle)
 int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 {
 	int ret;
-	tidle->thread_info.cpu = cpu;
 
 	ret = start_secondary_cpu(cpu, tidle);
 	if (!ret) {
@@ -210,6 +213,11 @@ int __cpu_up(unsigned int cpu, struct task_struct *tidle)
 }
 #endif
 
+void __init smp_prepare_boot_cpu(void)
+{
+	__my_cpu_offset = per_cpu_offset(smp_processor_id());
+}
+
 void __init smp_cpus_done(unsigned int max_cpus)
 {
 }
diff --git a/arch/riscv/net/bpf_jit_comp64.c b/arch/riscv/net/bpf_jit_comp64.c
index 7d15617aee1ba..b7b2429f31be4 100644
--- a/arch/riscv/net/bpf_jit_comp64.c
+++ b/arch/riscv/net/bpf_jit_comp64.c
@@ -12,7 +12,6 @@
 #include <linux/smp.h>
 #include <asm/text-patching.h>
 #include <asm/cfi.h>
-#include <asm/percpu.h>
 #include "bpf_jit.h"
 
 /*
@@ -1553,15 +1552,8 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct rv_jit_context *ctx,
 			if (rd != rs)
 				emit_mv(rd, rs, ctx);
 #ifdef CONFIG_SMP
-			/* Load current CPU number in T1 */
-			emit_lw(RV_REG_T1, offsetof(struct thread_info, cpu),
+			emit_ld(RV_REG_T1, offsetof(struct thread_info, pcpu_offset),
 				RV_REG_TP, ctx);
-			/* Load address of __per_cpu_offset array in T2 */
-			emit_addr(RV_REG_T2, (u64)&__per_cpu_offset, extra_pass, ctx);
-			/* Get address of __per_cpu_offset[cpu] in T1 */
-			emit_sh3add(RV_REG_T1, RV_REG_T1, RV_REG_T2, ctx);
-			/* Load __per_cpu_offset[cpu] in T1 */
-			emit_ld(RV_REG_T1, 0, RV_REG_T1, ctx);
 			/* Add the offset to Rd */
 			emit_add(rd, rd, RV_REG_T1, ctx);
 #endif
@@ -2228,10 +2220,7 @@ static void emit_priv_stack_frame(struct rv_jit_context *ctx)
 	fp += round_up(ctx->prog->aux->stack_depth, STACK_ALIGN);
 	emit_imm(RV_REG_S5, fp, ctx);
 #ifdef CONFIG_SMP
-	emit_lw(RV_REG_T1, offsetof(struct thread_info, cpu), RV_REG_TP, ctx);
-	emit_imm(RV_REG_T2, (u64)__per_cpu_offset, ctx);
-	emit_sh3add(RV_REG_T1, RV_REG_T1, RV_REG_T2, ctx);
-	emit_ld(RV_REG_T1, 0, RV_REG_T1, ctx);
+	emit_ld(RV_REG_T1, offsetof(struct thread_info, pcpu_offset), RV_REG_TP, ctx);
 	emit_add(RV_REG_S5, RV_REG_S5, RV_REG_T1, ctx);
 #endif
 }
-- 
2.39.5

