Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573410;
	b=yTCXMlF3mq6aX3uFRSxRPbxyymJQlKuPC54Y5w9uqP50wn8yCY0+kbH9bYL9E+88gpzo
	 4zAVobafpAQixpowEykPktM0eAG9QEtAhbtOKZodktGcz/J8Vn3yMPDc56Bmlzh2Zu5ms
	 lu14FspcMo2e++QQ57wV3ZjxxBNmjMHsW1mHsBCLsjMVpkiWDeHP2iJgDNlZ2Buy6ysQA
	 ZDEXRvrYA0cSawv3xFKRFQuuCybu/Kx1fs/SDrQ9w0iRbNu4Nyf6DHKHaF9roJYZrPuWm
	 r8VoLfJHn/mjsUNJLJAbZsNwT/eum7E4tZcSR+otrLkXuEHlyiUC+vXdGy8kjO2uGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wneCykj/4H11fC26fKf3q+/0633UhFFEdfbs7S3hgVc=;
	b=jFvyIsxOX6qPCn2vNPQcEgC6MO0t5acRFTLLm0TQTmTWQopBj6BXcpnU5xC37097qEP8
	 hCCQZ3jMqlShSLos9uXEmiM3jtST4RIu15dd9at2ppCwj7hwXvhRe4VYIf8ymQv3KPdPm
	 1ovKbbcOL0j+JovQrhBUx4o+oQNjFYd7SqJblz3GP0G+Fhfnv/CVLz26R4gY7mzq3YOo0
	 mKhxZVbxF34czWkC/6/+UQhA9bKDtgX/oCJJxeLJo95zIwUF4XAlejf2FEEo4tZYmeAvv
	 kyMCjoEfZkQthLuSSQFomOGA2gv+qjYNFyKV2GxkXxfJlhFied7EB7QIwLKitJGQyyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJBjKBM0;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECB0D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:43:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECB0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vJBjKBM0
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so15516560eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:43:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573409; x=1799178209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wneCykj/4H11fC26fKf3q+/0633UhFFEdfbs7S3hgVc=;
        b=vJBjKBM0BvppgHPFaQN14ArbvrdHGvY8BfBoebq6FbV/7qpjs2ncbll7L7FFpEeWLQ
         fI3kKGBDo7Jzpbovib4AfSy2aFYWs3yNhQXzC4XB4R+CEHD7NKLRgGN14Qige03ApaP7
         d1HMSlA21oiS+XbjcG99fDV9hIrjCnZXz45oNni9KFkfaDO5wwgMf3TdXMh9ThwlRVtV
         nrREkyPnsJhF0wEIid3F+6vjzyQIJc0funXj5I3afVpoEP9NONEKTaTwoncLh0GCsfMR
         tSd2BsTz+MuYTiE3XJlo4UNrB0YY2UaUYv7ZGsl5NRhmew7/1fzJbQ73Z7Vn6tlWpmA5
         RJdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573409; x=1799178209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wneCykj/4H11fC26fKf3q+/0633UhFFEdfbs7S3hgVc=;
        b=KteualkUSFT1fbYJ+8I1MgUBcUjKa4NBnxHTOQh31lQ8pwJ9nPSyKlJeRpUz9gv+I6
         k0AWQLOax0NqniKAL8Wq7+1QW5yc17SSQQ8CY8x6+jWs3pDQ5Cl76MKR2k93ZJPgjaNn
         GjCqwSv6vJPRV8DoT2cfmwUSAo+oj0d87X/2uwESJf3/fffyk5hz+qp1FT+POOv9x9PB
         +37y/mjgWFaYgckzuawDL6VtGCTHRN0d950TNPbI6M47eTJVTbe/Dj4QA8eybvpneU9p
         g7f3MZF6YfP7lotLqJ6YD1Sk2oZZZWaySqcxMtJd3ulFM+qkaBl0B7ST3P5t9oVKJ3h3
         RHvQ==
