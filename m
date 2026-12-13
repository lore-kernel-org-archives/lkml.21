Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151710;
	b=uKhmH1kQbRfm07yz9EDfsYBU31jnhG+5+y0eNEhIgZUC9U0Ycf7BkUoEYIbk1Z7LGKQB
	 8OYq1os1wAdrVxlAbM7pyA3cjE8VTPQR1c3Tx/A1Ho93g9X/0940/sQM6kd0NZ0CxK6Ln
	 Vl6pJfdlodTr0S+91XU2IFXf6L7qdPqGTpu+M44RFY0SyrMwNg++3c8UMJYJh6mXzK4Zf
	 ea/UJUg5nXRKi3iWbs6iRXHWiYYEYfU8PRFZTj+t313UtgoLwSWqSUvu9NUUPCOcPNjsI
	 Q0bIFxZQtEf4kUM9kI8smc0w+1ZgJeS29uAPzUsTorH+1psfQ8FfMLpM0/dDO1g5aBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LPVM7jDVeIVhdzPqybYgNeb9WXMccQYSSZ/akphaITY=;
	b=KZtB0o+CFYtmna6cmYTlb9Wca0ZftoXQ3gGPRfF3ygixlbcs9UkLdja3xwYasZXbffI7
	 bE0jypPf8PMdvEctUqWNLALOF6+4+Z8X5Dt5E2PO8mwQpUize8QHELZKVW9eKjcz3wg/1
	 cjeYuaHF6OamwcsdTLXsRIIQkgX4DOPMtor7Stg5q3ExCHuVk98xbdyPNB7fwlvtEsi1a
	 Wx5g2x6OR5uhB1g0qBMZG2ngeiLzw+235oj+YoiwwEANCNnE1DCsA4tfqQRPOGb3oDlhx
	 zYAoiut4FviT7elWU+ql6mjDMFiIZZrrMulFm8aj033wLvowaBGF5Z7+1WVfDWwdR4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BVovTfI2;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA58606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA58606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BVovTfI2
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1743945f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797151708; x=1797756508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LPVM7jDVeIVhdzPqybYgNeb9WXMccQYSSZ/akphaITY=;
        b=BVovTfI2HaUT5y++H2xLt9ombmlEwCtVEKMpgCwY462UW0doF4IQ8Y4rGsUdHdPOcR
         vzYEyzrqBAkS0JZbGjq0769BwGEVAPX0fxVEIT8+B0Ws6UJdZcZhipFeXLEuuPTWsEfA
         lb1XDqzrH9c0Z19LpUQBGsVYr8MHw8rgdZt217UhF0aXKP86jtcomULUDZMmQruC5RWN
         aGmKkhG7RJuk1tzSuqH9lD5Y6eWKucCvlC6evO/OPeQ6aCGs7EPQZ1JsEKj0MHrKJqZ+
         dyGqdGHra4zcG+eXshJiio/RPiLa73i7ClECZuxw4FT9kmLJcLsIaflv+9OF7QJh21yg
         N7Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797151708; x=1797756508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LPVM7jDVeIVhdzPqybYgNeb9WXMccQYSSZ/akphaITY=;
        b=LOL2Le7FaeZtJHNBx0pvLLQj9in51AcWn+flMt1ZcjSg9wiOhyoe7apimJ+/igh07a
         /RqRh8nsjzTJlsSWZtyCey+zkV2N1pl4ZC6s+HCm6f3YCsiItpTMZpOFYaCd/GmRwsPQ
         5YTGvnuAkoaFJASfYnYRXQHR5gInOOaYN8jNm8tQGxsPZRHFXL7dnhYlqanimwaz8OHq
         Z3XH49toh+l/nKJrXY4KLdddIDVkHpvset5uRMq/79lwbOT/ovpUwu5zmJxyvqCD1riX
         +QgMMy7La43Ozf+MNodSS1BP4T5RaFc0nG+XFKO+jb03ff1Aa8TtNVZ0sCzrbi/mWPbF
         FKhg==
X-Forwarded-Encrypted: i=1; AL+hErHi2Utoun5thD9nGHLZG4ivXbx0vi7pqEWldveKjvQASPGEp5lZhg/tQsq5ttkPljEQf0T2WkmhFTGnZLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPFTUB6VGICXK70ZHzRXVGu1EDYbbP+LhbOvSmiUSaCdY7jsXm
	7eszWZZ9gjoK9gkEjxjPThblJr9VrDyLAkB9f8vQ9yjoyMWfyfODkSxOKmQLccfPO48=
