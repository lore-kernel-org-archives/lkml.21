Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861899;
	b=rXj9yyrlOV+EBDBtLOpnXu/fslcsj14ynAWDi5KS0tmKbYz/B0d85JgFvKg1Y3sbFqon
	 RvRdya6n4Gu+402GlxK+m59jm6jimFpJEdijCbHPSeYhmEcMkMf/MBnexCpwu6BzBhA7r
	 AIeKvDnOigm+PixVPlguu57meSoTagR0zHTAbiFeAouoxG5LWZQom8D5pYbOSUEb6orLm
	 Vk0I6zrVcHKXWjVFzo0BsC1SITvKj6M3nEasTezSBxD7qJv5AZjVWcW5TVANPGuMtC9Um
	 VAql545sRyhvvMVDbHE1YZpEl8nOwH8uWFfrGdihs2wD6cH3l/oGQ4R9nQDxWn6SAZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wU6wnk76HDHht6h4BMT/Trou7IJkoaiLAI+F4kEV7dk=;
	b=bOl1BcNGfrTuYjSDt7qszdb1tvdFpGigA40ytCKe/Su3R4Upcl9wCHLFF81liH2ZD40K
	 TQl3HFIkUKMJDT/jiEnYyRC5FzPJxFAGRJ+/VPEZ66hWuSIbOc9eM6NrJPUf4X7E7ru83
	 jDhcRRg+5QUD/OJ/ZVoDhUhhMsMQW7hmDP8Eb4apAsY3m50qjWLNIE19T4h654ZgG3VlT
	 a/nec7/0JA5SOx5DKhu+PAIqz3h/4oezZmx6BHruAGau8Utjiwa02pjoiyXaCx+t7L6eS
	 eM2ovnfYKaWq+fb9QrLArF9gvbRtUQZ9InHjdJXZR4uZRfWAWkaqpxjU58cyZ7qB42A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qypKfavV;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0C1606A33D
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0C1606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qypKfavV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1981944f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 06:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797861897; x=1798466697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wU6wnk76HDHht6h4BMT/Trou7IJkoaiLAI+F4kEV7dk=;
        b=qypKfavV1cSi7PTCWNpDhSZqPzAqWVn8MuZnDPZhgkIKAKPyoMuBh8UXrryCKzqLKa
         mdhVuG4tMQAZ1j7NfbzDhdhTNeBy7+l/fvhtPvm6q0nD7vuzRaA8UnXnoHMrBW+Isff/
         Z9cVLS4L8vHfuqxZKPCGDHE/HxCOpSFm8G2HXQLds3dJ8ysra8pg+3NHliiRCPFhMmQY
         KExdFzG9lW2taMTuCt/X4jJWu2RS1qxE5Muzc9oDVHv0+RN7+hF1LeGl5JNyy0ZkongY
         yukGlJAUHSL1o94cr+R7qU2ZXXfX1J+roiF+0InnBMyOZUfY30uoO76agsdiQpfWBsfk
         pHTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861897; x=1798466697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wU6wnk76HDHht6h4BMT/Trou7IJkoaiLAI+F4kEV7dk=;
        b=frFfpQGWqeT1BczMHpOIBSmOABDCPMUBYD5o4J0kO1puCgBs9jVprbXMnuWWohLDIy
         q8kIzNLVbLdn6df08KNrGbiOLNwUcy85EV9RTwn+CWpzZuw74TrJ2MJjOZgfO8/3nedb
         wguvjtiQp96vETTF9ToFkuL+BbdvjSCQnT1+fVLbPeiEIueNt7qyfZlUtgBv6lE4Decy
         BEkpAV9xyyUNmQWQWE+3rtrXybvnwWekdDmbo70jWylttdUNxsxRSrG9cmFMPyax2GSn
         yro7UgrNaLObk/zZHU7QS3YpGN/e/daxqhMhzzi957r7Q3QMBqcEemlynkm7u/pdhOU3
         37NQ==
