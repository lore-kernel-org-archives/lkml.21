Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059161;
	b=18KxKMNuu9fNksjm1WhARQBsHrZA/kjnoOWpypHdTaeMR5To7bgd6l6n77QcVWSOTcEL
	 PokthWkNifQmb22jUkDivat4QTMm5R5XoWMVGgNJchCmj1on5nl/bN9R79g7LwnJb+I7o
	 sqOIdSrIY+36ZvO8EwdKMuxU+slePhcdz6Dlkrzw6/qLcv8kQ+J9X3zi6FkJ28Eb67Fv0
	 myooH4+aL4Vp4XRs7N7rJvcCEuWDFVPCO52keKMSMIm7K84oahetdosSuTdeRA6QYWavX
	 FRKut35POSHN7GIhbhdTYURzWWiX3cnLpPP/ZtpuktFqvRZl/QpYgxq7iYkb7s3DDEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059161;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WXe7FyxtlQjt/xodeTRwY+CO2cx+xg2RQQB/XEMKQuo=;
	b=k5eKgJgN0Wl5jJNPgRv1qUqAuHflYkR7R75XZH3v8Nf2awBi28DqQPDhrxjgAtvA4qbu
	 tpOl7zFDnvTARFU0AoIe5+E7Ef168H+X5QxOyD6kcVeX3Kz5HYqjdNOoSZ9H1L8vsmlr9
	 FUXlNS25fYNqEr842OdtNzAwyVvPVRkdBGxw1+Fr1/VgGUnbFsDwehTJJRHpNcm0wUXty
	 ro9zmhGy+jYg0fmy1lGxRI71dKD0S3RE2ZbqL3Utm1+EEMB+kkBTzkVkVWu+c8zDIu/Fc
	 rdZcvNCTfXPFkRywkMUWy2YDkZHOpv/wAABNjBOyr3Y7OxcwE7WERm8XGdFhYLFuLMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUWzli86;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E85F606A680
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E85F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DUWzli86
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso21190565e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798059159; x=1798663959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WXe7FyxtlQjt/xodeTRwY+CO2cx+xg2RQQB/XEMKQuo=;
        b=DUWzli86eZAd6PPRB7o63G9fR0ab5w44ExZr4gYIuf/XSbCSk8am4N5uXzKTqtwG+p
         IffCXxpKn0NLefKMOl//2cLEdhslyoN6jjGC1D6SqS4qGWy4D7g8nzKm8Gigx73MCwTc
         brbNiEZzqpPWUd51LfkzmP+YzD8fBb+nuKMOXR9Me0D3y/uwE8FDUQ0dL53b0LZ7mUKf
         t0fmzxI8ncc8CqzDlU7EX+GmpX+wOvr4gdtJxqNXQnVhHeKS9yDOvgoy4QddTpigKOzT
         N7xScYi8zocO1EnZqtAgcvHmMeTw7ZbjzGuH4Rh71ifYy6Y14x3WAIKJQkS8N1xHTxmU
         SRpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798059159; x=1798663959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WXe7FyxtlQjt/xodeTRwY+CO2cx+xg2RQQB/XEMKQuo=;
        b=ElO1N2fwce0KFyiqBIejWuCT4TzctlbSZTwTTYpQ5NESHcKRlQFYxGAbg+zAGBn36Z
         819nXOaVRBtUb+zTdIq9QnCDPydHEh7lLaTd8oGJJvzz+kPaWKi/pAJbSDZbtq6WRMjq
         qp25yFso9A275U/bMJsz2jgeSQ0J/X8i5nVsVX+uyyG9MP1OXbGhJFiyCAu7SfYH19zC
         q1Ohk9s3lxTN5uXdsZJIHSASl+xXMjryYmX0NrbGQHHsq2FMqMroWIubOfSRtdJ6qt06
         5gcWsFP6wW9JmYUb8NxxmGb/BHx7pqOcdW2tlMC2yLnZrdhNTuhsniu9LPDJCVtfrYy9
         0EWw==
X-Forwarded-Encrypted: i=1; AL+hErFURfmtQGAyQpLK1L1vL/UalmL66lOVO3etOE5d3oRvbw33/KBEbiJNN6A8r7wAAAxZRSiqi5qY2X1lxA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe4MKKM3iRlNzwmWC4d7UVDeNMSA2+FacWUy0f4wDSQKakBW8l
	PNzCR8LkZKePFTOWM/RlE8jHD72zfYk6OsTpw87085HkgMYXRl6tShM6Y3ic3g==
