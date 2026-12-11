Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003921;
	b=cvzMLQipB5uaBJww8lOfYOhVA03AfWS9Ir7oZOxnjUWHKpCIEA4SEAbnYv/J/Lt2VSRp
	 2wEBcMpM0PnMdTtgpYGdoQ6NNRHXLryHQlunTcj7lbakQRCpxaSwQnY9yC4Z9IDSNCLeS
	 6qnQvmVFMSwwIdUZsW9wWkA/JKCWaXVq1V02xjXUZo1nj5Lf8ppkSsCUPAIABF+m1Hbyh
	 GAunQtMXMtHTD/cXPGBZeSsgIdrBjrrbOAmr7ajiJgY3kURIe989UICwHlh/AJpZZjdbZ
	 0gW40+kH8waTWHsGFA6WBOps6AudlEDiUb1inFzrlwotdOP27y3mo9CdAG0kEyoYksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003921;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PRoGyTH4EUC6BbkPyq68FZZtCG4vdHSrOgGKTFXXuO0=;
	b=Ep+7cR4mldZ95cubfVgxfjwWMPq7EfOmJBb6tXFX28qCduKqFkBQHUihtVhyiyEStss8
	 Tn8zRLbcVTGl9USHRvu7AXXNOikt0ZOS2R+7m0wh7Q/OQ49y3byyrhLTlJ4YAZNgVBEg1
	 EiwbYYyK200jnVU08Havil7xr3be8T2ICql1qrvXmHGXf0f21nhxGQLp2ra34vCDUQPB5
	 P4pLRINqa1+jQtSqiunx9RyLTpdrIzao//tAFvYKYUrS4a5vPWCo20wuilcUng0yFV1VX
	 zRbGLSEqqw2PDt4Q7LnHju99pQEOhX1NyeX1dXg53lJnHy5lT+woLP0afjww9wRdbkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=exBU4SRe;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DFAE606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:45:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DFAE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=exBU4SRe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=PRoGyTH4EUC6BbkPyq68FZZtCG4vdHSrOgGKTFXXuO0=;
  b=exBU4SRe9sj3f4E27lql9n3WLrKxQa3+IbCcDKybV7a+1PsqG/khZx4/
   S9ZSvPp3PZqA+rIJwWTde/hqNNR1eF6Z97/itKP+ywHRM5Cb6D3NpTHzm
   7ZLcuXoupm6urUgyScxKDZwO+kdWTWHggCYwRjturjfohBj/3xFedzYZe
   I=;
X-CSE-ConnectionGUID: CDoQFs7bTtieB0iVs9QKtQ==
X-CSE-MsgGUID: dj+7La+6TQmpIhmgeURjMQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,93,1794870000"; 
   d="scan'208";a="165436203"
Received: from nr-lil-536.grid5000.fr (HELO gros-1.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 16:45:16 +0100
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
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Stian Halseth <stian@itx.no>,
	Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] sched/cputime: Account the whole tick to the task it hits
Date: Fri, 11 Dec 2026 16:44:31 +0100
Message-Id: <a37a6e6bbffa4b57725296d12c47967d423de5d9.1797003454.git.keisuke.nishimura@inria.fr>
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

On CPUs using tick-based CPU time accounting, the tick accounts its
whole period to the task it hits. Since commit 96a494c9cfd8
("sched/cputime: Don't account idle time twice after dyntick-idle"),
the first tick after dyntick-idle leaves out the part of its period
that the precise idle accounting during dyntick-idle has already
accounted. This is needed for the CPU time in /proc/stat, but the task
loses that part as well.

This introduces a bias towards less CPU time of tasks. Tick sampling
errors in task and idle time can cancel out, but leaving out the
precise idle time only removes the errors in one direction. Consider
the following situations.

         T0(tick)       T1               T2(tick)
  P1     |---------------|===============|      Task cputime = A + B
             tick idle       task
               A               B

         T0(tick)       T1               T2(tick)
  P2     |===============|---------------|      Task cputime = 0
              task           tick idle
               A               B

           (no tick)   T1              T2(tick)
  P3  |------  ~~  ------|===============|      Task cputime = B
         precise idle       task
            A                B

With tick sampling alone (P1 and P2), the errors can cancel each other
out. However, leaving out the precise idle time (P3) eliminates some
cases of task time overestimation, leading to a bias towards less CPU
time of tasks.

Most interfaces, such as /proc/<pid>/stat, getrusage() and cgroup
cpu.stat, scale the CPU time of tasks to sum_exec_runtime. This hides
the bias, apart from the user:system split. However, others, such as
ITIMER_PROF, RLIMIT_CPU, taskstats and BSD process accounting, use the
raw values.

Account the whole tick period to the task again, and leave out the
precise idle time only from /proc/stat. The CPU time of tasks then
exceeds the busy time in /proc/stat, which remains too low until the
next patch.

The error is expected to be noticeable with CPU bursts shorter than the
tick period. I therefore chose a workload with such bursts and measured
it in a QEMU/KVM guest with HZ=250, NO_HZ_IDLE, TICK_CPU_ACCOUNTING and
IRQ_TIME_ACCOUNTING. The workload, stress-ng, ran one CPU worker at 40%
load with 2 ms slices for 30 seconds on a vCPU in an isolated cgroup v2
cpuset partition. Task is the sum of the user and system time of the
stress-ng processes, recorded by BSD process accounting when they exit.
U+S is the sum of user, nice and system in /proc/stat of the workload
vCPU. The table shows the mean of five runs.

        cgroup v2 cpu.stat   BSD acct  /proc/stat
