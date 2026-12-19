Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667207;
	b=L4BCADId68xwd6yLTJVrOBcgoOdHHr1ubx/gqGyEPVfdMjmMs8IcpBHjZrUxnbPxA1Q1
	 NWahJ+qT5o6oklrqNlhtZeUMCXCU8D9VFaNho/mAFipHIrtArqiWkzb8YM04CjRAuKJmZ
	 Z37MKRLFhFq4xrkGfVCtUCFCoftE0cMc5MwGo45XdhkesiD6V/MZNNVEnKt2H4wcJeQDY
	 NfWGnonoA2cIqYbgtEUMaAJFo1sFBkaQJ85tj+WwF0WiBwyNvD3x9GuuEhN9X3h4YRpGw
	 96bClc1CyLTd3W+XoRQF1bbRtOMxi9Lc2O1/CUFJJz1+aSP8YbDBHU7ENurcuM/Lu8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667207;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qO/gJ4T0uio6f5j5gbZOQrpn9ZtVroM6NU1XNCacFm0=;
	b=Kh5f9PZ77LqIe0+MXXfhSiYnPAUv9WJVVG+N+tn68R0B4uYKNEizU9xICYJAaFl4+90K
	 TumoZfIxbYiN5Z1qo6J+v7OmsnczEI99SqBeWoyArAaVtQ0wo4R+32EToHM6PpHITK4QN
	 vb4VcFcRfie7TYZ05rbQvdz4AjFRnoyEO4IHiX96QNIpmpxKLfmEMBV50NAG5iGwBYYEu
	 xfbZSL7KHRX4SrvYp7zORCopTdFuuf6yRjc/6XY6YOIzXTLrYrLvsj/MKN587fGs1Qwq5
	 4WIWxHbZgqwdoaTf6eqp5F6aS+j7vh6mSEXTz7iVndK8ahGg1LxIn+DeVrWgpUcn4pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=paulm.com;
	spf=pass smtp.mailfrom=paulm.com;
	dkim=pass header.d=paulm-com.20260707.gappssmtp.com header.i=@paulm-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="P0dfo4o/";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A6A606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8A6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=paulm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paulm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paulm-com.20260707.gappssmtp.com header.i=@paulm-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=P0dfo4o/
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso3674737c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paulm-com.20260707.gappssmtp.com; s=20260707; t=1797667206; x=1798272006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qO/gJ4T0uio6f5j5gbZOQrpn9ZtVroM6NU1XNCacFm0=;
        b=P0dfo4o/ZdiZLVmNqsVpOs70baDIMiITBrqxzY5ytmTQNdlJxpjv91RjKzp4vCWTEw
         BbPdfiYDYlARht1A1RNi49vu0+T5MtecfYUWbUlq0NRPOGm34jCJRgOY8KGsaqqCDPe8
         dPkmG2MPkPetcj1Wc7nUoA/RMXv1DyJOc+s9/QV7FxZfb+vMl85/nmNnLij5wLwlPnj3
         j1HcwEGbPYQAvInVIdNjEuM7GPQj4vrKAupenURWOSBO1GvsJusOuTk8YerzSEC+AfiO
         QhPwyhNpURtzANalsBzcSWUKW85l1sKnCQlfLJ2lIMNmNzSdNiLlDtYAB6y/q6BT3koz
         suqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667206; x=1798272006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qO/gJ4T0uio6f5j5gbZOQrpn9ZtVroM6NU1XNCacFm0=;
        b=S8wDGIW4tDPuzGkxTM+GCIFy3fklonVUM/OlgUbZbX7cdIyOlRo3+dC5t1+fygRBN7
         r60j7Y1/UINrZLmtU9r/hvvKv2xyUkLOOcUiKSgf6Ch8AgddbP7ZoJKoFeNiwKeKZDrJ
         SWL3hynD5AOvB3LHVq/u8XmRNcvMHMSg/UqHjiTuDBeqn/bPi944vkXw7MQRv9yrI1U/
         e5OLcQZnHnYjJBz9qB6e/RRWKVrV8uk+nI2rJkzEztuV2fYMQgzf3nn46bKWFOauk+u5
         bo9B9YC83tCm3IejU5yRlm+bDFUxsMuSjmYDOPBcQlbFzPtvp6I1xdmLMXgT03um+6bs
         1HxA==
