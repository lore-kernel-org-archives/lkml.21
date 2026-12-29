Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581233;
	b=izOnLsrtqoHkoUGXfyqZNWauny8Q2m5ys039GbioQJA7LG6Q5CCZLopZw+17A3ltpU4F
	 H3EfbUj2Dw0gd4wSqxhPSWZsdU0twxkw7R/5eOkvQshykTcFB2L0kRgyeh5/eUixVWtD8
	 RP80TREML4iODfc4c13+TLB/33X4KewrUMkKqGFALI1UgzwQGZXP2g604y2vOOLnTJGL1
	 zK0hdlrmExCnlMW11PcHnSW7MwbCnfwLnydZBgiGn8pP3E2NUGHFqIPh59tFCYK0r5/Zd
	 XEgzbFY5OBW9B+zb9Bi/CPkFGl0nLit611wBoCYa8lVZXsXmCZ2fjVo5khoxYRfx6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gNywQ0ocTfe5SAMxvqmNXxNUbWw+HyRcZOuiV46hipM=;
	b=Uo3HWRREEZfS0eZ0HyS+fANoVgIzkZYHfvzGHOSZZ5C1SDcAFBwY50iffgEkWdzmQKqu
	 W3pLjHCn/uUrloyD+PBUAW43VdQubopL58QE6jljRsrIEOjfjonTTp8nCOl4loPj8Vh89
	 T5lCUGURm8MTEra3jCQed8uAEv5Q50JEBZ9zkzDm0p7Wnb4nhw9SdL4wS9zkh29tnt5mg
	 ArIH7FPI5X42IQ5eTwms2M/24IlhB0IhNVlXf0KYY/tAEAnlgxtpZBcvzUL/rDwN0iNsZ
	 5wq65vD0W5bfFtiHclVhMZ1ZruuCWdLjUf6d3wD++BSYEem7ykpqN2Et6hPD+bone3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYDZwEJu;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212A2606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 212A2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYDZwEJu
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11921073eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581232; x=1799186032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNywQ0ocTfe5SAMxvqmNXxNUbWw+HyRcZOuiV46hipM=;
        b=VYDZwEJuitV26kY228fv4/9/k/gy5kuOeca0oZ47r9B5/Mv3l5FWN1yml0Bl1RP4pO
         jj1kwWQozErlZ938I9xAfscJdxvNOlHHtooiENyXWWts3r51NecQDoFoOFDkYUuVXe+D
         IcnmfRzEcgmjYbiVw/vIlboL5phLc8/+mE2Dr2tTzXk2IhnQ+hKRYsa4XCkjo9ppYMOi
         U1LnHptTKo+lJaoESgi4WjgiLvMIGdi550i3zfR4QxWG+jFZ1+e6oqCksXrcGGjPhutl
         BYpsb+AjPs6zc15ddlTlm3UX5hX1oMVEYM/UACtPa6vDbM5K7wkp4oUylv+84DYP8Lxq
         PNGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581232; x=1799186032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNywQ0ocTfe5SAMxvqmNXxNUbWw+HyRcZOuiV46hipM=;
        b=EGCsqsbwHOZqyylISQzkZI670T9Fy+yb2AXbRjuMIRpLWo8PkUULpcBqlJ0ao1RTV4
         MfW5d3Be7goSk9kpW2Jk0U5yk0/cqJQvxYTxhnnMvM+ZUWUyT+t2CD2ZYeDBXLvniAWt
         fboht1s2WnVv1h3M1JnNO/MOBXKXOyWmIycfBPcOOLuV+73qyUxSwrAVmwZoperc2h4B
         esupt7PXSSav3M3fuAlvt3cvej+6PkJ4C/k9ZRrZ6mEwc3JVFli5vY3bJg+nhK2pc+i1
         z1ku3TU0bZMD0qpYW2J6RVANvzNDZ9Bhxw5Dz+2A3taCKPQIB5IAVKbd737hZN7zgFZH
         UH/Q==
