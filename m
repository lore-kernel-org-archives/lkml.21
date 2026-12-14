Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254720;
	b=cFZFKJHHumBatPIAwur0o64qfte/QKNij7oFc5BDpkh8mNIqZHqbnD+eZRHIO7CrKRTM
	 SjgBi+eURfipKqXOQvJY27RJXGaygXt7V5YRV8rNUp7RNzCYve9O8/L6haF7r3mrNJf7v
	 IWuIZ0tALIsmrPKHyuY804vtF9esSRDjnbeRz5P82i48CdEl9gqC0pZsxqM4nnUNbCgwB
	 2wfRfLVDHOGwH/75fexXF5et5aAsu0aG7bCFf3IqbXyOpbcMWIAKNFki1/jM/KUGu2ZC1
	 9BckSb04CGwKI2PAOvHMmPR0fiD0thq099Iu9sZdRmKGwAfTlFhFtbmff6hMoUfCtlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254720;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jOPYbzlt40utBomstPBcRlOyN2YrJ6mp6IEzZHUkB9Q=;
	b=Am0AmQNw8YVNLDx7O3sV4d7PVHuvrQsffVqJ9jAxP9UDx3jk1L7X6mjsDrGhwFXBbmqs
	 lA4pv9ZgkYTYGb89xWYHnbcRgSzI+FVyaFtDPKIDtPMVvCAdjcCa+ArRkGAB/T9cjGXn1
	 LK3s+MB7ykyNh9ci/8YBnDP61/sDbpqELRfXEGJ0T4eLz/t4C0bcobjObiOB5+R66PKPQ
	 lIxnsT1NQahpBggZ27F0lTxnwFCSCkSK7L4nMr5h+DXsjZFhlRHH8/C0IA0MMTE4icKIN
	 XYWKBdOjQ7SbfcWsp7f0E9U//SJD4G3PfnJoVCgLW7pu5EK19VPzkEycLXrp08N11+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Jvr4XoEm;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3046F606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:25:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3046F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=Jvr4XoEm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=jOPYbzlt40utBomstPBcRlOyN2YrJ6mp6IEzZHUkB9Q=;
  b=Jvr4XoEm9PpqQIRua7DtciZiJ/5hzfZSJkYYCUk/GQuZzkq0AJqlMPQ5
   LEAXRcUU3NO2b5IZRxIVgwHU6qlKMr5etoe1VK1UXRX2UwmZ1VTYV35oL
   7ZRFrpgJ3kyJK4YoaDmeIIvZLtzg3j7l8EmfcECnPpD28gbcX5QJds5qS
   E=;
X-CSE-ConnectionGUID: kRAsvBZpSSG3Oc//TPkk8A==
X-CSE-MsgGUID: 4FpKdQr0Q5ee3pPG6Ll79g==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,100,1794870000"; 
   d="scan'208";a="165617209"
Received: from nr-lil-536.grid5000.fr (HELO gros-106.nancy.grid5000.fr) ([194.254.60.35])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 14:25:11 +0100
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
	Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	linux-kernel@vger.kernel.org
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Subject: [PATCH] sched/cputime: Account iowait vtime before iowait tasks are woken up
Date: Mon, 14 Dec 2026 14:22:05 +0100
Message-Id: <20261214132205.382580-1-keisuke.nishimura@inria.fr>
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

In vtime accounting, iowait and idle cputime are accounted when the idle
state ends. The idle vtime is accounted as iowait or idle depending on
the state at that point. However, the decision is made after the iowait
task has been woken up, which has already decremented rq->nr_iowait. As
a result, almost no iowait time is accounted.

When a CPU is woken by IRQ, flush the iowait vtime on the IRQ entry.
When the idle loop exits without an IRQ, as with polling idle, flush it
in do_idle() before the queued wakeups are processed.

This issue was found with the help of verification and testing. I
used coding agents to help write this patch.

Fixes: 650a59805a9b ("sched/cputime: Correctly support generic vtime idle time")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
- Dyntick-idle accounting updates idle time on IRQ entry, so it does not
  have this problem as long as IRQ time accounting is enabled. Without
  IRQ time accounting, dyntick-idle also loses iowait time:

  https://lore.kernel.org/all/20261014015258.13967-1-wegao@suse.com/

