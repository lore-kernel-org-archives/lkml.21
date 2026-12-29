Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569791;
	b=bPZpe3IudgaekaT6DP9C43cWm4J0r1vQQa12E8nuMMKxB8qrwNoFfKmdP3CmHfYJyMzN
	 1HXVchi29iqdFd7UZdj2jR4ZtK5ksw3pk6uU/yOXmD+CqgE1Ml/uG6NSh59QGje9yN/M7
	 S4mzzqIrQq5+dsl2dP6D90rDm3umFhPP+cg2CuCDGaEjTXeZ7yZgGohoEUDhRSZG0sjrw
	 uIXCEYLAdbioF5j8Z6it+MMyOtRJg4f/l5eP0O+B2+dbG8wXMlHYWazxc1O42BKjFQGO3
	 FgPu01b7x+9xCaVIVkPsZQxG7ST6mQTxVH83yRnWg9k/a+nghn9BKNCrdDpxHRTsxDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jcrUNLj2XLS6vfT/cRiNWOvEHgt0d3Bmo/K7d1NDzsU=;
	b=YQJfk4g550d6/WLPHl1X/oEImam2E6Zc+jV3s7NnZRaltfIgMUYgFkOHuoV0IdmChwJh
	 ycE98BMjywHG4clOUOx7NL3fvMfvPo93JNspht+o8dTJoogJQ+GVFdvoENJo670q8JMM2
	 pP2QuM37HiFZP37LB6mQueWv582kyHFQVSNC0d3ai6b8YXjNgHqN8VnT9Aw/C1XDsRcJb
	 O2cUyY58d/WVEVw6aeBtqY4Bp4UXTti/8RuVbrlBkRrb4drpmt0HN41u3zwgRJRsyzjf2
	 I76JipVtIJKvRzYe3rKHTvtTMUV6GoWbOl2TZehuh50OsxzolKMEgWFI5ORGiuBXzNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="OOmD5us/";
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A07A606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 18:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A07A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OOmD5us/
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38431138772so7761563eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 10:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569790; x=1799174590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jcrUNLj2XLS6vfT/cRiNWOvEHgt0d3Bmo/K7d1NDzsU=;
        b=OOmD5us/+Xlmx0SkFsUh2oMgN3oY6FsAslJbclwAQSaMZrZWhuy4J+jTKmEJUMxCP9
         aQStHJxfjZBPLZZdrmnmaC9eBqa0ExRpXG19UmJHHG8+1lUb/z2xUeAPglPsuCQKwbCT
         S2idXVt7vq2N0Oepay8GEld7FKG580sFMOKRibP5UXqVOapxZ9Fc28MGRhVn/K5FfEwO
         Fz7z+GO9SqJ+LTngaAFaxtO81tKx1JjVssmi0mXzJUrwQZAAjjaBtJWKU7Y72iE3KWlX
         ESjPv8irpMCYeVXS02CEWG4xeoYpZ7LCP9g0BAlW9lVQPUwzdH2od8822Vecfqdo7XYs
         jKBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569790; x=1799174590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jcrUNLj2XLS6vfT/cRiNWOvEHgt0d3Bmo/K7d1NDzsU=;
        b=cLuwlGqjnMJ96WM12P5Z6MnZAEE5SHHtXKvnxPKYKubm5Eyk1FkheVR0BsyPFgvl1L
         QlTskCfvrHIeag+M2zH4YvJXv/H1IA7vBjM6M9hufkW98ByEqDTpfrR29POfHvqhZn6J
         ZZX/Dx4d5a/XH5EydrbOD+sqyGWuMvYosAGS33WitC/t/BkiB1XAizqFqKy6EEj7Kzta
         S1GPCXOoDLKs5065XiUGRD6ly/0ye3tTEZssPTYDtBjl8LJqloTuFm8oJXUc7SCOwgiG
         T+D+ygPtj4FdSIJ7Zf+wHwal8G85VbkhMlv+96M3b2Vps0XPvjhATHnNmQFPVOml4fip
         sKNw==
X-Forwarded-Encrypted: i=1; AL+hErHqnNkqG8eZ3k0sQzlYYOGBOfbR6kBKIPug9uTbSF50orcOX6AnmqNyL8rDn0j6KeS/eqSSXANv2rckP10=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/dZSiI7Lx4hPQZ9uQ6f9byH7ouYn7/JlcXoN8Ezut8tpENZ0l
	ijIQRWJ8cGePvNV1FX8V4d9vkGm1+ZuSooXvYh0WdBK7Q1DeVptcitiI
X-Gm-Gg: AZFdTZcZI4lEyY2irWIqap1pn52EapFpwg5w8TpxZRsQrCBf75CoUgQSuWUGXlGbCtM
	YpTzRgTr1S0rHmY1poL3hIK0mpaGrBW3NIJehVjPtV+4n7v9KQUYUkIyobL76VdQemjaZDW1X74
	tZX9Ja6uBULAhVqOwmlasajIIRjnljOKOkJor71g/8+1n2ap7WNzPN8GTwhMk/bjQ2spCbXFsDU
	bcuBp+wlX4DV4dcjjEdk/RYQmxwTrrSsqpXm3ZdVuHnIyR34W1CE6XHy5H0K//2mvXhX32nB7//
	hijPirqUy6j9Y+ZZVsqwpv3zqauGResnpV2Syz21r7tZV1vaP/UtZxmhY7KYqWnBq0NJ2PWQvMg
	Dh5BIFU7oWfaLFfzPuMc/VfkClRdpIqnmT+8JzOOjq4SyYVaz47tAmJ1sZumXnn2Ts/zYpPiKXK
	J6rtiL9BDkawl3uyfw9g3fO0D1wuIMW/qagZxB7HahcDJTLbcruNawosgts9P7LwcV70q5V9U8W
	hVr4YKbGEk0vRjKCwws9mO73fFGD8+rWnzAiwiI4dEQrAJEXjf7GtNe1O7T+acVvSa2NOl5XJJv
	QXspaczKrrOh8wGNHpUq5lndF8pUASuRLDT0rmKt4VbPxoPWYYSwEToG/HE2M07x/n87cdHsihU
	YSdTEMyoemIEOJQ==
X-Received: by 2002:a05:7300:6401:b0:386:cffd:bda6 with SMTP id 5a478bee46e88-38b27896f98mr36230376eec.5.1798569789672;
        Tue, 29 Dec 2026 10:43:09 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.43.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:43:09 -0800 (PST)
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
Subject: [PATCH v5 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 00:12:37 +0530
Message-ID: <20261229184237.3310076-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229184237.3310076-1-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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
that the device is gone. Userspace is frozen while suspend and resume
replace the queues, so it only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 4 files changed, 27 insertions(+)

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
diff --git a/drivers/gpu/drm/virtio/virtgpu_prime.c b/drivers/gpu/drm/virtio/virtgpu_prime.c
index a47783b47dc..2ad06a0e95e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_prime.c
+++ b/drivers/gpu/drm/virtio/virtgpu_prime.c
@@ -349,6 +349,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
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

