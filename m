Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437434;
	b=F86zK+1LyMgNXDgBZ5jfLumuNm0K+JbwbZVlFyY68d6ejpprY3qAOL6vA+KO2cS7Hozb
	 7HVqnDDEqMtdbBpFuE3YNuihZu4BWn6FKp5KIBgDajNiCL+T3ytyVQ3laj8L5V2mJl5Up
	 owuhZh1d4x4iAW8RPrDyhM3mxhCgFp+pNT7kh2H+Kj2qW5j4Au4h0pOBGZy/N9vBVoDCQ
	 xkKjaGLIGIDqye7OWLkG+szrHMQCH9szUZE9ptvSBiafX8LOoYtOl1yS41uhQVUzckb9S
	 4lrCLASaSmyzOOn7GWN09YCkFXTKgL4NMKJejsoBTogLbfB+4IDfILTv5wWHzkBwRNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437434;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ekZYlU7MxufNPQRA0MWxLPmjxcHZOq0jDtWVs5xcORs=;
	b=kJr8RGYAKlJU5vBwloufbaQOvCl+kPuiwShOfUFFjnTjFRPxuBFu+yQBx2OJypRN66l+
	 t6g1sDJ/Oc7/eTM015BIyXJV2RaFIkHu4N5hUMbK2RJs63qTJf+W5Rp0tulIL1Z/ySbyd
	 L0EOduRAanpxdp3TVS+z0J8JJrckhR0GK1uUFTuaBKK+L6+sWnmto8MrGMWvyJ7rRppq/
	 qMnGRKsZmjE0Fs7SwbeRtOBSi9rtJknF+HMHZxQ1fDt9w1mW9nXbYb+tAQmMmTP8b1sZJ
	 klLtwEeigV6PsE8+ENtc4jgL0r4jIKU2Imz5X3mFQe729nNM+EGFbzecIkjHqH8Ae5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBC9606A683
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDBC9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so1812702b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:57:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437433; x=1799042233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ekZYlU7MxufNPQRA0MWxLPmjxcHZOq0jDtWVs5xcORs=;
        b=JLN29IFnGaH6qqNiziwd7ORypilPJkhOO29A8Uj3AFTvFXzfvOuTK9WOHOv4yf1lM1
         v5W+KqXDYFw/QaGTValLJ/J+o7DZk3ggIxCPfgUi6g8O4goBK9xP5i7tLM4OcTmTNbAs
         BwXsuOQVQCzVFv4xlcLuay2y/OP1RKY5Je8nEQ3ql1JFGgWnzPWFRvSq98kNytul7Gl4
         QhOZ3QTV/IeVQiBOU8PSx2MPCMpzwcRvXU/duX/QyQwg8dDkiqvCvHL5u9e4L0yEUV0y
         O98FbfMa5CPTulFHk8LhX4XWTmd/i3HcHsAF0t2nDXHTGYH3o0v2a6grbUS70odQ5gMB
         53Tg==
X-Forwarded-Encrypted: i=1; AL+hErFifK33Pu/VRDAgIc66JjKIpKRyjhDp5e4nMoMiJRy+NNqCN6BiFYrnIItYwh1IJiIdku9qWFWjC3ljWKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0+OsUHDseIg4d3KN1htQ/htDnZNdYYkvLkIl2SaX6qnrC/4vz
	uWTJhOtrt7AUMCRLIZxYVnc+KmFAmg56HyoVxN9Bd+kBTOuaaKagaFDs
