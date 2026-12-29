Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563684;
	b=SM+HXNzG6ljG5Y4qcvCVXwUMJ4fxjfme543LWaX+voCsutQw0fwDwYTtflz4tvVFdLv7
	 E507JnzF+mEFlp53vGpoBo7EDq1nBZy/L5BWqMrkzMLBWUWtFj3QrYLLEbslKwJ7c7MNy
	 P+YxhcKC7rQpKzMWYYQM0vm6YTPOjXvZvejkHE7n66d93YAxJYhuLpyYKU/qC6qdR8TD+
	 lRtYH9b6Zq4L+Sk8JMHNXj399PEEflEOluWlepPV4BmzKxBShJmTbTWrO5g4vyJmsictT
	 L6cY1kM3RX8x4ZESU9RZafI8qvbQXrER0/okdQ3HF4WumX696xVTDMCan2Cnu+OO/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ixZYGzePNThUAm01MJlQbMpwwOibPUQFSywqxbetvBY=;
	b=r0bzkoWNf2ihgyE2uRXMitRYs8wyTJ7F1P39m0QFDUxM9U8NFnvlCabQFOTkMtp0+pYv
	 VHCNwtgCR0282r5tsmwDGmmziLSMJ14dn9Jxr2UbgwQ213QFMeKMv+pQRtKzERblzJARl
	 9RMOTHonQvh1uY+1IYYaDdVPKGpast0eW0RMxdwDOvzNUVP7OkRPQoPwkG70Wvq3gsdej
	 C8h9bLGNSPSZHUrpETy28Zcs4gkQLpusasPonaY7HWiLhBCvFkNltnSFqikcdon/+bTr+
	 wDGaEsVvXGRnI2u9nTX5yZ+PLxbKoJhOfcK6ay5DRgR+JopQtnLK4lIPf3xrNeEcVJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPDjVfHM;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D75A606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 17:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D75A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HPDjVfHM
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1734148a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:01:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563683; x=1799168483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixZYGzePNThUAm01MJlQbMpwwOibPUQFSywqxbetvBY=;
        b=HPDjVfHMG3+KCBaeAVF0yxxSlBU6wx0Vl4tXgb2vZAW0TOdafqV7xYuq0+KpSTRn39
         O8tAjeh/sEyo7aLCYwLBXKkJHbYoLVGPedlDTChtZKFNOuURn0g0lfM5zritXHa0rRbF
         Cd/y3btwO0a7r335SXMTpIfSJFbTvDe9OFMwMikDEzh23a0//Jt4w3fkO1+mZhNmcbX1
         a7EEodGY0X6SgOeMPwPM468luKLPNaHMpneRYPRt0yXboL08hCAfWi5YN86imSJi169P
         YCYidhqB9U9beD1ymXgOt891wW35Iqv7Np92eKoXZUtEqvxA7Paocm86SwM990Gwd9Ln
         JP9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563683; x=1799168483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ixZYGzePNThUAm01MJlQbMpwwOibPUQFSywqxbetvBY=;
        b=P/oevOfa9xIuC15y6dzj/P73bCPcNahSTdBdEw9q+gAH93+azjusz/92a5KXDL9p1A
         dRnmiAGP8rLAOiNnQ/STSFrmQ1TxCeMwjHVxpN/Bz93sIVa0UT8Vx7A1/vH5jT47WEkZ
         69pjktd8IRhBC3KV79MU5LUt2oBmQPa9H0hHvZfw4aw4fF8M/uBjEESPF/3q8BjpblCF
         jbv6tO+yT7rHUx7/fVdiv4Lzo4PmC7HnHyVqW+btL0JCR/8nlUHrigKNunfP+t90RU53
         K2Ewx1AAKDxiCTUPVW4E84FeocnHHS0Kn8HbuqriLBNO9U/rgXO+NwhbKPHBP78UoNxd
         sApw==
X-Forwarded-Encrypted: i=1; AL+hErFGaUpn1Ma/zP7GFRMdEOtXxSWH4RkU354i8B7tCFdQgaSVdiWUpk7CtMywq2fnQ4C3FIor3Sn65f+l2bQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGP/6XSd+tcIevk1Z0t9kAIV9XI4luhU+T3DZz79Yx0hocRm6cZ
	FJ6JXPBpX+Ue3CCJQDBiKYOAVfC83qpXi6BonvTZ4p3T3ya6fjENURts
X-Gm-Gg: AZFdTZdOAk0LN8TjMe4fIuAMbKl0N6GTPPxEpUL3w7UfcZ/ZnvmVxKZnZjkoLcG4Nh4
	dZfZV8tZTgschORgKIsgeIjy36UlphxIau7zAsIdL/cXucw8lAlUlGUDV0TuHHhjuwbnn7aQyqj
	/bcKxUDM/Ga7flHUcUdaEvqDHHuzmxC82h4G+YWn5XEIPYqNa52Ybi+QyBytABPh3D51WDAADww
	ImK3rjqL6lY8dwPgLV65/eomazgvcLLz8JAqnUQGgaB2wTZvdw++WzZs9GH6yfjPTwPaNTgqc7Q
	3vxJGjXPRDTxR9JcVo5tPOG1XlmsT5E6NHmDIECOc9SBxP8HFZMOfKLTtTzvYmAw+weDAdHwzwX
	H7n/6AR7oCci2fLZMkR7Jl6chSWA1Zb4w18/0BHCDbMrTQtgQLSa60OF3ONPb37XW6ZNPtxmPgO
	NasejN/aoc1F9v+hUerc8pwS5iAIziwu5dqj+LeK7Tj7M+tcVCuCsBw7wIa/2aMC4UJB8Ft/+4B
	Yr0bG6/cNcD/g7ic/7dkjD8D9Qme84YeJNhfuDwuj1LLSk+jqRsMdCHIMZIpLK2r67LTvFPd28z
	ZXzQW+OrXO9WJ7/0ThjCRQiURQYbbM+fZ/5wfPYmSsVwg27hqF4PqRw7gUdLaXl16sXMy6IpbMR
	5UO85iJvbMGxv
X-Received: by 2002:a05:6a21:8a8a:b0:424:ca6:f932 with SMTP id adf61e73a8af0-430dce3a30bmr21771862637.23.1798563683241;
        Tue, 29 Dec 2026 09:01:23 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:01:22 -0800 (PST)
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
Subject: [PATCH 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Tue, 29 Dec 2026 22:30:49 +0530
Message-ID: <20261229170049.3268035-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229170049.3268035-1-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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

Return -ENODEV from the ioctls which create resources or contexts, submit
commands or transfer data, so that userspace can tell that the device is
gone. Userspace is frozen while suspend and resume replace the queues, so
it only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_gem.c    |  3 +++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c  | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_prime.c  |  3 +++
 drivers/gpu/drm/virtio/virtgpu_submit.c |  3 +++
 4 files changed, 24 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_gem.c b/drivers/gpu/drm/virtio/virtgpu_gem.c
index d2f0b8a3f17..45cf0df9389 100644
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

