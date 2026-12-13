Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797151711;
	b=KOh8irWxUzCofthIx4oHxi9xPElkTTEE8zxYlQa/T/5Nj7efyeMRpt01EofywQ0wUU39
	 tjw9wlwQBnn/MHO7z6M4ugTDJEz5bt1bXzftV0wLA9EOBEXW/KT0NTnnHJgFYMjQ50va0
	 SQl20ZXmDtw/WRaB8o3Hq3a5eVIFDD6dCkrVQFnhFo2safP0tVyVo45nESqYNRJBbfDZa
	 p8BHZ4P8D0nhCmCAZbcutrQZ8ybfjOcdlACN3lI/VXg9X6MDWNYyFLI7y1g5kkhcabtmk
	 AIyc9rkNdt2VCp5luOBHTU2He1gWbCtHP9YRWuyinVSccUkU79cOka6xDXxVeCiODRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797151711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JGPo1/p8feUP07U+T20X9v1PEmltsvuY7XfTP5KCmZU=;
	b=zxBG8TgxDdkowjFwOda3rs8J2PE57ewn+cVB/6N6O/grSABBoZR9PCfWTtrqe2IzKFPA
	 SMK4e5Pki4GMe9x7cdogjXLUGq0wv3kA9F7fWwwKAZHz4C8uFHyZ8xlwvs6slHmFT6B/N
	 vzVWFM2/R+ZxyGDLOnhFj3hC5bbiq2z8IHQfYXl8bHFw8BcSSaYX3zc57T9Rv+RUPpr1o
	 UyM6jKSLr/lJOfS+cIQn9I9YmI6yVeNgXIRzcyMmB++wHUOVOPhKUZp9xOZoJeUhjh53w
	 +AfPKjHwC0l1FlhAZaZ3Cui8Qp6DM/7Ss0Tt2TWzK/XT7MdmcSeagPTRNKIs706M45w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G2cVbxEw;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E82A606A33B
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E82A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G2cVbxEw
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso19964585e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1797151709; x=1797756509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JGPo1/p8feUP07U+T20X9v1PEmltsvuY7XfTP5KCmZU=;
        b=G2cVbxEwIeCU//GCfjK/vBixGfuXoJdZvOQgqWjP4F9j0VuHkDtR6hyzf0l1z9ED9D
         cG2zSuzcmoPJudolLyAthvEeeE7ndpgK1hmmZBZ5YRMmppLI2mXiNwiFXRZJ8ANf6dp+
         cbMCGCwed9xuGdgkHuun3l3KT//aywREdHxGrl1FxyYXef7dC4Gpsb3zxKOPPwAmzR52
         i2yAbU/j63LSYV0agXorltO12o9g5MtDCo2EIM6XmMANJTszYKqkNUCiO4xmwv/1M8kA
         XBT72Tu2tI6XsdTngwsw3Ia2oD/vQee5eUMzPAzkjgV1JsR8uIvJZi2jYefnafEi8QvB
         g0hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797151709; x=1797756509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JGPo1/p8feUP07U+T20X9v1PEmltsvuY7XfTP5KCmZU=;
        b=H0pXr9r1V33eO1dsHqYRGldxLZJWI4tPLCVYxlgZ1HORSAR5zRZRwdsTIsxyeHo1lI
         NKWebROv9N2XKDJ8C5pPfCapU+g5Pa9wr0xWTmVogFrLaZ3jBfrbk/hFlytrTrvmzqZP
         T1epdT6Gf9yISRIOOG39HwlTwXIMxPsrrqqcWJvm2tvkHSYDwVJOyWifuHbP0I93IEy9
         UpXg0ZDo2pDysPelH3cs/v5liTZn6HZmI7EDk6Fck0xtSozC92t/zy0nqxJ80iCDU4pE
         SxjDzgC2zUPXCeGnlzhOZMgNbaDcRPk4lnheeyrNmW+WuodI3ptQkmH6I25corGSZBXu
         f5kw==
X-Forwarded-Encrypted: i=1; AL+hErG5FlXdnumJgY5Mhjm6MY6Le86nm7F0CFHm9z12Ee72/dbNmB8aCLrLsZmniMz4WwvWWr+8siBbbUKVs6w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xIAKFg1tXKtRB2DVpcRnK+r7N9T/GoFXaiI4JNFs6OJQnpm/g
	59kA4QNKrzhSsd9guDBMC2FdM6GtctNqLl62z9oPkgaH33Kqq3TlPjd5yOGZMEQIGow=
