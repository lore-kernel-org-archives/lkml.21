Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305715;
	b=kDBUaTCV9VTKIw3sYJ++osq0Dahk5BGWOa2C7q2cQiRz8Jd1YYXJadY80Ngy0lHqkIjO
	 DKs7hPrpnG3/enHHAqZKzMAcMfNLfBu2/YyJtVJwZ2TD7NdZYBcrFTuFCd14Z3pmHwIBC
	 Hc91o/SQ5UKHvWDatipIiTiXeQk9GQ42Yh/d4rD+OwwzEAizyVPu/CWzDw5R4Gvkhd1JC
	 0SYg1oSUcPge29IpELtx+4duprkQFeh0eFT/vaPxG9ZLvXqQ/fPoQvPDxpz1Ekx1nmSZx
	 QJjy/kK16Qgc/9U541MwSmQuSelTGAc46P4m0/OeWHdIlR90+aKTwrBPad41eUsk6eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zaIH9PUJ16t6ANYHk4pECV8LTXisPjWCAoRiUxd7/3Q=;
	b=e1M+1VgAKVB0lZsTkmxXFkZet9KFDKfNtoIAYZCJFHRHOX/Dx9bMYeCVdzBptV9VQ2JI
	 i9/UKWdo6PBbBaxvwQaZrfckONdLnIaru/cl4Do9uU87vq/RkJFD3PhWKDQ/nHlSB7Koy
	 UtMsfeN4Tv9PmRYDR4XCl5q1cMgVFR5FPMBGwzWv8dAjxV07CirckLQ2e2rIcYTzwZZFd
	 Y+x21xgvrTcyxSEA2QaPgYKZX2zbVc5ZI09yexbZCKJsH17wRrPWxPHCenJYMXbPYGnVM
	 tv8Vd9nHX/0M2/r/tJOTzhetEPFmKNBuh4H5b/e82PzKK2AkRTspptXyvtjEJ2WnMUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VM+Tk7kZ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F4C606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:35:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VM+Tk7kZ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386ab9ab619so391436eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797305714; x=1797910514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zaIH9PUJ16t6ANYHk4pECV8LTXisPjWCAoRiUxd7/3Q=;
        b=VM+Tk7kZzm0X6MiUvi9jrhRFEuIThJt/BC+Sj6g0R3rsuGI2zZxbHtA7pfxH/yJMJm
         DdKXKFrPOGbFCue2Y8xwS6jUVpAl3P1Ay6JtHFPuVdjESAc23j7TR8XWS6JccRh+D7dC
         nXa1qOOp9HuIwXYrfxYhjYQX8qoFtIL81ccIP157kiaEALgDvTHU58HkVt+Yv1Il46cH
         nbr/yqa7FPSy9gyFsRmk6VFZeXqR3RcxnsPapibm9paueNK5GUx46/TCxcFSk0qAnaLD
         TXmeNLsSb5SM6urRc3vehMTja5d75UZPtwuT6YOtit47j/kF+bsn0EMrZT/ZGmQ8oQMZ
         yu6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305714; x=1797910514;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zaIH9PUJ16t6ANYHk4pECV8LTXisPjWCAoRiUxd7/3Q=;
        b=Zts8cA1OO5S6L4T4qebLNCokPoIh50XY2TNQYm5ipsmeQnZWTkJo6o9kw5aj+DTOXB
         SBA4fuWxVVmG/hDqDO147f8FguqBcSa9yVh4z44eKPwwwPvRMzbY88KTQVCER5dqNMMT
         /cAjAAfDBije0anQx6c7s/PNWWMrs+FQdJZpRYfQDJr8G4hMAnLgWjaSWp0Lf2ihD79G
         36TH253+z7q10MCu095K6JQvONqMWlX4SnKIRgLM3TbbaeirfEjLbtZEcv3mY5vdLAZe
         nTMUZfdSqQeHkPLrlkSEeMff3RZCdMILH8qbU49L+gMWF0LHJALRWU9h6RjySHN28+lw
         7OvA==
