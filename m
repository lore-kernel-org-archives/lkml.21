Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437472;
	b=aFO8QNR5Uck/a3UDOV7FR25A0VBPE1KJbO5nwYO1IeQPAnn4xt6T7BrqA37ofdfdHt9x
	 OW0UPCp/5Od851LNavgw7okva5teA29M8riigJkOn13g5wvmiTL2WvX3jC6JGeO3S/7bk
	 n9zDCMhTIWzXilrjQKuWOekzlaLbZA4KDyuwOmIARwvrwzoWdVESjQzfEvPbVWteGizvm
	 ykaysQBXXOCMzszy7NbA/vYNR6l5A457PuY8HMvRd0pUvCjzvgvN0/Cvufe3QL/hD3QkM
	 PqSbiqZg5g76OaEbQWVx8PTtXB3b+2zaIpvs3m0YppmaXw45qWdxvu9vdKe2bPK0Qaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437472;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fKO4t+54p/JAe0+kdDvd+IS9lsOXPcg/ppe4UtcIGGY=;
	b=4VnaMqnkXUuK+oo8lsKZVWaWS/r7s989S4/8fP5pYycljkmi5diZ6QvbmJGhLFnnOFed
	 9c9/gU8fTiJex0r8U/9ervSaKP2JfCjSzPQ9BWC9L5XxKhe66WIsPOj9Hfp0GmN3BRHDh
	 j1VBdDgfUd0GZCARl7pAd5FRVOujIuzHUMpfeWfTnBMtAp+FMqu3WE0eA9nw35XWhxbAg
	 7LWeRh8HrnX85VPwvY8vvcHT+Qz9kXV3oExjWZ/UdsWe10Vk4p3LduZ2znAbRVEsYis/I
	 3yobLwVK2XSPFdK7CR48WfAdNoPQgzf/+7Hs6FdgTQu9jN17JcHTj7B+ZkHjMwtCGCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4F1606A684
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:57:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4F1606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so5104372b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:57:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437471; x=1799042271;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fKO4t+54p/JAe0+kdDvd+IS9lsOXPcg/ppe4UtcIGGY=;
        b=N1YUAT0QE81xHM97j4nCkj9CQKb4mb7hc4FsVfCI+yvfgcfILhcNVmMrT2Pjm+IYGn
         Z7+8DR0JXx/x9jyyKFfXSkYYaSBOBioMiTVsTUJlZJy/kEdfa4FHmwzaDXlqzNNfNsVf
         a+sx6DXkbO8oDd+ku15Bx1Qi3+Scy6+MHP8bBI0/u1gtTpG0Otnq7K7/3apQZSlwbdNC
         6kpqkih/jzH3AlZaHwXFaOFmjbLB4BhNfVltW4UOl8q8PkgVQY16oJRoKR/G5z1LygR/
         tHN4fehOYmM5Jc/vkWC3EwsjLpfYZ60v6xIPNhBACcShGrt905/g37XbwQHqxdpSpINM
         NNgg==
X-Forwarded-Encrypted: i=1; AL+hErHurqTZoTJphUmrYnuspvQts1vqb01gWFdD+OrXcQATGHwv+dIzpbJ/b97Z/JJzNsbbIG4/l9wjq9ML0HY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFigR0g+HJJ2c57mmYM78PMY1FbqMyZ/lHnlPEAg1FZKetzAZUi
	/jN6+/nvus6BSWO8kTgPptrT0eyui7POdhbz51Z3psQOfn+OI/Ezm925aMsYbdMuWtGZLlxg
