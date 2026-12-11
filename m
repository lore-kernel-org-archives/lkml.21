Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981402;
	b=dj1fFGb3jpXS191ZOibXFmY4Jhf+Evs/CcMKe3Z8KwhEexsQcAI7HCKZgH8/TXJ5MBwK
	 26JnYVQUHO8E96k1XzZrRPBvRlx9OoZxskAokeMzVt9DqVrcmmdsPGHieLekZDums02DM
	 ExCq/O8Fup3MHcvDZYZwCc0kVMBub68DJdJ5KbXbg94VYryznP4AodgUI4rXltGiV+gad
	 FZBf4TrzwebVHQhK204iblGn+NMsBxe655lFw5XtFab8psRvC5/fDTENpfoONH6/2BDcS
	 nAJBuPb4fKQS7ZM6zpBQVQope1Vq8cRgiSNS6NGblWi0GLso/WBrSrlmcICVeQ30XFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
	b=cmrzCAn9v00bakPCqfGN5ok/2doMBRGkH3DMTh+kFxtsUvOMEMB+7mui3uJBH7aw4jYV
	 vcC2e6xHBNfL4hNEla9IipRjPeR/3nbD2sEnWAX5Treybei0we6dGhIomxvbDbvIiNEqU
	 H5ca2VY6v6D/IDXyrzvR1ydSkFUKD5T1y29yZepFXL2UzXrzMOKME9695MOCKtefQmzKG
	 7v4McsiEQ/siy5wz7+R7ZmcI/dSTMaD+kpXiT7Dqr9VZC+OVezXhmiJS8AR6qjkM8Kai+
	 HEuPLJj37Pt/PFTO5aY1O0KflzgS8p398iYsmFucGrhS3s9FKMv08zCuI8zDVOkdO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUBhDw+D;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72068606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72068606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUBhDw+D
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b265399b07so53981c88.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796981402; x=1797586202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
        b=FUBhDw+D1MWndsDqI5xS+ciM4jNrdlfzXANVvN41GEiay6E1bydTuA4ktLqS+9jTGV
         71TpLdH6UOg0i+en9zWFodloCwkTzHDmydir1UDJpfzIGWCiLP4x3xsjPdQbLP9yldjp
         HYHJmnqG0CneH6njNjAJuvr1T+ZfGyFZuPkG/X2uyjl4fnLX278RU9OcFUTqMtbLs22R
         jslJLOSIKWBTw2U2LWjCb3DWI14QogIvTUMEO5oZRq3RRue6B+tHgMdtc3ryuR+MEm7C
         Sh/aJDchX8MuZLrjyN6lFloG4LukQjuYBDXOu+iJKgt0oTECK0cbM8h1wFt6fh5B1uEj
         0e/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981402; x=1797586202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pzq81563K3hP17px4XKan1v4FXWoM4a1xOluNbLT8Bc=;
        b=SabwGWcP9ip24wIAUFZufivG1tLodV2mF8sChpQaPI4C5MCgSb9HHMO37nJSosmp5B
         XLW85j6OKdj5UenZnIUiFR7YhQpLRt7XtyS8OiZ6ugEGNH/2JV0fWPzrJg7RnEuLpKNl
         35yMr4ZGnpi1Aipb4l9PtnuX/oLO03tZMyj8daetDMLoxGt+miOUKnlA/XB17haaHI6V
         QlHCESGAt/piclM/8/Vln07+czkMM24LhQ+uoxZOnuNKBBw9JQQh9qdo72VXF5kYB3S4
         P9349XsJEHzslbBw37LLTSzw1csJsFOtePHAY661ykw/TdGo8zT36ahS7gDTEQeiUlWd
         zAKQ==
X-Forwarded-Encrypted: i=1; AL+hErGpUtsI0agMEqpH7zw6gzfEY2WBi+H1uYFE4RVJcZ2V37SnRp3x5KbkQeACbX04p3KfwrWRj5qqBm+Pqaw=@vger.kernel.org
X-Gm-Message-State: AB4q+uECBhKd45jLloaiBE6m5SdWYNjQGczjg5lq0JayrV3/zt/TcXeV
	bWqoKoABnOBZuhi3rPHfhqhYvR19IzcPewlb44fIM5ODXc1J+mKuwDQI
