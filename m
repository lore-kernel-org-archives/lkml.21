Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003973;
	b=UhtwM6f6sFP0cXYYx/GQ8d8iHNPTge+4/own8h59B/zr1THsygU/BWUQITGCsiXrbgcE
	 b8KwTLJeOITKxLVdG4TSsszVb9PdjgnjAtmsRNLQz59AdGFeQK0PL1gFfbTRFHXuMgD5N
	 dfT2VrMHNgSlje0KJr66FiGClztwhwoBVk7YxB1zJ6ru2wHS11yzURLwaBzYvcCt2AGJq
	 WYZ3oZ8NRi4lRnEKq4o+Ljq7A4M8nZSjTPSNZBwCRVHtrlwDm1WGdkLYr28CqTA/wK4cN
	 R63G0mpsnkFsnnUdoE7psqv/twkQGkLksL5IDs9+sd/AetsSqMLp+80qmF1vUWCYP6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003973;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PgAyrCFu+qnZ9LQz24oP7OHNJzKt2SBKvSxftyoXM7E=;
	b=HFQ5ZRYEBlUK28FL40QinUOheKVZc9CsWzEtGX9+I6OjdIcQqJnzkkDSYL753jFfs+3d
	 jUFf2AI1lM1T09TCHSIK/9I+ST0QmXdpPGdfilqhPBd0rLGZIE+GcCLQvgxnr1plq6yGI
	 I/sZhu78//Nknz7AykuEOnMgSll3mmnXahWAUi/SOSIk92mcIOHnNnKEMBogEJ6TXFvEd
	 ACakUNjW0vlJZS63qa9iBGwf4gnbzq0gWHxrYs0nXf6O7WFmkdLBkwg8u14apV1dPHYNR
	 egdZLCy/q1y+03wonUhgyraSdGOwkl+gnJBu+6tQlGvHFyKeK+WFo5nLedDwD4jjO5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=DZ93kAiQ;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7222606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7222606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=DZ93kAiQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:subject:date:message-id:in-reply-to:references:
   mime-version:content-transfer-encoding;
  bh=PgAyrCFu+qnZ9LQz24oP7OHNJzKt2SBKvSxftyoXM7E=;
  b=DZ93kAiQc7pX+OswFVv5xdJ4VtI5hfciQiIJk+JvwAj8nMVMagEVFYv8
   mSjfMWIK8dwrI491Eqm1uXFFICpxPbE9m62axdhxIZwLWj43dc8w8ZNqO
   Wetsifmk7iVvWDBhz8D4dx1wWI7/IcsoNuIYW/C47RgzPjtt+wuCCu90O
   0=;
X-CSE-ConnectionGUID: 1HTP56Z0Rc6xPAynPtsYGA==
X-CSE-MsgGUID: /0KPszBCSZmy1HJoLLZAhQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,93,1794870000"; 
   d="scan'208";a="165436268"
Received: from nr-lil-536.grid5000.fr (HELO gros-1.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 16:46:09 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Stian Halseth <stian@itx.no>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 2/2] tick/nohz: Account idle time independently of tick state
Date: Fri, 11 Dec 2026 16:44:33 +0100
Message-Id: <d853d93cf60dcb293acc410294883536a90aa0d1.1797003454.git.keisuke.nishimura@inria.fr>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <a37a6e6bbffa4b57725296d12c47967d423de5d9.1797003454.git.keisuke.nishimura@inria.fr>
References: <a37a6e6bbffa4b57725296d12c47967d423de5d9.1797003454.git.keisuke.nishimura@inria.fr>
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

On CPUs using tick-based CPU time accounting, idle time is accounted
either by periodic ticks or by precise idle accounting when the tick is
stopped. Combining these two accounting mechanisms in the current kernel
can lead to two issues.

First, the two mechanisms introduce a bias towards idle time. Tick
sampling errors in idle and busy time can cancel out, but precise idle
accounting only removes the errors in one direction. Consider the
following situations.

         T0(tick)       T1               T2(tick)
  P1     |---------------|===============|      Busy cputime = A + B
             tick idle       busy               Idle cputime = 0
               A               B

         T0(tick)       T1               T2(tick)
  P2     |===============|---------------|      Busy cputime = 0
              busy           tick idle          Idle cputime = A + B
               A               B

           (no tick)   T1              T2(tick)
  P3  |------  ~~  ------|===============|      Busy cputime = B
         precise idle       busy                Idle cputime = A
            A                B