X-Gm-Gg: AZFdTZd5CEl0Ilo9tEGOhqIa2VHsGZ5hIhx+Ihdy/LOSE39R/UKojYFYV9qT0DncQi/
	g76Z1lmPGdZ8oDwaX2Cf+eyfJ6UAgcWkmb6hbgd9bz0DsGcjziyT27RU1kj+CKbE/IcqoJcwcmS
	LN4I+ZhonydcBpqAODyUepK8+LuuKb3ZFXOYSpMrfronHz/s7psssG5K5Mg2r1EZF5ZkTbHIvAN
	ytvVWUL5Twb3ogEwVVXLB5A4mgqacWE+s1oM/y5mcDLLrWx2/qLfi+Z5JT9ijVz7gPYQVVNcXMf
	2Xr0Q7YzsPT9r7zpGNVVdvCvvDbgkiC2x59gli/7Mn97X8yf1aFg8ScVM2NI5lvV7IQ3LEpU9lC
	VVFJuwd2gBVA6Fzw1VXjtBNFyjglj/7u2AC7Iza6O6uGPU71K6jUJvyehfFNVU7jMtBLtws+CH7
	Izo/d5E47n0B4CJs0ibCVsc+lIJ42u9pi1/NhvSXIk4fSL4nKAJRK5kRptzEpinUtshovGUOt6L
	4ywQIdXSZbI7QoxkPRFVFtBkeFMqdkbRy+BIBUzs79uYuO4g/RjOObpc4wpgOPH89Pkcujs6IIm
	0zTa02v+3zWKiPpshfHGqgIyPuxGwbI1p4ZkhvF+57WIP2uNSjEdQ5guTwh9jxAf25TWMMagTkt
	zdsycUgCkOU0lWpsvjiwXqQ==
X-Received: by 2002:a17:90b:3ec5:b0:3b0:abb7:3fdc with SMTP id 98e67ed59e1d1-3bbbb7dc339mr16205510a91.60.1798437470523;
        Sun, 27 Dec 2026 21:57:50 -0800 (PST)
Received: from localhost.localdomain ([134.195.101.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm22276555a91.2.2026.12.27.21.57.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:57:50 -0800 (PST)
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
Subject: [PATCH 6/7] watchdog: add cross-CPU idle diagnostics and nohz_full heartbeat monitor
Date: Mon, 28 Dec 2026 13:56:45 +0800
Message-Id: <20261228055646.13626-7-xiehongyu1@kylinos.cn>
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

Extend hardlockup diagnostics to address two arm64 blind spots:

1. Pseudo-cpuidle / illegal WFI lockups (Scenario S0): when a buddy CPU
   detects a remote hardlockup, log the target CPU's read-only
   idle_cpu() and tick_nohz_tick_stopped_cpu() state to distinguish
   legitimate deep cpuidle from an active kernel thread wedged in an
   IRQ-disabled WFI.
2. Isolated nohz_full cores (Scenario S4): provide cacheline-aligned
   per-CPU lockless heartbeat APIs (watchdog_nohz_heartbeat_register,
   unregister, kick) and /proc/sys/kernel/watchdog_nohz_thresh (default
   0, disabled) so housekeeping CPUs can externally monitor isolated
   polling loops with zero tick/NMI jitter and trigger a cross-CPU
   backtrace only when heartbeats stall past the threshold.

Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 Documentation/admin-guide/sysctl/kernel.rst |  13 ++
 include/linux/nmi.h                         |  14 ++
 kernel/watchdog.c                           | 209 +++++++++++++++++++-
 3 files changed, 235 insertions(+), 1 deletion(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index dfa9b06c03de..1ffb793676d4 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1756,3 +1756,16 @@ The counter resets automatically whenever hrtimer interrupts advance.
 Valid values are 0 through 100 (default: 3). Setting this tunable to 0
 restores legacy unlimited exemptions. KGDB debugger sessions are
 exempted automatically.
+
+
+watchdog_nohz_thresh
+====================
+
+Timeout in seconds for external zero-jitter heartbeat monitoring of
+isolated (``nohz_full``) CPUs registered via
+``watchdog_nohz_heartbeat_register()``. Housekeeping CPUs periodically
+check registered per-CPU cacheline-aligned counters without injecting
+timer ticks or NMI interrupts onto the isolated CPU until a stall is
+detected, at which point a cross-CPU backtrace is triggered.
+
+Valid values are 0 through 600 (default: 0, disabled).
diff --git a/include/linux/nmi.h b/include/linux/nmi.h
index 805449f1fa79..b2c48ed3e82b 100644
--- a/include/linux/nmi.h
+++ b/include/linux/nmi.h
@@ -99,10 +99,24 @@ static inline void arch_touch_nmi_watchdog(void) { }
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 void watchdog_hardlockup_touch_cpu(unsigned int cpu);
 void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs);
+void watchdog_nohz_heartbeat_register(unsigned int cpu);
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu);
+void watchdog_nohz_heartbeat_kick(void);
 #if IS_ENABLED(CONFIG_KUNIT)
 bool watchdog_touch_budget_allow(bool hrint_advanced, unsigned int *consec,
 				 unsigned int budget, bool in_debugger);
+bool watchdog_is_illegal_wfi_suspect(int idle, bool tick_stopped);
+bool watchdog_nohz_hb_check_one(u64 cur_beats, u64 *saved_beats,
+				unsigned long *last_jiffies, bool *warned,
+				unsigned long now_jiffies,
+				unsigned long thresh_jiffies);
+bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu);
+u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu);
 #endif
