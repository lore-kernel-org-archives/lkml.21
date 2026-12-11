Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009517;
	b=yCD8/K2voFYBk+DrwZNTNq7G6EIVAHJ036LGThb5lJ7pprHhRZ1evpCtSegZXLkZZUWW
	 6xGVmTXVVsyWguGv9JgDZTssdoW9v5MtggiBGE5Tuy0LwRmwb6Yl+uVsnLghcqzRqasLw
	 71ReqJg8CN5sWtb/jtKeXavpwrWDhTS5hmXDOh8R/8kWu7aJBeJtaSbVvVXsPCg3okQjG
	 8ds+yW6S9+a4neFd1yGZxf+wgyW7NXr6qqj+LrnUKv69ijQBP1hqy4lafOBtKYNg9jmmN
	 LRIcrSlfl0zx1gahTuAInxydd2ThVnYIb8GtmUVDLfOEKZ479xKXdvam43WkWedgpWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009517;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UYepokiQTEfR0q0mPDxS1cnJb7St8GJdl4ECeUyizl0=;
	b=2qSShKSJTAxuLH7owZGc3fify0YW/dDQozt/ejabJEG7q4yOcG1LcsK3Yx80rslDlUhW
	 lmWRPNErgECs1a3uLPtngLiuaptfJMdSciR3c2sse8IXxZ1ggGhPB5r/c4QukuVKvYMOh
	 0VffywHFC388lD7B78MqERurFxSQwqiPtk0wiPqVT/kOGZzDSreXiVlzOXsYA5kEqE755
	 dZjnun5nOhglTNuRtmwVfG2m3TMozg6EBqKL0FAI28aVQO6TZZy8Z9Gl+ucHIVUtfavvO
	 yGmiUNiV2Amu0w40aNDCP1xlLn6pDvuiddYDllCj9sDHk7vm0IQM4PCjLF6sz/r4iPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YJ8yrMFj;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D64A606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D64A606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YJ8yrMFj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009518; x=1828545518;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=UYepokiQTEfR0q0mPDxS1cnJb7St8GJdl4ECeUyizl0=;
  b=YJ8yrMFjrjHlOQUPw16fKhVhIZbVu2IKv4Fai3rkNP7TudT3d9qXK95d
   Mo9CK5ZfEeNHEPnmLcB9rHQBCM/+IoY3r1UWppI3DQ54aDHFyozIcu7kC
   MQ6DjubQS+4cYDV0cr5riElqhHM9BxWMKFI78T47Ked+88H5MkU5SGqz/
   isMN9wfXq1Da+Mgco0qtYNY8p/BMl6AkYnlT3hshGXjI9IUa+dV79I94g
   XB6GGLmmxjLkpPg9N63EW0IgPZrGgGdlG6moH24cCAUEIyRuaa7ql+Iz3
   jijTfJzACoWrGF7mBVEA+emf9HW8MlUjIYA9iJp2BV3bw47OYTQnGQlpj
   w==;
X-CSE-ConnectionGUID: A6E3u825R5mhf+wa8cfG3Q==
X-CSE-MsgGUID: DZGmEQq1RTy0LknSAgzEpw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5958984"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5958984"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:18:38 -0800
X-CSE-ConnectionGUID: HHS/z/N+QHiKLjvkY2V+mA==
X-CSE-MsgGUID: T/Pt1J9RSNejgDVJMc/FaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15919720"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 09:18:34 -0800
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
Subject: [PATCH 2/6] sched/cache: Make the cache group footprint atomic
Date: Sat, 12 Dec 2026 01:07:29 +0800
Message-Id: <4925f895e2758e2f0dd69362c5ed925cc1bcd387.1796981894.git.yu.c.chen@intel.com>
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

The footprint of a cache group estimates the memory touched by the
process and decides whether the process is too large to be aggregated
into one LLC. All threads of the process update it concurrently from
the NUMA balancing and exit paths without serialization, and the
READ_ONCE()/WRITE_ONCE() sequence races, so updates can be lost.

Replace it with a single atomic_long_add()/atomic_long_sub() to close
the race window, also in preparation for updating the footprint from
the NUMA hint fault and exec paths.

