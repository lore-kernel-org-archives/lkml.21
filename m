Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850245;
	b=sO+cXZkpwypnygPpR++XLa0bDgVP8H+CGoScxzeYAZ/fpDQzIfTRtRVTwij7296ylIrQ
	 heslUE12ItxeOwrmu7/3xTqSmlgHV2mCrXLlCpr090eTeWinCv4BnDeS7uKDlPC8zCZOI
	 1VYRfGeUFmvIeyOh+Wrwk3L+LQ8t4Bo4EYhbhi3wR/Zscecfie2QRSlaLL70fBfCrNMqX
	 8ekEBqycwOfNyCPPki9Pf1qNFWp3YSGCWoQd3esP62j/aKyYQYtpAZhnqiW6tJxXclRHX
	 Heuq2u3dAau4mxvOn9kJ60IuM6oNX1CIYs46oEBFcLFLNnTEHYCTDG2UOrYSA796T8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9np2wC3PVTstKKUi29bKV4vkOyZwK9KvdU/mOoB15zM=;
	b=lO/z066bmLxcOYL1dFR3nJVT3DDWDisHmxgWta2ClsmHRfNL0C1GxvHp64k442o89BIy
	 qU5MYK26i5W5Jtf9mtw1dx+gO8EG2Su+4HRkzoOpf6pHM70jgYkgQbqdVprX0vORp7blO
	 4e1oQYZPRmO3ToXpyDikMbK2XaK2oG66Ds38pZn5gzS6PuBwPwLil9MbVPlE+3J6l99E+
	 2tGKUFzSxwNK1VwvtkEA+DISLpRw4wB6uruCXZ3MaZUAMbGtdND5WpoZnSFCHGYB2V0/V
	 cZg2gzRXwtD8N2i2sRaE23gkolMzWUm2JwGSWQMqr+S4eC4OAhFUky5KfgKEy+8SDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=CzwRwW5I;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15BC606A687
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15BC606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=CzwRwW5I
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5588e01920so1054166b.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797850243; x=1798455043; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9np2wC3PVTstKKUi29bKV4vkOyZwK9KvdU/mOoB15zM=;
        b=CzwRwW5IA1PNjZ82as9nSRIv+DxIVPUpo0zfpTP3E8CxSCndUzUbNeD08rG7sxbu5u
         IUpDkuR8zroYaXsCc+4ksO3vtvlaNnCoyPGZjNU27lNB8t/LeS7aCf6JZPdxISlElRHP
         1OKj6RmElmtBiCanssjfXirN4WVjypnrQAWYZJZOSludjEo9TUStMbWPjnUXdwVnnMiT
         QfVihLP8XdEkoYahwABK11tsWlauZsXHDCc3OYQhwbdzDH9UGfb2wfXTb8QPKn2zTQag
         ILi7FklrnnvXMLZz9RnR3NdyCWaR8wwyFyRZFs8Ol9W7puNznVFsvV0F+jTcosPwTR3s
         bRHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850243; x=1798455043;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9np2wC3PVTstKKUi29bKV4vkOyZwK9KvdU/mOoB15zM=;
        b=TSbTXzEsVvvTXlZeUmhT1PGWlCm63HRYIPJ/i2nat2OLUfiviC1bou7aGznfjz1iyt
         kXHB6d+Fzf7Mz+AoGau+sLwwVvf+8w17NjMv3AXeF3O+awdm44SY3FEHGEl1c6jOAHDM
         KTn15gh3qBwYpwXxxV+xgK1a7CQJSBQzOh38tScsVYyZsfvfRS9Igqko7dJmsDiWBJ9m
         Od3KT1GDlSzSNJGR5fliA1o7/MSt0hkCAN2RWfRl/z1G7xFoHgQhY895AkOTwRyXKqEd
         Zv+fcFKKg3w8SXFrauieB0oxskViD7FSB+u0TbdknG8O+4J4LDacI9XK7ijPuIy+WZXX
         66sA==
X-Forwarded-Encrypted: i=1; AL+hErEMKWeFx/FqhcQN3w+jzgdbj71hpL9uyCKeHydOzhDCD718WTzQ8z5cWUZ16dhrAlanft0eiYkId+2ead0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHm54YjCXDOHruSJ0e+brQ4U42B2ab8eOAxy7s6ByL8jo0sVqXv
	JSfTmT8KjQpyUEG+xD1mXm9NsWXcwcFQ6fjTD9RRzTothAsd+2dhQjpi78Qo8l+BtTtEZjP+Mie
	DEMmh5+0=
