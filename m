Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496706;
	b=orRc7WT2BRQBDQLjl96fSJUB6kGyXiuVshZOecGjGJSCzCpGQPwjWMdmMrUJeYwJpovI
	 3ahTv/VzbOCiyTr4oU+44dxhIAs66xkTY2RcZ/Suw2V5FpMHAm2s8jHhDLtDV9Arl02f0
	 gyOayYeN0bW3GDQFqYUx7cqlfVhKdzktNnC5j9EVO46A+kHYdWxUQSqsRCY1sLgVW7lFc
	 IVOPxVHjYzpcVNfKO1c/DyW4bIKwrL6tmlJRGvCQhBZ81ytIaRKoQ1vQt8QN5OkTx3vfY
	 WiP3kxtJIkbMeJSJupcGuc/Zkiok1Tnrmd1NIvRyEvAd1OP+MJRYb73bvdxl3qHrLLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cXZpzv7m6qRBoX5au3o/GF9ug/LdKRz9ggUcKv4UarA=;
	b=yzhy6kxghLOqDlQphpKozcmt8KJMAGOAoaIhEPX4wFEGaGsUzt4dSkTFWRaxDAheikqy
	 YSvsAXdIFmoBu96Zk9vOGH3GUv5w8hWYak5nyslFJ2Upj8d1x5b1lec++8QqRhCfwGU/r
	 j3schppsA3iGeHD8ZZBcExjTutPCgKlIuJEdUEF4t8ZoYHor7BfWgqY98LN4jLxb5Z0C7
	 mDEDAOtT+b08JloSkbHez2Aas4LHt5lnIKylQl1Yc/07XhLFjFWgNhr7vP0FO2IUlpxOd
	 fX6GBANZy0xLVyh7ppVHLS7k2ICRNSfC/jbofCrZriAoCLqqkvA9b03IWz0yHnzq+/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIdroSIu;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD3C606A693
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 22:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD3C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OIdroSIu
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso5251649f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 14:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496705; x=1799101505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXZpzv7m6qRBoX5au3o/GF9ug/LdKRz9ggUcKv4UarA=;
        b=OIdroSIuMXeszHPhG2iAXLp8VBfUYJnV+zGbRRjTr924BSfssxPMefiUjsKyuWsSVE
         I/jiSrex4DalIIE0S92yscQ4iI7+i4YscEe+wA+Ddk/+AvXpZ6C53SmTuhlQrBvIw3LL
         hHglgYeVvdc4JSX5cMFR41dxc8QNZTJRie+CKi2+NEv/a9ob9SDJPrkVVZy0sdvnowqj
         7o4vhwKHbm54s3cJ12wuLtOAGDBrOoSVZQ4Gfw3KdRw35xbPrpubwuq20FFaQEzXTJKi
         eJlBaKiNi6a1J1Hc8cSkvSuweJcvtIr+UV7OU8xBkdkazcQp+8Yv5MzJNpbGAf3wpgLw
         hJDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496705; x=1799101505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXZpzv7m6qRBoX5au3o/GF9ug/LdKRz9ggUcKv4UarA=;
        b=nNAu+5Mjme9Xy2S7iDitGRpoqngPTbU+xu5JTIy90qkUguGKgOclLEibDTM+UkOzu8
         PyB3wndXBjrYuo1PKsom0EPF0/N7SALdBQSE9PdX4LKaeUje8VUejIvoHPtxy03ZWpEi
         hT19LH+3SQa0i2XLkzwqRRkgnqkY4tyxH/Ip8gUqUfrhwby4/Lnf61Azfm0NBu8ZceZa
         jsOeu0YeZ6nmS7rQmNOAk/5e6/hupqmbeI/x2tvnrAJta/8Z3nbXaunK4IwMHN+aU8Qw
         ebjQppHn2/PTcNyNfT3pAvcD1vL481/JZHifeiH+A6RJ6dadl5HNMQZ53/YgysYww0L7
         /hhQ==
