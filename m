Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896243;
	b=pOaxJ8IyvzAbDGFS6Akdn9xa8hSxATncEFcHlu3RAex1U+MCj6szDkvzbqUgwnlfcHk0
	 LlZODNrjbfZC9F4FOiyIADgdBDba9oPekJzXanc6W0uAQWtXakhQhv5+6e/LwxbWLpTUd
	 tIrAkntwSqmAzGn6hASLLAqcuf3fK115QNCUh50nA0eirQa0aZ0taQGUCgjLlRreCU5Y3
	 Lm4IQwzWDIrAUDA4sZsbGGmLtbNk9LkOUC6DXT9mvjQrw9FYvSZMRK+QIqgbyiya660I0
	 /cxD8TdHrw2PINP/aQe2cXAKf2t7Zx8CqQ4WWoItuMyO+pIfISme32JnRK0AaEwfuEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dF2Ab2Obw8i/bxELkrw1AMziTq6q7S99XCw22Lzggzc=;
	b=CmqJUY3OnN/S5AJE+nNbMNx8c49Iubv+4ABuFWsu23Z1rlGGL9uOeFtssNkHV8l1wSjH
	 BL7ttLBJOagGmyXMGdfVgQ4eVxbxISoZDrUJ5TudYr33lETFDTtLzhINtnFGWIeWKwcEX
	 slw9FafOlaguoJ7QQKCkbeptD/UVMW9XujxJ2Ce0TVhihfZimZDuGoQLuZKClGE86Pe2C
	 FueqRSHz0UGwfs15RJcBFsoLALYeIJAKqsv3vUSh1OHLTd84wSAVpbKrfEE6ABM495wN2
	 6g6Q5pHG0kS7psPR6gY4nWIIkZevjC95NAZHy4QRJVGA9cICi1s6as1yVoaxzv9M/Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjliJZYu;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE1DA606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE1DA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjliJZYu
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so6226887a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896242; x=1799501042; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dF2Ab2Obw8i/bxELkrw1AMziTq6q7S99XCw22Lzggzc=;
        b=KjliJZYueSTS4k+XKU1YBn9oQhClHJwmkG5H8iCmfU3bkzQytV/90/MGGzi1qKgrUg
         q8zbjw0OoaEPIWkaWDN2KqvRu7EGgpRECJsvQwVkky2tmvC7QV+hIzoEbXPsc1sv/x2O
         kT7kc1sC7kfIW0qBdJqWAHPL+SkorkKgoDGKX/PiHmpaaZYm0d7aEkc55zKspqnxUlgn
         /3tWLaqOpwQsWF+OPfFzc1GwWNXjdzMTE7G8iY0y/e10gTZEcyhkrKOidGYTDLLJ6DdU
         jj9qFjYB9/O7o5RsNMoyboO+P9OKQfe3kcs9TCbkYxNdgysWXLQQJDnpbo8psS76V3R8
         1OpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896242; x=1799501042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dF2Ab2Obw8i/bxELkrw1AMziTq6q7S99XCw22Lzggzc=;
        b=cfY4MYQVKi+1OqVuyy0lCbhRlkHBpW1915AWbM/09ynAuiw5g6wa1Cosc88TJGiPsa
         BHwX0/SOfREvwU9CKVJ+zFAr5uAgbw0TKM+MlvIXPUZjHhxu9GI7rSznFXk/g7aGkmO7
         Uv5ipm4HSU8QP07SZ9i4HYYrgcoGBS4YlSkVXSvQAQwS9eMqHD7DEfGimz8zVbWW0x8r
         A0j+xMvt5wEzKro11tQfaIqzBK0IwJUr1YuafAVt4aqaLGJuEDt+RHqwCPuFoXpXpsdN
         90yHoQnXdftShZd+kBZUlpll/cYWxQ2zR25QMVjc60EkRzWN1iyspvbXyjXDqsOryNRf
         aCSw==
X-Forwarded-Encrypted: i=1; AL+hErH5ydODF4Gwcpan+aacf3OiyK95b/IfLYfTxVAB1lH+wNvrkXF/dfX5g6W1GGoZLV/lWZf4NK8Nxly4cBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpmqy/pq9HLKMh37vxvBSVkiSCmWJ+Ad6fg+DEC1JmtyWzoLly
	S1r6KFM2Qg0qQnftf8wudPIhI7RB+8hCF1mScGXCwPlgyh1sEQ27tkY3