X-Gm-Gg: AZFdTZeX9EqjVq+6qBxMVPdQQTlID7f1JphEvtMq/5SSmyryFjmmJLgguOk+O5CW1d7
	jisahcQ/h9UgOXNgIvfOVg1DJm67Zg7I0uckLTiiyV8ivS4BXsRduvYkkocx7Vs87mjuwCsJ1DC
	2yy/fEnPj8CMobe9ZVcp4Gca/eYJYH2wUoI3UM+in8yVWJSuzdnX6gc+6Jzwb2Ojnz4g67vCHBV
	G9cnYHu2XX+LNjQgGQ+jfy7M45r9DSZpDu3Rvy9CXDHnDcu+4YZ7wMXeZd0ARbV5rXa3WhtHDkX
	u559GygClrlKUu4UQN2/ehO2SwhiXOOPE0AN82T2RlhwZbbzH2cMrwN7gzZfHvH26nHG+Zhv9SD
	gLfBQBOXT3hoqHpO8z3ohjPWX73MEuKlTLwgkaqZFHEPnaDpwNl4NC4UFhGDBwu6WxIuB1O2Sfr
	VMBkUbUIMv/JqY544rfPR94zXKcMlSlj7xcDxvakE86+zy8g/zGrHkocayXr3NTobXKprppSioT
	HXMQP7Ig9ifVHLz7EtU343gnqQZRHYDnsFuN4kFDq8nEreH+TbNkf1drE+6AJA7O+ImmWUQD6t/
	RoeMMeFtOZ5pNyrGV0o/XQFrOhgrEl1gRLvvSCrHpHz5cg8CVE77S2capSe3+en4PvjbvxIP56E
	RxUSnpuno6N7r8ks+Z7QF9raqHQ==
X-Received: by 2002:a05:600c:34c8:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bc34d87addmr59112315e9.26.1797151709622;
        Sun, 13 Dec 2026 00:48:29 -0800 (PST)
Received: from aerith (host86-135-109-125.range86-135.btcentralplus.com. [86.135.109.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d82f1a9sm2448125f8f.59.2026.12.13.00.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 00:48:29 -0800 (PST)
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
Subject: [PATCH v11 3/3] sched/uclamp: Fix race condition leading to imbalanced uclamp_rq
Date: Sun, 13 Dec 2026 08:48:20 +0000
Message-ID: <20261213084820.388080-4-qyousef@layalina.io>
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
 kernel/sched/core.c  | 22 ++++++++++++++++++----
 kernel/sched/fair.c  |  8 ++++++--
 kernel/sched/idle.c  | 19 +++++++++++++++++++
 kernel/sched/sched.h |  4 ++++
 4 files changed, 47 insertions(+), 6 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 06bc570ebf243..04628560e623d 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1971,10 +1971,25 @@ uclamp_update_active(struct task_struct *p)
 	 * If the task is not yet RUNNABLE and its task_struct is not
 	 * affecting a valid clamp bucket, the next time it's enqueued,
 	 * it will already see the updated clamp bucket value.
+	 *
+	 * Skip tasks that are not queued on rq, or have already been
+	 * decremented by delayed dequeue or CFS bandwidth throttling, or are
+	 * deadline tasks (a task that missed uclamp_rq_dec() during the
+	 * static-key race can be boosted/switched to DL with a stale active
+	 * flag, and DL doesn't update rq uclamp); clear the stale active flag
+	 * instead of decrementing a potentially reset rq.
 	 */
+	if (!task_on_rq_queued(p) || p->se.sched_delayed ||
+	    task_is_throttled(p) || dl_task(p)) {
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
 
@@ -2126,15 +2141,14 @@ static void uclamp_post_fork(struct task_struct *p)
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
index 09ed032fae31e..789f967dec9e4 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6966,7 +6966,7 @@ static inline int lb_throttled_hierarchy(struct task_struct *p, int dst_cpu)
 	return throttled_hierarchy(tg_cfs_rq(task_group(p), dst_cpu));
 }
 
-static inline bool task_is_throttled(struct task_struct *p)
+bool task_is_throttled(struct task_struct *p)
 {
 	return cfs_bandwidth_used() && p->throttled;
 }
@@ -7979,7 +7979,6 @@ static void check_enqueue_throttle(struct cfs_rq *cfs_rq) {}
 static inline void sync_throttle(struct task_group *tg, int cpu) {}
 static __always_inline void return_cfs_rq_runtime(struct cfs_rq *cfs_rq) {}
 static void task_throttle_setup_work(struct task_struct *p) {}
-static bool task_is_throttled(struct task_struct *p) { return false; }
 static void dequeue_throttled_task(struct task_struct *p, int flags) {}
 static bool enqueue_throttled_task(struct task_struct *p) { return false; }
 static void record_throttle_clock(struct cfs_rq *cfs_rq) {}
@@ -8021,6 +8020,11 @@ bool cfs_task_bw_constrained(struct task_struct *p)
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
index 9485b98aecd33..1c9b7046474d8 100644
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
 
@@ -3812,6 +3814,7 @@ static inline unsigned long cpu_util_rt(struct rq *rq)
 #ifdef CONFIG_UCLAMP_TASK
 
 unsigned long uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id);
+void init_uclamp_rq(struct rq *rq);
 void uclamp_rq_inc(struct rq *rq, struct task_struct *p);
 void uclamp_rq_dec(struct rq *rq, struct task_struct *p);
 
@@ -3922,6 +3925,7 @@ uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id)
 	return SCHED_CAPACITY_SCALE;
 }
 
+static inline void init_uclamp_rq(struct rq *rq) {}
 static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p) {}
 static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p) {}
 
-- 
2.53.0