With tick-based accounting alone (P1 and P2), the errors can cancel each
other out. However, precise idle accounting (P3) eliminates some cases
of busy time overestimation, leading to a bias towards idle time.

Second, busy time before entering precise idle can be lost.  Consider
this situation.

                     T1     (no tick)    T2(wakeup)
  P4  |===============|--------  ~~  --------|  Busy cputime = 0
           busy             precise idle        Idle cputime = B
            A                  B

Busy time is only accounted by the tick, and the tick that would account
A is stopped.

Always use precise idle accounting, whether or not the tick is stopped,
and account for any remaining busy time on idle entry.

The error is expected to be noticeable with CPU bursts shorter than the
tick period. I therefore chose two workloads with such bursts and
measured them in a QEMU/KVM guest with HZ=250, NO_HZ_IDLE,
TICK_CPU_ACCOUNTING and IRQ_TIME_ACCOUNTING. The workloads ran on a vCPU
in an isolated cgroup v2 cpuset partition. The first workload,
stress-ng, ran one CPU worker at 40% load with 2 ms slices for 30
seconds. Its throughput is in bogo ops. The second workload, memcached,
ran with the default options. memtier_benchmark ran on the other vCPU
with 200 connections and no pipelining (default) for 30 seconds at 15000
requests per second (10% of the maximum throughput). I used the mean
latency for the performance evaluation. U+S is the sum of user, nice and
system in /proc/stat of the workload vCPU. Like the cgroup v2 usage, it
excludes irq and softirq time. The table shows the mean of five runs.
Before is the kernel with the previous patch applied.

       cgroup v2 cpu.stat      /proc/stat
Workload   Kernel   usage     U+S  Idle+IOwait    Wall  Throughput/Latency
stress-ng  Before  12.11s   8.48s       21.43s  30.02s  21826 bogo ops
           Patch   12.11s  12.10s       17.78s  30.02s  21856 bogo ops
memcached  Before   3.27s   0.30s       29.51s  31.05s  0.274 ms
           Patch    3.22s   3.29s       26.53s  31.05s  0.263 ms

stress-ng -c1 -l40 --cpu-load-slice 2 --cpu-method int32 -t30s \
    --metrics-brief
memcached -u nobody
memtier_benchmark -s 127.0.0.1 -p 11211 -P memcache_text \
    --test-time=30 --rate-limiting=75

CPU usage in cgroup v2 and performance are about the same on both
kernels. Before the patch, /proc/stat counts a significant portion of
the busy time as idle time. With the patch, /proc/stat matches cgroup v2.

These issues were found with the help of verification and random
testing. I used coding agents to help write this patch.

Fixes: 6a1f6a9dd073 ("tick/sched: Account tickless idle cputime only when tick is stopped")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
I am sending this as an RFC. This brings back the cost that commit
6a1f6a9dd073 avoided for short idle trips. I would appreciate feedback
on the trade-off between accounting accuracy and overhead, as well as on
the overall approach. I am happy to run additional benchmarks, and any
feedback would be welcome.

Design considerations:
- In P4, whether A was user or system time is unknown at T1. This patch
  estimates it from the last tick sample that did not hit the idle task,
  although that sample may have hit another task. Alternatives would be
  to always account A as one type, e.g., system time, which biases the
  result towards that type, or to split A by the CPU's cumulative
  user:system ratio, at the cost of a division on each idle entry.

- The time between idle exit and the next idle entry is accounted as
  idle time if no context switch happened in between. Then only the idle
  task ran, e.g., when it was woken up by a polling IPI, or when the
  woken task was migrated before it ran. Like the tick accounting, which
  accounts the idle task outside IRQs as idle time, this also counts the
  work done by the idle task, such as SMP function calls, as idle time.
  I would appreciate comments on whether this is acceptable.

- Conversely, if a context switch happened, the whole time is accounted
  as busy time, including the time the idle task ran before and after
  the other tasks. In the memcached case above, this made U+S exceed the
  cgroup v2 usage by 2%. Recording when the idle task switches out and
  back in would avoid this. However, it would require a larger change
  that hooks into the scheduler, and it would add a clock read to every
  context switch from and to the idle task.

