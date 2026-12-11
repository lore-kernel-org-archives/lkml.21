Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009532;
	b=oBVmC6txCZjRlS3TjuJCgTw3YQOc8vR2AdOLADHw3GBRoLm2pRrYO2VuUOL/vCX7ihoy
	 6eS+E1bNftqzip5PRPNjsej2xKrWD2poZCI+IYDUYtyPKGl9AOIgFGIzMNDFfm1VQBPuX
	 CNfET+c1IbpLcG/Z7E/1vkroK3KMwO6GkEmx5wOl8MzNPUl5VmJ8rT3OBQZRrQzTnjNLn
	 ABxQ1IsXbMNFx0G9rR788N4eplrc7iagnZPGb6liygqos6xwwCnNiWbM3RwAP/CCSOm9P
	 XPBqoiVm5gkQwWuXBgjuDD0fkFDm7SjQdu1DkwYqRMRjuO1eXYV35OJln8g+S2jTZ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009532;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mc2l2kiRcQx5D1XK4WKCdO4/4h671vzYiyv0XnHSmiQ=;
	b=SgZir9gKYWrj4aeGXluy/MSiv2dlhmDEycXzsb158hmkUQ4zg2SMWh3OUAee2DIF/BlJ
	 uVLKuaPBgVuDdDUhKkbxR7EXl2QQ1OkXnZgU8MddattYKr3xLQxD8A3Ei/rWIC1OJ6B/W
	 s6zJfsDZjviHqvo5v8JGn1nPQM5tBK+Q0KMZkPaOUKWdgD+c4fuYSf3ix9seViir3o+uQ
	 NQiI+udgiIAUdoEdCSqgS0vSa/CLlBxHsuIPP5ZOi38L8nKZ487oX6JQQHXKR6CbQLYJ7
	 oBhZfWY9VFHmUzxrgbSuulQ3jFp3tXqgw4ZDyjfHU6tFXUCCyB4msv0GWB9pDjh/qGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="O6+WX1h/";
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5C4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:18:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O6+WX1h/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009533; x=1828545533;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=mc2l2kiRcQx5D1XK4WKCdO4/4h671vzYiyv0XnHSmiQ=;
  b=O6+WX1h/if2t1Ofh57Mmpl7wRWWvWr4WKYyXCA/AEWEQ+hbM1t55O5qv
   d7ys0DHvvJuQ/Oo5m6++xqeVntYhbVmnuz+gzmlfAtAEmby6Pwfea8IuY
   oAPR0eqO6CnWsxq1IZwxFUQNFRKj6ZIEsdnTS/QZFF2HkznRPB/CjLMiC
   kLVjT20u4P4wWKmPMy6WzCas6IrBr8bH+V9jzNWbr1E3t0YVU3X60Q1XT
   nwSIJhj7tgQM9HjtGFzvU7wH39zTjV1bA1wVxoargn8VQ9BYxZ8cqqCk0
   MW2tI8pTp9n2cEj28tab3siDZTFcOnYlIISX/NgJ3eN4Htw+5hOs7Njkn
   g==;
X-CSE-ConnectionGUID: mZJg8gJXTGuuc9kslwg/sQ==
X-CSE-MsgGUID: ZS6jNx3oS+27Es/H7+ggUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5959024"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5959024"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:18:52 -0800
X-CSE-ConnectionGUID: G4ljv8HuTgOtFBV2dXBgUw==
X-CSE-MsgGUID: J4FXTYHaS+OjY+UhMl1Vmg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15919761"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 09:18:48 -0800
From: Chen Yu <yu.c.chen@intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	linux-kernel@vger.kernel.org,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	Jemmy Wong <jemmywong512@gmail.com>,
	Jirka Hladky <jhladky@redhat.com>,
	Phil Auld <pauld@redhat.com>,
	Chen Yu <yu.c.chen@intel.com>
Subject: [PATCH 5/6] sched/cache: Account hint faults to the footprint as they arrive
Date: Sat, 12 Dec 2026 01:07:32 +0800
Message-Id: <6206145bdb532fa2ead200a35f05a065c1b5fd5a.1796981894.git.yu.c.chen@intel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1796981894.git.yu.c.chen@intel.com>
References: <cover.1796981894.git.yu.c.chen@intel.com>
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

From: Tim Chen <tim.c.chen@linux.intel.com>

