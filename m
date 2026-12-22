Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908769;
	b=GTzcNFp4vzIp3yS9sUaIa609OCx3we1g49FE+9C/M1Vx/LpZLaFQmM8/21+sTEj+YZOV
	 reaA9tsUgRZBprJflFUKMo323mR6EQQ52nJlfDJ6zdFtryKhjAb5K3QewjQfcB6JfcNuM
	 DAHJb/ZQYVCq+bnDjNPPAspdfnyaQnQhbJORC5N4MknEpuO3Rynn3+aFGW0XtaE99Rg/G
	 cy5fb8ppgFqumbvYQpMdAbnGtCKttYva4io0gaMR+ORdZMffMIIl5X4P8oheWhQM46Brw
	 sZH0vbAzSKnWbb/FF4nhHNz95CzkLoNAHprrbi+Jih55Jk1kGCOTeWHFGq0Vc5FvdOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908769;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cV0HI9SOlZ2+U5G+TUYb9HNiXWSTEGw8UQHuuaeOL2w=;
	b=kaq+/L1HLmM4i3k4K7ZPe8ZOSIGA9I8F66VJmIImIvoMnFpUAve7h8NAqfK0+iseUEcP
	 a4tZ3SfHf+N6MHT/n56tyE52bP0a/YHyHY16aRSuEDsYida1hQhOLNxrLpy+4/B9JhAa3
	 oA6IJ6quIEAGdCWtzRFOUO9/O4BXzt9ZWE+9ZsvqkE/HQISzzhcrDQG3zYtvMGf89eI+k
	 vOaleHx1PAiqfcTT6YSQyEvb3Zk9olTBA1NfQp5C2YSG23nAdOMQQJJW6xhgIBNOgJcX4
	 yVshBC0C8sChye7dziBAgR4nGIq+SwGNKeVM3Ll/LlmTqOul+yH2/PL3PBFd7SJVy4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C580C60A262D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C580C60A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jtg3R1jZCz1c27m
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:05:07 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 5B4B440577
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:06:00 +0800 (CST)
Received: from huawei.com (unknown [10.67.174.193])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgC3oJcP6SlrmeYdCA--.24101S4;
	Tue, 22 Dec 2026 11:06:00 +0800 (CST)
From: Luo Gengkun <luogengkun@huaweicloud.com>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Chen Yu <yu.c.chen@intel.com>,
	Tim Chen <tim.c.chen@intel.com>
Cc: Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org,
	Luo Gengkun <luogengkun@huaweicloud.com>
Subject: [PATCH linux 2/2] sched/cache: Fix delayed LLC scans after shortening llc_epoch_period
Date: Tue, 22 Dec 2026 03:37:19 +0000
Message-Id: <20261222033719.3446273-3-luogengkun@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222033719.3446273-1-luogengkun@huaweicloud.com>
References: <20261222033719.3446273-1-luogengkun@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgC3oJcP6SlrmeYdCA--.24101S4
X-Coremail-Antispam: 1UD129KBjvJXoWxGFW3AFyDCr1rKF4Duw17Jrb_yoWrCrWxpF
	ZxKry3tr4kJryFk34DZw4fXr1rG34xJa4UJr47JrWrAwnIvr1Fqr97Jw1furyjk397ZFW2
	vrWDtFW7Cr1jyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm014x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jryl82xGYIkIc2
	x26xkF7I0E14v26ryj6s0DM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
	Y4vE2Ix0cI8IcVAFwI0_Xr0_Ar1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UM2
	8EF7xvwVC2z280aVAFwI0_Cr1j6rxdM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS
	0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2
	IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0
	Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628vn2kIc2
	xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVj
	vjDU0xZFpf9x0JUQXo7UUUUU=
X-CM-SenderInfo: 5oxrwvpqjn3046kxt4xhlfz01xgou0bp/

task_cache_work() sets grp->next_scan using the period in effect
when it elects a scanner. It checks that deadline before reading
llc_epoch_period again.

Suppose a group elects a scanner at jiffies J with a period of 1000.
At J + 200, shorten the period to 2.

  jiffies    llc_epoch_period   grp->next_scan   Event
  --------   ----------------   --------------   -------------------
  J                      1000   J + 1000         Scanner elected
  J + 200                   2   J + 1000         Write epoch_period
  J + 202                   2   J + 1000         Work returns early
  J + 1000                  2   J + 1000         Scan eligible again

