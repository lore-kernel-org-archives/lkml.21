Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463431;
	b=DwAV9vVnDgb6WS3YayfuGHdVE5UPH4c+Q28oIeaAM93mQqSE3SEW04sH/78srBqsBCL3
	 dq7l2nEGGJbgrfENb9TobM4Ln0wCO+Q9+IDc6VRE09JZUSgRuNMzrgMAuxuw7Li3PhJOp
	 DO19kQ4NU0pLWgLOBEnRoZNpYevNjlEvDMsVUuarm05aceftlz0/uRDfVx9/c+v85Ky7j
	 3TMEAOUvPfb46Ql0CXsC6W0tOEuIK8H69yuBlkBYCLZkAcNPuNUehpyTgsnTfoWfUyuUH
	 jm45B7nsERBKfZ6j4iKKNSne2M2ZL8SLBugX3UOlSAGyoZ5SWUpLd8eZk/nElykS3VQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=CpggKm+k+T8WvH2+tstRBXRXJxdbj2pfAIw0ztZF830=;
	b=p8+wh3Qa0xGxDmQP7yy7jmP0EWijHoQMQ7f9YGrJnXI9phuN9OORRECCYaJ77cnjGj67
	 8dP80Y4CJ2NZmf8cNQCF73fb6tsLDjHbX15Vb1qFkU18PaD9LNc3bN2r1HOe1SjMo/WtM
	 d9KuIhWS7TfXJDWXNNAybCDlYJCMwx4g9r/I5fTN0l0mNjGReu/3F3Y54RGKbUo4gMlxz
	 mSy8tNsxzoRCmL/vOv9l1u1xYF6CzofgJ64hRIHtl8L9hnNu3IrrxavGuGmreOeU/fDat
	 jX9UCa4tf1ozYF1RSFhdl5vqpoZ8/JbPZUX29HJ0YQqea9iHUtMZoVQASeJ/kaC9fRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4DtLLDo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95DE3606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:10:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95DE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4DtLLDo
Received: by mail-lr2-f6.google.com with SMTP id 38308e7fff4ca-3c3ef688f0cso25949501fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:10:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463429; cv=none;
        d=google.com; s=arc-20260327;
        b=jDH2a8CbLDtEvS/qSgS+YEyPSg0EB5EA961fSCffrMfIph3jpUYRsqwzqYUDV0qfg/
         UdQYxsnqoX/FYlK0H4pwAx5Qr4yTWe4FEA5W42KdrRP+docPjKTEB4r/Nvps2Kwf0ZrB
         CSV9bk8NQmrMc9Mvkwd6VeSm2yM6gn+BzyZj4EbKoq+i+NTaeHMYiWCxtOLCdLd+Vp+Z
         wuQeaaKtGMVQqkA326B5jKZ2bw/qQi/Jj4ksQ7BF6h4ci26J9DkjBnwehmvBMjwm5CWV
         TL1U49CFOZoDNWj+WuU/Y0KjRhFlkXhU9E/xw+vOEGkl7eqKgq0f2BWweKv6UrHmmDxn
         KR/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=CpggKm+k+T8WvH2+tstRBXRXJxdbj2pfAIw0ztZF830=;
        fh=8fSNdGSFOiTvYfGRI9xszjBZv+UMgosk03p7CncfEMM=;
        b=E5YTiUMq+u0ugrrGL88ff7yOSBV+OROPNtI3yZrOFDzlMwfI+SUjcln3B70JFDlJkD
         AagVVZ4gKwXo1C47tKYEaQEdjGWVvxT+eAUh2ed4B9s1HNCIFcdk4GGhvdGhVwOM8Gp4
         ZID3cEuRNyofeLp75EOHwClyyTw3x/bytIucWdapSVSAFK/+eIPpjxQ5jP/XdIOfJGVX
         C+Zhs4DINu5rLt/WogBxjV0REl6fU55dQPauiLv6btZFB/xIRNm5LI4F+8EBzPqLul/s
         R3Hp0PEOvFcqQAmdio/OwndDg1wlYja1ZMkzETXhganA8FoQPhOguQips8rH20uZXoWV
         zvuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463429; x=1799068229; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CpggKm+k+T8WvH2+tstRBXRXJxdbj2pfAIw0ztZF830=;
        b=p4DtLLDoqgareWObCr7gAE6awzLJfUqXhN+0YIAA3eqAadgZAY02+b4r5c+udbHPYV
         ikPtXXRVnkdQjwKcE3y8646xamhwuWn1cea7jPu0UL4I8IqJelA22794epTlMSHl53re
         IeE3F55ZjRbj8Wvu42CDEgxEdVAMijqI6zEuazC9mkOhJD/mIxGCeZtxOSFHAZHTngAz
         oQ4bikiq+Hn0mpzNIbrFGqBET2XB21UHYZSSTVTv06YkoKvfD27qTvDv+6navfF6ixD+
         DrMtU/O+9vtbJrX1t8Y4DwqxzUh6gY7So91g8/amtlTqeH/fOb3ReJq80GqFQ0QWPRRC
         Wqyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463429; x=1799068229;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CpggKm+k+T8WvH2+tstRBXRXJxdbj2pfAIw0ztZF830=;
        b=fD5fi6EaVx/F0ipH5q6VMczXVQn71hgmD4ICZHvd7S5yO5/DV5R249S+hl96o2jcl6
         osN55/9kDOzW4mL7iKCkUDCRcKwcn2QeuhIdJlWamWpSZmXJlZAg51hGZJxDtweFJrAj
         YtgY/BM78aBu9Byi9rilJkc1sbdR7Z+ajhVbq/LZNYNzMeFUUlaC65Wr+e0HyhpunnxU
         obuh6nMrzFUg/Ld7BbPzKx74ZU+i2jqZXGY/xveCCLWvAZ3VPAgbSJrXG1tNdtlbz0Qt
         MEV8Uk2ycCCRXHinMJz31rjLviv4KHtRXj5quASuIrbUsW5zQtCs93H/rFaoNGcEgaLm
         31AQ==
