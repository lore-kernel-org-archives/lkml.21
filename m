Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797315717;
	b=c6Kb8APh881nl+fKRWnRPcIU9btKJzxbH++rN64meqnVuvnQTWBKkX8C5xHdbjhZskQt
	 UrykEM3471AtnbKLUZGlqR52/AwTr0hC7JEToUteagc1J8bEaNachE//0l5GDW3jplP/h
	 zsFCv8+APtUy7HSx+u67bk2rkhZbENFqPrG690MK9ms6s1Vn4/ChsZtWgUCPIMbiIXIr+
	 UBBxHiIEt7UK/AUF0zBH2YIF9M4fw1p3JjZ59skg67YKRhBCxXZHg5DF3H4t32fsKty21
	 t15fWX810OmfRexP3M/2vtUt1ysrhvyNHOqUWDVwBiZMjiqY7zYQ8GZ3/S+WsB4RkIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797315717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QKmlYlYIo79qmhFw5DaTFNS3yJjlzHtvfVGrHs7SLaw=;
	b=QBG8isFTJMt+0lrjE0IXI7yuC3TqF7OZyIWMeRlP3OeRkJd2BpNlGd3up8Gy5EaEXUeA
	 lr1ZjJ8X+3SA6vGn8khELLTGgE+QcXJjodoG10u//oit2v3MIj4aSmHXNymtJ5asNqXmA
	 qcEEBMnIqfquirVWZBGNC7ARoOb0SYQXMxFHfwjUIWKyXe1YheJ/CuRP4cveBoq2x64rG
	 zIuelVEm3GgIBkQXvLdk3FCoCx3Mv/mC9dXmtPAquUpPciVSna4AsW/yKaG8cT1erjng3
	 uQUOnwT5eiqHbhOAY3NaMsidUHH3nN+A1ZCxIyOi6I14A0s2cYjn4d86CF2xoJzOGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jyyz16k2;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA44606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA44606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jyyz16k2
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so3543385e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:21:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797315715; x=1797920515; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QKmlYlYIo79qmhFw5DaTFNS3yJjlzHtvfVGrHs7SLaw=;
        b=Jyyz16k2w1m6FrCGDsXMqLlaYBkPP6BoLLCGonYBcXDfSJIiUfr8RGJKWoyYbF/W9I
         gROnWvzrurKKa9S3SDtO1o9ZJ0+q/nt+S50xY/vskE70yLhc6MDvA01km0XF2gcj8UCY
         STBwaA44PxHkhpAtkj0De4c8iC2i+Wk3g7AEiye7nI+YukElVZW9WIqxfP0wJSHEig/M
         4MJip9qaf4hTf+agJNodyfDboJpw7nP4vaNLLQZEiMPR+uRgLFlR/NatVhCEV1D77XkI
         HbYhZJF4rSYSpokDZnNk5hYkHSLeJl93GkDQzLGhpLVatEgTgB/Kz47/Di1wrgUsnpU6
         hvxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797315715; x=1797920515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QKmlYlYIo79qmhFw5DaTFNS3yJjlzHtvfVGrHs7SLaw=;
        b=mdkYp7bc2I8Q78zyU9UPHq3GSl9zyKuxeT3VC+3/Gq1UeC5AnxE9KbHW+YZ1p+q2Sj
         xpZagFX2zQdVdKAA27ODohgTT9GwRTSeV5JJUNJMyHOQa8Izhw/e3e5+dSDfZr3OUhmi
         6tv3TuEyLU71oC9iQg9EibyTs8FkIbhPXuJp8th58tmfJBRHodbKQHHQzi/tFlNvWtYh
         NR7WYcIAW6KZH9rGqyflmWaT4yLZ7BO7/c0WyUDTwRp9RiVX2SXokC5gY+I3oLg5Mdtn
         KCbFmE2DykfqiVkF/qs/2biuAH8TCaIYkJ/rjCN9SaQeKUgi5WVDS4Zfl4AhYpLFGg8C
         Eu3Q==
