Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911922;
	b=L/0L4xzOQyouC28AT0wET2AVjYVvd49V1c3UHNqQGwKIeLUdDtZ3Zz91r63UBLd73W63
	 H61dg3+0dPD/wsA7e/jiKEOP5ZisiaXRvqICdSKtesENMHCoBVq6kp2AlMYqGnpSEevNV
	 IS4WffPhcor/+cEZ1TxCNJryvEmu2/Ss3T46heESPzDdRbCIfp8rHxHZsDWx/qhCVKndz
	 1sHBH91BrTf7TT+oWop0ZncEjn1ojbeSrlE8B2JqVcYkAkl/EuqMnHWuiZ8Qk3/iMojGh
	 DQ4tCW9J3m3H769Qx0D9hbCNae/ppb9+X/mNZTd6f2lvKNKMZTeEdNx7SiaPWdS/5vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
	b=b6CcmEaybHfueiQW/G/riey0E+xt/vaHrff40gw6QBckKPvPDGdkwTnJl2YOZN7bRIIE
	 /F+rCAYoPlidU0C96DS3Mnk+KU45ZARQY1m8VLp14PDPFUYbl2sl2Vvepw5ShebuHVDWr
	 efsTY8Vbz4BRkDNIk1gsz0mHlxb9WnMcY/rjUapVyPd4xuIqTfamoWGx1Nstku2+HZRdx
	 K4mlhbu2y60yCQK6EQzSb91Vc0oNbRA4MAtX7cJpOkoRq0nx27W/8QRoVFJkDv6eHQHb5
	 s24p1nAdurTo0VyxEyw6MsyVGfWLVfIFYG9K17Mq/zm0aTm4RDzoQpGMtmtjDjgWPoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f1O/rDKl";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 708B9606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:25:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 708B9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f1O/rDKl
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso5814340f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:25:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911921; x=1796516721; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
        b=f1O/rDKl3YgCkUimvtb8KD61uySl9OFypMdWzxOuI7e8EWvegx8qPqJeot7aUSGXkz
         NO8uR1AjNKmOMWnih33f3tp9pHIGX66sUX0hFVvFSXUX4B+/moPicLPAHjc8V0Pd41y4
         o2PVl8Gygyog3OlVgJwa9Pp64pK+T3GTBhfaeg6GM2ZRZfyilOUZzWVHTCOuMTvThauL
         nVAM6biMVwgS4zPitsL6Aoqs7YE7hQ7jB4DflvFqZ3KquZcxuIf21GLKUilRGsJb0xD9
         lZ7XOwV3DPkBwn9cGAVC5T60okwmVpWI2ENPvNVWFo2zgwKqe0WfcS3PAQTSMtKUv2/p
         owxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911921; x=1796516721;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/I3gbhDNSEvY5ogEezEX/8IQFGND5YNp/2ByanVuv34=;
        b=jZIDq9xyn70AQm8l6XfvMWuZneoJtPfRnUs5Up+f3bZUs9iY3/nJo4aWmerEk6vZ+/
         QQ7SZ/vW2AAaYQQlsQLo8zu40CTU/x2K8xf59BMQfKyJh9boBeKuVk1X63C8HVtEIF0S
         T5Ya/B0nv5YZHVyeg2xmM1H+NAb6bEciTXuSz9WAYefEWXl43hNXfuTbH8La+t972AbY
         hyWRrY/rP9GbQ/dMqHWphqfuE3Fj3phm53y9RT8om0U8R8XcDAHlVsrbRzi4QaFsoNHB
         I+ZpAuguMVh512W1BzkW34IQ9DdXjT+U88ED5Wp0Z7gqd1yCRZK8SHDXeJWSu8NDG4WI
         x5Uw==
X-Forwarded-Encrypted: i=1; AL+hErFRkklU8Qnh2NhuIY2IxXu+RHpTCajoJD88zI0qmsAQ44Svz7TWqoHJj0z64dADVL1qh9AVB2XIlqpju3w=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cViOA0F6DWk42g/cH/JDhZntBw2IWRMZGmYHS7u8M1zpD3ior
	5jTAv15NjD9P/ZBRNNlV7cDPkAMXhMaWaYqQnhmdOYxlokqLASnYz5gP
