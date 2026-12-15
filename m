Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319477;
	b=zkWy86JwoBvavw1kIL52P88gEl7Vv3o5/JCY6/4Wn+DWbCj+oipOVU4CwF+2E0v4YKm+
	 kH9JRfVwkWb2f6RgU3Kc3IzxQAG1V3u6GJhlYn+0+M75L1qQOIdmcrlHssra319G9BZAc
	 OqsbK74SPQ8O3hUKRvb3PwiK9JqFRZ6p7dZxhllBufrFuOW+fi1APLnIRvYWlEPKIjDBT
	 gZDRcfs1On3wLEbcAkRbyGdgubCBLrGlepb3VhertDnNLRXVsZAY315a6kBUwMZdSEZfm
	 yLQhvArPggOABqaD1o/4EcNZegeS4jNouLhv1fjBOdOhmb+zAeOuv2onTczzicbSWUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
	b=kcigkwz41QpKwvOa/b8ohgwVtcDrfv3SzL4gGmDkXc8Prz9qO1vVVoHNNO0hXDG+Cxlv
	 n2jrv4Xy4+0CtXo4KFWGNjrhO3KrOmYMCu9bvOV+gHxoq5K/Kzr/jFrM5l94mPsD7hFfi
	 irv79y5mdtSRkV0nyfDCe+/Lvh7KE/hLDsTFnJ8UhAdW2/zuEVGUpg10vgJYEqa8B9xhL
	 nzhqYcyPJeUL9zQ45kI6hNpEqfvtWDqXkb3kR41J9JoP9pdbJnnOQjd7zoupmDHaak9UL
	 kydApbCCbr1IUrvOlSIzkzc3hUJv8mvQYj2S02svBesrri3SgKj2O3qT0XYBXgY5s5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="BdcmKF/D";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF17606A33C
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFF17606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=BdcmKF/D
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b9070d53a7so196113a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797319476; x=1797924276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
        b=BdcmKF/DLWnJd1mZPWTZ54n61uXrZx/6/VB7FQMyp8f5QR3cn3A3jpvcaDEkiznpWv
         jFp3GYewD1C2UkRmD0VaFn1nwImeDqX8fgpUVj7zZy4EisGW3Q8O2JRxOfM06/yo+5zo
         wwJzK7clCYhBdOjNkhzQcOj+DKFOM7EEzYoxo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319476; x=1797924276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jToaG1UTebNkaUPbmGqX94EYWB2Wo2xGgU6T5YfijmQ=;
        b=ksCpASA+QglY83oeKXoVmGTRTztnPANQDHlYeXa68abBMXxVz97Zzi3cooM/9m/THY
         4tnE8FyrVyPLGEf9GQuKeX/xbCgWk8YSF1J9fcuewg91pi5j+IFqUCwuDog6SFixeH6p
         DMUxIRiZXPhwNIxc3bl3xnlwO+sugaQe2LXvo6ZYAVlCt5l9M+vP0z/7/Fi1fBcswZTt
         GW3gJV0ykJgQCZ7EJ+kVD6sD7JhT6bEiz7PQ1Rw0YlwzqsgqSMoQJ7m4Q7QX+6+Drn0o
         Orxe7TYEbi4/m1jKKgjPsoKh7ArGN0+S36x+Ak1AooB6UxljNP7Ypt7GCopbjtF24HlD
         TyTQ==
X-Forwarded-Encrypted: i=1; AL+hErHi31C3Dt/l+9bjzXZtQqUVkrzZPlr4kZRgBY15gdrPuyWKFntZj4l6I6pn2XY8KD0XPFMqt8NyJQqnBk8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx0yF/fzMeYV/B+cunxtpiIYR3XlmMOyhpaQaOaUElsrQJPtjM
	cEbJcz5G++WqR4sdFSvfuwJUStwzH905Uo1ThJh1Kp2+pq31o+rW7eVUJ6Y52iiRJw==
