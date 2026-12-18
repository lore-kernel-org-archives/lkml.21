Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628320;
	b=eghRWLAyV6jouJrZ3bfUx33mu9tZoJNDXm1weggJUSFnNqpynjDEVMYj4o1XuWJfbCSg
	 fwYsV2sfHdFIVrgKsNAZuWB1detaTRMoAYpHBXOENPaZwvpfTw6UoX8JPy+ME56CuJmO1
	 yO13h/gRPAm1+vKB2Lq8TfA0r+aGJQ3y4OOVu6xrbMNtUL6GXFleZcGCsdr2ePvjRFQI5
	 negynwFhZaWkpTb4knkP7+E3YNrqIJm72IpaH1AE2wCk4yyZFDSieGcbySvtvTNJAQ7a4
	 ebB0bJF41R47t/i5OHQqZPKI+v0LTgtM0vpQjOwlpDQVAbvWZ8MEn8EP+hrDOBYhtdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628320;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NOPDG4hkVm8v0tGFMss/m+mFOHaN3N8CtY6P4hBcDTA=;
	b=SUEHqLRTXEv/y4zfrYzHzrReoAbh0mRK2YKhtmGoaP91JeZzC7i685JV3qnNxSp/PWDn
	 XbzO3OAqyYjXinx+bXfS8nLAmTeLnfDohmBeNE3iA4AONFkBFx3FjJhWWhLyrYNLKpDw1
	 nAFeYWlX2LNXhOxqctlLjta7Pomj7aJ9Y2EccUKuR2aBP9UxKJf+QcxdyzAiG1E9SNtL2
	 3BxIAlVTmquVYoGwpAlJ4/epIiFQLne8veixFSJwTx+01dgN/8l+D3jSPhQWKMXRjqBfT
	 3RPMMG8y5SD+k6lpsJSqBrJZkogSLvkjKA7kNBxz8slG5D5jt2q+anGELcRwZh7Id7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nBrVJIcf;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF5A60A2615
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF5A60A2615
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=nBrVJIcf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797628314;
	bh=NOPDG4hkVm8v0tGFMss/m+mFOHaN3N8CtY6P4hBcDTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=nBrVJIcf7hNsCVf2gLhzsUDTtUWb8hI7FcniaHdkQEZaBxKYLKox5EaNRcM7anckZ
	 8hPwMDoDvFYHv5iChxTXhxigVB5PblmKVazhVnsj4uf2gj0Gmbb3gexZSEE7q3TDmR
	 u/M1CZ5jGAMiIPeOpuohgAK7vwmmNx+rgFNEKHML1q2WE2mvJz2YFCvfb1/ncX09bj
	 nXSMe1D4eE1Ds2FCUj+NJ1I1R08OHC0XE0yN0w5xS9lPtbT93IsHmRCkLn4p4l1vRx
	 jxOVVpi1zRQIvdAlI53hZUlc/gREbHIw5nVzjtSKyXCG3zeiq0g8A/6Fk90gSmtJ+0
	 hHm67ax8tiWyA==
Received: from thinkos.internal.efficios.com (mtl.efficios.com [216.120.195.104])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jrgMG2xttzjBb;
	Fri, 18 Dec 2026 16:11:54 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: juri.lelli@redhat.com,
	peterz@infradead.org
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 12/14] sched/deadline: Reschedule a running task throttled at its enqueue
Date: Fri, 18 Dec 2026 16:11:49 -0500
Message-ID: <a619a6cdc2b825d9edc1add7956267c8c592efe0.1797623146.git.mathieu.desnoyers@efficios.com>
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

A task with a constrained deadline (dl_deadline < dl_period) can wake up
after its deadline but before its next period.
Commit df8eac8cafce ("sched/deadline: Throttle a constrained deadline
task activated after the deadline") throttles it then until that period.
A refill would let it run for dl_runtime every dl_deadline, more than
its reservation.

enqueue_dl_entity() makes this check at every enqueue, not only at a
wakeup. These changes to a running task also dequeue and enqueue it:
- sched_setattr() and sched_setaffinity();
- a cgroup move;
- a deboost in rt_mutex_setprio().

A task can run past its deadline with runtime left, for example after
tasks with earlier deadlines delayed it. The check then throttles it and
leaves it off the dl_rq. But nothing reschedules: prio_changed_dl() sees
the same deadline and returns.

The task keeps the CPU. update_curr_dl() skips a task that is off the
dl_rq, so the tick neither charges it nor preempts it. It runs until it
blocks, until a task with an earlier deadline wakes up, or until its
next period. That is up to dl_period - dl_deadline of CPU time outside
its reservation. The Sashiko AI review found this bug while it
reviewed an earlier version of this patch, in the deadline series.

Fix this by rescheduling when the check throttles the current task, as
a throttle in update_curr_dl_se() does.

The task stopped this way can own an rt_mutex. Its deadline waiters
then wait for its next period, unless they boost it. So this patch comes
after "sched/deadline: Boost an owner that cannot run on its own
reservation" and "sched/deadline: Boost an owner throttled after its
waiter blocked".

The constrained_gap_change_running case of deadline_bw_test changes a
running task with sched_setattr(). "sched/deadline: Keep the debt of a
task across a change of parameters", in the deadline series, already
reschedules a task that sched_setattr() throttles. So the case passes
without this patch too. sched_setaffinity(), a cgroup move and a
deboost have no test case. Their effect was found by reading.

Fixes: df8eac8cafce ("sched/deadline: Throttle a constrained deadline task activated after the deadline")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 kernel/sched/deadline.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 46f394cfd699..df8f56d3fae9 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -2874,6 +2874,13 @@ static inline void dl_check_constrained_dl(struct sched_dl_entity *dl_se)
 		/* A deadline waiter on an rt_mutex may boost it now. */
 		if (!dl_server(dl_se))
 			dl_request_owner_boost(dl_task_of(dl_se));
+		/*
+		 * A running task is now off the dl_rq: the tick no longer
+		 * charges it or preempts it. Reschedule, as a throttle in
+		 * update_curr_dl_se() does.
+		 */
+		if (!dl_server(dl_se) && task_current_donor(rq, dl_task_of(dl_se)))
+			resched_curr(rq);
 	}
 }
 
-- 
2.47.3

