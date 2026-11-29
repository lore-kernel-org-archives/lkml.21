Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977663;
	b=KpYkEL/itJiwH2y/628qddOowvNicnPmBeImD48hH/Mez9DqBJpoKIHe+15xcBGQ2fAy
	 rtunvDTvFBY5EG2X53l/yK4c+hb1rLK7jEJAPyJ12npg7bqUbV2uJCGm/C6+369FeAaAK
	 w81mrgdCWszjSkrpZ4hliS/dH10yOaIVfOBt79ZN05XlvQyHi+P8PWCiApRxFHr40LXkA
	 WQkzAidgIK3vYEQoKHOKv3ew+PzYyrAXowzAHawiInxyjBEkLqWyWoN1a2m2nEWdzx1hI
	 89xGfJ/uINFE3fK/BhKv416oGbj6yJGr10qPq1Wz6cF8sGwtcIoajKncQXyW0ATcenA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6NzyyrdYSgoBwE+MsvObb0Og2EElLOjBP2t5OuSBGGs=;
	b=WXw51xCG1z/K4zXq5TPKHAjaVhnBkJl3W+KGFWm7cMbkcXcvxSPFXx7CbCCkB6MDLWyh
	 YOKk4ZMEhwCAX/uS8V49Gd8yaS8tJNurZVA/Bea9WhHopq+OMQRWbRxdP/93VVv+h4QfV
	 giyKERyHDUhNbPT4JvlIQT6RSnVNCNHiUxU7y1anuef4Epa8gSpD4MAY8Z4eaIiUr88t+
	 VZdcsnMZZrKuZFbVa/EOqgbErNOTFSKgLQmdNYPLoLYr5JMBZ5eLi30bBSsYL7RUj+9bj
	 cWxFwQn4QiM5HiXdLN/kVBzgDOJxpei8+oStcew+ccmFLjeJAOuMgkSK49gM0kuQUbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rIAkbCIe;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93EB5606A68E
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 18:41:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93EB5606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=rIAkbCIe
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso97172485e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 10:41:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795977661; x=1796582461; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6NzyyrdYSgoBwE+MsvObb0Og2EElLOjBP2t5OuSBGGs=;
        b=rIAkbCIeR+doY6vb7cbhjkgHZjU+fTT2z9ee7QsSb+vOrml3M+pfe/cKuMp6M+Q/y7
         gQaQm6t/G+oK8TacRqKsYOiRsrAFB6EizdKiZPSNAq9YCXgAfviA5700Gpy5FLHvUOg6
         W6x4zVZRdQn0DaQ4n0wwumrd9jbwRPq0ggLkPZAGFRwCz3I+GQLFNigZzP7DxRAO+Plt
         Mti8ktgVbhsB+26MrqqAYFDkDi4mq+EAfAbUknh2t7KFVUteU8vXnB2G87p4FFKAOdPI
         VJ5rTdZyXb4cuzOKgK5bK2DBEV4fasYmnSEZhaGQI/infBdb5fVefe1kLce8J+CIGok+
         otRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977661; x=1796582461;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6NzyyrdYSgoBwE+MsvObb0Og2EElLOjBP2t5OuSBGGs=;
        b=LNKXc/iLtquIKzWrKd3OjsSoF+575Tq6/h/hhkkhKhC6Z0bQ59Rl/PTN5Xgy9MKMYN
         rhpsipnDLFYHywbArh+d8vq9U8B6tLruxQDFSPyQENmJxYg9AFm3P+tXUSpxZreR5fDw
         AV1tv9NObx44xQkjYmJKUCRiG9y6ak37eEhwu+f1BH+62CiArazJOLlmCc4Zl4vfJBrS
         vL8qIO30koTfYKAhIiysQmWF7sGYv/DU8+YPYVPEhnDXlBxsu2bCq/LM0rXynGUhF6R4
         g52hATxGhrP79fpaDV8tTHJX9y69o4dzhftWbpz+vbAE9qVkdrbkteMb/b7T35WtEFBA
         L+WA==
X-Forwarded-Encrypted: i=1; AL+hErF5EAkVzkSsXnGPIt7z0kDVlT70dCRGJOItlfmxhecqPU4KOV6/WqMvPnHs5iX9OY1dPq6MNJd0CkamMA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MI6Ormfydbxf6TUXfBNRBjD0ZwM73UNmkF+fiC+UCM43BvM+k
	t4itWHlKzaRaSIcV9UjY8UZNnTpmsx7NsCKROkdqbl4iIf0k5nknNs3ol2Cp9J6If2g=