X-Forwarded-Encrypted: i=1; AL+hErEFUWHZPlJwUo64phjrTdmxV8Y+th4QWAFDlvIBlLbM9wh9M1UcF3P1CnXX46ocwXdKTgA399oTP9aEho8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe3UV+xpKb0z1/votIfqhrsz1i/hNk2bz+961KBmgy7d3xs5Yo
	s1XUjJeP047dQTFFNJ2bTxsBX0aeoYc/pHPx9B7SZcP/nkOQMVGHx+sE
X-Gm-Gg: AZFdTZc3K2pYhrO02fvKgg/DswipFueTXzgb99iw6LzyhnfJHBMfjRvx396GF8uQyf1
	8qoqvSiWagdWZE3zTlqobbriu445ty3qFpaQ93ZHcNfpsE4+sbxE3EpRb7z4kSKF5/6cTJD680U
	/Z3paK5zjfDMhm0aet62zo/9vxBE2KgQbRl10kP4wkiOTnjQK/RksZdFsBSC0iFYUxxMMn/Wp6J
	R4GZRwrseIausQ40ArtQvsWYYkleoDAUQAdWRJ67s4Z+Ww6g/P59e3Bm8/z9v5s5DOqWkMF2n+J
	lV3H+ooyNJXZ7sPmxzoOXu9L+xWKYuoALzhKi2/QiKCpGj+7RNAbqedzKlWhR8zj3QIg3yP1Ko3
	P240pFaX3han8PYHufeEiDhMLdygJR/j81ffYqwxfXJYIegvdxDt3AFBAQNR8vCBOW0cy8rG8Df
	xT2uQpjW4ASQ/NG9Lkejruhs0bVa71zSNaKjkkTcdAt1QmOkNcCe4XdJCFmpT4uKydGB0gCiJeb
	m5YR+STGLOXqPjGuIHAUZvv95uWwj6fX/6y1lBrmWTAA12DwFL2dP1EFPKkYOdyVxFojjltszpN
	dY0qSaNsDrtmGac5Px187emIk+vDiggN6mIg4yySAfsm9ifLpwxGVfz6Dsabd4rS+sxFa/fF
X-Received: by 2002:a05:6000:29db:b0:4ec:fa6:2944 with SMTP id ffacd0b85a97d-4f00def08femr23622068f8f.42.1798496704949;
        Mon, 28 Dec 2026 14:25:04 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm62304755f8f.44.2026.12.28.14.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:25:03 -0800 (PST)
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
Subject: [PATCH v3 4/4] drm/mipi-dbi: Send the damaged areas separately
Date: Mon, 28 Dec 2026 23:24:53 +0100
Message-ID: <20261228222453.624081-5-angelo.compagnucci@gmail.com>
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

The plane update merges all the damage clips into one rectangle, and
sends all of it. When something changes at two corners of the screen,
the whole screen goes over SPI.

Send each damage clip separately when this is cheaper. The X server
(modesetting driver), Weston and wlroots already pass separate clips, so
they can benefit without changes.

Setting the window of a clip takes about 0.2 ms on the board below, with
the bus at 10, 20 or 60 MHz. Count this time as pixels, and send one
rectangle as before if the clips look more expensive. Count only 0.15 ms,
because the CPU needs some time for each pixel too. This also limits the
work when there are many clips, or when they overlap.

It is an estimate, so close to the limit an update can take a bit longer
than before.

Time for one update on a 480x320 ILI9486 display, RGB565, with the SPI
clock at 20 MHz, best of 20:

                                   before      after
  2 small areas, far corners       144 ms     2.4 ms
  32 areas on the whole screen     114 ms      36 ms
  7 areas of a user interface       64 ms      43 ms
  1 small area                     2.1 ms     2.1 ms
  whole screen                     144 ms     144 ms

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 drivers/gpu/drm/drm_mipi_dbi.c | 49 ++++++++++++++++++++++++++++++++--
 1 file changed, 47 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_mipi_dbi.c b/drivers/gpu/drm/drm_mipi_dbi.c
