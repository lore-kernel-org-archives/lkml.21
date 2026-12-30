Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622532;
	b=nD7t9Ccqqs2BFgILqLlGX8TZr3zD11Ufs04X5Jxh6HUcGFoaAIlPzaXtZk2iYCpIwFOS
	 CYNKwC0FJa5uk7AX9L/hj6MA2mnn1BZHh1up7sFH3ch/ja3x8BsIw3mB3srMbWYglk7NM
	 zA8u2comg8VjrNzHuPsJW8SFa1eXzcgrBhlRfhvEFQGFooir1BPm6l3PRk3aZjO0cXBjw
	 JsSWKR2TKufDyyv1lVkotZBkZaZt81jB/nG2SlID0S+k5tDWaKDjeL50AtfqrrT4RzSPd
	 YmWm1OeQRc8p3SAuFQxhA3Xt0uq84uSbwUNGJLwiZq6dS2NobPQT65C8azJHpV9eK2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622532;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BLJIi1nm7G4nWMxT4ujo7hJDc883apNrT/hxQrnOxr4=;
	b=jS4WWaIOOLvPeFVmt9098dUg+KO6N/PgySiSg9sCCHtPGsbqnD6wyxXZL8mKjQkvpQ2A
	 mpjkYy//jTm+Z2xhQDNap78Ry17EqEPVRdVQ/tbyFUF/rpAIA3LTofSmLHu65OSK9RceM
	 sSBtcHoRVhv/Q2vEdIZE9T/ACyiRwGYQ6vMqVadODCfJkdWqg9JPSt/G5upVAEx64OnsK
	 M5x3odoEvRBhBcF4L9WE+uW6mDR53t9f2b+6nsxsuuuEESM6vq2KGwYD7Kd4YvGqLVBvp
	 7lZ94qJ8o6jQTBmywfVAXbUcpcVVbE3bx4IuuDjr9YSArj2I+GbVvSgkbC4ytXBfS+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57050606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57050606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jzl2W5j47z1rrjL
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:21:55 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 5371C4083D
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:22:01 +0800 (CST)
Received: from huawei.com (unknown [10.67.174.193])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgDHsJclzTRr05JkDA--.33838S2;
	Wed, 30 Dec 2026 17:22:01 +0800 (CST)
From: Luo Gengkun <luogengkun@huaweicloud.com>
To: yu.c.chen@intel.com,
	jhladky@redhat.com
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	hang.zhengyang1010@gmail.com,
	jemmywong512@gmail.com,
	juri.lelli@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	luogengkun@huaweicloud.com,
	mgorman@suse.de,
	mingo@redhat.com,
	pauld@redhat.com,
	peterz@infradead.org,
	rostedt@goodmis.org,
	tim.c.chen@linux.intel.com,
	vincent.guittot@linaro.org,
	vschneid@redhat.com
Subject: [PATCH v2] sched/cache: Fix nr_running_avg getting stuck on small changes
Date: Wed, 30 Dec 2026 09:52:51 +0000
Message-Id: <20261230095251.3770870-1-luogengkun@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ay5Sfn2TSwKYm5dB@chenyu-dev>
References: <ay5Sfn2TSwKYm5dB@chenyu-dev>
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
X-CM-TRANSID:cCh0CgDHsJclzTRr05JkDA--.33838S2
X-Coremail-Antispam: 1UD129KBjvJXoWxKw1kuF43ZrWxWF1fXr1UJrb_yoWxZry8pr
	WagF13tF4vvrn2ga4qyw1UXr15G3W3GryUtw17KF4F93s09w1Yyry8Kr4FvFWUA398Aaya
	yFZ8Kr17CryUKF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9014x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4U
	JVW0owA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
	Cq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0
	I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r
	4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIFxwACI402YVCY1x02628v
	n2kIc2xKxwCY1x0262kKe7AKxVW8ZVWrXwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_GFv_WrylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1x
	MIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIda
	VFxhVjvjDU0xZFpf9x0pRHUDLUUUUU=
X-CM-SenderInfo: 5oxrwvpqjn3046kxt4xhlfz01xgou0bp/