The group must wait another 800 jiffies after the write, even though the
last scan was already 200 jiffies ago.

Instead of caching a fixed deadline (grp->next_scan), record the timestamp
when the group last elected a scanner (grp->last_scan), and dynamically
compute the deadline against the current llc_epoch_period in
task_cache_work(). With this change, a newly shortened period takes effect
immediately on the next check.

Reserve zero in grp->last_scan for groups that have yet to elect a
scanner. This keeps the first scan eligible even if llc_epoch_period
increases between group creation and the first check.

If jiffies wraps to zero, store 1 so that a successful cmpxchg still
changes the initial value. On 32-bit systems this can delay the next
election by one period if the next check falls one jiffy short of
the deadline.

Fixes: c1e7fe5e75ed ("sched/cache: Add user control to adjust the aggressiveness of cache-aware scheduling")
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
---
 include/linux/sched.h |  2 +-
 kernel/sched/fair.c   | 20 +++++++++++---------
 2 files changed, 12 insertions(+), 10 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4b592b2ad58e..102c835ef94a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2397,7 +2397,7 @@ struct sched_cache_group {
 	raw_spinlock_t lock;
 	unsigned long epoch;
 	u64 nr_running_avg;
-	unsigned long next_scan;
+	unsigned long last_scan;
 	unsigned long footprint;
 	int cpu;
 	refcount_t refcnt;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 50db21f66cae..870aedcd6ee2 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1417,6 +1417,11 @@ __read_mostly unsigned int llc_epoch_affinity_timeout = EPOCH_LLC_AFFINITY_TIMEO
 __read_mostly unsigned int llc_imb_pct		= 20;
 __read_mostly unsigned int llc_overaggr_pct	= 50;
 
+static inline unsigned int cache_epoch_period(void)
+{
+	return max(READ_ONCE(llc_epoch_period), 1U);
+}
+
 static int llc_id(int cpu)
 {
 	if (cpu < 0)
@@ -1642,7 +1647,6 @@ int mm_init_sched(struct mm_struct *mm,
 	raw_spin_lock_init(&grp->lock);
 	grp->epoch = epoch;
 	grp->cpu = -1;
-	grp->next_scan = jiffies;
 	grp->nr_running_avg = 0;
 	grp->footprint = 0;
 	refcount_set(&grp->refcnt, 1);
@@ -1817,7 +1821,7 @@ static inline void __update_mm_sched(struct rq *rq,
 {
 	unsigned long n;
 
-	advance_cpu_epoch(rq, jiffies, max(READ_ONCE(llc_epoch_period), 1U));
+	advance_cpu_epoch(rq, jiffies, cache_epoch_period());
 
 	n = rq->cpu_epoch - pcpu_sched->epoch;
 	if (n) {
@@ -2044,7 +2048,7 @@ static void task_cache_work(struct callback_head *work)
 	struct sched_cache_group *grp __free(sched_cache_group_put) = NULL;
 	cpumask_var_t cpus __free(free_cpumask_var) = CPUMASK_VAR_NULL;
 	int cpu, m_a_cpu = -1, nr_running = 0, curr_cpu;
-	unsigned long next_scan, now = jiffies;
+	unsigned long last_scan, now = jiffies;
 	struct task_struct *p = current, *cur;
 	unsigned long curr_m_a_occ = 0;
 	unsigned long m_a_occ = 0;
@@ -2065,14 +2069,12 @@ static void task_cache_work(struct callback_head *work)
 	if (!grp)
 		return;
 
-	next_scan = READ_ONCE(grp->next_scan);
-	if (time_before(now, next_scan))
+	last_scan = READ_ONCE(grp->last_scan);
+	if (last_scan && time_before(now, last_scan + cache_epoch_period()))
 		return;
 
-	/* elect a single scanner per epoch */
-	if (!try_cmpxchg(&grp->next_scan, &next_scan,
-			 now + max_t(unsigned long,
-				     READ_ONCE(llc_epoch_period), 1)))
+	/* Elect a single scanner per epoch. Reserve zero for the first scan. */
+	if (!try_cmpxchg(&grp->last_scan, &last_scan, now ?: 1UL))
 		return;
 
 	curr_cpu = task_cpu(p);
-- 
2.34.1

