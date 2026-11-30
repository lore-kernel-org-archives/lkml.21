Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046634;
	b=3aYj9JuJqjqViS1eP3Le/QWczIrQTK2HSYk7B7ztd8mVu3pgq4xsiSTJxEIfFcopuknu
	 N8xkvX0orasaaaQPejPSqAjP93r5+/R4mvuyQC/L/zaNOoF8Vt92hPr/YdUBEyD9PzYFD
	 wOBsSe28WeS0fryjZ9FD2wpbu8yiDATb8nmyrwb+GOIZF4k5Kx5umEuliv4ODgYGnDqB3
	 pdFjxffucd/nql9moEKPV86nEj5+EfIKBpyFxNbGBffMoYp3eY2JFAtX0TEPeVDNHoWSl
	 etqpK5ldsljQagRnl5y0fNaqdwu6mq/UM24wKNWcaQv28sfVcfTQ7wRXa1anz/n0SEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66svkp/txOZfUvu2T2w/GOn2rQbyTUzqzERQdBSAlOE=;
	b=kU1t2PUf3iI0A/5ZbtkEyEi5AieRTY3YruVJquQvtXxlPlr2IJNwzahxjEeeMQ95Xe0i
	 r+OkX4FH4Vv7fZd/bmTX0+V59mFBNyF27ek0uhIvW1hLQFxJ91yhhYzQoYbUkT5tVC9Hh
	 KALIO7pkJSvOcUWQZoFzClfvsZnpp6sjKIe/WbkTWbsC7rUhzHJZAuGSXPbXcx0wfHP3s
	 6iNzQI+kkbLRdlXjsc3WNFe7Xw03/akRIcZn7go1AwDtMFyuIqeoMyvLNe9+ot7W7t5G0
	 kaAub1dYR9N1fvs7gmb+c/RRmqVUQpUzIcoV0GtWHQLAmI6mD40EzCqWnQ8o68WdNAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gC2z1EFU;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03197606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03197606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=gC2z1EFU
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6167852f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1796046632; x=1796651432; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=66svkp/txOZfUvu2T2w/GOn2rQbyTUzqzERQdBSAlOE=;
        b=gC2z1EFUhaFvkkNDtK7SlwZda+bfaVswzGHTcZ2UN/CA6rq01qfaH+o2tUQSQjz78Y
         JozYDsHbC6UUwJn1DSV3Z4LclptyHlm4SNzOi3SHdb7792h12Uv2FU6jCn0h9pOfDh+X
         7E2+PWVEcebB7gAUbAFed4lafh2SATzB1lZmra05DtkjR0K+dgRapgrmq08iI5asy93M
         a8nPb6E4Y4fhVxDWwIZC5E8mHiYvXLS0jSWafgjy+PN/j35cnjOomfz+hliqk6ZZ4BiD
         BH+1OkxzxzSg4XcWgCMVlFk+KVdH4zb+V2u3Af5LII+7CBGhGCeyaZsyB4qBlOonzwFo
         NOjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046632; x=1796651432;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=66svkp/txOZfUvu2T2w/GOn2rQbyTUzqzERQdBSAlOE=;
        b=Ml5zXtki78vWmqiancI/UW6QUrVKuhz7o1e1Sq9IoAX3D9t29JNACVSNbKEGHJ4Sxd
         rbz7kjmL6Wu3NIso4nz1cKpjaRkAxTNMb6bRWm2sP/Mi/t+Sbnzqlx1SBEGfEoA6Ep5+
         IHf8qib3KgG/Wi95OTgB2aSxi0c+MDnMeQCxI0Hs+wYd+3/lP7k/TUezJCI8x094ac5z
         watrpckUNsh4g9/e33PPowSYTOt8UrwDxh87NKtiYbjCMgorI9rXEyVYLTWJ8HWj9+WQ
         HkR5HHNZTi5TFjktXtCh5d1VrabeRSFjbaNMZayhG6mvGbBb/P9nHMSGhB+Nn3MSMoBT
         br3Q==
X-Forwarded-Encrypted: i=1; AL+hErEjX6x7MNfmDLAIYkoSH6dy/GmmCWopAV5wRqS0iQ2V8F+V3zSz9+NBoh6RvDhVsNP2n28JS1qzzahZswc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8xeAohAo25E01P8/J8n5seAkb1BXac9bWOWt0BXC0MeXb3or0h
	tZN71rfgfasdsLOhq7VjpD1s5XX4q13B8GsgFXaTJ0wTzBRYiLJdAMno/FXE9qx437w=
X-Gm-Gg: AZFdTZccL01tNykINIl/P91j5y/HLuQZySeTU1HuM/x867NUpIEQW+nPW47VX+Sk5j6
	6Vs36zWQ3/gR+ZVzD8pozmVmfY/FhAgGzRnlBsYdnCKC7YqsIdV6ticN9wGbkt0/hQP8SZ0wRTs
	ElkZTwxXU+9PzbdW+BbAATnvcp+TLETLXq84LpuCNqw82CuqeJsZ25p22zAvOT8Go+Zk3FyZHDV
	fJ+LKn7ndPWqvwFLUAl8qGHHYWo8XnQohwPg4fbLHa/etOGmIhH3buXmIOwZGUar/8fVOBMX8Bf
	XM3IChDWcjVFk85iNxRHDEhtOQm/CTWF/FdH+JnbSmxZWT0z8xrsCoWgkCpRLN5drETlyEPLwEr
	3H5W0HH3FTWZgBl7szDyEM57WxjNPsS+Bcz6K1lSID3lPmk3c3sR3a0tvGTPlo8RrGtbMSJ8R6E
	LvB+HiHpghB2/95yYzt18ySXDigjGgDlTj69J08OxncAfZZKZLRiO+LlynzT3EBy+jcqpbfvLIQ
	7LGkidQtJ33pUmtR7RdBlb0GqjktWyF2cMmnzVQh9m5/JkOiTg9jv0z1IlApSvKMvHt6W1kvD/r
	RSjGr0oVow7HWjVnx/j4+cZkpi+YXXZ4p+mKwvlC4J5+s2jkskZo6fTc0jJh/fCW8po77S/+7Yu
	1jGkw2Sax
X-Received: by 2002:a05:6000:258a:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4aba53215femr67501092f8f.0.1796046632108;
        Mon, 30 Nov 2026 05:50:32 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm63374017f8f.30.2026.11.30.05.50.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:50:31 -0800 (PST)
From: Qais Yousef <qyousef@layalina.io>
To: Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Stultz <jstultz@google.com>,
	linux-kernel@vger.kernel.org,
	Kayra Cizmeci <kayracizmeci@gmail.com>,
	Qais Yousef <qyousef@layalina.io>
Subject: [PATCH v10 2/3] sched/uclamp: Move uclamp_rq_{inc, dec}() from core.c
Date: Mon, 30 Nov 2026 13:50:25 +0000
Message-ID: <20261130135026.163835-3-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130135026.163835-1-qyousef@layalina.io>
References: <20261130135026.163835-1-qyousef@layalina.io>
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

Fair bandwidth control can dequeue tasks without going through core
leading to partial dequeue and corrupt rq uclamp state. Fix the problem
by moving uclamp management to each class enqueue/dequeue path so that
the accounting is handled by the class like nr_running.

Remove the sched_delayed guards from uclamp_rq_{inc, dec}() since we now
react at the appropriate time to do the operations and no longer need to
care about this detail. With this gone, the flags parameter can be
dropped too.

Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/core.c    | 33 +++++++++------------------------
 kernel/sched/ext/ext.c |  6 ++----
 kernel/sched/fair.c    | 12 ++++++------
 kernel/sched/rt.c      | 10 ++++++----
 kernel/sched/sched.h   |  9 +++++----
 5 files changed, 28 insertions(+), 42 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 0062df1fdaaba..770fa669e8494 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1894,7 +1894,7 @@ static inline void uclamp_rq_dec_id(struct rq *rq, struct task_struct *p,
 	}
 }
 
-static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags)
+void uclamp_rq_inc(struct rq *rq, struct task_struct *p)
 {
 	enum uclamp_id clamp_id;
 
@@ -1907,13 +1907,6 @@ static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags
 	if (!uclamp_is_used())
 		return;
 
-	if (unlikely(!p->sched_class->uclamp_enabled))
-		return;
-
-	/* Only inc the delayed task which being woken up. */
-	if (p->se.sched_delayed && !(flags & ENQUEUE_DELAYED))
-		return;
-
 	for_each_clamp_id(clamp_id)
 		uclamp_rq_inc_id(rq, p, clamp_id);
 
@@ -1922,7 +1915,7 @@ static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags
 		uclamp_rq_clear_idle(rq);
 }
 
-static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p)
+void uclamp_rq_dec(struct rq *rq, struct task_struct *p)
 {
 	enum uclamp_id clamp_id;
 
@@ -1935,12 +1928,6 @@ static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p)
 	if (!uclamp_is_used())
 		return;
 
-	if (unlikely(!p->sched_class->uclamp_enabled))
-		return;
-
-	if (p->se.sched_delayed)
-		return;
-
 	for_each_clamp_id(clamp_id)
 		uclamp_rq_dec_id(rq, p, clamp_id);
 }
@@ -2179,8 +2166,6 @@ static void __init init_uclamp(void)
 }
 
 #else /* !CONFIG_UCLAMP_TASK: */
-static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p, int flags) { }
-static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p) { }
 static inline void uclamp_fork(struct task_struct *p) { }
 static inline void uclamp_post_fork(struct task_struct *p) { }
 static inline void init_uclamp(void) { }
@@ -2216,11 +2201,10 @@ void enqueue_task(struct rq *rq, struct task_struct *p, int flags)
 		update_rq_clock(rq);
 
 	/*
-	 * Can be before ->enqueue_task() because uclamp considers the
-	 * ENQUEUE_DELAYED task before its ->sched_delayed gets cleared
-	 * in ->enqueue_task().
+	 * Need to be careful what operations are done here, some classes like
+	 * fair can enqueue tasks without going through core due to features
+	 * like CFS bandwidth throttling.
 	 */
-	uclamp_rq_inc(rq, p, flags);
 
 	p->sched_class->enqueue_task(rq, p, flags);
 
@@ -2250,10 +2234,11 @@ inline bool dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 	psi_dequeue(p, flags);
 
 	/*
-	 * Must be before ->dequeue_task() because ->dequeue_task() can 'fail'
-	 * and mark the task ->sched_delayed.
+	 * Need to be careful what operations are done here, some classes like
+	 * fair can dequeue tasks without going through core due to features
+	 * like CFS bandwidth throttling or delayed dequeue.
 	 */
-	uclamp_rq_dec(rq, p);
+
 	return p->sched_class->dequeue_task(rq, p, flags);
 }
 
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index a9e36b5bb0386..ded8c9bce0822 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2496,6 +2496,7 @@ static void enqueue_task_scx(struct rq *rq, struct task_struct *p, int core_enq_
 	p->scx.flags |= SCX_TASK_QUEUED;
 	rq->scx.nr_running++;
 	add_nr_running(rq, 1);
+	uclamp_rq_inc(rq, p);
 
 	if (SCX_HAS_OP(sch, runnable) && !task_on_rq_migrating(p))
 		SCX_CALL_OP_TASK(sch, runnable, rq, p, enq_flags);
@@ -2613,6 +2614,7 @@ static bool dequeue_task_scx(struct rq *rq, struct task_struct *p, int core_deq_
 		return true;
 	}
 
+	uclamp_rq_dec(rq, p);
 	ops_dequeue(rq, p, deq_flags);
 
 	/*
@@ -5922,10 +5924,6 @@ DEFINE_SCHED_CLASS(ext) = {
 	.prio_changed		= prio_changed_scx,
 
 	.update_curr		= update_curr_scx,
-
-#ifdef CONFIG_UCLAMP_TASK
-	.uclamp_enabled		= 1,
-#endif
 };
 
 s32 scx_init_dsq(struct scx_dispatch_q *dsq, u64 dsq_id, struct scx_sched *sch)
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 2d9d3d6862619..69e3653545366 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8223,8 +8223,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	 * Let's add the task's estimated utilization to the cfs_rq's
 	 * estimated utilization, before we update schedutil.
 	 */
-	if (!p->se.sched_delayed || (flags & ENQUEUE_DELAYED))
+	if (!p->se.sched_delayed || (flags & ENQUEUE_DELAYED)) {
 		util_est_enqueue(cfs_rq, p);
+		uclamp_rq_inc(rq, p);
+	}
 
 	update_curr_eevdf(cfs_rq);
 
@@ -8423,8 +8425,10 @@ static bool dequeue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		return true;
 	}
 
