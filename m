Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581228;
	b=4kB/QI0yHgIPo+veBw4XviGoDL+bJBH8pTkNpb4uOlTEWfXnE/wKy1DDxPH/ZjdQXxkC
	 OrjxXRFITJfHtLl5Fl6bbmAtjdLM+8trWQF5wENaDKJhkxQNLoto4YAAJtQZesqUGv3Pe
	 Z16Rt3xAfIKlJAgkyQiJUXPV6zYMXgbgFnjfZwBH92UZ0znXr0mQrMEMEA8OiAZ/r2Zaw
	 TW8yk71X3ZQz56j41vKYrjQlrv94uS05NFVLkd6UdoZ9oEBYfiDQSESCJ+WXeHg4BRTjc
	 XTUlI8EG73S4NLDLxcbNXjDxPOhQU/NBeUAkEoDD44a/1ahauKwS3ndoTR4e46dQBbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
	b=G8HO/VJvNQUAcrAU0vhfGlAHE5Hc8fTZqGcdIE3sL1I+JRDMuFDj7hUAbcjUbxPBvobK
	 RqzLvVFowHafNWCa4tHqY06xoAvByPRMR4HD0hQE8UakfSgKHZiH5eQ38EQHlSzGY/yam
	 nLtjXh/iI7x6GtoVLivEe6axeUIT4n8q6g5bJEcBetlDJqaCjCP0rX5I585DEK+lGhm5f
	 OipJ9jVUiQPoMfAI0EALR+ERr7kC2iydLPvAlOZ6biiEQJ7c+tjA4sYxq4OounIpMtcMH
	 8OPhmnfa57IVaSXYjxkBuqzFpBOnUCfvZtSqFUBp2HqCp9p4E6zia4AIAijclBNbDDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLPcG0aP;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE9E606A686
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 21:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EE9E606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLPcG0aP
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so7887259c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581227; x=1799186027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
        b=RLPcG0aP8SudHpmlMj8xEC55zzmxAYWw6VJRqPLddC4Jrd0ZhI/PIcqpHb4Zytgtxa
         gUth1KgzBfpeIHpW+KNxkheng9xLTo9aOKwqU/BnqTqRU8vOCWr+kiL6Hk3wWJeIo19J
         0wVSL6TM79i8lNXaYzEiXTkNmmDLVnR4mLzJ89k41UBz2qIiXlqEpoJKahlXWHupP4TH
         zY7I6HH9yI75qEYTWFm1ryeCLykv2JQR4IHC06snTu3uZgMNAghk9W3r4aaoD6WvRsfz
         1k/9EVfVF6+3SGiqZbvJkngOWrsNmIDW1ErOCK/IO3jxqfML1s3XGp9hASI5GxdP/sOz
         A58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581227; x=1799186027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
        b=x+3o96bnp+EzhwtUD/VGbrJnbc/FALM59fy2mixjyv7Bx+qKLP+hMtAoC7bF72mFAe
         wt8fUrfb7q9Zi87NzNqUA0NFT/O8CttuBS15dvOnErCtAs3nqs5QcNKJio0JJWXi/7A3
         zuhpbrDEv7jShfPar9oyQTSX0pLhv6FJUsnMa6EAOXOnsQuzrZMhVPix9XIGejIXH7zI
         2q5si9GL3+SGPEiC41/qKOYfyoi21h9hxvcNl4Au3D1ttuEkKukmmV1LQbBcC/2liv0M
         VOb23HAE1K7g6lW1AmGnBjqNyXlC+P/WSd4Ak0h23+yRdKHOi27JmN2OqO3Od2onCeqX
         7Knw==
X-Forwarded-Encrypted: i=1; AL+hErFtYQPu/0pNYFQ/fcH/HzY4jGakKdMhpHzdBA99qFCTySGuYN3ldaiziU8J7lEGoDoV53iKTmpiJ5xVLKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBs9dJ/0xD4yultjwb3CYzinP+DHL17y1j1giAkuC4DDjQswSk
	kmygE3xYI/qSU6BZP6gU65e6tTZQnnp3eeuroCyYvYYrZlQeOklpJWqv
