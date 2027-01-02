Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798864935;
	b=anwnnWCNDkIXYGzZrD5+N1lXwXBmAilZsIK8KoRLM/o/h1pwHt5QDiOF5Hka7H+EIS0K
	 D22GmlIL0oNghPYpAomKs2uxSnb6AVODIiNjFf7y2HSZTvyfhkcjNzOEoo13WQ99uTDZc
	 AswVPGXRJnTv+gEZiRaLqyUsL9Wtk6SaAvDbHLcQq3goPKjoQraJmGym5/HaEaxH/WRKg
	 KOa7x1S7WQQlMxtCtAM0na2X3PKLZDf19m4Uh2CyWn5GtmBwjeJnl+5T6lqY31djjafob
	 aXGAdkV/WoHNjQoldqA2hqTw2tAAhPWz4z6V3Le164AErEqGiUmNllCmXtbAExmWBRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798864935;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mMzPOfMd/Mn3OB+8phso/I6Kr/po5YV70WEVxzUchV0=;
	b=5NPo+bZmmYDfqW05k0jDdSX06kg2a0wTIxdnPTcjjDFDLhvwPp/6V2j/N6Nbe+FwcIXm
	 pSAkMHMTf8/5r8wOO6cHn3CD0wVwJD9u9DrXrI1RIsxrk2oYe9u/V4RLk2W5Wbrh1WR/B
	 sLrrwALez2DVQetEzXefX6GJzKe20T1sTZFUPhdqI9iVERH4QapnslWQz8ZK/S8SitvtE
	 Tjgy3W81xseI0NUIn7t05/7dwnGU8L0FXqVzZ8OPlKERYR/cDCzT5tCahfMGyVcEeYLzU
	 OLwfCB/2MrO/rEqR4MLGG7x0X1gSpabyRcsVliaZE0BX1Oqey6BBMfSK23uBPd4heTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8FhypZK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8282B606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 04:42:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8FhypZK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798864935;
	b=oEk3+sC7wP/ZPPPkjp4dnQ835g9UUaVY/bitnr6mzDabvi0+//ECXLP/xOmOBTpbbjHk
	 lYncxmZ6c4OvmUr+f9vhGsB2A59zzWs2blywcrnj1PbN5CTJ8j8ztfxo0iHFGFyF8UnFX
	 IhNhPXQ4KVwpEe/WkpRzkVrlYSnMUqRY8WoLbKzfgWFsskXhyANFr5fTzUDbQSek04o9G
	 MEIYm9TfWCcywsRfHqO4EaAcvoVNigsB+7jA6Z0m0r4flNf7g1ywHuXu7kGDC0e9I5Dv7
	 /DQYpbQyO92jG21z5fRn94gjBizTvOT3IwzDJ4V2nV/cET9jTQsSdy2zcQ+ZeE+Wgfg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798864935;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=mMzPOfMd/Mn3OB+8phso/I6Kr/po5YV70WEVxzUchV0=;
	b=Y046EAjUhOtYBWfgPmeVl84VSxhWrO0cLznFVCcm/CaPTRTHCBKUQgaOWit1quA7Um95
	 s+oECQgfDf+D9e4TgEdznG+GbAI+j+piVL41xz62NfnWQfUDuh+Q+o2acXvLlahp9t6Do
	 LymmhPSwoqXQCqXOsxD+AOVjYy+frK85gCqwJTtke5wF6p1Q7XjXwyyHWjs/uP/HMLH/E
	 6QpdopBH4RHPauRisRQoQ/cFrqGoEphhbbfdBrEmFI4jwNC5oaP3T2iDOlO2ssy8KzOTu
	 TYfGtbhqJVYoNPjXLVC8vSNnrXxxkvGI/Je4SzoF44AIK/aJ5lSGhu6PoiM9ed2ABlg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CF7681F000C4;
	Sat,  2 Jan 2027 04:42:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798864935;
	bh=mMzPOfMd/Mn3OB+8phso/I6Kr/po5YV70WEVxzUchV0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=R8FhypZKN48nt51KzYtDWk/gfmnbxhLOjB/Rsu4JPhEhKWT/dBOUYtUQG9oNguGIn
	 SbnMkj6KK7GJ4r8JOPFuYJgyYgVGIWlBdYNki5slZ9sv3Eny+4S8OFbL97HIizLhKL
	 +SuUIHO1sk25j6a/NXegiuSmfxRuBoZkl3XEzluNIFQXNnBv26Dg/esWNMrrW0k++8
	 AgxelkRwpA1Bie2ZeHk5or/QuEjvgQXD2vbmtTylDT0jqVxN5jlhmtDB7SkGWlMKLY
	 jJMPibtji7FFXVtZIOZE2bEFiklEAdRFKW/EfVziABzmNrAIj/ZxfRlXlKF2PCa9qp
	 yWp4bQFJl67XA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5D7EA59441;
	Sat,  2 Jan 2027 04:42:14 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Fri, 01 Jan 2027 22:42:14 -0600