X-Forwarded-Encrypted: i=1; AL+hErF6gcjC9lBy3dXcLG35QgcgD7Ki0YdmXkZgi79tVeEJ/xOeiORxwSFkV1xU6iJYfqxc35P23M1sBfPvi9s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0zzbKLgLlLyFL/8HyWFlKeE4KiDfF5ZK482sN9fwje73DtIDs
	VGET788hIdIbp06CdHq76nLx+ynzVQPvUV6l0suoNgdNgipDK3itY051
X-Gm-Gg: AZFdTZd0fdxGxTOgtlVL4dv/IhYeqVH08bH+AlBQbrbP5MpX4Rz6K+WalliSs7I5Omc
	/QAaKOKyzNJy7231nWvMWXcVmHvG+4+F/MRX7SpuiSvdaXiaJLqEcW5WZFsTbbvNpVbQgItcvyL
	p/zFzlePfsAbIb0HiwwUj245uSkKQ7/wQN7UqndB1qOBG3pVPovo8EkxNfHyad/mNhBp8YHr+DN
	0+msd4BHVORenjSga0R7JlsD1gKHVXClorR2NyVG//Xj5q/nyUycmQpHsmbPCzQh+xvJLxDnrzE
	qV8lN5WcT3Q6imHmI+aMI3fNVG4yNEPyjloIw9jGqll9rMdTq06bIFVot/nbXRS5wF1cWTWqVfm
	OJQno+uPoCJmZqZZCNkjuTQpVRoCsFLERRAWxVz4PDuRzuPRifpiXXa6RZEsCHN/GzfaODIFaSY
	gL4TExPZuUpqFkeHBfVWFnxBNaR9Slds1z6cXqu/HyYGui65Q/3TxKIXIYMVE3eytY9kyzy/L9r
	mUxZaf5z+GqSidOswxgay2fcG81rL79jxyWF+s0Y/No9tzjaTO2O0Bqsr5mRxkmrTyeDw7xIgON
	8KgYJXp7cn7ZdmRk9ZJoWvMi+jLAyRCYdvwdS5Jj2sW4+ljNvs+E+G72bBxJ
X-Received: by 2002:a05:600d:82d2:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bd8c2e3f00mr14600395e9.17.1797315715238;
        Mon, 14 Dec 2026 22:21:55 -0800 (PST)
Received: from [172.28.226.198] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm27483785e9.13.2026.12.14.22.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:21:54 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Tue, 15 Dec 2026 07:21:31 +0100
Subject: [PATCH 1/3] drm/vkms: split the modeset init into pipeline and
 output stages
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-vkms-init-decouple-v1-1-bc7eec579815@gmail.com>
References: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
In-Reply-To: <20261215-vkms-init-decouple-v1-0-bc7eec579815@gmail.com>
To: Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

vkms_modeset_init() creates the pipeline objects, the output components
(composer workqueue, writeback connectors, encoders, connectors) and
the initial atomic state in one pass.

Split the modeset init: vkms_modeset_init_pipeline() creates the
pipeline objects (planes, CRTCs, possible_crtcs) in vkms_drv.c, and
vkms_modeset_init_output() creates the composer workqueue, the
writeback connectors, and the encoders and connectors in
vkms_output.c. The composer workqueue allocation moves out of
vkms_crtc_init() into the output stage.

Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vkms/vkms_crtc.c   | 10 +++-----
 drivers/gpu/drm/vkms/vkms_drv.c    | 50 +++++++++++++++++++++++++++++++++++++-
 drivers/gpu/drm/vkms/vkms_drv.h    |  6 +++--
 drivers/gpu/drm/vkms/vkms_output.c | 38 +++++------------------------
 4 files changed, 62 insertions(+), 42 deletions(-)