Problem Statement:
Jirka Hladky reported that NAS MG Class D (112 threads) ran 65%
slower with Cache-Aware-Scheduling on a two-socket Sierra Forest
system. Jirka has traced the issue to the Cache-Aware-Scheduling
footprint calculation, which keeps reporting 0 during the test.
Thus NAS MG is always saturated on one socket, which causes performance
degradation. The footprint remains 0 because a full VMA list sweep
takes 30 to 40 seconds for NAS MG, which is longer than the real duration
of NAS MG. As the footprint of a cache group only changes after a full
VMA list sweep in task_numa_placement(), the footprint remains 0 for
NAS MG. In summary, Cache-Aware-Scheduling loses track of the footprint
between VMA sweeps performed by NUMA balancing.

Proposal:
Add a temporary per-task window that saves the NUMA page faults since
the last VMA list sweep and accumulates all the faults into a matching
group. task_numa_fault() adds the pages in batches of 512 pages (one THP)
so as to reduce the frequency of writes to the group's shared footprint.
After each VMA sweep completes, clear the task's window faults, and
subtract the task's window from the group window sum.

The following shows where the footprint comes from, for one task p:

        task_numa_fault(pages)
          |                  |
          v                  v
      p->batch          p->numa_faults[MEMBUF]
          | >= 512           | placement
          v                  v
     p->contrib         p->total_numa_faults
          |                  |
          v                  v
  grp->footprint_pending  grp->footprint
         (window W)        (history H)

At task_numa_placement() p->contrib is taken out of
footprint_pending, its pages are already in MEMBUF and so in the history.

What exceed_llc_capacity() uses:

  grp->footprint (H) ------------------>+
                                        |--> max() --> footprint
  H / 2 + grp->footprint_pending (W) -->+

exceed_llc_capacity() compares max(history, history / 2 + window): the
history, or its value at the next boundary if no more faults arrive. The
estimate is the growing window during the first sweep and a flat 2B once
converged, for B pages touched per sweep. The sum of the two would count
the current sweep twice and ramp from 2B to 3B within every sweep.

