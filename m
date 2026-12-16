Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429491;
	b=yAyxCV4Q7nF/TcuIx/EYkJFYP8pG8okZaZ6IWbhkdmut6Hk9a+rGk2rTH08HD9Vhnu/u
	 nplkA59/ZKij0O98I8TiShlmr/ndxvUqok6nr4wFIJPW9eWTVbqbl/K3MPcrZURjwX9UD
	 TcLE48pSIa48xajltykY68EasO3gfSnC68FNhI+pjQEIBgl15tIyE71LDWHD4nr9muYpV
	 t4X7OJLo6TxthaxjcZshZIZs5mfQZBRZZQqArT2CyMu5/w43EDabMGxAVDIIPrfFYPJH+
	 7+cr/LcdZkdw6T3FkH/Fvq6pcIMRepvTU7gI+evO5dA9b3h+ChT3FqRVYG+hLfXT1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=hoAkbIqTQmin9l0naARlW56aGnw6opwU8mAyPy5AgTE=;
	b=0V5or86lP0vPWDh0LUkvOt/P18yXe0tCIjhItXZ1Q48wLriRw4brPCJPuA1qILQG2WXg
	 ev631phGC3Lq8AlwohgESL/kia4WiGRtSG68ScglzD1O9dMGgkYBCEpIYwDt9katqzhdP
	 tM48m3eQ7yTi4sgZVmlx164efHOlCoLMX0bMAkw3GGUA8kiEyeB70KE4ZGRxbtIAcE4Qg
	 +T796+ZRDEuNM8PbQGLvBYEH9o5iIlDQV9P4nn1892FivgeoMRI1Eivewp629gPdIUICj
	 F1S7foKOfKTdnqgvdM2p45A+2PsZ7FPvJgO6X5BQdxUk7d7MCm7M+RktgB0r4G8alDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uzkcgi7c;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FF6606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FF6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uzkcgi7c
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so18990355e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797429489; x=1798034289; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoAkbIqTQmin9l0naARlW56aGnw6opwU8mAyPy5AgTE=;
        b=uzkcgi7c5TKkqS+5iB79EvoOiEpkY54EvLQpdeTbo8308LgMvFeLQoF3aD8DYNkWpf
         SVwRL0ufRRJZujmEIwONyvJ2JShxdAGRjeE9BVvRrMa0/zgzdofMQ48i58O2KeUw3cpl
         /ienX7Yr5BgO71+v9aHSdj0A7X1/lK93G3kH2SyczdVw0fO7rUm7C8NJsPPG1MWRjkox
         QXTy6e9osvz7qA3eurY7EdoxNYcu3QmxB8+Eid8Zp1jfHOEyXv0qb7Vf2CbROtBks/sP
         lzHw56vIkYnBsQrlal5Xguf6X9564hPzDFJ07x2KRsYDd9TDf9pr5QqcB/682UhLbQLo
         KcdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429489; x=1798034289;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hoAkbIqTQmin9l0naARlW56aGnw6opwU8mAyPy5AgTE=;
        b=ypnlJKilpeTf5xpAO24i/HtHbNbsp2Wg//h0JDA6TnEx43zOp/rjKjlit9b3Y7NRhE
         SduKLSBCNTGcCxeyw0Nd4GygsdFnokXpP88Nd/UnnVsZyoGSYtghf5ZquQAiQzABdM5h
         OxObBwV2acNKmJMSL8pPCt2frfMtX1DxCfIN4w+HduADqfAWIb9v9BWIYfximuU+CDCV
         lpq+prhZIbBFra5n3vBkahvD/o8gU09FbBGX14C9k6U0YS3bwruT0pQ3lomNT3ujse9C
         4+mMV9TV6e1lpYqxmYGtgN8/Y66Xagzq+kdcDo3Nw0z7ZmmStTvCvwnPOcEU4yV5ucio
         qSoQ==