When updating nr_running_avg, the current code truncates
(sample - avg) / divisor toward zero.
If the magnitude of the difference is less than the divisor, the
update is zero. As a result, nr_running_avg may never converge to
a steady sample and can stay above the LLC limit after a load drop.

Rounding the integer update away from zero would restore convergence.
However, even small deltas could then make nr_running_avg oscillate
across the LLC limit and incorrectly allow cache-aware scheduling.

To fix both problems, keep nr_running_avg in fixed point using
SCHED_FIXEDPOINT_SHIFT. Initialize the average with the first
nonzero sample. Round the update away from zero and round the
average to the nearest integer only when checking the LLC limit.

In addition, LLCs on asymmetric systems can have different numbers
of CPUs. Fix the divisor at 4, the value used for a 16-CPU LLC(SMT2), so
the sample weight does not depend on which CPU scans the group.

Both examples start with nr_running_avg = 0 and use the default
llc_aggr_tolerance of 1.

"before" shows nr_running_avg with the original integer update.
"after (Q10)" shows nr_running_avg in fixed point (scaled by 1024).
"after (count)" shows the rounded thread count used in the LLC check.

1. Two busy sem workers (8 CPUs per LLC, SMT4)

For comparison, "round-away" uses the original divisor of 2 and
rounds the integer update away from zero.

epoch            1     2     3     4     5     6     7     8     9    10
sample           2     1     2     1     2     2     1     2     1     2
before           1     1     1     1     1     1     1     1     1     1
round-away       1     1     2     1     2     2     1     2     1     2
after (Q10)   2048  1792  1856  1648  1748  1823  1623  1730  1553  1677
after (count)    2     2     2     2     2     2     2     2     2     2

At epochs 4, 7 and 9, missing one worker lets the group pass the
LLC check with integer round-away. With fixed point, the rounded
count stays at 2.

10,000-epoch simulation on a 2-thread workload (sample=1 on miss, 2 otherwise):

  miss rate   integer round-away   fixed-point (count == 1)
  ---------   ------------------   ------------------------
      4%              4.00%              1 / 10000 (0.01%)
      8%              8.00%             18 / 10000 (0.18%)
     13%             13.00%             85 / 10000 (0.85%)

2. Load drops from 10 to 4 at epoch 11 (16 CPUs per LLC, SMT2)

epoch            1     2     3     4     5     6     7     8     9    10
sample          10    10    10    10    10    10    10    10    10    10
before           2     4     5     6     7     7     7     7     7     7
after (Q10)  10240 10240 10240 10240 10240 10240 10240 10240 10240 10240
after (count)   10    10    10    10    10    10    10    10    10    10

epoch           11    12    13    14    15    16    17    18    19    20
sample           4     4     4     4     4     4     4     4     4     4
before           7     7     7     7     7     7     7     7     7     7
after (Q10)   8704  7552  6688  6040  5554  5189  4915  4710  4556  4441
after (count)    9     7     7     6     5     5     5     5     4     4

Fixes: deee5e27d5b6 ("sched/cache: Disable cache aware scheduling for processes with high thread counts")
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
---
Changes in v2:
- Store nr_running_avg in fixed point (SCHED_FIXEDPOINT_SHIFT) and round
  to the nearest integer only in exceed_llc_nr(), avoiding integer
  round-away oscillations on transient sample dips (such as a sibling
  thread briefly blocked on sem_wait) as pointed out by Chen Yu.
- Initialize nr_running_avg directly with the first nonzero sample
  instead of ramping up from 0.
- Rename update_avg_scale() to update_nr_running_avg() and fix the
  divisor at 4 so the EWMA weight does not vary across asymmetric LLCs.
- Use READ_ONCE()/WRITE_ONCE() when updating nr_running_avg to pair with
  lockless readers in exceed_llc_nr().

10,000-epoch simulation on a 2-thread workload (sample=1 on miss, 2 otherwise):

  miss rate   integer round-away   fixed-point (count == 1)
  ---------   ------------------   ------------------------
      5%              5.00%                2 / 10000 ( 0.02%)
     10%             10.00%               43 / 10000 ( 0.43%)
     20%             20.00%              380 / 10000 ( 3.80%)
     30%             30.00%             1273 / 10000 (12.73%)
     40%             40.00%             2842 / 10000 (28.42%)
     50%             50.00%             5026 / 10000 (50.26%)

