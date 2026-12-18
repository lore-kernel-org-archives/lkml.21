Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614213;
	b=c3fU4a+QzrjFTsw80u8IE1ODt8kgBzhvaFD/XCopxwV+EyR1OCeNU0bCkYgL1Y1xThI7
	 vd9oqsH3e+UZQykoUddQ9OKa99GZ/WSqK9RMvJX92O8164QA+B6MP2pyvc1aTEuGarQ6l
	 fFRzYfOTQjGHR+dFSodl8Y/gkPI32jMe03BvWGPKhAmIhPwr2zRR5OvcYBpaHRKKIJVLi
	 GPE541Zx/5kelKY6pP3ZNrTk8kipmijzM/BeOUbMrvuG2fGrGdRsLXHoJPX2jI22FCizd
	 QZPLVeRKucP+LoHriwjeaPsQ+LEhkuw6/mrHjU4TcPQgVBzAb+VMr2FXJ265E6c+J8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614213;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1HOXD8xQozf6STS53SVxzZDx82zdtWLzD5rpcX1XqnE=;
	b=AjRHsWJgbcGmipJ6OGd+idIjHVSzXTQ2GMsdsZuMNb+iXevK1tRvpi1Oy272+0mSSRhX
	 PXkppVoJK+HrwYxxmWJjNFS6Uv78MzTzxIy7NJimvhRCucu3A+NXCsa1ZL90hjCOHzH2L
	 dr4IOuymV5L9xLhSLBL/t5dfK0FFoUhtxUoAg6UM+zBlC7w4pFQ8V7OHzbQdGdTaqmsRy
	 oAGtSgcaYdJJyFUPsZGmL/3BXKA2xWJpJSzMj9x0aYg3m7SIJVUCg+xFW1uTEQyyM2vwt
	 W+CcK2DobuY3EJeR2znB0cRM2YzkxSTAxxRWm40n7jZ92JOMhhkbrWG4OJd/1GTcNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=peFtq9iZ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EDE9606A336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:16:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EDE9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=peFtq9iZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797614210;
	bh=1HOXD8xQozf6STS53SVxzZDx82zdtWLzD5rpcX1XqnE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=peFtq9iZCJqPoExCraca3XauN1zC3G7TJRD9x/joTAlgTZlFNUiQaU4+zWRNOTQlF
	 rl5HpOnw4IeIg/IE3smR1e2O6ef0ceOiEvNjhDFC/Y2+3AXoORL0L2VO3UJKnm199y
	 FZJgnWsTRn7BcwZy52tBR1xCA9kexGxkvysJ1pqoovwbfo+hJ/M+hYwAZD3E1S9bQJ
	 SDJ4eFpO5xC0jI3cqnBTfXy1K5IPXACYBBlkP1ZC7/WutzcHs5AWdIr1uILzvLj0+S
	 GWVda5emVSIGFHAQWMN6HuIRsZAWz8+Upl58XhOke58rvKFleMrbIlZV1ROj8RsxiB
	 2k9DJYCq8iL7w==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrZ820qWyzh65;
	Fri, 18 Dec 2026 12:16:50 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v17 37/51] sched/deadline: Throttle a task enqueued with no runtime
Date: Fri, 18 Dec 2026 12:16:29 -0500
Message-ID: <e0ff3a161c429695f1fa4e8ece6b9ee0addbc265.1797611987.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
References: <cover.1797611986.git.mathieu.desnoyers@efficios.com>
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

A constrained task that wakes up before its deadline gets the revised
wakeup rule, update_dl_revised_wakeup(). It cuts the runtime left to
what the density of the task allows until the deadline. The rule comes
from commit 3effcb4247e7 ("sched/deadline: Use the revised wakeup rule
for suspending constrained dl tasks"). A task that wakes up after its
deadline is throttled until its next period instead.

A wakeup just before the deadline gets neither outcome. With less than
dl_deadline / dl_runtime nanoseconds left, the rule gives a runtime of
0, and nothing throttles the task. For a runtime of 2us and a deadline
of 1s, that is about the last 500us. The deadline can also come from a
PI donor. A task that wakes up boosted after its deadline gets the
relative deadline of its donor, and keeps it after the deboost. Its
next wakeup just before that deadline then gets a runtime of 0.

The task is then queued with no runtime. It runs until the next update
of its runtime, at the latest the next tick or hrtick. A task whose
runtime ends between two ticks overruns too, but only after it used
the runtime that admission control granted. This task got none. It
takes that time from tasks with later deadlines, which could then miss
them. The task repays the overrun from its next jobs. A reproducer
ran on tip sched/core with HZ=1000. Each of its 148 such wakeups of a
deboosted task was queued with no runtime. The task overran by 48us in
the median, and by up to 101us. An update of its runtime came before
the tick and ended the overrun.

Fix this by throttling a task queued with no runtime, at the enqueue,
as the tick does. The timer then refills it at dl_next_period(). With
a deadline from the donor, that time is off by the difference of the
two relative deadlines, as it is at the tick. "sched/deadline: Keep
the debt of a task across a change of parameters" makes
dl_next_period() count from the start of the period.

Fixes: 3effcb4247e7 ("sched/deadline: Use the revised wakeup rule for suspending constrained dl tasks")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 4a917970a168..2c1c1e308172 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -3032,6 +3032,25 @@ enqueue_dl_entity(struct sched_dl_entity *dl_se, int flags)
 		setup_new_dl_entity(dl_se);
 	}
 
+	/*
+	 * Throttle a task enqueued with no runtime left before its deadline,
+	 * as update_curr_dl_se() would. Otherwise it would run until the
+	 * next tick.
+	 *
+	 * update_dl_revised_wakeup() can leave a task no runtime at a wakeup
+	 * just before its deadline.
+	 */
+	if (!dl_server(dl_se) && !is_dl_boosted(dl_se) &&
+	    !dl_entity_is_special(dl_se) && dl_se->dl_runtime &&
+	    !dl_se->dl_throttled && dl_se->runtime <= 0) {
+		struct rq *rq = rq_of_dl_se(dl_se);
+
+		trace_sched_dl_throttle_tp(dl_se, cpu_of(rq), dl_get_type(dl_se, rq));
+		dl_se->dl_throttled = 1;
+		if (task_current_donor(rq, dl_task_of(dl_se)))
+			resched_curr(rq);
+	}
+
 	/*
 	 * If the reservation is still throttled, e.g., it got replenished but is a
 	 * deferred task and still got to wait, don't enqueue.
-- 
2.47.3

