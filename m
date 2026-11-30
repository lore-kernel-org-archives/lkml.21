Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046635;
	b=XrYrWATLPeA9hmpGIYTHb4KX4WftkeGmmUntikaMuG2elrSKwH0F3NhF9DXU/ItFAXLq
	 /0Pj1ROA7YImNtLv6VHj9jgP38fwY3/1xc/MwLSvm6IMoM6bQEnQebQcLVIEK4hbySTAn
	 TALHXV4JxRnah6+RD6DzvXZY4rlBpnFF6WxikmI90GgLOECjkwCi3hJQQt/NQarmaEg7r
	 lu3fzRJIGo6SW2BZC6DniDyGGsmr4NwkwKuVFhLYoX4DJirW34NKA7Ose14RY10Glr4iL
	 2A4zj/accmsq8kUWJZsLwLx5qYCrJj5CjyGukiVeCzOa6kf26JrZ8Nu/mDg3I8e0HpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046635;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ma7bqKuHe05zbkgzDjuZz+kftDhBdJGMnbAXlBfxGIQ=;
	b=clJKqPWiLyCbei9SscraIyTH+GV0/yoZxj5ghSDo9QFFZ0OKwtHzcHiAdhrZmVno4zdp
	 p9X5M1dax/l0AKMCuRK6ilISVhAmYEeQIfhlNwQaMlPMdC5HhB9sfkBJNWetG5KBSGBSB
	 XPQlG7/QYn2PmbMyUXIDM6rMq1VQGgX5TjaTKEBo/45CSey+5xniCNF92FAsC4Efb3XiP
	 fUlLcQQ6K6hVVJxN+Q3v6Qia8J9oGJxZ0zNWJUabQ8UTAoAEMEBgGpN/MVyZHZzzqQv6G
	 jBwkNinl9x1OgcmFfFNC3IwoANlYMlih9oBDFrnDiBmprl05NXU9a0n6GcUE+1s+nAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qYLOjhZh;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4158606A682
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4158606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qYLOjhZh
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso4599852f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:50:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1796046633; x=1796651433; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ma7bqKuHe05zbkgzDjuZz+kftDhBdJGMnbAXlBfxGIQ=;
        b=qYLOjhZhNBHlz9OwlYoZ8TKRFHRUB6Ei2TTyfRTTZ4x/vw1s/wQ0oyZRkO401tZWPq
         CFuAHueizOmulrJIxsGqAudxl4W3rKnkvAsN73sEBjR46SSNkpzkfAJ1qC6mlVRVRb/F
         U8/m/7dwCqbqulZLSlGJVrtegpzJWyAY6+IvpzbLHumtEdUJoiFoO0sFgCm2AdpalQr3
         6I/0acmpEr/2OCNxD8EGuEjUnKl9iQhFaOQFV7enWuhhfuvPK9hQ77NJGER8k/C/zHVL
         KeOYbVF0usE8XOCG1Wc1WHI0WgS2s+Jde/4KwzL2G96RxnwkfZurQawDYIFmnZtDxZWH
         rAWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046633; x=1796651433;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ma7bqKuHe05zbkgzDjuZz+kftDhBdJGMnbAXlBfxGIQ=;
        b=ezwdlIkU0BLHCrHDVDawoYWsV/ffoWSUlFHQERCxKmKSV3b/Q7RkimAEInLWHhPlCY
         NHB2OqmpZrQNIkzAopcOEdLnhQ5kooCU6/J/cynPBCPzizZAmYeoCGIOu+7lsFuSIM7Y
         HePfm4fA73Hk6b2PzAdQiVSNII6wffwPILfDAlmuviJVtTJcZUNOzN7w5aKA7VmzM/Bo
         abnpeK9x8tROHycneNmjleAxzN4uT8e2cDyc2YCUjXF7C8pbEbGYfkmre+l/jEYXD/dH
         AxxY7hv8Jw0GSfEk0sOvjt040Eq4AcapFTgqyjtEHNr8vOOXOSKC5lBV357q0dwhqldt
         3qvA==
X-Forwarded-Encrypted: i=1; AL+hErHQdpsMAPTjLpyKgrGmCsZ/221nCa23DaHFVR577O6a0RA51mZiKrbYZsZz8bC27Om+Y24TkMIUDm79dGg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9v8igPYRbESrU+h6EWuZG3YpxEzd7UC44mwdD6jsP8vbeECT7K
	4tSnGr3EuE2CRAOTxYcCxFDvZFzaA8nl/rWfegs71t9ZV0w7c8Ib30mATfIGX2lKEKI=
