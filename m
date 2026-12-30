Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591334;
	b=VtQ/xJlIZ+WlttW9D/shCJ3VhS0AN95D1u2hZGoKMK0UnDhwwJ9zuge0pPMzuJKSXlUq
	 agSyX6kSXju6dsAFELe1Kxwh1nolTWYUNOvRZkWoo2jjzjEyWtTMhOV/8KLSPvehEuJYc
	 wVxYHahtwZLYqNoza7I/afC7Y6JOi5LBGo71VNXfOwDuY7fNkaxkrDJVciJ3qO9QHHwfU
	 zQO3YHSy+EZTgrqO707WUM13PX7jHRB6q1O4cvTX8fxg7pN+DIwArcHHRxhGHBFenWmEU
	 8syLw9hzLm1cB9HG+PEZr5N0MATWeBeHzujT/Z3vDCwst6+MHFiVt32PEE58Q0VDgvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
	b=KPFPpmPK2YD37GevhtIjrOslGF21F8PGbfUpdUfTEF8WVHHpRQqqFYOH3NcnWSHaEXID
	 OnJRMrqP/mQxfw4st8uOeXYnhZqY30FgvXS+zc7feMSteV0rDk0iRXRqJQycPeohCNXdB
	 8BFDj5NnGydvAffeNNFLjvC4KQ5WRclDhsVj7b6faWYht8dEhPA3zstipBSuEEpcmar0y
	 1rCCrOJfeCgfATarSGVd7YIwZDdkyJtKLdM8b5zbbfDH9XVXiJ8U3jVBAA7zDxt3YlpYb
	 4epPaVA2blqwM9PC3OpbNkxe/0ocJmgxSf/5fQGHtutBfWZ4lLQ4l5CYAtTljYFYrag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkDygG4t;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C0B606A68E
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 00:42:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C0B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkDygG4t
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7a7d28898so41450375ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 16:42:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591333; x=1799196133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
        b=ZkDygG4t4mEYOjXVArurcMmeNfNpkseDQtO2cOTNURtaVAKdAHXI29nlzzVc2Lx+sl
         EBcBHhMKFJC8DAbK0+yNNtNs52N3NB39fKXmwEjhRars1rD8FbtjBNrKArgg9QSl5BWV
         JK+hjePkydNXWE1DjlWuKV/iszfA719dGH+GEpAz6P3CPQTDq09odS1c8KsNNFZhtAaE
         eHXbP92kUZKP7NxV3LyHC80ru3pfz+piYxEzuAd/oXcUotg4qXTT7J0mFY2uzEUkFyYJ
         WPAdu/hAPUto9FfgHVcxvFh17tHP5d97ndKfW1J0gscvxmYAuLvfUWwD3pBxCDXsS3H6
         5qiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591333; x=1799196133;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xU0lGaeWlYcDLVixeqjrUs5uHa86MQVhzhj+1n3FTJY=;
        b=JbbHp3DHy86BahQvaDJKU8X6dK9SamCA1qm1rDg0oskLfBtQShKZXItP13rd6UNbGP
         zrDCCBSG70gug/TriB2pHYJawoU/gV1MXZIOT9pdZ8pETTc0oa1GybELe3imisvRxji2
         yE8P7Vc/w7SgJxM0ObzEKOhtss0w94i+/DT3f3Bqo2FWIjEKuQHkOcApTjUjyFbO3I7n
         E7x1Tr+1g7IHkkV9WBSdXFazFvl05CBcVRa+1Q7pPbGpUH/SF8Zvl27TgGy1pxazAO18
         lB/mAdChPcrF/RMhvh4BB5IEgEt6dpENaxI+7vWlSoVvwJKOaL6898BM3BxqzubfKAE5
         BTKQ==
X-Forwarded-Encrypted: i=1; AL+hErGP52RijQPpY+98d2bv0+KUZdfN4UDdQFjvjykbdqoxjQBmG8oRzQ3bcavwFLC5xtutwN9NZ4z1VsTMgHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHPnE0JS0CO5MosdjCPHY0fli5BTVGjgrZocwied830bNHeZlf
	BHR81FP8ypWRacZBqrFl2AtHZUfplWDheWhfwUvjUT6L7SKKyNIAbPJtaFd5/QZVdJk=
