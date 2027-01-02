Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798861403;
	b=zj/QdHoC9FCPLjEJbVk7LKOnra7yE9UJTIW1173tplF6Sz1ABExMyNU4yL8HKqip3f3H
	 pvnJJ1mshJlRS6H+hi92DtcUalQ1NKgZWElr1ca9HKoLyM3x/YNdq6EFDXQMSD/cbgAiM
	 nHTxwE+tJvxayLWEdQMoSzJbpdEc98r7ZAWOFfJJJHAK9RhBZORdE7sRB910IBidnVtCI
	 2Xsfo/Gm7PQiOBN3/o4HjAe+4tLo7RaH1dZqq4BmMtouzYVEsboN2JhF2g4hfDfomXsKn
	 7sZIwHvt8kcVZ2GkrF9De/FPB4tgti0rn3mXROvnX07uVgrdhnNgdAnZi7oLeIon2bQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798861403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=A1YAl3r1eB+2vEWIFAtCLmnf6vqYO+i7GMhy+rmDFbM=;
	b=DzDO0VRxbEJZpKVe4c/TRn2jKimFs5kTk8VmnHMs+6r/JlURxyXZl+ftNEcsP1NsxG9a
	 D6SPeB1da7v1zEf7NFvDf1taUJIGXmGTsUdVgMi/e22nrgp6tAOcSuwMqyWrcmhlItm+F
	 pajVj1q0sTKvnASxiisYn7eO3OHmq33KAY/6geluuevx8bTzxPsCKkG6WDQXAahGXDM1g
	 NEzIrJfH67ZiZAeVzi1iNZ7lQOWwX21BzkuqEzkgDOWVmIPnSVk35n7o+lw+C/htWvstg
	 u54cM6oymrnx1OcxDA8T6TwkwHMSjL08cn0PR9nSTSQa1JcBcG3h6+xrNKj080oc6uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTf2k8YQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474AE606A684
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 03:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474AE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTf2k8YQ
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7dd7e1487c8so2609876137.1
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 19:43:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798861402; cv=none;
        d=google.com; s=arc-20260327;
        b=oMAITZOukaaSbkypjjPfMtzkOGe1aTzGVdSccG+M9njG0SqTq6Lo1P52f7gzcu1x4w
         9HU1Fp/3d6x6+xVW3K2g9AQpwgF+gvjMA/qdSCwmBBQJx9+1PI4qn8RCEW9QRf5csYJn
         dOcsKkLZ2H5MnbIsLaZJAvYN5VYjO8V+0Fl1Es0OU7tbVBZzL8yFfmc942mFHoVT8T67
         URlnqwvBnEN4KSjPdTzbTN9DW2Gno9IN5ttD4JTLLb1UdQ/LX7WvE/odPmM+lznHOiJX
         eujbQy7/qKFUTbHXQBkCwwO0Dvz1wsfbMYMdOubUDo04IuiLyJVs8Safqvyy/MJrZYYG
         qrXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=A1YAl3r1eB+2vEWIFAtCLmnf6vqYO+i7GMhy+rmDFbM=;
        fh=S/kFDIqqAhvb4DaYPCm1QFT0+L996wmFtM2s8Ua2+Q4=;
        b=POUdR5viN6rTCQAatJsJp0DA6GifpZLRiHbu8pXUYGHm2PMbreoeXm7BI2FhMDBEaQ
         kPpja/1PmfzGFzJTD8tdrSXQtokt0V8tJob09x0KcvfvvfWf9AbmUZsaoGgjtCBWoHbc
         dST5XcoX6/vCCjXoAVVDng/MhT1imbYLEpiSrtJSHw40Cusj28XbyKC1KmG4bMds6fmo
         MsgC4XR0JB9eKQuO7VPA3THOW/l1wrxdIeF/YLZ2qc/6X9caM51pc8D5azzfEYIPgcFQ
         UXtv2fzikvUvGZj/MD6Bgr5mR6fOtGFGs6SEuQpG73ZjpMeCOKjDL9aAH7q9mFPC4k9Z
         XwqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798861402; x=1799466202; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1YAl3r1eB+2vEWIFAtCLmnf6vqYO+i7GMhy+rmDFbM=;
        b=lTf2k8YQ0iEJzeOcd7g8WkI8cWBPFbJlD7VvU7Zhol25cC7TiTl/nmZJLneA47INXR
         oWEYjk2t5UB8Y68F93NVUqasmS08oz/D61uGCAVLUsx/6lk5rBoK4PSA1kl+MYjT/dIb
         XhO9FAg9pxzoc/OMad/d8SVof2McnUnzt9ryMApJePrT8xkpVW4+Gkw+3mDfU+YAii2Q
         SlR9eWSOgq05pYT4qcUwLT0onW1WfWM8dKFB2X8k/PGzUXC83p+lj67tqrRa/cSeZ2X3
         DpZ+exdzJ4Og4s2wodqEjs3/HPk3yFn5xklgMXv79ADv5YmxYdl++RE9uhDbQNYlOBPX
         DlIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798861402; x=1799466202;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=A1YAl3r1eB+2vEWIFAtCLmnf6vqYO+i7GMhy+rmDFbM=;
        b=EAvWJMAUqEY3bIuUlildcsjBJ3eIlLlBInrNgfhlEq+LaeFLC7em2ctwb/yPSIBg1Z
         HY/rx0gOhfwMJh1lviCjKndaGG3L7THY86mp6e2n7iCtni3leF0pkd1jxYgGoROqvss0
         Bt7WfzVUKr8CmRnt4XSwWLs5YFAWP5V+kroxVRvLZFM3PIqC6JYk654rgW7QBaty+2wh
         eFkHUZXtt4MU+1CsuFG3R6oVUJCMzDlCIxYuk/SVSIX7qTEHJC1GlubPMyis17oL25Vd
         +W9w2y1GOoUIbJ6YCueBujIgH1rE+tpQawN3fchLJj6Pxvglb84x7F3LjPLDVfWddexa
         OvfQ==