X-Forwarded-Encrypted: i=1; AL+hErGpRcfKJWwxO968mK0MF04K9dppjop2jFKRPag8GDcajc1ZWlyvWD8L06OIoVIFr4kThg6yQ/UEVHjZrKI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEe27TX7TKx6SUUJ8VsGwWA567RbShRTL7NjtQaGfzJ/V9gG9jA
	nUU57Fgy6BOncen7wjy10szTCyT6zz4VwrWKWyuktFwiZ/J5Cm8Tau7T
X-Gm-Gg: AZFdTZeQngkKleV56xx2KG2URrQUwt/CSefGECnVMBfPdEyIIS763NBlqaPQFm6FL6f
	ZB96v0ksCtPjO+xUbP1EISsv2kEpXX1FSLBg2u17HkQuFhG5p+bhmRPY5oSj0TiKxd57Ti1RK0O
	+EwfaFpBDSACgF/k5AjvnEiuTWvb0Trbgj2NJveZJstsHuEvDl2M3l0NEsCqYcJbV/8bKPS4LQn
	Sr3iipoWfBY9S8geJ2tUG4Lg/SPYZieIIWXUwXMuod8H2aeXP6kfokqQgh/Py3wnxA6HuWpEkq8
	eb35Z2SrT/idtbfK7UhY4VC0cafjy83Duu5Cliou1dm1ep6A7RQLwp1S57uVeC3QGxpeVr9mt/g
	vkSudys6hEJWqZImJYaYgIEkMZCRRzSMDSm66Bs2h7XGK5wTqjwnIFQ/qKN/Ihw6KPhHqUqBL2V
	yKW8gwEqrT/hzpgmlcokfW6vKuWgfVWUsFXQKW/cRX2YPGkuLIowUyHvcgO6NEsWhZthnO5Mlh3
	aSiZHwaO3HtJo1t9KPlo/PIkklFo1tym/CakURdv5ayaf2L6M479KAnjpHP9Aemf+yJ8Y4UopZo
	qandWBiInz33hpN7s5JFeurWLVa0IHnTZcUW6gnMrHJ4dC2vGFNKgADaT7wf59R3o7miRrnNDva
	HOm+N8d9ZJJ+k
