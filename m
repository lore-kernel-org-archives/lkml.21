Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918677;
	b=FQpaoGYgBPcDl6ddupMLO05tioUKYgoDjur1gTxVgezc/0y7oD/pRYwC+eRtFKKe5N6l
	 CqNqmhZqZn3892oyUa/2zkT2/yUsBZeU/g2ym81A2MdBfXuDVL4djlVDgRT1ZZs65a4WW
	 9+fjQ5Oy76TeYhv9wHjd4BkYSUWuSU2gVFDwuGEi7mdleFOVG2a5pWFpFZZ1oQnVlQvfg
	 8jFuz9UnDfFfWdRUEl+CZcEgAdcP32aAQW2Bn6uKzfmt18nuZxurKj3Ns410O1JymDr6B
	 +25WNbjGnpVRZrMg5pZDirOs4zd6qvYZtDnTLLjscgmZGTLuhTLoFVuh0tTB8o4ByNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJATjg6ZlAjI8q4NyDnHHcpGiEJDPmNKYW203u45Az4=;
	b=LnggUxUGGK6hwcRvFgJ+5TMaO9OzGw1fye0mFwxv4cRnB6aHasCAyP5gGzab8vRNFfnq
	 aDMUvgJHFu7fIUHdYlxPo89sXykhkXbdhKcjg5aEtSljEg6X/TB0DA3/pGfqCq6VidQBq
	 +ZT0NYscOotGMzn9MC811dT0XpZP+SzFBlW/mFkKyRzo2HECPwu0ILkXda8YswyRrdGP1
	 RXV93aeJqIvHI72Fwk+/ZqJK7Ffep4p2Qa4cGqkiJ5/xrm/5i5A4UPss5HJl2MuAnw5KT
	 F9HrlZnyfE6DhZqsUJEdQED4VZAQaCQc/8zKeXBY1Mn1FFcFVPWrrmbbXw6b9eM/9Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=layalina.io;
	spf=pass smtp.mailfrom=layalina.io;
	dkim=pass header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Wdn7n9tH;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEFA606A338
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 02:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEFA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=layalina.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=layalina.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=layalina-io.20260707.gappssmtp.com header.i=@layalina-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Wdn7n9tH
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a3517554f7so83995295e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 18:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=layalina-io.20260707.gappssmtp.com; s=20260707; t=1795918676; x=1796523476; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJATjg6ZlAjI8q4NyDnHHcpGiEJDPmNKYW203u45Az4=;
        b=Wdn7n9tH98PYV1pk7HC3Q+6wIMi/UxWQmyOVgKOr/yuqNhzX2/DauRRJtrwzmYrHXi
         0javtF1zwsVnNwUBx5324AEYcR03+7kTpbeD+PrPjkZAxeLif4FsOGJPrzTeEknLuBBB
         UzJJtDjvdIRtJ+vZCDM3qbNONwpjD1ntXRtGkb6hFY42UAyH0df/c7BQoRTqMi4XATAl
         j3HrZusMn+M3D/j64EE1087VBZnOjEyt2fGBc8JNFN6K+4KsemyvoIGCd2X4hE399sIe
         KGyy3xuPGhTd5/1GRUhSXPR0SyKZxxDaTH7rpEpUTeYn3SCzFOJgxvM0AiHZQ+e8ufg1
         588Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795918676; x=1796523476;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJATjg6ZlAjI8q4NyDnHHcpGiEJDPmNKYW203u45Az4=;
        b=UvwdLPJFTVEkfqaBHcdPwZ8HD8wN5DI4vWQEpBmaZW325jEAijV167y5vS/KZMzSk7
         l1XG3DpWLJJJXw/SvQAY3puLL3H13gAPfS/V6yzIN1c0F0H29PwrXaX9K9BzeQNMtUyU
         W7GkJLkBP0ZbjSv73Ln7F4HzRNL4ghY6HH8GkdAn1f9nEMSHEfofa/jqbuOSXVeqmv9i
         y1YTbOv58ostn/p0YNPwyDlZVOLrusErEEoi42nJBo5Viu0b6CwVNF4b0KgRSAlj5wE4
         trT0dansCFZYzTb0zI2NPLm3OiGsDaxxMjyK4QhjuMd41Kei0POqOONPh6PLc8nKDaV3
         BVIg==
X-Forwarded-Encrypted: i=1; AL+hErGhT0HygIrJPUl40FARctUE/QLJzdkFcTcEFJ8JKfBaz25T1w4HPZ8+jtgfzXphRCgEMJfl8NIFoUWqAUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BZ3PRRLzpMVIzIiCB6qbg5GRtyy0WJU/VOTr8F4hLOGmGzTE2
	hYG1o02tLmnOca/K0WSzPjrRp1dgqsakFvG5a+z0R8PJkkHeWNRfchLFNOk0o3ls3TY=