- Without IRQ_TIME_ACCOUNTING, IRQ and softirq time on the idle task is
  now always accounted as idle time, as it already was while the tick
  was stopped.
---
 include/linux/kernel_stat.h |  20 +++++-
 kernel/sched/cputime.c      | 136 ++++++++++++++++++++++++++++++++----
 kernel/time/tick-sched.c    |  46 +++++++++---
 3 files changed, 177 insertions(+), 25 deletions(-)

diff --git a/include/linux/kernel_stat.h b/include/linux/kernel_stat.h
index 9f0f91dc8d7d..017c8b311a1e 100644
--- a/include/linux/kernel_stat.h
+++ b/include/linux/kernel_stat.h
@@ -43,6 +43,11 @@ struct kernel_cpustat {
 	u64		idle_dyntick_entry;
 	u64		idle_tick_period;
 	u64		idle_tick_overlap;
+	u64		idle_tick_carry_start;
+	u64		idle_tick_carry_end;
+	u64		idle_exit_time;
+	u64		idle_exit_switches;
+	u8		last_tick_index;
 #endif
 	u64		cpustat[NR_STATS];
 };
@@ -113,10 +118,11 @@ static inline unsigned long kstat_cpu_irqs_sum(unsigned int cpu)
 
 #ifdef CONFIG_HAVE_VIRT_CPU_ACCOUNTING_IDLE
 
-static inline void kcpustat_dyntick_start(u64 now) { }
+static inline void kcpustat_dyntick_start(u64 now, u64 tick_start) { }
 static inline void kcpustat_dyntick_stop(u64 now, u64 tick_start) { }
 static inline void kcpustat_irq_enter(u64 now) { }
 static inline void kcpustat_irq_exit(u64 now) { }
+static inline void kcpustat_tick_forward(u64 tick_start) { }
 static inline bool kcpustat_idle_dyntick(void) { return false; }
 
 extern u64 arch_kcpustat_field_idle(int cpu);
@@ -134,7 +140,7 @@ static inline u64 kcpustat_field_iowait(int cpu)
 
 #else /* !CONFIG_HAVE_VIRT_CPU_ACCOUNTING_IDLE */
 
-extern void kcpustat_dyntick_start(u64 now);
+extern void kcpustat_dyntick_start(u64 now, u64 tick_start);
 extern void kcpustat_dyntick_stop(u64 now, u64 tick_start);
 extern void kcpustat_irq_enter(u64 now);
 extern void kcpustat_irq_exit(u64 now);
@@ -146,6 +152,14 @@ static inline bool kcpustat_idle_dyntick(void)
 	return __this_cpu_read(kernel_cpustat.idle_dyntick);
 }
 
+extern void __kcpustat_tick_forward(u64 tick_start);
+
+static inline void kcpustat_tick_forward(u64 tick_start)
+{
+	if (unlikely(__this_cpu_read(kernel_cpustat.idle_tick_carry_end)))
+		__kcpustat_tick_forward(tick_start);
+}
+
 #endif /* !CONFIG_HAVE_VIRT_CPU_ACCOUNTING_IDLE */
 
 #else
@@ -162,6 +176,8 @@ static inline bool kcpustat_idle_dyntick(void)
 {
 	return false;
 }
+
+static inline void kcpustat_tick_forward(u64 tick_start) { }
 #endif /* CONFIG_NO_HZ_COMMON */
 
 extern u64 get_cpu_idle_time_us(int cpu, u64 *last_update_time);
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 79ea5d9e4c41..40f903fe1241 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -452,30 +452,91 @@ static void kcpustat_idle_start(struct kernel_cpustat *kc, u64 now)
 	write_seqcount_end(&kc->idle_sleeptime_seq);
 }
 
