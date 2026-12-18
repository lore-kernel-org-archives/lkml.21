Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628316;
	b=aQlBcNFGKWtz+l5dYE8TscY29VSFnlAZzLsPIuvjte7mgfwIisOP6bTP8LqSpwrQpAPX
	 TCeZKuQSDPwoAMbJR8+Ne2l4NoQmpQZd/7p/H7Kybgd+ebqAOdgt0l2+HPqP2dMdGZmOV
	 CpA5qwsRjJbLJW9h6R25eT+eJsTas0o8ui1x/FMCDqaLj70OPo3E33f2+fjiEgoZ26k4Y
	 vL1AuP+QZ4MO/GSvyaWHuP7ntW27KXzzThpib4spFXt6ZDWZpcHZ3abx0cZXObKWNjDBo
	 lamjbJGcYTOEUbuOv5+/Ezt4eYjWi+BoW9T8zdix76zYhQ8jAjEHzzDOTiPCLWMWsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628316;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nlm/9LppKXi104OddjyseKtybFod5Uad7bKLV/Ta62k=;
	b=f1DCFu/ispdkq6v5ze1R39NFX8Pl/vrpx3C+r7IL17UWq2jJFAO8Elw3dz7WzbspQZdE
	 ygUy1VCPQKoys6okFdXj+LGKR+X5P617mkbj0TfZh2pvi0bzhh5jC0OBzimwy4VxRwGBH
	 UruQUWLtElTIEgkAbmL1WFiX7+nzGA07Pi8DaMvvhagxm46TKX9oWVAW71XRDL53o+Z9W
	 XQZR3ZjhuVl0CwJmuzsLdoKUrEBsBseNryMd0yXfNs3koMZXxE+rE/bdZmhoupAJTOIby
	 mKSGNOfJiAlb+/AfJQ2P9FYor0R2bGLXAc/BOAO7xKLE6Pf7AXfCO1+iUiWFwDVJU3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tfrKuR+S;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E69606A6A1
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E69606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=tfrKuR+S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628313;
	bh=nlm/9LppKXi104OddjyseKtybFod5Uad7bKLV/Ta62k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=tfrKuR+SwTNxsMgcMx37K82XI81GgFLUlyZvr3TbMBX1tR7DdcHV2fBgRRnlCt7et
	 0cmm6/EFQ1LeFBvIpCS+CbxhZ9in584cz/nZZxnEX13kEcQhLZ/Hi+GZeHBFBMlPFO
	 HtkNrEEdnfqg1Yeb3y+Mz0S3rqoj5ROsx1SM86fOyCYYZNCueNd6A/cn+12DujwBwR
	 012ezFCgg/jG15ZA8hBAby2ekCDCv9xgUjFsjraGjcioECvOCYvfPzPHdhalosFwVu
	 gkJzbe9FqlUl89xR3YUUbMn2E6VItCGg48Q8CfWqWkPI9j/iZsfEJnOcKmJGnMrh6Y
	 f7JtTkaA0ZlHQ==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMF4P0pzhTB;
	Fri, 18 Dec 2026 16:11:53 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 05/14] sched/deadline: Restore the owner's period at a deboost out of the class
Date: Fri, 18 Dec 2026 16:11:42 -0500
Message-ID: <3791cb92a910218087b8e2488b271332bb16e309.1797623146.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
References: <cover.1797623146.git.mathieu.desnoyers@efficios.com>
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

A task that leaves SCHED_DEADLINE keeps its runtime and deadline, so
that leaving the class and coming back gains nothing. Commit
a649f237db18 ("sched,dl: Fix sched class hopping CBS hole") did this.
The bandwidth of the task also stays in total_bw until its 0-lag time.
At that time, inactive_task_timer() releases the bandwidth and clears
the parameters of the task. It keeps the deadline and the start of the
period.

Such a task can hold an rt_mutex. A deadline task that blocks on the
lock before the task's 0-lag time boosts it back into the class. A deadline
task that switches to SCHED_OTHER while boosted also stays in the
class. Either way, the task still has deadline parameters of its own
when the deboost takes it out of the class.

A boosted task is not throttled. When it runs out of runtime,
replenish_dl_entity() refills it from the donor's parameters. Its
runtime and deadline are then the donor's. "sched/deadline: Restore
the owner's period at a deboost in the class" saves the task's own
values at this first refill. The boost is then "held" (dl_boost_held).
At the deboost, dl_deboost() puts the values back.

