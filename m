Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951496;
	b=P47H62ophJKJiVdSqGjWaJmvFl1VGIzTfOaHKJju3y/mxh+Yb+l1/m0ZIrZs+3zwyeSk
	 AR9f9il9LtWRonS/4AECPp9go3wAgXkHf0vBtjhrirysqkK7Bun070lcG+BVeGn593RUV
	 Bo2KDI4E65QrbqI9ISMS71ECLLeXFTDnL1TUtqwo+vtqCiVb/UVpyi1i/3okMcg3/RPpX
	 Cpcc+sA8t0DrTmQCW7Fz+e8WzIMjPwmQ5OafCdrTBeQt8KtbqyEpxNyG3nt0HnYtNkqaQ
	 463ZpBqlvI4uCEAaOX/Ndg/EoaAflypki08h39jxU3+rTjzb8nR9WkCa5qvQ2hDRA1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MOi6xWCQKttnu6OCcsm8ERxWm7nyDTyFZjZ6i71zaKE=;
	b=qkrc1HXSpYlxNgozIOO4X/oICG0FKplh1nBqIb20B4Cjum6+ejMrXeys0O6/drkhEpj5
	 2MoI17k3dyh+CPnkVyAOqklCGE7dntIGkKLetrWDZnd0si3EWdNPuKtlf5FmL+8BU2pzs
	 UzaArdUn3bRAFtsk5lHo6FvrEMAXfeoJZlaKzXQmOstkCCjmFYA1GsdWiz9TSpuTxCjrm
	 XE1P0OZxgdQPvjflYWtr9mLGZAM+4tB6lvIUaBoBts4iOaOFNS3Hsl4w+K9Bk6zFsPKWD
	 W6qJ1h+bvVIGmD9YIdtRGe5REew8/VMxTgLlctP6PVqA9zLFJ6Yt/NKs9rYkoDQfdpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzHcgdlR;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269C9606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:58:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 269C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzHcgdlR
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91c847584b8so8284036d6.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797951495; x=1798556295; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOi6xWCQKttnu6OCcsm8ERxWm7nyDTyFZjZ6i71zaKE=;
        b=EzHcgdlRwGmtrsYTs/bDfVfruU68YNTN/zkDY9J+GLLalJQYNPopsyfnew4OL6Mv9K
         +vMbrRKanVlsIKebpWflY9XMc5FphXZNTJzNttI0FlC4qLDns/0Zef+voOXseHwd9wQS
         JRCSzO18MWCWh4SsG1DuE2nZVDAfbxlVq/WjPQXm6eE/el7gN+6P6M8UZRpBBHc2+BBK
         EuD23/QZnhlmnDFW2ny+1qm3tESQTklPHQwOIWGkQsW8r9rIa/bdSbyUAGt9neM9120v
         qibGZ4rAyoF8UEKB2XjzBdp7ZZjmNqe9xmWzmslk5SD+ZyYgxR5dSly7qNtUSE1qib/j
         5dog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951495; x=1798556295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOi6xWCQKttnu6OCcsm8ERxWm7nyDTyFZjZ6i71zaKE=;
        b=me4gKFm9cr5net7FqTRKzVtAvwQyzotmk1l2TOLKtMik7eattm+kXvio6P72hF2giJ
         4+FNXLCG6NLB1pxX4GqYxr3iLOWQ3KvOB//UFvtEYAN09oYli+6TsWKDePAV8OtU8OUD
         XMK7ji2WKzQowrPRKai+krUbvcX/12syx1aX1GrScCqJyW1geHkF0E2yBB+ISeJwj8E6
         bXkB9duMrQekQ5bCM6flPlp7H4fjtrLT3xIGRQT/9uNlN8JN49Rx1dCDM3SLUIdomy3i
         ftc1irOXVKx/GPMg5emBrV7DwjgJDyasigZpDrR8dkxXmvc4d56KEh8l58MUc1xgfG8V
         N7zQ==
X-Forwarded-Encrypted: i=1; AL+hErEkEAXiCh8s5gpKgbaPP8O+TYn0MwSoMFIgx3MxC5I2IJpVZCmx3DK3DWYlo5t27h8OzdnKslM23/Yb+1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIv42RNvR0XFjXKAP3FLSgK1MbcE5eCs6bapPQ0Z66ZPRsvErQ
	0x1u6S1N9vMaf28Qovbah4oOsvpUJWPCJdjON/HqtrjMunl8BxfV8t9g
