Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591324;
	b=WNro7fVIPPIKd0HgjQVxnJQQVGwOVXksz0cHx2J5lBXCqbK3w5qhjxRBMfagqS3vGNdL
	 cZuZHGtBv6zB4+Vol3VgjGQ7j4tEzOaz0UumpP2u7ZkWrrSk6W0nnLk1CdLubNhchcKYZ
	 M3TR67sccNgkZFY+X5g5sM8gHzpep6bRadKqvCGHZ+iJcQzrw6WXoaqEw1gFFoplNKnhF
	 GK6PfyeE+yc1PvUHzGOCvpol3+1/7dDRj++A9x/drKKjzaAI1naMakR97xQMATyW1F1rT
	 GjuyU9FIR2gS+nr2SvIsiVj3ClX0eQ4NlNo8oxIxlsrONAmaTv+gteRHQHVEArr7Erg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AInP4ZDAtRSAlF7ZXTPJFTWqfPFBK0zuY9n2bnTYpE0=;
	b=xn4SxuPJWNygHsPQJ+G4wFoX32qyUS3PO5Bccl8fU3j35CT5rJXp1tUL0itu8LzMulvs
	 qY3PdWI+EQqd95rITEt/KnBJaPfs/NVtqZ/HoR8wanBwtR28BdjmEdKXGzUvuX3zLj3RG
	 Wo6sObXDTun6J+xkAiAZshmsxTCLt8w5M2EU2BLTjsQSUVRA5Uh3v9w/bWV9kN7g72Dgk
	 T1iPEC3dwLBvjjskrE6GEhyb8G0+ApeBQqVTEjUSsmYtdhtdLOvHohDj5zRVrxxWqVxWb
	 jPyj8bWp3OGvqWNzyr6hrktBKPYHCFds7L0CiED3Wh38neu82pb3we9AeuYnlAjg1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnmboMkv;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9938606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9938606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YnmboMkv
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f47a86637fso34462585ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591322; x=1799196122; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AInP4ZDAtRSAlF7ZXTPJFTWqfPFBK0zuY9n2bnTYpE0=;
        b=YnmboMkvpNavoSNknUPf+MkC4GHgMZQ0+pY4rRQH45aDAs5W7ci1X0M5ohkDBDOCYj
         ysf0ZrcE8qMBls4VM0MD8D+kk1bZLhEFAXmXpKID5V2DSP2yxeqiEZU3jbPQkeB+OfEU
         I+nBUjt+RIFJsOmbV/45bY1BVZUUqam/OzvfKwdPNHIAkd4qRcDrISjDSpyFUNsJsyPY
         BNddmhyB2W4iU7kpOlTXkLMD/gVDh4s4AWZFWdiqNyAUHIpP6i0+x9p8DOWMH1Rbl3hW
         T1jcp4o8asbN7TGnn8cGQxGXG6yxnh4mC0FLWvcx0qN15XKdnUOV8Sk5XcOU7p4iH3JN
         2pQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591322; x=1799196122;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AInP4ZDAtRSAlF7ZXTPJFTWqfPFBK0zuY9n2bnTYpE0=;
        b=mDkbYaeQCvIdDMJERVBf/jMMvxEWa0vyym+PuI1nwNyIEogmSc0JKLuaeYqUNuPYKx
         YI3c4MCOJDBSPb8vYlwQ29ZrOG7xFgGzvTDamRooXv6OxtevJetgtlXPJbVIuLOLkww1
         6HOztkJDRDJf5yVN/Hd5qmUWl2Wwiz8LBT1JfdQD0+R0entX2p1UCfTXreeYOAT35fd6
         VaEVQBtSrGtUyq6C7osmYfdQyejYPfhVXxP1r0I+IC0NZJ+D5+jgwkDYb4O7jmICmaxk
         Zl6hbbvJALDBlJrEi7TbKbkO3gMAAvIsMlmG2NZLgUPSqnKIOIpvx9/thYv+ymYcayDl
         e5BQ==
X-Forwarded-Encrypted: i=1; AL+hErFzjVjfFfMG5axTyK4zd+7axmMyGqKkTolGPWFoFtbxJiVEJ/nkPYOXVevanBuLRz3DoPtu4zVJrlrWnRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCIa5tcGyGPId9cHojaU1dpPlTlGCkaacy03/nhhNuR+xTjr/W
	JgQtKgG8LXTRym+GyAfjNWZTefCHpx9fQ+TMO95GCdOrCVXAwo3kdocT