X-Forwarded-Encrypted: i=1; AL+hErHCa1/95VAP2XVFU0FdzRfzoFftCnYkKf73OBfNFExMv6bZjQZGlKeox/+Kfk+NY5wz/ida0G2Wad2rZbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEETxnKHn7lSwRipZhwzQREp1ztDvCbNrW9+pW8JQ0K5qqZ/36H
	bQidTwQIUcMiYD/UW2oWc8WRTYvdLhQbWYwJrWCLRESMfUlVdwoajXbc7N2oJQgmFw==
X-Gm-Gg: AZFdTZcdfa0ItK4AGlPYJ4pCrDEMNFxBsXLBHMUJzleQ99/Q78ATuUCrj2tFZAWrSPH
	ZEubJr68w5nDlgyayDko1uR3+qeA5gmJ8vFffQ6noIZu8Q09UyMWf833q2s0t/Ec8aOASXcCWF0
	P9asJjZKONbVidHCXaB5k0Vee+tQyDQdTYW8YvGlSMrVni9oLips9cE6LcZa5sKmD/kaeMolxNA
	JGINtN3ukEcfW5SLlsNkb3rdMwPiUTQOdeTqVgOi/FPhT9vBZIx+1DYzI4BopvSUzMhQWMvuiJd
	CkAooS8InRYB7bQpyMEXAZl8KbqAvCXqh1gCTG351pXY/9P4NaOBHIZ4lRTmlv62LHgYL2VXYZ3
	5CcALyo5eJLlFEikl6KXGvoLrpsceaDBa1cfpz+tx6NhYGuUoOzDLDJgGXJXC3EB/rioTbokBhO
	4bH7D6OHU2M/XtYlgnlvLKI4ZsUDf4zfcxpqJK7/6RmsxlzlMtvXyWKkb/JYaNgAOG4h5+sn404
	ILhcfI9kOIxUaT9jZ1RVyIw3Kc5yM4YFhvAhwpO40ayBPCBIy5/sAaLW3RbUlqVF386GIEe4cM4
	JJX2qZ7AWI6/W/uPoDaGntaMon0KkJmOhnCwXpIFtdncCvh+l15HMGcqsxHPral5MFYcQAbxQ3p
	qdHfB0XOGgR0+WtpGcJXTylD8bBRpMcTAdwORDcoeWaDvPWRIVqJZOAbzNzhxS/+fgGeVGOA=
X-Received: by 2002:a05:701a:8149:10b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1c143d2edc0mr1341458c88.0.1797667205684;
        Sat, 19 Dec 2026 00:00:05 -0800 (PST)