+#else
+static inline void watchdog_nohz_heartbeat_register(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_unregister(unsigned int cpu) { }
+static inline void watchdog_nohz_heartbeat_kick(void) { }
 #endif
 
 #if defined(CONFIG_HARDLOCKUP_DETECTOR_PERF)
diff --git a/kernel/watchdog.c b/kernel/watchdog.c
index e665d567f775..23c6ac4544b3 100644
--- a/kernel/watchdog.c
+++ b/kernel/watchdog.c
@@ -24,6 +24,7 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/nmi.h>
+#include <linux/spinlock.h>
 #include <linux/stop_machine.h>
 #include <linux/sysctl.h>
 #include <linux/tick.h>
@@ -150,6 +151,7 @@ __setup("nmi_watchdog=", hardlockup_panic_setup);
  * Setting to 0 restores legacy unlimited touch exemptions.
  */
 static unsigned int __read_mostly sysctl_watchdog_touch_budget = 3;
+static unsigned int __read_mostly sysctl_watchdog_nohz_thresh;
 
 static int __init watchdog_touch_budget_setup(char *str)
 {
@@ -284,6 +286,13 @@ static bool watchdog_hardlockup_consume_touch(unsigned int cpu)
 	return false;
 }
 
+VISIBLE_IF_KUNIT bool watchdog_is_illegal_wfi_suspect(int idle,
+						      bool tick_stopped)
+{
+	return !idle && !tick_stopped;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_is_illegal_wfi_suspect);
+
 static void watchdog_hardlockup_kick(void)
 {
 	int new_interrupts;
@@ -362,7 +371,19 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	 * get the message about the lockup out.
 	 */
 	this_cpu = smp_processor_id();
-	pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n", this_cpu, cpu);
+	if (cpu != this_cpu) {
+		int idle = idle_cpu(cpu);
+		bool tick_stopped = tick_nohz_tick_stopped_cpu(cpu);
+		bool wfi_suspect = watchdog_is_illegal_wfi_suspect(idle,
+								   tick_stopped);
+
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u (idle_cpu=%d, tick_stopped=%d%s)\n",
+			 this_cpu, cpu, idle, tick_stopped,
+			 wfi_suspect ? ", active/possible-illegal-WFI" : "");
+	} else {
+		pr_emerg("CPU%u: Watchdog detected hard LOCKUP on cpu %u\n",
+			 this_cpu, cpu);
+	}
 	printk_cpu_sync_get_irqsave(flags);
 
 	print_modules();
@@ -391,10 +412,184 @@ void watchdog_hardlockup_check(unsigned int cpu, struct pt_regs *regs)
 	per_cpu(watchdog_hardlockup_warned, cpu) = true;
 }
 