X-Gm-Gg: AZFdTZdLxvvdnCU3Evl3cD/g7aJ3+5Ji2CXArasEWvee7Tp5PNab0rLIYcKOiq0J0SG
	dqOKTREwQCqAq+eAVxxafZljBjE5IONgnvkuPWD8dCLa/6Cy0CY9YWpS3TT2LizzkR9bt4XJV1u
	mDG6tX1k+66fVQN7oAMcij/AYWJTU7GHyvJ7duFNS0U0k9afHg+38XuC2FrS1U08u14zjKFLlhF
	ICboC5L3Iyz+z7xTUWzAFvqg35eUjU7NosdDzGlnCa2TYdQQ6VZVsHk9JH4B9EXuMAgriS9ZClt
	NwqgeuLQ/F85xIYrwnSxR15TisOOaFWMCDUJkuQ7uOGs830ZXRc/JWS3/nw3MkvAefJxQZoOO4R
	P2C2MY7zhkSWV8UjaAOalwOuvC/GWgugEC+DwpiXgOUSf/jDrY82mAiU2bCqZWHoN7HMygXEgqT
	xyFX0EXGoS9AxwESC6qQA4pX7HPTCCcCUoxvd+6rHWOBtHygCAbV9czMMTB6a3RQp7GeWK4XL5v
	q/2Xz2cLJPT02wT2QBsv294yPY+kG7FrRpndLJj7R/cUR5U+M5ib0XMtlMp3A3s3JJiVJIWZHZ5
	wAGUQeb2Es9kMszzWBOv/LurFhBGNsZSiPg0KXcyvoJ+sZ8=
X-Received: by 2002:a17:90b:58e3:b0:3bc:283f:f619 with SMTP id 98e67ed59e1d1-3bc283ff795mr19905682a91.19.1798896242151;
        Sat, 02 Jan 2027 05:24:02 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm68065061a91.5.2027.01.02.05.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:24:01 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 02 Jan 2027 22:23:02 +0900
Subject: [PATCH 4/5] drm/sched: Fix missed flush wakeup when the entity
 changes scheduler
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20270102-drm-sched-rq-v1-4-b38c5ba4db6c@gmail.com>
References: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
In-Reply-To: <20270102-drm-sched-rq-v1-0-b38c5ba4db6c@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>, 
 Danilo Krummrich <dakr@kernel.org>, Philipp Stanner <phasta@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Nayan Deshmukh <nayan26deshmukh@gmail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>
Cc: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 amd-gfx@lists.freedesktop.org, linux-doc@vger.kernel.org, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

If the entity moves to a different scheduler while
drm_sched_entity_flush() is waiting, flush keeps waiting on a wait queue
that no longer has anything to do with the entity.

The wait queue currently belongs to the scheduler.

- Waiter: reads the scheduler from entity->rq once and sleeps on the wait
  queue of that scheduler. Each time it is woken up, it checks whether the
  entity's queue is empty.
- Waker: wakes up its own wait queue every time it runs a job, no matter
  which entity the job belongs to or whether the queue is empty.

The problem is that the scheduler of an entity can change at runtime. When
a new job is armed after all remaining jobs have finished, entity->rq can
change. From then on the waker is the new scheduler, but the waiter still
sleeps on the wait queue of the old one.
(This was confirmed with a separate KUnit test written to reproduce it.
While one thread waits in flush, another thread submits a new job as soon
as the last job finishes. When this is repeated, flush misses the wakeup
within a few dozen iterations.)

However, all flush needs to know is whether the entity's queue is empty,
which does not depend on the scheduler the entity belongs to. So let the
entity own the wait queue instead of the scheduler.

- Waiter: sleeps on the wait queue of the entity. It does not read
  entity->rq, so it does not have to consider rq changing.
- Waker: wakes up the waiter where the queue is drained, and only when it
  is empty. This is drm_sched_entity_update_head() in drm-sched and
  drm_sched_entity_queue_pop() in amdgpu.

Fixes: df0ca30838ee ("drm/scheduler: move idle entities to scheduler with less load v2")
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_job.c    |  2 ++
 drivers/gpu/drm/scheduler/sched_entity.c   |  7 +++----
 drivers/gpu/drm/scheduler/sched_internal.h |  4 ++++
 drivers/gpu/drm/scheduler/sched_main.c     |  2 --
 include/drm/gpu_scheduler.h                | 13 +++++++++----
 5 files changed, 18 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
index 4c755c0b36ce..e9d291622787 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_job.c
@@ -478,6 +478,8 @@ drm_sched_entity_queue_pop(struct drm_sched_entity *entity)
 	next_job = list_first_entry_or_null(&entity->job_queue,
 					    typeof(*next_job), queue_link);
 	WRITE_ONCE(entity->job_credits, next_job ? next_job->credits : 0);
+	if (!next_job)
+		wake_up(&entity->flush_wait);
 
 	return sched_job;
 }