X-Forwarded-Encrypted: i=1; AL+hErGB+1moYcno9UZAXjWXhoCLDkPh5FKrkArf2b/UvRW1IIMTVdTIkILlO6+k68VmXgOxvJ0DdT8BTvAWO1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/gAucHVD/IsgjTR5WnU3U2DA5DcNoMoBYhR50+8oheddOwGMe
	6+YnoUx1+PXcD8INcfmci16/LHa/0NfMl7X9ROYfqHcPmEDeKUJOcspDRQpEqL1tSJs=
X-Gm-Gg: AZFdTZeuR95CRyN+z9DrVOD6s779EEwTnwSkHcYVjJh4yvsLLqUeYfuT4IoIJ/ZTKSy
	/pD6xt59wDo7PN0MWRWGCnOgcnrWPw8Ro8EGsroAIYdOYCyKbMkC8BzXi3/oQH+S4hlX58R5Zt+
	FF+j6ds86pDjjfbZBCDIJDZb/+ANEKpHNFvH9GqIpbATcJI7dnDMO1SEKhJKCKAsi2GldmNfqLQ
	bzUp8/oF6SSmRjbhhyCOGPrM3oXp/+h+D1vkNQGCZ5cqpt1Mrt8HadaO7vV6S1kg/bsvLUL36IZ
	sKb0noGG5irgmf4lg1lD8aim/nwmx6HtREMWfPFGUpH8+Kad31kHoLfbBrgmiSdlRsf+RuUedFu
	ho/vyvCUNyb4kI7dAYUsD2fBKaVIhjAq5FPxq8yjegKpgVFGnm+pj8kiPyyCc5SES/1FDuZ/2dT
	NgpW5QXwx17y1Gcdcn0IVGPUWxe4WO2NTe5K6kIIZVWemJ5y/ABM4JpfH+x59dfFEYyP7Lu3OGI
	J365gmpQNxZ8HAD5FvWn89+H/lTrKq6HIeRvJoBNhOqXEEDyLA/1llQEwnSJXgCs45PCHB8dD6j
	QYj9hx2kPhLo9x1uoKcqSKKWB6XP8jUv6N8vnei03pASrCdZfB3LE44vxt7i+UgmAjejwjYO6FR
	GTN41
X-Received: by 2002:a05:600c:c09c:b0:4bb:e92c:f0ec with SMTP id 5b1f17b1804b1-4bd936b98e3mr41060355e9.19.1797429488901;
        Wed, 16 Dec 2026 05:58:08 -0800 (PST)
