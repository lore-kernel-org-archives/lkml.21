Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009522;
	b=vFiPt1rbBJSBZDfOlQpXAAuu0WMXLw1LdqY8ruwvAyv4l2Cs5TYpNOrheo+dm8nucKd5
	 /MJ0uYa4sX6T8haIvnKXK666FfY4ckR8eE7oFY6FJ4PTMiDMRrNGX611L1Jvnw5J5puN3
	 yfsx1+sRvmhuWmKodQ0wpeWNHqSKPKV4ABf8CVzqOyvVPQTQLcug9JRLVxlb8wgEaG/B6
	 iPah5yNCkQkXZBoeMYbe56nFA4nVDOlgKDsu4VgLLPbERO8s10qGjHcrkgvWa7hhKVcpg
	 sFBYxOi301SWIZtd201U+oibmfXRt5vbn/1iwPZq/Z7O+Zl1FpO+X5TLEIBiKOjcV7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009522;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QyQdaQZc+huolzbhF8epCa71vdUh4CR9xO4bnxCqUvQ=;
	b=t87Sl8ahG1FYGucl1q6JufYu6xoiRNPSiEiAL9sz0RNXXGTTlaEdYh9Pe5ne5HRHWtlj
	 3hWpxBUAzVB4FbZUBVAEZbBD1+KVwbt/r0KHe4RW7IFM8JvlnfNb7X8V/Wp1EqmqS9JMc
	 rA0gAJL0R4H+zuoLkl1Mn1pgj1rrtInhosUNL3HUgX6tu/vnHSXTIaYR0GkFAv14rWhOL
	 KqfsveOUSLvcNSjQMyh5tUpQ+lGFWHe2Ct7DC864kFlyaogBBOyetDJnO6YDJHan5HYQf
	 TvftkozzAXW9UWP/nrbsTX7OZu+MjHdYFjRmRyhcelmwN0MUaJ5g8Q+srLLeOkK64Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V2IldeHG;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F367C606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F367C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V2IldeHG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009523; x=1828545523;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=QyQdaQZc+huolzbhF8epCa71vdUh4CR9xO4bnxCqUvQ=;
  b=V2IldeHGa2KZlNm4ErPr4fPOsOdIIntHtZy1TBLO3PpCEQlbXWycMr+o
   /xZqs1mJ9kfufZpMQspjzZmEIbMt0bb8wjEWWpknZqA2cJwrIfhesvw7g
   U9qIo0DLkc8so3eR34yTiFCS7tYpQha2ynUdh6whA7K76RNbZ0JC91Odw
   LPNoCWZ8HCGrf2U2jFKTbH14X5k0BKyE08l2p7ONFZGDxV10U9bSUg9SR
   Z38HnCcPgVgksqZKfZzRcfVg9hj5rq7GSPYi7vFvWH+cnB5WiY8GG+xLW
   xuxP24p0SN23n+aXgz8JTUd83fauEYH7BFqIEu4LeO7MgfdJdpiHktByV
   w==;
X-CSE-ConnectionGUID: 1kokD5DCSDK/QSAvDWswsg==
X-CSE-MsgGUID: 1g02WAJFQ3uqnQtIq9Owkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5958996"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5958996"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:18:42 -0800
X-CSE-ConnectionGUID: sa+3lF9cSvGVlFSgG+fjpQ==
X-CSE-MsgGUID: UzHFHU2kR12lgtFlT/FYSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15919731"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 09:18:38 -0800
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
Subject: [PATCH 3/6] sched/cache: Update the cache group footprint once per NUMA placement
Date: Sat, 12 Dec 2026 01:07:30 +0800
Message-Id: <42a69739af0a090a01c93468641125403141ae5b.1796981894.git.yu.c.chen@intel.com>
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

Problem Statement:
The footprint of a cache group is shared by all threads of the process
and is updated on every NUMA placement performed by each thread. It is
updated once per node and per fault type, so a large multi-threaded
process on a system with many nodes causes contention on the shared
per-group footprint. Since access to the group's shared footprint is
performed via atomic operations now, the overhead is non-negligible.

Proposal:
Move the accumulation of the group footprint out of the loop to the
end of task_numa_placement(), so there is only one write to the group
footprint.