index 0aa1a53f9ba37..9ddf3db0130f1 100644
--- a/drivers/gpu/drm/drm_mipi_dbi.c
+++ b/drivers/gpu/drm/drm_mipi_dbi.c
@@ -29,6 +29,7 @@
 #include <video/mipi_display.h>
 
 #define MIPI_DBI_MAX_SPI_READ_SPEED 2000000 /* 2MHz */
+#define MIPI_DBI_CLIP_SETUP_US 150
 
 #define DCS_POWER_MODE_DISPLAY			BIT(2)
 #define DCS_POWER_MODE_DISPLAY_NORMAL_MODE	BIT(3)
@@ -339,6 +340,41 @@ int drm_mipi_dbi_plane_helper_atomic_check(struct drm_plane *plane,
 }
 EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_check);
 
+/*
+ * Most of the time to set the window of a clip doesn't depend on the bus
+ * speed. Count it as the pixels that the bus can send in this time, and send
+ * the clips separately only if this looks cheaper than sending one rectangle
+ * around all of them. This is an estimate: MIPI_DBI_CLIP_SETUP_US is a bit less
+ * than the measured time, because the CPU needs some time for each pixel too.
+ */
+static bool mipi_dbi_send_clips(struct mipi_dbi_dev *dbidev,
+				const struct drm_plane_state *old_plane_state,
+				const struct drm_plane_state *plane_state,
+				const struct drm_rect *merged)
+{
+	unsigned int bpp = drm_format_info(dbidev->pixel_format)->cpp[0] * 8;
+	unsigned int speed_hz = dbidev->dbi.spi ? dbidev->dbi.spi->max_speed_hz : 0;
+	unsigned int setup_bits = speed_hz / 1000 * MIPI_DBI_CLIP_SETUP_US / 1000;
+	int max_cost = drm_rect_width(merged) * drm_rect_height(merged);
+	struct drm_atomic_helper_damage_iter iter;
+	int setup_cost = setup_bits / bpp;
+	struct drm_rect clip;
+	int cost = 0;
+
+	/* Unknown bus speed, or not on SPI */
+	if (!setup_bits)
+		return false;
+
+	drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+	drm_atomic_for_each_plane_damage(&iter, &clip) {
+		cost += setup_cost + drm_rect_width(&clip) * drm_rect_height(&clip);
+		if (cost >= max_cost)
+			return false;
+	}
+
+	return true;
+}
+
 /**
  * drm_mipi_dbi_plane_helper_atomic_update - Display update helper
  * @plane: Plane
@@ -350,10 +386,12 @@ EXPORT_SYMBOL(drm_mipi_dbi_plane_helper_atomic_check);
 void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 					     struct drm_atomic_commit *state)
 {
+	struct mipi_dbi_dev *dbidev = drm_to_mipi_dbi_dev(plane->dev);
 	struct drm_plane_state *plane_state = plane->state;
 	struct drm_shadow_plane_state *shadow_plane_state = to_drm_shadow_plane_state(plane_state);
 	struct drm_framebuffer *fb = plane_state->fb;
 	struct drm_plane_state *old_plane_state = drm_atomic_get_old_plane_state(state, plane);
+	struct drm_atomic_helper_damage_iter iter;
 	struct drm_rect rect;
 	int idx, ret;
 
@@ -372,8 +410,15 @@ void drm_mipi_dbi_plane_helper_atomic_update(struct drm_plane *plane,
 		goto out_drm_dev_exit;
 	}
 
-	mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
-			  &shadow_plane_state->fmtcnv_state);
+	if (mipi_dbi_send_clips(dbidev, old_plane_state, plane_state, &rect)) {
+		drm_atomic_helper_damage_iter_init(&iter, old_plane_state, plane_state);
+		drm_atomic_for_each_plane_damage(&iter, &rect)
+			mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+					  &shadow_plane_state->fmtcnv_state);
+	} else {
+		mipi_dbi_fb_dirty(&shadow_plane_state->data[0], fb, &rect,
+				  &shadow_plane_state->fmtcnv_state);
+	}
 
 	drm_gem_fb_end_cpu_access(fb, DMA_FROM_DEVICE);
 
-- 
2.53.0