X-Gm-Gg: AZFdTZe8KEXQX5DtfBvomFeFRh/Yw4/eedrMA+YbJFJdVU34ba1cOOQNM4snsUmbTKp
	TB6Rh2kJzElQUDxCHSYx3oN9sKgclhiyJsgNxWF3ZNLyxOq2KoZ1sOtY7aGbX04fwDnCQkXHVCh
	03pcZv/+TnXn3tgiB7YMr0yoP5eeHa2dh9AtYbUDJZGVp17DesUITnlAAeBVs5Z2jIfv2yWt2w5
	rgfsN0nVQgHwXO5ha3g/uqOQ+6x79NkndsMsChrwuL+d/3ocMX/fv7ozl7AlAW9o8E13XP/N3TQ
	17tzernwClpKHJib7/ce8Bhlft3+GM0kVC1ikj/Uqu+gFdhdEzT5dJDK0HU8mARepNQ6QB031n0
	tnxo5zOhyNdpmkTRpv1fCSBQzPQVrN5EBTKlyXptGOCgkGgWAr0HpRVBOisIj8ijVxRRQfxBfRK
	9gygyBgyo5eiaO9cQ+6uFQ63bYbN5qI7W3e5lG9qIWV8EhhCPQeDGSZNMnNlXfJDlJ6kS+0H+P6
	jqlEA0hZP1ANHHNa4r4Bzv52VkOXBQbeA0dfpIMO00tTi5OOOd1EDpfBW2dmdq/SQ/dH6imYsaw
	7JBpqAjFo7deOtbpII4gRONJ22Xp6ZCs5aT2BmGZDOtNuM7M+dtU8WqqpStFfQDxaINoqRSnxJb
	vkVFO5A==
X-Received: by 2002:a17:90b:314c:b0:3b7:dc53:d76c with SMTP id 98e67ed59e1d1-3b8e9fee66dmr7058522a91.30.1797319476029;
        Mon, 14 Dec 2026 23:24:36 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:29a6:a57d:f4d4:52ff])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b934b95e13sm2057261a91.5.2026.12.14.23.24.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:24:35 -0800 (PST)
From: Chen-Yu Tsai <wenst@chromium.org>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>
Cc: Chen-Yu Tsai <wenst@chromium.org>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] drm/exynos: mixer: Validate VP framebuffer height in interlaced mode
Date: Tue, 15 Dec 2026 15:24:14 +0800
Message-ID: <20261215072415.2975393-4-wenst@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261215072415.2975393-1-wenst@chromium.org>
References: <20261215072415.2975393-1-wenst@chromium.org>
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

In interlaced mode, vp_video_buffer() programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing checks that the framebuffer contains at least two
complete scanlines in both the luma and chroma planes (fb->height >=
2 * vsub, i.e. 4 lines for 4:2:0 formats). A linear NV12/NV21
framebuffer with height <= 2 has only one chroma scanline, so
VP_BOT_C_PTR points past the chroma buffer and causes out-of-bounds DMA
reads or SysMMU page faults (and height < 4 leaves VP_IMG_SIZE_C with
fb->height / 2 < 2). When using drm_gem_fb_create(), a 1-line plane also
drops pitches[i] from the (height - 1) * pitches[i] + min_pitch +
offsets[i] GEM size check, leaving fb->pitches[i] bounded only by
UINT_MAX - offsets[i] and widening the out-of-bounds read to an
arbitrary 32-bit offset.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than
2 * fb->format->vsub. Requiring at least two scanlines per plane keeps
both top- and bottom-field pointers within the validated GEM buffer
bounds.

This fix and commit message were drafted with an AI coding assistant
(Antigravity / Gemini 4 Neon) in response to the Sashiko AI review
report. Compile-tested for arm64 with LLVM=1 W=1; not runtime-tested on
Exynos hardware.

Fixes: d84083268bd7 ("drm/exynos: added hdmi display support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-258431@kernel.org/
Cc: stable@vger.kernel.org
Signed-off-by: Chen-Yu Tsai <wenst@chromium.org>
---
 drivers/gpu/drm/exynos/exynos_mixer.c | 38 +++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..c10463389d90 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,42 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+
+	if (!test_bit(MXR_BIT_VP_ENABLED, &ctx->flags))
+		return 0;
+
+	if (!(state->adjusted_mode.flags & DRM_MODE_FLAG_INTERLACE))
+		return 0;
+
+	vp_plane = &ctx->planes[VP_DEFAULT_WIN].base;
+	plane_state = drm_atomic_get_new_plane_state(state->state, vp_plane);
+	if (!plane_state || !plane_state->fb)
+		return 0;
+
+	fb = plane_state->fb;
+
+	/*
+	 * Interlaced VP scanout programs VP_BOT_Y_PTR and VP_BOT_C_PTR one
+	 * pitch past the top field. Ensure both luma and chroma planes have
+	 * at least two scanlines so the bottom-field pointers stay in bounds.
+	 */
+	if (fb->height < 2 * fb->format->vsub) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u too small for interlaced VP\n",
+				  fb->height);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1165,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog

