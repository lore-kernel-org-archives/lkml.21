Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496705;
	b=zgy2MHiw8XXtPbrDPOEp+gMItLrdFTtP1p/JweRoVUkTG9ZR+yPpV0GAH8pbF+QUh1uu
	 Bi6AlubZaWBjmqfqZDs++19NCChoKmI5beH5xkVrs7HkL2CvpzyXtAJ4A9k5kSPHotgJl
	 vJ+VRI0xyN0pHIAcfowhPFsB2JNriidKL76AHkhjQvxKrWZJ+UibI5O6vItiQxbCKrcT2
	 sylC99klqSzs//TndZMw7VwzKlOgfgEWb/DNQMXVDIPBa2okKn4a+L3odmDIAkkfc0BwR
	 dZYjUGY033n6bwH4C60irmGnnOon1SsK5nSqbFlzAp/OB7K/uhirXXQABDcRfJvC2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BABChLbp8MHKfDG5wYx4OhlLNgMpRwmSdJ+9cmg0X+Y=;
	b=kL1lM+VhJhSlFTUj66xQvB7H/rt0Tqsmdyaa74b7M1tskTD79leK6B+HgXV1OZHZuaMb
	 9C/NQEiQauoxslvbmxCh08Av0AuOPu8PmxBxaVG9+g8cFFq/Qd04VDRw74ZuRm74YrjrE
	 2E+RJyx7pW+s2ZuFiodwbsMU3hZ1Go26p/xc0qyDWsNQMeKCq+7XRp/m1/wSKpinEmPx0
	 LbvnOgiaUfelsYGyUwHpyJX9If9z84NqRF3a80YkA2cKfVZAHVH1zTnAK+VT2SBSnItyQ
	 BsY+QCskZZ6r1d63a6nsET2loH+X/LvWieNiv1jXP2kFoEYuElZzMyuNeSaFnT6jwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="G8u/q6IU";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43A0606A68A
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43A0606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G8u/q6IU
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so35046475e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496703; x=1799101503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BABChLbp8MHKfDG5wYx4OhlLNgMpRwmSdJ+9cmg0X+Y=;
        b=G8u/q6IUcrBpvnBl4Bi/+klY4bYXzye7B8XqDOa6DZnZfl/ZOADz1BQA51i9pdZ8xg
         W5ADmJ/xM+Ou+/gv6qOoC1XPokISwxAbfuw+jGvcIl2MDQEx4jjLSHRIL7Fc66HJw1hk
         mBJDbVX26eqLIc4mRT32RugY08rkcO/V5iUSrLTR0tPq8+8piV88Y0kfcnJbjB6z1WjP
         EDbA39S1oSG9XUGXsb5NkJMVoO1b2TVyjCuQ9L3OLq/msty7LKf5S/wbE/R1U8s9VY9R
         vxT88lxDJxdVMYsLzCAjy1kIBk2sxmzxd0K0mwKVeBXvM0eHpVShDeFPXWmaJmrz9oCP
         Qnmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496703; x=1799101503;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BABChLbp8MHKfDG5wYx4OhlLNgMpRwmSdJ+9cmg0X+Y=;
        b=ztmmOKLFse+2arIGf8MUK4xF8LyJbH2OpAkIZNirYJbmSHE7WFs8IcEgJmxKdmIZwP
         BZTZG6FoXJNgV0yXewx4waFQOYrFMIYRWpEV5hSKdUxkbAMJiUm5bqGGjU/4/wiQUaJn
         phZP9rzFQAqFonnV1Me/7Ute0FSAzsBN99+r4o8f6C9eErjLSKEPMOoMc1hOATGb3OlT
         cma6+NklVUxMReUBkyNxgXPIeDkbXsSdWRBPdfcPIvaWc8oUcoZ+nLedV49cm/rBt5IT
         g4bIoN8W0TIhI6EaCgySODBjzi2Y1kNlKzoF8NdouSqplqQeNduLbBiujkQGNwmsr15R
         8gAw==
