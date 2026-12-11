Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009537;
	b=CRZE/r08NGAjqBnqkhFQzsIi2650UVFTaDzSzpEGCYlDuaMdwOi4FaosovapnKhZAvDw
	 uxqfayhmNHU735uveUoZic1N6PejnjTLA+oZ2kcs3Oq1WS4Un9I5QQHHIjfx8M42INbL/
	 IUMO2A4edIkQaEj1ycSHwH0k03bbQu7Qg/39+pdmx4hR310cO1xpGbkORxCMshGYHqN6S
	 1zsUKKytT/+t4zMNXpM01ElnVf+t2fTSkaHYFhBXvP05uSFs3OR1LAoyoDojl3D4aS+ZQ
	 51nht4vuuLvMcD443kU5x2iQaLWMlzNSqXOE7KweyxbFMaqWLcsxqm/1lg93zmyv2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f1rR10dBx0chwVGKBiI9K6iGL0bEj+korjP+ORzUUt0=;
	b=QkDxqJqJZFuhW9g8Lc8zMUTsPOIXTyVcbyTg/fuvRwmb/hSYXZxrtKgStusRv7IUoZWx
	 /2rj2bgEB13aoYiubI1jSNeoTgOZxIIR4hC+tzs3gEOaw44rjmUYbnLvAUX9Ib5h4UpvH
	 DDsE8G9KnZ1MPL3q5PhTYXAGHD/X+ot3soyrEPVmGmToYBtgf8Y0elgL3iSkRrRFi6lvx
	 AeKltUa2AvKSgdkxoKoneoXM7TlDs1aFWmaqxoxFIFWbGDDWMF+hD8ptqu3OCoT2+4xWS
	 Y4851vbIm1v+7Q5bU06aT6kbpCC0Jb2edrYCRpQuTNr+Z5/HR2/0Q8p40TqpY2Kl2iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZg9aV7l;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D6F606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D6F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QZg9aV7l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009538; x=1828545538;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=f1rR10dBx0chwVGKBiI9K6iGL0bEj+korjP+ORzUUt0=;
  b=QZg9aV7laiAthTIkQ4y8h15WXeudPNbrzAPuYhuEDDNTvc+XSfwtvhob
   uXgVBeA0YKIeHG5hOOsY/GngMUi4c0qR0CI8qsyim3RBw0OPRL3s+V07N
   3rUNs91+l0/LdhEP9LHjHjnnrLrEBDr8cVh8zYVYtSqdu5VExkfz3WCvK
   QjV9H0YRaQMbKhBDStEPFUEyb+L9XoVp/4aYE8AlLuw9/yidOA+Ax3Zc7
   1YjS6TCh+BO9KeppybP4tG5WybzyL76sLt8prEOfFyQwXZRzVcIQKBLVy
   YoL5ubgGC7ymNTUJZPnr+l4WzI6x1a83rbPI6NJMkhiZ8hXmF4CqM0oBq
   g==;
X-CSE-ConnectionGUID: O61HJcQUQiaPB0kiU7dIXA==
X-CSE-MsgGUID: OkdBXT1ySECGIofp8UqsWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5959036"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5959036"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:18:58 -0800
X-CSE-ConnectionGUID: KH4hKR//RIuBZD0CWaxQ3Q==
X-CSE-MsgGUID: KVYXoQTbROCUfiAgkc53yA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15919767"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 09:18:53 -0800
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
Subject: [PATCH 6/6] sched/cache: Use the RSS as the footprint floor until the second NUMA sweep
Date: Sat, 12 Dec 2026 01:07:33 +0800
Message-Id: <81ac6cb001540d7041a471c3820cddbf96cfb4c4.1796981894.git.yu.c.chen@intel.com>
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
Jirka Hladky reported that NAS MG Class D ran 65% slower with
Cache-Aware Scheduling on a two-socket Sierra Forest system.

After saving the hint faults between adjacent VMA sweeps for
each task in commit ("sched/cache: Account hint faults to the
footprint as they arrive"), part of the regression has been
resolved. The remaining issue is that there is still a gap
between the NUMA fault footprint and the actual memory
footprint: NUMA hint faults are only triggered after the scanner
has invalidated the PTEs. For NAS MG Class D, the NUMA-fault-based
footprint only exceeds the LLC size at about 4.4 s. During this
4.4-second period, NAS MG is confined to one socket and saturates
it(cause negative consequences).

Proposal:
Use RSS if the NUMA-fault-based footprint is unavailable, because
RSS reacts much faster to the workload's memory footprint.

The condition for checking whether the NUMA-fault-based footprint
is available is mm->numa_scan_seq >= 2. The reason for choosing 2
rather than 1 is that, there is a race window: a time gap exists
between the scanner setting the PTEs to PROT_NONE and the final
NUMA hint fault being triggered. When mm->numa_scan_seq is 1, it
means that NUMA balancing has finished scanning the VMA list and
has set PROT_NONE, but it does not mean that NUMA faults have been
triggered. Choosing 2 ensures that at least one cycle of NUMA faults
has been accumulated.

Fixes: 808915f982c2 ("sched/cache: Avoid cache-aware scheduling for memory-heavy processes")
Reported-by: Jirka Hladky <jhladky@redhat.com>
Closes: https://lore.kernel.org/lkml/CAE4VaGAL5FPGUrG76pzf=9pJTaMWa60pbkLv-ZXCFjr5H2JpDg@mail.gmail.com/
Link: https://lore.kernel.org/lkml/CAE4VaGAZavgRWDf=ukaj_EJvOO52hTpAYKPe1JEtUE3E2q0y0w@mail.gmail.com/
Signed-off-by: Tim Chen <tim.c.chen@linux.intel.com>
Co-developed-by: Chen Yu <yu.c.chen@intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
 include/linux/sched.h |  1 +
 kernel/sched/fair.c   | 44 ++++++++++++++++++++++++++++++++++++++++---
 2 files changed, 42 insertions(+), 3 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 674dd7fe2424..a592b3b4ca3a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2411,6 +2411,7 @@ struct sched_cache_group {
 	unsigned long next_scan;
 	atomic_long_t footprint ____cacheline_aligned_in_smp;
 	atomic_long_t footprint_pending;
+	unsigned long rss;
 	refcount_t refcnt;
 	struct rcu_head rcu;
 	cpumask_var_t visited_cpus;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 4428420ba608..3047288661f8 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1438,6 +1438,33 @@ static inline int get_sched_cache_scale(int mul)
 	return (1 + (tol - 1) * mul);
 }
 
+#ifdef CONFIG_NUMA_BALANCING
+static unsigned long sched_cache_early_rss(struct task_struct *p)
+{
+	struct mm_struct *mm = p->mm;
+
+	/*
+	 * The RSS is only used until the NUMA balancing footprint can be
+	 * trusted. mm->numa_scan_seq becomes 1 once the first sweep has
+	 * marked all VMAs PROT_NONE, but the hint faults on those pages
+	 * only arrive afterwards. By the time the second sweep completes
+	 * (mm->numa_scan_seq >= 2), the accessed pages have taken a hint
+	 * fault and been counted to the footprint, so the footprint is
+	 * reliable and the RSS is no longer needed.
+	 */
+	if (!mm || READ_ONCE(mm->numa_scan_seq) >= 2)
+		return 0;
+
+	return get_mm_counter(mm, MM_ANONPAGES) +
+		get_mm_counter(mm, MM_SHMEMPAGES);
+}
+#else
+static unsigned long sched_cache_early_rss(struct task_struct *p)
+{
+	return 0;
+}
+#endif
+
 static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
 {
 #ifdef CONFIG_NUMA_BALANCING
@@ -1474,14 +1501,20 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
 		 * What is compared to the LLC size:
 		 *
 		 *   grp->footprint (H) ------------------>+
-		 *                                         |--> max() --> footprint
-		 *   H / 2 + grp->footprint_pending (W) -->+
+		 *   H / 2 + grp->footprint_pending (W) -->|--> max() --> footprint
+		 *   grp->rss (until the second sweep) --->+
 		 */
 		footprint = atomic_long_read(&grp->footprint);
 		footprint = max((footprint >> 1) +
 				atomic_long_read(&grp->footprint_pending),
 				footprint);
 
+		/*
+		 * Until the second NUMA sweep completes, the RSS is
+		 * the floor.
+		 */
+		footprint = max(footprint, READ_ONCE(grp->rss));
+
 		/*
 		 * TBD: RDT exclusive LLC ways reserved should be
 		 * excluded.
@@ -1678,6 +1711,7 @@ int mm_init_sched(struct mm_struct *mm,
 	grp->cpu = -1;
 	grp->next_scan = jiffies;
 	grp->nr_running_avg = 0;
+	grp->rss = 0;
 	atomic_long_set(&grp->footprint, 0);
 	atomic_long_set(&grp->footprint_pending, 0);
 	refcount_set(&grp->refcnt, 1);
@@ -2094,7 +2128,7 @@ static void task_cache_work(struct callback_head *work)
 	struct sched_cache_group *grp __free(sched_cache_group_put) = NULL;
 	cpumask_var_t cpus __free(free_cpumask_var) = CPUMASK_VAR_NULL;
 	int cpu, m_a_cpu = -1, nr_running = 0, curr_cpu;
-	unsigned long next_scan, now = jiffies;
+	unsigned long next_scan, rss, now = jiffies;
 	struct task_struct *p = current, *cur;
 	unsigned long curr_m_a_occ = 0;
 	unsigned long m_a_occ = 0;
@@ -2125,6 +2159,10 @@ static void task_cache_work(struct callback_head *work)
 				     READ_ONCE(llc_epoch_period), 1)))
 		return;
 
+	rss = sched_cache_early_rss(p);
+	if (READ_ONCE(grp->rss) != rss)
+		WRITE_ONCE(grp->rss, rss);
+
 	/*
 	 * Skip the scan when aggregation is not done. The thread count
 	 * limit is tested after the scan, which updates nr_running_avg.
-- 
2.25.1

