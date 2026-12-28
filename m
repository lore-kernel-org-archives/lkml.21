Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462112;
	b=akJkD+H0UR47HNA49mtXox1fkwj/VyFVSnEWmlPFTkOK5Tq+J29Wo6zaScDTwkXrNzB0
	 GQooyCOH4xlfBwOFUGW+J7ypujdTm1SeGhN+fOmx0eW4X+X4M4JvdI7kUVm9sm60chFuF
	 FBRwKUWMk8mR+gRU+U5MSnEMLwfFqHya89m7HNLieDS5QizpeH+GNWe2d77G/gzdYF2la
	 5m0Z/++xLOIfV/8A2prPuQ64Ez0CF8YOnAQfzKjW3YQU20d9OIjD34NzCN3SE7B4FrKsw
	 LS1zEXKqxq68etPt600H2Ey8E/udFDJF2mN/4ScrCV6MNgK26uiZqbC766adCxxeZ3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=6VhhgyaijfFQ8bhLGf+abWE3r2cWh0I29TNrpnGOi2Q=;
	b=NJiIY8e/eMeodcVp8qC+01QHHNWSuasS+7rdA1w3yqmUp97+krrCnc0FgXHnD1VjqT7j
	 sL/M3j9G//uYKp+lkg4Oi6Ssut0PFh3W7oOradQQsXGAHKll0z4MOofAlSqwGsWqU9I2r
	 /cDPm/dB5XUNHstS3YsXxqrBeGgadDVYRjlrYVeUWki2NKiPNDlBS7R4Fx/8vLKpI5Oke
	 aBbK1sUtWcBgFX16ifIvTPUGSRQHRI6JtcxzFZoYp25cbY4x0i/3g842tN9uiEPj+BdkR
	 UHqIJW7qkyXyFe32vk8zTJqqLbiQ1h6bERaRu5Wl6smKbSp6npVjyPUQfhwkaqPyGdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TREIqatD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55973606A6BE
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55973606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TREIqatD
Received: by mail-lr2-f6.google.com with SMTP id 38308e7fff4ca-3c3ef688f0cso25875741fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:48:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462108; cv=none;
        d=google.com; s=arc-20260327;
        b=K0TNKIHgSS1f2Qkz1FFM9bhINUhcN6HFZpZjX9G4suLHA6QqN7f5b+ejXfSw1W9FvR
         LZltxufIkGZHf7Js91+HvsoxdQiJAfTyd6itMzGjr9VXq+eJccZXAElGzCFhcvF/FDHF
         Sc5/lVeFmQA6Quj02BQaKWHh2odXvvl43ikFWl8N47JRcEyeAJeoPgXgdA0siuCqJjPb
         LPX3HC+DahHVRDweJGLry2tgRSRR+c8osVTn2V4I9DEBTQT0GwfKkLM7g7b+5LSjhu9X
         bNb4khqIIoLX1Sn19lCYr6/XfNPvvV8IJLSQkkZ03r6gH4mqzxAQs6DGxx/Wf/T/LVsr
         OAMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=6VhhgyaijfFQ8bhLGf+abWE3r2cWh0I29TNrpnGOi2Q=;
        fh=UT/DceegtuXYQ6seIkFnjKqLw93DRVlvdndOWuDQiEo=;
        b=ofNjhO/NrNpvydmGQdWZ0/GprWExZSVrx/c8Q7aJPdzgcDWn4ONws+dondvj4MFYXm
         4eKSDlyA4TnC2uw9EHXxaLeSAHBWwmBvU+vp0VbVwZZeqr/zfkKAMpiorAaUG7VRotVU
         Xa2ltMHaWC64+yxGTmuMHRSpLzga5HtXcnmaqZmtpwVgFNYYL9QWaiHMDmSDfWx3fJqy
         LZAISrYxBm1VH9Zd/Tm5UXYWj+rXMsEKfdrUcSz70f5ckwMeMn+0oocGVXzGLfs+kb9a
         2T44/tKwQo5vdjGPnFW6Va3ybDIugh81Gt6eV3IhZnb5M4yX4oabZPTJHppKkXEePayD
         WWWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462108; x=1799066908; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6VhhgyaijfFQ8bhLGf+abWE3r2cWh0I29TNrpnGOi2Q=;
        b=TREIqatDycD0kF+CcVpXpfGGNeAxRAPuoayIYJth22gOvwjga5dxLtxDvMyV7yp/DW
         whNR1Lk/J4YK7G/+swVCEtqOjlqS18Ldl9ovYUaZWrrWOqJKA9STQj4iyK2IPbG8QsVi
         WQaDhgOmn2esKiBU/TKxtIL+LzidcbQfCtri/LQ+WpaUF/ON8cIAvXRfrk/D87VG1HOu
         OkQj0Y4WbHZnlQ8IwmzZ4PIfusx2kUSrKXMvMZbB4dgUu5QK8WeE79MdbApW5Dp85EBp
         54jKW3YluXfT5o6ANZqA1Acrtv4lY9dzNGjxJkUGxZ2GGEM0gnV36qO2yvveDMfc4Rlk
         W3Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462108; x=1799066908;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6VhhgyaijfFQ8bhLGf+abWE3r2cWh0I29TNrpnGOi2Q=;
        b=Vw0YnEWHdwVMkXUFDVVBPfJGw4hBaWPYuFWUqKMgDXP1wEzQGumjO2Ef8vRkF+rgYB
         wyWAvjBYPIwNzO5g5fKYvc1gOoMgqqgMkzGSu2ihhlDhKFUvwcjuMIgHHIJrgB4O+qOZ
         51Iel4KYxiQY3XCrq4mAgbpYioFGRe3aCgrmGj7AlrwmhRzEzLwbLi9T9kV9Yo5ZaxW/
         uYnpVdzKGmRj74ElCOFvQ6lkanDZJzYLbGycg21Jo1gu8YRID69RS1mA0XftM4qNChyU
         dZvICWcQZxaXe41WcBUZR36XYBHKXwwDro/jqwdSmH5u9/Mr+XrDJSRXJeYi8NfqHydE
         y+gw==
