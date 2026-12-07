Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659917;
	b=00KpPGrcUgp7dKgpzXVH055P4GR+C9sl3vS3sM6D8YWt/8S0fXdG6IQOgdveIWtzTtyw
	 6Yu7bS5+DKBvYMvc4NHS0VZVNDjt4ghEu8CEozZiIVhc3G+cwOaAFCTrUso2dbs+HZtV7
	 NI8In3wCsj04kE1Tp6/J8nLtRivtOr6l7SvUNa6Qc1qkPJ6S7ytvgDEFE1wHRmg+TVJC2
	 t4XdRoIjAtutaOp5ZmbIxf41DNyleU11SR6fBZB3yGUoX16Y+5rGBuhqPvgkr//EDTpDA
	 3BXrVSz9WL1tpb1zHCmEWcg1pqnddXv/LoGL7YHNhiWCYJxq/Y1VAUi2ejhbP5aV/Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
	b=xwdll8KfGh1fuFLlhx09Wvn4f6xBazKaFdzH9Xf0yVdMplNXSavTCowUS+sZJrdow+lM
	 FeJgvatRFC628AsLr0TP9qyVUT2iL+3waukWvEB95pdYjKykhtAjOJx4gJ1IHFOnSl/23
	 rzkXqKSZuMj6gqve47f1JP8x++JtmpyGlgT3s2GLfHAb6X+xDeufTJRT8u2SmTYrgnS8a
	 tlPgZ32I0x45UXQ3G6AlcY0GnX5YD0KCNNDlWvIv8H7vOl8FlPNPzfq/6zhd59xpWntjx
	 7gjA7vA9dBgNKbxn8Wt0Jpa2+qF8abcwYf7WboQ+rIXfM1GPNOjofkGdNxWOXx1lk4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Y9TEQTPg;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71355606FC7D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71355606FC7D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Y9TEQTPg
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so35492745e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796659916; x=1797264716; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
        b=Y9TEQTPg9V3Y1ttw/2ys0z/ZrT8u/BDABtdloYPCHVfQ2dzVSzyK7hE6KBAMIwr5Nt
         QVKT2Mu2ytdUxze4sTrVDC+Yu3CRbR21lUxm75kh1XixqUPV3zduRcb7oHsm4T+ez9uv
         +8KoTTY/jRBy2JQ4tmI/OgZ43MmQMMW/XmMR5nM5Kk2JGeQAVANxLrskgpkqZNQwBHaw
         1SsgN6pJS9kC18IOzm5A8hHKC5b477lxV9cv/7aRCYf/qEO8hP0m5ndQm6iwTY/+OvP5
         p04nDP4c6qC5XxJc1Oe90FWome6OgAYAHy6p0q6wBdox4PzqzWpXum57Ez3dqUDY384w
         Qzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659916; x=1797264716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cPQC27mztICA/wMAg0Y1sBtIKCPakvB0PohH1Jvcy10=;
        b=hARVQ14Le18klfZaW7vXGeeIgU5rFXUCTME07nHncIyESvK+4vpwazfsZf4YKX5jQ4
         zudKvB4EoZ10enjyDk7wLE7A5DRXww/mNMI+ABxxN2VnsstG7R+aQQ+WrMsK68B2NE67
         x8H3l+97exXZpYGvVSk8GKf4nD0egnuxn07C/Y9AiqWQLVOmyQLRV6NNbzh2iiwGnNDn
         c7oL1Z9H+putQl4YQgp5zDs0lA+LvPKWexbZBV9Cp9jfjok20klPtlwVtQl83/rfOdAX
         lvailKrB9weHH4vWAspqGQNrH/IJ/BzgLl2dtINQrIwUAytzxveyBDezHp2f1gN6mgSx
         Vu7g==
X-Forwarded-Encrypted: i=1; AL+hErHUKqflUr5lNyp72vN89GXBritpg7KR0o1wWV2Y9ctmzTWaJ88YhMmTKDkMczZjVKVzY2EoEekiv6oi4LA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+1RBTqWFV1m2IKVMGs6+wh/nxSBT2/QvghHuf8NHGOfec1OU9
	q2QIZOuMfVYVFjK+ubsfQCl29LXzi6bzTV/7hUr2vMtcLqRWaDYzl1j8OBuKSqe/8b0=
