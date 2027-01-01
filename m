Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806864;
	b=3rt+UntlBy/D5VYKSbuZUezptNd88PrPjmR0qaOJgqF3aUzIpGzzwz2zVdCKF5sz3TkK
	 XbMwAu+RoRgsG638iGCew76yjhFDV4byd79Qb5lWvR1Mb81WcorIn7ht/ogM8UTfdUAEr
	 LuP+t1VgNN0C7/k3DctaVjkpS23HR/14eFuKa1Jq65r7z+o5DPmX695g5e/sUUi2IExEd
	 lCK8QtUD8qVIjE9q7jYZokaB0lorjfV8ZHtCVYJIIYwzTk5xPgOj9KoytIUFDO3Mqgl9j
	 oxDwvM1hedOyN7TXH67bJQNDpq14sBhhuek4eGu376371OfhU3tBIrFb/DylJi3/kiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806864;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=pbp4DKufxtnwVCvBvkkkfvhSuGVQcB0gMeyj1RABmxs=;
	b=KC5B7dYZlUOWsTbANExD6Xbmht53yPNQmSd1M/JGLWblK67SqVkIU1J1CVvl0F6dUzuv
	 BPTdYa93STP9+hEUuSRxinI81EdLut0Io/G6wbN/lMsUdD2csyw8UiXDxU0ScysAFqc7V
	 /Lix+3k2yh08rqNEYUgP0g3O33w3G8pJ/8VziCEd+yBBbH+tBY3Fg5qxU3wvVYcJok7r/
	 GcEonVWIxMRjH4JtACbIwQ0IaupoqzC6Bu8OScjITG4wOnhMl1lJ/v6YRSP26oO5HTWwH
	 Kj7NJwNYx+4jIpKRQ7vxYjEdZDX0q+r2Sbz4dfO0bY1UXoLu9lrjC4E+Hi+MNmdjfQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cuc.edu.cn;
	spf=pass smtp.mailfrom=cuc.edu.cn;
	dkim=pass header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=XkAiIQJt;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E5A606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 12:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E5A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cuc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cuc.edu.cn header.i=@cuc.edu.cn header.a=rsa-sha256 header.s=default header.b=XkAiIQJt
Received: from zyh-syzfuzzing.b903.lab (unknown [36.112.162.225])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f34ffdb;
	Fri, 1 Jan 2027 20:34:09 +0800 (GMT+08:00)
From: Yihuai Zhang <ptilopsis@cuc.edu.cn>
To: Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: linux-kernel@vger.kernel.org,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Yihuai Zhang <ptilopsis@cuc.edu.cn>
Subject: [PATCH] sched/deadline: Avoid forwarding re-armed timer in dl_server_timer()
Date: Fri,  1 Jan 2027 12:34:09 +0000
Message-Id: <20270101123409.900929-1-ptilopsis@cuc.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2d13e48c903a2kunm9a1a0aa7ae25c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQh5LVk1ISRhNSUpMHk8ZGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlITVVKSklVSk1JVUlJTllXWRYaDxIVHRRZQVlPS0hVSktJSE
	5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=XkAiIQJt5QViG+S2kExYjWehRfFYWa6mrMP3xsrdsRXhAo9jU5gHsRv8AeJG5hwndF4YPg/bMFFNpw5iRHvy1nLJnHDXUoTGniLfdYSZTcJEja8+l7v8mU/dxIcfslrt04qm22EkD/G38Pc6x1k158Q5L3s4dfX7Vwn0SyzMEfE=; s=default; c=relaxed/relaxed; d=cuc.edu.cn; v=1;
	bh=pbp4DKufxtnwVCvBvkkkfvhSuGVQcB0gMeyj1RABmxs=;
	h=date:mime-version:subject:message-id:from;

When a deferrable dl_server timer expires, __run_hrtimer() clears
timer->is_queued before invoking dl_task_timer() -> dl_server_timer().

Inside dl_server_timer(), rq->donor->sched_class->update_curr(rq)
propagates elapsed runtime into the server via update_curr_dl_se(). If
that depletes the server's remaining runtime while deferred and
throttled, update_curr_dl_se() calls hrtimer_try_to_cancel() (which
returns -1 because the callback is currently executing), replenishes a
new period, and calls start_dl_timer() -> hrtimer_start(), setting
timer->is_queued = 1.

Upon returning to dl_server_timer(), dl_defer_armed is still set and the
newly replenished deadline satisfies the forward threshold, causing
hrtimer_forward_now() to be called on an already-queued timer and
triggering WARN_ON(timer->is_queued) in hrtimer_forward():

  timer->is_queued
  WARNING: kernel/time/hrtimer.c:1099 at hrtimer_forward+0x1e6/0x270
  Call Trace:
   <IRQ>
   dl_task_timer+0xdbd/0x2b50
   __hrtimer_run_queues+0x4b7/0xa00
   hrtimer_interrupt+0x43c/0xa40

Similarly, if the server transitioned from zero-laxity wait into
idle-wait (dl_defer_idle = 1) and re-armed its timer during
update_curr(), falling through would prematurely call dl_server_stop()
while hrtimer_try_to_cancel() cannot cancel the running callback. In
addition, the timer can be re-armed by another CPU holding rq->lock
before dl_server_timer() acquires rq_lock.

Check hrtimer_is_queued(timer) after acquiring rq_lock and again after
update_curr(rq), returning HRTIMER_NORESTART when the timer has already
been re-armed.

Fixes: e636ffb9e31b ("sched/deadline: Fix dl_server time accounting")
Fixes: f5a538c07df2 ("sched/deadline: Fix dl_server stop condition")
Cc: stable@vger.kernel.org
Signed-off-by: Yihuai Zhang <ptilopsis@cuc.edu.cn>
---
Observed during customized syzkaller testing on mainline 72b3a0e6557f
(x86_64, CONFIG_KASAN=y, CONFIG_PROVE_LOCKING=y). An LLM assistant was
used to help craft the standalone stress test and draft the changelog;
all changes were manually reviewed and verified across fair_server
runtime/period reconfiguration and SCHED_FIFO / SCHED_OTHER handoffs
under QEMU/KVM with panic_on_warn=1.

 kernel/sched/deadline.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc..6af464061828 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -1269,6 +1269,9 @@ static enum hrtimer_restart dl_server_timer(struct hrtimer *timer, struct sched_
 	scoped_guard (rq_lock, rq) {
 		struct rq_flags *rf = &scope.rf;
 
+		if (hrtimer_is_queued(timer))
+			return HRTIMER_NORESTART;
+
 		if (!dl_se->dl_throttled || !dl_se->dl_runtime)
 			return HRTIMER_NORESTART;
 
@@ -1282,6 +1285,14 @@ static enum hrtimer_restart dl_server_timer(struct hrtimer *timer, struct sched_
 		 */
 		rq->donor->sched_class->update_curr(rq);
 
+		/*
+		 * If update_curr() depleted the server's runtime in background,
+		 * update_curr_dl_se() already replenished a new period and
+		 * re-armed @timer via start_dl_timer().
+		 */
+		if (hrtimer_is_queued(timer))
+			return HRTIMER_NORESTART;
+
 		if (dl_se->dl_defer_idle) {
 			dl_server_stop(dl_se);
 			return HRTIMER_NORESTART;
-- 
2.34.1