X-Gm-Gg: AZFdTZeLV1upJ3C/dmS8ExJQ4QcKA91RohmvhWnTMs20E40osCuouhy2aVSh6tZuZlL
	sAVug0/ZSuk1CGm1DMTQkZrND3Nwz+FT5ss0BPuo2jivWWom2VmKTCQOSgWZWKJjzjBloYHP5Ej
	gEAXT/d8lNqfb3DoOn1DxBBedoRVIMg1/Ho1FGNJzzZZtWu8OyJeeKgQjPd69kXona/bG6tI/9U
	NxWYf/ebNPtjWuw5di04+1gYy/PrrJaMAZZHndT8wqPcfuSvxvnhn19OBJGeck/XKgRliXHGpw2
	XniWoukEwTefwM1j/pzIM6FFmXb/dzegVf4pZdjYGCCT/wjLUBYeWkUa0ayHTDrBUngQYhGPy6j
	bvaglyIMxzgXJlwCRW9nvEW0IbV+oYoI73Oq85rJee0zdICuJC9Pu0fwpZqRwTnUjBfcJmQcuht
	gDsDSVoLKChk1xn8Ty+LiZ96n93IiQk2vOPu/7R/IhH1EGDzzyGFA/HPAqsDDVaNq/i4CDqPuCt
	Suekp+ow0cgx9NtYCXTkb/xku+rFwH0JG0XYFTFm2zhDOIlSaXlf0mbsWF9oKTWXR+tIdHN49Th
	Ziw79//cKF9wSUDGkl1UIj4qJgabMRhAu2nN1pAb/G2ta+LPHNBXL/zU4v32tTQqDmGYyyGMwjK
	jbUOyzRYJXZICLD4jd24kVc+BiInb
X-Received: by 2002:a05:6214:301e:b0:924:925d:90cb with SMTP id 6a1803df08f44-9249fdc7f11mr39352066d6.13.1797951495020;
        Tue, 22 Dec 2026 06:58:15 -0800 (PST)
Received: from holowork.tail3176d.ts.net ([71.104.86.121])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef4244asm83032346d6.41.2026.12.22.06.58.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:58:14 -0800 (PST)
From: Fabio Piparo <holofermes@gmail.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Amit Barzilai <amit.barzilai22@gmail.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Fabio Piparo <holofermes@gmail.com>
Subject: [PATCH v2 1/2] drm/ssd130x: Move init and set_contrast callbacks to ssd130x_deviceinfo
Date: Tue, 22 Dec 2026 09:54:59 -0500
Message-ID: <20261222145500.513462-2-holofermes@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222145500.513462-1-holofermes@gmail.com>
References: <20261222145500.513462-1-holofermes@gmail.com>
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

Add .init and .set_contrast function pointers to struct ssd130x_deviceinfo
and wire every existing variant to its init and contrast helpers.

This removes the per-family encoder enable and backlight update wrappers
and allows controllers in the same family to provide their own init
sequence and contrast command.

Signed-off-by: Fabio Piparo <holofermes@gmail.com>
---
 drivers/gpu/drm/solomon/ssd130x.c | 325 ++++++++++--------------------
 drivers/gpu/drm/solomon/ssd130x.h |   5 +
 2 files changed, 115 insertions(+), 215 deletions(-)

diff --git a/drivers/gpu/drm/solomon/ssd130x.c b/drivers/gpu/drm/solomon/ssd130x.c
index a6dbefb37b2..c430146f05c 100644
--- a/drivers/gpu/drm/solomon/ssd130x.c
+++ b/drivers/gpu/drm/solomon/ssd130x.c
@@ -184,82 +184,6 @@
 
 #define MAX_CONTRAST 255
 