+/*
+ * Start the overlap of the tick period that starts at @tick_start. It
+ * contains the part of the carry, if any, that falls into this period.
+ */
+static void kcpustat_start_tick_period(struct kernel_cpustat *kc, u64 tick_start)
+{
+	u64 from = max(kc->idle_tick_carry_start, tick_start);
+	u64 to = min(kc->idle_tick_carry_end, tick_start + TICK_NSEC);
+
+	kc->idle_tick_period = tick_start;
+	kc->idle_tick_overlap = to > from ? to - from : 0;
+	kc->idle_tick_carry_start = 0;
+	kc->idle_tick_carry_end = 0;
+}
+
+/*
+ * Add [@from, @now) to the overlap of the tick period that starts at
+ * @tick_start. If that tick is late, the part after the period end is
+ * kept as carry until the period of the next tick is known.
+ */
+static void kcpustat_add_tick_overlap(struct kernel_cpustat *kc, u64 tick_start,
+				      u64 from, u64 now)
+{
+	u64 end = tick_start + TICK_NSEC;
+
+	if (kc->idle_tick_period != tick_start)
+		kcpustat_start_tick_period(kc, tick_start);
+	if (now <= from)
+		return;
+	if (from < end)
+		kc->idle_tick_overlap += min(now, end) - from;
+	if (now > end) {
+		if (!kc->idle_tick_carry_end)
+			kc->idle_tick_carry_start = max(from, end);
+		kc->idle_tick_carry_end = now;
+	}
+}
+
+/*
+ * A late tick has forwarded the next tick past the skipped periods, which
+ * no tick accounts. Keep only the carry within the next tick's period,
+ * which starts at @tick_start.
+ */
+void __kcpustat_tick_forward(u64 tick_start)
+{
+	kcpustat_start_tick_period(kcpustat_this_cpu, tick_start);
+}
+
 void kcpustat_dyntick_stop(u64 now, u64 tick_start)
 {
 	struct kernel_cpustat *kc = kcpustat_this_cpu;
 
-	if (!vtime_generic_enabled_this_cpu()) {
-		WARN_ON_ONCE(!kc->idle_dyntick);
-		if (kc->idle_tick_period != tick_start) {
-			kc->idle_tick_period = tick_start;
-			kc->idle_tick_overlap = 0;
-		}
-		tick_start = max(tick_start, kc->idle_dyntick_entry);
+	/*
+	 * The tick may have switched from periodic mode while idle. Then
+	 * kcpustat_dyntick_start() was not called on idle entry, so there is
+	 * nothing to stop.
+	 */
+	if (!vtime_generic_enabled_this_cpu() && kc->idle_dyntick) {
 		/*
 		 * After a switch from the jiffies clocksource the tick can be
 		 * armed more than a tick ahead, so the period may not have
 		 * started yet.
 		 */
-		if (now > tick_start)
-			kc->idle_tick_overlap += now - tick_start;
+		kcpustat_add_tick_overlap(kc, tick_start,
+					  max(tick_start, kc->idle_dyntick_entry), now);
 		kcpustat_idle_stop(kc, now);
 		kc->idle_dyntick = false;
+		kc->idle_exit_time = now;
+		kc->idle_exit_switches = this_rq()->nr_switches;
 		vtime_dyntick_stop();
 	}
 }
 
+/*
+ * Record the cpustat index of this tick unless it hit the idle task.
+ * The busy time accounted at the next idle entry uses it.
+ */
+static inline void kcpustat_save_last_tick_index(struct task_struct *p, int user_tick)
+{
+	if (user_tick)
+		kcpustat_this_cpu->last_tick_index = task_nice(p) > 0 ? CPUTIME_NICE : CPUTIME_USER;
+	else if (p != this_rq()->idle || irq_count() != HARDIRQ_OFFSET)
+		kcpustat_this_cpu->last_tick_index = CPUTIME_SYSTEM;
+}
+
 /*
  * The first tick after dyntick-idle covers a period that the dyntick-idle
  * accounting may already have accounted in part.
@@ -489,11 +550,59 @@ static inline u64 kcpustat_tick_overlap(void)
 	return overlap;
 }
 
-void kcpustat_dyntick_start(u64 now)
+/*
+ * On idle entry, account the busy time that no tick has accounted yet.
+ * The next tick skips this time as overlap.
+ *
+ * If a tick arrived since the last idle exit, account from the tick:
+ *
+ *      idle exit        tick                     idle entry
+ *   -------|==============|=========================|-------
+ *     idle       busy                busy              idle
+ *                         |<---- accounted here --->|
+ *
+ * Otherwise, account from idle exit:
+ *
+ *      idle exit                                 idle entry
+ *   -------|========================================|-------
+ *     idle                     busy                    idle
+ *          |<------------- accounted here --------->|
+ */
+static void kcpustat_account_remaining_busy(struct kernel_cpustat *kc, u64 now, u64 tick_start)
+{
+	u64 from = max(kc->idle_exit_time, tick_start);
+	u64 delta;
+
+	if (kc->idle_exit_time && now > from) {
+		delta = now - from;
+		kcpustat_add_tick_overlap(kc, tick_start, from, now);
+		/*
+		 * Steal and IRQ time in this period are already accounted
+		 * separately. Subtract them here, as the next tick does for
+		 * its own period. Otherwise they would be counted twice, or
+		 * subtracted from the next tick's period instead.
+		 */
+		delta -= account_other_time(delta);
+		/*
+		 * Only the idle task ran since idle exit. Like the tick
+		 * accounting, account its work, such as SMP function calls, as
+		 * idle time.
+		 */
+		if (this_rq()->nr_switches == kc->idle_exit_switches)
+			account_idle_time(delta);
+		else
+			kc->cpustat[kc->last_tick_index] += delta;
+	}
+	kc->idle_exit_time = 0;
+}
+
+void kcpustat_dyntick_start(u64 now, u64 tick_start)
 {
 	struct kernel_cpustat *kc = kcpustat_this_cpu;
 
 	if (!vtime_generic_enabled_this_cpu()) {
+		if (!vtime_accounting_enabled_this_cpu())
+			kcpustat_account_remaining_busy(kc, now, tick_start);
 		vtime_dyntick_start();
 		kc->idle_dyntick = true;
 		kc->idle_dyntick_entry = now;
@@ -505,7 +614,7 @@ void kcpustat_irq_enter(u64 now)
 {
 	struct kernel_cpustat *kc = kcpustat_this_cpu;
 
-	if (!vtime_generic_enabled_this_cpu() &&
+	if (!vtime_generic_enabled_this_cpu() && kc->idle_dyntick &&
 	    (irqtime_enabled() || vtime_accounting_enabled_this_cpu()))
 		kcpustat_idle_stop(kc, now);
 }
@@ -521,7 +630,7 @@ void kcpustat_irq_exit(u64 now)
 	 * as the irqtime config is enabled to handle case where irqtime
 	 * accounting got runtime disabled in the middle of an IRQ.
 	 */
-	if (!vtime_generic_enabled_this_cpu() &&
+	if (!vtime_generic_enabled_this_cpu() && kc->idle_dyntick &&
 	    (IS_ENABLED(CONFIG_IRQ_TIME_ACCOUNTING) || vtime_accounting_enabled_this_cpu()))
 		kcpustat_idle_start(kc, now);
 }
@@ -565,6 +674,8 @@ u64 kcpustat_field_iowait(int cpu)
 }
 EXPORT_SYMBOL_GPL(kcpustat_field_iowait);
 #else
+static inline void kcpustat_save_last_tick_index(struct task_struct *p, int user_tick) { }
+
 static inline u64 kcpustat_tick_overlap(void)
 {
 	return 0;
@@ -737,6 +848,7 @@ void account_process_tick(struct task_struct *p, int user_tick)
 		return;
 
 	overlap = kcpustat_tick_overlap();
+	kcpustat_save_last_tick_index(p, user_tick);
 
 	/*
 	 * When returning from idle, many ticks can get accounted at
diff --git a/kernel/time/tick-sched.c b/kernel/time/tick-sched.c
index 42686495d2b9..4076e186e99e 100644
--- a/kernel/time/tick-sched.c
+++ b/kernel/time/tick-sched.c
@@ -328,6 +328,7 @@ static enum hrtimer_restart tick_nohz_handler(struct hrtimer *timer)
 		return HRTIMER_NORESTART;
 
 	hrtimer_forward(timer, now, TICK_NSEC);
+	kcpustat_tick_forward(hrtimer_get_expires(timer) - TICK_NSEC);
 
 	return HRTIMER_RESTART;
 }
@@ -1200,10 +1201,8 @@ void tick_nohz_idle_stop_tick(void)
 		ts->idle_sleeps++;
 		ts->idle_expires = expires;
 
-		if (!was_stopped && tick_sched_flag_test(ts, TS_FLAG_STOPPED)) {
-			kcpustat_dyntick_start(ts->idle_entrytime);
+		if (!was_stopped && tick_sched_flag_test(ts, TS_FLAG_STOPPED))
 			nohz_balance_enter_idle(cpu);
-		}
 	} else {
 		tick_nohz_retain_tick(ts);
 	}
@@ -1228,6 +1227,8 @@ static void tick_nohz_clock_wakeup(struct tick_sched *ts)
 	}
 }
 
+static ktime_t tick_nohz_period_start(struct tick_sched *ts, ktime_t now);
+
 /**
  * tick_nohz_idle_enter - prepare for entering idle on the current CPU
  *
@@ -1248,6 +1249,10 @@ void tick_nohz_idle_enter(void)
 	WARN_ON_ONCE(ts->timer_expires_base);
 	tick_sched_flag_set(ts, TS_FLAG_INIDLE);
 	ts->idle_entrytime = ktime_get();
+	/* In periodic mode, the tick period boundaries are unknown */
+	if (tick_sched_flag_test(ts, TS_FLAG_NOHZ | TS_FLAG_HIGHRES))
+		kcpustat_dyntick_start(ts->idle_entrytime,
+				       tick_nohz_period_start(ts, ts->idle_entrytime));
 	tick_nohz_clock_sleep(ts);
 }
 
@@ -1277,8 +1282,7 @@ void tick_nohz_irq_exit(void)
 	if (tick_sched_flag_test(ts, TS_FLAG_INIDLE)) {
 		tick_nohz_clock_sleep(ts);
 		ts->idle_entrytime = ktime_get();
-		if (tick_sched_flag_test(ts, TS_FLAG_STOPPED))
-			kcpustat_irq_exit(ts->idle_entrytime);
+		kcpustat_irq_exit(ts->idle_entrytime);
 	} else {
 		tick_nohz_full_update_tick(ts);
 	}
@@ -1374,10 +1378,27 @@ unsigned long tick_nohz_get_idle_calls_cpu(int cpu)
 	return ts->idle_calls;
 }
 
+/*
+ * Return the start of the period that the next tick accounts. The period
+ * ends at last_tick if the tick is stopped, otherwise at the sched_timer
+ * expiry, which may already have passed.
+ */
+static ktime_t tick_nohz_period_start(struct tick_sched *ts, ktime_t now)
+{
+	ktime_t next;
+
+	if (tick_sched_flag_test(ts, TS_FLAG_STOPPED)) {
+		tick_nohz_forward_last_tick(ts, now);
+		next = ts->last_tick;
+	} else {
+		next = hrtimer_get_expires(&ts->sched_timer);
+	}
+	return next - TICK_NSEC;
+}
+
 static void tick_nohz_dyntick_stop(struct tick_sched *ts, ktime_t now)
 {
-	tick_nohz_forward_last_tick(ts, now);
-	kcpustat_dyntick_stop(now, ts->last_tick - TICK_NSEC);
+	kcpustat_dyntick_stop(now, tick_nohz_period_start(ts, now));
 }
 
 static void tick_nohz_idle_update_tick(struct tick_sched *ts, ktime_t now)
@@ -1422,11 +1443,11 @@ void tick_nohz_idle_exit(void)
 	tick_sched_flag_clear(ts, TS_FLAG_INIDLE);
 	tick_nohz_clock_wakeup(ts);
 
-	if (tick_sched_flag_test(ts, TS_FLAG_STOPPED)) {
-		now = ktime_get();
+	now = ktime_get();
+	if (tick_sched_flag_test(ts, TS_FLAG_NOHZ | TS_FLAG_HIGHRES))
 		tick_nohz_dyntick_stop(ts, now);
+	if (tick_sched_flag_test(ts, TS_FLAG_STOPPED))
 		tick_nohz_idle_update_tick(ts, now);
-	}
 }
 
 /*
@@ -1481,8 +1502,11 @@ static inline void tick_nohz_irq_enter(void)
 
 	tick_nohz_clock_wakeup(ts);
 
-	if (!tick_sched_flag_test(ts, TS_FLAG_STOPPED))
+	if (!tick_sched_flag_test(ts, TS_FLAG_STOPPED)) {
+		if (tick_sched_flag_test(ts, TS_FLAG_INIDLE))
+			kcpustat_irq_enter(ktime_get());
 		return;
+	}
 
 	now = ktime_get();
 	kcpustat_irq_enter(now);
-- 
2.34.1