X-Gm-Gg: AZFdTZdTJU/5RnkgcFkqqueHVHoAZRCWCqztKaOAqjR2qrJoNwxhZeL9Y9YR8jvJhgD
	+hd9J3Eb7VgPLeoGc9wTrBP83hduLXKNqb5oWHDM3HG7aJ6MdGmKucXayMdi09bojFA+BStK5d1
	FWoJQ14Em5klHcbhS59t8f1B+ivFoRVMLd8O1GvszLzITP+BtKwioxohK4y9pVu+A2NUR72aria
	laT/FE+Dmxxy7K3NAg+l+Q1BNW8mMiqEJEkJ54eN6iqK+SPabAaThXMySMwFuDvZJe2zdRLj6nd
	9HuuB7SIqeAQ1QWeiaevDxemYsrXonHz7Jcmg7sLbWttOl+isd5ee03uVkGHxDJSEAxfYd67l7E
	F/0AhbUmH/Kv9YlW5glO6XHBnyYMMWNsdPXpbWt+COb+6TtZtShw5Czbes2W2iwbH8E9NabKPi6
	Pe/yv8B7u3wZo/Gl0NSCE9T5BMeWTOkHESYZ+plTjvGNvBPqysNH3YyEOtKAC43vSzbJZUfNzMV
	FLCMVCtq9RWZKISxQ15barvfw+NFs1GztqIA1iXcOd0AlpQkI578yHwkRQ2ABXgXWI90tic+VH8
	dKclSTlpFfFO1IPns1RXtXk9FQN1EHm3RqfPnGmvTGYBySypwop/S6qUBwXlkLv0p31mDl3kcX/
	PdTyc79Q6
X-Received: by 2002:adf:fc8e:0:b0:4a6:4ac6:d94f with SMTP id ffacd0b85a97d-4abb3956acamr55303879f8f.19.1796046633081;
        Mon, 30 Nov 2026 05:50:33 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm63374017f8f.30.2026.11.30.05.50.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:50:32 -0800 (PST)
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
Subject: [PATCH v10 3/3] sched/uclamp: Fix race condition leading to imbalanced uclamp_rq
Date: Mon, 30 Nov 2026 13:50:26 +0000
Message-ID: <20261130135026.163835-4-qyousef@layalina.io>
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

Export task_is_throttled() so that we can use it in core.c where
uclamp_update_active() is defined.

[1] https://lore.kernel.org/lkml/CANDhNCqyXsZ6G77z+9s=rTO6BZifRG9+hVxMTah+tAv6pB6h3w@mail.gmail.com/

Reported-by: Wei Wang <wvw@google.com>
Fixes: 46609ce22703 ("sched/uclamp: Protect uclamp fast path code with static key")
Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/core.c  | 21 +++++++++++++++++----
 kernel/sched/fair.c  |  8 ++++++--
 kernel/sched/idle.c  | 19 +++++++++++++++++++
 kernel/sched/sched.h |  4 ++++
 4 files changed, 46 insertions(+), 6 deletions(-)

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
index 69e3653545366..6d36766a1a516 100644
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
@@ -7945,7 +7945,6 @@ static void check_enqueue_throttle(struct cfs_rq *cfs_rq) {}
 static inline void sync_throttle(struct task_group *tg, int cpu) {}
 static __always_inline void return_cfs_rq_runtime(struct cfs_rq *cfs_rq) {}
 static void task_throttle_setup_work(struct task_struct *p) {}
-static bool task_is_throttled(struct task_struct *p) { return false; }
 static void dequeue_throttled_task(struct task_struct *p, int flags) {}
 static bool enqueue_throttled_task(struct task_struct *p) { return false; }
 static void record_throttle_clock(struct cfs_rq *cfs_rq) {}
@@ -7987,6 +7986,11 @@ bool cfs_task_bw_constrained(struct task_struct *p)
 {
 	return false;
 }
+
+bool task_is_throttled(struct task_struct *p)
+{
+	return false;
+}
 #endif
 #endif /* !CONFIG_CFS_BANDWIDTH */
 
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
index b5ccb60ebe8ab..ca2fefb0450e3 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -580,6 +580,7 @@ extern void __refill_cfs_bandwidth_runtime(struct cfs_bandwidth *cfs_b);
 extern void start_cfs_bandwidth(struct cfs_bandwidth *cfs_b);
 extern void unthrottle_cfs_rq(struct cfs_rq *cfs_rq);
 extern bool cfs_task_bw_constrained(struct task_struct *p);
+extern bool task_is_throttled(struct task_struct *p);
 
 extern void init_tg_rt_entry(struct task_group *tg, struct rt_rq *rt_rq,
 		struct sched_rt_entity *rt_se, int cpu,
@@ -622,6 +623,7 @@ static inline int sched_group_set_idle(struct task_group *tg, long idle) { retur
 struct cfs_bandwidth { };
 
 static inline bool cfs_task_bw_constrained(struct task_struct *p) { return false; }
+static inline bool task_is_throttled(struct task_struct *p) { return false; }
 
 #endif /* !CONFIG_CGROUP_SCHED */
 
@@ -3811,6 +3813,7 @@ static inline unsigned long cpu_util_rt(struct rq *rq)
 #ifdef CONFIG_UCLAMP_TASK
 
 unsigned long uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id);
+void init_uclamp_rq(struct rq *rq);
 void uclamp_rq_inc(struct rq *rq, struct task_struct *p);
 void uclamp_rq_dec(struct rq *rq, struct task_struct *p);
 
@@ -3921,6 +3924,7 @@ uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id)
 	return SCHED_CAPACITY_SCALE;
 }
 
+static inline void init_uclamp_rq(struct rq *rq) {}
 static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p) {}
 static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p) {}
 
-- 
2.53.0