X-Gm-Gg: AZFdTZeZAThrc9EzQwO+LO/waOkBScHP2UR8UyvH8kWm+pqHqSJGPwpFVnH0lIUzopm
	hE5uVVP2HTNtkGHtbuwjg6hHEju55bDyXeAJgv33RU01TJnsxVDtQw32yDRUT8wBrxG4Ax/DVzq
	voy3xKHX1qYl/WjsgGCl58bPCN1VtssVN8cb5b9ZUOErGsEu4HOryW2AX5YGbsNLhX8Lw2FDnLV
	98pFQn6ykXd7t+mc1wVAGXuZUbkH16oH+W7xHQFK4mJRjkijDFuofuBa84MwUecrIzUXlncUHS6
	GsTui/PpxWibTcU3M1EbHZc5U49T4sgTubGjQefbG+CsoNhdUCP1KsLawIX7DtwFVTobs1IQhfT
	u9DdQnH87vROSxIktgrKLc4s1ar2ihI/HvrKDXyj8QLnGCxIh8QHsCuC8WnD+fYk78jgfbZcSyG
	52WGIqxo95jxN1YAzUXTiK2KSPofGQPG4DtBqSg1wdH7pPUjdcDu4pHrgycF0fZphcoqorfCl70
	V14BpLo/rm1cIy+7XttERZ0FjJCUdkjEIL3Ri6gd8O9RVszYDOda+/3Df2MFuJ3N2MkYw0CVsM0
	Q6pyttWjgCDZlV8N9hvnIB1bknn+3E82zXbzeMBn4yrQIxQv8COww+dW+zN+atD1C18kzFogYBg
	yrT1qXL/IQIq6
X-Received: by 2002:a17:90b:1c09:b0:3b8:95c9:c467 with SMTP id 98e67ed59e1d1-3bbbb6b9a25mr21061273a91.42.1798591332613;
        Tue, 29 Dec 2026 16:42:12 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:42:12 -0800 (PST)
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
	Wahid Khan <wahidzk0091@gmail.com>