X-Forwarded-Encrypted: i=1; AL+hErF537A44S8/RxxWiBb+6LzCqWXBvVMQqkNiRc51vxvm3GwN9M/dPYyot9r0UBGx7IqUNNl09J84zFDwX1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcgBcdQmoj0p8NbkWjbrh7xc/9RMgisuP5hnugY2F0Gh683Nud
	db+6+bSoJBhiZWdWYvQxYZczQ97qXmyxVyln7y+QVQDnGkxrpvJr/p7GK4IWmA==
X-Gm-Gg: AZFdTZcnyFO9zTOFCzUFIs45jTd2q4VlapgiJRAet40OBI4yLwdvlJZ88yPvK9UBzb1
	LwhM/7cGV7vWVtnoVMxCI25CVdZg6JTKv7zODuBW8LTbA00oL+e07PTsfahxbtz9ZiEkC37QZ/o
	K9cVxP/Dw2IJD+8mm+XHD5Umy4vAm2tLDxFxPwcQGyP9r7uDqx7RSvUaxnT5rzjwEXi4L03xzIv
	ZfDc30tcwRtGmSXVfTWG+pZyZyQwdgHgNzELWHFr3BQWt1bAJCzfIF1Uc8YsuhOcoTAJRPW7AAV
	KWUGsB19Hb5QUi6qMQPBIOS1tdFtiuW4afgvEgh5vnVUjSNdrDXMCjGQcWaG0k4pNN3bsxC9YD3
	NExy+y42hwNLUUdLOYMPiJyMFx3aDsHI/x4TwREpVRyJYEm/b6qAeEvyoYpR83a/0p8pb4bwMHA
	tPpGTlQcdtcdEteq38fHAFl1IbgsPRTqUOOpKgJqyutvCkKMiR3YJRM22SoiMUlAW2lsOcfKi8P
	TduD9XIXf1QRivBL7JXbhDCWGoMdxjz/noH2NRwS4nayz5VMOpyGdwZRjByrpP96HO1aOSBMvQQ
	uMSdbbG/wYWLu40EgtCtxGPKmO4d8vHyLcpdHeRBBvN5r1Wk/7i6B4W5N7JJpG6IlEaDqxSUSpY
	syQo8FriaLCfuspOzCpYGawTF6bneDkVd
X-Received: by 2002:a05:6000:1885:b0:4ba:e268:831a with SMTP id ffacd0b85a97d-4eeded8be98mr13748903f8f.6.1797861897089;
        Mon, 21 Dec 2026 06:04:57 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f460ecsm17528025f8f.14.2026.12.21.06.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:04:56 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Icenowy Zheng <icenowy@aosc.io>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Douglas Anderson <dianders@chromium.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] drm/panel: feixin-k101-im2ba02: Inline init sequence
Date: Mon, 21 Dec 2026 16:04:38 +0200
Message-ID: <20261221140439.916486-4-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221140439.916486-1-michail.tatas@gmail.com>
References: <20261221140439.916486-1-michail.tatas@gmail.com>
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

Replace the init command table with an init function. Use
mipi_dsi_dcs_set_tear_on_multi() for the tear-on command and drop the
timed_cmds array. While at it, use lower case hex consistently.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
 .../gpu/drm/panel/panel-feixin-k101-im2ba02.c | 483 +++++++++---------
 1 file changed, 234 insertions(+), 249 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
index 982e1e391e67..5d56567c0a17 100644
--- a/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
+++ b/drivers/gpu/drm/panel/panel-feixin-k101-im2ba02.c
@@ -12,7 +12,7 @@
 #include <drm/drm_modes.h>
 #include <drm/drm_panel.h>
 
