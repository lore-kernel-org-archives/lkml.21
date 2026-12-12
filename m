Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078693;
	b=gcxodY4rY4SLkDlnkpYAcdPjSJiENGzJqcWs8yKlV6PC7Z9ryciDdmhzOFK1g2BFO2iW
	 A6L9fzdhR3eWPjDKicKTlsqA1JRXlIZHoe5exT1RTYtOhLpoUSglBQHM5jzqtLHkLStpV
	 WrOB20A/Hjpx7zeYx1T5dCB9YQE6n3byDl6wbzixAUzR0NceBMmi5qSAfMRK02oFv8qt+
	 Ul4YmdIWzwHZeJunC6LBZVudx3mgWxIKakjq5wuiyPW3Py7FXwAeruC2kXmZ46hQvRq5p
	 /kGkM7tcFFay6RMbC2Rtbv1UwYG5Nn53jMt+cYy65odm0uG0fCSRTZQk8xCjDNdkl4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Subject:From:To:Cc:Date:Message-ID;
	bh=5pZcs+NHUF4kyRhFhGB6LkP1oYJ1tYDfY7C/0VfnTFo=;
	b=ia9k/AahTrs09bdV7jzRhK1t/Ihie0EfDwkCub4jLbbB09ijzPrIbP/cB2jPcBNwEenb
	 EVrKAdSzvx1mJfsqIbKvmAZRqYDk+73W3xuOHE5MNK4yl6W38TQZa37l89VPW8ysbADiW
	 S7Vnfqqy9SYIE+4qrlLqaJEbqHn7vAILfKRnhOKJFtRw4ZnvOacx9fU+vGqmWBuV4MUnU
	 a/IaT99vQVW1BHk8kWSVlfZKJldVBjM3/Ob211QJDbaL6cPUdcxdgStyhMjV4NYWQm5hP
	 d6HsB9ZmXrPBM9IY0m64sdZE4MbU2cOBblGMukNtKM3REs+5k7CJ9q+L27laRZv2Vmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwFSTsb7;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA0C3606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA0C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwFSTsb7
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce1991bec28so722597a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:31:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797078692; x=1797683492; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5pZcs+NHUF4kyRhFhGB6LkP1oYJ1tYDfY7C/0VfnTFo=;
        b=vwFSTsb7Zmmni9ajAuHw2N+qSQoLiv1IqqnH1EUdft3ISjF8uKLZK8LBrbS83P8LxE
         Jp2xE0WD9+5mgPr/CZMY5w8+bZ5oVUVXWAHLVl/gBwNxlG2U1INaC31S5pM8mSnusCNc
         sJflB6wmMjbSZjCxTLRB+meGRtt8FxT8YnfXYUP3sMlNnWV9ZzProsNfJ+ZaA5tifwHk
         Tjf4pEITBU9+tmbE9gO7oygOujcatid7QRvmj7OjWqiIS2D0dmbu8PJJQiSKkmclnr14
         10pydc7/GuCaqj22eBKTtkSKGFVTk4X6FZq/gZa7cMalKBIexL4RAXm+IeU/2glmE/YD
         4QQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797078692; x=1797683492;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5pZcs+NHUF4kyRhFhGB6LkP1oYJ1tYDfY7C/0VfnTFo=;
        b=FJu/n265v19pwFPG6RwNQilKhpa3szXXW0mV//02uQBJLdfCmimhK0a9yyxu8B53jU
         i+HuT/p+zylUkUCjElvMIQ4zPfV6/EGmh2EU/IrxB/MdlP8XTcMTpY4KLtRokr9Neh8y
         4bcBLMCkksPiibYumNxxnoLNuYWeaaQvm655G2snrQRqPV975LM4CRizb9Uwg0w/TcIV
         OzxUiFD/2kKh5HgudHvtZwESN611jqf7sfRToYhxdWFHOTC6bTCuRRcjomRk+S+ZOh1W
         Rs3C0f9aOuhwZ09fVL0fHEtNXgy+b56f2zJQiWnUHDBxPHY7WC4UDbjLHv65XUZ1gxys
         MW6g==
X-Forwarded-Encrypted: i=1; AL+hErHltVL2ryP6m/uLP1B3Sd712vE+x3yVgcTxY9v1TMIsp1p0aINv9ixfyMZFzUomPhnhIZ0ZDCwx/lhlWBo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Bq3S263bMaAGc/iiGQCu6D2+nclxhRsSQVrR0/3Mx/dN55Fca
	EEv/lQUIDDvh3ijukODNxSnjrsGaUvAV/51EUuIZlijTYe1scTQnrAqG
