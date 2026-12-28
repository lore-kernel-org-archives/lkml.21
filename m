Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426032;
	b=AkEUTmtkvWxgx+oANABwCIJRbQe8l5E36+ZUHiCSMG6NQJuuhzDuOb8BpzbClc/Z+YdP
	 fsEJkgZ0OWNPi2baXBO+6k6sA/1WiqEODXE/XoWjTk1UZUUAL6EbHAn71TshurXJMuYry
	 XOlauKnX2ZL8BdXUdzSYv5X2hK8Wj9fZ2j73LpWUic6YhJLe/Hg64p1ozCmL1ZrBMdA+t
	 x6fIVP8QenMhIjJpudyfkqI8sWLTmr8AyD5hpUhNl/QpKbEIVuADYuyxddbBZBinnhPZf
	 YTYGsPPKyPm4Dj+WkH7zN5TY8onHBAbY2PSrF8pDdc+tCP9ari5KBjW18aMzg6AolpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=230d5xYYDV2SxvXjUgsBRSZ16BDLowyGJ6qI9S1Zn5I=;
	b=HSzAtuZnyPsrXSNT5Xty8syAhTKWkmWdi4RSfvUtQfS76pXzPJNqrucZnDgsGiz4sfvy
	 HiwloKSkFOR2VOcRH3GG/1z8dLcinMzfUTlug5BHS7KeBSKPsJhKLbHFOsJWsBUDqduZK
	 q/KwDSpUlvBnFqIq0o2E1wxkPEHcGn0koElOPldC+SAUTzdY/CEEE4fvDpiWVqpt/V5Sj
	 WEYjf4gZDNV8TD8EE+mnUCpOMYlfrqhBaS+x2/LaKctMPKAwRPUJw1hyr2JuBZSnJO0TO
	 Vbbemo1knHfCBMiwD4hyG7oPElO9kUXSU0+ox4fUe6dKi7i9NXy6Hfo0bFSPAo6dbWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="U+bu87J/";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF87B606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 02:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF87B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=U+bu87J/
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f59c999af7so34265195ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:47:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798426030; x=1799030830; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=230d5xYYDV2SxvXjUgsBRSZ16BDLowyGJ6qI9S1Zn5I=;
        b=U+bu87J/a52VQ5/dwwkjoxX8iDLDWcISSfjCF88pQyTzTH3cQ8pqZXF1iRD23dvo0l
         H47LM8ysMoZilETX+C15RIJ+awhBFyOUQhjRiTeUe8L2gr3YL4dfA7yWYbsWB8B9w2G6
         oSiCBP3iV70/XQfcJneKS+VpA0Wfz9TF7TUrITUvtyKjKd8ydOzwHdGVDr4/Y6GvFmvJ
         btQ85p9A2agSU9nkbXCajQwI3RusTzMtZUTVKgnMg1z2NngOeQocQZ50DaTNHkdk4xMY
         +QKvoL+8VyPg7RCiFAsBvdwlG+ilErfJ5mIT83Fw+irLdLVyk6s6/GnztA+BptCx1Yez
         gecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798426030; x=1799030830;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=230d5xYYDV2SxvXjUgsBRSZ16BDLowyGJ6qI9S1Zn5I=;
        b=eQMBrIJf8HL3Qw3MBsLiRpqmVExfSm/2ue9mHFBAntfnaBoEce05x8Zinepx7zEYtQ
         I5rgt5ySzxY2I/K82vFYGcPS1GeeIxmJmu6BL7ymm1jzk547WNVEiEoimDQlcoy+Hu47
         Mfon88HjOuadX7UzaP6vEyIBytmsssmZDLsGfWsSrvR1myDHycjQJ+RTnX1FTb3RkMLu
         dQI/aP1mk6wxjx5sOkwp1E0yRWO0IBqHM5E4Ahr9mNCe1pNhF/NCgDZ5fLHF9KNPva5A
         t/v6HBrzoiEd02s/UBDeUDuheRRAT+5R6PUY68hSBj/ximLn4DbF4VcVRdfeLXnxsQ9U
         JObg==
X-Forwarded-Encrypted: i=1; AL+hErEqtI+6Q2RMVnILndD9vQmeepNlN09Kycc6/XcWddaio8M0P8VO4PMU6p+km5sFEjyQuwenwb1kzgqO6Xc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEj7OGFlNJH1FjSFPWwrd6bTBeIa+x/9O8X/A144fxDJtMcUPUa
	yx7LmZlc14EjU24IfBWa6u9XUmQsC9/VRwiFW+3gtwZGWxhn0Vr/nEZYsewJglT92Co=
