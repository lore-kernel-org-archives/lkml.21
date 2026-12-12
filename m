Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070346;
	b=C/r7Mjl7j63KicUhcOEMR8qRLuLSspAk4t3wtMZvwDhxrkIviTKi2m8YDUp2yyPpvkyw
	 Sm5N6i9he4hrtIs/6ZFTTqFLgvb0jaUC9y2XWa23LT+FCYXh9tRK1E9DqP7kd/u2r9l8H
	 h6kQCyioziFTJU7ZIG2U8rzUDKMxH4Ijzbxaj8xEsSnQJ0JzpXuhULg8X+fZ1GyWqnCwu
	 b1V09jL4jnuxNCjghhBTNwjzOTCdItVFHMJxUTk4P2orkXuze+tCtn0VuAgwB9kRtd6GR
	 bSeETJQvxWw8pX5ug9/7GsnOrVcxu/urdsVnuAKChKqUaE460SxJgW/QxSomCVM3U7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070346;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HW6RU7YH0aMJhpVviuSvGJ6Wj0f7cLT8xOGfD0SLH+I=;
	b=atUJdnxBPoPnkrw4IzlMP7EAyFpc42WspKcw0AzovOJ2G5895FBOV3knD9i39modxRnB
	 b/capOjPvkrpXfFTbR0qENArPSycYqfALFj0a9wOKkWfScKdgPYagxE5AndIAz0y5zHa0
	 B3/7jXgQj36uoBTuc82cTh9RhhB9dRkapogzmluyjUgdtY0Bj7OYt1INKNjjHYlQt9BLl
	 TxRo9igajMJgXQBmMgekpBbt1dGW3kEYM+KwoLukUNx8v1Lakll2zDTgwnq93VKP6SWci
	 Myqh+geNmuCmW9oF0J8JZ2m7G5ZcXbJWT9Qshco9PDyCha1E7kUNYz0bsdgcoJDtO4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5L3BlAh;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F30F7606A330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F30F7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5L3BlAh
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b3ae17c535so102421c88.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070344; x=1797675144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HW6RU7YH0aMJhpVviuSvGJ6Wj0f7cLT8xOGfD0SLH+I=;
        b=H5L3BlAhO1RpTnB42vNljzoCijPOKsUcetfEzEyXkMyLsrWpfaB5wtVtxz0mYa5cBG
         RkzSryGRHypu2pKsk4fp51er0Oyc0YhQF3R07YAgjgY/VrdL8xkmTXislddbxdRs+qa2
         j+sMHzQYFEFx3yndQN+1LQROOkjv5m8/FosnaHOayi7ukFI6ffWxffKJoc5v/yTXQFFT
         t+KVzt3o7ZErbmRf2HKSysQd6UcHZI0A977QlRvfnWKGkGY2fAh+lm9ucE2HGrBpuUB3
         VA3dawY3lofi0ygki2Pf8diNClpYXGFkNhoZ8lLFeHIP8Y4UrqJLhpCSKooz4pePDVb6
         oQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070344; x=1797675144;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HW6RU7YH0aMJhpVviuSvGJ6Wj0f7cLT8xOGfD0SLH+I=;
        b=ViKRIXJLOiuiF4HhyHJOdQ98QffWL9NnNywn2KXexfHCz61iyoNThn2bjKGw4kcrpA
         dRgFhRV9l+NBehaArPTruzwPGrB3vPwM3C9+EZ9HKezpuA/y0JHL6Kbnz/Ue87kQeOxM
         hTW8jkWFBXn14DqitGn8202fTG6Kokl7dGnrABMiWbxX5Sk5QtFtqKcpM7EO0+tMI+f7
         +XPHjDOiOn9J0AoSdfyUY1gwSXz4rQDbipytEbe3HuyOc66JBlHFXqGbKbYCGSvLSnpj
         0E7FYm3kv8HvWhJO7x7xmgaHzDdlhwcHiANt0uhCr4htiORL0XS90nQTr//imH9u0GbX
         JjBA==
