Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448819;
	b=gJI73sYyyR+L3oe+rNc+gwhpS79o1NCXgSH4pcG9+S8QGdWK/sDR9r599VPt1qSwYb2o
	 6VT1cxMK2FER1u2Dw1W1jQYMazqiK0MwA5ZSOdXR40b/yT5cWpqbYjmZWNfMfEUpOwl33
	 OT8SyU+xgbHxnlIdE8k2n8//mNKFDX4VOpB57b/lnFmvhIjPAuyXDQRHlReM/GyRZLf+u
	 8rQbruJaZVZSc9bJOjJXpca3Tjr32it2QmXKkIJwG3d1ePocgKnN1uIokeAqxmfLTBtZq
	 RpmzXBzLt0M1KlueI/Obpy6BNlrrYi/4fkpU39g7WIAGoOLPqw+Clu09hX4Js/AtmZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
	b=F/iNFQbY/9chDCF89CZTQgNEq61dth1zBr+oRGXSNQ66Oeozg3T03SvWgokeAyJoht0G
	 cRsPIlbpvXHkYnC3s7Xli7c4/KZ3YYbSXgMaBzVGUPjOLr3Ah5nC1+aBuqwuJSNjOa57p
	 hi20X8WRzJoWeFyRjuTYSZCY8/dHRC65kbqxU/1zwm6Bgmx63PZ/wzZ1wOV7uywF6/epd
	 tdsy/U7xOYcKzNpXF5gV3giHyJztAUoodeXz1OUXcXOe6Lx69KJbct2DYdBJG1M56TCk3
	 hAOSp5m21Nm4MuX1cppPSt55yzsianJFQUgRzzfrYO4Ilmf+tUJ5vxhgB9f4g3oN8sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGMaA8xh;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3769E606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3769E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGMaA8xh
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so1466233f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448817; x=1798053617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
        b=JGMaA8xh84GftluSe8vI0W6GwLp7AOiUbmTJtSrwCAnTi/0JOIGiYrGOSaAqHUrxPG
         y41vhyx1WEbOEV9i3s3W5HuX/SO1okABerbXfPYXsYpuAqgVnqrTE4EuMKlkOXcXgNe3
         1YPaVkXmff98UbY+59VrS/zl+QHBDKuXI5ssTZ9cwKKbYEED5IXNMoo/E3sI3C3XKP/f
         D1Rs7jFMK+5sG1zagpfIJMaaIpnlkwu8MGTiexJf9mkcPMo6RToDraCUC4MhdA1GcDNv
         7eVDDkQUq37phYUsqPIJCmbucwTVyuWQ5hv2sFi2L70t9ppisJb2FEWrUNXYhqpf15im
         Gzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448817; x=1798053617;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
        b=TrrL9aisJTSsRbIihz0j+NVP4qC4Fehm2s6hekQWHNqxXcnwDiQYzrO4R3mux+8z4S
         lC9l5dD7Vwnz4pKlZaLfrynBE++s/oaN0869+AXGFRdB+f6RFusu/ssY0X6Bw7zwvaZP
         Ru/ckBFfLtoYtxss/BA/gEyWJ1D0vyBKbJy3v08RFQCC68Sk5IN6eUYxcil2w91B5+4n
         YFMB83K4O0MizbdDu2yQgBRYe8zKZ/tsyvMORuIm8YR14+ZyqPNzGyWPtkPOle5IxcTO
         aYHU4N5VZTvdw6S6DqhrOoocd3fpsjq80JrRG+kTkAka6xO3WtZ41GV95v2y4A5Sqsme
         3cMg==
X-Forwarded-Encrypted: i=1; AL+hErGhGfVQ7UslPqczcjNUXVzY76w0idvZKVQ6DPGXJfQp30R6dpH4KqKeRVRgzqkZ0o+mx6TQ1ehvIgepFPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTtbFtkFVMgFV5/t+QFyl+KTMKGcQ4GW/Tj8Y2NVatxHTdKwWZ
	nzxKf4K8cGrX+/v84TqoAO8pZ6YTwITb/iulltJSyvs2hGt5KCZxWFdp
X-Gm-Gg: AZFdTZdGgpaWcKdNZSHrYeqdAknTal/EHXcD9BnVTptqfZsj06WMXNXG32V20FuCJGE
	nBgg5GUbPzXHB4R1gGkFY2xEPKCVJbZCCQ1hbGlTgC3EMJ75EPJBlafTBwyHNEf12hCxeI5V7aJ
	lF7CxPVoMvajAd9sUXt6HlLF1Yninl+HlFhSY4MTPZXCWJGCs0mPyEjK1P9NySSSD2aPJv576UD
	hZb+xmrszmp85kMjZy5CMAzx/Y/KL0wuCVknL6DdF0uyY3PO4/CYOGisHoZbkKwgFuN2Q6gzZEe
	tzk/Wr7d2BENFiubOGBcJT/AYyRc2/JDm/SQxJjCNiAIocuCwPchG43aGXYuXb1qi0+l/hIZZ3D
	GfVRR2do9kK6rnPB/lDNHy+/mB7l1BsVbMu+0YDiYpjKZPvVWwCK3ykfRPGuCQfodN7M9t5obzN
	WaHFKO+t6RY8BX0eC50wl15NGTuDiS4W7kP0acbyWcJYFuOd6vC2LKT5/faRnQOkWDE6rzZsm6i
	U4yrkjc/zHlZafoldf2KzvHlq+6fptn5yKy9jVZj+rlUQgE5T8j1RAPQ8WqCsZTGc8Mz0ucEytE
	NaccOfREmj33zONqVcTiRTKHXuSUJ97xu71CfWZ5FNxrsQ==