-#define K101_IM2BA02_INIT_CMD_LEN	2
+#include <video/mipi_display.h>
 
 static const char * const regulator_names[] = {
 	"dvdd",
@@ -33,279 +33,270 @@ static inline struct k101_im2ba02 *panel_to_k101_im2ba02(struct drm_panel *panel
 	return container_of(panel, struct k101_im2ba02, panel);
 }
 
-struct k101_im2ba02_init_cmd {
-	u8 data[K101_IM2BA02_INIT_CMD_LEN];
-};
-
-static const struct k101_im2ba02_init_cmd k101_im2ba02_init_cmds[] = {
+static void k101_im2ba02_init(struct mipi_dsi_multi_context *ctx)
+{
 	/* Switch to page 0 */
-	{ .data = { 0xE0, 0x00 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x00);
 
 	/* Seems to be some password */
-	{ .data = { 0xE1, 0x93} },
-	{ .data = { 0xE2, 0x65 } },
-	{ .data = { 0xE3, 0xF8 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe1, 0x93);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe2, 0x65);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe3, 0xf8);
 
 	/* Lane number, 0x02 - 3 lanes, 0x03 - 4 lanes */
-	{ .data = { 0x80, 0x03 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x80, 0x03);
 
 	/* Sequence control */
-	{ .data = { 0x70, 0x02 } },
-	{ .data = { 0x71, 0x23 } },
-	{ .data = { 0x72, 0x06 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x23);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x06);
 
 	/* Switch to page 1 */
-	{ .data = { 0xE0, 0x01 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x01);
 
 	/* Set VCOM */
-	{ .data = { 0x00, 0x00 } },
-	{ .data = { 0x01, 0x66 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x00, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x01, 0x66);
 	/* Set VCOM_Reverse */
-	{ .data = { 0x03, 0x00 } },
-	{ .data = { 0x04, 0x25 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x03, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x04, 0x25);
 
 	/* Set Gamma Power, VG[MS][PN] */
-	{ .data = { 0x17, 0x00 } },
-	{ .data = { 0x18, 0x6D } },
-	{ .data = { 0x19, 0x00 } },
-	{ .data = { 0x1A, 0x00 } },
-	{ .data = { 0x1B, 0xBF } }, /* VGMN = -4.5V */
-	{ .data = { 0x1C, 0x00 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x17, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x18, 0x6d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x19, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1b, 0xbf); /* VGMN = -4.5V */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1c, 0x00);
 
 	/* Set Gate Power */
-	{ .data = { 0x1F, 0x3E } }, /* VGH_R = 15V */
-	{ .data = { 0x20, 0x28 } }, /* VGL_R = -11V */
-	{ .data = { 0x21, 0x28 } }, /* VGL_R2 = -11V */
-	{ .data = { 0x22, 0x0E } }, /* PA[6:4] = 0, PA[0] = 0 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1f, 0x3e); /* VGH_R = 15V */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x20, 0x28); /* VGL_R = -11V */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x21, 0x28); /* VGL_R2 = -11V */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x22, 0x0e); /* PA[6:4] = 0, PA[0] = 0 */
 
 	/* Set Panel */
-	{ .data = { 0x37, 0x09 } }, /* SS = 1, BGR = 1 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x37, 0x09); /* SS = 1, BGR = 1 */
 
 	/* Set RGBCYC */
-	{ .data = { 0x38, 0x04 } }, /* JDT = 100 column inversion */
-	{ .data = { 0x39, 0x08 } }, /* RGB_N_EQ1 */
-	{ .data = { 0x3A, 0x12 } }, /* RGB_N_EQ2 */
-	{ .data = { 0x3C, 0x78 } }, /* set EQ3 for TE_H */
-	{ .data = { 0x3D, 0xFF } }, /* set CHGEN_ON */
-	{ .data = { 0x3E, 0xFF } }, /* set CHGEN_OFF */
-	{ .data = { 0x3F, 0x7F } }, /* set CHGEN_OFF2 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x38, 0x04); /* JDT = 100 column inversion */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x39, 0x08); /* RGB_N_EQ1 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3a, 0x12); /* RGB_N_EQ2 */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3c, 0x78); /* set EQ3 for TE_H */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3d, 0xff); /* set CHGEN_ON */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3e, 0xff); /* set CHGEN_OFF */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3f, 0x7f); /* set CHGEN_OFF2 */
 
 	/* Set TCON parameter */