X-Gm-Gg: AZFdTZdq+6yXfQWB3Q3kim56Ktdhvdq+wx3pUds93pZYiv0d5wDRhB0lOlVhaIybNqj
	DqwTDT85DBa1x9PrUB9whR7juXQTZANWQKcaDiFNDdrjOaI28JXsP5InLzq2ih0asp6vi82Vmop
	mzaXmHSNCcEIde/3usU4zf+vgXJr1iZDi9a/C3rgA2HHnW9Ky3mQtHQj4SzbWZDxErg9PugcLQb
	DTl3txvO/Z6zRGBAb502VokMOLuDkfRigqoIuadn4+Sp/WYy5kPxJqZ9n1FnPY3ArtKz4pc1kmX
	r93c1xsbjKa2GA7qLHdB4ZWpguJr+hzG+HsKgcUFEA1oLJJXDXKmoI93wSf6B7UkxNOXFZJfDcb
	1W/cC5lYjc3+XV/wnZzC1Ez/WrhFvUhPVryu84hovkanxJIeVnlLdj9u/P87VLk0slon+Y2g3n8
	Ui7OnnqucLl9PMTP9dxkNhfUo08K+EX5t/y+jt5PB5GpE8aEvS4PaqNRzgy0rw9UeaPypmzYQ0I
	jMyBfPR9mXX+egA5hzI9ywFtQpwDp2xXXYQ2VAjhsgCdQS/PKtnxxg0C99Z8DLfKT3Q0dwEzA/G
	eLPaJKD5uPMUDrewxgon+GqWULWFNhNijgY2i/JnD0oMaPaZ9dvEZJkTfOhck+M5oqyult9cl27
	4l/6C8TI5S8rG
X-Received: by 2002:a17:90b:3149:b0:3bb:fd09:9f13 with SMTP id 98e67ed59e1d1-3bbfd09a348mr15232312a91.11.1798591321965;
        Tue, 29 Dec 2026 16:42:01 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:42:01 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v10 2/4] drm/virtio: stop the queues before deleting them on suspend
Date: Wed, 30 Dec 2026 06:11:39 +0530
Message-ID: <20261230004141.3556022-3-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230004141.3556022-1-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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

virtgpu_freeze() waits for the queues to drain and then deletes them, but
nothing keeps the queues empty. A completion which arrives during the wait
schedules the dequeue work, which can schedule obj_free_work, and releasing
an object queues a command. A worker can then use a virtqueue which is
being reset or deleted.

The queue also looks empty before the completions which emptied it have
released their objects, so wait for the workers as well before stopping it,
or the release of a resource would never reach the host.

Stop each queue under its lock once it has drained, so that no command is
added afterwards, and after the device reset wait for the workers before
deleting the virtqueues. Reopen the queues on resume once the device is
ready. Stop the cursor queue first: at this point only the control queue is
still fed by workers, so no command is lost if the suspend is abandoned
because a queue does not drain.

Two users touch a virtqueue without the lock. A kick is sent after the lock
is dropped, so send it inside an RCU read-side section and wait for a grace
period before deleting the virtqueues. A caller waiting for free space can
wake after the virtqueue is gone, so check for space inside an RCU
read-side section too.

Found by review. The lost release was reproduced in QEMU by holding back
the completion of a transfer until suspend waits for the queue. The other
races were not reproduced.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c   |  27 +++++-
 drivers/gpu/drm/virtio/virtgpu_drv.h   |   6 +-
 drivers/gpu/drm/virtio/virtgpu_plane.c |   4 +-
 drivers/gpu/drm/virtio/virtgpu_vq.c    | 116 ++++++++++++++++++++++---
 4 files changed, 135 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index edd287e03e8..196003a57a9 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -219,19 +219,35 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 