Kernel               usage       Task         U+S  Throughput
Before              12.11s      8.45s       8.47s  22115 bogo ops
Patch               12.11s     12.05s       8.32s  21758 bogo ops

stress-ng -c1 -l40 --cpu-load-slice 2 --cpu-method int32 -t30s \
    --metrics-brief

CPU usage in cgroup v2, /proc/stat and throughput are about the same on
both kernels. Before the patch, the CPU time of the tasks is
significantly smaller than the cgroup v2 usage. With the patch, it
matches the cgroup v2 usage.

This issue was found with the help of verification and testing. I used
coding agents to help write this patch.

Fixes: 96a494c9cfd8 ("sched/cputime: Don't account idle time twice after dyntick-idle")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
This patch does not depend on the next one and can be applied on its
own. I am sending it as part of this RFC series because the next patch,
which is an RFC, builds on it.

The task is still not accounted the IRQ and steal time that the tick
subtracts, except for the IRQ and steal time within the overlap, which
the precise idle accounting has already consumed. This is the same as
before commit 96a494c9cfd8. Excluding this time as well would require
tracking it for each tick period, which adds work to every IRQ exit.
I am not sure it would be worth the overhead.

I also measured memcached with the setup described in the next patch.
The CPU time of the memcached process increased from 0.29s to 0.53s,
while the cgroup v2 usage was 3.3s. It is still small, probably because
memcached rarely runs when the tick fires. Tick sampling itself cannot
account such tasks accurately.

I am happy to run additional benchmarks if needed.
---
 kernel/sched/cputime.c | 70 +++++++++++++++++++++++++++---------------
 1 file changed, 46 insertions(+), 24 deletions(-)

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..79ea5d9e4c41 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -382,21 +382,6 @@ void thread_group_cputime(struct task_struct *tsk, struct task_cputime *times)
 static void irqtime_account_process_tick(struct task_struct *p, int user_tick,
 					 u64 cputime)
 {
-	u64 other;
-
-	/*
-	 * When returning from idle, many ticks can get accounted at
-	 * once, including some ticks of steal, IRQ, and softirq time.
-	 * Subtract those ticks from the amount of time accounted to
-	 * idle, or potentially user or system time. Due to rounding,
-	 * other time can exceed ticks occasionally.
-	 */
-	other = account_other_time(ULONG_MAX);
-	if (other >= cputime)
-		return;
-
-	cputime -= other;
-
 	if (this_cpu_ksoftirqd() == p) {
 		/*
 		 * ksoftirqd time do not get accounted in cpu_softirq_time.
@@ -710,6 +695,32 @@ void thread_group_cputime_adjusted(struct task_struct *p, u64 *ut, u64 *st)
 
 #else /* !CONFIG_VIRT_CPU_ACCOUNTING_NATIVE: */
 
+/* The overlap is left out only from the CPU time, not from the task. */
+static void account_task_tick_overlap(struct task_struct *p, int user_tick, u64 overlap)
+{
+	int index = task_nice(p) > 0 ? CPUTIME_NICE : CPUTIME_USER;
+
+	if (!overlap)
+		return;
+
+	if (user_tick) {
+		p->utime += overlap;
+		account_group_user_time(p, overlap);
+	} else if (is_idle_task(p)) {
+		return;
+	} else if ((p->flags & PF_VCPU) && irq_count() == HARDIRQ_OFFSET) {
+		p->utime += overlap;
+		p->gtime += overlap;
+		account_group_user_time(p, overlap);
+	} else {
+		p->stime += overlap;
+		account_group_system_time(p, overlap);
+		index = CPUTIME_SYSTEM;
+	}
+	cgroup_account_cputime_field(p, index, overlap);
+	acct_account_cputime(p);
+}
+
 /*
  * Account a single tick of CPU time.
  * @p: the process that the CPU time gets accounted to
@@ -717,7 +728,7 @@ void thread_group_cputime_adjusted(struct task_struct *p, u64 *ut, u64 *st)
  */
 void account_process_tick(struct task_struct *p, int user_tick)
 {
-	u64 cputime, steal;
+	u64 cputime, other, overlap;
 
 	if (vtime_accounting_enabled_this_cpu())
 		return;
@@ -725,19 +736,30 @@ void account_process_tick(struct task_struct *p, int user_tick)
 	if (kcpustat_idle_dyntick())
 		return;
 
-	cputime = TICK_NSEC - kcpustat_tick_overlap();
+	overlap = kcpustat_tick_overlap();
 
-	if (irqtime_enabled()) {
-		irqtime_account_process_tick(p, user_tick, cputime);
+	/*
+	 * When returning from idle, many ticks can get accounted at
+	 * once, including some ticks of steal, IRQ, and softirq time.
+	 * Subtract those ticks from the amount of time accounted to
+	 * idle, or potentially user or system time. Due to rounding,
+	 * other time can exceed ticks occasionally.
+	 */
+	other = account_other_time(ULONG_MAX);
+	if (other >= TICK_NSEC)
 		return;
-	}
 
-	steal = steal_account_process_time(ULONG_MAX);
-
-	if (steal >= cputime)
+	cputime = TICK_NSEC - other;
+	overlap = min(overlap, cputime);
+	account_task_tick_overlap(p, user_tick, overlap);
+	cputime -= overlap;
+	if (!cputime)
 		return;
 
-	cputime -= steal;
+	if (irqtime_enabled()) {
+		irqtime_account_process_tick(p, user_tick, cputime);
+		return;
+	}
 
 	if (user_tick)
 		account_user_time(p, cputime);
-- 
2.34.1