X-Gm-Gg: AZFdTZewqMFXIF7+cKfseY0ouxanjesvUe8y+kjIkvy0acC2VYSdPSsqgD0O8GVu4Ko
	OnM2ccafdZmybMkVRLXEvVUL6RU/tOCZWWwOeT3BSNDfDur2dVx4scqa+xfTnKr3e86BeYZ1SnA
	hlB1uAC3d1N2RoYzbcc/BCNOlN/6IlhdO42YCuLW6eVp7Qf9xJH3BjjAYqz423/WpNjOc9xHjrG
	53TKGKLiFQ5TZ6ZWMCLNIIf7tJm/k4q+VYGcsAkcDReEQxtojIguep+nMB3NEZ4Y7cxgJ4/iY0W
	qULalZ3+V+j7KAfkti/y7JecBSUuWHTnR9l1b5hr5IuuNiw+N4Tw41Sqn1KtesJABWrGqNB2OwV
	yQyl1hItDHt4qICe8z2aa3bNx0+3wr0JNMuFi3hKQjj3qYDzkreWYPIlU63reRV6x+2tBXdHc5u
	lN32rAkiEaF77Xw9X2/movDmsS0UwF9qgj+SdsR8Q0rOtRccvXVJAlHQB1JYGTJu1IE0DnBqfIj
	WUU4G/WK5VQHNsHq0cGjbp5s33eSnShTxQERE2wN6JgOXs5eyC6kiuxfKcEgf1xGnh+BFtm91bd
	cuSJmE9qJS7gZhv8HEqsWJG3NLQV0VczSK9A4ULTEPTztUe6wgjesfn76CQgartL3FJ5+auEWr4
	=
X-Received: by 2002:a05:6000:2386:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4b76dcbead5mr32041560f8f.17.1795911920752;
        Sat, 28 Nov 2026 16:25:20 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b70c05b9desm31325618f8f.54.2026.11.28.16.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:25:19 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Michael Srba <Michael.Srba@seznam.cz>,
	dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 2/3] drm/panel: s6e88a0-ams452ef01: move display off to disable callback
Date: Sun, 29 Nov 2026 03:25:11 +0300
Message-ID: <20261129002512.993570-3-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129002512.993570-1-vlwwwwww@gmail.com>
References: <20261129002512.993570-1-vlwwwwww@gmail.com>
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

Currently the driver has no .disable callback and only sends
MIPI_DCS_SET_DISPLAY_OFF in unprepare(), after the DSI host has already
stopped the video stream. Because this is a video-mode AMOLED panel
without internal frame memory, leaving display-on active after video
stops produces ~160 ms of visible noise/stripes on every screen blank.

Add a .disable callback that sends display-off and waits 35 ms while
the video stream is still active, keeping sleep-in in unprepare().
Tested on Samsung Galaxy A3 (SM-A300F).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 .../drm/panel/panel-samsung-s6e88a0-ams452ef01.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
index a4063a5af..43502a3ea 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e88a0-ams452ef01.c
@@ -82,8 +82,6 @@ static void s6e88a0_ams452ef01_off(struct s6e88a0_ams452ef01 *ctx)
 
 	dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
 
-	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
-	mipi_dsi_msleep(&dsi_ctx, 35);
 	mipi_dsi_dcs_enter_sleep_mode_multi(&dsi_ctx);
 	mipi_dsi_msleep(&dsi_ctx, 120);
 }
@@ -110,6 +108,19 @@ static int s6e88a0_ams452ef01_prepare(struct drm_panel *panel)
 	return 0;
 }
 
+/* Blank the panel while the video stream still runs, it shows noise without */
+static int s6e88a0_ams452ef01_disable(struct drm_panel *panel)
+{
+	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = ctx->dsi };
+
+	ctx->dsi->mode_flags &= ~MIPI_DSI_MODE_LPM;
+	mipi_dsi_dcs_set_display_off_multi(&dsi_ctx);
+	mipi_dsi_msleep(&dsi_ctx, 35);
+
+	return dsi_ctx.accum_err;
+}
+
 static int s6e88a0_ams452ef01_unprepare(struct drm_panel *panel)
 {
 	struct s6e88a0_ams452ef01 *ctx = to_s6e88a0_ams452ef01(panel);
@@ -156,6 +167,7 @@ static int s6e88a0_ams452ef01_get_modes(struct drm_panel *panel,
 }
 
 static const struct drm_panel_funcs s6e88a0_ams452ef01_panel_funcs = {
+	.disable = s6e88a0_ams452ef01_disable,
 	.unprepare = s6e88a0_ams452ef01_unprepare,
 	.prepare = s6e88a0_ams452ef01_prepare,
 	.get_modes = s6e88a0_ams452ef01_get_modes,
-- 
2.43.0