-	error = virtio_gpu_wait_queue(&vgdev->ctrlq, vgdev->ctrlq.vq->num_max);
+	error = virtio_gpu_stop_queue(vgdev, &vgdev->cursorq);
 	if (error) {
-		DRM_ERROR("ctrlq wait failed: %d\n", error);
+		DRM_ERROR("cursorq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
-	error = virtio_gpu_wait_queue(&vgdev->cursorq, vgdev->cursorq.vq->num_max);
+	error = virtio_gpu_stop_queue(vgdev, &vgdev->ctrlq);
 	if (error) {
-		DRM_ERROR("cursorq wait failed: %d\n", error);
+		DRM_ERROR("ctrlq wait failed: %d\n", error);
 		goto err_resume;
 	}
 
+	/*
+	 * Kicks are sent and free space is checked without the queue lock, wait
+	 * for any still running.
+	 */
+	synchronize_rcu();
+
 	virtio_reset_device(vdev);
+
+	/*
+	 * The queues are stopped and the device cannot interrupt any more. Wait
+	 * for workers which may still be using a virtqueue before deleting
+	 * them, obj_free_work last as the ctrl dequeue work can schedule it.
+	 */
+	flush_work(&vgdev->ctrlq.dequeue_work);
+	flush_work(&vgdev->cursorq.dequeue_work);
+	flush_work(&vgdev->obj_free_work);
+
 	/* Commands must fail until virtgpu_restore() finds new ones. */
 	vgdev->ctrlq.vq = NULL;
 	vgdev->cursorq.vq = NULL;
@@ -240,6 +256,7 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	return 0;
 
 err_resume:
+	virtio_gpu_start_queue(&vgdev->cursorq);
 	virtgpu_hibernation_restore(vgdev);
 
 	drm_mode_config_helper_resume(dev);
@@ -267,6 +284,8 @@ static int virtgpu_restore(struct virtio_device *vdev)
 	}
 
 	virtio_device_ready(vdev);
+	virtio_gpu_start_queue(&vgdev->ctrlq);
+	virtio_gpu_start_queue(&vgdev->cursorq);
 
 	virtgpu_hibernation_restore(vgdev);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.h b/drivers/gpu/drm/virtio/virtgpu_drv.h
index 7ff4ba6de92..2d46daca22b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.h
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.h
@@ -235,6 +235,8 @@ struct virtio_gpu_plane_state {
 struct virtio_gpu_queue {
 	struct virtqueue *vq;
 	spinlock_t qlock;
+	/* Set under qlock: the queue takes no more commands. */
+	bool stopped;
 	wait_queue_head_t ack_queue;
 	struct work_struct dequeue_work;
 	uint32_t seqno;
@@ -464,7 +466,9 @@ void virtio_gpu_dequeue_ctrl_func(struct work_struct *work);
 void virtio_gpu_dequeue_cursor_func(struct work_struct *work);
 void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev);
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev);
-int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem);
+int virtio_gpu_stop_queue(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_queue *vgvq);
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq);
 
 int
 virtio_gpu_cmd_resource_assign_uuid(struct virtio_gpu_device *vgdev,
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index ca6f9202fd4..60768f06f94 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -551,8 +551,8 @@ static void virtio_panic_flush(struct drm_plane *plane)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	struct drm_rect rect;
 
-	/* No virtqueues after a failed resume, queuing would only leak. */
-	if (!vgdev->ctrlq.vq)
+	/* No usable virtqueue, queuing would only leak. */
+	if (!vgdev->ctrlq.vq || vgdev->ctrlq.stopped)
 		return;
 
 	rect.x1 = 0;
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index f6bbfa53e1f..61effeca71c 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -406,7 +406,7 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
-	if (!vq)
+	if (!vq || vgdev->ctrlq.stopped)
 		return -ENODEV;
 
 	if (vq->num_free < elemcnt)
@@ -423,7 +423,8 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	return 0;
 }
 
