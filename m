Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576984;
	b=dqYckdyIB4T/muVn4QBFj0xiTss0MYKXfKw/60so0GLYdyn18TeQsN4zfncKsrNfXw/m
	 fqoHzaKlt8Dvbh9lB7rq8Nrn6zuQllhUKYkvP8oCInTogpUpLAyBHY0thfUVSxvbl4Mjq
	 YaE/ncuWxx+10tV2X/Oyul/yWqYTiNUGRA1hpWOXf6ZMp484MPcc2ZtFKVVNNnO0/2l50
	 VCmomeGgbqZS75qfAcbE53S5SvKJ0jsIyFRQ3ahMytYkGN/yNEGwlX9vtxQnd863hJPEJ
	 7to7hNPG0eQSiaqmTSRabKAhpNfaaDp8ZT2zbam7jBZVGs9QKjqqpq+H0hFsK3PnFQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Zs/5EAm8OufDq4oQ+x9SztHdRIXujMsJ3zVPgfWJaEo=;
	b=KpO9bc1wpnC6WaHp8K1pMfznb7Axnqojuugj7Q31UtogsEdI1f8F898Dl8nAh8b2BLVL
	 PoAdQqg8rdwus8cWkrSSN0c1EhjM2MgKVSfGMnSknNEI0x8/1lOprM0S/VgL4LnNGcdRs
	 +tHrP/A6pvecKXyR1ZHuHNrk2CAyiHUK+WJqmo2KLThYlJ/Cvyx7MkE/6guB0Jhltnu6W
	 +cbtER6v8Q6dPDkCsSjZHn1C4NEdYrgHOmuEumctdayT5HDCjc/DmzPaCjWKthD/cYFMP
	 FvvEI1UdcEOojCKLke2GrnsT4fAb9ofwFOXaeYR17JiDxfvDL1wKi08j0/JJIUP/NoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4YjDkge;
	arc=none smtp.remote-ip=209.85.210.197
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E65606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E65606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h4YjDkge
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f238eedbceso112855b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576983; x=1798181783; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zs/5EAm8OufDq4oQ+x9SztHdRIXujMsJ3zVPgfWJaEo=;
        b=h4YjDkgegCpV5nGSDz20glQ4EwlBi1iL29sXrlyrNGTBS1GH3Sl42Ly05sRCQjGSh/
         R9kzPQazN65qQxy78SK+RrGlJVgz3fRtLzo0rg86Qto+qlMy9GBlCZvnWtlXChvv7OmR
         fv2OHAtR5FnjbuXbRzbuKVF7oFArB0yWa3PPZdC1PRBqQ7O+ZJFHPxl3Sj8Jv8RQJo7A
         Pzw2e3VFQNSVAGSWQ8bnT5n8hySA0afr2ZumyzyRmxo0Xza6YNJVmMvUH6oV0+v67rxS
         XTZv5D0aMzi2ZulpTBpwC5YRPHX5XVLciaEZR8PqEKIZEo02gr8aBNS2mRuPlIYSNQku
         H67A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576983; x=1798181783;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zs/5EAm8OufDq4oQ+x9SztHdRIXujMsJ3zVPgfWJaEo=;
        b=fOGLMiZwhS3xFBARP3ANa0q12k1au40hG2Hqmr2vrT4pyAWTjm8/KxiofGILkfOsdl
         XozvF5A/wM2061jyFfIKwzDfMW9pALPZJuGI18dIsuSlLxEPCvREOVTHVkRYJDNx7TH2
         FMNfBW5dUfZnFdNoWXwFkwHKxm+lRxkVDtflLgVyYlA0jUZs891pp8eOUy6dQohCM7aS
         foEYx61i0hEVjICEGcI/4Tz+l/ej6G6jLt7waZxpMIFt0zVDgrJnyVIPfBaldifx7uRw
         Mv6p3qWNn8imbK6X8/DCHLoDX6+0BT9pZvnwTMp0pm61o3DjBacIZXofKB5JsN0JgqWe
         OwAA==
X-Gm-Message-State: AB4q+uHhI+n4+T72xi6uw9bz7K05chYAKXV7EW7b0Mp/8oNcX3TXtPs0
	RFArGaNuD8UrHj0DydX3quHRPOeWXqifK0DETle0LXr+sXAeWNq0S0M2iOknYQaY4FMb6gmdtnH
	7ejwRLRAqaBZ9Xrr9dL2safvKOtUZV6F/x14rMyDyYVJ8bdhNJ2mmQ1u83vxcjcwgemyE2bcsDW
	9CV3d9qQuvZuFCHslezn/q+42TdTYpypliIFYxbm9Q2Zxn2DFW
X-Received: from pfblr35.prod.google.com ([2002:a05:6a00:73a3:b0:8e0:d2ac:6ed6])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6a00:9286:b0:8e2:b392:2e30
 with SMTP id d2e1a72fcca58-8f210f230a6mr3678522b3a.16.1797576982239; Thu, 17
 Dec 2026 22:56:22 -0800 (PST)
Date: Fri, 18 Dec 2026 06:56:01 +0000
In-Reply-To: <20261218065616.865477-1-jstultz@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218065616.865477-1-jstultz@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218065616.865477-3-jstultz@google.com>
Subject: [RFC][PATCH 2/4] sched/deadline: Revalidate the task in dl_task_offline_migration()
From: John Stultz <jstultz@google.com>
To: LKML <linux-kernel@vger.kernel.org>
Cc: John Stultz <jstultz@google.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Andrea Righi <arighi@nvidia.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	kernel-team@android.com
Content-Type: text/plain; charset="UTF-8"

In dl_task_offline_migration() we momentarily drop the rqlock
potentially in two places: find_lock_later_rq() and in
double_lock_balance().

When the lock is reaquired, we need to re-validate our state to
ensure nothing has changed on us. find_lock_later_rq() does
this, but reports a change by returning NULL, which is
interpreted by dl_task_offline_migrate() to mean there is no
later_rq. It will then lock a fallback rq via
double_lock_balance() (which can drop the rq lock again!). Then
it will move the bandwidth and call set_task_cpu().

The problem is, during one of those lock drops, on the task's
task_cpu(), we might grab the rq lock and do a
proxy_deactivate() taking it off the runqueue, or call
proxy_migrate_task(), moving it to another rq.

Thus when dl_task_offline_migration() changes the task and the
calling dl_task_timer() enqueues it on the new rq, it is trying
to be on two different rqs at the same time and we'll get rbtree
corruption.

So sort this out, lets re-validate the task state in
dl_task_offline_migration() after where both
find_lock_later_rq() and double_lock_balance() are called. If we
see the state change, return NULL.

Then in dl_task_timer(), if dl_task_offline_migration() returns
NULL, drop the old rqlock, take the task's new rqlock and
start over.

Signed-off-by: John Stultz <jstultz@google.com>
---
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Juri Lelli <juri.lelli@redhat.com>
Cc: Vincent Guittot <vincent.guittot@linaro.org>
Cc: Dietmar Eggemann <dietmar.eggemann@arm.com>
Cc: Steven Rostedt <rostedt@goodmis.org>
Cc: Ben Segall <bsegall@google.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Valentin Schneider <vschneid@redhat.com>
Cc: K Prateek Nayak <kprateek.nayak@amd.com>
Cc: Andrea Righi <arighi@nvidia.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: kernel-team@android.com
---
 kernel/sched/deadline.c | 26 +++++++++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/deadline.c b/kernel/sched/deadline.c
index 33fea0ce25dc2..c979f1aae054d 100644
--- a/kernel/sched/deadline.c
+++ b/kernel/sched/deadline.c
@@ -769,6 +769,16 @@ static struct rq *dl_task_offline_migration(struct rq *rq, struct task_struct *p
 		double_lock_balance(rq, later_rq);
 	}
 
+	/*
+	 * Both find_lock_later_rq() and double_lock_balance() may have dropped
+	 * rq lock so double check the task state is valid before continuing.
+	 */
+	if (unlikely(task_rq(p) != rq || !task_on_rq_queued(p) ||
+		     !dl_task(p) || !p->dl.dl_throttled)) {
+		double_unlock_balance(rq, later_rq);
+		return NULL;
+	}
+
 	if (p->dl.dl_non_contending || p->dl.dl_throttled) {
 		/*
 		 * Inactive timer is armed (or callback is running, but
@@ -1345,6 +1355,7 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 
 	p = dl_task_of(dl_se);
 	rq = task_rq_lock(p, &rf);
+again:
 
 	/*
 	 * The task might have changed its scheduling policy to something
@@ -1399,12 +1410,25 @@ static enum hrtimer_restart dl_task_timer(struct hrtimer *timer)
 	}
 
 	if (unlikely(!rq->online)) {
+		struct rq *later_rq;
+
 		/*
 		 * If the runqueue is no longer available, migrate the
 		 * task elsewhere. This necessarily changes rq.
 		 */
 		lockdep_unpin_lock(__rq_lockp(rq), rf.cookie);
-		rq = dl_task_offline_migration(rq, p);
+		later_rq = dl_task_offline_migration(rq, p);
+		if (unlikely(!later_rq)) {
+			/*
+			 * Something on p changed during a rq lock drop
+			 * so release the rq lock we got earlier and
+			 * take p's current rq lock, and try again.
+			 */
+			raw_spin_rq_unlock(rq);
+			rq = __task_rq_lock(p, &rf);
+			goto again;
+		}
+		rq = later_rq;
 		rf.cookie = lockdep_pin_lock(__rq_lockp(rq));
 		update_rq_clock(rq);
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