X-Gm-Gg: AZFdTZdP6zjd2byMLHUXKgNf+fieQZvbuqpVYPRF4jXPzq2TQGVDXfJ6fR0WfsLftAP
	xLzPme5ir5jg5bnK+wEcMxKLTIBlw38IMYRoSwxVjeNqIER9GIyyzaPlBPyDLzX2/CCTYN84K2X
	3eiNHm92FyS/nwu3tDYnT7VdogGECoutgQ2OLyKeG7pUoo5CNgWTsZGWz7GHTQeJ+Rx+wjm2Sy3
	Nh3NODtTKnWnq4ERWB5NM7ExcpOqQZ2owbKI0oHgQ90xKdC8mDBBcRjEt2NO6hyPwToUjcN2iD5
	nvTOpYDbYaaIDCvZrXOsml/0F4s+FISTUajM2jok74MTP+GtbAoZkp0mAY9NlRYz9Gcc/F/nkm4
	E6imuFnqMJWyLhRKNFpSV+jLtZtRUJ/G4ExK7BrY1cdqQXI3d9BYsy+nqqvijxQjGeAtuY/R0Yu
	/FR65m6B5+BQvpYkBO8hie99kaLlJbcZRPHG6voYQOoZMKBBnuGdAt1HJit1Zj3QXrNmwpSuWX5
	d1iO+/XmyXD8vVQ1GEbnquUYj7sWkZOQGRpFhXiSFx1xeoX0qR2wroyjSMKmzVdWDX9TYk1Ru0E
	UDqc5UnFBxG/QggMydBGELPScUg5t3TrcvMD
X-Received: by 2002:a05:600c:a085:b0:4bb:c0b7:6cbf with SMTP id 5b1f17b1804b1-4bbeb6eeddbmr230099065e9.2.1796659915622;
        Mon, 07 Dec 2026 08:11:55 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea285a26sm281859075e9.7.2026.12.07.08.11.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:11:55 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Mon, 07 Dec 2026 17:10:54 +0100
Subject: [PATCH v5 10/11] drm/rect: avoid overflow when clipping distant
 rectangles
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
Message-Id: <20261207-meson-g12a-osd2-v5-10-b51b88720aa7@baylibre.com>
References: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
In-Reply-To: <20261207-meson-g12a-osd2-v5-0-b51b88720aa7@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Maxime Jourdan <mjourdan@baylibre.com>, 
 Chris Wilson <chris@chris-wilson.co.uk>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796659903; l=5475;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=un0yF3Qvdkrra/T+Og68sLxSMCTrLQbsLJFfldffoBQ=;
 b=RDv92EYPPID7S5wmA9LiFbh3dMRALhrI//9w+GvdJ7wD2dU3mlwySqn7lgEG9kpnbbwiOAwKk
 hSbtq4z4jD+DvFheCPPnSomeb4Inkp9sE8amb4oVwbKPiigbxagpCE5
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

CRTC_X and CRTC_Y can be INT_MIN. Subtracting that coordinate from
the viewport origin overflows an int and can leave a fully off-screen
plane visible. Compute the distance in 64 bits before limiting it to
the destination width or height. Clamp the distance even on an empty
axis so its extent stays zero.

Fixes: 3512f976d252 ("drm: Add struct drm_rect and assorted utility functions")
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/drm_rect.c            | 19 +++++++++----------
 drivers/gpu/drm/tests/drm_rect_test.c | 29 +++++++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/drm_rect.c b/drivers/gpu/drm/drm_rect.c
index 492acce0516f..bd20a7535620 100644
--- a/drivers/gpu/drm/drm_rect.c
+++ b/drivers/gpu/drm/drm_rect.c
@@ -52,15 +52,14 @@ bool drm_rect_intersect(struct drm_rect *r1, const struct drm_rect *r2)
 }
 EXPORT_SYMBOL(drm_rect_intersect);
 