-	if (!p->se.sched_delayed)
+	if (!p->se.sched_delayed) {
 		util_est_dequeue(&rq->cfs, p);
+		uclamp_rq_dec(rq, p);
+	}
 
 	if (!__dequeue_task(rq, p, flags))
 		return false;
@@ -15962,10 +15966,6 @@ DEFINE_SCHED_CLASS(fair) = {
 #ifdef CONFIG_SCHED_CORE
 	.task_is_throttled	= task_is_throttled_fair,
 #endif
-
-#ifdef CONFIG_UCLAMP_TASK
-	.uclamp_enabled		= 1,
-#endif
 };
 
 #define SCHED_DEBUG_MAX_ITER 4096
diff --git a/kernel/sched/rt.c b/kernel/sched/rt.c
index 81a71aa5f094a..f353add1cc854 100644
--- a/kernel/sched/rt.c
+++ b/kernel/sched/rt.c
@@ -1189,6 +1189,9 @@ void inc_rt_tasks(struct sched_rt_entity *rt_se, struct rt_rq *rt_rq)
 
 	inc_rt_prio(rt_rq, prio);
 	inc_rt_group(rt_se, rt_rq);
+
+	if (rt_entity_is_task(rt_se))
+		uclamp_rq_inc(rq_of_rt_rq(rt_rq), rt_task_of(rt_se));
 }
 
 static inline
@@ -1201,6 +1204,9 @@ void dec_rt_tasks(struct sched_rt_entity *rt_se, struct rt_rq *rt_rq)
 
 	dec_rt_prio(rt_rq, rt_se_prio(rt_se));
 	dec_rt_group(rt_se, rt_rq);
+
+	if (rt_entity_is_task(rt_se))
+		uclamp_rq_dec(rq_of_rt_rq(rt_rq), rt_task_of(rt_se));
 }
 
 /*
@@ -2644,10 +2650,6 @@ DEFINE_SCHED_CLASS(rt) = {
 #ifdef CONFIG_SCHED_CORE
 	.task_is_throttled	= task_is_throttled_rt,
 #endif
-
-#ifdef CONFIG_UCLAMP_TASK
-	.uclamp_enabled		= 1,
-#endif
 };
 
 #ifdef CONFIG_RT_GROUP_SCHED
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index 7b7291da1fde4..b5ccb60ebe8ab 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2729,10 +2729,6 @@ enum snt_e {
 
 struct sched_class {
 
-#ifdef CONFIG_UCLAMP_TASK
-	int uclamp_enabled;
-#endif
-
 	/*
 	 * move_queued_task/activate_task/enqueue_task: rq->lock
 	 * ttwu_do_activate/activate_task/enqueue_task: rq->lock
@@ -3815,6 +3811,8 @@ static inline unsigned long cpu_util_rt(struct rq *rq)
 #ifdef CONFIG_UCLAMP_TASK
 
 unsigned long uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id);
+void uclamp_rq_inc(struct rq *rq, struct task_struct *p);
+void uclamp_rq_dec(struct rq *rq, struct task_struct *p);
 
 /*
  * When uclamp is compiled in, the aggregation at rq level is 'turned off'
@@ -3923,6 +3921,9 @@ uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id)
 	return SCHED_CAPACITY_SCALE;
 }
 
+static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p) {}
+static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p) {}
+
 static inline bool uclamp_rq_is_capped(struct rq *rq) { return false; }
 
 static inline bool uclamp_is_used(void)
-- 
2.53.0