X-Gm-Gg: AZFdTZcLz1y3fD/uco0fwq6Pb1ppWCNNXm9WzZ1BzICxFw3ZJyC8szWOEoz/aljwCy8
	raLhGh+BsHpmYv7y+Cy2I2KjWx7on51xLjkqoZ3sJOeIKa/spMOTqJWDZFPR11DGeO6SPbyxLGP
	EK4JzVoSiSOeVlUf8UsVyvNB+TSrfVaZFF1mbYOD3DSc42FFnf2hjjKGRHJlhyBNJY1bBWFFHYx
	zOBI4v36kGRbPKU++2YTp6n4aoiVs1ZT4mhI9fyF9WpmPeuXzZU0GSdvELQ7h/RiSXzPEVd6BUH
	ukRP/F2sGqV6eC2PPtJP0oUH7pac3exqeRtCG92QFedmVmtIdB2wGDqX9KTUoa679+ybeB6Ou5w
	2kFo0YIbnAvbuMpga/+htV0KZyWubwQfV1yYrITX1Nz+lowA1QFqb0Jh/yFIzKxjo9w1EXvCHfS
	mfjoXBZT8iqFHi7qSpoarLG68x+f5ZwS0Gi4XAkUIZvit3YbWhKcIUgPBUSZny1l/MyISMywJ5p
	GeK27AUI24tep9PybzasQpcHpIM9UzM3H//EsuOSV7UQ3ufOiOkmEKa7SpyeqiSdJyphsM4ZP/e
	cVTzSjZzXdrjccYH+1F//BwmFX2cMJmaNapUAbYuEzG942HSKnt4NxdKZzeBuni4PUKEbHiSKkA
	uhKbntRly
X-Received: by 2002:a05:600c:a088:b0:4a2:1a:a120 with SMTP id 5b1f17b1804b1-4bb8880ac02mr590794405e9.6.1795977660926;
        Sun, 29 Nov 2026 10:41:00 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb9065744esm490361645e9.1.2026.11.29.10.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:41:00 -0800 (PST)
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
	Qais Yousef <qyousef@layalina.io>,
	Wei Wang <wvw@google.com>
Subject: [PATCH v9 3/3] sched/uclamp: Fix race condition leading to imbalanced uclamp_rq
Date: Sun, 29 Nov 2026 18:40:52 +0000
Message-ID: <20261129184052.15594-4-qyousef@layalina.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129184052.15594-1-qyousef@layalina.io>
References: <20261129184052.15594-1-qyousef@layalina.io>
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

Static keys are not guaranteed to be enabled atomically across CPUs.  Or
across callsites on the same CPUs. Which means when sched_uclamp_used is
enabled, some CPUs/callsites will return true for uclamp_is_used() while
others won't, leading to asymmetric uclamp_rq_{inc, dec}_id. If we
decrement without increment this is safe as documented in the code. But
an increment without a decrement is a problem and will leave the
uclamp_rq in a corrupt state.

The reported case seems to happen due to callsites on the same CPU not
seeing the flipped state.

Update init_uclamp_rq() so that we do uclamp_rq_set() to ensure
WRITE_ONCE() is used to update the value field and keep KCSAN happy.

Plugging the race is hard as discussed in [1]. Take it for granted and
do correction actions on going to idle to guarantee this state is
transient for a short period after uclamp_sched_used is enabled.

Tasks can still end up with an enqueue without a dequeue and with this
patch can trigger WARN_ON_ONCE(!bucket->tasks) in uclamp_rq_dec_id().
This can happen if uclamp_update_active() is called for a sleeping,
delayed or throttled task with a stale uclamp[].active flag. Fix this by
skipping the reinc for such tasks and resetting their active flag.

[1] https://lore.kernel.org/lkml/CANDhNCqyXsZ6G77z+9s=rTO6BZifRG9+hVxMTah+tAv6pB6h3w@mail.gmail.com/

Reported-by: Wei Wang <wvw@google.com>
Fixes: 46609ce22703 ("sched/uclamp: Protect uclamp fast path code with static key")
Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/core.c  | 21 +++++++++++++++++----
 kernel/sched/fair.c  |  4 ++--
 kernel/sched/idle.c  | 19 +++++++++++++++++++
 kernel/sched/sched.h |  3 +++
 4 files changed, 41 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 770fa669e8494..ab6de35b89045 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1971,10 +1971,24 @@ uclamp_update_active(struct task_struct *p)
 	 * If the task is not yet RUNNABLE and its task_struct is not
 	 * affecting a valid clamp bucket, the next time it's enqueued,
 	 * it will already see the updated clamp bucket value.
+	 *
+	 * Skip tasks that are not queued on rq, or have already been
+	 * decremented by delayed dequeue or CFS bandwidth throttling; if a
+	 * task missed uclamp_rq_dec() during the static-key enabling race,
+	 * clear its stale active flag instead of decrementing a potentially
+	 * reset rq.
 	 */
+	if (!task_on_rq_queued(p) || p->se.sched_delayed ||
+	    task_is_throttled(p)) {
+		for_each_clamp_id(clamp_id)
+			p->uclamp[clamp_id].active = false;
+		goto unlock;
+	}
+
 	for_each_clamp_id(clamp_id)
 		uclamp_rq_reinc_id(rq, p, clamp_id);
 