X-Gm-Gg: AZFdTZfLyi4H3ak8VNL24FJGHJWFBKYeSsvxCfXi92YZ8bHFOPWHAMIeCC4jw8EPIbc
	rrIcKFO0UFKZIK1/6kL9zKzv2QkDPtpop/vKhIEJrRyzDWKMhNwTYJW9zNTFTo84saoY40nKfHo
	9sOYVS6/aBL9NCVn+sOBm4uBkyECR53qCkQk/uUe2tDioIuUmf+fN+BNiNPEhFyCmIWLqFBKfx6
	SCAXUBqYO3MA3cW8RiD9QYths3TFLvHOlWZX/hVOHcLph4LWjaUhYo+suIGJkLJC8DKbiwoWeRA
	GYor4jC/8EO/nAGTIs85hfiQaw32sDtn6bNSEJ6HN/kKb1uRWg3oWmc2xuwfRHHx27vz0sJ8kax
	+3Nmhlt2dJL943cGTEuRpxES1QwmGPPsH5EwtuQO5SlxNv4h3lq4/aMZrKfbdZXTCs02tsVjeHd
	v0dwAhlBoSsZmUMPORxnFDWV2uJnYKqCXVt3ighNCo9vqoBHcwmEjkwnewGzDFgCfN8o/Rb2xFc
	Ky5clzDJLBuRB5OnE8pkmbvpprIeR2PPMjEOB5Sc3WqK83C8Jq+vy/2LNP6IBV+bgaCZ9+TAPhi
	j2E9DW7WncEA5sj5Qrg/33G2g8UrRv2KOiMap3PqSLk7uuisP2hd8l5YGDjw2di1Ydnss81bRkB
	GpqLO4lq3haDEBQ==
X-Received: by 2002:a17:902:cec3:b0:2f5:3a4b:e059 with SMTP id d9443c01a7336-2f7722e8adamr161099135ad.19.1798426030125;
        Sun, 27 Dec 2026 18:47:10 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7882f4b09sm99686275ad.33.2026.12.27.18.47.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 18:47:09 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	anup@brainfault.org,
	atish.patra@linux.dev,
	oleg@redhat.com,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	Yunhui Cui <cuiyunhui@bytedance.com>
Subject: [PATCH 4/5] riscv: fpu: Record and invalidate the FP register owner
Date: Mon, 28 Dec 2026 10:46:32 +0800
Message-Id: <20261228024633.96310-5-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261228024633.96310-1-cuiyunhui@bytedance.com>
References: <20261228024633.96310-1-cuiyunhui@bytedance.com>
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

When an FP-enabled task switches to one with FS off, its FP state stays
in the registers. Record the outgoing task on that CPU so a later
switch can tell whether the registers still hold its state.

The kernel drops the record on ptrace FP writes, exec, kernel or guest
FP use, CPU hotplug, and resume.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/fpu.h        |  4 ++
 arch/riscv/include/asm/switch_to.h  | 21 +++++++++--
 arch/riscv/kernel/cpu-hotplug.c     |  2 +
 arch/riscv/kernel/kernel_mode_fpu.c | 57 +++++++++++++++++++++++++++++
 arch/riscv/kernel/ptrace.c          |  1 +
 arch/riscv/kernel/smpboot.c         |  2 +
 arch/riscv/kernel/suspend.c         |  2 +
 arch/riscv/kvm/vcpu_fp.c            |  2 +
 8 files changed, 87 insertions(+), 4 deletions(-)

diff --git a/arch/riscv/include/asm/fpu.h b/arch/riscv/include/asm/fpu.h
index 91c04c244e12d..ab99ed7bb33cb 100644
--- a/arch/riscv/include/asm/fpu.h
+++ b/arch/riscv/include/asm/fpu.h
@@ -13,4 +13,8 @@
 void kernel_fpu_begin(void);
 void kernel_fpu_end(void);
 
+#ifdef CONFIG_FPU
+void riscv_fpu_prepare_guest(void);
+#endif
+
 #endif /* ! _ASM_RISCV_FPU_H */
diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 9130dd02956f0..5161d23b96292 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -25,6 +25,10 @@ void __fstate_restore_fs_on(struct task_struct *restore_from);
 void __fstate_save_restore(struct task_struct *prev,
 			   struct task_struct *next);
 