diff --git a/drivers/gpu/drm/scheduler/sched_entity.c b/drivers/gpu/drm/scheduler/sched_entity.c
index fc8c4dd654d9..9468577a3437 100644
--- a/drivers/gpu/drm/scheduler/sched_entity.c
+++ b/drivers/gpu/drm/scheduler/sched_entity.c
@@ -180,6 +180,7 @@ int drm_sched_entity_init(struct drm_sched_entity *entity,
 			      DRM_SCHED_PRIORITY_KERNEL : priority;
 	entity->rq = sched_list[0]->sched_rq[entity->rq_priority];
 
+	init_waitqueue_head(&entity->flush_wait);
 	init_completion(&entity->entity_idle);
 
 	/* We start in an idle state. */
@@ -386,11 +387,9 @@ EXPORT_SYMBOL(drm_sched_entity_kill);
  */
 long drm_sched_entity_flush(struct drm_sched_entity *entity, long timeout)
 {
-	struct drm_gpu_scheduler *sched;
 	struct task_struct *last_user;
 	long ret = timeout;
 
-	sched = entity->rq->sched;
 	/*
 	 * The client will not queue more jobs during this fini - consume
 	 * existing queued ones, or discard them on SIGKILL.
@@ -398,11 +397,11 @@ long drm_sched_entity_flush(struct drm_sched_entity *entity, long timeout)
 	if (current->flags & PF_EXITING) {
 		if (timeout)
 			ret = wait_event_timeout(
-					sched->job_scheduled,
+					entity->flush_wait,
 					drm_sched_entity_is_idle(entity),
 					timeout);
 	} else {
-		wait_event_killable(sched->job_scheduled,
+		wait_event_killable(entity->flush_wait,
 				    drm_sched_entity_is_idle(entity));
 	}
 
diff --git a/drivers/gpu/drm/scheduler/sched_internal.h b/drivers/gpu/drm/scheduler/sched_internal.h
index 7bd98225cf3b..12c471d60843 100644
--- a/drivers/gpu/drm/scheduler/sched_internal.h
+++ b/drivers/gpu/drm/scheduler/sched_internal.h
@@ -76,6 +76,10 @@ drm_sched_entity_update_head(struct drm_sched_entity *entity,
 
 	/* Pairs with lockless READ_ONCE() in entity selection. */
 	WRITE_ONCE(entity->job_credits, job ? job->credits : 0);
+
+	/* No head means the queue is empty, so wake up the waiting flush. */
+	if (!job)
+		wake_up(&entity->flush_wait);
 }
 
 static inline void
diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/scheduler/sched_main.c
index 93e90566ab03..4c823a25866d 100644
--- a/drivers/gpu/drm/scheduler/sched_main.c
+++ b/drivers/gpu/drm/scheduler/sched_main.c
@@ -1049,7 +1049,6 @@ static void drm_sched_run_job_work(struct work_struct *w)
 				   PTR_ERR(fence) : 0);
 	}
 
-	wake_up(&sched->job_scheduled);
 	drm_sched_run_job_queue(sched);
 }
 
@@ -1124,7 +1123,6 @@ int drm_sched_init(struct drm_gpu_scheduler *sched, const struct drm_sched_init_
 		drm_sched_rq_init(sched, sched->sched_rq[i]);
 	}
 
-	init_waitqueue_head(&sched->job_scheduled);
 	INIT_LIST_HEAD(&sched->pending_list);
 	spin_lock_init(&sched->job_list_lock);
 	atomic_set(&sched->credit_count, 0);
diff --git a/include/drm/gpu_scheduler.h b/include/drm/gpu_scheduler.h
index ef16cf6042c9..ce9cc5de91fd 100644
--- a/include/drm/gpu_scheduler.h
+++ b/include/drm/gpu_scheduler.h
@@ -260,6 +260,15 @@ struct drm_sched_entity {
 	 */
 	struct completion		entity_idle;
 
+	/**
+	 * @flush_wait:
+	 *
+	 * Wait queue on which drm_sched_entity_flush() waits for @job_queue
+	 * to become empty. Woken up with @lock held by whoever empties the
+	 * queue.
+	 */
+	wait_queue_head_t		flush_wait;
+
 	/**
 	 * @oldest_job_waiting:
 	 *
@@ -596,9 +605,6 @@ struct drm_sched_backend_ops {
  *                priority, but could be less.
  * @num_rqs: Equal to @num_user_rqs for FIFO and RR and 1 for the FAIR policy.
  * @sched_rq: An allocated array of run-queues of size @num_rqs;
- * @job_scheduled: once drm_sched_entity_flush() is called the scheduler
- *                 waits on this wait queue until all the scheduled jobs are
- *                 finished.
  * @job_id_count: used to assign unique id to the each job.
  * @submit_wq: workqueue used to queue @work_run_job and @work_free_job
  * @timeout_wq: workqueue used to queue @work_tdr
@@ -630,7 +636,6 @@ struct drm_gpu_scheduler {
 	u32                             num_rqs;
 	u32                             num_user_rqs;
 	struct drm_sched_rq             **sched_rq;
-	wait_queue_head_t		job_scheduled;
 	atomic64_t			job_id_count;
 	struct workqueue_struct		*submit_wq;
 	struct workqueue_struct		*timeout_wq;

-- 
2.43.0