diff --git a/drivers/gpu/drm/vkms/vkms_crtc.c b/drivers/gpu/drm/vkms/vkms_crtc.c
index ab8ef23d93c4..fcb52a6a283d 100644
--- a/drivers/gpu/drm/vkms/vkms_crtc.c
+++ b/drivers/gpu/drm/vkms/vkms_crtc.c
@@ -245,9 +245,9 @@ struct vkms_output *vkms_crtc_init(struct drm_device *dev, struct drm_plane *pri
 	spin_lock_init(&vkms_out->composer_lock);
 
 	/*
-	 * Allocate before composer_workq: drmm frees in reverse order, so the
-	 * workqueue (and any running worker) is destroyed before this table is
-	 * freed.
+	 * Register before the composer workqueue: drmm frees in reverse order,
+	 * so the workqueue (and any running worker) is destroyed before this
+	 * table is freed.
 	 */
 	vkms_out->gamma_lut_table = kvmalloc_array(LUT_RESERVED * LUT_TABLE_ENTRIES,
 						   sizeof(*vkms_out->gamma_lut_table),
@@ -259,9 +259,5 @@ struct vkms_output *vkms_crtc_init(struct drm_device *dev, struct drm_plane *pri
 	if (ret)
 		return ERR_PTR(ret);
 
-	vkms_out->composer_workq = drmm_alloc_ordered_workqueue(dev, "vkms_composer", 0);
-	if (IS_ERR(vkms_out->composer_workq))
-		return ERR_CAST(vkms_out->composer_workq);
-
 	return vkms_out;
 }
diff --git a/drivers/gpu/drm/vkms/vkms_drv.c b/drivers/gpu/drm/vkms/vkms_drv.c
index f851cef4ffa6..1362f0bed92a 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.c
+++ b/drivers/gpu/drm/vkms/vkms_drv.c
@@ -130,6 +130,50 @@ static const struct drm_mode_config_helper_funcs vkms_mode_config_helpers = {
 	.atomic_commit_tail = vkms_atomic_commit_tail,
 };
 
+static int vkms_modeset_init_pipeline(struct vkms_device *vkmsdev)
+{
+	struct drm_device *dev = &vkmsdev->drm;
+	struct vkms_config_plane *plane_cfg;
+	struct vkms_config_crtc *crtc_cfg;
+
+	if (!vkms_config_is_valid(vkmsdev->config))
+		return -EINVAL;
+
+	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
+		plane_cfg->plane = vkms_plane_init(vkmsdev, plane_cfg);
+		if (IS_ERR(plane_cfg->plane)) {
+			DRM_DEV_ERROR(dev->dev, "Failed to init vkms plane\n");
+			return PTR_ERR(plane_cfg->plane);
+		}
+	}
+
+	vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
+		struct vkms_config_plane *primary, *cursor;
+
+		primary = vkms_config_crtc_primary_plane(vkmsdev->config, crtc_cfg);
+		cursor = vkms_config_crtc_cursor_plane(vkmsdev->config, crtc_cfg);
+
+		crtc_cfg->crtc = vkms_crtc_init(dev, &primary->plane->base,
+						cursor ? &cursor->plane->base : NULL);
+		if (IS_ERR(crtc_cfg->crtc)) {
+			DRM_ERROR("Failed to allocate CRTC\n");
+			return PTR_ERR(crtc_cfg->crtc);
+		}
+	}
+
+	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
+		struct vkms_config_crtc *possible_crtc;
+		unsigned long idx = 0;
+
+		vkms_config_plane_for_each_possible_crtc(plane_cfg, idx, possible_crtc) {
+			plane_cfg->plane->base.possible_crtcs |=
+				drm_crtc_mask(&possible_crtc->crtc->crtc);
+		}
+	}
+
+	return 0;
+}
+
 static int vkms_modeset_init(struct vkms_device *vkmsdev)
 {
 	struct drm_device *dev = &vkmsdev->drm;
@@ -150,7 +194,11 @@ static int vkms_modeset_init(struct vkms_device *vkmsdev)
 	dev->mode_config.preferred_depth = 24;
 	dev->mode_config.helper_private = &vkms_mode_config_helpers;
 
-	return vkms_output_init(vkmsdev);
+	ret = vkms_modeset_init_pipeline(vkmsdev);
+	if (ret)
+		return ret;
+
+	return vkms_modeset_init_output(vkmsdev);
 }
 
 int vkms_create(struct vkms_config *config)