X-Gm-Gg: AZFdTZfnjE8zQySIOdUX5MAg0maO2vJ0smUJOYhM14L7+99etigOpe725pJ9eqi/CL2
	leeGVfx+UTQ9eZQabONIJlg5XqgQz3QeSnY0faeLpRt3AgPy8kxs+yvZzfR+rWfuJK4Kgf4+i84
	0WJElmmDxrNo8PoLlO6htTlL1++9tz9uGP6+8ZkfgrQlRkdqfr4QtlLbGhPErDxu6ML9w/yi9ut
	hgvDpKxrnUSBia79XnTkckNslNmaj8Ru5EUyWpoFNt0yYxBSHeilYnYkfpIaMHSB1OOJC9nsiDg
	3mUPBzMp/pGYki0LWfbgXTwAoMg545EOpiZWG530knWTxL2Euu6a21G8/MBY++/E/pKR+lj5VHH
	7tzbkPpiV+gDZgmHdPhrXHbtXnBYQ0NAqR3xJIKJmkr6X8MP/PeKdCT6IABo0plc8zYhr+qh4tp
	b7/r1ARl7JCcGmQbVFLWtq+OTp+ktGYf6BjvyTXD5PxtjJ8UMJtTK5+/BTYG6SfHk3anJokbp+S
	4Zn+ZADYzsaFDQJQEPamHSp2+OHT+2dOxPTFWO10z5x5rfOEFwmK8ctKd3ebnGh3tmI2NwvLFSv
	Fxk1SPrlNFeuQCHWo0RQ+pbDPSakTXbNXE3LgiutYgxSBHMpHDU+UKPNAWVuq24t7pweI+CAdeP
	gnLW3BgaV
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr663974085e9.10.1795918675847;
        Sat, 28 Nov 2026 18:17:55 -0800 (PST)
Received: from aerith (host109-153-232-219.range109-153.btcentralplus.com. [109.153.232.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884a15absm750281535e9.9.2026.11.28.18.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 18:17:55 -0800 (PST)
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
Subject: [PATCH v8 3/3] sched/uclamp: Fix race condition leading to imbalanced uclamp_rq
Date: Sun, 29 Nov 2026 02:17:48 +0000
Message-ID: <20261129021748.8707-4-qyousef@layalina.io>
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
This can happen if uclamp_update_active() is called for a sleeping
task with a stale uclamp[].active flag. Fix this by skipping the reinc
for tasks that are not queued and resetting their active flag.

[1] https://lore.kernel.org/lkml/CANDhNCqyXsZ6G77z+9s=rTO6BZifRG9+hVxMTah+tAv6pB6h3w@mail.gmail.com/

Reported-by: Wei Wang <wvw@google.com>
Fixes: 46609ce22703 ("sched/uclamp: Protect uclamp fast path code with static key")
Signed-off-by: Qais Yousef <qyousef@layalina.io>
---
 kernel/sched/core.c  | 18 ++++++++++++++----
 kernel/sched/idle.c  | 19 +++++++++++++++++++
 kernel/sched/sched.h |  2 ++
 3 files changed, 35 insertions(+), 4 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 770fa669e8494..349fc2c567f66 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -1971,10 +1971,21 @@ uclamp_update_active(struct task_struct *p)
 	 * If the task is not yet RUNNABLE and its task_struct is not
 	 * affecting a valid clamp bucket, the next time it's enqueued,
 	 * it will already see the updated clamp bucket value.
+	 *
+	 * Skip tasks that are not queued on rq; if a task missed
+	 * uclamp_rq_dec() during the static-key enabling race, clear its
+	 * stale active flag instead of decrementing a potentially reset rq.
 	 */
+	if (!task_on_rq_queued(p)) {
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
 
@@ -2126,15 +2137,14 @@ static void uclamp_post_fork(struct task_struct *p)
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
index b5ccb60ebe8ab..f6ff4e78fce0e 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -3811,6 +3811,7 @@ static inline unsigned long cpu_util_rt(struct rq *rq)
 #ifdef CONFIG_UCLAMP_TASK
 
 unsigned long uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id);
+void init_uclamp_rq(struct rq *rq);
 void uclamp_rq_inc(struct rq *rq, struct task_struct *p);
 void uclamp_rq_dec(struct rq *rq, struct task_struct *p);
 
@@ -3921,6 +3922,7 @@ uclamp_eff_value(struct task_struct *p, enum uclamp_id clamp_id)
 	return SCHED_CAPACITY_SCALE;
 }
 
+static inline void init_uclamp_rq(struct rq *rq) {}
 static inline void uclamp_rq_inc(struct rq *rq, struct task_struct *p) {}
 static inline void uclamp_rq_dec(struct rq *rq, struct task_struct *p) {}
 
-- 
2.53.0