X-Forwarded-Encrypted: i=1; AL+hErHd7OS6DVwog+5I8aJHogVlFKu3prcUaRPCsdw21vtmVD3qSJwQGZpDcER3TezGF3mYLQC9NhbijZYyi8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHyVL48naribZBkbnRi5uU6McLxqP8D5jQ7/ZTYwtTgci+U92TD
	wAGIKcJEvwB7aY7ECKaSu5KeGngTyiMwqt1UuKSslabUyOqcM445jS3u
X-Gm-Gg: AZFdTZfqo6NwCbNFQBet7wilhqIWcVX2mYmaFHJA/dlCfbd7BizRrt/rq9KyE74CPkY
	oBMGWjLG9IssWVgIl1+PgkgZKqSVdillMlTATLYSEWpE2Z9b/BVToKdnpSBBkxyC6szT98A1GbL
	N+nfJ3CjaUTKP456k4q6nz9zNdYgM3pxwknpxm1LK7zP4MZWczEghVn+SjEVb5Lv/UWnbiZPvLO
	JbWqgIQ7KJ/6ZGGrW6yhk08ZOrirB9yNhJ14OCJY/jhhGBD9nUFV6P/mOrAjao7H4c1klccY1zw
	dvm+kHueCVhMKVzGYt81cZBb9vO0Ca2aKSnrVkq0XKL6AcoP9/XNV8jhlOvi38Ml0pneJOeFPmW
	zg6HttIuSeGDCeXPOWlzyLuRucu2ns7nbwVaAu26Bjqz9+msFKQjO7FYaT/m4Mc5RH4NlkrpfTn
	tfG5QOvdfN/QwRHQCNOQdCOaKnRcEUziu4JLWn06OncSgLAEuNW28ZnqiTRFJTGp8flMh9ZuqwO
	6//i/wOuPJ/yhLRIkqCK+BjAWHRsW0WdoX6E+M6ZNP+aRpTG6vLgNwBbB4t27IgIXPt4iR4CWD+
	qB2pptRYlD2tXwmlY+fCS7OmtUwwrb0JmMYavFnp2JKNQAMX3CQhbUaI1R5qHb4q2O5gO4qsPla
	MGGEdAZz0opGZKGhI8MEjl+9EpIDwCvBoOw==
X-Received: by 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr38203521eec.1.1798581232019;
        Tue, 29 Dec 2026 13:53:52 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:53:51 -0800 (PST)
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
Subject: [PATCH v8 4/4] drm/virtio: fail ioctls with -ENODEV after a failed resume
Date: Wed, 30 Dec 2026 03:23:19 +0530
Message-ID: <20261229215320.3412961-5-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229215320.3412961-1-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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

Fail plane updates, modesets and dma-buf exports too. Disabling a plane or
a CRTC still works, so that unbind can shut the display down.

Userspace is frozen while suspend and resume replace the queues, so it
only finds them missing after a failure.

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_display.c | 10 ++++++++++
 drivers/gpu/drm/virtio/virtgpu_gem.c     |  6 ++++++
 drivers/gpu/drm/virtio/virtgpu_ioctl.c   | 15 +++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_plane.c   |  5 +++++
 drivers/gpu/drm/virtio/virtgpu_prime.c   |  8 ++++++++
 drivers/gpu/drm/virtio/virtgpu_submit.c  |  3 +++
 6 files changed, 47 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed03b8..8f94ef92e37 100644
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
+	if (!vgdev->ctrlq.vq && crtc_state->enable &&
+	    drm_atomic_crtc_needs_modeset(crtc_state))
+		return -ENODEV;
+
 	return 0;
 }
 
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
index a47783b47dc..fd0e5ca8f81 100644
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
@@ -312,6 +316,7 @@ int virtgpu_dma_buf_obj_resubmit(struct virtio_gpu_device *vgdev,
 }
 
 static const struct drm_gem_object_funcs virtgpu_gem_dma_buf_funcs = {
+	.open = virtio_gpu_gem_object_open,
 	.free = virtgpu_dma_buf_free_obj,
 };
 
@@ -349,6 +354,9 @@ struct drm_gem_object *virtgpu_gem_prime_import(struct drm_device *dev,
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