X-Gm-Gg: AZFdTZdLS+rK742W9tLjznVJjy49Lp5itky8m51nULZPP59jR4kf2tIVIOCx8q89uZ3
	wMAMKCBt3pnebOBlxFfo+YP24oFCxRe1JAD1sGMrstNb2QsJ2eqMU9K4ay+udl5nKAfW1JtOhn+
	eVIe1wuGCgTtwfol4+e9/Wx1HqMaj44+oOP/V3QzYoscZozeoBrfOMSR68kAMOrsBY1gHBHPfkg
	Lz2qwi4hjcvON7KaALahf6Hwf5xd1IjWy3DKHoYg03K+JouK0xU7K3KsE+QPMK2FqZZrEAkh3hs
	6ybZFnvE/1uzV9c8ZNI1lwCqvsqHlApCGbQfKfVZi1L/ZPG5i9zQOk/CO2ycIn4KMMB6VlkMP0x
	hwhOjid2NBODvq46A/dJo3qrOo9l9PUuJ5Sfb0Xo8IkCSoP9KzSPWerhR/XL7punJCTYuJUYSID
	cVB6iax0e0Pl/BLU+hBXO4Td8reXCf9p8UKwnplpOpb6f7wX9K5W5ySn50Dv3/myqfaF73xX8pa
	1MTjCiGp87JJ+8T/5HS/5EoOC6aFhRs9IRMG+QA9oRVlcB5sZ20DGRLvRI6msOcibilyIM57Ydp
	CP1jZRZOR1/p89tIPwHfmwFBHUJrc2efAnTbFLtctAoLzWuUsTJTII0oFQ19/TXhzhrkQ+632TA
	YTLMPEYuSU1YV
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr34519969eec.6.1798581226405;
        Tue, 29 Dec 2026 13:53:46 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:53:46 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v8 3/4] drm: release the suspended state when the device is unregistered
Date: Wed, 30 Dec 2026 03:23:18 +0530
Message-ID: <20261229215320.3412961-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229215320.3412961-1-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. A device which fails to
resume, or which is removed while suspended, does not get that far, so the
reference stays and the drm_device is never released. virtio-gpu does this
when it cannot set up its virtqueues again.

Drop the state in drm_modeset_unregister_all(). Both drm_dev_unregister()
and drm_dev_unplug() get there, so this also covers drivers which do not
call drm_atomic_helper_shutdown() when they are removed.

Not every caller of drm_mode_config_helper_resume() is serialized against
unregistration, so take the pointer with xchg() on both sides. A suspend
which runs after the unregistration still leaves a state behind, as it
does today.

Fixes: 4e076c73e4f6 ("drm/atomic: Fix potential use-after-free in nonblocking commits")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_mode_config.c    | 10 ++++++++++
 drivers/gpu/drm/drm_modeset_helper.c | 11 ++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c69..ec786ff6a9b 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -72,10 +72,20 @@ int drm_modeset_register_all(struct drm_device *dev)
 
 void drm_modeset_unregister_all(struct drm_device *dev)
 {
+	struct drm_atomic_commit *state;
+
 	drm_connector_unregister_all(dev);
 	drm_encoder_unregister_all(dev);
 	drm_crtc_unregister_all(dev);
 	drm_plane_unregister_all(dev);
+
+	/*
+	 * A device which goes away while suspended is not resumed, and the
+	 * saved state holds a reference on it.
+	 */
+	state = xchg(&dev->mode_config.suspend_state, NULL);
+	if (state)
+		drm_atomic_commit_put(state);
 }
 
 /**
diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_modeset_helper.c
index cca623eb23e..bf28cad7ea0 100644
--- a/drivers/gpu/drm/drm_modeset_helper.c
+++ b/drivers/gpu/drm/drm_modeset_helper.c
@@ -24,6 +24,7 @@
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_client_event.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_modeset_helper.h>
@@ -238,18 +239,22 @@ EXPORT_SYMBOL(drm_mode_config_helper_suspend);
  */
 int drm_mode_config_helper_resume(struct drm_device *dev)
 {
+	struct drm_atomic_commit *state;
 	int ret;
 
 	if (!dev)
 		return 0;
 
-	if (WARN_ON(!dev->mode_config.suspend_state))
+	/* drm_modeset_unregister_all() takes it too, when the device goes. */
+	state = xchg(&dev->mode_config.suspend_state, NULL);
+	if (!state) {
+		WARN_ON(!drm_dev_is_unplugged(dev));
 		return -EINVAL;
+	}
 
-	ret = drm_atomic_helper_resume(dev, dev->mode_config.suspend_state);
+	ret = drm_atomic_helper_resume(dev, state);
 	if (ret)
 		DRM_ERROR("Failed to resume (%d)\n", ret);
-	dev->mode_config.suspend_state = NULL;
 
 	drm_client_dev_resume(dev);
 
-- 
2.56.1