X-Forwarded-Encrypted: i=1; AL+hErF17tEyNkrJQ9JbqiTdwE/FvUyPoX+EOK7ZYncnRRQRASaWh4NGXJCJgvZJQdfwgBV/8Rully02ekGrgNI=@vger.kernel.org
X-Gm-Message-State: AB4q+uErMd7D2vtDSKNzy1t/N0qFPiHZonPC8TRkWnV+7CRtcr3WfqYe
	mm1v91fVkoea5RH4r2wAMMyMva4FLDBRBnx5GFmFPdvYhENdM0JV6/KI
X-Gm-Gg: AZFdTZefkh1aCgkG4L6joe5/FYMHZJd4j6M2rg2mP1DxWU8XjC5mu8zzZ0Oj9mQshl+
	rNb7513SkKMEXCNJQgfuW/rXHX2OMcuk+KNJ2dlVt8ggwR60CWcXRnjVXhU9+r90bPdsslPN5Ef
	0PtaHT5KZuWNYBEoVtl5ao/oZoMm7bLnHpFaNkW4lNowwsFF6dgcd4/TFfXkzyNVSb4xBoc+sWJ
	Iv5OP70U2U7ctYGmZcoFjJX3EIW6VXpRfAptS1Gl1qhuxnTZxXjxBDdERXWU6bPKSfEyn8cZbAq
	MF8uN+KxZ+8eFqjhhSCTlc8hopq6MMpUZZENg8Pwfd6pw29+f7SwAjmt4ZRAc52pOPxY9S09sec
	EjRtEDj4UsnGjFalmLfN44otbwvqboP+7bzlo+tDoLZXw+rA2Xj8h9cK7/F+lihEvhFkIYYT4ex
	nMzUnDy/E4TgVI9QGLSCID+A11/0XUaDT/AO9oev0jivS6RclJFCnf7AD5uN6RyQWd+GJwi7Odn
	+/z/ajFqiFZ17hQ/9fqB+290Rym1AAB6nyqHc7c8JDoW9k0V2JKS4u5DDaRUZtBBVM2gSaHBFUX
	nHzy+/E9pO0WMlyksAznIfK9dSulC1S7fAGJC374OeDLLO0Fu5G5Lr84wl8yKCKKepUXiyGPohG
	z3Os=
X-Received: by 2002:a05:7300:1c24:b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-389f4551237mr2232135eec.0.1797070344012;
        Sat, 12 Dec 2026 02:12:24 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.12.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:12:23 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v8 5/5] drm/msm: Destroy the VM_BIND entities before their scheduler
Date: Sat, 12 Dec 2026 19:11:52 +0900
Message-ID: <20261212101152.1472-6-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101152.1472-1-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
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

The entity of a VM_BIND submitqueue is attached to the per-VM scheduler,
and msm_gem_vm_close() calls drm_sched_fini() on that scheduler when the
file is closed, which frees its run queues. The submitqueue, and with it
the entity, is only destroyed on its final put, though, and every
VM_BIND job holds a reference to it, also after userspace has closed
the queue.

msm_gem_vm_close() waits for the fences of VM_BIND jobs first, but when
a job is killed, e.g. on SIGKILL while the process exits, the scheduler
signals the fence of the job before it frees the job. The free can then
drop the last reference to the queue after drm_sched_fini() has run, and
the final put calls drm_sched_entity_destroy(), which reads the freed
run queue in drm_sched_entity_flush().

Keep the VM_BIND queues of a VM on a list until their entity has been
destroyed. Once msm_gem_vm_close() has waited for the VM_BIND jobs, and
before it tears down the scheduler, have it destroy the entities of the
queues that are still on that list, closed or not. The final put of a
queue now only destroys its entity if that has not happened yet, in
which case the scheduler is still alive.