X-Forwarded-Encrypted: i=1; AL+hErHPnm4ZpnBuQkBqZLTxsGZJfytU2ADGUZTEUDHQhWiJWSrue1L/Te+6yA99+r0nvUNEEV6VWVwqvnYgOyg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOHBtjsxez9XW9o+4147FNI5QHNkO1y5jTbo35fUv/WwRogXdR
	Bz+0AqE7T4PmHtOf8fsgtAlXFBm8OXp7+hrM4jNjuo4u4HcRVdYLP3e/lhNSrhV/
X-Gm-Gg: AZFdTZeksyP3RDrgGldhBhSk/dqsHmkHwomxGOOvDiUA1yjBfocb5w3njLCuIdyJZ/V
	3S8erT9G2OuwKrRTqGttUAehivBwNqJvt3zpvODeNjKFCJcWTGRrNSPalQkcYJ656jWRnIon4uZ
	VbvThUNcleo5gMjJFcO3bmTyRh990zqxcRGgDm+keXeW9i1BJ7r+1R/owLpxjqQDyOmltCijDM4
	WFH14IaPHW+uBWrXzjydfeFspTmrftNHwoMSvwCJbgVf0cJUqfLYpb2FVIcvXa5uJmz3wDh/IXu
	dBw0+OXd1MuaXWpIpqiIEggKwirEBwerZs+pQHcYvNT8FEWvNic4c/jZ0XcDyILWUNjLRKJCKhv
	T39z8CWm5ria3njT5VapPrZ5OhbLtLtL7lvAF6jILvCvIDC2HUQNs+0rsfejYs3/lme+TxIkrVq
	hKlQ7kNWc1mTkIEHqJ0eVW/rzTrjwEqMom5vLr74Ec9okK1GNylAALClHivcWG8iOlFgN5ZfDR5
	/4SqSbb5zuJLGogMqhNkDZdwh9cV+lEXhgPat96Jka9+x6QJdICVg5IcJ+SfICGniZcDrF0d6OW
	V/WoxJs0Ewhqix7Nm+s/NCbkEFPmlnA5wKA47ElxkBE/z3mpd4EDo7w39V+kVfDP0pkaXTcn
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr344968245e9.24.1798496702942;
        Mon, 28 Dec 2026 14:25:02 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:25:01 -0800 (PST)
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
Subject: [PATCH v3 3/4] drm/mipi-dbi: Move the CPU access out of mipi_dbi_buf_copy()
Date: Mon, 28 Dec 2026 23:24:52 +0100
Message-ID: <20261228222453.624081-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
References: <20261228222453.624081-1-angelo.compagnucci@gmail.com>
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
 drivers/gpu/drm/drm_mipi_dbi.c | 36 ++++++++++++++++++++++------------
 drivers/gpu/drm/tiny/ili9225.c |  4 ++++
 2 files changed, 27 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 463dd72f35dd2..0aa1a53f9ba37 100644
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
@@ -358,17 +355,30 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 	struct drm_framebuffer *fb = plane_state->fb;
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
 	struct drm_rect rect;
-	int idx;
+	int idx, ret;
 
 	if (!fb)
 		return;
 
-	if (drm_dev_enter(plane->dev, &idx)) {
-		if (drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
-			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
-					  &shadow_plane_state->fmtcnv_state);
-		drm_dev_exit(idx);
+	if (!drm_dev_enter(plane->dev, &idx))
+		return;
+
+	if (!drm_atomic_helper_damage_merged(old_plane_state, plane_state, &rect))
+		goto out_drm_dev_exit;
+
+	ret = drm_gem_fb_begin_cpu_access(fb, DMA_FROM_DEVICE);
+	if (ret) {
+		drm_err_once(fb->dev, "Failed to update display %d\n", ret);
+		goto out_drm_dev_exit;
 	}
+
+	mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+			  &shadow_plane_state->fmtcnv_state);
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