Originally-by: Jemmy Wong <jemmywong512@gmail.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
 kernel/sched/fair.c | 55 ++++++++++++++++++++++++++++-----------------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 3006e14c0fc9..77f5c34a24de 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1964,6 +1964,32 @@ static void task_tick_cache(struct rq *rq, struct task_struct *p)
 	}
 }
 
+/*
+ * Update the group's footprint according to the task's contribution.
+ *
+ * Per task p->total_numa_faults converges, so the accumulation of each
+ * task's faults converges too - Given the number of threads, it cannot
+ * overflow an unsigned long.
+ *
+ * If a task exits, its corresponding footprint must be subtracted from
+ * p->sched_cache_grp->footprint, otherwise the footprint will not
+ * converge: the exiting thread's footprint remains unchanged/undecayed.
+ * See sched_cache_exit_mm().
+ */
+static void __maybe_unused sched_cache_footprint_add(struct task_struct *p,
+						     long diff_pages)
+{
+	struct sched_cache_group *grp;
+
+	guard(rcu)();
+	grp = rcu_dereference(p->sched_cache_grp);
+
+	if (!grp)
+		return;
+
+	atomic_long_add(diff_pages, &grp->footprint);
+}
+
 static inline void update_avg_scale(u64 *avg, u64 sample)
 {
 	int factor = per_cpu(sd_llc_size, raw_smp_processor_id());
@@ -2167,6 +2193,11 @@ static void pref_llc_running_inc(struct rq *rq, struct task_struct *p) {}
 
 static void pref_llc_running_dec(struct rq *rq, struct task_struct *p) {}
 
+static void __maybe_unused sched_cache_footprint_add(struct task_struct *p,
+						     long diff_pages)
+{
+}
+
 #endif /* CONFIG_SCHED_CACHE */
 
 /*
@@ -3862,7 +3893,6 @@ static int preferred_group_nid(struct task_struct *p, int nid)
 static void task_numa_placement(struct task_struct *p)
 	__context_unsafe(/* conditional locking */)
 {
-	struct sched_cache_group __maybe_unused *grp;
 	int seq, nid, max_nid = NUMA_NO_NODE;
 	unsigned long max_faults = 0;
 	unsigned long fault_types[2] = { 0, 0 };
@@ -3870,6 +3900,7 @@ static void task_numa_placement(struct task_struct *p)
 	u64 runtime, period;
 	spinlock_t *group_lock = NULL;
 	struct numa_group *ng;
+	long prev_faults;
 
 	/*
 	 * The p->mm->numa_scan_seq field gets updated without
@@ -3881,6 +3912,7 @@ static void task_numa_placement(struct task_struct *p)
 		return;
 	p->numa_scan_seq = seq;
 	p->numa_scan_period_max = task_scan_max(p);
+	prev_faults = p->total_numa_faults;
 
 	total_faults = p->numa_faults_locality[0] +
 		       p->numa_faults_locality[1];
@@ -3943,26 +3975,6 @@ static void task_numa_placement(struct task_struct *p)
 				ng->total_faults += diff;
 				group_faults += ng->faults[mem_idx];
 			}
-#ifdef CONFIG_SCHED_CACHE
-			/*
-			 * Per task p->numa_faults[mem_idx] converges,
-			 * so the accumulation of each task's faults
-			 * converges too - Given the number of threads,
-			 * it cannot overflow an unsigned long.
-			 *
-			 * If a task exits, its corresponding footprint must
-			 * be subtracted from p->sched_cache_grp->footprint,
-			 * otherwise the footprint will not converge: the
-			 * exiting thread's footprint remains unchanged/undecayed.
-			 * See exit_mm().
-			 */
-			scoped_guard(rcu) {
-				grp = rcu_dereference(p->sched_cache_grp);
-
-				if (grp)
-					atomic_long_add(diff, &grp->footprint);
-			}
-#endif
 		}
 
 		if (!ng) {
@@ -3992,6 +4004,7 @@ static void task_numa_placement(struct task_struct *p)
 	}
 
 	update_task_scan_period(p, fault_types[0], fault_types[1]);
+	sched_cache_footprint_add(p, p->total_numa_faults - prev_faults);
 }
 
 static inline int get_numa_group(struct numa_group *grp)
-- 
2.25.1