+unlock:
 	task_rq_unlock(rq, p, &rf);
 }
 
@@ -2126,15 +2140,14 @@ static void uclamp_post_fork(struct task_struct *p)
 	uclamp_update_util_min_rt_default(p);
 }
 
-static void __init init_uclamp_rq(struct rq *rq)
+void init_uclamp_rq(struct rq *rq)
 {
 	enum uclamp_id clamp_id;
 	struct uclamp_rq *uc_rq = rq->uclamp;
 
 	for_each_clamp_id(clamp_id) {
-		uc_rq[clamp_id] = (struct uclamp_rq) {
-			.value = uclamp_none(clamp_id)
-		};
+		memset(uc_rq[clamp_id].bucket, 0, sizeof(uc_rq[clamp_id].bucket));
+		uclamp_rq_set(rq, clamp_id, uclamp_none(clamp_id));
 	}
 
 	uclamp_rq_set_idle(rq);
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 847ddee276e3a..479707e252317 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6932,7 +6932,7 @@ static inline int lb_throttled_hierarchy(struct task_struct *p, int dst_cpu)
 	return throttled_hierarchy(tg_cfs_rq(task_group(p), dst_cpu));
 }
 
-static inline bool task_is_throttled(struct task_struct *p)
+bool task_is_throttled(struct task_struct *p)
 {
 	return cfs_bandwidth_used() && p->throttled;
 }
@@ -7945,7 +7945,7 @@ static void check_enqueue_throttle(struct cfs_rq *cfs_rq) {}
 static inline void sync_throttle(struct task_group *tg, int cpu) {}
 static __always_inline void return_cfs_rq_runtime(struct cfs_rq *cfs_rq) {}
 static void task_throttle_setup_work(struct task_struct *p) {}
-static bool task_is_throttled(struct task_struct *p) { return false; }
+bool task_is_throttled(struct task_struct *p) { return false; }
 static void dequeue_throttled_task(struct task_struct *p, int flags) {}
 static bool enqueue_throttled_task(struct task_struct *p) { return false; }
 static void record_throttle_clock(struct cfs_rq *cfs_rq) {}
diff --git a/kernel/sched/idle.c b/kernel/sched/idle.c
index 451b4846219d5..c3882e3fbdf78 100644
--- a/kernel/sched/idle.c
+++ b/kernel/sched/idle.c
@@ -506,6 +506,25 @@ static void set_next_task_idle(struct rq *rq, struct task_struct *next, enum snt
 	 * lost_idle_time of clock_pelt
 	 */
 	update_idle_rq_clock_pelt(rq);
+
+	/*
+	 * Due to a race condition when enabling sched_uclamp_used static key,
+	 * we can end up with imbalance where uclamp_rq_inc_id() has happened
+	 * on a CPU without uclamp_rq_dec_id() on another CPU that hasn't seen
+	 * the static key flipped. The race condition is unlikely, but ensure
+	 * the uclamp_rq() state is set properly on each entry to idle.
+	 *
+	 * The reset will cause the uclamp_max from uclamp_idle_value() to be
+	 * lost. Since we are imbalanced, hard to know what is right. So just
+	 * cleanup. This should be a transient error state once we recover
+	 * everything should work as expected.
+	 *
+	 * We need to be careful of some paths that can force idle with tasks
+	 * are still queued.
+	 */
+	if (uclamp_is_used() &&
+	    !rq->nr_running && unlikely(!uclamp_rq_is_idle(rq)))
+		init_uclamp_rq(rq);
 }
 
 struct task_struct *pick_task_idle(struct rq *rq, struct rq_flags *rf)
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index b5ccb60ebe8ab..40a39f0a2731b 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -580,6 +580,7 @@ extern void __refill_cfs_bandwidth_runtime(struct cfs_bandwidth *cfs_b);
 extern void start_cfs_bandwidth(struct cfs_bandwidth *cfs_b);
 extern void unthrottle_cfs_rq(struct cfs_rq *cfs_rq);
 extern bool cfs_task_bw_constrained(struct task_struct *p);
+extern bool task_is_throttled(struct task_struct *p);
 
 extern void init_tg_rt_entry(struct task_group *tg, struct rt_rq *rt_rq,
 		struct sched_rt_entity *rt_se, int cpu,
@@ -3811,6 +3812,7 @@ static inline unsigned long cpu_util_rt(struct rq *rq)
 #ifdef CONFIG_UCLAMP_TASK
 
 unsigned long uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id);
+void init_uclamp_rq(struct rq *rq);
 void uclamp_rq_inc(struct rq *rq, struct task_struct *p);
 void uclamp_rq_dec(struct rq *rq, struct task_struct *p);
 
@@ -3921,6 +3923,7 @@ uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id)
 	return SCHED_CAPACITY_SCALE;
 }
 
+static inline void init_uclamp_rq(struct rq *rq) {}
 static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p) {}
 static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p) {}
 
-- 
2.53.0