X-Gm-Gg: AZFdTZd8XgWO6HnHhl4RnW5VRWnRkrfEdLJS1gFLqsLa6U9OKuFE2u15gmEWtG1pEg+
	W+90K+QbQSkeQ7z6nii0vffRnOIO8ZxpTfHB1Tej2Vq+e5y2N14DnAKpv7VKZFvXE4bXC8xDS9d
	MPUd2FLAqzWelEXEOQiGN+p5vqw7U25aUxlJY6BYicUPKwussHEBDp6c4zwwzzKOdtP8h+bC3hK
	y8AQAHFaK8nMUPNwmzkO3ouDIbGNhtZ71FhDh9GFa9L2kY9KNaw6wJN4N2ynyBfiFuHJnCnOFL4
	l4XFzu5jHJX/g+lZtsPKcSvQqoUO4Kaik41I/sehcOaap2ajPLCI6dL0aMhrQO1otPqsyZfPOp3
	1br+0iP+dZvECL7sl0nninmnUlxJ55vtiOOYu4lwg4Xq7f2OZJpgDA7cwQYB78LpfStJSbuXgbu
	ZA6B562hGFDSEr3RggZYicp2duXSLCaWD72u5s4GKZpHKw9GU49YvVahMsCjLihKpX0i+w9+/kG
	JN1J57rv6G757vv2yjUs/rW1CLwRLzRKccphVvABTHASFZ5IokXiIVnBwKwdvhHyDbvTsXtB8Ef
	rOmD1x/Pc+/QxC9Ym8iJ2jQVf+fWACx5YZ7A/Mk5kBjZ6j9IFhpAldGBBDG0isZqrtcAWfSI/tR
	gfl4optKsrxKSdK+yvdUIxA==
X-Received: by 2002:a17:90b:3f87:b0:3b9:58e1:d521 with SMTP id 98e67ed59e1d1-3bbbb45558bmr15350352a91.32.1798437433073;
        Sun, 27 Dec 2026 21:57:13 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:12 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Kees Cook <kees@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Juergen Gross <jgross@suse.com>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-watchdog@vger.kernel.org,
	kvmarm@lists.linux.dev,
	virtualization@lists.linux.dev,
	linux-perf-users@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hongyu Xie <xiehongyu1@kylinos.cn>
Subject: [PATCH 2/7] arm64: paravirt: implement kvm_check_and_clear_guest_paused() via PV_TIME_ST
Date: Mon, 28 Dec 2026 13:56:41 +0800
Message-Id: <20261228055646.13626-3-xiehongyu1@kylinos.cn>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
References: <20261228055646.13626-1-xiehongyu1@kylinos.cn>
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

On arm64 virtualized guests, arch/arm64 falls back to
asm-generic/kvm_para.h where kvm_check_and_clear_guest_paused() always
returns false. When a VM or vCPU is paused by the host (e.g., hypervisor
overcommit, live migration, or QMP stop/SIGSTOP), guest stall detectors
that consult kvm_check_and_clear_guest_paused() can emit false-positive
softlockup, RCU CPU stall, or workqueue stall warnings upon resume
(Scenario S2).

Provide an arm64-specific asm/kvm_para.h and implement
kvm_check_and_clear_guest_paused() in arch/arm64/kernel/paravirt.c
using the standard SMCCC PV_TIME_ST stolen-time clock. Track per-CPU
stolen-time deltas under local_irq_save() with guest-execution decay
against a threshold of max(2 * watchdog_thresh / 5, 1s) (matching one
watchdog sample_period so split checks across softlockup, workqueue, and
RCU stall callers neither lose heavy steal bursts nor accumulate low
trickle steal indefinitely). When a pause is detected, reset the
softlockup, workqueue, clocksource, RCU CPU stall, hung-task, and local
NMI touch state. (Asymmetric single-vCPU pauses still checked remotely
by an unpaused buddy CPU or PMU cycle counter remain governed by their
respective detector paths.) On bare metal or without PV_TIME_ST,
static_branch_unlikely() short-circuits with zero hot-path overhead.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 arch/arm64/include/asm/kvm_para.h |  32 +++++++++
 arch/arm64/include/asm/paravirt.h |   7 ++
 arch/arm64/kernel/paravirt.c      | 110 ++++++++++++++++++++++++++++++
 3 files changed, 149 insertions(+)
 create mode 100644 arch/arm64/include/asm/kvm_para.h

