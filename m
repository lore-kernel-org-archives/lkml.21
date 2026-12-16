Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410802;
	b=q+OzrndRgISC3Y9rXA/ptZy6o9v7MMeQEKstkJ8qoFKE3IHiv3/yNCCUd1ApuNCd+ORq
	 gqZQgF+GaPvUQV5bDVsbKlY2usaPxPGoFnFyiTchCrrMtf5wu+3vfuQF2RTb5k0wUue7h
	 Fvq5KkSTzjMHfuKFk9XjzrkbCsj49HNJ9qyFQtdUn/iIOn2IGSGPOg6W6CQQkuHWc4XxJ
	 8xv3Lu3R3MKSUubWtCZClIp/9zKLwpKKOyRbbpiwddy4HYmZHCQpJEP6F34SLmbw2JWs+
	 TUm6pZRMXwpf3wo8srJUGYU6uNZBKxMwysvz3+nrO9Rv0nGKmtfD70+S+IeM51oqHXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
	b=mxl9Pgq/zUhWpq0YwKvfje+XHoNSEFV/MoEQRFzJtKRl9uTrBSyWqmX2iYgmYDxSVj0v
	 ZL0XDgvuBL5DWYCffWR5gMD66GMYI9alP+xsN0/JLSYUUKbsz9Vc95NjlHpiS1PFeTYeL
	 gD+cSHTYkLEF0DjDZul4Ls9lMzjxfwccFPkG7IGwlizmqAevRrAOfH5hSGNubSqqsB24x
	 Mxm3gd7eJ6+mFlhyHNaBt+KUGLthArpOG51OFSqLU2YwUATw48RkR0jJ17nR3xkZqWk5F
	 mSVuuufdKwmnrMlB8/hO58gQlC6SOnVzZwQXUoUzwcE8foAdNLeo7gg9lInkTaJ6FyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bv7ooR8c;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C2C606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10C2C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bv7ooR8c
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b955c296b6so108052a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797410801; x=1798015601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
        b=bv7ooR8cSv7OHq9ynEyw4iqHGWHNdGhFeviyUZsvQjJ4P7Bogb5XVhHQ5LVZ3okdSG
         9Z2kAJuCUNJRpWxTH/+jUuRw9ex2/SUnzkZ9KnI0cpTmtHmPC6hjc+5DGH+Xkqe5TqPl
         eOTWF24YoYnawkzn/8vjUT7tmxh9pdRdPZ0Jg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410801; x=1798015601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kOykqP9kr9O5ZeL7DKQq3NtqYRCMzfsXak0l0cmzVSA=;
        b=MIk9MsNR6jOXW4FafEF/0yPfGZMNRn5MtkbqijCguY3Gh+dYhM9FyiUvy6urEzQT7F
         TqjLzHyLqgRVrEmf6mej6NiZ0jqg8bq/2KZ8ZQH47qOhzIwrMS/24ZrikFJ9yTu5nHL/
         Nh6Klf5NrNM9MYb0d8Fjom1upcwn1ckdSmJF4SQEOBvLqQkl3dnuHQtTzeXz4d0DkSlr
         yZzfg7eCTBMeTp8yVfGqZwXTUb1/2INSPkdxLgYeHB6rljM9KraWOga3Xw4L0i+cF2Lo
         8nPUGYr1K7XT9afTkRDvqA/E4ka51DqpQkdEhR8BW6Q6GvOZLYjzdxlLwQqIPl3g9x3d
         nPVQ==
X-Forwarded-Encrypted: i=1; AL+hErH2WVvWX43fPAuvvr836n7pBpNITdmnON1j1w4QFT1FwxhWoUD4CVANCh5T13HNIzRhvySJ9XrcB2Z0jN0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzVI7E+4iPTDTV+ivGMvap2cKgX8rTIVdtANpiAbXTZ3wLROGs
	tVlkJKPER3+vrAoKAWzOi4SHBxGjrHuLpsGxL2E2YS/qvBnONGSn4e1/vUE1aMTvSw==
X-Gm-Gg: AZFdTZdJTZaIai7yuYw014lVR8wR3rdp9bxoOcHlunQtL3TIPdiB2KAMng62WojvYnT
	pkqKTPqmYurD1LtUYtdTjh9Ndri+BEu4whKNs9UtQ8swCS6cnDUox+Uxu5pilGDbksIFYPioaXq
	aqBpILpk87fgch4y+h4cT6wZt2T11jiZjCOYjR/aiV0YqwWWDnLJi9DTfrKraZm9KyXzGXXqjG2
	VDp/2s86oCKyJSFJr3YSQTnoUMzTgPUdoTmgd655BDI374bmXrqeNBNRzRkrvfBX2Klh0FhnEeZ
	UNvtR0MMD+mL2JDHok72aefHRZ4+DB0MxTPsxzTZ9vrW2di7IcmsWX9UhcOzOzl7pq3Ss5NHLNE
	Ww2SnPBSYPtgo/lq+ZiOWY0dIIgXTfzBTNvAFaKkWfiNNWOFBLTZE6zkSjEmIjCMHDm4nPF6N93
	SrSms1BAT/QTb6aVyIUsu6IhqQe0O6UyZt3AH8cIO+0IctCgr22s4C+1Kvf+JAVcDVnkkwXLvsV
	jYwkGFMfr8rabvKsUvjYA51NnTQ8ixvbJB0TsvwKK2NmEGUyr5r3LK8AZMfrE3LvYYGcZBRnDpV
	8kMZQrZx2J/js6W4kv4mBna48cDyeLM6f5NjFsTr4dLwDcGBzP5FKZ3OhuV9Yj9eH1p7Sa/+0GH
	raApPiQ==
