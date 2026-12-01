Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099651;
	b=OxJ7MPKdQgeJkwjfbVYvh7Xgi4MtTr2zkvntYGlYttXTc8b/5DwJqvWUqlFRYcZTw7ZG
	 5HxcO8N41EaT4u2+PXw6lh1buik/MKM+6JFTn1zcnKL5QPR+G/KMv6kqblK448b6ZwK4L
	 iCtyhb9z2nnZ4Ry8JhslRWIu0giyPlfjGp8xF1EKYFmabCZrvhqEr2wfnKbrgKj2iqxf6
	 vqk8gj/VKq0B4TnjHvAdDdsWQQDBSDzfmg4P8mg79dsObLJh0NtttkNd72+jaVsO1DQS+
	 I9OU36tGoxNlI4qGqwUDX7mBAlMCDnxctdB7Y9slVG7/nDMdPfzP6pZzFggAQ8ftvUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BeDgQem4PyEOkNNWtTfQRVw7904bAA3r4Wy4RmjlnX0=;
	b=wqiENPmc+ccy4ednQ3uPOva0of+1f7Nr+eEggh6cs0G9VuTFfQEali2+4nP5Up0J1w9W
	 lePlcdtnbFQDJB/abaiRYOxdB8s2v8M/7fiNLkM2XjyYvU+nS8M5V4iuqxQa/KMki3UcO
	 JUqL67+drvxOnpJ+8rUxV37Mszoun3+m5JetbxHKPwdMcPhKfxjPscnCsYZEpGCDFjwib
	 T2XFdWV7/cl3Z58M4StThDZO6R+OcFh9rFt7B8e2qDRySN+XRMCki5kjZakbS2ma5yIxE
	 ab2DDCPIwKNE8K+oTAdN2gNB1nlvybKu0/lRqi1bWSR5Qr8f6/7i6usw2dLllPn62yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCG1RCLJ;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1861606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1861606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCG1RCLJ
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f04ad2c46dso67918255ad.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796099650; x=1796704450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BeDgQem4PyEOkNNWtTfQRVw7904bAA3r4Wy4RmjlnX0=;
        b=wCG1RCLJGlXgBxxooGEQRtaM3iq+i59EJt/rjpv7EFj1fAzn8n+64koAhdTGgyLBWS
         Bl2ixwQFTW4zHzjET2iwSLGkZnbsSSG26kOadR0qitaqsRG8g1DKMsPHVg4XivbNxI5+
         KfPGbF3ovok+kxr27oHuE9Fzx16b+BZGibljNLk8YosvhxpgFebX4vSq8MKtv1gcQW1Z
         3K3I6SZfuwKT5liWZpK7cTMb2McS1hd8uRfu2km6xEUGRblTpnbpJJgxrePJVvSa8ecp
         xCq7t5Gd20eTBSeoZiDn7a+key6Z0uWmM0q9KM3E5cG97GzHn5pkCb/hiJcNjHyaD/mI
         sKVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796099650; x=1796704450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BeDgQem4PyEOkNNWtTfQRVw7904bAA3r4Wy4RmjlnX0=;
        b=EOAkAaILyXKeEL9XyBHPEntVnAU65JjqMTYB9sEY0Cc9yuERu0O7RspFQDiF8CJ7rh
         bpaGBG21rqY2cpcdjfzsMwmvqdGVxB2wkDGtskwbsTcO1YJYBXg3V6j8kqPR2UxGGDvT
         VTXoRLPhQYZVs1JC4cRMhsQBHv6Nkt5aSapo8EQda11aLZIduOfvMHomJE9VSBaSv+Xa
         ZIE8EMcSgD3uBb0y0uSSI8jeqThBSioJ6BM1olwFngOEU2CPbWFa2QnSwzNdi4YEgGZA
         pzBGxsAnpgyukvAW6QuuEx5FptTr2NacBz5b+XpIHokni2JDuBOHrfCYTlnsNzfHcr2D
         b0TA==
X-Forwarded-Encrypted: i=1; AL+hErERAhSXzETF3SrezrdteeY6JlnSDXsgK/2+1hOEzUcL4Vj01eHYbZeCskTU3oKkWlo8UUi20sSlNVOW2yg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/Tu62CHiBzHIGVi7rjxiz+q61DhtmrgeWROIv5basNdBN5OYv
	Sw44+yPvXi2nukBlUp3mnJ8gMIYVcFcCGwF+ce1JZaKTM7NfayS20CvB