diff --git a/arch/arm64/include/asm/kvm_para.h b/arch/arm64/include/asm/kvm_para.h
new file mode 100644
index 000000000000..68c6c2ec341a
--- /dev/null
+++ b/arch/arm64/include/asm/kvm_para.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_ARM64_KVM_PARA_H
+#define _ASM_ARM64_KVM_PARA_H
+#define _ASM_GENERIC_KVM_PARA_H
+
+#include <uapi/asm-generic/kvm_para.h>
+
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+bool kvm_check_and_clear_guest_paused(void);
+#else
+static inline bool kvm_check_and_clear_guest_paused(void)
+{
+	return false;
+}
+#endif
+
+static inline unsigned int kvm_arch_para_features(void)
+{
+	return 0;
+}
+
+static inline unsigned int kvm_arch_para_hints(void)
+{
+	return 0;
+}
+
+static inline bool kvm_para_available(void)
+{
+	return false;
+}
+
+#endif /* _ASM_ARM64_KVM_PARA_H */
diff --git a/arch/arm64/include/asm/paravirt.h b/arch/arm64/include/asm/paravirt.h
index cb037e742372..331dc61f8214 100644
--- a/arch/arm64/include/asm/paravirt.h
+++ b/arch/arm64/include/asm/paravirt.h
@@ -6,6 +6,13 @@
 
 int __init pv_time_init(void);
 
+#if IS_ENABLED(CONFIG_KUNIT) && defined(CONFIG_PARAVIRT_TIME_ACCOUNTING)
+u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec);
+bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+				u64 *last_steal, u64 *last_mono,
+				u64 *accum_ns, bool *inited, u64 thresh_ns);
+#endif
+
 #else
 
 #define pv_time_init() do {} while (0)
diff --git a/arch/arm64/kernel/paravirt.c b/arch/arm64/kernel/paravirt.c
index ef77fcab7f61..7fec876b9c37 100644
--- a/arch/arm64/kernel/paravirt.c
+++ b/arch/arm64/kernel/paravirt.c
@@ -9,10 +9,17 @@
 #define pr_fmt(fmt) "arm-pv: " fmt
 
 #include <linux/arm-smccc.h>
+#include <linux/clocksource.h>
 #include <linux/cpuhotplug.h>
+#include <linux/cpumask.h>
+#include <linux/irqflags.h>
+#include <linux/ktime.h>
+#include <linux/rcupdate.h>
 #include <linux/export.h>
 #include <linux/io.h>
 #include <linux/jump_label.h>
+#include <linux/kvm_para.h>
+#include <linux/nmi.h>
 #include <linux/printk.h>
 #include <linux/psci.h>
 #include <linux/reboot.h>
@@ -20,6 +27,8 @@
 #include <linux/types.h>
 #include <linux/static_call.h>
 #include <linux/sched/cputime.h>
+#include <linux/workqueue.h>
+#include <kunit/visibility.h>
 
 #include <asm/paravirt.h>
 #include <asm/pvclock-abi.h>
@@ -30,6 +39,12 @@ struct pv_time_stolen_time_region {
 };
 
 static DEFINE_PER_CPU(struct pv_time_stolen_time_region, stolen_time_region);
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+static DEFINE_PER_CPU(u64, pv_last_steal_ns);
+static DEFINE_PER_CPU(u64, pv_last_mono_ns);
+static DEFINE_PER_CPU(u64, pv_pause_accum_ns);
+static DEFINE_PER_CPU(bool, pv_steal_inited);
+#endif
 
 static bool steal_acc __initdata = true;
 static int __init parse_no_stealacc(char *arg)
