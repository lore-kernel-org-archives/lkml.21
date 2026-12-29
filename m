Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531798;
	b=tj2eEiw7LJ3nz+fZZq9LrMpxmIF/Q11MXJn/Y2fhjqVu7QQnOa3igBdQVRFmf//mgR5a
	 D3retuzAZrle08aBLEzzPbnMWWjOTM6ddJaqOps9HbHTVEJU1DAEgTldeg5+eLDWQbQAv
	 KNwAOIp6ZqLCH8H527uZtkSZzPgpMGauL4zPTwTKmVAf8O2iaVWyjHmMWQP0OoFIorsRQ
	 qaaCJkZoL4YdeDqubnPj1VJuzN4FDHIkCjBFiBPU3ohsA998B33w+MHc/FVQbyCj6zbmv
	 gC3Gvv+T2HYhS/TMRZ+PojZWhHCOBddNGLhPhUaGMOBC+tf38g/4IrimwqaLVvI7h/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QIbeX99xpBFAWS7XMe6flLIW/UanxlE/pXfHpYSnoJM=;
	b=aOAUK7Jb5MdZ3MB0fv0GvCo4btfj+CQ6JIxbNUwpZAEkQtoW9twqQUPfmlnukWUjW1Pp
	 9SlD5tUq0hauAv1HAEhCrPJMptKaiS6Qo4gqy1AxvCZQ6devwbPwcrVztV2qtzf5P1g9a
	 IMVNBGc5jnLzqo6XTaZGK81ar1vyZuHIKGNGAFo1GakrVtGZPTdGkFm0Qv/vaoyy5IoGd
	 O9REyTNlfB4R4jfF8uLxukrXxhu4bRrZcP+/TcXm2cnV5V9kTyjuDCPXJSWaLusbPy5nT
	 xyMMT9PStqxvu7VKYdD9Z7emVMYkUXVh64zyMAzPODrn7wLxFadpd/uZmHz9LnUXlYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xi56/cRA";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DA6606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 08:09:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xi56/cRA
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7656669f6so34680475ad.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 00:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798531797; x=1799136597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QIbeX99xpBFAWS7XMe6flLIW/UanxlE/pXfHpYSnoJM=;
        b=xi56/cRAzeDXngmhtCKJ1E7Vd3uFC2HrDUEWgB6BweOKwruk6xGkAADr8icW4Jpz4p
         2XsYVIOErK677E4RyafEMvv3tgmkqFuZyr/tHHcp5LNrjS3trgqusHR2T3nDa3h05W+n
         ttOSpiEihvvDSTpCs0p9QxAZOuXC2W9SeHXpBo9s7d+VAFZY+Hs16LMCSvelESEH4GZf
         TR9RUg/NFSOppPM+4OKy1qDDf/DNbF4DutqnBdYlquh3dqeNdnXEvpd+xnbZk/xXwXls
         ownKMWGea7eY/K5fsDHniLzCVaY1w61Mlh4Ehv70Hjcr6UF3lKPKGXHc8ZmuZ69KaG81
         gOIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798531797; x=1799136597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIbeX99xpBFAWS7XMe6flLIW/UanxlE/pXfHpYSnoJM=;
        b=xlnJwIuCObNjI2HuGGawZfmOYdL4z53fHDU0h3bOoCz/GiTH3yIAzGcjbfIpReBCzT
         3Kj+FbkhPN4KtXNDTze8y7swuHCOiXG8Zxw585HXaGll1v6gvNeF/XypZqQbLvstr0br
         z4nvXprnJbAFqRyHetuXu+nw3Upnz5T+2iKzWG8ibPq9yaVWxrec7WZwSN51ixZB90nj
         +eT/REpuboS0Q2uX18Rn4oJUAmRDk5PYyWlZhL20LejmxMpci7DmzU9stb6aecDdrC5V
         caxdC08c8oYzJjJLy5/y8CRQ89ldUhhWOZ5tAGCZ9EhutecffxtOfEyunNIcXA4mTbND
         qarA==
X-Forwarded-Encrypted: i=1; AL+hErGouAupqpT1XoUDckhIjbUgDWRq0niIPqGU9eVBvtlMaZPSUQUe3IXfn08aKWVmcHQxROWKQKaQIHImyjo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTb8G9VbEBetysAP4mc0XtdXnlRDGNvPblwG8IqqXJyLyEq5TF
	qsICSsx52ZxBWxESBX0fFkzEU2BcnqI/Lc0R0ueDyzZmxV7w8AjBHraV