dl_deboost() only runs for a task that stays in the class. At a deboost
out of the class, switched_from_dl() calls task_non_contending(). It
computes the 0-lag time from the donor's runtime and deadline, with the
task's own dl_runtime and dl_period. The bandwidth then stays in
total_bw too long, or would leave it too early. Until it leaves,
sched_setattr() refuses new deadline tasks that would fit, with EBUSY.

Fix this in switched_from_dl(), as dl_deboost() does:
- After a held boost, dl_end_held_boost() puts back the saved deadline
  and runtime. If the task's own period has ended, it starts the next
  one instead.
- A task with no parameters at the first refill has nothing saved. If
  it got parameters later in the boost, start a period of its own. Its
  0-lag time is then now.
- A task that slept while boosted, after a refill, armed its inactive
  timer from the donor's values. Cancel that timer, and compute the
  0-lag time again from the task's own values.

The task can leave the class this way with its own runtime used up.
If it comes back before its own deadline, a check in
enqueue_dl_entity() throttles it until its next period. The deadline
series added that check. This patch adds that case to its comment.

The Sashiko AI review of "sched/deadline: Reset the deadline and the
runtime with the parameters", in the first series of deadline fixes,
found this bug.

Two cases of deadline_bw_test, added later in this series, test it:
- deboost_out_asleep_after_refill: the owner sleeps when the boost
  ends, and its own period has ended. Without this patch, its bandwidth
  was still in total_bw after the boost ended, in every run.
- deboost_out_after_donor_refill: the owner runs when the boost ends.
  Its bandwidth must still be in total_bw right after the unlock. It
  passes without this patch too.

Fixes: 2d3d891d3344 ("sched/deadline: Add SCHED_DEADLINE inheritance logic")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 888f8c085279..3fe940badb25 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3533,7 +3533,8 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 	 * Such a task can wake up just before its deadline, when
 	 * update_dl_revised_wakeup() leaves it no runtime. It can also be
 	 * woken or requeued after sched_setattr() left it no runtime, or
-	 * deboosted.
+	 * deboosted. It can also come back to the class with no runtime
+	 * left.
 	 */
 	if (!dl_server(dl_se) && !is_dl_boosted(dl_se) &&
 	    !dl_entity_is_special(dl_se) && dl_se->dl_runtime &&
@@ -5437,6 +5438,19 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 	 * it before task_non_contending(): a release there clears it too.
 	 */
 	bool boosted = !p->dl.dl_runtime;
+	bool held = dl_end_held_boost(&p->dl, false);
+	bool own_period = held || (p->dl.dl_runtime && p->dl.dl_donor_refill);
+
+	/*
+	 * After a refill from the donor, the runtime and deadline are the
+	 * donor's. task_non_contending() would mix them with the task's own
+	 * dl_runtime and dl_period. So give the task values of its own first,
+	 * as dl_deboost() does. After a held boost, dl_end_held_boost() above
+	 * has put back the saved ones. A task with nothing saved starts a
+	 * period of its own. Its 0-lag time is then now.
+	 */
+	if (own_period && !held)
+		dl_start_own_period(&p->dl);
 
 	/*
 	 * task_non_contending() can start the "inactive timer" (if the 0-lag
@@ -5471,6 +5485,18 @@ static void switched_from_dl(struct rq *rq, struct task_struct *p)
 		if (p->dl.dl_non_contending)
 			sub_running_bw(&p->dl, &rq->dl);
 		sub_rq_bw(&p->dl, &rq->dl);
+		/*
+		 * If the task blocked while boosted, its inactive timer can be
+		 * armed from the donor's runtime and deadline. Cancel it, so
+		 * that the code below computes the 0-lag time again from the
+		 * values set above. If the timer handler is already running,
+		 * it releases the bandwidth.
+		 */
+		if (own_period && p->dl.dl_non_contending &&
+		    hrtimer_try_to_cancel(&p->dl.inactive_timer) == 1) {
+			p->dl.dl_non_contending = 0;
+			put_task_struct(p);
+		}
 		/*
 		 * Without an armed timer, nothing releases total_bw. Do as for
 		 * a queued task: arm the timer if the 0-lag time is ahead, or
-- 
2.47.3