-	{ .data = { 0x40, 0x06 } }, /* RSO = 800 points */
-	{ .data = { 0x41, 0xA0 } }, /* LN = 1280 lines */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x40, 0x06); /* RSO = 800 points */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x41, 0xa0); /* LN = 1280 lines */
 
 	/* Set power voltage */
-	{ .data = { 0x55, 0x0F } }, /* DCDCM */
-	{ .data = { 0x56, 0x01 } },
-	{ .data = { 0x57, 0x69 } },
-	{ .data = { 0x58, 0x0A } },
-	{ .data = { 0x59, 0x0A } },
-	{ .data = { 0x5A, 0x45 } },
-	{ .data = { 0x5B, 0x15 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x55, 0x0f); /* DCDCM */
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x56, 0x01);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x57, 0x69);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x58, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x59, 0x0a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5a, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5b, 0x15);
 
 	/* Set gamma */
-	{ .data = { 0x5D, 0x7C } },
-	{ .data = { 0x5E, 0x65 } },
-	{ .data = { 0x5F, 0x55 } },
-	{ .data = { 0x60, 0x49 } },
-	{ .data = { 0x61, 0x44 } },
-	{ .data = { 0x62, 0x35 } },
-	{ .data = { 0x63, 0x3A } },
-	{ .data = { 0x64, 0x23 } },
-	{ .data = { 0x65, 0x3D } },
-	{ .data = { 0x66, 0x3C } },
-	{ .data = { 0x67, 0x3D } },
-	{ .data = { 0x68, 0x5D } },
-	{ .data = { 0x69, 0x4D } },
-	{ .data = { 0x6A, 0x56 } },
-	{ .data = { 0x6B, 0x48 } },
-	{ .data = { 0x6C, 0x45 } },
-	{ .data = { 0x6D, 0x38 } },
-	{ .data = { 0x6E, 0x25 } },
-	{ .data = { 0x6F, 0x00 } },
-	{ .data = { 0x70, 0x7C } },
-	{ .data = { 0x71, 0x65 } },
-	{ .data = { 0x72, 0x55 } },
-	{ .data = { 0x73, 0x49 } },
-	{ .data = { 0x74, 0x44 } },
-	{ .data = { 0x75, 0x35 } },
-	{ .data = { 0x76, 0x3A } },
-	{ .data = { 0x77, 0x23 } },
-	{ .data = { 0x78, 0x3D } },
-	{ .data = { 0x79, 0x3C } },
-	{ .data = { 0x7A, 0x3D } },
-	{ .data = { 0x7B, 0x5D } },
-	{ .data = { 0x7C, 0x4D } },
-	{ .data = { 0x7D, 0x56 } },
-	{ .data = { 0x7E, 0x48 } },
-	{ .data = { 0x7F, 0x45 } },
-	{ .data = { 0x80, 0x38 } },
-	{ .data = { 0x81, 0x25 } },
-	{ .data = { 0x82, 0x00 } },
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5d, 0x7c);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5e, 0x65);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5f, 0x55);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x60, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x61, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x62, 0x35);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x63, 0x3a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x64, 0x23);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x65, 0x3d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x66, 0x3c);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x67, 0x3d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x68, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x69, 0x4d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6a, 0x56);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6b, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6c, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6d, 0x38);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6e, 0x25);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6f, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x7c);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x65);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x55);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x73, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x74, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x75, 0x35);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x76, 0x3a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x77, 0x23);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x78, 0x3d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x79, 0x3c);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7a, 0x3d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7b, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7c, 0x4d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7d, 0x56);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7e, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7f, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x80, 0x38);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x81, 0x25);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x82, 0x00);
 
 	/* Switch to page 2, for GIP */