X-Received: by 2002:a05:7300:6da2:b0:38d:d54:5ce2 with SMTP id 5a478bee46e88-38d0d545f4bmr29258125eec.21.1798573408942;
        Tue, 29 Dec 2026 11:43:28 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm38169039eec.18.2026.12.29.11.43.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:43:28 -0800 (PST)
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
Subject: [PATCH v6 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 01:12:59 +0530
Message-ID: <20261229194259.3341229-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229194259.3341229-1-wahidzk0091@gmail.com>
References: <20261229194259.3341229-1-wahidzk0091@gmail.com>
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

Commands are dropped once a failed resume has left no virtqueues, but the
ioctls which queue them still report success. An execbuffer returns a fence
which has already failed, and a new resource exists only in the guest.

Return -ENODEV from the ioctls which create resources, contexts or
handles, submit commands or transfer data, so that userspace can tell
that the device is gone.

Fail display updates and dma-buf exports too. Disabling a plane still
works, so that unbind can shut the display down.

Userspace is frozen while suspend and resume replace the queues, so it
only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_plane.c  |  5 +++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  7 +++++++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 5 files changed, 36 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..fd59389ae96 100644
--- a/drivers/gpu/drm/virtio/virtgpu_gem.c
+++ b/drivers/gpu/drm/virtio/virtgpu_gem.c
@@ -68,6 +68,9 @@ int virtio_gpu_mode_dumb_create(struct drm_file *file_priv,
 	int ret;
 	uint32_t pitch;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (args->bpp != 32)
 		return -EINVAL;
 
@@ -106,6 +109,9 @@ int virtio_gpu_gem_object_open(struct drm_gem_object *obj,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct virtio_gpu_object_array *objs;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (!vgdev->has_virgl_3d)
 		goto out_notify;
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_ioctl.c b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
index 81e70a12b35..11887c766b1 100644
--- a/drivers/gpu/drm/virtio/virtgpu_ioctl.c
+++ b/drivers/gpu/drm/virtio/virtgpu_ioctl.c
@@ -143,6 +143,9 @@ static int virtio_gpu_resource_create_ioctl(struct drm_device *dev, void *data,
 	uint32_t handle = 0;
 	struct virtio_gpu_object_params params = { 0 };
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (vgdev->has_virgl_3d) {
 		virtio_gpu_create_context(dev, file);
 		params.virgl = true;
@@ -241,6 +244,9 @@ static int virtio_gpu_transfer_from_host_ioctl(struct drm_device *dev,
 	if (vgdev->has_virgl_3d == false)
 		return -ENOSYS;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	virtio_gpu_create_context(dev, file);
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
@@ -314,6 +320,9 @@ static int virtio_gpu_transfer_to_host_ioctl(struct drm_device *dev, void *data,
 	int ret;
 	u32 offset = args->offset;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	objs = virtio_gpu_array_from_handles(file, &args->bo_handle, 1);
 	if (objs == NULL)
 		return -ENOENT;
@@ -561,6 +570,9 @@ static int virtio_gpu_resource_create_blob_ioctl(struct drm_device *dev,
 	struct virtio_gpu_fpriv *vfpriv = file->driver_priv;
 	struct drm_virtgpu_resource_create_blob *rc_blob = data;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (verify_blob(vgdev, vfpriv, &params, rc_blob,
 			&guest_blob, &host3d_blob))
 		return -EINVAL;
@@ -643,6 +655,9 @@ static int virtio_gpu_context_init_ioctl(struct drm_device *dev,
 	if (!vgdev->has_context_init || !vgdev->has_virgl_3d)
 		return -EINVAL;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	/* Number of unique parameters supported at this time. */
 	if (num_params > 4)
 		return -EINVAL;
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 60768f06f94..7893f42dd37 100644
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
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	/*
 	 * Ignore damage clips if the framebuffer attached to the plane's state
 	 * has changed since the last plane update (page-flip). In this case, a
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..6e628096146 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -114,6 +114,10 @@ struct dma_buf *virtgpu_gem_prime_export(struct drm_gem_object *obj,
 	bool blob = bo->host3d_blob || bo->guest_blob;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 
+	/* The UUID request would be dropped. */
+	if (!vgdev->ctrlq.vq)
+		return ERR_PTR(-ENODEV);
+
 	if (!blob) {
 		if (vgdev->has_resource_assign_uuid) {
 			ret = virtio_gpu_resource_assign_uuid(vgdev, bo);
@@ -349,6 +353,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
 		}
 	}
 
+	if (!vgdev->ctrlq.vq)
+		return ERR_PTR(-ENODEV);
+
 	if (!vgdev->has_resource_blob || vgdev->has_virgl_3d)
 		return drm_gem_prime_import(dev, buf);
 
diff --git a/drivers/gpu/drm/virtio/virtgpu_submit.c b/drivers/gpu/drm/virtio/virtgpu_submit.c
index 6580ece6587..65f2b3d87a4 100644
--- a/drivers/gpu/drm/virtio/virtgpu_submit.c
+++ b/drivers/gpu/drm/virtio/virtgpu_submit.c
@@ -488,6 +488,9 @@ int virtio_gpu_execbuffer_ioctl(struct drm_device *dev, void *data,
 	if (!vgdev->has_virgl_3d)
 		return -ENOSYS;
 
+	if (!vgdev->ctrlq.vq)
+		return -ENODEV;
+
 	if (exbuf->flags & ~VIRTGPU_EXECBUF_FLAGS)
 		return ret;
 
-- 
2.56.1

