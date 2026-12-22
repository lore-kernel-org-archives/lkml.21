Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908765;
	b=UzqznZOAL7kvSbl5182f+HJi71r7uMANGTdAktZfaNr82KO9AuG+yQb+bvZRnU5B806M
	 19p/e/5bXOcEBshVTT9IJWmkA9QfgRuea7eIvbq1lzj8J8Hs7JZN4EBjuG2D6bqXjgN1W
	 lR/BIkPlapJOVBgWC57g4cDTPr3PSa4qaT3UGjhM0q0WvFyhKBpih5MLcWRYFzL+8tSJK
	 vC1fLchKSniTmDm81kKrIxQwWPqbfMRXNid9lpDGEKcQ2mQKsP8/UvaXmbn4xWZZDqlJT
	 ajbna+UNtBHOfxsNpCEnHHHfhQ9FzEc+oZzaPG3j4iPc5nm1JDkzzXNJhZCwkWvlwKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908765;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=UhxIJGmudvDA+hqshqHLfkfTpIfFqHigxDTTz4E0QLc=;
	b=qyEvE3YxIwCIkbnG9S7khnz5ovRjRTOn/fjEG1TEgwBoFyMbfRLq+SkdCkbxxZ3LBWTc
	 yCrStyuRXX2gziI7SiMfcIgF5xQjLtfmZc52ZTIv3DqeBEv+9QVMhVLczfse1Er3HpAGi
	 Q2nliy/tnXnQkLiAwrzL/qDa4z3JzPf+EoPd7sTQanBgimner6ix1qEnDo6ffz5oz3qdZ
	 5VMk3eXvPnM+nqgbjypSD+/PEZYvifcQOFZbLvkAQAIO/sQMsS/R18elbI5nouofyTwMV
	 +h4+k5ATfDpm1ZRw5ryjWqp0I9XVOGCFo0LHV7+2YGHtMr6lhF0+pS5hjrJL96d89fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01356606A685
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01356606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jtg3S6cHsz1rrPy
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:05:08 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 3DE3B40BDB
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:06:00 +0800 (CST)
Received: from huawei.com (unknown [10.67.174.193])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgC3oJcP6SlrmeYdCA--.24101S3;
	Tue, 22 Dec 2026 11:05:59 +0800 (CST)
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
Subject: [PATCH linux 1/2] sched/cache: Fix CPU epoch drift when changing llc_epoch_period
Date: Tue, 22 Dec 2026 03:37:18 +0000
Message-Id: <20261222033719.3446273-2-luogengkun@huaweicloud.com>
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
X-CM-TRANSID:cCh0CgC3oJcP6SlrmeYdCA--.24101S3
X-Coremail-Antispam: 1UD129KBjvJXoW3Wr45uw1DXw1kuFy7KF48JFb_yoWxGw4xp3
	9I9r43tw4vvryak3y3Aw4UXrn5Gwn7t3y7J3W7GFW8Aw18ZF1rtr1DAw1xWryj9rWkuw42
	yF45tFy2gr1jkrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm014x267AKxVWrJVCq3wAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87I2jVAFwI0_Jr4l82xGYIkIc2
	x26xkF7I0E14v26r4j6ryUM28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48ve4kI8wA2z4x0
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
	vjDU0xZFpf9x0JU4OJ5UUUUU=
X-CM-SenderInfo: 5oxrwvpqjn3046kxt4xhlfz01xgou0bp/

Each CPU advances its cache epoch lazily, using the current period
for all elapsed time. Changing the period can therefore leave CPUs
permanently out of sync.

Suppose jiffies is J + 110 and llc_epoch_period is 10. Before either
CPU catches up, the runqueues look like this.

  CPU    cpu_epoch    cpu_epoch_next
  ----   ---------    --------------
  CPUx          10    J + 100
  CPUy           0    J

Compare keeping the period at 10 with changing it to 2 just before
both CPUs catch up at J + 110.

            llc_epoch_period = 10     |     llc_epoch_period = 2
         -----------------------------+-----------------------------
  CPU    cpu_epoch     cpu_epoch_next | cpu_epoch     cpu_epoch_next
  ----   ------------  ---------------+-------------  --------------
  CPUx   10 +  1 = 11  J + 110        | 10 +  5 = 15  J + 110
  CPUy    0 + 11 = 11  J + 110        |  0 + 55 = 55  J + 110

With a period of 2, both CPUs have the same cpu_epoch_next but
remain 40 epochs apart. If a task sets grp->epoch to 55 on CPUy and
migrates to CPUx, task_tick_cache() cannot queue work for it until
CPUx reaches epoch 56.

To fix this problem, serialize debugfs writes and walk all possible CPUs
twice. First freeze epoch advancement under each rq's cpu_epoch_lock.
Then sample jiffies once and publish the new period. On the second pass,
bring each rq up to that sample at the old rate and resume at the new rate.

Fixes: c1e7fe5e75ed ("sched/cache: Add user control to adjust the aggressiveness of cache-aware scheduling")
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
---
 kernel/sched/debug.c | 19 +++++++++--
 kernel/sched/fair.c  | 79 ++++++++++++++++++++++++++++++++++++++------
 kernel/sched/sched.h |  2 ++
 3 files changed, 87 insertions(+), 13 deletions(-)

diff --git a/kernel/sched/debug.c b/kernel/sched/debug.c
index ae221bf214e3..b39d829e5196 100644
--- a/kernel/sched/debug.c
+++ b/kernel/sched/debug.c
@@ -200,6 +200,21 @@ static const struct file_operations sched_scaling_fops = {
 };
 
 #ifdef CONFIG_SCHED_CACHE