-	{ .data = { 0xE0, 0x02 } },
-
-	{ .data = { 0x00, 0x1E } },
-	{ .data = { 0x01, 0x1E } },
-	{ .data = { 0x02, 0x41 } },
-	{ .data = { 0x03, 0x41 } },
-	{ .data = { 0x04, 0x43 } },
-	{ .data = { 0x05, 0x43 } },
-	{ .data = { 0x06, 0x1F } },
-	{ .data = { 0x07, 0x1F } },
-	{ .data = { 0x08, 0x1F } },
-	{ .data = { 0x09, 0x1F } },
-	{ .data = { 0x0A, 0x1E } },
-	{ .data = { 0x0B, 0x1E } },
-	{ .data = { 0x0C, 0x1F } },
-	{ .data = { 0x0D, 0x47 } },
-	{ .data = { 0x0E, 0x47 } },
-	{ .data = { 0x0F, 0x45 } },
-	{ .data = { 0x10, 0x45 } },
-	{ .data = { 0x11, 0x4B } },
-	{ .data = { 0x12, 0x4B } },
-	{ .data = { 0x13, 0x49 } },
-	{ .data = { 0x14, 0x49 } },
-	{ .data = { 0x15, 0x1F } },
-
-	{ .data = { 0x16, 0x1E } },
-	{ .data = { 0x17, 0x1E } },
-	{ .data = { 0x18, 0x40 } },
-	{ .data = { 0x19, 0x40 } },
-	{ .data = { 0x1A, 0x42 } },
-	{ .data = { 0x1B, 0x42 } },
-	{ .data = { 0x1C, 0x1F } },
-	{ .data = { 0x1D, 0x1F } },
-	{ .data = { 0x1E, 0x1F } },
-	{ .data = { 0x1F, 0x1f } },
-	{ .data = { 0x20, 0x1E } },
-	{ .data = { 0x21, 0x1E } },
-	{ .data = { 0x22, 0x1f } },
-	{ .data = { 0x23, 0x46 } },
-	{ .data = { 0x24, 0x46 } },
-	{ .data = { 0x25, 0x44 } },
-	{ .data = { 0x26, 0x44 } },
-	{ .data = { 0x27, 0x4A } },
-	{ .data = { 0x28, 0x4A } },
-	{ .data = { 0x29, 0x48 } },
-	{ .data = { 0x2A, 0x48 } },
-	{ .data = { 0x2B, 0x1f } },
-
-	{ .data = { 0x2C, 0x1F } },
-	{ .data = { 0x2D, 0x1F } },
-	{ .data = { 0x2E, 0x42 } },
-	{ .data = { 0x2F, 0x42 } },
-	{ .data = { 0x30, 0x40 } },
-	{ .data = { 0x31, 0x40 } },
-	{ .data = { 0x32, 0x1E } },
-	{ .data = { 0x33, 0x1E } },
-	{ .data = { 0x34, 0x1F } },
-	{ .data = { 0x35, 0x1F } },
-	{ .data = { 0x36, 0x1E } },
-	{ .data = { 0x37, 0x1E } },
-	{ .data = { 0x38, 0x1F } },
-	{ .data = { 0x39, 0x48 } },
-	{ .data = { 0x3A, 0x48 } },
-	{ .data = { 0x3B, 0x4A } },
-	{ .data = { 0x3C, 0x4A } },
-	{ .data = { 0x3D, 0x44 } },
-	{ .data = { 0x3E, 0x44 } },
-	{ .data = { 0x3F, 0x46 } },
-	{ .data = { 0x40, 0x46 } },
-	{ .data = { 0x41, 0x1F } },
-
-	{ .data = { 0x42, 0x1F } },
-	{ .data = { 0x43, 0x1F } },
-	{ .data = { 0x44, 0x43 } },
-	{ .data = { 0x45, 0x43 } },
-	{ .data = { 0x46, 0x41 } },
-	{ .data = { 0x47, 0x41 } },
-	{ .data = { 0x48, 0x1E } },
-	{ .data = { 0x49, 0x1E } },
-	{ .data = { 0x4A, 0x1E } },
-	{ .data = { 0x4B, 0x1F } },
-	{ .data = { 0x4C, 0x1E } },
-	{ .data = { 0x4D, 0x1E } },
-	{ .data = { 0x4E, 0x1F } },
-	{ .data = { 0x4F, 0x49 } },
-	{ .data = { 0x50, 0x49 } },
-	{ .data = { 0x51, 0x4B } },
-	{ .data = { 0x52, 0x4B } },
-	{ .data = { 0x53, 0x45 } },
-	{ .data = { 0x54, 0x45 } },
-	{ .data = { 0x55, 0x47 } },
-	{ .data = { 0x56, 0x47 } },
-	{ .data = { 0x57, 0x1F } },
-
-	{ .data = { 0x58, 0x10 } },
-	{ .data = { 0x59, 0x00 } },
-	{ .data = { 0x5A, 0x00 } },
-	{ .data = { 0x5B, 0x30 } },
-	{ .data = { 0x5C, 0x02 } },
-	{ .data = { 0x5D, 0x40 } },
-	{ .data = { 0x5E, 0x01 } },
-	{ .data = { 0x5F, 0x02 } },
-	{ .data = { 0x60, 0x30 } },
-	{ .data = { 0x61, 0x01 } },
-	{ .data = { 0x62, 0x02 } },
-	{ .data = { 0x63, 0x6A } },
-	{ .data = { 0x64, 0x6A } },
-	{ .data = { 0x65, 0x05 } },
-	{ .data = { 0x66, 0x12 } },
-	{ .data = { 0x67, 0x74 } },
-	{ .data = { 0x68, 0x04 } },
-	{ .data = { 0x69, 0x6A } },
-	{ .data = { 0x6A, 0x6A } },
-	{ .data = { 0x6B, 0x08 } },
-
-	{ .data = { 0x6C, 0x00 } },
-	{ .data = { 0x6D, 0x04 } },
-	{ .data = { 0x6E, 0x04 } },
-	{ .data = { 0x6F, 0x88 } },
-	{ .data = { 0x70, 0x00 } },
-	{ .data = { 0x71, 0x00 } },
-	{ .data = { 0x72, 0x06 } },
-	{ .data = { 0x73, 0x7B } },
-	{ .data = { 0x74, 0x00 } },
-	{ .data = { 0x75, 0x07 } },
-	{ .data = { 0x76, 0x00 } },
-	{ .data = { 0x77, 0x5D } },
-	{ .data = { 0x78, 0x17 } },
-	{ .data = { 0x79, 0x1F } },
-	{ .data = { 0x7A, 0x00 } },
-	{ .data = { 0x7B, 0x00 } },
-	{ .data = { 0x7C, 0x00 } },
-	{ .data = { 0x7D, 0x03 } },
-	{ .data = { 0x7E, 0x7B } },
-
-	{ .data = { 0xE0, 0x04 } },
-	{ .data = { 0x2B, 0x2B } },
-	{ .data = { 0x2E, 0x44 } },
-
-	{ .data = { 0xE0, 0x01 } },
-	{ .data = { 0x0E, 0x01 } },
-
-	{ .data = { 0xE0, 0x03 } },
-	{ .data = { 0x98, 0x2F } },
-
-	{ .data = { 0xE0, 0x00 } },
-	{ .data = { 0xE6, 0x02 } },
-	{ .data = { 0xE7, 0x02 } },
-
-	{ .data = { 0x11, 0x00 } },
-};
-
-static const struct k101_im2ba02_init_cmd timed_cmds[] = {
-	{ .data = { 0x29, 0x00 } },
-	{ .data = { 0x35, 0x00 } },
-};
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x02);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x00, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x01, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x02, 0x41);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x03, 0x41);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x04, 0x43);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x05, 0x43);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x06, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x07, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x08, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x09, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0a, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0b, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0c, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0d, 0x47);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0e, 0x47);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0f, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x10, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x11, 0x4b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x12, 0x4b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x13, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x14, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x15, 0x1f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x16, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x17, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x18, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x19, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1a, 0x42);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1b, 0x42);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1c, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1d, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1e, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x1f, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x20, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x21, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x22, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x23, 0x46);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x24, 0x46);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x25, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x26, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x27, 0x4a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x28, 0x4a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x29, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2a, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2b, 0x1f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2c, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2d, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2e, 0x42);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2f, 0x42);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x30, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x31, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x32, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x33, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x34, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x35, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x36, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x37, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x38, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x39, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3a, 0x48);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3b, 0x4a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3c, 0x4a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3d, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3e, 0x44);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x3f, 0x46);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x40, 0x46);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x41, 0x1f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x42, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x43, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x44, 0x43);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x45, 0x43);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x46, 0x41);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x47, 0x41);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x48, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x49, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4a, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4b, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4c, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4d, 0x1e);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4e, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x4f, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x50, 0x49);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x51, 0x4b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x52, 0x4b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x53, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x54, 0x45);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x55, 0x47);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x56, 0x47);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x57, 0x1f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x58, 0x10);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x59, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5b, 0x30);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5c, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5d, 0x40);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5e, 0x01);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x5f, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x60, 0x30);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x61, 0x01);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x62, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x63, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x64, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x65, 0x05);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x66, 0x12);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x67, 0x74);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x68, 0x04);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x69, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6a, 0x6a);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6b, 0x08);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6c, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6d, 0x04);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6e, 0x04);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x6f, 0x88);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x70, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x71, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x72, 0x06);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x73, 0x7b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x74, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x75, 0x07);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x76, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x77, 0x5d);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x78, 0x17);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x79, 0x1f);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7a, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7b, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7c, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7d, 0x03);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x7e, 0x7b);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x04);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2b, 0x2b);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x2e, 0x44);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x01);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x0e, 0x01);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x03);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0x98, 0x2f);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe0, 0x00);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe6, 0x02);
+	mipi_dsi_dcs_write_seq_multi(ctx, 0xe7, 0x02);
+
+	mipi_dsi_dcs_write_seq_multi(ctx, MIPI_DCS_EXIT_SLEEP_MODE, 0x00);
+}
 
 static int k101_im2ba02_prepare(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
 	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
-	unsigned int i;
 	int ret;
 
 	ret = regulator_bulk_enable(ARRAY_SIZE(ctx->supplies), ctx->supplies);
@@ -323,12 +314,7 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 	gpiod_set_value(ctx->reset, 1);
 	msleep(200);
 
-	for (i = 0; i < ARRAY_SIZE(k101_im2ba02_init_cmds); i++) {
-		const struct k101_im2ba02_init_cmd *cmd = &k101_im2ba02_init_cmds[i];
-
-		mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
-	}
-
+	k101_im2ba02_init(&dsi_ctx);
 	if (dsi_ctx.accum_err)
 		goto powerdown;
 
@@ -345,13 +331,12 @@ static int k101_im2ba02_prepare(struct drm_panel *panel)
 static int k101_im2ba02_enable(struct drm_panel *panel)
 {
 	struct k101_im2ba02 *ctx = panel_to_k101_im2ba02(panel);
-	const struct k101_im2ba02_init_cmd *cmd = &timed_cmds[1];
 	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
 
 	mipi_dsi_msleep(&dsi_ctx, 150);
 	mipi_dsi_dcs_set_display_on_multi(&dsi_ctx);
 	mipi_dsi_msleep(&dsi_ctx, 50);
-	mipi_dsi_dcs_write_buffer_multi(&dsi_ctx, cmd->data, K101_IM2BA02_INIT_CMD_LEN);
+	mipi_dsi_dcs_set_tear_on_multi(&dsi_ctx, MIPI_DSI_DCS_TEAR_MODE_VBLANK);
 
 	return dsi_ctx.accum_err;
 }
-- 
2.43.0