This does not change which VM_BIND jobs are cancelled: after that wait,
the entities have no jobs left, unless merging the fence of a job into
vm->last_fence failed. Closing a queue still neither waits for its jobs
nor cancels them.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 92395af63a99 ("drm/msm: Add VM_BIND submitqueue")
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
Unchanged since v6, where it was reworked after Sashiko's review of v5.
v5 destroyed the entity when userspace closed the queue, which made
DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE wait for and, on a fatal signal, cancel
the jobs of the queue. Now closing a queue behaves as in msm-next, and
msm_gem_vm_close() destroys the entities after its wait for the VM_BIND
jobs.

If the reference count of a queue has already dropped to zero when
msm_submitqueue_destroy_vm_bind_entities() finds it, the final put is
waiting for bind_queues_lock. The entity then has no jobs, so it is
destroyed under the lock, and the final put skips it.

Trees older than v7.3 lack ea69d489d3a6 ("drm/msm: Rework queuelock"),
and there ctx->queuelock is a spinning rwlock, which
msm_submitqueue_create() and msm_submitqueue_remove() hold where this
patch takes bind_queues_lock. Those trees need ea69d489d3a6 or an
adapted backport.

 drivers/gpu/drm/msm/msm_gem.h         | 12 ++++++
 drivers/gpu/drm/msm/msm_gem_vma.c     |  8 ++++
 drivers/gpu/drm/msm/msm_gpu.h         |  4 ++
 drivers/gpu/drm/msm/msm_submitqueue.c | 58 ++++++++++++++++++++++++++-
 4 files changed, 80 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem.h b/drivers/gpu/drm/msm/msm_gem.h
