Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009513;
	b=lb8eT6WbiajgMH7LqyGxx+E3SfeRtQTayUnGyG/a/DFvyLoqUSpaqJuaLoNVbXHcmCKJ
	 pIXpOSWqoiEemwX2DSh7kPMi+nspnlI4bKnffPpK/FApUGeIYJEdtY81Ppt9+HVgXeBNr
	 sJGx1I1eH+QiXyZFoJA4+c5OxYeHFD/qNZiOK8BnwBMzpN0dxwb/+sjSq7vpzwcIfhJuZ
	 OxmChnc0yqf0hUhMJZHWqtN4QVuZDbIqjY/8kTIU2l/SLBgZ+eEKQ9GckqvDPBIgcr+HV
	 tKXl0esj+OsepPAz/dO1sABR2YaswT4DK7ri9Q1uP7FxhrPz4Y/AYsp/C2eZfLtUiFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009513;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aBpI8dhK6nDOgGrFa+Ilhjz/ry6PefwkC/GkDR69dUU=;
	b=SOosYzy1iSrp8z4L5rVEt6i/wcrLyI7yyNF2fo415xJfRfX3DwTlxfdy8W3mAUakvOKp
	 B+rCqTfXh2miWEqS8r48s6PsXCx4ZdhcBlWVqzyRzXp0uuIm9FSVTfdyBcscjvgdRufF/
	 cXDmrDXdgmrc3ueMqHJu5SCaoUEJzLlVPi0D4dsiUEFYpAlinWq+daOkz2guImCVX7zWf
	 oNryc9CVc5453hxa/bLUk5GS7M+6lVpJU4TwZ5fnZ+Ocut0bt5g+Io9xS/fio3bxlNJW0
	 UByJlxrbSAxenLxg5cf13t4+6uskrkWEjq8OhwFbXsnrIHQufZ0tgX+dhFZxxO+qYrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4yKuDEh;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9E9E606A69A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9E9E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=b4yKuDEh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009513; x=1828545513;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=aBpI8dhK6nDOgGrFa+Ilhjz/ry6PefwkC/GkDR69dUU=;
  b=b4yKuDEhsg1wXa6gfOSwcWxtvdMtgQcrEwdvwD8WhCIQAiibC4W2atT+
   Y5jyYFNgPNYLI+GQEZxQDxY6ttHM+q87j6v16v65L03f3o1sVB0Ws+l9d
   FHT/BIFuSQk+Runwq4NBmJoN6vBkKsi1NNDo9D7sOrhEdtD9IaGodgefN
   xdb/YTxemYaVXHaFoRvQMeohnTCcW9mdqqXUn6SZ7QU47TEV6MJ3im4Fm
   Bog2MiJKWz5rhgCDCBdMN0UmrP5IdFEFisyzjBwdQf+GuWy0VqnyF2sEg
   F4+Iadg/miODe8DBth9lXauy2RtAeYb4TaLrr2LK8D/btST98g7L14wvk
   g==;
X-CSE-ConnectionGUID: puZ/8mApT+y2CG/4K1CY1w==
X-CSE-MsgGUID: R7/HtddoTPSFEgJyeGyqpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5958970"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5958970"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:18:33 -0800
X-CSE-ConnectionGUID: lVVKUh1BRhKBOjZCKpYsSQ==
X-CSE-MsgGUID: emf8L/W3SMS6whdLDFWeSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15919711"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 09:18:29 -0800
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
Subject: [PATCH 1/6] sched/cache: Update nr_running_avg before testing it in task_cache_work()
Date: Sat, 12 Dec 2026 01:07:28 +0800
Message-Id: <34ee7023301c5f1afa10fa0b87b26dbe43057540.1796981894.git.yu.c.chen@intel.com>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

task_cache_work() returns early when invalid_llc_nr() is true, and it
updates grp->nr_running_avg only at its end. invalid_llc_nr() also tests
that average, so once a burst of threads pushes it over the LLC limit,
it is never updated again. The process then loses cache-aware
scheduling until it execs or llc_aggr_tolerance is raised, even after
it goes back to a few threads.