X-Forwarded-Encrypted: i=1; AL+hErEy1TTROYByZWypg9lMF5Gwt2WesdPk+eXvoYRk11JH4FeQY1SZU+QQvInCB96L0CKB4WVasNvW6F4O9Rk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkIGJZxEA7lecfC6mdq/n5/uGISfEEyx2CORD/YRov7sQW2zLS
	UtTOQnqNNxK5ZVD/1UppOCYck+tTaeslTlY5Z8zE2FEAjDWMWNPutyGSEsfXFbAWQkQjDas5w07
	6oRpGekKw8shEKah4nxMH2Z15nV0SwiI=
X-Gm-Gg: AZFdTZcwSk7bNGIKTzB/Wkh0dGISimMOgh3sJmva+MK3U9Qy4wadhkKwwNnpQ4MiYJs
	1gJdpR7M9TgOXHV1UOsCKY+63WWRkBD0udQzzm4JzTIf18CEgOcknXNNi6a7DZ5S7te3srRRhZ1
	WJK8zh5cjoWXe7pI9p2eHmEDZEXtYS8uNC0VB+iuq4rJhauX1R/y2MSSNZtiCj/xXTtmfG7kno3
	MWQQHDlU56+avBV6WlHyc0IrTPJYOTxlOi5u/s1yNdi2lchlWzeHTNLHje1r3MWjg5AkpkhjYJ9
	97H8k5yxph7OGtL68sTLir8+jcVNQSK7zSJiKXGlxMkXPG8FPNnij133t2kieq7aqAaNbrFhYGY
	/X5k5mn3VkM3+juGD2uIbKd2R6gNRb49p3HDAxLnhRkxNSzoNe+On9lQlGg==
X-Received: by 2002:a05:6102:5801:b0:7db:30d6:defc with SMTP id
 ada2fe7eead31-7ddc0066d14mr9958580137.31.1798861402164; Fri, 01 Jan 2027
 19:43:22 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 1 Jan 2027 19:43:21 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lorem CDMX <ftruncev@gmail.com>
Date: Fri, 1 Jan 2027 19:43:21 -0800
X-Gm-Features: Aa3M54rx4BPe7356pt2wUY0Hu0KxwjV32D1QAvIY9YVvAidV-c2wFdKlP_ftghs
Message-ID: <CAMNKhA5HLJoSUbN1L6a_4=FQqidmDZx0_Xsc6VTGrGXByECHNQ@mail.gmail.com>
Subject: [PATCH] sched/cache: fix hardirq spinlock stampede and backwards
 epoch in task_tick_cache()