index 3825e8f07a14..6b101307100a 100644
--- a/drivers/gpu/drm/msm/msm_gem.h
+++ b/drivers/gpu/drm/msm/msm_gem.h
@@ -78,6 +78,18 @@ struct msm_gem_vm {
 	 */
 	struct drm_gpu_scheduler sched;
 
+	/**
+	 * @bind_queues: The VM_BIND submitqueues whose entity is attached to
+	 * @sched and not destroyed yet, including the ones that userspace has
+	 * closed already but that jobs still hold.
+	 *
+	 * Protected by @bind_queues_lock.
+	 */
+	struct list_head bind_queues;
+
+	/** @bind_queues_lock: Protects @bind_queues */
+	struct mutex bind_queues_lock;
+
 	/**
 	 * @prealloc_throttle: Used to throttle VM_BIND ops if too much pre-
 	 * allocated memory is in flight.
diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 4655cf73ac76..39298c2dd204 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1008,6 +1008,8 @@ msm_gem_vm_create(struct drm_device *drm, struct msm_mmu *mmu, const char *name,
 			goto err_free_dummy;
 
 		init_waitqueue_head(&vm->prealloc_throttle.wait);
+		INIT_LIST_HEAD(&vm->bind_queues);
+		mutex_init(&vm->bind_queues_lock);
 	}
 
 	drm_gpuvm_init(&vm->base, name, flags, drm, dummy_gem,
@@ -1072,6 +1074,12 @@ msm_gem_vm_close(struct drm_gpuvm *gpuvm)
 	if (vm->last_fence)
 		dma_fence_wait(vm->last_fence, false);
 
+	/*
+	 * A VM_BIND queue, closed or not, can outlive the file as long as a
+	 * job still holds it, so destroy the entities before the scheduler:
+	 */
+	msm_submitqueue_destroy_vm_bind_entities(vm);
+
 	/* Kill the scheduler now, so we aren't racing with it for cleanup: */
 	drm_sched_stop(&vm->sched, NULL);
 	drm_sched_fini(&vm->sched);
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bbf8a42076c6..d75603dfb6ff 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -612,6 +612,8 @@ static inline int msm_gpu_convert_priority(struct msm_gpu *gpu, int prio,
  * @lock:      submitqueue lock for serializing submits on a queue
  * @ref:       reference count
  * @entity:    the submit job-queue
+ * @vm_bind_node: for a VM_BIND submitqueue, node in the VM's list of them,
+ *             see &msm_gem_vm.bind_queues
  */
 struct msm_gpu_submitqueue {
 	int id;
@@ -626,6 +628,7 @@ struct msm_gpu_submitqueue {
 	struct mutex lock;
 	struct kref ref;
 	struct drm_sched_entity *entity;
+	struct list_head vm_bind_node;
 
 	/** @_vm_bind_entity: used for @entity pointer for VM_BIND queues */
 	struct drm_sched_entity _vm_bind_entity[0];
@@ -741,6 +744,7 @@ int msm_submitqueue_query(struct drm_device *drm, struct msm_context *ctx,
 		struct drm_msm_submitqueue_query *args);
 int msm_submitqueue_remove(struct msm_context *ctx, u32 id);
 void msm_submitqueue_close(struct msm_context *ctx);
+void msm_submitqueue_destroy_vm_bind_entities(struct msm_gem_vm *vm);
 
 void msm_submitqueue_destroy(struct kref *kref);
 
diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index cdfc7a6c6848..cf0c26216744 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -89,8 +89,20 @@ void msm_submitqueue_destroy(struct kref *kref)
 
 	idr_destroy(&queue->fence_idr);
 
-	if (queue->entity == &queue->_vm_bind_entity[0])
-		drm_sched_entity_destroy(queue->entity);
+	if (queue->entity == &queue->_vm_bind_entity[0]) {
+		struct msm_gem_vm *vm = to_msm_vm(queue->ctx->vm);
+
+		/*
+		 * Unless msm_submitqueue_destroy_vm_bind_entities() destroyed
+		 * the entity already, its scheduler is still alive.
+		 */
+		mutex_lock(&vm->bind_queues_lock);
+		if (!list_empty(&queue->vm_bind_node)) {
+			list_del_init(&queue->vm_bind_node);
+			drm_sched_entity_destroy(queue->entity);
+		}
+		mutex_unlock(&vm->bind_queues_lock);
+	}
 
 	msm_context_put(queue->ctx);
 
@@ -117,6 +129,43 @@ struct msm_gpu_submitqueue *msm_submitqueue_get(struct msm_context *ctx,
 	return NULL;
 }
 
+/*
+ * Called by msm_gem_vm_close() when the file is closed, before it tears down
+ * the VM_BIND scheduler.  The VM_BIND queues of the file, including the ones
+ * that userspace closed already, can outlive that as long as a job still holds
+ * them, and their final put would then destroy the entity after the scheduler.
+ */
+void msm_submitqueue_destroy_vm_bind_entities(struct msm_gem_vm *vm)
+{
+	struct msm_gpu_submitqueue *queue;
+
+	mutex_lock(&vm->bind_queues_lock);
+
+	while ((queue = list_first_entry_or_null(&vm->bind_queues,
+						 struct msm_gpu_submitqueue,
+						 vm_bind_node))) {
+		list_del_init(&queue->vm_bind_node);
+
+		/*
+		 * The final put is in progress, and waits for bind_queues_lock
+		 * before it frees the queue.  No job holds the queue anymore,
+		 * so there are no jobs on the entity to wait for.
+		 */
+		if (!kref_get_unless_zero(&queue->ref)) {
+			drm_sched_entity_destroy(queue->entity);
+			continue;
+		}
+
+		/* Destroying the entity can wait for the jobs queued on it: */
+		mutex_unlock(&vm->bind_queues_lock);
+		drm_sched_entity_destroy(queue->entity);
+		msm_submitqueue_put(queue);
+		mutex_lock(&vm->bind_queues_lock);
+	}
+
+	mutex_unlock(&vm->bind_queues_lock);
+}
+
 void msm_submitqueue_close(struct msm_context *ctx)
 {
 	struct msm_gpu_submitqueue *queue, *tmp;
@@ -266,6 +315,11 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
 
 	list_add_tail(&queue->node, &ctx->submitqueues);
 
+	if (vm) {
+		guard(mutex)(&to_msm_vm(vm)->bind_queues_lock);
+		list_add_tail(&queue->vm_bind_node, &to_msm_vm(vm)->bind_queues);
+	}
+
 	return 0;
 }
 
-- 
2.43.0