+/*
+ * Split the isolated nohz_full writer counter (beats) from the housekeeping
+ * monitor state (lock, saved_beats, last_advance_jiffies, registered, warned)
+ * onto separate SMP cache lines so 1 Hz housekeeping updates never dirty or
+ * invalidate the isolated CPU's L1D cache line.
+ */
+struct watchdog_nohz_hb_cnt {
+	atomic64_t beats;
+} ____cacheline_aligned_in_smp;
+
+struct watchdog_nohz_hb_mon {
+	raw_spinlock_t lock;
+	u64 saved_beats;
+	unsigned long last_advance_jiffies;
+	bool registered;
+	bool warned;
+} ____cacheline_aligned_in_smp;
+
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_cnt, watchdog_nohz_hb_cnts);
+static DEFINE_PER_CPU(struct watchdog_nohz_hb_mon, watchdog_nohz_hb_mons) = {
+	.lock = __RAW_SPIN_LOCK_UNLOCKED(watchdog_nohz_hb_mons.lock),
+};
+
+static atomic_long_t watchdog_nohz_last_scan =
+	ATOMIC_LONG_INIT(INITIAL_JIFFIES - HZ);
+
+void watchdog_nohz_heartbeat_register(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt;
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+
+	if (cpu >= nr_cpu_ids)
+		return;
+	cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	mon->saved_beats = atomic64_read(&cnt->beats);
+	mon->last_advance_jiffies = jiffies;
+	mon->warned = false;
+	WRITE_ONCE(mon->registered, true);
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_register);
+
+void watchdog_nohz_heartbeat_unregister(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_mon *mon;
+	unsigned long flags;
+
+	if (cpu >= nr_cpu_ids)
+		return;
+	mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	WRITE_ONCE(mon->registered, false);
+	mon->warned = false;
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_unregister);
+
+static void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu)
+{
+	struct watchdog_nohz_hb_cnt *cnt = per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+	struct watchdog_nohz_hb_mon *mon = per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&mon->lock, flags);
+	if (mon->registered) {
+		mon->saved_beats = atomic64_read(&cnt->beats);
+		mon->last_advance_jiffies = jiffies;
+		mon->warned = false;
+	}
+	raw_spin_unlock_irqrestore(&mon->lock, flags);
+}
+
+void watchdog_nohz_heartbeat_kick(void)
+{
+	/*
+	 * Callers are pinned polling loops on an isolated nohz_full CPU;
+	 * use raw_cpu_ptr() like arch_touch_nmi_watchdog() so preemptible
+	 * task-context polling loops do not trip CONFIG_DEBUG_PREEMPT.
+	 */
+	atomic64_inc(raw_cpu_ptr(&watchdog_nohz_hb_cnts.beats));
+}
+EXPORT_SYMBOL_GPL(watchdog_nohz_heartbeat_kick);
+
+VISIBLE_IF_KUNIT bool watchdog_nohz_heartbeat_is_registered(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids)
+		return false;
+	return READ_ONCE(per_cpu_ptr(&watchdog_nohz_hb_mons, cpu)->registered);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_is_registered);
+
+VISIBLE_IF_KUNIT u64 watchdog_nohz_heartbeat_read_beats(unsigned int cpu)
+{
+	if (cpu >= nr_cpu_ids)
+		return 0;
+	return atomic64_read(&per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu)->beats);
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_heartbeat_read_beats);
+
+VISIBLE_IF_KUNIT bool watchdog_nohz_hb_check_one(u64 cur_beats, u64 *saved_beats,
+						 unsigned long *last_jiffies,
+						 bool *warned,
+						 unsigned long now_jiffies,
+						 unsigned long thresh_jiffies)
+{
+	if (cur_beats != *saved_beats) {
+		*saved_beats = cur_beats;
+		*last_jiffies = now_jiffies;
+		*warned = false;
+		return false;
+	}
+
+	if (!*warned && time_after_eq(now_jiffies, *last_jiffies + thresh_jiffies)) {
+		*warned = true;
+		return true;
+	}
+
+	return false;
+}
+EXPORT_SYMBOL_IF_KUNIT(watchdog_nohz_hb_check_one);
+
+static void watchdog_nohz_check_stalls(void)
+{
+	unsigned int thresh = READ_ONCE(sysctl_watchdog_nohz_thresh);
+	unsigned long now = jiffies;
+	unsigned long prev;
+	unsigned int cpu;
+
+	if (!thresh)
+		return;
+
+	prev = atomic_long_read(&watchdog_nohz_last_scan);
+	if (time_before(now, prev + HZ))
+		return;
+	if (!atomic_long_try_cmpxchg(&watchdog_nohz_last_scan, &prev, now))
+		return;
+
+	for_each_online_cpu(cpu) {
+		struct watchdog_nohz_hb_cnt *cnt =
+			per_cpu_ptr(&watchdog_nohz_hb_cnts, cpu);
+		struct watchdog_nohz_hb_mon *mon =
+			per_cpu_ptr(&watchdog_nohz_hb_mons, cpu);
+		unsigned long flags;
+		bool stalled = false;
+		u64 beats = 0;
+
+		if (!READ_ONCE(mon->registered))
+			continue;
+
+		raw_spin_lock_irqsave(&mon->lock, flags);
+		if (mon->registered) {
+			beats = atomic64_read(&cnt->beats);
+			stalled = watchdog_nohz_hb_check_one(beats,
+							     &mon->saved_beats,
+							     &mon->last_advance_jiffies,
+							     &mon->warned, now,
+							     secs_to_jiffies(thresh));
+		}
+		raw_spin_unlock_irqrestore(&mon->lock, flags);
+
+		if (stalled) {
+			pr_emerg("nohz_full CPU%u heartbeat stalled for >=%us (beats=%llu, idle_cpu=%d, tick_stopped=%d)\n",
+				 cpu, thresh, beats, idle_cpu(cpu),
+				 tick_nohz_tick_stopped_cpu(cpu));
+			trigger_single_cpu_backtrace(cpu);
+		}
+	}
+}
+
 #else /* CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
 static inline void watchdog_hardlockup_kick(void) { }
 static inline void watchdog_hardlockup_reset_touch_state(unsigned int cpu) { }