X-Gm-Gg: AZFdTZdRDRsmld6k/giLoHF6pcq5e20VAuoPClc+O8351uOxZNla0OdlHsdHsINPsht
	hvosCqW9U+vJY/3/ir44lBwNYQQy70rA7ZhUekh7hB4MamHwxMzYbwqYy8JgXJvS+oIhHg9Etse
	c+nJ1iYJxZbfIsGdke+yfPeiOG0zW6itUCTWSjKejEetbUQpZeIDQ1gj7Uvw3mS1iOYFxf74j2z
	IMXve2aHILOMGriH3QEqjBCCIoaVZgqKCQ7iZ23OhIyK2yiONih7e8LsSOFRqhUvxCVQ0reP4ie
	tKufHvcnuSkcUTF1JD13xPQOiOlonwL5ZSk0IECIb9Auc3y4UWf31xWwWZjitHYmgfQKbbuEUkj
	O3uMNcQwg03MADWZdNhgp8y5QS8kVynAhF8oLiSZs1SvYL3rRV5PO5OAAe4+JzFrGsZHvO7czSQ
	EZOzGvepmplbzzkD6w0Ly7kzRCVRGOZuytQxnjK7uidd1RPjFtPFua2OXRk+tx6cwdDOl9v2KFI
	rAuk6YYl/G+T96ehQhoQN7HDrvQCTDFWhRsZtf/ePrYEtVOTt91TTCbOaBfgcJK7NbTAkesBIb/
	LUWBieV26pNjQXW733Vq6xqJ3XDgw9nQlW70s/eIJr3qk2B/52Q5G+ClfsDf1Z7onqougivvAOk
	D4Oa48eV5mwUX51jbCMLzCtYzphrFpd+F
X-Received: by 2002:a17:907:948e:b0:c54:e227:3f69 with SMTP id a640c23a62f3a-c5991492d31mr471292166b.23.1797850243045;
        Mon, 21 Dec 2026 02:50:43 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:50:42 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 14:50:26 +0400
Subject: [PATCH 3/3] drm/tests: hdmi: Cover sinks advertising high TMDS
 rates without SCDC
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
Message-Id: <20261221-hdmi-scdc-max-rate-v1-3-d0c2a13cb690@flipper.net>
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6760; i=alchark@flipper.net;
 h=from:subject:message-id; bh=sHSxpPG8Z4FCoiESshjCie3af9zhdl1fdMWkNPGMlRA=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstQeX93GzPGYTYGXdXmq+aZLSbskJW8kM7tXNGrPV
 mNdXuPcMZGFQYyLwVJMkWXutyW2U434Zu3y8PgKM4eVCWSItEgDAxCwMPDlJuaVGukY6ZlqG+oZ
 GukY6xgxcHEKwFR7mDAyTFwbX/m0cqGnUbUOn09B75nQv7fs04+8q7U21Ly38JagDCPDzi7/I11
 z/r50ZGbkP5/uGfv4abrxXq/OZH7p4IQex3J2AA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

A sink can claim a Max_TMDS_Character_Rate above 340MHz without SCDC,
and thus without the scrambling such rates need. Check that mode
validation drops the modes that need such rates even at 8 bpc, and that
the atomic check falls back to a bpc that keeps the rate at or below
340MHz.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c | 119 +++++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
index b2e347863a77..8c9437911a73 100644
--- a/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
+++ b/drivers/gpu/drm/tests/drm_hdmi_state_helper_test.c
@@ -1733,6 +1733,83 @@ static void drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420(struct kunit
 	drm_modeset_acquire_fini(&ctx);
 }
 
