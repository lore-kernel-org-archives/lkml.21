Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576982;
	b=jaWULjiI6nxOg7P4+EDeQBVBOIRK90tBfkVmL6V90TSDOwQYCGM1GDW7K/AHLK3uKhf1
	 bZPKirZYJOy6/KNGbAkxdlzS4qrF3EuKYxECZkNz94WbGJCJKH1Stb+7YNlPnqBnesFDX
	 F2/JrkTylDGuV9LK7/gWlEfRI7JRhNyhvNi4tp7Cxo2masdF/JcXnWKZs+5j+1Al1Nq5p
	 CCbFHpxfUu0nYHIokBDegrR17wckuwCJoou3f85XGSrkp3390x4sWkN9kOc7mbh18JO7i
	 uqJ4+Gm+B4Bh4K6bEu604GXrzzE50kENFaWK687TkMfipZiTJbC+SaQm1P2LOemncVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=7fI3AKqUUw3eav9BAoFg4N4QGYKoybhs7/Vnwh4WGXo=;
	b=a4wbaQYEoET2Q8bZIcC/ZzbV9dugPLvnh5t8zK4T1JydH24a+NMexsqG6diLst5tKgX7
	 9QmeqKZyPWKIL6TCGnwjMmt4qa6LjnKxgWlS4/EEWQocfUtKicuNmedowu9dtDHUwfIkN
	 Q5Hcx9Wj4r0MDeo0qz6Ry/msMnyPZapwlKVR+gT7nqLGkMRRGMU3psxlqHa+uKj131GJj
	 SafSn293CQnPQOTZybYb9M2YZGrs7g7CMSx4bektPrzOxd9kewjdpJPRSEeDNclg8CyQG
	 5UUBFMgG/C4rkspUjeU+DW8cG0THxNT8Pk7so5AuxgQhabsgeD/xycllXWvNL6qOAjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iPmziHHb;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42CEB606A338
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42CEB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jstultz.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iPmziHHb
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so1654579a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:56:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797576982; x=1798181782; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7fI3AKqUUw3eav9BAoFg4N4QGYKoybhs7/Vnwh4WGXo=;
        b=iPmziHHb44pxymH7siOQtTV2gLY8gNSdYR+nx+E6Hk981g+LmkzMAHqjma5Sw9cxeu
         LGOd5/9XAk3lxVlNxzCKdr8H3i1Gpde1gjJWOJ/444oO3HCdngoMQcE3jyQ6S6U3jb+8
         zkhiq3VvBTwWvEK5vlwCQbkUU/K3pJNMZuoUswDq8LmmiDjEFCQ2lW85eIrNL40Bh+7O
         akI3FZPKXF4Nb0PLZJcuoJugeiiTVlx42NHHqUgtoHQ14H1utxuJEx8Z5NL6rC8ACc8U
         mtd9y6wgZPhOiwdx0wK1bICWqUOkuhrigf8mkN6hOkbOY1VJ5QlEBAkwsa4yQwhLtdAw
         ni/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576982; x=1798181782;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7fI3AKqUUw3eav9BAoFg4N4QGYKoybhs7/Vnwh4WGXo=;
        b=OB3kDGYth1CTIgAo66GDZGHRVVqber05CE6u7U7Ub3rx6X1DRA+nPZuskP2WeRCjh6
         t/rp6rE9fxXfpEmF6EPCX3XLkERhXSotagp7spa6HYlYmjzqvAc7Nh+cV3/FDNLbVTqg
         V5FKbRMn14ooE3UMnzQBjB/kMm5/VDeXE6CogeoP4u/5IyPlw2PBJqYSAIZXvkQ2p+eg
         xvlQwWyIXIXibJslQRz1obsae04JI/N0wsglFunPMrcviwxhhK7VnsMDsiIN7xDyquED
         DBMWeTuWk5FATvrQ+tD+outJA4f9EckDSWWlAOJQAFKS26m45suR65/gZ8Y8FCXQqOAH
         wqow==
X-Gm-Message-State: AB4q+uEmw70lZXblVPsDVqEuoSygozSZWBv+GoFIxWvpCyLi3tAethj/
	Wzyt3OigB4irptAa0kSfvqGj82azJEqMmJZqPxn80GNphc+Wjm/YB73zIVeKe+H0iAaQkHY5g17
	8drg49w/jn0UugY2cy1cD3x3+kkQmQAYQ4EXlNKXmkA5fmqcKWX+wuM2gB0AbeV4mugu4ITV/uK
	ETpu9urDqHqdS970MkXV/egT93FDjsIasuX9aIqwYFvfFtjm2K
X-Received: from pgac26.prod.google.com ([2002:a05:6a02:295a:b0:ce1:3921:c8d3])
 (user=jstultz job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:3d8a:b0:3b9:498f:a4c6
 with SMTP id 98e67ed59e1d1-3b96fe8595bmr3428284a91.1.1797576981356; Thu, 17
 Dec 2026 22:56:21 -0800 (PST)
Date: Fri, 18 Dec 2026 06:56:00 +0000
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
Message-ID: <20261218065616.865477-2-jstultz@google.com>
Subject: [RFC][PATCH 1/4] sched/core: Make sure task is task_on_rq_queued()
 before pushing in push_cpu_stop()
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

Since the rqlock gets dropped, there is a window after the
push_cpu_stop() stopper has been queued to run, but before it
actually runs, where the task being pushed might sleep or exit.

push_cpu_stop() then does check to make sure task_rq(p) == rq, but
it doesn't make sure the task is actually on the rq.

When move_queued_task_locked() and resched_curr() is then called
on the dequeued task, we can get a number of different problems.

The task could be TASK_DEAD, which when revived this way would
trip the do_task_dead() BUG().

Or if its a .is_blocked task that gets enqueued and then run,
since we skipped try_to_wakeup(), we might hit the
WARN_ON_ONCE(p->is_blocked) when it goes back into __schedule().

Or if its a deadline task, passing DEQUEUE_MIGRATING to
dequeue_dl_entity() when the task is already dequeued can cause
bw accounting errors.

So, to avoid all this, lets check task_on_rq_queued() to make
sure the task is also actually on this runqueue.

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
 kernel/sched/core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index 4d6353082339c..62cd3914d9ab9 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -2781,7 +2781,7 @@ int push_cpu_stop(void *arg)
 	raw_spin_lock_irq(&p->pi_lock);
 	raw_spin_rq_lock(rq);
 
-	if (task_rq(p) != rq)
+	if (task_rq(p) != rq || !task_on_rq_queued(p))
 		goto out_unlock;
 
 	if (is_migration_disabled(p)) {
@@ -2800,7 +2800,7 @@ int push_cpu_stop(void *arg)
 	lockdep_assert_rq_held(lowest_rq);
 
 	// XXX validate p is still the highest prio task
-	if (task_rq(p) == rq) {
+	if (task_rq(p) == rq && task_on_rq_queued(p)) {
 		move_queued_task_locked(rq, lowest_rq, p);
 		resched_curr(lowest_rq);
 	}
-- 
2.98.0.rc1.299.g237ac43ce3-goog