Received: from radix ([2600:1700:1153:f:1a31:bfff:fe2b:96d4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm4115316c88.8.2026.12.19.00.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:00:04 -0800 (PST)
Received: from localhost ([127.0.0.1] helo=radix.lan)
	by radix with esmtp (Exim 4.99.1)
	(envelope-from <paulm@paulm.com>)
	id 1xepMJ-0000000B7Lv-2Wr8;
	Sat, 19 Dec 2026 08:00:03 +0000
From: Paul Makepeace <paulm@paulm.com>
To: dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-kernel@vger.kernel.org,
	Paul Makepeace <paulm@paulm.com>
Subject: [PATCH] drm/probe-helper: Prefer probed modes matching the video= interlace flag
Date: Sat, 19 Dec 2026 07:59:04 +0000
Message-ID: <20261219075904.2644897-1-paulm@paulm.com>
X-Mailer: git-send-email 2.53.0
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

drm_helper_probe_add_cmdline_mode() marks the first probed mode whose
width, height and (when given) refresh rate match the video= argument
with DRM_MODE_TYPE_USERDEF. It does not look at the interlace flag, so
a progressive video= mode can mark an interlaced probed mode listed
before the progressive one.

drm_connector_pick_cmdline_mode() returns a USERDEF mode before it
applies its own prefer-progressive rule, so on a pipeline that accepts
the interlaced mode, video=720x480 gets the console, and userspace that
honours USERDEF, 720x480i instead of 720x480p.

Where the pipeline rejects the interlaced mode, the result is a
spurious warning instead. A 4:3 HDMI panel on a Radxa ROCK Pi 4B
(RK3399, dw-hdmi) lists the CEA modes 720x480i (VIC 6, 13.5 MHz with
pixel repetition) before 720x480p (VIC 2); both have a vrefresh of 60.
dw-hdmi rejects double-clocked modes with MODE_BAD, and since the
rejected mode is USERDEF, drm_mode_prune_invalid() warns on every probe
with video=HDMI-A-1:720x480 or video=HDMI-A-1:720x480@60:

  [drm] User-defined mode not supported: "720x480i": 60 13500 720 739 801 858 480 488 494 525 0x60 0x101a

The console still comes up at 720x480p, so the warning is spurious:
the mode the user asked for is supported and in use.

Prefer a probed mode whose interlace flag matches the video= mode, and
accept either when none matches. For a progressive video= mode this is
the rule drm_connector_pick_cmdline_mode() already applies, and the
progressive 720x480 mode is the one marked USERDEF. An interlaced
video= mode now marks an interlaced probed mode ahead of a progressive
one listed before it, and still marks a progressive probed mode when
no interlaced one matches, as before. Nothing changes when no probed
mode matches the resolution.

Tested on the ROCK Pi 4B above with Debian's 6.12.117 kernel, by
building drm_kms_helper out of tree with and without this change and
reloading the display stack with video=HDMI-A-1:720x480: with the
change the warning is gone and fb0 is 720x480; without it the warning
appears and fb0 is also 720x480. The function is the same in
drm-misc-next. Not tested: an interlaced video= mode, and a pipeline
that accepts 720x480i.

I noticed the warning and used Claude Code (Opus 5.5) to trace it
to this function, write the change and this changelog, and build
and run the out-of-tree module test on the board. I reviewed the
code and the test results.

Fixes: ebdc02dd4c4b ("drm: Add DRM_MODE_TYPE_USERDEF flag to probed modes matching a video= argument")
Signed-off-by: Paul Makepeace <paulm@paulm.com>
---
 drivers/gpu/drm/drm_probe_helper.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_probe_helper.c b/drivers/gpu/drm/drm_probe_helper.c
index 856b40f..bc52293 100644
--- a/drivers/gpu/drm/drm_probe_helper.c
+++ b/drivers/gpu/drm/drm_probe_helper.c
@@ -147,12 +147,17 @@ static int drm_helper_probe_add_cmdline_mode(struct drm_connector *connector)
 {
 	struct drm_cmdline_mode *cmdline_mode;
 	struct drm_display_mode *mode;
+	bool match_interlace = true;
 
 	cmdline_mode = &connector->cmdline_mode;
 	if (!cmdline_mode->specified)
 		return 0;
 
-	/* Only add a GTF mode if we find no matching probed modes */
+	/*
+	 * Only create a mode if no probed mode matches. Prefer a probed mode
+	 * whose interlace flag matches the video= mode, then accept either.
+	 */
+again:
 	list_for_each_entry(mode, &connector->probed_modes, head) {
 		if (mode->hdisplay != cmdline_mode->xres ||
 		    mode->vdisplay != cmdline_mode->yres)
@@ -164,11 +169,20 @@ static int drm_helper_probe_add_cmdline_mode(struct drm_connector *connector)
 				continue;
 		}
 
+		if (match_interlace &&
+		    !!(mode->flags & DRM_MODE_FLAG_INTERLACE) != cmdline_mode->interlace)
+			continue;
+
 		/* Mark the matching mode as being preferred by the user */
 		mode->type |= DRM_MODE_TYPE_USERDEF;
 		return 0;
 	}
 
+	if (match_interlace) {
+		match_interlace = false;
+		goto again;
+	}
+
 	mode = drm_mode_create_from_cmdline_mode(connector->dev,
 						 cmdline_mode);
 	if (mode == NULL)
-- 
2.49.0

