Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009527;
	b=OznLylP2IRmCV2XHTR3uTxfyOhwalW+bHXk3lVncDyJgvedSFhyrFLha40oc6ZX7tJH5
	 6O4BBrnnytl9IXKEoLgtJ/OavcFqZLlh6QuSfA5Uh0qnzcNLdt2UpNLZbzQy6Ce+HqHat
	 ZA4CbWbDjO8ojL0aDZqVUs2NfdM+yZM9re6znGKVebfVYn+uNDcgjIXbZrXYIU7LxNuOA
	 lmq2YC6LznXkUpmIddofFjEHVF9hM5SKUnrKw3RHnhy3/ioKTXWViDkMdP894uat2GCMr
	 VmSGqmDYPhydC/sru3ZAqyAMXzE9pcwNK1ie1kKk8vBnekwmAATqQU+HcuubjSh9p7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009527;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KIaHVGFK13175BWd/wrDT8B+FSNyqUjcxg3252hFRcw=;
	b=ds4/J8tWlVHxD2FksG5d1cuauFW2lmXjLb/8Il3f2Ejmd2ifne2dA1EAqoxoiw3Nz6Lc
	 exAkAKUBEuND1ZsxKzysNKH91oBM1eunvgxLgV8wwFj3DsAgIEu6rZwKbSTSY5Dp9CYJG
	 nSHNcfhh8AbIIVVWV4cyMsAqKr532U5O7iWDk3nPMbcvBwohp01ge7yNNPVDJ+Vn+LCEC
	 bRczvq4vk4dFtpP9PAlZSqcsw3at6dMhajOQB4npHu40V9vo0M5ummDVc54LLpfVPVNWN
	 5irJcYgc1dNW7RohzEyePsUdg7DQh4GU1dKmkRGPei5RTYOXVPPtpEUR8+9RssatYlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hqDPGigL;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2243606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2243606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hqDPGigL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797009528; x=1828545528;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KIaHVGFK13175BWd/wrDT8B+FSNyqUjcxg3252hFRcw=;
  b=hqDPGigLXZh0nKTt8fHuVKbTytnS/E6xxxuKRlmR+yBivOvIOZKue/1p
   +826Iv5ee3AReyebD8y9huTBl65CoE9xQuOGGys2TaWtByAuQgpS8fl88
   hz+R1tGWWSKrze/nMGiCDzGwuETkZpLwlcgIgML56euaRLjbJgkZ4VFR0
   jsSefQzJehbsmDIWiw/rHro6hAYIzgC+ifjhxzfz36qbQp6OArgqgR0RR
   CizsfLwWVE+HKZoDkfSihpjvtjz5Edtyy5Sk3E8F8c/s/0qv/e+q4g71p
   kR2S8hIDx1pAu/fWtzoE8IXEW0yguWNnp9sq5qfhYVNt5NYHHtAGyReXp
   Q==;
X-CSE-ConnectionGUID: yPnqOfC3TuSYYuo0xZyb6g==
X-CSE-MsgGUID: eyPopypqQN67fk8ggbFrgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5959011"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5959011"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 09:18:47 -0800
X-CSE-ConnectionGUID: CWRGn24QQLmb3L6s+2e47w==
X-CSE-MsgGUID: woiotOVRQk63CJEtHTII0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15919748"
Received: from chenyu-dev.sh.intel.com ([10.239.62.184])
  by orviesa002.jf.intel.com with ESMTP; 11 Dec 2026 09:18:43 -0800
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
Subject: [PATCH 4/6] sched/cache: Remove the task's footprint from the old group on exec
Date: Sat, 12 Dec 2026 01:07:31 +0800
Message-Id: <1356bc964db6cef344998284bd10d6ee7f0ef0ce.1796981894.git.yu.c.chen@intel.com>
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

From: Jemmy Wong <jemmywong512@gmail.com>

Exec switches cache groups without subtracting the task's old footprint.
CLONE_VM tasks without CLONE_THREAD can retain the old mm and group
despite de_thread(), leaving an undecayed contribution that can suppress
cache-aware aggregation.

Subtract the task's footprint from the old group whenever its cache
group is replaced, which covers both exit and exec.

Fixes: 808915f982c2 ("sched/cache: Avoid cache-aware scheduling for memory-heavy processes")
Suggested-by: Chen Yu <yu.c.chen@intel.com>
Signed-off-by: Jemmy Wong <jemmywong512@gmail.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
---
 kernel/sched/fair.c | 38 ++++++++++++++++++++++++++------------
 1 file changed, 26 insertions(+), 12 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 77f5c34a24de..a62a372bca90 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1700,6 +1700,26 @@ DEFINE_FREE(sched_cache_group_put, struct sched_cache_group *,
 #define rcu_deref_sched_cache_grp(tsk) \
 	rcu_dereference_check((tsk)->sched_cache_grp, (tsk) == current)
 
+#ifdef CONFIG_NUMA_BALANCING
+/*
+ * Subtract the task's footprint from its old group when the task leaves
+ * it on exit or exec, so the group footprint converges.
+ */
+static void sched_cache_footprint_remove(struct sched_cache_group *grp,
+					 struct task_struct *p)
+{
+	if (!grp)
+		return;
+
+	atomic_long_sub(p->total_numa_faults, &grp->footprint);
+}
+#else
+static void sched_cache_footprint_remove(struct sched_cache_group *grp,
+					 struct task_struct *p)
+{
+}
+#endif
+
 static struct sched_cache_group *sched_cache_replace_grp(struct task_struct *p,
 							 struct sched_cache_group *new)
 {
@@ -1708,6 +1728,8 @@ static struct sched_cache_group *sched_cache_replace_grp(struct task_struct *p,
 	old = rcu_deref_sched_cache_grp(p);
 	rcu_assign_pointer(p->sched_cache_grp, new);
 
+	sched_cache_footprint_remove(old, p);
+
 	return old;
 }
 
@@ -1768,14 +1790,6 @@ void sched_cache_exit_mm(struct task_struct *p)
 {
 	struct sched_cache_group *grp = sched_cache_replace_grp(p, NULL);
 
-#ifdef CONFIG_NUMA_BALANCING
-	/*
-	 * Subtract this task's footprint from the group before dropping the
-	 * reference, so the group footprint converges as its threads exit.
-	 */
-	if (grp && p->total_numa_faults)
-		atomic_long_sub(p->total_numa_faults, &grp->footprint);
-#endif
 	sched_cache_group_put(grp);
 }
 
@@ -1971,10 +1985,10 @@ static void task_tick_cache(struct rq *rq, struct task_struct *p)
  * task's faults converges too - Given the number of threads, it cannot
  * overflow an unsigned long.
  *
- * If a task exits, its corresponding footprint must be subtracted from
- * p->sched_cache_grp->footprint, otherwise the footprint will not
- * converge: the exiting thread's footprint remains unchanged/undecayed.
- * See sched_cache_exit_mm().
+ * If a task exits or execs, its corresponding footprint must be
+ * subtracted from p->sched_cache_grp->footprint, otherwise the footprint
+ * will not converge: the task's footprint remains unchanged/undecayed.
+ * See sched_cache_footprint_remove().
  */
 static void __maybe_unused sched_cache_footprint_add(struct task_struct *p,
 						     long diff_pages)
-- 
2.25.1