-int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
+static int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq,
+				 unsigned int num_elem)
 {
 	int ret;
 
@@ -437,6 +438,72 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/*
+ * Wait for the queue to drain and, with nothing left in flight, stop it so that
+ * it can be deleted. Workers can queue commands until then.
+ */
+int virtio_gpu_stop_queue(struct virtio_gpu_device *vgdev,
+			  struct virtio_gpu_queue *vgvq)
+{
+	bool empty;
+	u32 seqno;
+	int ret;
+
+	for (;;) {
+		ret = virtio_gpu_wait_queue(vgvq, vgvq->vq->num_max);
+		if (ret)
+			return ret;
+
+		spin_lock(&vgvq->qlock);
+		empty = vgvq->vq->num_free == vgvq->vq->num_max;
+		seqno = vgvq->seqno;
+		spin_unlock(&vgvq->qlock);
+		if (!empty)
+			continue;
+
+		/*
+		 * The queue looks empty before the last completions have
+		 * released their objects, which queues more commands.
+		 */
+		flush_work(&vgvq->dequeue_work);
+		flush_work(&vgdev->obj_free_work);
+
+		spin_lock(&vgvq->qlock);
+		if (seqno == vgvq->seqno)
+			break;
+		spin_unlock(&vgvq->qlock);
+	}
+	WRITE_ONCE(vgvq->stopped, true);
+	spin_unlock(&vgvq->qlock);
+
+	return 0;
+}
+
+void virtio_gpu_start_queue(struct virtio_gpu_queue *vgvq)
+{
+	spin_lock(&vgvq->qlock);
+	/* Pairs with virtio_gpu_queue_has_room(), which sees the new vq. */
+	smp_store_release(&vgvq->stopped, false);
+	spin_unlock(&vgvq->qlock);
+}
+
+/*
+ * The virtqueue can be deleted and replaced while a caller sleeps. Freeze waits
+ * for a grace period after stopping the queue, before it does that.
+ */
+static bool virtio_gpu_queue_has_room(struct virtio_gpu_queue *vgvq,
+				      unsigned int num_elem)
+{
+	bool ret;
+
+	rcu_read_lock();
+	/* Acquire: pairs with the release in virtio_gpu_start_queue(). */
+	ret = smp_load_acquire(&vgvq->stopped) || vgvq->vq->num_free >= num_elem;
+	rcu_read_unlock();
+
+	return ret;
+}
+
 /*
  * A command which cannot be queued still has to give up its objects and
  * signal its fence, which would otherwise never happen.
@@ -470,10 +537,10 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     int outcnt,
 				     int incnt)
 {
-	struct virtqueue *vq = vgdev->ctrlq.vq;
+	struct virtqueue *vq;
 	int ret, idx;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
@@ -484,11 +551,20 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 again:
 	spin_lock(&vgdev->ctrlq.qlock);
 
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
+		drm_dev_exit(idx);
+		return -ENODEV;
+	}
+
+	vq = vgdev->ctrlq.vq;
 	if (vq->num_free < elemcnt) {
 		spin_unlock(&vgdev->ctrlq.qlock);
 		virtio_gpu_notify(vgdev);
 		wait_event(vgdev->ctrlq.ack_queue,
-			   vq->num_free >= elemcnt || vgdev->vqs_released);
+			   virtio_gpu_queue_has_room(&vgdev->ctrlq, elemcnt) ||
+			   vgdev->vqs_released);
 		/*
 		 * Set by virtio_gpu_release_vqs() to unblock
 		 * synchronize_srcu() wait in drm_dev_unplug().
@@ -625,18 +701,26 @@ void virtio_gpu_panic_notify(struct virtio_gpu_device *vgdev)
 
 void virtio_gpu_notify(struct virtio_gpu_device *vgdev)
 {
+	struct virtqueue *vq;
 	bool notify;
 
-	if (!vgdev->ctrlq.vq || !atomic_read(&vgdev->pending_commands))
+	if (!atomic_read(&vgdev->pending_commands))
 		return;
 
 	spin_lock(&vgdev->ctrlq.qlock);
+	if (vgdev->ctrlq.stopped) {
+		spin_unlock(&vgdev->ctrlq.qlock);
+		return;
+	}
+	vq = vgdev->ctrlq.vq;
 	atomic_set(&vgdev->pending_commands, 0);
-	notify = virtqueue_kick_prepare(vgdev->ctrlq.vq);
+	notify = virtqueue_kick_prepare(vq);
+	rcu_read_lock();
 	spin_unlock(&vgdev->ctrlq.qlock);
 
 	if (notify)
-		virtqueue_notify(vgdev->ctrlq.vq);
+		virtqueue_notify(vq);
+	rcu_read_unlock();
 }
 
 static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
@@ -648,12 +732,12 @@ static int virtio_gpu_queue_ctrl_buffer(struct virtio_gpu_device *vgdev,
 static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 				    struct virtio_gpu_vbuffer *vbuf)
 {
-	struct virtqueue *vq = vgdev->cursorq.vq;
+	struct virtqueue *vq;
 	struct scatterlist *sgs[1], ccmd;
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
@@ -664,11 +748,19 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 
 	spin_lock(&vgdev->cursorq.qlock);
 retry:
+	if (vgdev->cursorq.stopped) {
+		spin_unlock(&vgdev->cursorq.qlock);
+		free_vbuf(vgdev, vbuf);
+		drm_dev_exit(idx);
+		return;
+	}
+	vq = vgdev->cursorq.vq;
 	ret = virtqueue_add_sgs(vq, sgs, outcnt, 0, vbuf, GFP_ATOMIC);
 	if (ret == -ENOSPC) {
 		spin_unlock(&vgdev->cursorq.qlock);
 		wait_event(vgdev->cursorq.ack_queue,
-			   vq->num_free >= outcnt || vgdev->vqs_released);
+			   virtio_gpu_queue_has_room(&vgdev->cursorq, outcnt) ||
+			   vgdev->vqs_released);
 		/* See comment in virtio_gpu_queue_ctrl_sgs(). */
 		if (vgdev->vqs_released) {
 			free_vbuf(vgdev, vbuf);
@@ -686,10 +778,12 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 		notify = virtqueue_kick_prepare(vq);
 	}
 
+	rcu_read_lock();
 	spin_unlock(&vgdev->cursorq.qlock);
 
 	if (notify)
 		virtqueue_notify(vq);
+	rcu_read_unlock();
 
 	drm_dev_exit(idx);
 }
-- 
2.56.1