- We tested kernels built with CONFIG_NO_HZ_FULL=y on a 2-CPU QEMU
  machine with a virtio-blk disk (throttling.iops-total=200). We
  measured iowait and idle ticks of CPU 1 in /proc/stat while running:

    taskset -c 1 dd if=/dev/vda of=/dev/null bs=4k count=800 iflag=direct

  kernel cmdline                                num-queues  before*  after*
  nohz_full=1                                            2    4/381   380/2
  nohz_full=1 idle=poll isolcpus=managed_irq,1           1    7/378   386/1
  *: iowait/idle (USER_HZ)

  For idle=poll, isolcpus=managed_irq,1 on the kernel cmdline and
  num-queues=1 (-device virtio-blk-pci,num-queues=1 in QEMU) make the
  disk IRQ go to CPU 0, so CPU 1 is woken up without an IRQ.
---
 include/linux/vtime.h  |  2 ++
 kernel/sched/cputime.c | 16 ++++++++++++++++
 kernel/sched/idle.c    |  6 ++++++
 kernel/softirq.c       | 10 ++++++++--
 4 files changed, 32 insertions(+), 2 deletions(-)

diff --git a/include/linux/vtime.h b/include/linux/vtime.h
index 82825e775499..c7bde4c24711 100644
--- a/include/linux/vtime.h
+++ b/include/linux/vtime.h
@@ -18,12 +18,14 @@ extern void vtime_user_exit(struct task_struct *tsk);
 extern void vtime_guest_enter(struct task_struct *tsk);
 extern void vtime_guest_exit(struct task_struct *tsk);
 extern void vtime_init_idle(struct task_struct *tsk, int cpu);
+extern void vtime_flush_iowait(void);
 #else /* !CONFIG_VIRT_CPU_ACCOUNTING_GEN  */
 static inline void vtime_user_enter(struct task_struct *tsk) { }
 static inline void vtime_user_exit(struct task_struct *tsk) { }
 static inline void vtime_guest_enter(struct task_struct *tsk) { }
 static inline void vtime_guest_exit(struct task_struct *tsk) { }
 static inline void vtime_init_idle(struct task_struct *tsk, int cpu) { }
+static inline void vtime_flush_iowait(void) { }
 #endif
 
 static inline bool vtime_generic_enabled_cpu(int cpu)
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..7b7f97114437 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -992,6 +992,22 @@ static void __vtime_account_idle(struct vtime *vtime)
 	account_idle_time(get_vtime_delta(vtime));
 }
 
+void vtime_flush_iowait(void)
+{
+	struct vtime *vtime = &current->vtime;
+	unsigned long flags;
+
+	if (!vtime_generic_enabled_this_cpu() || vtime->state != VTIME_IDLE ||
+	    !cpu_has_iowait(smp_processor_id()))
+		return;
+
+	local_irq_save(flags);
+	write_seqcount_begin(&vtime->seqcount);
+	__vtime_account_idle(vtime);
+	write_seqcount_end(&vtime->seqcount);
+	local_irq_restore(flags);
+}
+
 void vtime_task_switch_generic(struct task_struct *prev)
 {
 	struct vtime *vtime = &prev->vtime;
diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index e0e3c06da528..b8d6fd265c24 100644
--- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -385,6 +385,12 @@ static void do_idle(void)
 	 */
 	smp_mb__after_atomic();
 
+	/*
+	 * Account the pending iowait vtime before the queued wakeups below
+	 * wake up the iowait tasks and decrement rq->nr_iowait.
+	 */
+	vtime_flush_iowait();
+
 	/*
 	 * RCU relies on this call to be done outside of an RCU read-side
 	 * critical section.
diff --git a/kernel/softirq.c b/kernel/softirq.c
index 7fc2200392cd..070d34e58655 100644
--- a/kernel/softirq.c
+++ b/kernel/softirq.c
@@ -708,6 +708,8 @@ asmlinkage __visible void __softirq_entry __do_softirq(void)
  */
 void irq_enter_rcu(void)
 {
+	bool idle_irq;
+
 	__irq_enter_raw();
 
 	/*
@@ -717,10 +719,14 @@ void irq_enter_rcu(void)
 	 */
 	hrtimer_rearm_deferred();
 
-	if (tick_nohz_full_cpu(smp_processor_id()) ||
-	    (is_idle_task(current) && (irq_count() == HARDIRQ_OFFSET)))
+	idle_irq = is_idle_task(current) && irq_count() == HARDIRQ_OFFSET;
+	if (tick_nohz_full_cpu(smp_processor_id()) || idle_irq)
 		tick_irq_enter();
 
+	/* Account pending iowait before the IRQ can wake the waiting tasks. */
+	if (idle_irq)
+		vtime_flush_iowait();
+
 	account_hardirq_enter(current);
 }
 
-- 
2.34.1