Received: from vingu-cube ([2a01:e0a:11f4:3020:8871:7bd:88cf:23c5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm163004565e9.8.2026.12.16.05.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:58:08 -0800 (PST)
Date: Wed, 16 Dec 2026 14:58:06 +0100
From: Vincent Guittot <vincent.guittot@linaro.org>
To: zhidao su <soolaugust@gmail.com>
Cc: Kayra Cizmeci <kayracizmeci@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>, mingo@redhat.com,
	juri.lelli@redhat.com, dietmar.eggemann@arm.com,
	rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de,
	vschneid@redhat.com, kprateek.nayak@amd.com,
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com,
	rafael@kernel.org, linux-pm@vger.kernel.org, tj@kernel.org,
	void@manifault.com, arighi@nvidia.com, changwoo@igalia.com,
	sched-ext@lists.linux.dev, qyousef@layalina.io,
	christian.loehle@arm.com, pierre.gondois@arm.com,
	sshegde@linux.ibm.com, elif.topuz@arm.com, qiliang.yuan@linux.dev
Subject: Re: [PATCH 03/20 v4] sched/eevdf: Reset lag at wakeup when prev CPU
 has been idle
Message-ID: <ayKY7iNsNdyvJZuC@vingu-cube>
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-4-vincent.guittot@linaro.org>
 <d576a9e3f2885540895860b644f88e9272921e3b.camel@linux.intel.com>
 <20261215103723.GA1925483@noisy.programming.kicks-ass.net>
 <179733908188.2077884.4981915008191500893@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
 <ayFGYs8LuRNTorAg@scheduler.schedules>
 <179734668668.2168950.11576230504418038432@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179734668668.2168950.11576230504418038432@mi-HP-ProDesk-680-G6-PCI-Microtower-PC>

Le mardi 15 déc. 2026 à 22:58:06 (+0800), zhidao su a écrit :
> > FWIW, looking at DEQUEUE_SAVE alone is not enough as Prateek said
> > earlier in one of the versions. Class changes use it too. And in that
> > case we need to really increase it.
> 
> Agreed, DEQUEUE_SAVE alone is too broad. I re-tested with the condition
> 
>   if (!rq->nr_running && (!(flags & DEQUEUE_SAVE) ||
>                           (flags & DEQUEUE_CLASS)))
> 
> on the v4 series:
> 
> - setpriority() on the only runnable task (flags=0xa, DEQUEUE_SAVE|
>   DEQUEUE_NOCLOCK): no idle_seq bump; the sleeping pr/ttyS0 task kept
>   vlag=19612 (seq=0, idle_seq=0) across its wakeups.
> - a fair->RT class change via sched_setscheduler() (flags=0x4e,
>   includes DEQUEUE_CLASS): idle_seq bumped, then sleeping tasks lost
>   their lag via reason=seq, as expected for a real class leave.
> 
> I also checked the other DEQUEUE_SAVE users: a cgroup group move
> (flags=0xe, DEQUEUE_SAVE|DEQUEUE_MOVE|DEQUEUE_NOCLOCK) did not bump
> idle_seq; affinity migration and CPU hotplug use the same initial
> DEQUEUE_SAVE, and the actual move uses DEQUEUE_NOCLOCK, where the
> migration stopper keeps rq->nr_running > 0, so no bump happened either
> way (a pre-existing limitation, not caused by this condition).
> 
> I might be missing another flag or path that should count as the fair
> queue going idle (DEQUEUE_MOVE, hotplug?), but "skip DEQUEUE_SAVE
> unless DEQUEUE_CLASS" seems to separate the two cases. Is that the
> right direction, or is there a better way to tell a transient same-task
> dequeue from a class-leave dequeue?

After some tests and more thought, I came to the below which:
- use a ENQUEUE_THROTTLE flag to skip clear_entity_loacl_lag including patch 5
- move back to cfs_rq->h_nr_queued because as Peter said, lag is about fair
  tasks competition
- used with !(flasg & DEQUEUE_SAVE) || flags & DEQUEUE_CLASS to not increase
  idle_seq during sched_change except when switching to another class

lag of throttled task are somewhat maintained. I say somewhat because the last
task to be throttled will have a null lag when it is also the last enqueued
task and lag of others throttled task are not forzen but computed when 
dequeued. This mainly means that the 1st task to be dequeued has its *real* lag
whereas others' lag are computed without the already dequeued tasks

---
 include/linux/sched.h |  1 +
 kernel/sched/fair.c   | 41 +++++++++++++++++++++++++++++++++++++----
 kernel/sched/sched.h  |  2 ++
 3 files changed, 40 insertions(+), 4 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 4b592b2ad58e..db6ba89e4de8 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -593,6 +593,7 @@ struct sched_entity {
 	u64				vruntime;
 	/* Approximated virtual lag: */
 	s64				vlag;
+	u32				vlag_seq;
 	/* 'Protected' deadline, to give out minimum quantums: */
 	u64				vprot;
 	u64				slice;
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 77f0e1ba141b..af10e4d1ba13 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -909,10 +909,36 @@ bool update_entity_lag(struct cfs_rq *cfs_rq, struct sched_entity *se)
 			vlag = min(vlag, 0);
 	}
 	se->vlag = vlag;
+	se->vlag_seq = cfs_rq->idle_seq;
 
 	return avruntime - vlag != se->vruntime;
 }
 
+static __always_inline
+void clear_entity_local_lag(struct cfs_rq *cfs_rq, struct task_struct *p, int flags)
+{
+	struct sched_entity *se = &p->se;
+
+	WARN_ON_ONCE(se->on_rq);
+
+	if (unlikely(se->vlag == 0))
+		return;
+
+	/* Lag of throttled task is kept over throttling */
+	if (flags & ENQUEUE_THROTTLE)
+		return;
+
+	/* Lag of migrating task is handled during migration */
+	if (flags & ENQUEUE_MIGRATED)
+		return;
+
+	/* CPU has been idle in between so the lag has been removed */
+	if (se->vlag_seq != cfs_rq->idle_seq) {
+		se->vlag = 0;
+		return;
+	}
+}
+
 /*
  * Entity is eligible once it received less service than it ought to have,
  * eg. lag >= 0.
@@ -7148,7 +7174,7 @@ static int tg_unthrottle_up(struct task_group *tg, void *data)
 
 		list_del_init(&p->throttle_node);
 		p->throttled = false;
-		enqueue_task_fair(rq, p, ENQUEUE_WAKEUP);
+		enqueue_task_fair(rq, p, ENQUEUE_WAKEUP | ENQUEUE_THROTTLE);
 	}
 
 	list_splice(&throttled_tasks, &cfs_rq->throttled_limbo_list);
@@ -8228,7 +8254,7 @@ static void
 enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 {
 	int rq_h_nr_queued = rq->cfs.h_nr_queued;
-	int task_new = !(flags & ENQUEUE_WAKEUP);
+	int task_wake = flags & ENQUEUE_WAKEUP;
 	struct sched_entity *se = &p->se;
 	struct cfs_rq *cfs_rq = &rq->cfs;
 	unsigned long weight;
@@ -8258,7 +8284,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	}
 
 	/* Wakeup of delayed tasks must be handled above. */
-	WARN_ON_ONCE(!task_new && se->sched_delayed);
+	WARN_ON_ONCE(task_wake && se->sched_delayed);
 
 	/*
 	 * If in_iowait is set, the code below may not trigger any cpufreq
@@ -8268,6 +8294,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	if (p->in_iowait)
 		cpufreq_update_util(rq, SCHED_CPUFREQ_IOWAIT);
 
+	if (task_wake)
+		clear_entity_local_lag(cfs_rq, p, flags);
+
 	curr = (cfs_rq->curr == se);
 	/*
 	 * This can actually happen with CFS_BANDWIDTH, a task can be throttled
@@ -8306,7 +8335,7 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	 * into account, but that is not straightforward to implement,
 	 * and the following generally works well enough in practice.
 	 */
-	if (!task_new)
+	if (task_wake)
 		check_update_overutilized_status(rq);
 
 	assert_list_leaf_cfs_rq(rq);
@@ -8412,6 +8441,10 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 
 	sub_nr_running(rq, 1);
 
+	if (!cfs_rq->h_nr_queued &&
+	    (!(flags & DEQUEUE_SAVE) || flags & DEQUEUE_CLASS))
+		WRITE_ONCE(cfs_rq->idle_seq, cfs_rq->idle_seq + 1);
+
 	/* balance early to pull high priority tasks */
 	if (unlikely(!was_sched_idle && sched_idle_rq(rq)))
 		rq->next_balance = jiffies;
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index c6337416d03d..c96e81f0830e 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -696,6 +696,7 @@ struct cfs_rq {
 	u64			sum_weight;
 	u64			zero_vruntime;
 	unsigned int		sum_shift;
+	u32			idle_seq;
 
 #ifdef CONFIG_SCHED_CORE
 	unsigned int		forceidle_seq;
@@ -2710,6 +2711,7 @@ extern const u32		sched_prio_to_wmult[40];
 #define ENQUEUE_INITIAL		0x00080000
 #define ENQUEUE_RQ_SELECTED	0x00100000
 #define ENQUEUE_QUEUED		0x00200000
+#define ENQUEUE_THROTTLE	0x00400000
 
 #define RETRY_TASK		((void *)-1UL)
 
-- 
2.53.0


