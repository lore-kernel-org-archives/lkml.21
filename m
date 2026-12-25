Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.93.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189676;
	b=CtoAJaHqPUZXg6mI/ED73tQlvz4sZCu3pSW0tk0nA70KgwFd5vre/puoS3armziTmVJE
	 B4zYPcLOn5pBhRFHA7oY72evkJ5/ledi7iDXDrAh/bbKDVBfwWJ54bkzmlVwNU2XBAgW2
	 LiKznCe+K9vlcV0u9NgzxpVnCcxvqdoyIP84mpAmU7SzLbKvMdJ9eatcRvFSS0RuWvVrf
	 aGZXozuPkr1SYCt01fhfNjfSdgwflyiVdcS0jcmw50Rvrl3n6bUIaswh/Cp+VWH9Slii1
	 SAO3au0IXn5zDzAJN7Gd5ucw7TuFoltUxqiClGvc8sOTS/po2JWdiCIP7j9BKQH+VAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189676;
	h=DMARC-Filter:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=WWEDku2gnNHz9pQDStNkS82EIVQHyVg7ipItgJFrE94=;
	b=bYKft6nimYc4IpvO8GgDot3RESNI3sXk9aAZfsDgQLdX9ihyxtGz4KjOhliXBr1ZViDk
	 4DlJ7q44dLQ4weqR24hOV6fojm0zjloNhG6/qv9bIHhykPhT0KaP5ini0JnO7lN8hORPz
	 oh+g1YSyS3ojL9F7I5bGBHhSuWL7FGORV3AUJ22Q+cl8Pe735+5qLg819kHcUlCMqGq1T
	 /qiFiq2aztJXUrgJIEOymQTjWwYJHbhc6/Lcz5hxff8zxbAkCMSp9ZIzieFFSBWZJxUx9
	 jvc5pFcjNF92JaEpfe+n4bPCOLBjuewuxhQjIzsMOvxQArhKQVZfDL8qDN39OiC1fOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.93.99
Received: from dggmsgout11.his.huawei.com (dggmsgout11.his.huawei.com [124.71.93.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61CA5606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61CA5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.198])
	by dggmsgout11.his.huawei.com (SkyGuard) with ESMTP id 4jwfxR2qBNz1c136
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:06:51 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id 614AB40574
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:07:50 +0800 (CST)
Received: from huawei.com (unknown [10.67.174.193])
	by APP1 (Coremail) with UTF8SMTPA id cCh0CgDXwJdZMi5r61zNCQ--.23321S2;
	Fri, 25 Dec 2026 17:07:50 +0800 (CST)
From: Luo Gengkun <luogengkun@huaweicloud.com>
To: yu.c.chen@intel.com,
	hang.zhengyang1010@gmail.com
Cc: bsegall@google.com,
	dietmar.eggemann@arm.com,
	jemmywong512@gmail.com,
	jhladky@redhat.com,
	juri.lelli@redhat.com,
	kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org,
	mgorman@suse.de,
	mingo@redhat.com,
	pauld@redhat.com,
	peterz@infradead.org,
	rostedt@goodmis.org,
	tim.c.chen@linux.intel.com,
	vincent.guittot@linaro.org,
	vschneid@redhat.com,
	luogengkun@huaweicloud.com
Subject: [PATCH] sched/cache: Round nr_running_avg away from zero
Date: Fri, 25 Dec 2026 09:39:28 +0000
Message-Id: <20261225093928.3548663-1-luogengkun@huaweicloud.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <34ee7023301c5f1afa10fa0b87b26dbe43057540.1796981894.git.yu.c.chen@intel.com>
References: <34ee7023301c5f1afa10fa0b87b26dbe43057540.1796981894.git.yu.c.chen@intel.com>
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
X-CM-TRANSID:cCh0CgDXwJdZMi5r61zNCQ--.23321S2
X-Coremail-Antispam: 1UD129KBjvJXoWxGr1UtrWfGw18Kw48Aw15twb_yoW5Jw43pa
	95KF4Utr4ktr15u3ZIva18XrW5G34fGayjgw4jkFWIvw1Yga1YvryrKa1a9F4jyws5tw43
	tF98tFZrArWFkFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9014x267AKxVW5JVWrJwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j
	6r4UJwA2z4x0Y4vEx4A2jsIE14v26rxl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oV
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

update_avg_scale() tracks nr_running_avg as an integer, and
div64_s64(nr_running - nr_running_avg, divisor) truncates any delta
smaller than divisor to zero. Once a thread burst pushes nr_running_avg
over the LLC limit, the average gets stuck and never decays back below
the threshold, permanently disabling cache-aware scheduling for the group.

Round the delta away from zero before dividing, the same way
perf_adjust_period() does after commit 62c0b1061593 ("perf/core: Fix small
negative period being ignored"). A nonzero delta now always moves the
average by at least one, so the average properly decays when the group
shrinks and converges exactly to a steady sample.

For example, assuming an LLC of 16 logical CPUs (SMT2) and a divisor of
4, nr_running_avg behaves as follows:

1. Steady load (sample = 10):
   epoch:   1  2  3  4  5  6  7  8  9 10
   before:  2  4  5  6  7  7  7  7  7  7  (stuck at 7)
   after:   3  5  7  8  9 10 10 10 10 10  (converges to 10)

2. Load drops from 10 to 4 at epoch 11 (LLC threshold = 6):
   epoch:  11 12 13 14 15 16 17 18 19 20
   before:  7  7  7  7  7  7  7  7  7  7  (never recovers)
   after:   8  7  6  5  4  4  4  4  4  4  (recovers, settles at 4)

Fixes: deee5e27d5b6 ("sched/cache: Disable cache aware scheduling for processes with high thread counts")
Signed-off-by: Luo Gengkun <luogengkun@huaweicloud.com>
---
Hi ChenYu, Zhengyang,

While reviewing this patch, I noticed a remaining edge case with
nr_running_avg. Even after updating it before exceed_llc_nr(), integer
truncation in update_avg_scale() can still cause nr_running_avg to get
stuck above the LLC threshold once a thread burst happens, preventing
cache-aware scheduling from ever recovering when the load drops.

Here is a follow-up fix on top of this series to round the delta away
from zero before dividing. Any feedback is appreciated!

Thanks,
Gengkun
---
 kernel/sched/fair.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 44dbc3a02668..cb751f707cb7 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1984,6 +1984,18 @@ static inline void update_avg_scale(u64 *avg, u64 sample)
 	 * factor of EWMA in update_avg().
 	 */
 	divisor = clamp_t(u32, (factor >> 2), 2, 8);
+
+	/*
+	 * Round away from zero, like perf_adjust_period(). Otherwise,
+	 * small deltas get truncated to zero, leaving the average stuck
+	 * above the LLC limit when load drops or unable to reach a steady
+	 * sample.
+	 */
+	if (diff >= 0)
+		diff += divisor - 1;
+	else
+		diff -= divisor - 1;
+
 	*avg += div64_s64(diff, divisor);
 }
 
-- 
2.34.1