X-Received: by 2002:a05:600c:4f48:b0:4bd:92b9:7743 with SMTP id 5b1f17b1804b1-4bd92d2a937mr73574795e9.5.1797448817446;
        Wed, 16 Dec 2026 11:20:17 -0800 (PST)
Received: from xes-pc ([94.31.78.122])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm181582895e9.8.2026.12.16.11.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:20:17 -0800 (PST)
From: =?UTF-8?q?Andr=C3=A9=20Wild?= <wild.andre.ae@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Andr=C3=A9=20Wild?= <wild.andre.ae@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/nouveau: zero new dumb buffers
Date: Wed, 16 Dec 2026 20:18:51 +0100
Message-ID: <20261216191851.22355-1-wild.andre.ae@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nouveau does not clear the memory behind a new buffer object, so a dumb
buffer in VRAM starts out with whatever was stored there before.

The fbdev emulation's buffer is such a dumb buffer. Since the switch to
the generic fbdev helpers nothing clears it when it is created, and it
is only written when fbcon or an fbdev user draws. With
CONFIG_FRAMEBUFFER_CONSOLE_DEFERRED_TAKEOVER and a quiet boot that never
happens. Whenever the kernel restores the fbdev mode, for example
between a compositor exiting at logout and the display manager's greeter
starting, all outputs show stale VRAM contents, usually fragments of
earlier frames, until the next client sets a mode.

Dumb buffers created by userspace come from the same function and get
the same uninitialized memory.

Clear dumb buffers when they are created. Before the switch,
nouveau_fbcon_zfill() did this for the fbdev buffer.

Seen on a GP104 (GeForce GTX 1070) with three displays, GNOME on
Wayland, v7.3.9. With this change on v7.3.9 the screens stay black at
logout. On drm-misc-next it is compile-tested only.

The problem was analysed and the change written with an AI coding
assistant (Claude). The submitter reviewed it and tested it on the
hardware above.

Fixes: 4a16dd9d18a0 ("drm/nouveau/kms: switch to drm fbdev helpers")
Cc: stable@vger.kernel.org
Assisted-by: Claude <noreply@anthropic.com>
Signed-off-by: André Wild <wild.andre.ae@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index da07acea6..137aaa706 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -801,6 +801,35 @@ nouveau_display_resume(struct drm_device *dev, bool runtime)
 	drm_client_dev_resume(dev);
 }
 
+/*
+ * Memory behind a new buffer object is not cleared, in VRAM it holds whatever
+ * was there before. A dumb buffer may be scanned out before anything is drawn
+ * into it, as with the fbdev emulation's buffer while fbcon defers its
+ * takeover, and it must not hand another client's old contents to userspace.
+ */
+static int
+nouveau_display_dumb_clear(struct nouveau_bo *nvbo)
+{
+	struct ttm_buffer_object *bo = &nvbo->bo;
+	struct iosys_map map;
+	int ret;
+
+	/* The buffer is not pinned: keep it reserved so that it cannot move. */
+	ret = ttm_bo_reserve(bo, false, false, NULL);
+	if (ret)
+		return ret;
+
+	ret = ttm_bo_vmap(bo, &map);
+	if (!ret) {
+		iosys_map_memset(&map, 0, 0, bo->base.size);
+		ttm_bo_vunmap(bo, &map);
+	}
+
+	ttm_bo_unreserve(bo);
+
+	return ret;
+}
+
 int
 nouveau_display_dumb_create(struct drm_file *file_priv, struct drm_device *dev,
 			    struct drm_mode_create_dumb *args)
@@ -824,6 +853,12 @@ nouveau_display_dumb_create(struct drm_file *file_priv, struct drm_device *dev,
 	if (ret)
 		return ret;
 
+	ret = nouveau_display_dumb_clear(bo);
+	if (ret) {
+		drm_gem_object_put(&bo->bo.base);
+		return ret;
+	}
+
 	ret = drm_gem_handle_create(file_priv, &bo->bo.base, &args->handle);
 	drm_gem_object_put(&bo->bo.base);
 	return ret;

base-commit: 3e35b724b6b352cc8c251014306ed73a968f38f4
-- 
2.56.1