+void riscv_fpu_invalidate_cpu(void);
+void riscv_fpu_save_and_record(struct task_struct *task, struct pt_regs *regs);
+void riscv_fpu_invalidate_task(struct task_struct *task);
+
 static inline void __fstate_clean(struct pt_regs *regs)
 {
 	regs->status = (regs->status & ~SR_FS) | SR_FS_CLEAN;
@@ -35,6 +39,7 @@ static inline void fstate_off(struct task_struct *task,
 {
 	preempt_disable();
 	regs->status = (regs->status & ~SR_FS) | SR_FS_OFF;
+	riscv_fpu_invalidate_cpu();
 	preempt_enable();
 }
 
@@ -77,17 +82,24 @@ static inline void __switch_to_fpu(struct task_struct *prev,
 {
 	struct pt_regs *prev_regs = task_pt_regs(prev);
 	struct pt_regs *next_regs = task_pt_regs(next);
+	unsigned long prev_fs = prev_regs->status & SR_FS;
+	unsigned long next_fs = next_regs->status & SR_FS;
+
+	if (unlikely(next_fs == SR_FS_OFF)) {
+		if (prev_fs != SR_FS_OFF)
+			riscv_fpu_save_and_record(prev, prev_regs);
+		return;
+	}
 
-	if ((prev_regs->status & SR_FS) == SR_FS_DIRTY &&
-	    (next_regs->status & SR_FS) != SR_FS_OFF) {
+	if (prev_fs == SR_FS_DIRTY) {
 		__fstate_save_restore(prev, next);
 		__fstate_clean(prev_regs);
 		__fstate_clean(next_regs);
 		return;
 	}
 
-	fstate_save_preempt_off(prev, prev_regs);
-	fstate_restore_preempt_off(next, next_regs);
+	__fstate_restore(next);
+	__fstate_clean(next_regs);
 }
 
 static __always_inline bool has_fpu(void)
@@ -96,6 +108,7 @@ static __always_inline bool has_fpu(void)
 	return riscv_has_extension_likely(RISCV_ISA_EXT_D);
 }
 #else
+static inline void riscv_fpu_invalidate_cpu(void) { }
 static __always_inline bool has_fpu(void) { return false; }
 #define fstate_save(task, regs) do { } while (0)
 #define fstate_restore(task, regs) do { } while (0)
diff --git a/arch/riscv/kernel/cpu-hotplug.c b/arch/riscv/kernel/cpu-hotplug.c
index 3480431225936..d8d5b20e8aa9a 100644
--- a/arch/riscv/kernel/cpu-hotplug.c
+++ b/arch/riscv/kernel/cpu-hotplug.c
@@ -13,6 +13,7 @@
 #include <linux/sched/hotplug.h>
 #include <asm/irq.h>
 #include <asm/cpu_ops.h>
+#include <asm/fpu.h>
 #include <asm/numa.h>
 #include <asm/smp.h>
 
@@ -34,6 +35,7 @@ int __cpu_disable(void)
 	if (!cpu_ops->cpu_stop)
 		return -EOPNOTSUPP;
 
+	riscv_fpu_invalidate_cpu();
 	remove_cpu_topology(cpu);
 	numa_remove_cpu(cpu);
 	set_cpu_online(cpu, false);
diff --git a/arch/riscv/kernel/kernel_mode_fpu.c b/arch/riscv/kernel/kernel_mode_fpu.c
index e47ed72677b3e..c172d0344ec22 100644
--- a/arch/riscv/kernel/kernel_mode_fpu.c
+++ b/arch/riscv/kernel/kernel_mode_fpu.c
@@ -4,18 +4,75 @@
  */
 
 #include <linux/export.h>
+#include <linux/kvm_types.h>
+#include <linux/percpu.h>
 #include <linux/preempt.h>
+#include <linux/sched/task.h>
 
 #include <asm/csr.h>
 #include <asm/fpu.h>
 #include <asm/processor.h>
 #include <asm/switch_to.h>
 
+static DEFINE_PER_CPU(struct task_struct *, riscv_fstate_owner);
+
+static unsigned int fstate_task_cpu(struct task_struct *task)
+{
+#ifdef CONFIG_SMP
+	return READ_ONCE(task->thread.prev_cpu);
+#else
+	return 0;
+#endif
+}
+
+static void fstate_set_owner(struct task_struct *task)
+{
+	struct task_struct **owner = this_cpu_ptr(&riscv_fstate_owner);
+	struct task_struct *old;
+
+	if (READ_ONCE(*owner) == task)
+		return;
+
+	if (task)
+		get_task_struct(task);
+	old = xchg(owner, task);
+	if (old)
+		put_task_struct(old);
+}
+
+void riscv_fpu_invalidate_cpu(void)
+{
+	fstate_set_owner(NULL);
+}
+
+void riscv_fpu_invalidate_task(struct task_struct *task)
+{
+	unsigned int cpu = fstate_task_cpu(task);
+
+	if (cpu < nr_cpu_ids &&
+	    cmpxchg(&per_cpu(riscv_fstate_owner, cpu), task, NULL) == task)
+		put_task_struct(task);
+}
+
+void riscv_fpu_prepare_guest(void)
+{
+	riscv_fpu_invalidate_cpu();
+}
+EXPORT_SYMBOL_FOR_KVM(riscv_fpu_prepare_guest);
+
+noinline void riscv_fpu_save_and_record(struct task_struct *task,
+				       struct pt_regs *regs)
+{
+	fstate_save_preempt_off(task, regs);
+	fstate_set_owner(task->flags & PF_EXITING ? NULL : task);
+}
+
 void kernel_fpu_begin(void)
 {
 	struct pt_regs *regs = task_pt_regs(current);
 
 	preempt_disable();
+	riscv_fpu_invalidate_cpu();
 	csr_set(CSR_STATUS, SR_FS);
 	if ((regs->status & SR_FS) == SR_FS_DIRTY) {
 		__fstate_save_fs_on(current);
diff --git a/arch/riscv/kernel/ptrace.c b/arch/riscv/kernel/ptrace.c
index a0055743d3ba5..2ec5a735f57bb 100644
--- a/arch/riscv/kernel/ptrace.c
+++ b/arch/riscv/kernel/ptrace.c
@@ -79,6 +79,7 @@ static int riscv_fpr_set(struct task_struct *target,
 	int ret;
 	struct __riscv_d_ext_state *fstate = &target->thread.fstate;
 
+	riscv_fpu_invalidate_task(target);
 	ret = user_regset_copyin(&pos, &count, &kbuf, &ubuf, fstate, 0,
 				 offsetof(struct __riscv_d_ext_state, fcsr));
 	if (!ret) {
diff --git a/arch/riscv/kernel/smpboot.c b/arch/riscv/kernel/smpboot.c
index 6436cf1fac067..a7f5df4cc7951 100644
--- a/arch/riscv/kernel/smpboot.c
+++ b/arch/riscv/kernel/smpboot.c
@@ -33,6 +33,7 @@
 #include <asm/numa.h>
 #include <asm/tlbflush.h>
 #include <asm/sections.h>
+#include <asm/fpu.h>
 #include <asm/smp.h>
 #include <uapi/asm/hwcap.h>
 #include <asm/vector.h>
@@ -251,6 +252,7 @@ asmlinkage __visible void smp_callin(void)
 	pr_debug("CPU%u: Booted secondary hartid %lu\n", curr_cpuid,
 		cpuid_to_hartid_map(curr_cpuid));
 
+	riscv_fpu_invalidate_cpu();
 	set_cpu_online(curr_cpuid, true);
 
 	/*
diff --git a/arch/riscv/kernel/suspend.c b/arch/riscv/kernel/suspend.c
index 3d74ac6440491..ca7670ed086bb 100644
--- a/arch/riscv/kernel/suspend.c
+++ b/arch/riscv/kernel/suspend.c
@@ -9,6 +9,7 @@
 #include <linux/ftrace.h>
 #include <linux/suspend.h>
 #include <asm/csr.h>
+#include <asm/fpu.h>
 #include <asm/sbi.h>
 #include <asm/suspend.h>
 
@@ -43,6 +44,7 @@ void suspend_save_csrs(struct suspend_context *context)
 
 void suspend_restore_csrs(struct suspend_context *context)
 {
+	riscv_fpu_invalidate_cpu();
 	riscv_clear_hypervisor_csr();
 
 	csr_write(CSR_SCRATCH, 0);
diff --git a/arch/riscv/kvm/vcpu_fp.c b/arch/riscv/kvm/vcpu_fp.c
index bb11e6757d349..bc57a83d5e2ef 100644
--- a/arch/riscv/kvm/vcpu_fp.c
+++ b/arch/riscv/kvm/vcpu_fp.c
@@ -13,6 +13,7 @@
 #include <linux/nospec.h>
 #include <linux/uaccess.h>
 #include <asm/cpufeature.h>
+#include <asm/fpu.h>
 #include <asm/kvm_isa.h>
 
 #ifdef CONFIG_FPU
@@ -60,6 +61,7 @@ void kvm_riscv_vcpu_guest_fp_restore(struct kvm_cpu_context *cntx,
 
 void kvm_riscv_vcpu_host_fp_save(struct kvm_cpu_context *cntx)
 {
+	riscv_fpu_prepare_guest();
 	/* No need to check host sstatus as it can be modified outside */
 	if (!kvm_riscv_isa_check_host(D))
 		__kvm_riscv_fp_d_save(cntx);
-- 
2.39.2 (Apple Git-143)