X-Gm-Gg: AZFdTZf8akZCyD6mxMmCB0srJUiDOIcDzoLAoSVwzHp2S9T3PlOfMctCUE8tygPDBsp
	QnVYR2zfEq1nAD0jujsg/kPgYm02APQ3UtWwUnZqcLgTOJUOzOgM1jD31c5vJ0/7mtYSDArofn0
	pFZQaF/bUuRyxhx8/Dpf5fs5WiE4GOqa53VjwEPTi+m/pCShxPM7Ll4XU/RWBH098gxpKWFi6ic
	0eZLsC/t0Koc9p0NrBjrLOG2AVQv3OM/m6UxivzV3IUHcYbN+XdRIngxKXbQld3NdSY/4l015+e
	IXx7FZv0lTyMUAbio2hHom90TPPPbdbA59mH4eW4F3M5jMJ0Cv+XC0YiFmiLxd/1+aRcr2RjCT+
	af5k180gVXYVx4x8/CZJ3HUd7n2eIlsZq/S0+Y90c/6KVRIKhdbIZnyGmeTh3Qw2H213WKa8B35
	CAzUK5de1g7obXKG+d/OY79Ir8NrmURn7+V9xx2rx0FcJHAzGeCJgVuPs6mfYKohzyus0ezXfR9
	OyZA/aEaCx6MPyM9ryJVdifoE8XfxFKrhDuUq0akwk4bRABcI1v17FgMUwZg6VnXaVLM4TDW+FL
	q3IopE54ZtD1mnWUqmi8W4puFwH6letQ6WXPqP3e
X-Received: by 2002:a05:6a20:7f95:b0:41d:8af1:cf0 with SMTP id adf61e73a8af0-42341e1b65fmr693297637.55.1797078692057;
        Sat, 12 Dec 2026 04:31:32 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c772bfsm3482169a12.16.2026.12.12.04.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:31:31 -0800 (PST)
Subject: [PATCH] drm/malidp: Reject AFBC SPLIT modifiers on hardware without
 SPLIT support
From: Alex Guo <alexguo1023@gmail.com>
To: Liviu Dudau <liviu.dudau@arm.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Date: Sat, 12 Dec 2026 12:31:26 +0000
Message-ID: <179707868623.2589857.9992492716752404063@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

malidp_format_mod_supported() checks a modifier against the global
malidp_format_modifiers list, which includes the SPLIT variants, and never
looks at the device's MALIDP_DEVICE_AFBC_SUPPORT_SPLIT feature. The
driver already removes the SPLIT modifiers from the list it advertises for
devices without that feature (malidp_de_planes_init()), but
drm_plane_has_format() relies only on this callback.

On a DP500, which has no SPLIT support, userspace can therefore create an
AFBC framebuffer with the SPLIT bit and attach it to a plane. The display
engine is then programmed with block-split AFBC it cannot decode, and the
plane scans out corrupted data.

Return false for SPLIT modifiers when the device does not have the
feature.

Fixes: 25570b5e333f ("drm/arm/malidp: Added support for AFBC modifiers for all layers except DE_SMART")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---

    Evidence that the bug can trigger:
      DRM_IOCTL_MODE_ADDFB2 / atomic commit -> drm_atomic_plane_check() ->
      drm_plane_has_format() (drm_plane.c:926) ->
      malidp_format_mod_supported_per_plane() -> malidp_format_mod_supported()
      (drivers/gpu/drm/arm/malidp_planes.c:141) accepts SPLIT modifiers on DP500
      (features only LV_HAS_3_STRIDES, malidp_hw.c:984) ->
      malidp_de_set_plane_afbc() sets MALIDP_AD_BS (:774).
    
    Similar fixes: same driver, malidp_de_planes_init() (:942-955) already drops
    SPLIT modifiers for devices without MALIDP_DEVICE_AFBC_SUPPORT_SPLIT; the
    callback was the part left out. The YUV420 10-bit SPLIT test just below uses the
    same map->features style.

 drivers/gpu/drm/arm/malidp_planes.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
index 38db3d192773..974f7b4bbe8c 100644
--- a/drivers/gpu/drm/arm/malidp_planes.c
+++ b/drivers/gpu/drm/arm/malidp_planes.c
@@ -217,6 +217,11 @@ bool malidp_format_mod_supported(struct drm_device *drm,
 	}
 
 	if (modifier & AFBC_SPLIT) {
+		if (!(map->features & MALIDP_DEVICE_AFBC_SUPPORT_SPLIT)) {
+			DRM_DEBUG_KMS("SPLIT is not supported by this device\n");
+			return false;
+		}
+
 		if (!info->is_yuv) {
 			if (info->cpp[0] <= 2) {
 				DRM_DEBUG_KMS("RGB formats <= 16bpp are not supported with SPLIT\n");
-- 
2.43.0