The early return is meant for single-threaded processes. Split the
thread count limit out of invalid_llc_nr() into exceed_llc_nr(). Return
early only for a single thread, a zero llc_aggr_tolerance or
exceed_llc_capacity(), and test exceed_llc_nr() after the scan has
updated the average.

Processes over the limit now scan every epoch, and the limit is tested
with the current epoch included. After
commit 953f9fc86e54 ("sched/cache: Reduce the overhead of task_cache_work
by only scan the visisted cpus"), the full scan has been optimized to
only visit the CPUs the process has recently run on, so the overhead
should be negligible.

This fix greatly reduces the run-to-run variance when the number of
threads equals the number of CPUs in a LLC. Tested on an Intel server
with multiple LLCs, hackbench -g 1 --threads --pipe -s 100 -f 20, run
time normalized to the mean of the patched runs(the CoV has been
reduced a lot):

                  before                    after
     long run     0.96x - 9.35x (CoV 70%)   0.98x - 1.03x (CoV 3%)
     short run    1.00x - 1.54x (CoV 16%)   0.95x - 1.03x (CoV 3%)

Fixes: 7b34bb1ca324 ("sched/cache: Skip cache-aware scheduling for single-threaded processes")
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Tested-by: Chen Yu <yu.c.chen@intel.com>
Reviewed-by: Chen Yu <yu.c.chen@intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
 kernel/sched/fair.c | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 67766ed1d202..c337cdfa263d 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1492,14 +1492,10 @@ static inline bool fits_llc_nr(u64 nr_threads, unsigned int nr_cpus)
 	return nr_threads * 5 < (u64)nr_cpus * 4;
 }
 
-static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
-			   int cpu)
+static bool exceed_llc_nr(struct sched_cache_group *grp, int cpu)
 {
 	int scale;
 
-	if (get_nr_threads(p) <= 1)
-		return true;
-
 	/*
 	 * Scale the number of 'cores' in a LLC by llc_aggr_tolerance
 	 * and compare it to the task's active threads.
@@ -1512,6 +1508,15 @@ static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
 			    scale * per_cpu(sd_llc_size, cpu));
 }
 
+static bool invalid_llc_nr(struct sched_cache_group *grp, struct task_struct *p,
+			   int cpu)
+{
+	if (get_nr_threads(p) <= 1)
+		return true;
+
+	return exceed_llc_nr(grp, cpu);
+}
+
 /*
  * A task counts in nr_pref_llc_running while it is queued on its preferred
  * LLC (pref_llc_queued) and runnable (!sched_delayed), keeping the counter in
@@ -2018,8 +2023,12 @@ static void task_cache_work(struct callback_head *work)
 				     READ_ONCE(llc_epoch_period), 1)))
 		return;
 
+	/*
+	 * Skip the scan when aggregation is not done. The thread count
+	 * limit is tested after the scan, which updates nr_running_avg.
+	 */
 	curr_cpu = task_cpu(p);
-	if (invalid_llc_nr(grp, p, curr_cpu) ||
+	if (get_nr_threads(p) <= 1 || !get_sched_cache_scale(1) ||
 	    exceed_llc_capacity(grp, curr_cpu)) {
 		if (READ_ONCE(grp->cpu) != -1)
 			WRITE_ONCE(grp->cpu, -1);
@@ -2095,6 +2104,15 @@ static void task_cache_work(struct callback_head *work)
 		}
 	}
 
+	/* Update nr_running_avg before exceed_llc_nr() uses it */
+	update_avg_scale(&grp->nr_running_avg, nr_running);
+	if (exceed_llc_nr(grp, curr_cpu)) {
+		if (READ_ONCE(grp->cpu) != -1)
+			WRITE_ONCE(grp->cpu, -1);
+
+		return;
+	}
+
 	if (m_a_occ > (2 * curr_m_a_occ)) {
 		/*
 		 * Avoid switching sched_cache_grp->cpu too fast.
@@ -2108,8 +2126,6 @@ static void task_cache_work(struct callback_head *work)
 		 */
 		WRITE_ONCE(grp->cpu, m_a_cpu);
 	}
-
-	update_avg_scale(&grp->nr_running_avg, nr_running);
 }
 
 void init_sched_mm(struct task_struct *p)
-- 
2.25.1

