Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918677;
	b=VoTuw72QT7utoY+haa1+CxAlmakOaznaGEzZefoPK6U6bSOtDV/l09XGCBG8sXtY4VGa
	 k6fBygVGd1T1OksGN6UsuRLScZKuDUZIbo7xcUeJrXmzMI+hSGmVqptxk5LZU4NUDe3d2
	 Efyah2zn0IYDAXxxFKWU45yEyT+ad+gKPp8JuNekQffyQEJewrIbWx5kdiMNt5hkbI9sm
	 uI9Cyf67z6gVwGLwfoJjXup/RJiGx6zIiCCrYWjHq50qzJj6x2QGeHPjRWiqimj4b+Yuf
	 Z9LNtVqVsyyhQClDY6WoSIwNZBBWDE/QX3fJ+uTEA7xcUK4XZQdK5L0o/4oll8pH6sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7NLHQnsM/ciRXsDny785tvb8c/0BWd82Bo95cTLPDbo=;
	b=jZodZIP/gkdvo68rzRoBBDAbsL+qBRxi2DcoKTqSlQSaxXutroFjJ8u8AYBibTKXaqgn
	 IgckGSn/Hv/D9Pp2rvlHtg1GCsDC9IfBts5yUe56gs7CDburm9fSxP2U7PkPre6lXLu57
	 dQhJ0XQ9JRMSUwzYEsr+kDCGlSdReUMzojtUtrZegfY8Na92bgR1XhTQF2G0AiRZcSgX0
	 zINPTPi4+IojT3LWJBpzVFr+Ytn4r/V6SMkkQs8iZPxA+MqTOsSwyc30S5qbYnaq8oL/a
	 5TeRXGCpaMDBfpNt597xr7AKR3q0MfQ0eFfbmg8yA8JTvArR96jP71WGxDh7nETRG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JR0adRDD;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E3F606A336
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:17:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E3F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JR0adRDD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so75317625e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:17:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795918675; x=1796523475; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7NLHQnsM/ciRXsDny785tvb8c/0BWd82Bo95cTLPDbo=;
        b=JR0adRDDj2hsI76rnykl5GaBuLmQ5xy175gSsgVxv08Iu9tXmTCjdSuT8f1Rj5+ONR
         P/Hxj4APdwPPvL0OzfuVd/puHBeDRBowlN+Lmgv1S5JMImXYL7X9IrbgTS24hRWMQUEY
         lrBihNVuPHx47rOFFUWMlyUrIERhCRVkRIkvxf/37MaFZo3MdsBTj4+AYGb2g2PXpez3
         V6YG5eWuo9xfb4FliLCuULmk8MeCMUTbMxJfZkBQrODGp/HVqL/qfbdGNA29G46eLM7s
         q4iV9gI1RspYGafO4LVwdhZXucIzUzSyTZv/uixiHGyTnr54qkhh93FBOxNCwKdqWrsO
         +T6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795918675; x=1796523475;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7NLHQnsM/ciRXsDny785tvb8c/0BWd82Bo95cTLPDbo=;
        b=cG/7LAwLarCpAvhm4ti+z5Ig1R3PO0kcg/6lxFvJ7ulvNPmpzgBiZ3bIoyUg1oZEN8
         86A9nlhcXpIE6Vjug4zwYVcDeTpCFCeo0xva9Gmz79DsJjmK0n7e7BVVcN1K9jv4PFsk
         sBiVRXnL3G7wwBO4cJDRyFlz8grDD1ZGMUOgH77uxMTACw+hovFX+kQpdv1SP5esRd8A
         Ab3Dhh4psU7+DyYEkWqLa1D6cPOABmRI7EnpQglX+ZQh2YEywrZ1UOgnqz1iLZWeVqa6
         h+WKI9sQOpWBEU6GUujV0b7vp6qpChtKOO9dEVZIWYLwp7JuMqy45Kiiq7nCA9vaSQJu
         zqdg==
X-Forwarded-Encrypted: i=1; AL+hErGdVJN2NXUKnwLpppKG4fvmuV0Av0IPDMGPhcF/flHOr+vHM/bZkTWW8erkFPywJNhDUMIyU+6GzxXt8y4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iMtV9TFHmFMZVIP6Mqd55xV9GzfLxIf/3q+/SI4ozSBomNlUA
	U+QvZarqoQdVR3M0o7UFBot2s6CanjvmlpmUmKqCYvjgSlaqZRvT03MS1xESPcd5ql8=
X-Gm-Gg: AZFdTZf4Gp7d3uivoFtUQVyUSRiuq1gghtx0DPf1vRRLJQYrwu1GOqE6qbpxYyxujUe
	XP8/OSqP1RNRLgMXKCK692tdzYmmZjQNsn2+8KzRy8q2UOKT6Qw+AHCFymllwSU7YgnMlwyJ3Iz
	FiVodcQ27KlF+qXGL+3dK1x4wKNsCdm/5EJSXE7aV1wPV2o0I56xFKu4ThJZEkk4T5Ni9Uf3JgN
	WvOTNEJAIn9dIBeC04xtI+0ucnhNSYolNSlgsyYAEHJjqb3O/xp1+nRr7HFajMyQ2K7c3KCqX2C
	TuT+Ncketpo03+wPT61xq2UW2oIOfujmLRQAvcKrVO0sPpJbjaJ/yqP7AvAW2GsX+xZao3wKC1L
	ImTJqwjsRnx41HWsmSMsUaZOfhiNHDHq7KRW5udD4O2egi0xUT3hKZAXr0s4vh3iHX6KyJWtEjU
	opYHtcS0KUk0Ck/cKOkpG3kff1Fw2RArXh7DWOneOXiuDtVBp2ch3myGzykk0wsl6IehXeJHYpa
	07vrpTbFDg5evbmMOHSuxApKUc6znwWPcIbdzDLLFdeVwnfMRWrLOeblh5hLmosJ10hTHOKPIYx
	/Xev6iThDvz/2CPMPdueXDxpWoP28Sr45G2kWLvXqpIMoJEa3gfGWZRUznbCWiVhz0O5sQzmY6Y
	19Wh6Nif6gs/aOdKBhO5ZdFUIKHlqUA==
X-Received: by 2002:a05:600c:46d0:b0:4bb:8711:fee8 with SMTP id 5b1f17b1804b1-4bb8881894amr586004395e9.20.1795918674575;
        Sat, 28 Nov 2026 18:17:54 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm750281535e9.9.2026.11.28.18.17.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:17:54 -0800 (PST)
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
Subject: [PATCH v8 2/3] sched/uclamp: Move uclamp_rq_{inc, dec}() from core.c
Date: Sun, 29 Nov 2026 02:17:47 +0000
Message-ID: <20261129021748.8707-3-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129021748.8707-1-qyousef@layalina.io>
References: <20261129021748.8707-1-qyousef@layalina.io>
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
index 731d78155e654..847ddee276e3a 100644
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