+static int sched_cache_period_get(void *data, u64 *val)
+{
+	*val = READ_ONCE(llc_epoch_period);
+	return 0;
+}
+
+static int sched_cache_period_set(void *data, u64 val)
+{
+	sched_cache_set_epoch_period(val);
+	return 0;
+}
+
+DEFINE_DEBUGFS_ATTRIBUTE(sched_cache_period_fops, sched_cache_period_get,
+			 sched_cache_period_set, "%llu\n");
+
 static ssize_t
 sched_cache_enable_write(struct file *filp, const char __user *ubuf,
 			 size_t cnt, loff_t *ppos)
@@ -784,8 +799,8 @@ static __init int sched_init_debug(void)
 			    &sched_cache_enable_fops);
 	debugfs_create_u32("aggr_tolerance", 0644, llc,
 			   &llc_aggr_tolerance);
-	debugfs_create_u32("epoch_period", 0644, llc,
-			   &llc_epoch_period);
+	debugfs_create_file_unsafe("epoch_period", 0644, llc, NULL,
+				   &sched_cache_period_fops);
 	debugfs_create_u32("epoch_affinity_timeout", 0644, llc,
 			   &llc_epoch_affinity_timeout);
 	debugfs_create_u32("overaggr_pct", 0644, llc,
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce..50db21f66cae 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1795,21 +1795,29 @@ static __always_inline void __shr_u64(u64 *val, unsigned int n)
 	*val >>= n;
 }
 
-static inline void __update_mm_sched(struct rq *rq,
-				     struct sched_cache_time *pcpu_sched)
+static inline void advance_cpu_epoch(struct rq *rq, unsigned long now,
+				     unsigned int period)
 {
+	long delta = now - rq->cpu_epoch_next;
+	unsigned long n;
+
 	lockdep_assert_held(&rq->cpu_epoch_lock);
 
-	unsigned int period = max(READ_ONCE(llc_epoch_period), 1U);
-	unsigned long n, now = jiffies;
-	long delta = now - rq->cpu_epoch_next;
+	if (delta <= 0 || unlikely(rq->cpu_epoch_frozen))
+		return;
 
-	if (delta > 0) {
-		n = (delta + period - 1) / period;
-		rq->cpu_epoch += n;
-		rq->cpu_epoch_next += n * period;
-		__shr_u64(&rq->cpu_runtime, n);
-	}
+	n = (delta + period - 1) / period;
+	rq->cpu_epoch += n;
+	rq->cpu_epoch_next += n * period;
+	__shr_u64(&rq->cpu_runtime, n);
+}
+
+static inline void __update_mm_sched(struct rq *rq,
+				     struct sched_cache_time *pcpu_sched)
+{
+	unsigned long n;
+
+	advance_cpu_epoch(rq, jiffies, max(READ_ONCE(llc_epoch_period), 1U));
 
 	n = rq->cpu_epoch - pcpu_sched->epoch;
 	if (n) {
@@ -1818,6 +1826,55 @@ static inline void __update_mm_sched(struct rq *rq,
 	}
 }
 
+static DEFINE_MUTEX(llc_epoch_mutex);
+
+void sched_cache_set_epoch_period(unsigned int period)
+{
+	unsigned int old;
+	unsigned long now;
+	int cpu;
+
+	/* Serialize concurrent debugfs writes to prevent state corruption */
+	guard(mutex)(&llc_epoch_mutex);
+
+	old = llc_epoch_period;
+	if (old == period)
+		return;
+
+	/*
+	 * Pass 1: Freeze epoch advancement across all CPUs first. This ensures
+	 * no CPU advances with a mix of old and new periods while we sample
+	 * jiffies and publish the new period.
+	 */
+	for_each_possible_cpu(cpu) {
+		struct rq *rq = cpu_rq(cpu);
+
+		guard(raw_spinlock_irqsave)(&rq->cpu_epoch_lock);
+		rq->cpu_epoch_frozen = true;
+	}
+
+	now = jiffies;
+	WRITE_ONCE(llc_epoch_period, period);
+
+	/*
+	 * Pass 2: Catch all CPUs up to the single 'now' snapshot using the
+	 * old period to prevent epoch drift, then unfreeze.
+	 */
+	for_each_possible_cpu(cpu) {
+		struct rq *rq = cpu_rq(cpu);
+
+		guard(raw_spinlock_irqsave)(&rq->cpu_epoch_lock);
+		rq->cpu_epoch_frozen = false;
+		advance_cpu_epoch(rq, now, max(old, 1U));
+
+		/*
+		 * Reset next deadline to 'now' so the new period takes
+		 * effect immediately
+		 */
+		rq->cpu_epoch_next = now;
+	}
+}
+
 static unsigned long fraction_mm_sched(int cpu,
 				       struct sched_cache_group *grp)
 {
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d..ef1cd0418a18 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -1256,6 +1256,7 @@ struct rq {
 #endif
 #ifdef CONFIG_SCHED_CACHE
 	raw_spinlock_t		cpu_epoch_lock ____cacheline_aligned;
+	bool			cpu_epoch_frozen;
 	u64			cpu_runtime;
 	unsigned long		cpu_epoch;
 	unsigned long		cpu_epoch_next;
@@ -4307,6 +4308,7 @@ static inline bool sched_cache_enabled(void)
 	return static_branch_unlikely(&sched_cache_active);
 }
 
+void sched_cache_set_epoch_period(unsigned int period);
 extern void sched_cache_active_set(void);
 
 #endif
-- 
2.34.1