-const struct ssd130x_deviceinfo ssd130x_variants[] = {
-	[SH1106_ID] = {
-		.default_vcomh = 0x40,
-		.default_dclk_div = 1,
-		.default_dclk_frq = 5,
-		.default_width = 132,
-		.default_height = 64,
-		.page_mode_only = 1,
-		.family_id = SSD130X_FAMILY,
-	},
-	[SSD1305_ID] = {
-		.default_vcomh = 0x34,
-		.default_dclk_div = 1,
-		.default_dclk_frq = 7,
-		.default_width = 132,
-		.default_height = 64,
-		.family_id = SSD130X_FAMILY,
-	},
-	[SSD1306_ID] = {
-		.default_vcomh = 0x20,
-		.default_dclk_div = 1,
-		.default_dclk_frq = 8,
-		.need_chargepump = 1,
-		.default_width = 128,
-		.default_height = 64,
-		.family_id = SSD130X_FAMILY,
-	},
-	[SSD1307_ID] = {
-		.default_vcomh = 0x20,
-		.default_dclk_div = 2,
-		.default_dclk_frq = 12,
-		.need_pwm = 1,
-		.default_width = 128,
-		.default_height = 39,
-		.family_id = SSD130X_FAMILY,
-	},
-	[SSD1309_ID] = {
-		.default_vcomh = 0x34,
-		.default_dclk_div = 1,
-		.default_dclk_frq = 10,
-		.default_width = 128,
-		.default_height = 64,
-		.family_id = SSD130X_FAMILY,
-	},
-	/* ssd132x family */
-	[SSD1322_ID] = {
-		.default_width = 480,
-		.default_height = 128,
-		.family_id = SSD132X_FAMILY,
-	},
-	[SSD1325_ID] = {
-		.default_width = 128,
-		.default_height = 80,
-		.family_id = SSD132X_FAMILY,
-	},
-	[SSD1327_ID] = {
-		.default_width = 128,
-		.default_height = 128,
-		.family_id = SSD132X_FAMILY,
-	},
-	/* ssd133x family */
-	[SSD1331_ID] = {
-		.default_width = 96,
-		.default_height = 64,
-		.family_id = SSD133X_FAMILY,
-	},
-	/* ssd135x family */
-	[SSD1351_ID] = {
-		.default_width = 128,
-		.default_height = 128,
-		.family_id = SSD135X_FAMILY,
-		.cmd_params_are_data = true,
-	},
-};
-EXPORT_SYMBOL_NS_GPL(ssd130x_variants, "DRM_SSD130X");
-
 struct ssd130x_crtc_state {
 	struct drm_crtc_state base;
 	/* Buffer to store pixels in HW format and written to the panel */
@@ -655,6 +579,11 @@ static int ssd132x_init(struct ssd130x_device *ssd130x)
 	return ssd130x_run_cmd_seq(ssd130x, cmds);
 }
 
+static int ssd130x_set_contrast(struct ssd130x_device *ssd130x, u32 brightness)
+{
+	return ssd130x_write_cmd(ssd130x, 2, SSD13XX_CONTRAST, brightness);
+}
+
 /* Scale a channel's white-balance calibration contrast by the requested brightness */
 static u8 ssd130x_scale_contrast(u8 calibration, u32 brightness)
 {
@@ -774,6 +703,102 @@ static int ssd135x_init(struct ssd130x_device *ssd130x)
 	return ssd135x_set_contrast(ssd130x, ssd130x->contrast);
 }
 