Fixed point suppresses false drops at low miss rates (e.g., 4-13% in the
sem workload), while higher miss rates still degrade toward the sample
rate. I am exploring follow-up improvements to better handle high-miss
workloads.

Link to v1: https://lore.kernel.org/all/20261225093928.3548663-1-luogengkun@huaweicloud.com/
---
 include/linux/sched.h |  2 +-
 kernel/sched/fair.c   | 37 ++++++++++++++++++++++---------------
 2 files changed, 23 insertions(+), 16 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 1c31e31ec8c3..6ad93ad1e64f 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2398,7 +2398,7 @@ struct sched_cache_group {
 	struct sched_cache_time __percpu *pcpu_sched;
 	raw_spinlock_t lock;
 	unsigned long epoch;
-	u64 nr_running_avg;
+	u64 nr_running_avg;	/* Scaled by SCHED_FIXEDPOINT_SCALE */
 	unsigned long next_scan;
 	unsigned long footprint;
 	int cpu;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 44dbc3a02668..4271ee4d143c 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1504,7 +1504,9 @@ static bool exceed_llc_nr(struct sched_cache_group *grp, int cpu)
 	if (scale == INT_MAX)
 		return false;
 
-	return !fits_llc_nr(READ_ONCE(grp->nr_running_avg) * cpu_smt_num_threads,
+	return !fits_llc_nr(cpu_smt_num_threads *
+			    DIV_ROUND_CLOSEST_ULL(READ_ONCE(grp->nr_running_avg),
+						  SCHED_FIXEDPOINT_SCALE),
 			    scale * per_cpu(sd_llc_size, cpu));
 }
 
@@ -1969,22 +1971,27 @@ static void task_tick_cache(struct rq *rq, struct task_struct *p)
 	}
 }
 
-static inline void update_avg_scale(u64 *avg, u64 sample)
+static inline void update_nr_running_avg(u64 *avg, u64 sample)
 {
-	int factor = per_cpu(sd_llc_size, raw_smp_processor_id());
-	s64 diff = sample - *avg;
-	u32 divisor;
-
 	/*
-	 * Scale the divisor based on the number of CPUs contained
-	 * in the LLC. This scaling ensures smaller LLC domains use
-	 * a smaller divisor to achieve more precise sensitivity to
-	 * changes in nr_running, while larger LLC domains are capped
-	 * at a maximum divisor of 8 which is the default smoothing
-	 * factor of EWMA in update_avg().
+	 * On asymmetric systems, LLCs may have different numbers of CPUs.
+	 * Use a base weight of 1/4 regardless of which CPU scans the group.
 	 */
-	divisor = clamp_t(u32, (factor >> 2), 2, 8);
-	*avg += div64_s64(diff, divisor);
+	u32 divisor = 4;
+	u64 val = READ_ONCE(*avg);
+
+	sample <<= SCHED_FIXEDPOINT_SHIFT;
+	if (sample == val)
+		return;
+
+	if (!val)
+		val = sample;
+	else if (sample > val)
+		val += DIV_ROUND_UP_ULL(sample - val, divisor);
+	else
+		val -= DIV_ROUND_UP_ULL(val - sample, divisor);
+
+	WRITE_ONCE(*avg, val);
 }
 
 static void task_cache_work(struct callback_head *work)
@@ -2105,7 +2112,7 @@ static void task_cache_work(struct callback_head *work)
 	}
 
 	/* Update nr_running_avg before exceed_llc_nr() uses it */
-	update_avg_scale(&grp->nr_running_avg, nr_running);
+	update_nr_running_avg(&grp->nr_running_avg, nr_running);
 	if (exceed_llc_nr(grp, curr_cpu)) {
 		if (READ_ONCE(grp->cpu) != -1)
 			WRITE_ONCE(grp->cpu, -1);
-- 
2.34.1