+/*
+ * Test that if:
+ * - We have an HDMI connector supporting RGB only
+ * - The display advertises a max TMDS character rate above 340MHz, but
+ *   no SCDC, hence no scrambling
+ * - The chosen mode has a TMDS character rate within that max, but above
+ *   340MHz, in RGB/10bpc
+ * - The chosen mode has a TMDS character rate below 340MHz in RGB/8bpc
+ *
+ * Then we will pick the latter, as the former would need scrambling.
+ */
+static void drm_test_check_max_tmds_rate_bpc_fallback_no_scdc(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_modeset_acquire_ctx ctx;
+	struct drm_connector_state *conn_state;
+	struct drm_display_info *info;
+	struct drm_display_mode *preferred;
+	unsigned long long rate;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	struct drm_crtc *crtc;
+	int ret;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
+				10,
+				&dummy_connector_hdmi_funcs,
+				test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	crtc = priv->crtc;
+	conn = &priv->connector;
+	info = &conn->display_info;
+	KUNIT_ASSERT_TRUE(test, info->is_hdmi);
+	KUNIT_ASSERT_EQ(test, info->max_tmds_clock, 600 * 1000);
+	KUNIT_ASSERT_FALSE(test, info->hdmi.scdc.scrambling.supported);
+
+	preferred = find_preferred_mode(conn);
+	KUNIT_ASSERT_NOT_NULL(test, preferred);
+	KUNIT_ASSERT_EQ(test, preferred->hdisplay, 2560);
+	KUNIT_ASSERT_EQ(test, preferred->vdisplay, 1440);
+
+	rate = drm_hdmi_compute_mode_clock(preferred, 10, DRM_OUTPUT_COLOR_FORMAT_RGB444);
+	KUNIT_ASSERT_GT(test, rate, HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
+	KUNIT_ASSERT_LT(test, rate, info->max_tmds_clock * 1000);
+
+	rate = drm_hdmi_compute_mode_clock(preferred, 8, DRM_OUTPUT_COLOR_FORMAT_RGB444);
+	KUNIT_ASSERT_LT(test, rate, HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
+
+	drm_modeset_acquire_init(&ctx, 0);
+
+retry_conn_enable:
+	ret = drm_kunit_helper_enable_crtc_connector(test, drm,
+						     crtc, conn,
+						     preferred,
+						     &ctx);
+	if (ret == -EDEADLK) {
+		ret = drm_modeset_backoff(&ctx);
+		if (!ret)
+			goto retry_conn_enable;
+	}
+	KUNIT_EXPECT_EQ(test, ret, 0);
+
+	conn_state = conn->state;
+	KUNIT_ASSERT_NOT_NULL(test, conn_state);
+
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.output_bpc, 8);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.output_format, DRM_OUTPUT_COLOR_FORMAT_RGB444);
+	KUNIT_EXPECT_EQ(test, conn_state->hdmi.tmds_char_rate, preferred->clock * 1000);
+	KUNIT_EXPECT_FALSE(test, conn_state->hdmi.scrambler_needed);
+
+	drm_modeset_drop_locks(&ctx);
+	drm_modeset_acquire_fini(&ctx);
+}
+
 /*
  * Test that if a driver supports only RGB, but the chosen mode can be
  * supported by the screen only in YUV420 output format, we end up with
@@ -2464,6 +2541,7 @@ static struct kunit_case drm_atomic_helper_connector_hdmi_check_tests[] = {
 	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_yuv420),
 	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv422),
 	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_ignore_yuv420),
+	KUNIT_CASE(drm_test_check_max_tmds_rate_bpc_fallback_no_scdc),
 	KUNIT_CASE(drm_test_check_driver_unsupported_fallback_yuv420),
 	KUNIT_CASE(drm_test_check_output_bpc_crtc_mode_changed),
 	KUNIT_CASE(drm_test_check_output_bpc_crtc_mode_not_changed),
@@ -2762,6 +2840,46 @@ static void drm_test_check_mode_valid_reject_max_clock(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, preferred->clock, 25200);
 }
 
+/*
+ * Test that drm_hdmi_connector_mode_valid() will reject modes needing a TMDS
+ * character rate above 340MHz if the display doesn't support SCDC, hence
+ * scrambling, even if it advertises a higher max TMDS character rate. Pass
+ * crafted EDID and verify that only modes up to 340MHz are kept.
+ */
+static void drm_test_check_mode_valid_reject_no_scdc(struct kunit *test)
+{
+	struct drm_atomic_helper_connector_hdmi_priv *priv;
+	struct drm_display_mode *mode, *preferred;
+	struct drm_connector *conn;
+	struct drm_device *drm;
+	int max_clock = 0;
+
+	priv = drm_kunit_helper_connector_hdmi_init_with_edid_funcs(test,
+				BIT(DRM_OUTPUT_COLOR_FORMAT_RGB444),
+				8,
+				&dummy_connector_hdmi_funcs,
+				test_edid_hdmi_4k_rgb_dc_max_600mhz_no_scdc);
+	KUNIT_ASSERT_NOT_NULL(test, priv);
+
+	drm = &priv->drm;
+	conn = &priv->connector;
+	KUNIT_ASSERT_EQ(test, conn->display_info.max_tmds_clock, 600 * 1000);
+	KUNIT_ASSERT_FALSE(test, conn->display_info.hdmi.scdc.scrambling.supported);
+
+	preferred = find_preferred_mode(conn);
+	KUNIT_ASSERT_NOT_NULL(test, preferred);
+	KUNIT_EXPECT_EQ(test, preferred->hdisplay, 2560);
+	KUNIT_EXPECT_EQ(test, preferred->vdisplay, 1440);
+	KUNIT_EXPECT_EQ(test, preferred->clock, 296800);
+
+	mutex_lock(&drm->mode_config.mutex);
+	list_for_each_entry(mode, &conn->modes, head)
+		max_clock = max(max_clock, mode->clock);
+	mutex_unlock(&drm->mode_config.mutex);
+
+	KUNIT_EXPECT_LE(test, max_clock * 1000ULL, HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ);
+}
+
 /*
  * Test that drm_hdmi_connector_mode_valid() will accept modes that require a
  * 4:2:0 chroma subsampling, even if said mode would violate maximum clock
@@ -2856,6 +2974,7 @@ static struct kunit_case drm_atomic_helper_connector_hdmi_mode_valid_tests[] = {
 	KUNIT_CASE(drm_test_check_mode_valid_reject),
 	KUNIT_CASE(drm_test_check_mode_valid_reject_rate),
 	KUNIT_CASE(drm_test_check_mode_valid_reject_max_clock),
+	KUNIT_CASE(drm_test_check_mode_valid_reject_no_scdc),
 	KUNIT_CASE(drm_test_check_mode_valid_yuv420_only_max_clock),
 	KUNIT_CASE(drm_test_check_mode_valid_reject_yuv420_only_connector),
 	KUNIT_CASE(drm_test_check_mode_valid_accept_yuv420_also_connector_rgb),

-- 
2.56.1