X-Forwarded-Encrypted: i=1; AL+hErHYXrLOtGOdjT390Mtm0G5+syKsg3rLPSRC/JNQ1qDqE7cLAMn3jEek83nXBFbVlRUljOLd104DhYgANG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHexTw6czs0nfFRPW3BiwSnO49czLK0lnTGIjRbzPCc1brNJ6Ji
	7FJm4DdhEFbnWqrE6TdteJbwf5YR2DnJoh/bzlAZGE/RrkI5L20x3JJlJQkr7DxxutpV7eg3/6s
	+jCaDsRMoj15QyPIfPcbAx03JoUzw4Jb9tosqGx5/SftVHV0=
X-Gm-Gg: AZFdTZcxm248LurNCCSE0fF3gozMYZ1gduCbgs8wqyl2xd0KQdLL80Hvk18jH1OVB0x
	ew2SLoE2QbYwiNPcc9lGEeuV7pQtLl1r3n2WDFsQjIgazH5k2F/aJD/6/3vzXkXrfkBKaL098xZ
	vEtAEIGhVRr9wAgd9+Gr2gXlhTNescI+r7vFp/TMb63j+cZsHPs7iarnTpGKs2U6TRiqgrn/KhE
	ny/lgiBk7DIefhBv6lfaz3M5uj+GALVArE6okq1inICfV5jt0Wv1z4t/f0mHx38JDkCikaI5LFJ
	dmOWTQFfKYUXfeaXjhPw+wZdNUWlEt6X30mCLImHOrusf1DrQlNTEvBypwN8WZA93ycneqoL0d/
	fC4muShPNu2zK/rAnsJEQ+1a52a4oULZvTz61gXFSZkI16l2sDUVAIK9GW1z9fw44iG9ntGyc0K
	XbQYPp5iJwbl2f+w==
X-Received: by 2002:a05:6512:3c95:b0:5c5:cf8a:b102 with SMTP id
 2adb3069b0e04-5c5cf8ab477mr2479214e87.65.1798462108184; Mon, 28 Dec 2026
 04:48:28 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:48:27 -0800
From: Bingxian Yan <yanbingxian86@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 04:48:27 -0800
X-Gm-Features: Aa3M54qB6Qm39YoEnPfNyturqQjOqrM8d3a07VX5BvLKdOxmcHnLiyVLnGW68e0
Message-ID: <CAKoTxXPWPjneBuwVoeD3Pp073H0BGhzjxTBXfXAeY3a-MAK4zQ@mail.gmail.com>
Subject: [PATCH] drm/mcde: use clipped framebuffer address
To: Linus Walleij <linusw@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The driver relies on the clipped source coordinates from
drm_atomic_helper_check_plane_state(), but obtains the framebuffer address
from the unclipped coordinates.  Use the clipped variant in the atomic
check and atomic flush paths.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mcde/mcde_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mcde/mcde_display.c
b/drivers/gpu/drm/mcde/mcde_display.c
index 57305fdbcdcc..b630289dabbd 100644
--- a/drivers/gpu/drm/mcde/mcde_display.c
+++ b/drivers/gpu/drm/mcde/mcde_display.c
@@ -187,7 +187,7 @@ static int mcde_plane_helper_atomic_check(struct
drm_plane *plane,

 	mode = &cstate->mode;

-	u32 offset = drm_fb_dma_get_gem_addr(fb, pstate, 0);
+	u32 offset = drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0);

 	/* FB base address must be dword aligned. */
 	if (offset & 3) {
@@ -1413,7 +1413,7 @@ static void
mcde_plane_helper_atomic_update(struct drm_plane *plane,
 	 * from the DRM core before the display is enabled.
 	 */
 	if (fb) {
-		mcde_set_extsrc(mcde, drm_fb_dma_get_gem_addr(fb, pstate, 0));
+		mcde_set_extsrc(mcde, drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0));
 		dev_info_once(mcde->dev, "first update of display contents\n");
 	} else {
 		/*
-- 
2.98.0