X-Received: by 2002:a17:90b:2704:b0:3ad:aa1a:312e with SMTP id 98e67ed59e1d1-3b945e67672mr1963705a91.3.1797410801335;
        Wed, 16 Dec 2026 00:46:41 -0800 (PST)
Received: from localhost ([2a00:79e0:203d:7:c7f7:bb47:1ee2:f28c])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b94580ca11sm2192807a91.0.2026.12.16.00.46.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:46:40 -0800 (PST)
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
Subject: [PATCH v2 3/3] drm/exynos: mixer: Validate VP framebuffer height in interlaced mode
Date: Wed, 16 Dec 2026 16:46:20 +0800
Message-ID: <20261216084621.861491-4-wenst@chromium.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216084621.861491-1-wenst@chromium.org>
References: <20261216084621.861491-1-wenst@chromium.org>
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

In interlaced mode, vp_video_buffer() enables VP_MODE_LINE_SKIP (a
stride of two scanlines per field row) and programs VP_BOT_Y_PTR and
VP_BOT_C_PTR one pitch past the top-field addresses (luma_addr[0] +
fb->pitches[0] and chroma_addr[0] + fb->pitches[1]) for linear NV12/NV21
framebuffers.

However, nothing validates that the framebuffer height is a non-zero
multiple of 2 * fb->format->vsub (4 lines for 4:2:0 formats NV12/NV21).
When fb->height <= 2, the chroma plane has only one scanline so
VP_BOT_C_PTR points past the chroma buffer (and fb->height < 4 leaves
VP_IMG_SIZE_C with fb->height / 2 < 2). Similarly, when fb->height is
4k + 2 (such as 6 or 10), the chroma plane has an odd number of lines
(2k + 1, rows 0..2k), and with VP_BOT_C_PTR at row 1 and line-skip
stride 2 the bottom field reads chroma row 2k + 1 past the end of the
chroma buffer, causing out-of-bounds DMA reads or SysMMU page faults.

Add mixer_atomic_check() to reject interlaced modes when the VP plane is
enabled with a framebuffer whose height is smaller than, or not a
multiple of, 2 * fb->format->vsub. Requiring an even number of scanlines
per plane ensures both fields read an equal number of lines and stay
within the validated GEM buffer bounds.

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
 drivers/gpu/drm/exynos/exynos_mixer.c | 42 +++++++++++++++++++++++++++
 1 file changed, 42 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_mixer.c b/drivers/gpu/drm/exynos/exynos_mixer.c
index 840d6911043c..4086bf0bec0d 100644
--- a/drivers/gpu/drm/exynos/exynos_mixer.c
+++ b/drivers/gpu/drm/exynos/exynos_mixer.c
@@ -24,6 +24,7 @@
 #include <linux/spinlock.h>
 #include <linux/wait.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_blend.h>
 #include <drm/drm_edid.h>
 #include <drm/drm_fourcc.h>
@@ -946,6 +947,46 @@ static void mixer_disable_vblank(struct exynos_drm_crtc *crtc)
 	mixer_reg_writemask(mixer_ctx, MXR_INT_EN, 0, MXR_INT_EN_VSYNC);
 }
 
+static int mixer_atomic_check(struct exynos_drm_crtc *crtc,
+			      struct drm_crtc_state *state)
+{
+	struct mixer_context *ctx = crtc->ctx;
+	struct drm_plane *vp_plane;
+	struct drm_plane_state *plane_state;
+	struct drm_framebuffer *fb;
+	unsigned int v_align;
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
+	v_align = 2 * fb->format->vsub;
+
+	/*
+	 * Interlaced VP scanout sets VP_MODE_LINE_SKIP and programs
+	 * VP_BOT_Y_PTR and VP_BOT_C_PTR one pitch past the top field.
+	 * Require the framebuffer height to be a non-zero multiple of
+	 * 2 * vsub so both fields read an equal number of scanlines and
+	 * never read past the luma or chroma buffers.
+	 */
+	if (fb->height < v_align || fb->height % v_align) {
+		DRM_DEV_DEBUG_KMS(ctx->dev,
+				  "fb height %u not aligned to %u for interlaced VP\n",
+				  fb->height, v_align);
+		return -EINVAL;
+	}
+
+	return 0;
+}
+
 static void mixer_atomic_begin(struct exynos_drm_crtc *crtc)
 {
 	struct mixer_context *ctx = crtc->ctx;
@@ -1128,6 +1169,7 @@ static const struct exynos_drm_crtc_ops mixer_crtc_ops = {
 	.atomic_disable		= mixer_atomic_disable,
 	.enable_vblank		= mixer_enable_vblank,
 	.disable_vblank		= mixer_disable_vblank,
+	.atomic_check		= mixer_atomic_check,
 	.atomic_begin		= mixer_atomic_begin,
 	.update_plane		= mixer_update_plane,
 	.disable_plane		= mixer_disable_plane,
-- 
2.56.1.987.g2ec0ab4260-goog