X-Gm-Message-State: AB4q+uHss/kBR0X3f8sLXsXu4+kwXPyKs7r3RP8qVQoKA2D4492Za4Ol
	kThml6+EgdgWeIRkwHOPedVzWiQIsecYbovghC7uOkqQ9fKBowMTY9IS/udm8A==
X-Gm-Gg: AZFdTZcVH9PXRUFH5rgIV6Ob80tvxjOkGOPxYIOW/i2cixUWCUt/yzjadTzaQSbddW/
	wp/E84KSPgbF7kY2NvAqaAfSVj2Ja601xiGP4ula2DBM7bvLeV2ARATBVN5W3lOK3C6yCxWm3rH
	Kq1xVP4pPSdZdWkap0RP3apgKH/VYGaSvooFKMC1MuW30Vk4SKibTn0+KT7KaoDtKCP/qH1Lj70
	iYMj3M9jRIsQZIW5ayM4qEE2ZZJHME+VQvcZlkZ1Viz2bgC20lAGvD6nEY8vsSmxpcmxG7qho3G
	ixuRMKkOAS3yjSne4STFu6aCXb+2BePawHH1hZ/R+gAdMrg8YCS6+e/ROkoNnHNN4sGbjuU3lA1
	wjkdZb7zAAzTTBVAoF4YQgWliCPHGE45AnqNAP5cgV8qBbZwvtO0m14flLAjG8O6u3lvXRYCCqQ
	dIkgu26wurqdMs/0PmpGHxQn4y8nnGO8IHJey/1rRnwxEKn7EEm0/v/UHGmMW6ckZ+rnVEPLA3R
	pVW6KCXXrbIoPmGnQSn4RUf1OwZLZmYZ4D4iZ2pirhVuCHaBBAwBYAaWWrm72+0htQOHOlq7mMI
	KtsXmBZuloFniTA8LdML1TsQDIUSIILQDLxdSGv2unOg4i8CK3Fn8b+d3INwIntt7pGg3DMD9n0
	BAt8A+T1Il0cKtpRN16pOipSkKXdE/6LdPQ==
X-Received: by 2002:a05:7300:1909:b0:384:6487:b155 with SMTP id 5a478bee46e88-38a40b526d2mr1079564eec.29.1797305713610;
        Mon, 14 Dec 2026 19:35:13 -0800 (PST)
Received: from pop-os.tail4adac7.ts.net ([2601:647:4080:d44b:6a5f:662a:7c7d:1692])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1da8sm1470794eec.2.2026.12.14.19.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:35:12 -0800 (PST)
From: Cong Wang <xiyou.wangcong@gmail.com>
To: linux-kernel@vger.kernel.org,
	David Airlie <airlied@redhat.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>
Cc: Gurchetan Singh <gurchetansingh@chromium.org>,
	Chia-I Wu <olvaffe@gmail.com>,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	Cong Wang <cwang@multikernel.io>
Subject: [PATCH] drm/virtio: Scan out RGBA-ordered framebuffers
Date: Mon, 14 Dec 2026 19:35:11 -0800
Message-ID: <20261215033511.583109-1-xiyou.wangcong@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Cong Wang <cwang@multikernel.io>

The primary plane only takes XRGB8888 and ARGB8888, so Android's DRM
composer, which composes into ABGR8888 and XBGR8888 buffers, cannot
create a framebuffer and shows nothing:

  drmhwc: could not create drm fb -2
  drmhwc: Failed to create AtomicCommitArgs for frame composition.

The device has formats for this byte order. List them on the primary
plane, translate them for the device, and check a new framebuffer's
format against the planes instead of a list of its own.

A dumb buffer that is not a blob has a host resource created as
XRGB8888, so refuse an RGBA-ordered framebuffer on it. On devices with
virgl, where dumb buffers are not blobs, the plane thus lists formats a
dumb buffer cannot use. This is unavoidable, since a plane's format list
cannot depend on the buffer, and dumb-buffer clients normally use
XRGB8888.

