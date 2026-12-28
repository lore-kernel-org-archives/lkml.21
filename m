Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463052;
	b=mHDnyVq5g0AYCOMbncN08owjvMhw11tN47/YUPQ1B+b5dCWaQFoZfH6JbTxmzIbAAmXW
	 r4hZ2AQtDGYIgGR34jAW7a+eedB1WNbfBUox/G6z6idWpp/26NBLBct5lpOgxXjIRnIsh
	 8z+IH16YsyQAzeDcSTOwYd4Wrp1JTh0JnfsbpW95FlCKziwFO1Brc/V6oyA9Y8Cgqqaa4
	 xRnfjW+pBtPJw6fHh4lEH56gWLe7rtSJ6E/oVFTouZCCO+lG+uhBfpdmegh1pl3S0mLa5
	 osK8jDzg/VWJUT49X1aklKGxTJIghG+/PQi3DmKttlZ6duIEnEBz0JCRtk3VJmaclxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
	b=M+h0i2gOi5Ws4PfNLUOrSJoi6sUAqo+Vln8dhnS3Ks4alAbUGpsfPsJv6R02hAXKf0Xk
	 ttJY9+moPngXuOdZc6K3LjhYcoJjaYzMWVIyYd6jgqh6K0LEewjHt0VdAcarJ4dy6V6pe
	 PoQYXVLanjy3HHD2BABhdqYHs1qAIgwbzO106pTtXjyM7CK7QmV4XQ4TzwP4JtMlsvXlj
	 LYMApbtg1PBl0kaUL1VypGEbKPRA6T8b377EnYXqDqB2HBmIcek9hIHPDvsnpnVsVI2+I
	 9vi85uGv5ORfM9XU3sejgK3U0Efsoq4K6gmF6o1GYiBz06MLCIepAZS1Yg5hKOxZKpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uxag1F9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.69