Subject: [PATCH v10 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 06:11:41 +0530
Message-ID: <20261230004141.3556022-5-wahidzk0091@gmail.com>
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

A failed resume leaves the queues stopped and commands are dropped, but
the ioctls which queue them still report success. An execbuffer returns a
fence which has already failed, and a new resource exists only in the
guest.

Return -ENODEV from the ioctls which create resources, contexts or
handles, submit commands or transfer data, so that userspace can tell that
the device is gone.

Fail plane updates, modesets, dma-buf exports and mmap() of VRAM blobs
too. Disabling a plane or a CRTC still works, so that unbind can shut the
display down.

Userspace is frozen while suspend and resume stop and restart the queues,
so it only finds them stopped after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_display.c | 10 ++++++++++
 drivers/gpu/drm/virtio/virtgpu_gem.c     |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c   | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_plane.c   |  5 +++++
 drivers/gpu/drm/virtio/virtgpu_prime.c   |  8 ++++++++
 drivers/gpu/drm/virtio/virtgpu_submit.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_vram.c    |  3 +++
 7 files changed, 50 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed03b8..6ae6ac92c14 100644
--- a/drivers/gpu/drm/virtio/virtgpu_display.c
+++ b/drivers/gpu/drm/virtio/virtgpu_display.c
@@ -25,6 +25,7 @@
  * OTHER DEALINGS IN THE SOFTWARE.
  */
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_damage_helper.h>
 #include <drm/drm_edid.h>
@@ -122,6 +123,15 @@ static void virtio_gpu_crtc_atomic_disable(struct drm_crtc *crtc,
 static int virtio_gpu_crtc_atomic_check(struct drm_crtc *crtc,
 					struct drm_atomic_commit *state)
 {
+	struct virtio_gpu_device *vgdev = crtc->dev->dev_private;
+	struct drm_crtc_state *crtc_state =
+		drm_atomic_get_new_crtc_state(state, crtc);
+
+	/* The modeset would be dropped. Turning the CRTC off has to work. */
+	if (READ_ONCE(vgdev->ctrlq.stopped) && crtc_state->enable &&
+	    drm_atomic_crtc_needs_modeset(crtc_state))
+		return -ENODEV;
+
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..2045c252018 100644
--- a/drivers/gpu/drm/virtio/virtgpu_gem.c
+++ b/drivers/gpu/drm/virtio/virtgpu_gem.c
@@ -68,6 +68,9 @@ int virtio_gpu_mode_dumb_create(struct drm_file *file_priv,
 	int ret;
 	uint32_t pitch;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (args->bpp != 32)
 		return -EINVAL;
 
@@ -106,6 +109,9 @@ int virtio_gpu_gem_object_open(struct drm_gem_object *obj,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct virtio_gpu_object_array *objs;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (!vgdev->has_virgl_3d)
 		goto out_notify;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b35..474917c4695 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -143,6 +143,9 @@ static int virtio_gpu_resource_create_ioctl(struct drm_device *dev, void *data,
 	uint32_t handle = 0;
 	struct virtio_gpu_object_params params = { 0 };
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (vgdev->has_virgl_3d) {
 		virtio_gpu_create_context(dev, file);
 		params.virgl = true;
@@ -241,6 +244,9 @@ static int virtio_gpu_transfer_from_host_ioctl(struct drm_device *dev,
 	if (vgdev->has_virgl_3d == false)
 		return -ENOSYS;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	virtio_gpu_create_context(dev, file);
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
@@ -314,6 +320,9 @@ static int virtio_gpu_transfer_to_host_ioctl(struct drm_device *dev, void *data,
 	int ret;
 	u32 offset = args->offset;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
 		return -ENOENT;
@@ -561,6 +570,9 @@ static int virtio_gpu_resource_create_blob_ioctl(struct drm_device *dev,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct drm_virtgpu_resource_create_blob *rc_blob = data;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (verify_blob(vgdev, vfpriv, &params, rc_blob,
 			&guest_blob, &host3d_blob))
 		return -EINVAL;
@@ -643,6 +655,9 @@ static int virtio_gpu_context_init_ioctl(struct drm_device *dev,
 	if (!vgdev->has_context_init || !vgdev->has_virgl_3d)
 		return -EINVAL;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	/* Number of unique parameters supported at this time. */
 	if (num_params > 4)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 60768f06f94..0e6945798c9 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -109,12 +109,17 @@ static int virtio_gpu_plane_atomic_check(struct drm_plane *plane,
 										 plane);
 	struct virtio_gpu_object *bo;
 	bool is_cursor = plane->type == DRM_PLANE_TYPE_CURSOR;
+	struct virtio_gpu_device *vgdev = plane->dev->dev_private;
 	struct drm_crtc_state *crtc_state;
 	int ret;
 
 	if (!new_plane_state->fb || WARN_ON(!new_plane_state->crtc))
 		return 0;
 
+	/* The update would be dropped. Disabling a plane still has to work. */
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	/*
 	 * Ignore damage clips if the framebuffer attached to the plane's state
 	 * has changed since the last plane update (page-flip). In this case, a
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..64a8bbe71d8 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -114,6 +114,10 @@ struct dma_buf *virtgpu_gem_prime_export(struct drm_gem_object *obj,
 	bool blob = bo->host3d_blob || bo->guest_blob;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 
+	/* The UUID request would be dropped. */
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return ERR_PTR(-ENODEV);
+
 	if (!blob) {
 		if (vgdev->has_resource_assign_uuid) {
 			ret = virtio_gpu_resource_assign_uuid(vgdev, bo);
@@ -312,6 +316,7 @@ int virtgpu_dma_buf_obj_resubmit(struct virtio_gpu_device *vgdev,
 }
 
 static const struct drm_gem_object_funcs virtgpu_gem_dma_buf_funcs = {
+	.open = virtio_gpu_gem_object_open,
 	.free = virtgpu_dma_buf_free_obj,
 };
 
@@ -349,6 +354,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
 		}
 	}
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return ERR_PTR(-ENODEV);
+
 	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
 		return drm_gem_prime_import(dev, buf);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_submit.c b/drivers/gpu/drm/virtio/virtgpu_submit.c
index 6580ece6587..44e88ecbb9b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_submit.c
+++ b/drivers/gpu/drm/virtio/virtgpu_submit.c
@@ -488,6 +488,9 @@ int virtio_gpu_execbuffer_ioctl(struct drm_device *dev, void *data,
 	if (!vgdev->has_virgl_3d)
 		return -ENOSYS;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	if (exbuf->flags & ~VIRTGPU_EXECBUF_FLAGS)
 		return ret;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_vram.c b/drivers/gpu/drm/virtio/virtgpu_vram.c
index 01241ce4d07..9f162a5ca2a 100644
--- a/drivers/gpu/drm/virtio/virtgpu_vram.c
+++ b/drivers/gpu/drm/virtio/virtgpu_vram.c
@@ -45,6 +45,9 @@ static int virtio_gpu_vram_mmap(struct drm_gem_object *obj,
 	if (!(bo->blob_flags & VIRTGPU_BLOB_FLAG_USE_MAPPABLE))
 		return -EINVAL;
 
+	if (READ_ONCE(vgdev->ctrlq.stopped))
+		return -ENODEV;
+
 	virtio_gpu_vram_map_deferred(vram);
 
 	if (vram->map_state == STATE_INITIALIZING)
-- 
2.56.1

