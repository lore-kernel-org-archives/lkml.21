Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035692;
	b=2GO+s0p24ET6KyaxnBZhMuOJLL0VHvIsRmiwRvvAsd3/dJ+fU9tPPMfeTDc1kXqREFGf
	 m9GSEL0KUbEf3yKvuUCd9htpTbwvvuzdkPqgofoRlzWh/BBpBX98F4JYmh0o5MYeoT0Di
	 BOupu0R9nb5s4ZecIlfRSTbk7r3Q7lNy/CBX54ryHdI3koA/ae1lMjysVhroWuaZIB7jK
	 gcekM53GKdm03wEUKvRWV5F6cXFzrK2onodfuaoRX1LKrGv9gxscDFYLrYHR63a6X7KrD
	 z6ZoUGWbHfoTg60CzBxJ2LRBQV+56lwzb9RZE8gQ4tmr63ajC4Y0NM/iGt1S7CkCnFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RacIxnfWizDp61QuEIBoYixqkPTvSnBKSkkN39QR88w=;
	b=Z7GVk660H6b1Gds3+V4EPbKCjvwt/p14CQHRZDgFi/5W3dXHR7zKD7KKESSs8bTc9V1r
	 E1pZinyvbYqC4YWj6OZTmjMhgnxf+xEqcJxKQ1A5gUAVbg52aE8SXL3vB8S8mUgru7OwV
	 OQyKm05wwlFFFhtnDOOrxpUiK0Irr/a92bb2gZfy7DT7U/9Nj5MLgZTxcmMM3L+r7jPyW
	 QSEzYuOtC4IyNRZPgc7EUWZLHQknWgqXHnQXBBeK/dC+M/p5PngmYdXFZ11NTmtC+if5H
	 IwNulXJd2VAP1TFtJ9aW1uj8BU7rt0xVtKaIpG/StOY+Pjp1y8/j+1vneoFka1n6waA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9oq2pwj;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21CD7606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21CD7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c9oq2pwj
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso196637b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797035691; x=1797640491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RacIxnfWizDp61QuEIBoYixqkPTvSnBKSkkN39QR88w=;
        b=c9oq2pwj7zsFbRIxF+VmWhNrDg92noKHwTwhTWEeS9AMqUwNa1+0RXZhRIY02nH7lv
         27udAKbBUH3aS5mXS2npxgDDIyjWsPXUPKLuBbnU9EzRXfcA0fhoqtJ5SJSTlGPg1yht
         sdhAu7breNjjgbMkGDA6RovExBUixqX7rx8WjDKU/f//+tUKqZjB0L9OPW/BZrxkeYnr
         wS7bmcVuHQ+D+ULSB6C27WADGRmJ8tKWE2z78lcGsYO6AlNsn49ZwirLBLmViC9oAQ5l
         MSaxaam/ViGcRVs3i4MwmVuaVG5+gQOENgm/6l9MDsK9FEt785ZADd/H605OXSJf3v6E
         /BXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797035691; x=1797640491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RacIxnfWizDp61QuEIBoYixqkPTvSnBKSkkN39QR88w=;
        b=ADCHbDZDPFaW/Ul/atSzu7rR+LLa07xgZgEyzNR5Z15vGKGXWwXPsTUXXCCmvNmlLE
         /cJd6AgyCWVOw9NE2d/UJ847P+gzgy1ChqfdHEUTw4GQ3zopSjB61Vs5Bf77zpppGDwO
         Q0p7wY2G103M1pC1Nv+L81Hkg6xnXxi2k+sC2pRC3UXxvD+TFYg/v2UPiC4c2JbLZavc
         eSduHOCTSVUt19VJKsIWRxtHmzlaNwJE/r7lvCkAhyfKLvIB2lFVy3s7ndiCAF/c6ILG
         ibfld5yJyostkmDOjkViMYi9YAHoC4qtdsei3rV/rNRS1oS/wRrhjnnHbWKALvcjhV1r
         WDQQ==
X-Forwarded-Encrypted: i=1; AL+hErF+4G+pC4JBPcHVcis1wNEuOVfIVK6LrTGht39oSoI2pgcNGAMTLHZh0oc0rLjmnl55NVtyz/c1XNgMGB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuEN2G3RdWMZkvsK6YaHckxh6haucvdDzuTtXTsXAXtFuJLgVG
	kiY/fvar9XYUTwV4fdWDAL/Lg6VzB8zEMSwvhFPdU/OY8bJPqrTiWD3f
X-Gm-Gg: AZFdTZe08ZNXzcWOtj114OS3Rxh6WIBr/zki0vQSjbFCdy/UlT/AlYErs0OzcdIv6Jf
	slAqpydJsyOCxHehNC2b7+8xpW/bjJxYdDL/elWlyB7GfmtKilTtBZ6Ejp0cq3ak1p2OsFOlyg8
	7FqHZ7nA18LwiDVAn1eqnfCjUGyfFwgtwn57KhPJn9nrG0Tkf17dxWWFS1QcbBlapCeshytWr/a
	YDOEy3ZqfsMIzlyWz6aVjZUc9M9Zu8O2RncRuKzY0qo8bsJoBLcSCqJ28pSIa0Ni6/7EQv5wHbi
	yfJ3dFTE5LNeWijTfulr4ONDxXx9H1JTbBVyV3u5Sqdl6RcGnyJW96ka/AR8Kclo4mJ789rynZr
	iQ7R3vxNNNqxDFNLJbRDgMsbAngkshztIGgGek6mvRp1/eohG2pj8lRmJ4LZ3Ii+75UXLgREGGM
	2q9erbuVnP1O7oK1UaNdWD81SWtspU5hRO09yXfey94pkNuESxW9EX7OypIpEhBUHaIBhi0SYet
	eMJsEeiaUw+httsA1TB5CW+n4fpCFMQO0MMt2+fl415rFd83W7ea13Dp/Z1dy2Vq7lVNTff+Uud
	/2h7hi901zNWYn/xq2PoSdJc0lfvJYaLmYz9c0Qi1eDcI0HKn5aXw6Y5byyKpuihKxwII1NSkK1
	gBdPfqOEl6Ee16CoprQihrrMn
X-Received: by 2002:aa7:8203:0:b0:8a0:8282:6462 with SMTP id d2e1a72fcca58-8e93ff81fedmr978720b3a.3.1797035691225;
        Fri, 11 Dec 2026 16:34:51 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f2a3606dsm2714396b3a.54.2026.12.11.16.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 16:34:50 -0800 (PST)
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
Subject: [PATCH v7 4/4] drm/msm: Destroy the VM_BIND entities before their scheduler
Date: Sat, 12 Dec 2026 09:34:23 +0900
Message-ID: <20261212003423.999-5-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212003423.999-1-arpe1618@gmail.com>
References: <20261212003423.999-1-arpe1618@gmail.com>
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
index e6a31eb15871..fd2bb86c4107 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1003,6 +1003,8 @@ msm_gem_vm_create(struct drm_device *drm, struct msm_mmu *mmu, const char *name,
 			goto err_free_dummy;
 
 		init_waitqueue_head(&vm->prealloc_throttle.wait);
+		INIT_LIST_HEAD(&vm->bind_queues);
+		mutex_init(&vm->bind_queues_lock);
 	}
 
 	drm_gpuvm_init(&vm->base, name, flags, drm, dummy_gem,
@@ -1067,6 +1069,12 @@ msm_gem_vm_close(struct drm_gpuvm *gpuvm)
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