+static inline void watchdog_nohz_check_stalls(void) { }
+static inline void watchdog_nohz_heartbeat_rearm_cpu(unsigned int cpu) { }
 
 #endif /* !CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER */
 
@@ -914,6 +1109,7 @@ static enum hrtimer_restart watchdog_timer_fn(struct hrtimer *hrtimer)
 					1 : sysctl_softlockup_all_cpu_backtrace;
 
 	watchdog_hardlockup_kick();
+	watchdog_nohz_check_stalls();
 
 	/* kick the softlockup detector */
 	if (completion_done(this_cpu_ptr(&softlockup_completion))) {
@@ -1092,6 +1288,7 @@ static void softlockup_start_all(void)
 
 int lockup_detector_online_cpu(unsigned int cpu)
 {
+	watchdog_nohz_heartbeat_rearm_cpu(cpu);
 	if (cpumask_test_cpu(cpu, &watchdog_allowed_mask))
 		watchdog_enable(cpu);
 	return 0;
@@ -1315,6 +1512,7 @@ static int proc_watchdog_cpumask(const struct ctl_table *table, int write,
 static const int sixty = 60;
 #if defined(CONFIG_HARDLOCKUP_DETECTOR) && defined(CONFIG_HARDLOCKUP_DETECTOR_COUNTS_HRTIMER)
 static const int one_hundred = 100;
+static const int six_hundred = 600;
 #endif
 
 static const struct ctl_table watchdog_sysctls[] = {
@@ -1392,6 +1590,15 @@ static const struct ctl_table watchdog_sysctls[] = {
 		.extra1		= SYSCTL_ZERO,
 		.extra2		= (void *)&one_hundred,
 	},
+	{
+		.procname	= "watchdog_nohz_thresh",
+		.data		= &sysctl_watchdog_nohz_thresh,
+		.maxlen		= sizeof(unsigned int),
+		.mode		= 0644,
+		.proc_handler	= proc_douintvec_minmax,
+		.extra1		= SYSCTL_ZERO,
+		.extra2		= (void *)&six_hundred,
+	},
 #endif
 	{
 		.procname	= "hardlockup_panic",
-- 
2.32.0