Signed-off-by: Cong Wang <cwang@multikernel.io>
---
 drivers/gpu/drm/virtio/virtgpu_display.c | 24 ++++++++++++++++++++++--
 drivers/gpu/drm/virtio/virtgpu_plane.c   |  8 ++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/virtio/virtgpu_display.c b/drivers/gpu/drm/virtio/virtgpu_display.c
index dfc3aed03b8e..bd02585eb698 100644
--- a/drivers/gpu/drm/virtio/virtgpu_display.c
+++ b/drivers/gpu/drm/virtio/virtgpu_display.c
@@ -323,6 +323,20 @@ static int vgdev_output_init(struct virtio_gpu_device *vgdev, int index)
 	return 0;
 }
 
+/*
+ * The host resource of a dumb buffer that is not a blob was created as
+ * XRGB8888, and the device scans it out as that.
+ */
+static bool virtio_gpu_fb_format_fits(const struct virtio_gpu_object *bo,
+				      u32 format)
+{
+	if (!bo->dumb || bo->guest_blob)
+		return true;
+
+	return format == DRM_FORMAT_HOST_XRGB8888 ||
+	       format == DRM_FORMAT_HOST_ARGB8888;
+}
+
 static struct drm_framebuffer *
 virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 				   struct drm_file *file_priv,
@@ -333,8 +347,8 @@ virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 	struct virtio_gpu_framebuffer *virtio_gpu_fb;
 	int ret;
 
-	if (mode_cmd->pixel_format != DRM_FORMAT_HOST_XRGB8888 &&
-	    mode_cmd->pixel_format != DRM_FORMAT_HOST_ARGB8888)
+	if (!drm_any_plane_has_format(dev, mode_cmd->pixel_format,
+				      mode_cmd->modifier[0]))
 		return ERR_PTR(-ENOENT);
 
 	/* lookup object associated with res handle */
@@ -342,6 +356,12 @@ virtio_gpu_user_framebuffer_create(struct drm_device *dev,
 	if (!obj)
 		return ERR_PTR(-EINVAL);
 
+	if (!virtio_gpu_fb_format_fits(gem_to_virtio_gpu_obj(obj),
+				       mode_cmd->pixel_format)) {
+		drm_gem_object_put(obj);
+		return ERR_PTR(-EINVAL);
+	}
+
 	virtio_gpu_fb = kzalloc_obj(*virtio_gpu_fb);
 	if (virtio_gpu_fb == NULL) {
 		drm_gem_object_put(obj);
diff --git a/drivers/gpu/drm/virtio/virtgpu_plane.c b/drivers/gpu/drm/virtio/virtgpu_plane.c
index 20aa3d108ecf..c529808991e6 100644
--- a/drivers/gpu/drm/virtio/virtgpu_plane.c
+++ b/drivers/gpu/drm/virtio/virtgpu_plane.c
@@ -39,6 +39,8 @@
 static const uint32_t virtio_gpu_formats[] = {
 	DRM_FORMAT_HOST_XRGB8888,
 	DRM_FORMAT_HOST_ARGB8888,
+	DRM_FORMAT_XBGR8888,
+	DRM_FORMAT_ABGR8888,
 };
 
 static const uint32_t virtio_gpu_cursor_formats[] = {
@@ -62,6 +64,12 @@ uint32_t virtio_gpu_translate_format(uint32_t drm_fourcc)
 	case DRM_FORMAT_BGRA8888:
 		format = VIRTIO_GPU_FORMAT_A8R8G8B8_UNORM;
 		break;
+	case DRM_FORMAT_XBGR8888:
+		format = VIRTIO_GPU_FORMAT_R8G8B8X8_UNORM;
+		break;
+	case DRM_FORMAT_ABGR8888:
+		format = VIRTIO_GPU_FORMAT_R8G8B8A8_UNORM;
+		break;
 	default:
 		/*
 		 * This should not happen, we handle everything listed
-- 
2.43.0