@@ -78,6 +93,10 @@ static int stolen_time_cpu_down_prepare(unsigned int cpu)
 	kaddr = rcu_replace_pointer(reg->kaddr, NULL, true);
 	synchronize_rcu();
 	memunmap(kaddr);
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+	this_cpu_write(pv_pause_accum_ns, 0);
+	this_cpu_write(pv_steal_inited, false);
+#endif
 
 	return 0;
 }
@@ -165,3 +184,94 @@ int __init pv_time_init(void)
 
 	return 0;
 }
+
+#ifdef CONFIG_PARAVIRT_TIME_ACCOUNTING
+VISIBLE_IF_KUNIT u64 arm64_pv_steal_thresh_ns(unsigned int thresh_sec)
+{
+	/*
+	 * Match one watchdog sample_period (2 * watchdog_thresh / 5, 4s at
+	 * default 10s) with a 1s floor so any host pause lasting at least
+	 * one watchdog hrtimer period is caught within a single interval.
+	 */
+	return max_t(u64, (u64)thresh_sec * NSEC_PER_SEC * 2 / 5, NSEC_PER_SEC);
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_thresh_ns);
+
+VISIBLE_IF_KUNIT bool arm64_pv_steal_check_pause(u64 now_steal, u64 now_mono,
+						 u64 *last_steal,
+						 u64 *last_mono,
+						 u64 *accum_ns,
+						 bool *inited, u64 thresh_ns)
+{
+	u64 dt_steal, dt_mono, dt_run, accum;
+
+	if (!*inited || now_steal < *last_steal || now_mono < *last_mono) {
+		*last_steal = now_steal;
+		*last_mono = now_mono;
+		*accum_ns = 0;
+		*inited = true;
+		return false;
+	}
+
+	dt_steal = now_steal - *last_steal;
+	dt_mono = now_mono - *last_mono;
+	dt_run = (dt_mono > dt_steal) ? (dt_mono - dt_steal) : 0;
+	*last_steal = now_steal;
+	*last_mono = now_mono;
+
+	accum = (*accum_ns > dt_run) ? (*accum_ns - dt_run) : 0;
+	accum += dt_steal;
+	if (accum >= thresh_ns) {
+		*accum_ns = 0;
+		return true;
+	}
+
+	*accum_ns = accum;
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(arm64_pv_steal_check_pause);
+
+bool kvm_check_and_clear_guest_paused(void)
+{
+	u64 now_steal, now_mono, thresh_ns;
+	unsigned int thresh_sec = 10;
+	unsigned long flags;
+	bool paused;
+	int cpu;
+
+	if (!static_branch_unlikely(&paravirt_steal_enabled))
+		return false;
+
+#ifdef CONFIG_LOCKUP_DETECTOR
+	thresh_sec = READ_ONCE(watchdog_thresh);
+#endif
+	thresh_ns = arm64_pv_steal_thresh_ns(thresh_sec);
+
+	local_irq_save(flags);
+	cpu = smp_processor_id();
+	now_mono = ktime_get_mono_fast_ns();
+	now_steal = para_steal_clock(cpu);
+	paused = arm64_pv_steal_check_pause(now_steal, now_mono,
+					    this_cpu_ptr(&pv_last_steal_ns),
+					    this_cpu_ptr(&pv_last_mono_ns),
+					    this_cpu_ptr(&pv_pause_accum_ns),
+					    this_cpu_ptr(&pv_steal_inited),
+					    thresh_ns);
+	if (paused) {
+		int c;
+
+		touch_softlockup_watchdog_sync();
+		touch_all_softlockup_watchdogs();
+		for_each_online_cpu(c)
+			wq_watchdog_touch(c);
+		clocksource_touch_watchdog();
+		rcu_cpu_stall_reset();
+		reset_hung_task_detector();
+		touch_nmi_watchdog();
+	}
+	local_irq_restore(flags);
+
+	return paused;
+}
+EXPORT_SYMBOL_GPL(kvm_check_and_clear_guest_paused);
+#endif /* CONFIG_PARAVIRT_TIME_ACCOUNTING */
-- 
2.32.0