+const struct ssd130x_deviceinfo ssd130x_variants[] = {
+	[SH1106_ID] = {
+		.default_vcomh = 0x40,
+		.default_dclk_div = 1,
+		.default_dclk_frq = 5,
+		.default_width = 132,
+		.default_height = 64,
+		.page_mode_only = 1,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1305_ID] = {
+		.default_vcomh = 0x34,
+		.default_dclk_div = 1,
+		.default_dclk_frq = 7,
+		.default_width = 132,
+		.default_height = 64,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1306_ID] = {
+		.default_vcomh = 0x20,
+		.default_dclk_div = 1,
+		.default_dclk_frq = 8,
+		.need_chargepump = 1,
+		.default_width = 128,
+		.default_height = 64,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1307_ID] = {
+		.default_vcomh = 0x20,
+		.default_dclk_div = 2,
+		.default_dclk_frq = 12,
+		.need_pwm = 1,
+		.default_width = 128,
+		.default_height = 39,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1309_ID] = {
+		.default_vcomh = 0x34,
+		.default_dclk_div = 1,
+		.default_dclk_frq = 10,
+		.default_width = 128,
+		.default_height = 64,
+		.family_id = SSD130X_FAMILY,
+		.init = ssd130x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	/* ssd132x family */
+	[SSD1322_ID] = {
+		.default_width = 480,
+		.default_height = 128,
+		.family_id = SSD132X_FAMILY,
+		.init = ssd132x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1325_ID] = {
+		.default_width = 128,
+		.default_height = 80,
+		.family_id = SSD132X_FAMILY,
+		.init = ssd132x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	[SSD1327_ID] = {
+		.default_width = 128,
+		.default_height = 128,
+		.family_id = SSD132X_FAMILY,
+		.init = ssd132x_init,
+		.set_contrast = ssd130x_set_contrast,
+	},
+	/* ssd133x family */
+	[SSD1331_ID] = {
+		.default_width = 96,
+		.default_height = 64,
+		.family_id = SSD133X_FAMILY,
+		.init = ssd133x_init,
+		.set_contrast = ssd133x_set_contrast,
+	},
+	/* ssd135x family */
+	[SSD1351_ID] = {
+		.default_width = 128,
+		.default_height = 128,
+		.family_id = SSD135X_FAMILY,
+		.cmd_params_are_data = true,
+		.init = ssd135x_init,
+		.set_contrast = ssd135x_set_contrast,
+	},
+};
+EXPORT_SYMBOL_NS_GPL(ssd130x_variants, "DRM_SSD130X");
+
 static int ssd130x_update_rect(struct ssd130x_device *ssd130x,
 			       struct drm_rect *rect, u8 *buf,
 			       u8 *data_array)
@@ -1844,83 +1869,7 @@ static void ssd130x_encoder_atomic_enable(struct drm_encoder *encoder,
 	if (ret)
 		return;
 
-	ret = ssd130x_init(ssd130x);
-	if (ret)
-		goto power_off;
-
-	ssd130x_write_cmd(ssd130x, 1, SSD13XX_DISPLAY_ON);
-
-	backlight_enable(ssd130x->bl_dev);
-
-	return;
-
-power_off:
-	ssd130x_power_off(ssd130x);
-	return;
-}
-
-static void ssd132x_encoder_atomic_enable(struct drm_encoder *encoder,
-					  struct drm_atomic_commit *state)
-{
-	struct drm_device *drm = encoder->dev;
-	struct ssd130x_device *ssd130x = drm_to_ssd130x(drm);
-	int ret;
-
-	ret = ssd130x_power_on(ssd130x);
-	if (ret)
-		return;
-
-	ret = ssd132x_init(ssd130x);
-	if (ret)
-		goto power_off;
-
-	ssd130x_write_cmd(ssd130x, 1, SSD13XX_DISPLAY_ON);
-
-	backlight_enable(ssd130x->bl_dev);
-
-	return;
-
-power_off:
-	ssd130x_power_off(ssd130x);
-}
-
-static void ssd133x_encoder_atomic_enable(struct drm_encoder *encoder,
-					  struct drm_atomic_commit *state)
-{
-	struct drm_device *drm = encoder->dev;
-	struct ssd130x_device *ssd130x = drm_to_ssd130x(drm);
-	int ret;
-
-	ret = ssd130x_power_on(ssd130x);
-	if (ret)
-		return;
-
-	ret = ssd133x_init(ssd130x);
-	if (ret)
-		goto power_off;
-
-	ssd130x_write_cmd(ssd130x, 1, SSD13XX_DISPLAY_ON);
-
-	backlight_enable(ssd130x->bl_dev);
-
-	return;
-
-power_off:
-	ssd130x_power_off(ssd130x);
-}
-
-static void ssd135x_encoder_atomic_enable(struct drm_encoder *encoder,
-					  struct drm_atomic_commit *state)
-{
-	struct drm_device *drm = encoder->dev;
-	struct ssd130x_device *ssd130x = drm_to_ssd130x(drm);
-	int ret;
-
-	ret = ssd130x_power_on(ssd130x);
-	if (ret)
-		return;
-
-	ret = ssd135x_init(ssd130x);
+	ret = ssd130x->device_info->init(ssd130x);
 	if (ret)
 		goto power_off;
 
@@ -1947,23 +1896,9 @@ static void ssd130x_encoder_atomic_disable(struct drm_encoder *encoder,
 	ssd130x_power_off(ssd130x);
 }
 
-static const struct drm_encoder_helper_funcs ssd130x_encoder_helper_funcs[] = {
-	[SSD130X_FAMILY] = {
-		.atomic_enable = ssd130x_encoder_atomic_enable,
-		.atomic_disable = ssd130x_encoder_atomic_disable,
-	},
-	[SSD132X_FAMILY] = {
-		.atomic_enable = ssd132x_encoder_atomic_enable,
-		.atomic_disable = ssd130x_encoder_atomic_disable,
-	},
-	[SSD133X_FAMILY] = {
-		.atomic_enable = ssd133x_encoder_atomic_enable,
-		.atomic_disable = ssd130x_encoder_atomic_disable,
-	},
-	[SSD135X_FAMILY] = {
-		.atomic_enable = ssd135x_encoder_atomic_enable,
-		.atomic_disable = ssd130x_encoder_atomic_disable,
-	},
+static const struct drm_encoder_helper_funcs ssd130x_encoder_helper_funcs = {
+	.atomic_enable = ssd130x_encoder_atomic_enable,
+	.atomic_disable = ssd130x_encoder_atomic_disable,
 };
 
 static const struct drm_encoder_funcs ssd130x_encoder_funcs = {
@@ -2013,55 +1948,16 @@ static const struct drm_driver ssd130x_drm_driver = {
 };
 
 static int ssd130x_update_bl(struct backlight_device *bdev)
-{
-	struct ssd130x_device *ssd130x = bl_get_data(bdev);
-	int brightness = backlight_get_brightness(bdev);
-	int ret;
-
-	ssd130x->contrast = brightness;
-
-	ret = ssd130x_write_cmd(ssd130x, 1, SSD13XX_CONTRAST);
-	if (ret < 0)
-		return ret;
-
-	ret = ssd130x_write_cmd(ssd130x, 1, ssd130x->contrast);
-	if (ret < 0)
-		return ret;
-
-	return 0;
-}
-
-static int ssd133x_update_bl(struct backlight_device *bdev)
 {
 	struct ssd130x_device *ssd130x = bl_get_data(bdev);
 
 	ssd130x->contrast = backlight_get_brightness(bdev);
 
-	return ssd133x_set_contrast(ssd130x, ssd130x->contrast);
+	return ssd130x->device_info->set_contrast(ssd130x, ssd130x->contrast);
 }
 
-static int ssd135x_update_bl(struct backlight_device *bdev)
-{
-	struct ssd130x_device *ssd130x = bl_get_data(bdev);
-
-	ssd130x->contrast = backlight_get_brightness(bdev);
-
-	return ssd135x_set_contrast(ssd130x, ssd130x->contrast);
-}
-
-static const struct backlight_ops ssd130xfb_bl_ops[] = {
-	[SSD130X_FAMILY] = {
-		.update_status	= ssd130x_update_bl,
-	},
-	[SSD132X_FAMILY] = {
-		.update_status	= ssd130x_update_bl,
-	},
-	[SSD133X_FAMILY] = {
-		.update_status	= ssd133x_update_bl,
-	},
-	[SSD135X_FAMILY] = {
-		.update_status	= ssd135x_update_bl,
-	},
+static const struct backlight_ops ssd130xfb_bl_ops = {
+	.update_status	= ssd130x_update_bl,
 };
 
 static void ssd130x_parse_properties(struct ssd130x_device *ssd130x)
@@ -2195,7 +2091,7 @@ static int ssd130x_init_modeset(struct ssd130x_device *ssd130x)
 		return ret;
 	}
 
-	drm_encoder_helper_add(encoder, &ssd130x_encoder_helper_funcs[family_id]);
+	drm_encoder_helper_add(encoder, &ssd130x_encoder_helper_funcs);
 
 	encoder->possible_crtcs = drm_crtc_mask(crtc);
 
@@ -2266,8 +2162,7 @@ struct ssd130x_device *ssd130x_probe(struct device *dev, struct regmap *regmap)
 		return ERR_PTR(ret);
 
 	bl = devm_backlight_device_register(dev, dev_name(dev), dev, ssd130x,
-					    &ssd130xfb_bl_ops[ssd130x->device_info->family_id],
-					    NULL);
+					    &ssd130xfb_bl_ops, NULL);
 	if (IS_ERR(bl))
 		return ERR_PTR(dev_err_probe(dev, PTR_ERR(bl),
 					     "Unable to register backlight device\n"));
diff --git a/drivers/gpu/drm/solomon/ssd130x.h b/drivers/gpu/drm/solomon/ssd130x.h
index fd81262f2ce..c0d2397dd4e 100644
--- a/drivers/gpu/drm/solomon/ssd130x.h
+++ b/drivers/gpu/drm/solomon/ssd130x.h
@@ -48,6 +48,8 @@ enum ssd130x_variants {
 	NR_SSD130X_VARIANTS
 };
 
+struct ssd130x_device;
+
 struct ssd130x_deviceinfo {
 	u32 default_vcomh;
 	u32 default_dclk_div;
@@ -64,6 +66,9 @@ struct ssd130x_deviceinfo {
 	bool cmd_params_are_data;
 
 	enum ssd130x_family_ids family_id;
+
+	int (*init)(struct ssd130x_device *ssd130x);
+	int (*set_contrast)(struct ssd130x_device *ssd130x, u32 brightness);
 };
 
 struct ssd130x_device {
-- 
2.53.0