X-Gm-Gg: AZFdTZchJ6N2PAaMwQnAFWB+/GFAOb/kyLS0TkVs1orm8wA/dK1p/Np1ebFszOlY9Qu
	3IVgPrMZsue+FkM5EveI2Cgn+bT1r+b/fSzlkRq0fhgodgMn7l6y1lB+OoyxwmZkCvRoyd/Hhol
	Ocs0K4Y0CLwBo/R3q+v1+32NTR2m1APzAXvVLqcB0cgfkr+duOE3262+x32z8NcdWpr/BAaLnFg
	oeko0Z45QWq+kOMJnwm5Q/ZTZGRgE1TwuVID9TtvfqZW0MsLzUTzmrN0o2TkLjq/YoR4+fLpBZF
	EAofCtV04Lz4IcxS4SkAnE0pVNl+WbGkp1HheloOHz4p87khGWQDxBpZtujSa3ik2d/pLgVMcT8
	ZBIFL5qjr/dc1Z1Vr+9i656QXHsj8wDxkgiPYXDpNCDf1Pyg9xuzdrCn8KKi1Xr/dVS2lp+a9mb
	uRs125crbkZiW5fAuLMUOI9XYCnFUt9zPIBEMQyT/OL78wGGkHPuGfn3yfTUxx9CXifegN/SCzV
	Y4Qy5X4iO6eIYnmFEVVx8pe/uk1ys95pz4iw3i1Dl99iVIN0mdJFCGLLKHVEQQH9ugVvIbQumOx
	mXnZMALQRro4VAPaquVjAGr/9Jb6lm/ZRZ9xRHGFJlH5ysBB9Owl0DME/iEZ86ZJkj5s7cS9V5o
	c0EY=
X-Received: by 2002:a05:7300:c7cb:b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-389e36008e0mr2517628eec.2.1796981401507;
        Fri, 11 Dec 2026 01:30:01 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf81sm3862109eec.7.2026.12.11.01.29.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:30:01 -0800 (PST)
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
Subject: [PATCH v5 3/3] drm/msm: Destroy the VM_BIND entity when its queue is closed
Date: Fri, 11 Dec 2026 18:29:39 +0900
Message-ID: <20261211092939.789-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211092939.789-1-arpe1618@gmail.com>
References: <20261211092939.789-1-arpe1618@gmail.com>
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
VM_BIND job holds a reference to it.

msm_gem_vm_close() waits for the fences of VM_BIND jobs first, but when
a job is killed, e.g. on SIGKILL while the process exits, the scheduler
signals the fence of the job before it frees the job. The free can then
drop the last reference to the queue after drm_sched_fini() has run, and
the final put calls drm_sched_entity_destroy(), which reads the freed
run queue in drm_sched_entity_flush().

Destroy the VM_BIND entity when userspace closes the queue, on file
close or with DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE, instead of on the final
put, and refuse new VM_BIND jobs on a closed queue. In the
DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE path, do it after dropping ctxlock, as
destroying the entity waits for the jobs queued on it.

As a result, DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE on a VM_BIND queue now
waits (killably) for the jobs already queued on it, and a fatal signal
during that wait cancels the remaining ones, where they used to still
run. On file close, the jobs still queued when the wait gives up are now
always cancelled, as they already were when the exiting process had
been killed by SIGKILL, instead of being left on the entity. Cancelled
jobs apply their unmaps, release their pins and references, and mark
the VM unusable.

This was found with an AI coding assistant, which also drafted this
patch and its changelog. It has not been reproduced, and the change
has only been compile-tested.

Fixes: 92395af63a99 ("drm/msm: Add VM_BIND submitqueue")
Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
The scoped_guard() in msm_submitqueue_remove() relies on commit
ea69d489d3a6 ("drm/msm: Rework queuelock"), so trees older than v7.3
need a manual backport.

If DRM_IOCTL_MSM_SUBMITQUEUE_CLOSE should rather not block, the destroy
of closed VM_BIND queues could instead be deferred to file close, e.g.
with a per-context list of them. That would also keep the ioctl out of
a killable wait for the queued jobs, which the freezer cannot interrupt.

 drivers/gpu/drm/msm/msm_gem_vma.c     |  5 +++
 drivers/gpu/drm/msm/msm_gpu.h         |  6 ++++
 drivers/gpu/drm/msm/msm_submitqueue.c | 50 +++++++++++++++++++--------
 3 files changed, 47 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 46f91a426882..5b0b5be87cdc 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1618,6 +1618,11 @@ msm_ioctl_vm_bind(struct drm_device *dev, void *data, struct drm_file *file)
 	if (ret)
 		goto out_post_unlock;
 