X-Gm-Gg: AZFdTZddEs7mCRjz40NGQjqTWINL1IRvLOZTQ8Shtdj5/N9sVHXjz5ATUcJiGR3Vcov
	32bT7sZWCUkJjXo65urwCLzQ/uMSo5Np/yvUWoezqGGk5lRLbqsU5tWsF4QXuIdBadrb5R4af5+
	pgaiWte0G5RORoON0nspxYv6+UPHB8tZTtdWDvU+fdWrZGiJIWcRxtVdD1lUfmBFoE839YHEowb
	CHz+FTauMN1BQD9w5PK8+bhbclmG13W2hltrvLm3R9yzfW5bfTEa+2RiFkBVObiqFm3itZnq3xD
	upHB0i3v7wfws4nqlQdd6YPcIwUWDTzYBkTQTwQB7RSbtwkZrORruIV13jBeqhLuJeyvvcTnNOM
	WbUoKbj3ISyKwZkdTSWRzOYyrT1QF8gD07OOQwTorKyH4D1vf8wqeMBQbIHeCA6jRAvFgTm1zFB
	OVXjvPBbxIcpyhGrTaiFVOdHLRhBr8rSNSM9pkDOXyVZyV7Mc2nU6JXu7Uwc8XAPhr9+MatxlqS
	iXoAI+P06Sq46t0ZQ26534hKIivd+Sff6GdI128jx7Zwb6wLITS+PtBGIiwViOgEu2efS0060Bv
	0S8ckY2TIGoVFrXQiQlERvf+2Tk+mlSd1rqYm20wDsb49wTjohPYJK19OcFYU8W0b441bRboC6L
	vnMwepUsZAN91qo60l79EZ0m8KRsCchR75VaO0Hhuq99trlQ9BjL4yVJpVfYI4LI=
X-Received: by 2002:a17:903:32ce:b0:2e9:7ff5:5459 with SMTP id d9443c01a7336-2f03f17d17amr405275745ad.15.1796099650086;
        Mon, 30 Nov 2026 20:34:10 -0800 (PST)
Received: from NB150512.ADVANTECH.CORP (180-177-145-62.dynamic.kbronet.com.tw. [180.177.145.62])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm180000515ad.1.2026.11.30.20.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:34:09 -0800 (PST)
From: Hsieh Hung-En <hungen3108@gmail.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	dianders@chromium.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	hoegeun.kwon@samsung.com,
	human.hwang@samsung.com,
	dh09.lee@samsung.com,
	treding@nvidia.com,
	andrzej.hajda@intel.com,
	dri-devel@lists.freedesktop.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hsieh Hung-En <hungen3108@gmail.com>
Subject: [PATCH 1/2] drm/panel: samsung-s6e3ha2: Ignore DCS errors in disable()
Date: Tue,  1 Dec 2026 12:33:56 +0800
Message-ID: <20261201043357.2064027-2-hungen3108@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201043357.2064027-1-hungen3108@gmail.com>
References: <20261201043357.2064027-1-hungen3108@gmail.com>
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

If s6e3ha2_disable() returns an error from mipi_dsi_dcs_enter_sleep_mode()
or mipi_dsi_dcs_set_display_off(), drm_panel_disable() skips clearing
panel->enabled and s6e3ha2_disable() also skips updating
bl_dev->props.power. unprepare() still powers the panel off, but the next
drm_panel_enable() sees the panel as already enabled and does nothing,
leaving the panel dark.

Log any DCS command failure, continue with the remaining disable sequence,
and always return 0 from s6e3ha2_disable().

Fixes: ed29f9426d9b ("drm/panel: Add support for S6E3HA2 panel driver on TM2 board")
Signed-off-by: Hsieh Hung-En <hungen3108@gmail.com>
---
 drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c b/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
index cede897ff69d..3a90b83002e5 100644
--- a/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
+++ b/drivers/gpu/drm/panel/panel-samsung-s6e3ha2.c
@@ -504,8 +504,13 @@ static int s6e3ha2_disable(struct drm_panel *panel)
 	struct mipi_dsi_device *dsi = to_mipi_dsi_device(ctx->dev);
 	int ret;
 
-	s6e3ha2_call_write_func(ret, mipi_dsi_dcs_enter_sleep_mode(dsi));
-	s6e3ha2_call_write_func(ret, mipi_dsi_dcs_set_display_off(dsi));
+	ret = mipi_dsi_dcs_enter_sleep_mode(dsi);
+	if (ret < 0)
+		dev_err(ctx->dev, "failed to enter sleep mode: %d\n", ret);
+
+	ret = mipi_dsi_dcs_set_display_off(dsi);
+	if (ret < 0)
+		dev_err(ctx->dev, "failed to set display off: %d\n", ret);
 
 	msleep(40);
 	ctx->bl_dev->props.power = BACKLIGHT_POWER_REDUCED;
-- 
2.43.0