Subject: [PATCH v2] sched/cache: fix hardirq spinlock stampede and
 backwards epoch in task_tick_cache()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20270101-sched-cache-tick-fix-v2-1-022d08ffe272@gmail.com>
X-B4-Tracking: v=1; b=H4sIACaAOGsC/x2MQQqAMAwEv1JyNpBWpeBXxEOpqQZBpRURin83e
 BpmYLdC4SxcYDAVMt9S5NhVXGMgrmFfGGVWB0fOkyWLJa48YwwKvCRumOTBPgTq2jb1nhLo9My
 s+b8dp/f9APnJ1itmAAAA
To: peterz@infradead.org, mingo@redhat.com
Cc: yu.c.chen@intel.com, juri.lelli@redhat.com, 
 linux-kernel@vger.kernel.org, tim.c.chen@linux.intel.com, 
 vincent.guittot@linaro.org, kprateek.nayak@amd.com
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798864934; l=3914;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=uhS2khCm5s9TrIrZlaSY4Qo6qKyM9/ndiwx0KwS5bEI=;
 b=SplTYDY4IxHs5YBOz1aLrk/E1HvFb+PYTlS3MZoQkOiDM0gpEYWyeJ3iY9XFHaWQhyWzUFDem
 eSmptUhWhuoB+Mi38riu4S5fhyWg9Bdd2tnafzFfBDxMgcMouRM495l
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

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

Fixes: 28f9c0e0a0b9 ("sched/cache: Decouple sched_cache_group from mm to fix UAF")
Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
Changes since v1:
- Resend via b4 to prevent Gmail line-wrapping of diff hunk headers.
---
 include/linux/sched.h |  1 -
 kernel/sched/fair.c   | 25 +++++++++++++++----------
 2 files changed, 15 insertions(+), 11 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 7c056528e..9537eaec6 100644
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
index 580df9545..99f629ba7 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1639,7 +1639,6 @@ int mm_init_sched(struct mm_struct *mm,
 		epoch = rq->cpu_epoch;
 	}
 
-	raw_spin_lock_init(&grp->lock);
 	grp->epoch = epoch;
 	grp->cpu = -1;
 	grp->next_scan = jiffies;
@@ -1942,7 +1941,7 @@ static void task_tick_cache(struct rq *rq, struct task_struct *p)
 {
 	struct sched_cache_group *grp = rcu_dereference_all(p->sched_cache_grp);
 	struct callback_head *work = &p->cache_work;
-	unsigned long epoch;
+	unsigned long epoch, grp_epoch;
 
 	if (!sched_cache_enabled())
 		return;
@@ -1951,17 +1950,23 @@ static void task_tick_cache(struct rq *rq, struct task_struct *p)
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

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270101-sched-cache-tick-fix-5aa0433f570f

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