X-Gm-Gg: AZFdTZfUYh2xqU3kQ2ej+mgkdsPeXLXJdA9X4AIRsvG26N2yolSIgqYx2nL/gUlmanM
	ywXGCjauScBlUEUr0c36zfRRZd4gV3DtzH0hsayVgwjHh8FKMIy8YMZIAyaJuaLK9NkU2heEvmO
	iMcfxAaH2bXznV8nzPkFYpKBfirgONoJ7uoF5YfReVfGYEekIrfr9O6m7logpLLJsE1sUlcewAp
	q0Abm7NLP0RDnmbDmNuQUaFNToebz3ZZQv4kDn0Gq+cTWdeZD425ZG2WOV6ANb29HZWLbr2vOAv
	IcEL0c6okWV7C/Sut3nUuKrE7i5HHVHh0+iseqMPO+K/dNwR9az6JDYLGLHkvggxqf/VgycG8Ba
	JJwAp05fq0Ns9pYUDpCDM+2ng9F8bd8GVUX9MQR0ZqlkGNhF4MJEYQbhnIG+Q/e07IvvcyVmm4v
	Ox0NJH7wPXqg+JwTmbsharUJRU0CKfZTaIjdVcvwFqv1brniV0VIi0iJjMTrVCBSdrxHYeiFOgA
	iua4hQKaEqkoM2XFTD9ReLoVBil8QQaSFp6NDTlAvIOyo+tPL9S5zVV2Qw4+ux0/FSPDrM6JDcY
	PaRDrP173VhS4aC5mlEuKuiImDnTZz2crBdHgpA36gEltXEl/PqXAVmK8LZwYEJF2A4qeYYtkJd
	06nMOpkIWWpPw
X-Received: by 2002:a17:903:2f8d:b0:2f7:349f:a766 with SMTP id d9443c01a7336-2f772395afemr170343295ad.33.1798531797414;
        Tue, 29 Dec 2026 00:09:57 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f840ffc8aasm18171225ad.58.2026.12.29.00.09.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:09:56 -0800 (PST)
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
Subject: [PATCH] drm/virtio: don't use freed virtqueues after a failed resume
Date: Tue, 29 Dec 2026 13:39:49 +0530
Message-ID: <20261229080949.2868013-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtgpu_freeze() deletes the virtqueues but keeps ctrlq.vq and cursorq.vq,
and virtgpu_restore() replaces them only when virtio_gpu_find_vqs()
succeeds. If it fails, or if the virtio core fails the resume before
calling it, the driver stays bound and the render node stays usable, so
the next command is added to a freed virtqueue. An ioctl from an
unprivileged client of the render node does that:

  BUG: KASAN: slab-use-after-free in virtio_gpu_queue_fenced_ctrl_buffer+0x1146/0x13e0
  Call Trace:
   virtio_gpu_queue_fenced_ctrl_buffer+0x1146/0x13e0
   virtio_gpu_cmd_create_resource+0x326/0x420
   virtio_gpu_object_create+0x883/0xa10
   virtio_gpu_resource_create_ioctl+0x431/0x9e0
   drm_ioctl_kernel+0x1e8/0x3d0
   drm_ioctl+0x5f7/0xbc0

Unbinding the driver afterwards hits a BUG_ON() in
virtqueue_detach_unused_buf().

Clear the pointers when the virtqueues are deleted. Commands are then
dropped as they are once the device is unplugged, a second suspend returns
early, and deinit leaves the virtqueues alone. A later resume which
succeeds sets the pointers again.

A dropped command never released the objects it carried. That happens on
unplug too, but now userspace can reach it, so release them. Without this,
unbinding after such a later resume warns "Memory manager not clean during
takedown".

Reproduced with KASAN in QEMU: suspend with pm_test=devices and use
failslab to fail the allocations under virtio_gpu_find_vqs(). With this
patch there are no reports after the failed resume, on unbind, or when a
second suspend and resume brings the device back. Suspend and hibernation
without the fault still work.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c |  7 +++++++
 drivers/gpu/drm/virtio/virtgpu_kms.c |  7 +++++--
 drivers/gpu/drm/virtio/virtgpu_vq.c  | 28 ++++++++++++++++++++--------
 3 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 52c174f9bff..5b80a2c72e0 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -199,6 +199,10 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 	struct virtio_gpu_device *vgdev = dev->dev_private;
 	int error;
 