To: peterz@infradead.org, mingo@redhat.com
Cc: tim.c.chen@linux.intel.com, yu.c.chen@intel.com, 
	vincent.guittot@linaro.org, juri.lelli@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Fedor Truntsev <ftruncev@gmail.com>

In task_tick_cache(), the lockless epoch check:

    if (time_after_eq(grp->epoch, epoch))
        return;

is followed by acquiring raw_spin_lock(&grp->lock) in hardirq context
without re-checking time_after_eq(grp->epoch, epoch) inside the lock.
Because p->cache_work is per-task, when an N-thread process crosses an
epoch boundary across multiple CPUs simultaneously:

1. All N CPUs fail the lockless check, serialize on grp->lock in hardirq
   scheduler_tick(), and all N queue task_work_add(TWA_RESUME) only for
   N-1 threads to lose the try_cmpxchg(&grp->next_scan) race in
   task_cache_work().
2. A delayed CPU carrying an older rq->cpu_epoch that enters the lock
   after another CPU already advanced grp->epoch overwrites grp->epoch
   backwards, contradicting the "avoid moving backwards" invariant.

Because grp->lock has no other users in the kernel, remove it and claim
the epoch update locklessly with a monotonic try_cmpxchg(&grp->epoch,
...) loop after checking work->next == work and !(p->flags & PF_EXITING)
so a task that cannot queue cache_work never consumes the epoch for its
siblings.

Compiled with W=1 (0 warnings) and boot-tested on Linux 7.4.0 x86_64 KVM
with CONFIG_SCHED_CACHE=y and CONFIG_PROVE_LOCKING=y (0 warnings).

Fixes: 28f9c0e0a0b9 ("sched/cache: Decouple sched_cache_group from mm
to fix UAF")
Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 include/linux/sched.h |  1 -
 kernel/sched/fair.c   | 25 +++++++++++++++----------
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 7c05652..9537eae 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2398,7 +2398,6 @@ struct sched_cache_time {

 struct sched_cache_group {
 	struct sched_cache_time __percpu *pcpu_sched;
-	raw_spinlock_t lock;
 	unsigned long epoch;
 	u64 nr_running_avg;
 	unsigned long next_scan;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 580df95..99f629b 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1639,7 +1639,6 @@ int mm_init_sched(struct mm_struct *mm,
 		epoch = rq->cpu_epoch;
 	}

-	raw_spin_lock_init(&grp->lock);
 	grp->epoch = epoch;
 	grp->cpu = -1;
 	grp->next_scan = jiffies;
@@ -1942,7 +1941,7 @@ static void task_tick_cache(struct rq *rq,
struct task_struct *p)
 {
 	struct sched_cache_group *grp = rcu_dereference_all(p->sched_cache_grp);
 	struct callback_head *work = &p->cache_work;
-	unsigned long epoch;
+	unsigned long epoch, grp_epoch;

 	if (!sched_cache_enabled())
 		return;
@@ -1951,17 +1950,23 @@ static void task_tick_cache(struct rq *rq,
struct task_struct *p)
 	    !grp->pcpu_sched)
 		return;

-	epoch = rq->cpu_epoch;
-	/* avoid moving backwards */
-	if (time_after_eq(grp->epoch, epoch))
+	/*
+	 * Check work availability before advancing grp->epoch so a thread with
+	 * pending cache_work (or exiting) cannot consume the epoch and starve
+	 * siblings from scheduling task_cache_work().
+	 */
+	if (work->next != work || (p->flags & PF_EXITING))
 		return;

-	guard(raw_spinlock)(&grp->lock);
+	epoch = READ_ONCE(rq->cpu_epoch);
+	grp_epoch = READ_ONCE(grp->epoch);
+	do {
+		/* Avoid moving backwards and allow only one thread per epoch. */
+		if (time_after_eq(grp_epoch, epoch))
+			return;
+	} while (!try_cmpxchg(&grp->epoch, &grp_epoch, epoch));

-	if (work->next == work) {
-		task_work_add(p, work, TWA_RESUME);
-		WRITE_ONCE(grp->epoch, epoch);
-	}
+	task_work_add(p, work, TWA_RESUME);
 }

 static inline void update_avg_scale(u64 *avg, u64 sample)
-- 
2.54.0 (Apple Git-157)