-static u32 clip_scaled(int src, int dst, int *clip)
+static u32 clip_scaled(int src, int dst, s64 *clip)
 {
 	u64 tmp;
 
-	if (dst == 0)
-		return 0;
-
 	/* Only clip what we have. Keeps the result bounded. */
-	*clip = min(*clip, dst);
+	*clip = min_t(s64, *clip, dst);
+	if (!dst)
+		return 0;
 
 	tmp = mul_u32_u32(src, dst - *clip);
 
@@ -91,9 +90,9 @@ static u32 clip_scaled(int src, int dst, int *clip)
 bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 			  const struct drm_rect *clip)
 {
-	int diff;
+	s64 diff;
 
-	diff = clip->x1 - dst->x1;
+	diff = (s64)clip->x1 - dst->x1;
 	if (diff > 0) {
 		u32 new_src_w = clip_scaled(drm_rect_width(src),
 					    drm_rect_width(dst), &diff);
@@ -101,7 +100,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->x1 = src->x2 - new_src_w;
 		dst->x1 += diff;
 	}
-	diff = clip->y1 - dst->y1;
+	diff = (s64)clip->y1 - dst->y1;
 	if (diff > 0) {
 		u32 new_src_h = clip_scaled(drm_rect_height(src),
 					    drm_rect_height(dst), &diff);
@@ -109,7 +108,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->y1 = src->y2 - new_src_h;
 		dst->y1 += diff;
 	}
-	diff = dst->x2 - clip->x2;
+	diff = (s64)dst->x2 - clip->x2;
 	if (diff > 0) {
 		u32 new_src_w = clip_scaled(drm_rect_width(src),
 					    drm_rect_width(dst), &diff);
@@ -117,7 +116,7 @@ bool drm_rect_clip_scaled(struct drm_rect *src, struct drm_rect *dst,
 		src->x2 = src->x1 + new_src_w;
 		dst->x2 -= diff;
 	}
-	diff = dst->y2 - clip->y2;
+	diff = (s64)dst->y2 - clip->y2;
 	if (diff > 0) {
 		u32 new_src_h = clip_scaled(drm_rect_height(src),
 					    drm_rect_height(dst), &diff);
diff --git a/drivers/gpu/drm/tests/drm_rect_test.c b/drivers/gpu/drm/tests/drm_rect_test.c
index 3402f993d7d3..a5cccde28fb3 100644
--- a/drivers/gpu/drm/tests/drm_rect_test.c
+++ b/drivers/gpu/drm/tests/drm_rect_test.c
@@ -39,6 +39,8 @@ static void drm_test_rect_clip_scaled_div_by_zero(struct kunit *test)
 
 	KUNIT_EXPECT_FALSE_MSG(test, visible, "Destination not be visible\n");
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
+	KUNIT_EXPECT_EQ(test, drm_rect_width(&dst), 0);
+	KUNIT_EXPECT_EQ(test, drm_rect_height(&dst), 0);
 
 	drm_rect_init(&src, 0, 0, 0, 0);
 	drm_rect_init(&dst, 3, 3, 0, 0);
@@ -47,6 +49,8 @@ static void drm_test_rect_clip_scaled_div_by_zero(struct kunit *test)
 
 	KUNIT_EXPECT_FALSE_MSG(test, visible, "Destination not be visible\n");
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
+	KUNIT_EXPECT_EQ(test, drm_rect_width(&dst), 0);
+	KUNIT_EXPECT_EQ(test, drm_rect_height(&dst), 0);
 }
 
 static void drm_test_rect_clip_scaled_not_clipped(struct kunit *test)
@@ -210,6 +214,30 @@ static void drm_test_rect_clip_scaled_signed_vs_unsigned(struct kunit *test)
 	KUNIT_EXPECT_FALSE_MSG(test, drm_rect_visible(&src), "Source should not be visible\n");
 }
 
+static void drm_test_rect_clip_scaled_extreme_coordinates(struct kunit *test)
+{
+	const struct drm_rect clip = DRM_RECT_INIT(0, 0, 32, 32);
+	const struct drm_rect positions[] = {
+		DRM_RECT_INIT(INT_MIN, 0, 32, 32),
+		DRM_RECT_INIT(0, INT_MIN, 32, 32),
+	};
+	unsigned int i;
+
+	for (i = 0; i < ARRAY_SIZE(positions); i++) {
+		struct drm_rect src = DRM_RECT_INIT(0, 0, 32 << 16, 32 << 16);
+		struct drm_rect dst = positions[i];
+
+		KUNIT_EXPECT_FALSE(test, drm_rect_clip_scaled(&src, &dst, &clip));
+		KUNIT_EXPECT_FALSE(test, drm_rect_visible(&src));
+
+		/* Clip the opposite edge across the same distance. */
+		dst = clip;
+		drm_rect_init(&src, 0, 0, 32 << 16, 32 << 16);
+		KUNIT_EXPECT_FALSE(test, drm_rect_clip_scaled(&src, &dst, &positions[i]));
+		KUNIT_EXPECT_FALSE(test, drm_rect_visible(&src));
+	}
+}
+
 struct drm_rect_intersect_case {
 	const char *description;
 	struct drm_rect r1, r2;
@@ -545,6 +573,7 @@ static struct kunit_case drm_rect_tests[] = {
 	KUNIT_CASE(drm_test_rect_clip_scaled_not_clipped),
 	KUNIT_CASE(drm_test_rect_clip_scaled_clipped),
 	KUNIT_CASE(drm_test_rect_clip_scaled_signed_vs_unsigned),
+	KUNIT_CASE(drm_test_rect_clip_scaled_extreme_coordinates),
 	KUNIT_CASE_PARAM(drm_test_rect_intersect, drm_rect_intersect_gen_params),
 	KUNIT_CASE_PARAM(drm_test_rect_calc_hscale, drm_rect_scale_gen_params),
 	KUNIT_CASE_PARAM(drm_test_rect_calc_vscale, drm_rect_scale_gen_params),

-- 
2.34.1

