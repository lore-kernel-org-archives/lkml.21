Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870406;
	b=FgCsg+Afr/uLcMMJYIZm8FIFoP8GH+vGipZdiFtim+wv5p6Dz57pH6i+9eCwMwgKU6Zg
	 TzoDBTDSp2IXOshoSohvwGrQScZBK4B1BK7CK/SJebVGtR0xg/UWcXJs5ycrHyWakAdz1
	 3m+7/XU4HihchY8PDAnhgsp90Igd/nfpnxGc0/dqG3QXZveYYH25lwaRrvjcLzZVmbIAQ
	 7Dd0VYmccEEjj1Qhk4JL/zhHeutmDaqxhHTED8JUwDIcFGptAdGaqF97Ffnq1FF6TvmYR
	 BQ/sASxAp4bYxkG1gOefBYlmNPDFhtKTjXPrNuYR53vYMQ5yulAqxnG8JAN79Xbsz1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870406;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DCHGYQu4h8ViZBZr4HfG6WeQwcRsOZECvhAVZafh2Z8=;
	b=uQl0Y9KMmQptGOJTWdiGwBfZqGuKkzJte28P0kVka+GhxnOmrx+h6XXss+bxghfwX/9F
	 wMvDBfvq23Jm7vesGQXhYx+xF2eZsoQVrcqUvwJ3oYhSBvZaFKLrfmpZs2Rb7g2vVFyO8
	 CqVMDAN2+BFBHyDg3k54q6Zui7KnbW/PvfeU3d25G3xMPJLPuucda/KsAv6l+mpmZilVG
	 6pmJuq4awdrfNHR+bwnUVM008VuA6jIK/KadwOOiXL4GUH2O4W7Kx9KfYUQ/2CnAu+Av7
	 vIfZsMSIiaxXjjkdK1CMxYYan68q2ZHpr37e7VBcCDuh+00+Uie0v3tQ4WYAyabSMHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SEYGMOLn;
	arc=none smtp.remote-ip=192.134.164.83
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B566606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 16:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B566606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=SEYGMOLn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=DCHGYQu4h8ViZBZr4HfG6WeQwcRsOZECvhAVZafh2Z8=;
  b=SEYGMOLn8gk4EGZaP1pXc8jdUi3JHcXZZHzcQLvgUpQp0zNEVbqzELqT
   5gT6phLDEDPq0B/XMi35UuD3JSFiQWECizaSf3wufT8DP9kNQD5zYAPNl
   xStNkaSdEnn5gFjcqla+MqIF/I4FJEFFDWy9gtJUaH80XJXtW7auhAySQ
   Q=;
X-CSE-ConnectionGUID: UEen2z+tQNqN8J0nimzHEQ==
X-CSE-MsgGUID: WoR5LjpbR+6kPlhXyfKrfA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=keisuke.nishimura@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,118,1794870000"; 
   d="scan'208";a="311513648"
Received: from nr-lil-536.grid5000.fr (HELO gros-91.nancy.grid5000.fr) ([194.254.60.35])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 17:26:42 +0100
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
To: Tim Chen <tim.c.chen@linux.intel.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>
Cc: Keisuke Nishimura <keisuke.nishimura@inria.fr>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] sched/cache: Fix incorrect accounting of throttled tasks in llc_counts
Date: Mon, 21 Dec 2026 17:25:11 +0100
Message-Id: <20261221162510.429809-1-keisuke.nishimura@inria.fr>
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

When throttling is activated, a fair task in a runqueue may be
!p->se.on_rq.  In the cache-aware scheduling, llc_counts tracks the
number of tasks preferable on the LLC. When updating llc_counts,
account_mm_sched() does not check p->se.on_rq, so llc_counts is updated
wrongly when all of the following happen:
1. On CPU0, current (p) runs out of its bandwidth and is dequeued by
   throttle_cfs_rq_work(), but is not switched out yet.
2. Before p is switched out, the period timer on CPU1 calls
   update_curr() for p.
3. At that point, p's preferred LLC has changed.

Consider the following situation where LLC A has two LLC-preferable
tasks (p and the other):

  CPU0 (current = p)          CPU1                         llc_counts
                                                           [A]  [B]
                                                            2    0
  throttle_cfs_rq_work()
    dequeue_task_fair()
      ...
      account_llc_dequeue()                                 1    0
    resched_curr()

  /* p->on_rq == TASK_ON_RQ_QUEUED, !p->se.on_rq */

                              distribute_cfs_runtime()
                                update_curr()
                                  ...
                                  account_mm_sched()
                                    account_llc_dequeue()   0    0*
                                    p->preferred_llc = B
                                    account_llc_enqueue()   0    1*

  unthrottle_cfs_rq()
    ...
    enqueue_task_fair()
      ...
      account_llc_enqueue()                                 0    2

The updates with * should not occur. The resulting counts are (0, 2)
instead of (1, 1).

Check p->se.on_rq before updating llc_counts in account_mm_sched().

This issue was found through random testing. I used coding agents to
help write this patch.

Fixes: 46afe3af7ead ("sched/cache: Track LLC-preferred tasks per runqueue")
Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
---
 kernel/sched/fair.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ea90e0c3d0ce..38b84437b350 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1929,8 +1929,12 @@ void account_mm_sched(struct rq *rq, struct task_struct *p, s64 delta_exec)
 
 	mm_sched_llc = get_pref_llc(p, grp);
 
-	/* task not on rq accounted later in account_entity_enqueue() */
-	if (task_running_on_cpu(rq->cpu, p) &&
+	/*
+	 * Task not on rq accounted later in account_entity_enqueue().
+	 * Check p->se.on_rq too, since throttling can clear it while
+	 * p->on_rq remains set.
+	 */
+	if (task_running_on_cpu(rq->cpu, p) && p->se.on_rq &&
 	    READ_ONCE(p->preferred_llc) != mm_sched_llc) {
 		account_llc_dequeue(rq, p);
 		WRITE_ONCE(p->preferred_llc, mm_sched_llc);
-- 
2.34.1