+	/* A failed resume left nothing to suspend and no virtqueues. */
+	if (!vgdev->ctrlq.vq)
+		return 0;
+
 	error = drm_mode_config_helper_suspend(dev);
 	if (error) {
 		DRM_ERROR("suspend error: %d\n", error);
@@ -227,6 +231,9 @@ static int virtgpu_freeze(struct virtio_device *vdev)
 
 	virtio_reset_device(vdev);
 	vdev->config->del_vqs(vdev);
+	/* Commands must fail until virtgpu_restore() finds new ones. */
+	vgdev->ctrlq.vq = NULL;
+	vgdev->cursorq.vq = NULL;
 
 	return 0;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_kms.c b/drivers/gpu/drm/virtio/virtgpu_kms.c
index 1d4d3bf46a2..368b45779d0 100644
--- a/drivers/gpu/drm/virtio/virtgpu_kms.c
+++ b/drivers/gpu/drm/virtio/virtgpu_kms.c
@@ -352,8 +352,11 @@ void virtio_gpu_deinit(struct drm_device *dev)
 	flush_work(&vgdev->cursorq.dequeue_work);
 	flush_work(&vgdev->config_changed_work);
 	virtio_reset_device(vgdev->vdev);
-	virtio_gpu_reclaim_vbufs(vgdev);
-	vgdev->vdev->config->del_vqs(vgdev->vdev);
+	/* There are no virtqueues left after a failed resume. */
+	if (vgdev->ctrlq.vq) {
+		virtio_gpu_reclaim_vbufs(vgdev);
+		vgdev->vdev->config->del_vqs(vgdev->vdev);
+	}
 	mutex_destroy(&vgdev->obj_restore_lock);
 }
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_vq.c b/drivers/gpu/drm/virtio/virtgpu_vq.c
index d99fb9e326e..9975c917909 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vq.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vq.c
@@ -397,6 +397,9 @@ static int virtio_gpu_panic_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	if (vgdev->has_indirect)
 		elemcnt = 1;
 
+	if (!vq)
+		return -ENODEV;
+
 	if (vq->num_free < elemcnt)
 		return -ENOMEM;
 
@@ -425,6 +428,19 @@ int virtio_gpu_wait_queue(struct virtio_gpu_queue *vgvq, unsigned int num_elem)
 	return 0;
 }
 
+/* A command which cannot be queued still has to give up its objects. */
+static void virtio_gpu_drop_vbuf(struct virtio_gpu_device *vgdev,
+				 struct virtio_gpu_vbuffer *vbuf,
+				 struct virtio_gpu_fence *fence)
+{
+	if (vbuf->objs) {
+		if (fence)
+			virtio_gpu_array_unlock_resv(vbuf->objs);
+		virtio_gpu_array_put_free_delayed(vgdev, vbuf->objs);
+	}
+	free_vbuf(vgdev, vbuf);
+}
+
 static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 				     struct virtio_gpu_vbuffer *vbuf,
 				     struct virtio_gpu_fence *fence,
@@ -436,10 +452,8 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 	struct virtqueue *vq = vgdev->ctrlq.vq;
 	int ret, idx;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
-		if (fence && vbuf->objs)
-			virtio_gpu_array_unlock_resv(vbuf->objs);
-		free_vbuf(vgdev, vbuf);
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
+		virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 		return -ENODEV;
 	}
 
@@ -459,9 +473,7 @@ static int virtio_gpu_queue_ctrl_sgs(struct virtio_gpu_device *vgdev,
 		 * synchronize_srcu() wait in drm_dev_unplug().
 		 */
 		if (vgdev->vqs_released) {
-			if (fence && vbuf->objs)
-				virtio_gpu_array_unlock_resv(vbuf->objs);
-			free_vbuf(vgdev, vbuf);
+			virtio_gpu_drop_vbuf(vgdev, vbuf, fence);
 			drm_dev_exit(idx);
 			return -ENODEV;
 		}
@@ -620,7 +632,7 @@ static void virtio_gpu_queue_cursor(struct virtio_gpu_device *vgdev,
 	int idx, ret, outcnt;
 	bool notify;
 
-	if (!drm_dev_enter(vgdev->ddev, &idx)) {
+	if (!vq || !drm_dev_enter(vgdev->ddev, &idx)) {
 		free_vbuf(vgdev, vbuf);
 		return;
 	}
-- 
2.56.1