Received: from mail-lr2-f5.google.com (mail-lr2-f5.google.com [74.125.230.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90E0D606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90E0D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uxag1F9f
Received: by mail-lr2-f5.google.com with SMTP id 38308e7fff4ca-3c81b62f0e4so9984631fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:04:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463050; cv=none;
        d=google.com; s=arc-20260327;
        b=la/KhEjk888qweEQlaUYny+a+s2OGvceWP56gE0xcHlMaISfR6/NS3zOE+cGgigh7b
         n5tI+mLsFjZaBkR6yzLR5KmyHIbV7UX1MKacSj7yWHikL4Beqpn3vbOiNrp9e8IZp33R
         A/exnHH0XDdWgAG+fZWHK9wo7vtCdfjw9rhvUksV2sfupuxPfAw5aZ2dH5m7DVx+DYoR
         xcrdO4QBPd/97g46RZ4ZtkKnQI0pfjLwveFoEdvSEtDauBYKBhk5yDQ1X2pwKl12ZeKS
         8XSEY+lMlFF5pXwQGtRFzESt++x5+NOuNeLTm9BC7RWN14txGSx4uTsINErjsioyIOq0
         SNDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        fh=7eYgGi/N+jsvBZXMXKeyOBS5nY2kR4MF2cSTjg5YhCM=;
        b=Y7I0l98lmYfn2DYl5lRqzSveLazTHbx2E1F5uMAp/5C4tuu5Pgh3svbiBxHKbeBweQ
         6RcKv4k3cbTUtADCE1jM36X5dVqxoWg7lDXZ82P/QQabsSDszXvo3FQh+JITpPgE/y0I
         E42Sb9LwXvQH2nnfOYbbkOUckdHiAUVL+XmjxCyZQvxqtBdoQbtGKZJVl0OWsBACDYOo
         F5y6XvWmwhJ6vVrOPP2yk2snUgdG03GFNOnH8rtqdeTEXLVJVcqutmPGely9bt3kbSVP
         lugAL/Wu9Ik0LPIAXA5kKGO1eeWP2Q+Ey97PKegjxKOY3T2/miBlXzCxSlUp5pohKfB3
         LkTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463050; x=1799067850; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        b=Uxag1F9fSoNyY25ucq3lQH2AN8h7ToPXfTWRzRN116mHZHA4LdJBTPtKVll6ZyETHb
         jB3d5oBaxU6CfBepmewQ95abteccHDjQsxPXNQhEeAakby7E4MK3tcJ74E5014tEf9QI
         c6nk8iOamZfVUB15zSaGbnwL1/hXa4jXSRJZsS3hT4hKbGLSExIoctz7yb1ZjcUIlH8K
         yNx87fLyrbYMhet/UJMgJGdgMEKYpefQyN262J5hvW6inRF05kZWunccywax3DFofYQQ
         Ev2/lDv0Lnd6iWV9VhOskwK873a7srCstoxE2rQFhfBDP2V1B5HdA19HJ/LrHVciuZwj
         zBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463050; x=1799067850;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7xYZAN8+Dgp7rPAz1wvMxghyZmCWhYN3+8D0rMiOQJg=;
        b=X+H7E/s1/5+gn7Up8pXUbfv9PN2XXUjIg255GO5cPkWab/u9+SdgZiQNfEidDPRaYU
         lmeuUEtbXTlvGlBX+WDA52oZMnZCjS/M3HYfBt7i1ZkOD3ajL9pMVat8SH4VBpmj105w
         OSMfSGeq1iMhO16FwOTj+oiv9/d7LHDEiQclaxPF04XiEeGCTDi4FvzK8YsLYqIxNo8o
         ZKhYOJo0/jvU89vePFRnSIHb2pg7qQQBMezdll5qGC2aZZy0tn8Y1fHpPhl4asV1/uf4
         mRedwmDVZq7beWr+R9uz4zLaa7egGF570dmVS462EH3XsLJ5bnYmFUyVpEBK7bLwUHld
         O4mg==
X-Forwarded-Encrypted: i=1; AL+hErF4XAYEnKtUSt1CgZJELbtuaOPjhRWY1FEiuOMowcsmj22a0I5Pq5+O44zoJEJvIwhOeJXsZlp03vikZrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkmbXqdsnmBZezXBumW+f8oA/btF9UJ5cPObjgDr5DpZHBoYPp
	N/1M8RWXku9yGw/3PqT5mrvaFqaMxBYfluX95WT0Lv4oOMFTSep3bshwyYQ7y3aWFfpLzIizWQ9
	R3IoodH03zYF+mgAbg5r3HhUP7n+GahA=
X-Gm-Gg: AZFdTZcYvgzqS3QVum22pW6XkBhuEoPxRzkMpNTpRE8Jyx6ndlkCI/HrrrMzrvudeS1
	lPvlxY70MFR3w62noxHa+KjhezO9ufW2El8oQyfFcl9PzKEO3o4rZ9m9SfLh252AS9gl/i545hb
	UFrTX2fqiYD6ERWEBSKfDwhypcvJc3EHH71IkjxcjbvTim22qHHTpwwvzpyJ5TVBaCOtMb4z2Kw
	8n70g8Z+hA/yCSzYN3bm4TTkVKIAQYrHrQCLHF79KBUCuCYsJjI9HaTIgCUNi1dnD3cyUdHL8qC
	ra08A2dwhIKaVGLSkDqzSBv9vgO9/q9oHUNVLcgT0mlTMAvvlkbN0NvHiXdYgKsDsoexL8ORjlZ
	wKqQBqjM6MDPQLbYBD3zsEdgaG9ZL3jcrDlQrC1/BP1vKHzA7BaEmjTGMw2W5Msky/qIxGYP2hI
	4MQy6p+7+upJNep+igTKUIo/6ZfYrvwsCZ9cQ=
X-Received: by 2002:a05:6512:10d1:b0:5c1:7da5:7171 with SMTP id
 2adb3069b0e04-5c5a40135b5mr5113080e87.56.1798463049373; Mon, 28 Dec 2026
 05:04:09 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:04:07 -0800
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
Date: Mon, 28 Dec 2026 05:04:07 -0800
X-Gm-Features: Aa3M54pcHb4-V6rttI9ApcBQbZUFJ8ORbWlL06S4FCbjvDab3nIyPIablqXFe34
Message-ID: <CAKoTxXOsAVPh6jnQ47y80PZJzS4-PxOos+NWfPuzf-OFsfSHPw@mail.gmail.com>
Subject: [PATCH] drm/mxsfb: use clipped framebuffer address
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Use drm_fb_dma_get_gem_clipped_addr() for the primary and overlay planes,
so scanout starts at the clipped source rectangle when the requested
plane extends beyond the CRTC.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mxsfb/mxsfb_kms.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
index bbc2a2df9f16..166d873419ec 100644
--- a/drivers/gpu/drm/mxsfb/mxsfb_kms.c
+++ b/drivers/gpu/drm/mxsfb/mxsfb_kms.c
@@ -401,7 +401,7 @@ static void mxsfb_crtc_atomic_enable(struct drm_crtc *crtc,
 	mxsfb_crtc_mode_set_nofb(mxsfb, bridge_state, bus_format);

 	/* Write cur_buf as well to avoid an initial corrupt frame */
-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (dma_addr) {
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->cur_buf);
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->next_buf);
@@ -556,7 +556,7 @@ static void
mxsfb_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t dma_addr;

-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (dma_addr)
 		writel(dma_addr, mxsfb->base + mxsfb->devdata->next_buf);
 }
@@ -572,7 +572,7 @@ static void
mxsfb_plane_overlay_atomic_update(struct drm_plane *plane,
 	dma_addr_t dma_addr;
 	u32 ctrl;

-	dma_addr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	dma_addr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (!dma_addr) {
 		writel(0, mxsfb->base + LCDC_AS_CTRL);
 		return;
-- 
2.98.0