X-Gm-Gg: AZFdTZcNncxGVE6oOwTCmlLDSS6uXE40U+8gbD7jpED5nzOHa6jazAKrQZCahestpRY
	7V1kHg/9bbCKOxgxy9QKJD5giEQm+CGzfz06UjjjR/H9t69vkQ5cSTOLh7yFU+WK3op1dmzHzkd
	IQrgIcmrLF3k9DeUdFAnJE6XjUwUu4x5OL/7wnTr+gYvQZozOoJ7+WtF3yC8hwDp86UEwOp+MHo
	nM7b9qHxsjhNw6lrBF/PHzGVOB4XcrHhpFFhZZvklLsDBwWE7poY8IsfGGXc2ENCj/cKuMvE9jV
	hHgReNhZb5w6zjQ0fC+7f0yvgidTOgNJvX3tL7t8gno6/Av+fYbCwymDVBPD7ZwX5EOqzY4l7TN
	5H9IrULvWeSiVwbRkBw0Jr3+nsxoBqRdZmTeYyr4+19uC8nrR6koUenZPlQPAqaclm8hcRXFSP6
	j+QP56jl9j1In6foaXjgq3k7z9UA4UbBQ5LK6PDliGLllS2/r/9W1cieH35llJ9NhWJaM0m2UfQ
	POmR3flHsc7hKviXbuNTq1g+iR3gqtS/m1wih7RlqXfvZ2Czh0QfjbALpuR6ihC2CNDkj5uurG6
	AJvdEDCEKEUMpO1w0rxd2Xsj2q/I1NIMogLEwTuuUwrtiBIHd5qFY+uY5b/We99F4hacAv6F
X-Received: by 2002:a05:600c:83c4:b0:4bd:cf7e:566e with SMTP id 5b1f17b1804b1-4bdcf8c03e3mr112914625e9.15.1798059159269;
        Wed, 23 Dec 2026 12:52:39 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm30726620f8f.21.2026.12.23.12.52.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:52:38 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Kamlesh Gurudasani <kamlesh.gurudasani@gmail.com>,
	David Lechner <david@lechnology.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/3] drm/mipi-dbi: Move the CPU access out of mipi_dbi_buf_copy()
Date: Wed, 23 Dec 2026 21:52:32 +0100
Message-ID: <20261223205233.1381910-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
References: <20261223201438.1149639-1-angelo.compagnucci@gmail.com>
 <20261223205233.1381910-1-angelo.compagnucci@gmail.com>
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

drm_gem_fb_begin_cpu_access() syncs the whole framebuffer when its
buffer is imported. mipi_dbi_buf_copy() calls it for each copy, which
is too much for an update with several copies.

Call it in the plane update, as other drivers do, so that the next
patch can copy several areas with one sync. This also covers the path
that sends the framebuffer without a copy.

ili9225 is the only other user of mipi_dbi_buf_copy(). It keeps one
sync for each copy.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 31 ++++++++++++++++++-------------
 drivers/gpu/drm/tiny/ili9225.c |  4 ++++
 2 files changed, 22 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 1583f7248573b..55c22daf381ac 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -174,6 +174,9 @@ EXPORT_SYMBOL(mipi_dbi_command_stackbuf);
  * @swap: When true, swap MSB/LSB of 16-bit values
  * @fmtcnv_state: Format-conversion state
  *
+ * The caller has to call drm_gem_fb_begin_cpu_access() before, and
+ * drm_gem_fb_end_cpu_access() after.
+ *
  * Returns:
  * Zero on success, negative error code on failure.
  */
@@ -184,11 +187,7 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *src, struct drm_framebuffer *
 	struct mipi_dbi_dev *dbidev = drm_to_mipi_dbi_dev(fb->dev);
 	struct drm_gem_object *gem = drm_gem_fb_get_obj(fb, 0);
 	struct iosys_map dst_map = IOSYS_MAP_INIT_VADDR(dst);
-	int ret;
-
-	ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
-	if (ret)
-		return ret;
+	int ret = 0;
 
 	switch (fb->format->format) {
 	case DRM_FORMAT_RGB565:
@@ -223,8 +222,6 @@ int mipi_dbi_buf_copy(void *dst, struct iosys_map *src, struct drm_framebuffer *
 		ret = -EINVAL;
 	}
 
-	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
-
 	return ret;
 }
 EXPORT_SYMBOL(mipi_dbi_buf_copy);
@@ -363,12 +360,20 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	if (!fb)
 		return;
 
-	if (drm_dev_enter(plane->dev, &idx)) {
-		if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
-			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
-					  &shadow_plane_state->fmtcnv_state);
-		drm_dev_exit(idx);
-	}
+	if (!drm_dev_enter(plane->dev, &idx))
+		return;
+
+	if (drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE))
+		goto out_drm_dev_exit;
+
+	if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+		mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+				  &shadow_plane_state->fmtcnv_state);
+
+	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
+
+out_drm_dev_exit:
+	drm_dev_exit(idx);
 }
 EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_update);
 
diff --git a/drivers/gpu/drm/tiny/ili9225.c b/drivers/gpu/drm/tiny/ili9225.c
index 3b1f3b9a0abe9..4a66bf00c5e11 100644
--- a/drivers/gpu/drm/tiny/ili9225.c
+++ b/drivers/gpu/drm/tiny/ili9225.c
@@ -113,7 +113,11 @@ static void ili9225_fb_dirty(struct iosys_map *src, struct drm_framebuffer *fb,
 	if (!dbi->dc || !full || swap ||
 	    fb->format->format == DRM_FORMAT_XRGB8888) {
 		tr = dbidev->tx_buf;
+		ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
+		if (ret)
+			goto err_msg;
 		ret = mipi_dbi_buf_copy(tr, src, fb, rect, swap, fmtcnv_state);
+		drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
 		if (ret)
 			goto err_msg;
 	} else {
-- 
2.53.0