Fixes: 808915f982c2 ("sched/cache: Avoid cache-aware scheduling for memory-heavy processes")
Reported-by: Jirka Hladky <jhladky@redhat.com>
Closes: https://lore.kernel.org/lkml/CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com/
Link: https://lore.kernel.org/lkml/CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com/
Signed-off-by: Tim Chen <tim.c.chen@linux.intel.com>
Co-developed-by: Chen Yu <yu.c.chen@intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
 include/linux/sched.h | 15 +++++++--
 kernel/sched/fair.c   | 77 ++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 89 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 9eb466c625f9..674dd7fe2424 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -838,6 +838,15 @@ struct task_ipi_mask {
 struct task_ipi_mask { };
 #endif
 
+#ifdef CONFIG_SCHED_CACHE
+
+struct sched_cache_window {
+	unsigned long batch;
+	unsigned long contrib;
+};
+
+#endif
+
 struct task_struct {
 #ifdef CONFIG_THREAD_INFO_IN_TASK
 	/*
@@ -1449,6 +1458,7 @@ struct task_struct {
 	int				preferred_llc;
 	/* 1: task was enqueued to its preferred LLC, 0 otherwise */
 	int				pref_llc_queued;
+	struct sched_cache_window	footprint_window;
 #endif
 
 	struct rseq_data		rseq;
@@ -2395,11 +2405,12 @@ struct sched_cache_time {
 struct sched_cache_group {
 	struct sched_cache_time __percpu *pcpu_sched;
 	raw_spinlock_t lock;
+	int cpu;
 	unsigned long epoch;
 	u64 nr_running_avg;
 	unsigned long next_scan;
-	atomic_long_t footprint;
-	int cpu;
+	atomic_long_t footprint ____cacheline_aligned_in_smp;
+	atomic_long_t footprint_pending;
 	refcount_t refcnt;
 	struct rcu_head rcu;
 	cpumask_var_t visited_cpus;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index a62a372bca90..4428420ba608 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1452,12 +1452,41 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
 		return true;
 
 	if (static_branch_likely(&sched_numa_balancing)) {
+		/*
+		 * Where the footprint comes from, for one task p:
+		 *
+		 *         task_numa_fault(pages)
+		 *           |                  |
+		 *           v                  v
+		 *       p->batch          p->numa_faults[MEMBUF]
+		 *           | >= 512           | placement
+		 *           v                  v
+		 *      p->contrib         p->total_numa_faults
+		 *           |                  |
+		 *           v                  v
+		 *   grp->footprint_pending  grp->footprint
+		 *          (window W)        (history H)
+		 *
+		 * At placement p->contrib is taken out of
+		 * footprint_pending, its pages are already in MEMBUF and
+		 * so in the history.
+		 *
+		 * What is compared to the LLC size:
+		 *
+		 *   grp->footprint (H) ------------------>+
+		 *                                         |--> max() --> footprint
+		 *   H / 2 + grp->footprint_pending (W) -->+
+		 */
+		footprint = atomic_long_read(&grp->footprint);
+		footprint = max((footprint >> 1) +
+				atomic_long_read(&grp->footprint_pending),
+				footprint);
+
 		/*
 		 * TBD: RDT exclusive LLC ways reserved should be
 		 * excluded.
 		 */
 		llc = sd->llc_bytes;
-		footprint = atomic_long_read(&grp->footprint);
 
 		/*
 		 * Scale the LLC size by 256*llc_aggr_tolerance
@@ -1650,6 +1679,7 @@ int mm_init_sched(struct mm_struct *mm,
 	grp->next_scan = jiffies;
 	grp->nr_running_avg = 0;
 	atomic_long_set(&grp->footprint, 0);
+	atomic_long_set(&grp->footprint_pending, 0);
 	refcount_set(&grp->refcnt, 1);
 	/*
 	 * The update to grp->pcpu_sched should not be reordered
@@ -1712,6 +1742,10 @@ static void sched_cache_footprint_remove(struct sched_cache_group *grp,
 		return;
 
 	atomic_long_sub(p->total_numa_faults, &grp->footprint);
+	atomic_long_sub(p->footprint_window.contrib, &grp->footprint_pending);
+
+	p->footprint_window.contrib = 0;
+	p->footprint_window.batch = 0;
 }
 #else
 static void sched_cache_footprint_remove(struct sched_cache_group *grp,
@@ -1978,6 +2012,36 @@ static void task_tick_cache(struct rq *rq, struct task_struct *p)
 	}
 }
 
+#define SCHED_CACHE_FOOTPRINT_BATCH	MB_TO_PAGES(2)
+
+/*
+ * Accumulate the task's local footprint and submit it to the group
+ * once it reaches the batch threshold.
+ */
+static void __maybe_unused sched_cache_footprint_batch(struct task_struct *p,
+						       int pages)
+{
+	struct sched_cache_group *grp;
+
+	p->footprint_window.batch += pages;
+
+	if (p->footprint_window.batch < SCHED_CACHE_FOOTPRINT_BATCH)
+		return;
+
+	guard(rcu)();
+	grp = rcu_dereference(p->sched_cache_grp);
+
+	if (!grp) {
+		p->footprint_window.batch = 0;
+		p->footprint_window.contrib = 0;
+		return;
+	}
+
+	atomic_long_add(p->footprint_window.batch, &grp->footprint_pending);
+	p->footprint_window.contrib += p->footprint_window.batch;
+	p->footprint_window.batch = 0;
+}
+
 /*
  * Update the group's footprint according to the task's contribution.
  *
@@ -2002,6 +2066,9 @@ static void __maybe_unused sched_cache_footprint_add(struct task_struct *p,
 		return;
 
 	atomic_long_add(diff_pages, &grp->footprint);
+	atomic_long_sub(p->footprint_window.contrib, &grp->footprint_pending);
+	p->footprint_window.contrib = 0;
+	p->footprint_window.batch = 0;
 }
 
 static inline void update_avg_scale(u64 *avg, u64 sample)
@@ -2182,6 +2249,7 @@ void init_sched_mm(struct task_struct *p)
 	 */
 	p->preferred_llc = -1;
 	p->pref_llc_queued = 0;
+	memset(&p->footprint_window, 0, sizeof(p->footprint_window));
 }
 
 #else /* CONFIG_SCHED_CACHE */
@@ -2207,6 +2275,11 @@ static void pref_llc_running_inc(struct rq *rq, struct task_struct *p) {}
 
 static void pref_llc_running_dec(struct rq *rq, struct task_struct *p) {}
 
+static void __maybe_unused sched_cache_footprint_batch(struct task_struct *p,
+						       int pages)
+{
+}
+
 static void __maybe_unused sched_cache_footprint_add(struct task_struct *p,
 						     long diff_pages)
 {
@@ -4268,6 +4341,8 @@ void task_numa_fault(int last_cpupid, int mem_node, int pages, int flags)
 	p->numa_faults[task_faults_idx(NUMA_MEMBUF, mem_node, priv)] += pages;
 	p->numa_faults[task_faults_idx(NUMA_CPUBUF, cpu_node, priv)] += pages;
 	p->numa_faults_locality[local] += pages;
+
+	sched_cache_footprint_batch(p, pages);
 }
 
 static void reset_ptenuma_scan(struct task_struct *p)
-- 
2.25.1