Although the footprint is now atomic, it is not written often. A task
updates it from task_numa_placement() only after the NUMA scanner has
finished a full sweep of the VMAs, so the write rate is bounded by both
the NUMA balancing scan interval and the sweep time. Tests on Intel
servers with 4 LLCs per NUMA node show no noticeable difference.

Originally-by: Jemmy Wong <jemmywong512@gmail.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
 include/linux/sched.h |  2 +-
 kernel/sched/fair.c   | 28 ++++++----------------------
 2 files changed, 7 insertions(+), 23 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4b592b2ad58e..9eb466c625f9 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2398,7 +2398,7 @@ struct sched_cache_group {
 	unsigned long epoch;
 	u64 nr_running_avg;
 	unsigned long next_scan;
-	unsigned long footprint;
+	atomic_long_t footprint;
 	int cpu;
 	refcount_t refcnt;
 	struct rcu_head rcu;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index c337cdfa263d..3006e14c0fc9 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1457,7 +1457,7 @@ static bool exceed_llc_capacity(struct sched_cache_group *grp, int cpu)
 		 * excluded.
 		 */
 		llc = sd->llc_bytes;
-		footprint = READ_ONCE(grp->footprint);
+		footprint = atomic_long_read(&grp->footprint);
 
 		/*
 		 * Scale the LLC size by 256*llc_aggr_tolerance
@@ -1649,7 +1649,7 @@ int mm_init_sched(struct mm_struct *mm,
 	grp->cpu = -1;
 	grp->next_scan = jiffies;
 	grp->nr_running_avg = 0;
-	grp->footprint = 0;
+	atomic_long_set(&grp->footprint, 0);
 	refcount_set(&grp->refcnt, 1);
 	/*
 	 * The update to grp->pcpu_sched should not be reordered
@@ -1772,14 +1772,9 @@ void sched_cache_exit_mm(struct task_struct *p)
 	/*
 	 * Subtract this task's footprint from the group before dropping the
 	 * reference, so the group footprint converges as its threads exit.
-	 * Unlocked for performance; clamp to avoid underflow.
 	 */
-	if (grp && p->total_numa_faults) {
-		unsigned long fp = READ_ONCE(grp->footprint);
-		unsigned long sub = min(fp, p->total_numa_faults);
-
-		WRITE_ONCE(grp->footprint, fp - sub);
-	}
+	if (grp && p->total_numa_faults)
+		atomic_long_sub(p->total_numa_faults, &grp->footprint);
 #endif
 	sched_cache_group_put(grp);
 }
@@ -3874,7 +3869,6 @@ static void task_numa_placement(struct task_struct *p)
 	unsigned long total_faults;
 	u64 runtime, period;
 	spinlock_t *group_lock = NULL;
-	long __maybe_unused new_fp;
 	struct numa_group *ng;
 
 	/*
@@ -3955,28 +3949,18 @@ static void task_numa_placement(struct task_struct *p)
 			 * so the accumulation of each task's faults
 			 * converges too - Given the number of threads,
 			 * it cannot overflow an unsigned long.
-			 * Racy with concurrent updates from other threads
-			 * sharing this mm. Acceptable since footprint is a
-			 * heuristic and occasional lost updates are tolerable.
 			 *
 			 * If a task exits, its corresponding footprint must
 			 * be subtracted from p->sched_cache_grp->footprint,
 			 * otherwise the footprint will not converge: the
 			 * exiting thread's footprint remains unchanged/undecayed.
 			 * See exit_mm().
-			 *
-			 * Lost updates and unsynchronized subtraction
-			 * in exit_mm() can cause footprint + diff to
-			 * go negative. Clamp to zero to prevent the
-			 * unsigned footprint from wrapping.
 			 */
 			scoped_guard(rcu) {
 				grp = rcu_dereference(p->sched_cache_grp);
 
-				if (grp) {
-					new_fp = (long)READ_ONCE(grp->footprint) + diff;
-					WRITE_ONCE(grp->footprint, max(new_fp, 0L));
-				}
+				if (grp)
+					atomic_long_add(diff, &grp->footprint);
 			}
 #endif
 		}
-- 
2.25.1