diff --git a/drivers/gpu/drm/vkms/vkms_drv.h b/drivers/gpu/drm/vkms/vkms_drv.h
index 2df905159abd..4fde5f1176d9 100644
--- a/drivers/gpu/drm/vkms/vkms_drv.h
+++ b/drivers/gpu/drm/vkms/vkms_drv.h
@@ -305,11 +305,13 @@ struct vkms_output *vkms_crtc_init(struct drm_device *dev,
 				   struct drm_plane *cursor);
 
 /**
- * vkms_output_init() - Initialize all sub-components needed for a VKMS device.
+ * vkms_modeset_init_output() - Initialize the output components of a VKMS device
  *
  * @vkmsdev: VKMS device to initialize
+ *
+ * Returns: 0 on success, negative error code on failure.
  */
-int vkms_output_init(struct vkms_device *vkmsdev);
+int vkms_modeset_init_output(struct vkms_device *vkmsdev);
 
 /**
  * vkms_plane_init() - Initialize a plane
diff --git a/drivers/gpu/drm/vkms/vkms_output.c b/drivers/gpu/drm/vkms/vkms_output.c
index 982c6cd5fcc7..e28c287b1b34 100644
--- a/drivers/gpu/drm/vkms/vkms_output.c
+++ b/drivers/gpu/drm/vkms/vkms_output.c
@@ -6,38 +6,22 @@
 #include <drm/drm_managed.h>
 #include <drm/drm_print.h>
 
-int vkms_output_init(struct vkms_device *vkmsdev)
+int vkms_modeset_init_output(struct vkms_device *vkmsdev)
 {
 	struct drm_device *dev = &vkmsdev->drm;
-	struct vkms_config_plane *plane_cfg;
 	struct vkms_config_crtc *crtc_cfg;
 	struct vkms_config_encoder *encoder_cfg;
 	struct vkms_config_connector *connector_cfg;
 	int ret;
 	int writeback;
 
-	if (!vkms_config_is_valid(vkmsdev->config))
-		return -EINVAL;
-
-	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
-		plane_cfg->plane = vkms_plane_init(vkmsdev, plane_cfg);
-		if (IS_ERR(plane_cfg->plane)) {
-			DRM_DEV_ERROR(dev->dev, "Failed to init vkms plane\n");
-			return PTR_ERR(plane_cfg->plane);
-		}
-	}
-
 	vkms_config_for_each_crtc(vkmsdev->config, crtc_cfg) {
-		struct vkms_config_plane *primary, *cursor;
-
-		primary = vkms_config_crtc_primary_plane(vkmsdev->config, crtc_cfg);
-		cursor = vkms_config_crtc_cursor_plane(vkmsdev->config, crtc_cfg);
+		struct vkms_output *out = crtc_cfg->crtc;
 
-		crtc_cfg->crtc = vkms_crtc_init(dev, &primary->plane->base,
-						cursor ? &cursor->plane->base : NULL);
-		if (IS_ERR(crtc_cfg->crtc)) {
-			DRM_ERROR("Failed to allocate CRTC\n");
-			return PTR_ERR(crtc_cfg->crtc);
+		out->composer_workq = drmm_alloc_ordered_workqueue(dev, "vkms_composer", 0);
+		if (IS_ERR(out->composer_workq)) {
+			DRM_ERROR("Failed to init composer workqueue\n");
+			return PTR_ERR(out->composer_workq);
 		}
 
 		/* Initialize the writeback component */
@@ -48,16 +32,6 @@ int vkms_output_init(struct vkms_device *vkmsdev)
 		}
 	}
 
-	vkms_config_for_each_plane(vkmsdev->config, plane_cfg) {
-		struct vkms_config_crtc *possible_crtc;
-		unsigned long idx = 0;
-
-		vkms_config_plane_for_each_possible_crtc(plane_cfg, idx, possible_crtc) {
-			plane_cfg->plane->base.possible_crtcs |=
-				drm_crtc_mask(&possible_crtc->crtc->crtc);
-		}
-	}
-
 	vkms_config_for_each_encoder(vkmsdev->config, encoder_cfg) {
 		struct vkms_config_crtc *possible_crtc;
 		unsigned long idx = 0;

-- 
2.56.1