+	if (queue->vm_bind_closed) {
+		ret = -ENOENT;
+		goto out_unlock;
+	}
+
 	if (args->flags & MSM_VM_BIND_FENCE_FD_IN) {
 		struct dma_fence *in_fence;
 
diff --git a/drivers/gpu/drm/msm/msm_gpu.h b/drivers/gpu/drm/msm/msm_gpu.h
index bbf8a42076c6..3162bffc7a86 100644
--- a/drivers/gpu/drm/msm/msm_gpu.h
+++ b/drivers/gpu/drm/msm/msm_gpu.h
@@ -627,6 +627,12 @@ struct msm_gpu_submitqueue {
 	struct kref ref;
 	struct drm_sched_entity *entity;
 
+	/**
+	 * @vm_bind_closed: the queue was closed by userspace, and its VM_BIND
+	 * entity is being or has been destroyed.  Protected by @lock.
+	 */
+	bool vm_bind_closed;
+
 	/** @_vm_bind_entity: used for @entity pointer for VM_BIND queues */
 	struct drm_sched_entity _vm_bind_entity[0];
 };
diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index cdfc7a6c6848..83c76c7732b5 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -89,9 +89,6 @@ void msm_submitqueue_destroy(struct kref *kref)
 
 	idr_destroy(&queue->fence_idr);
 
-	if (queue->entity == &queue->_vm_bind_entity[0])
-		drm_sched_entity_destroy(queue->entity);
-
 	msm_context_put(queue->ctx);
 
 	kfree(queue);
@@ -117,6 +114,25 @@ struct msm_gpu_submitqueue *msm_submitqueue_get(struct msm_context *ctx,
 	return NULL;
 }
 
+/*
+ * The VM_BIND scheduler is torn down by msm_gem_vm_close() when the file is
+ * closed, but a VM_BIND queue can outlive that, as long as a job still holds
+ * a reference to it.  So destroy the VM_BIND entity here, when userspace
+ * closes the queue, rather than on the final put.  Both ways a queue is taken
+ * off ctx->submitqueues come through here.
+ */
+static void msm_submitqueue_close_vm_bind(struct msm_gpu_submitqueue *queue)
+{
+	if (queue->entity != &queue->_vm_bind_entity[0])
+		return;
+
+	mutex_lock(&queue->lock);
+	queue->vm_bind_closed = true;
+	mutex_unlock(&queue->lock);
+
+	drm_sched_entity_destroy(queue->entity);
+}
+
 void msm_submitqueue_close(struct msm_context *ctx)
 {
 	struct msm_gpu_submitqueue *queue, *tmp;
@@ -129,8 +145,7 @@ void msm_submitqueue_close(struct msm_context *ctx)
 	 * be any more user ioctls coming our way
 	 */
 	list_for_each_entry_safe(queue, tmp, &ctx->submitqueues, node) {
-		if (queue->entity == &queue->_vm_bind_entity[0])
-			drm_sched_entity_flush(queue->entity, MAX_WAIT_SCHED_ENTITY_Q_EMPTY);
+		msm_submitqueue_close_vm_bind(queue);
 		list_del(&queue->node);
 		msm_submitqueue_put(queue);
 	}
@@ -336,7 +351,7 @@ int msm_submitqueue_query(struct drm_device *drm, struct msm_context *ctx,
 
 int msm_submitqueue_remove(struct msm_context *ctx, u32 id)
 {
-	struct msm_gpu_submitqueue *entry;
+	struct msm_gpu_submitqueue *entry, *queue = NULL;
 
 	if (!ctx)
 		return 0;
@@ -348,16 +363,23 @@ int msm_submitqueue_remove(struct msm_context *ctx, u32 id)
 	if (!id)
 		return -ENOENT;
 
-	guard(rwsem_write)(&ctx->ctxlock);
-
-	list_for_each_entry(entry, &ctx->submitqueues, node) {
-		if (entry->id == id) {
-			list_del(&entry->node);
-			msm_submitqueue_put(entry);
-			return 0;
+	scoped_guard(rwsem_write, &ctx->ctxlock) {
+		list_for_each_entry(entry, &ctx->submitqueues, node) {
+			if (entry->id == id) {
+				list_del(&entry->node);
+				queue = entry;
+				break;
+			}
 		}
 	}
 
-	return -ENOENT;
+	if (!queue)
+		return -ENOENT;
+
+	/* Not under ctxlock: destroying the entity can wait for its jobs */
+	msm_submitqueue_close_vm_bind(queue);
+	msm_submitqueue_put(queue);
+
+	return 0;
 }
 
-- 
2.43.0