X-Gm-Gg: AZFdTZculz+NMoezs5kkEtSjxyW3ludkgXCl0LzHs5nBmQSmxoq9EfgcXMMyf8geL5N
	/8QqXr9uu6ko1GeTxLLIKxpJg4z4BZXXwF2dG8SZyoWw5TUJpprjpKql0UzMkwBOAYd5zthG15/
	+sRfXkpzAvv0amjj73kncLDHK7i/R3/qKYNz8X42XxMSs2zAMzpqUwX/sB7Ox5X2YrcXdPVWDkS
	j5pnuwkC7U9A2cx0wulo6EiQwvIPRKzNluknQqjLMkaVWP1lBPz5uCw18FA2/4ga/0gtr9s0SX4
	S/ko6K05NFQKrT3XeF+SvMB+z2mmIx6cyqPYUC4qgIXFaDOumuIBOZdORzWzHUqtB3lKaxcxrg3
	lLHYhb6kcjIpr7A2UzmgETC7Of86Kn/t0owMDhK+Ay/FsGYAKIozfZS318QH5b6I1eEqF+4QrG9
	az3qZaj55+IdRwiNAZFWgUxLc/s5PJDawCFmt+9HX29H1QubfkZJga1gk8WItXops+LNNQf5onU
	YDIpmPxH8/QkhokkUBRVxfJ1eVWsyU0spteQQuVRhY4KardwsWgs+FlGzT+vMqbRk+YjcVGplt+
	YMDf5HRHAVhr93Q1RTVAvK2/6vlnmtmNYyxDxVAihshYb4sC4FAygJmTKjlSKilZbzpITPzh+jv
	7qZUM
X-Received: by 2002:a05:6000:2dc3:b0:491:45bc:d69a with SMTP id ffacd0b85a97d-4e55abafab7mr4477270f8f.44.1797151708538;
        Sun, 13 Dec 2026 00:48:28 -0800 (PST)
Received: from aerith (host86-135-109-125.range86-135.btcentralplus.com. [86.135.109.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm2448125f8f.59.2026.12.13.00.48.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:48:28 -0800 (PST)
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
Subject: [PATCH v11 2/3] sched/uclamp: Move uclamp_rq_{inc, dec}() from core.c
Date: Sun, 13 Dec 2026 08:48:19 +0000
Message-ID: <20261213084820.388080-3-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213084820.388080-1-qyousef@layalina.io>
References: <20261213084820.388080-1-qyousef@layalina.io>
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
index 0c4a04f62e7be..06bc570ebf243 100644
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
index 81018f6fa45c0..9867dfb2de4d9 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2515,6 +2515,7 @@ static void enqueue_task_scx(struct rq *rq, struct task_struct *p, int core_enq_
 	p->scx.flags |= SCX_TASK_QUEUED;
 	rq->scx.nr_running++;
 	add_nr_running(rq, 1);
+	uclamp_rq_inc(rq, p);
 
 	if (SCX_HAS_OP(sch, runnable) && !task_on_rq_migrating(p))
 		SCX_CALL_OP_TASK(sch, runnable, rq, p, enq_flags);
@@ -2614,6 +2615,7 @@ static bool dequeue_task_scx(struct rq *rq, struct task_struct *p, int core_deq_
 		return true;
 	}
 
+	uclamp_rq_dec(rq, p);
 	ops_dequeue(rq, p, deq_flags);
 
 	/*
@@ -5977,10 +5979,6 @@ DEFINE_SCHED_CLASS(ext) = {
 #ifdef CONFIG_SCHED_CORE
 	.task_is_throttled	= task_is_throttled_scx,
 #endif
-
-#ifdef CONFIG_UCLAMP_TASK
-	.uclamp_enabled		= 1,
-#endif
 };
 
 s32 scx_init_dsq(struct scx_dispatch_q *dsq, u64 dsq_id, struct scx_sched *sch)
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce1..09ed032fae31e 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -8257,8 +8257,10 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	 * Let's add the task's estimated utilization to the cfs_rq's
 	 * estimated utilization, before we update schedutil.
 	 */
-	if (!p->se.sched_delayed || (flags & ENQUEUE_DELAYED))
+	if (!p->se.sched_delayed || (flags & ENQUEUE_DELAYED)) {
 		util_est_enqueue(cfs_rq, p);
+		uclamp_rq_inc(rq, p);
+	}
 
 	update_curr_eevdf(cfs_rq);
 
@@ -8457,8 +8459,10 @@ static bool dequeue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		return true;
 	}
 
-	if (!p->se.sched_delayed)
+	if (!p->se.sched_delayed) {
 		util_est_dequeue(&rq->cfs, p);
+		uclamp_rq_dec(rq, p);
+	}
 
 	if (!__dequeue_task(rq, p, flags))
 		return false;
@@ -16006,10 +16010,6 @@ DEFINE_SCHED_CLASS(fair) = {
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
index e37468e119004..9485b98aecd33 100644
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
@@ -3816,6 +3812,8 @@ static inline unsigned long cpu_util_rt(struct rq *rq)
 #ifdef CONFIG_UCLAMP_TASK
 
 unsigned long uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id);
+void uclamp_rq_inc(struct rq *rq, struct task_struct *p);
+void uclamp_rq_dec(struct rq *rq, struct task_struct *p);
 
 /*
  * When uclamp is compiled in, the aggregation at rq level is 'turned off'
@@ -3924,6 +3922,9 @@ uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id)
 	return SCHED_CAPACITY_SCALE;
 }
 
+static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p) {}
+static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p) {}
+
 static inline bool uclamp_rq_is_capped(struct rq *rq) { return false; }
 
 static inline bool uclamp_is_used(void)
-- 
2.53.0