X-Forwarded-Encrypted: i=1; AL+hErHJXUB3g5E1bGqeJyxQ2pS8MiOzT4N8EZvA5ZwiIjzT+17VqRLDIwYm2ACUdQGFanotBzGJBwwE7a+DKQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFYdtTaHtxJO4XCW/kOaidhsOmIJsdih/5mTYh5G5YMIWmDw14h
	P2MTN/SWNBTlGpiOIhEy1wVpLg1ZvidAoVGjMjYu42ZQ46m7f809HEDYpojpvOgO5OuXUmsYisx
	OK4LCT2yzmUngHvwm4+2KCpIhuuPx0Fs=
X-Gm-Gg: AZFdTZdHPnjyp9PK8Zhbc6RRLnJZYBC7GXbTa6BQy0eRQHlUY7Pk1eTY73E7iqMCIac
	A7nt0Sab9ltdAoyL/aL0IDdpj4FXRDtJWA8xUZ7NOkyOMq7law6bNasS/LnvBZ6bEMH5DcBCR4r
	6HPIgWF5seqmaRlf81zHx1rBsmwroPmHEt3eNX7qPyvrJu2NZpfFEaitvL/f/Ox+vRqS0uHlPiw
	SIaG0QZcmcjnO0yYbkjB8cWpR6kLzWOZp3IQXaN4Wmp7sHWeAz5uxo/NCkpWFAFbhzo4aGf5LBm
	WKfAzL8IL7eqYcLxjw4AqpiCMPBBJjRnfsieQKMpqLbDtjhGTpT2KQsHJaR+WJeGYe2ExGZSyVD
	dKOPrxYAuTwqvOh01HniSPxaWnwyjgAz6d0F0DzU8paogfMEL2Jq7gZTPFo9NY2H2Bbxzr+48V7
	q08ajv3+b6IExhvA==
X-Received: by 2002:a2e:be11:0:b0:3c5:475a:aab9 with SMTP id
 38308e7fff4ca-3c5475aacfbmr25511601fa.27.1798463428484; Mon, 28 Dec 2026
 05:10:28 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 07:10:27 -0600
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
Date: Mon, 28 Dec 2026 07:10:27 -0600
X-Gm-Features: Aa3M54ouydyG0S9HDfP_mjTOwRdJpsXCwcwwFvizSG_wMYvUejY5vzBX10cGL-o
Message-ID: <CAKoTxXM+uV8KkGA5=__s5jgRGRS-shp1Huq6_RS6wc7RkgvT0A@mail.gmail.com>
Subject: [PATCH] drm/tve200: use clipped framebuffer address
To: Linus Walleij <linusw@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Use drm_fb_dma_get_gem_clipped_addr() for the framebuffer address checks
and plane update.  This makes scanout start at the visible portion
selected by drm_atomic_helper_check_plane_state() for all planes.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/tve200/tve200_display.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/tve200/tve200_display.c
b/drivers/gpu/drm/tve200/tve200_display.c
index 7eb2b01fb501..4f345b99a86e 100644
--- a/drivers/gpu/drm/tve200/tve200_display.c
+++ b/drivers/gpu/drm/tve200/tve200_display.c
@@ -113,7 +113,7 @@ static int tve200_plane_helper_atomic_check(struct
drm_plane *plane,
 	}

 	if (fb) {
-		u32 offset = drm_fb_dma_get_gem_addr(fb, pstate, 0);
+		u32 offset = drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0);

 		/* FB base address must be dword aligned. */
 		if (offset & 3) {
@@ -152,14 +152,14 @@ static void
tve200_plane_helper_atomic_update(struct drm_plane *plane,
 		return;

 	/* For RGB, the Y component is used as base address */
-	writel(drm_fb_dma_get_gem_addr(fb, pstate, 0),
+	writel(drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0),
 	       priv->regs + TVE200_Y_FRAME_BASE_ADDR);

 	/* For three plane YUV we need two more addresses */
 	if (fb->format->format == DRM_FORMAT_YUV420) {
-		writel(drm_fb_dma_get_gem_addr(fb, pstate, 1),
+		writel(drm_fb_dma_get_gem_clipped_addr(fb, pstate, 1),
 		       priv->regs + TVE200_U_FRAME_BASE_ADDR);
-		writel(drm_fb_dma_get_gem_addr(fb, pstate, 2),
+		writel(drm_fb_dma_get_gem_clipped_addr(fb, pstate, 2),
 		       priv->regs + TVE200_V_FRAME_BASE_ADDR);
 	}
 }
-- 
2.98.0
