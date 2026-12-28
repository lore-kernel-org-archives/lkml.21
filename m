Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462299;
	b=Kv1rJ81/FNj1lxkCGKrpZlYRX+9dDn61wSdd2REW4/XgS6+O3StQIfqYIMhIiiebrQV0
	 +n/HH5um3X9nexy0dqf4e3Bl6BGBl7InQv8dqyBmnRq6LQxuiTJukm0K8fUWjH16ybVGl
	 H6cmzaFL1U+JMZob0Z6ZtYzkedIVP0PB/lDc2Xsv6iEDIwBTCTdeYNHf6VMHbwiZXuc6J
	 xkADnj9r4VuwH56ivI+VjVJivuaYBE+3Lv28kUozZn8Jaj9mco7qhtjhidtcg9tonqyvs
	 mUTuZ+iiVi1bsNGH60ir+H8SjjPF3M9bF38SkpmrwbdqWwznOD4IhL0HOlbY3DOpBIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
	b=4MMgRChv7oFTcvgNsburCsod/i6Gt5EqxdiJTjbpPlaVUhfKb5W0Jz14FKdMfQe5/hdM
	 db0OgXzqAQoto2JH42aVsCrbY0jGTD6E9uL2nE/4bYKbh/Dhrl0jUDs7+AGE4Mnt7Zwqu
	 wyfQc2Ba6AnmphguL/9q3BC4FaRtfYRHajCwhnCAgGFJuQBsWbgMRBfPqeH8IPwv0geA0
	 89GtdJmDq4H8OWA5Ctdn/a1jwyjnKokfKH2Wh2nezhxwEqsbQ6kJVah2dWHDpZfBYjMhy
	 e1rlE1qAUOhxkfAAg3Dw7B4+B2ZrZ0XY2+JhCpYsYlCcjFm5n6IOahUYTCBVxTCDYTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4AJHpjx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.66
Received: from mail-lr2-f2.google.com (mail-lr2-f2.google.com [74.125.230.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E615606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E615606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b4AJHpjx
Received: by mail-lr2-f2.google.com with SMTP id 38308e7fff4ca-3b01baa85f2so37284091fa.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:51:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462297; cv=none;
        d=google.com; s=arc-20260327;
        b=I7WpkjUSY6V9pB303gDWije22YYSm6WIs4t6f+J2m/fVGtLNscDnHtKdLuHvmLu9TI
         iy+9KqDNYTNzpBNZ3zKUM5bjdC/V6k2Nzwm+HUKTF4qxowptbpldYzcqzs3ptBZSvWg3
         tzJpZx5s3MF7OGSxbMoWb3bXFMrKIBXjv9A5u9y1cksqrs9tLBrup9H9BfDP0C+S6CsY
         TyvrB/RHASt75V/AqRsRYTp6KHC/0G4hd0F1SXF7CqwTKnPN75b8vooMhRz9v3PUyID+
         GXkud4/v9XkS5INH7vuUAso861/duhuD7PmlunOsV12eghKkPItWce5O3jHID7n4VrnY
         I+ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        fh=pZoowg0Fr28I3s7zc61BvwQFiOSyhSD9kJVq8LVchIc=;
        b=gziLIDod7LaiO0I32Yq+pjiCO71ynqjQ1IpkL66xHdEigvLoQWEaa3ab0tWJhW/5qD
         HH+CgsV67Owob+cSNT+rGgOpbrHbLA29mgTbK0qaa1K5TuApv3ZK+sG/bpUUxhxE8QZZ
         ok9CjHeLbNd2BXL35wOMhdOj56kHC2cxNBlpersDSlyjplX/Sut3Hy2dy9miijfOCsrn
         KJL6XfQ8JaDgQMe26eUb6ScPLQYyoV0DnCAGTs896M+ph5jZxG92J7g57ClnbEqPm4JR
         uNNcpk1Zesc5qESVmchNI7cK4QdiYBClxMxarxL4pnKX6YBxHokbvQedUACENjiINUmw
         nTkg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462297; x=1799067097; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        b=b4AJHpjxL5I2XX/1ZCQm5QWHFWhdJwc9FNltLE/KTtwQZgQTT2F7cW5FKG0truZqJR
         +lya5ZeqoZEt3gnfItHVBT5t8Bal0AbfP8pmVAVz5yZkQ/J/l5MBjdj8MQQs+axgNIrq
         m3wPUAiu5+aGoSeQL0Oo9n9dM69dFAYIiuiuvUeSq/870kJ5QaMr9rhMjhHDy5YplFuU
         x+4UIBYygzeGfkNK2aA7O4p9DUsGlNKI04ZgBinRwBpI0ri57XiPDm/LVkbuL6+O1nck
         0w9nWfqf3pUGWEAIseNtGLbHMlYllE8dsAUdinIuzDFScHnlHECgkzIarXXuiW0T/lZs
         Nnzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462297; x=1799067097;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UlM1VoKxm2gTuOvoZ7xfH4ppFsGcwEMr9Z/ZgvGgBls=;
        b=FkDUNNVfmRLTS0VJ/GDYeZzzn8Io4DfA5WzhRjx0m/KImMJtEqPLEXLXHfZkCoDRaX
         CV7uy/VtXhGsaYVeVWlAD2B8kXZCp/jXyFUq6WnCvj1kIwK/mk5I30ORgvXfMB9Nkqhq
         Qm5zrVjEZR8Pljk/+xr86BwKLRU46OOfzrcHXVMivQflpPz68QcX4s6skWXtpbeOZiyh
         au2UYBGuaij7bHA5kgptaENemTijbJtcohw+5bdYtNXZBvpUoHoHP3ID7vAspM8RssWq
         cJ7hsnGvQvCdQvCrasnw0YMkPkxOBQkQNpAhZ0MuFapiocdmnISm/TK4AmE6Qx52adQZ
         puSw==
X-Forwarded-Encrypted: i=1; AL+hErH7ebOEPzP0JrFRa7/qFx7qxEVKPNJfS3EBt+Bc/uxUNHMkEOZVBwHURtxPwUkD5RRaGoT7riNornpbn3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyglUE8McmRM/XbfIo4XAzEPIy0NBdnwVNJn8dvrIjMf+vnoPF
	u0W16i1uO21WO08jMjiEhoDKX49mmcbrZQuP6+THd8KPdKjcOUwxKH3rcprE4hLFVotGAOyS2oQ
	r47Lev3cJELX4lTr1n2aZ0/7m9di2VE6q/1TSiSXpxeDK0Kk=
X-Gm-Gg: AZFdTZeLUm72WqyjQUDiOOeoMrPadjKrZqBprleF5EfLJ+t/a4trdS9aRuyMO18MrM9
	PqilNt9jnkWtp5W2j4iMyDRiP6/7mE45M+LrBGZcc0jxgsucj4QtX/VQzqDaxULySRIRfgWTXiw
	RtqMyOg845PPL+rozT6IINkX0r/FMxH/LWs0af21ydrBUr0R5QjON+ed91XwZ3KejLY1MMlNgLm
	HpNLtgjN5whHkI1BVss5rZmQKRZMdrWI67xv2xxA5kBgp5WAqmoUv4BUylPvMOqREuySvRz4gjv
	yv7iNEnwg6R2gCMUjVEFGBM5eukTHs/0oZUvrEC5vc6KH/EoWbV2ofvBrvjJbqTyY5UGd0XMbpR
	0W5iRAHIyO1OqpzDby1fytZcN+12/IHgdTJJ3OZp2QLs518Hrs4UkBlnE/Adl66BU8L2PR7mF74
	n2lMV/I+FFbaBoow==
X-Received: by 2002:a05:6512:3b08:b0:5c5:76b7:da0c with SMTP id
 2adb3069b0e04-5c5a3d2c499mr4055169e87.47.1798462297371; Mon, 28 Dec 2026
 04:51:37 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:51:37 -0800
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
Date: Mon, 28 Dec 2026 04:51:37 -0800
X-Gm-Features: Aa3M54rYHe8PPWyOOPG6uPnH89cxz1saReg9Me5uT6u8Y6Q8GRYTHJv6VBvbdaU
Message-ID: <CAKoTxXN0ms7V5uR1ML8WhAOfX=L2Cz-N8s46pSKa5-pGEnKeZQ@mail.gmail.com>
Subject: [PATCH] drm/lcdif: use clipped framebuffer address
To: Marek Vasut <marex@denx.de>, Stefan Agner <stefan@agner.ch>
Cc: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Use drm_fb_dma_get_gem_clipped_addr() for the initial and subsequent
framebuffer addresses so the address matches the source rectangle clipped
by drm_atomic_helper_check_plane_state().

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/mxsfb/lcdif_kms.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/mxsfb/lcdif_kms.c
b/drivers/gpu/drm/mxsfb/lcdif_kms.c
index c67f58a408d0..b43049f1697a 100644
--- a/drivers/gpu/drm/mxsfb/lcdif_kms.c
+++ b/drivers/gpu/drm/mxsfb/lcdif_kms.c
@@ -555,7 +555,7 @@ static void lcdif_crtc_atomic_enable(struct drm_crtc *crtc,
 	lcdif_crtc_mode_set_nofb(new_cstate, new_pstate);

 	/* Write cur_buf as well to avoid an initial corrupt frame */
-	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	paddr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
 		       lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
@@ -697,7 +697,7 @@ static void
lcdif_plane_primary_atomic_update(struct drm_plane *plane,
 									    plane);
 	dma_addr_t paddr;

-	paddr = drm_fb_dma_get_gem_addr(new_pstate->fb, new_pstate, 0);
+	paddr = drm_fb_dma_get_gem_clipped_addr(new_pstate->fb, new_pstate, 0);
 	if (paddr) {
 		writel(lower_32_bits(paddr),
 		       lcdif->base + LCDC_V8_CTRLDESCL_LOW0_4);
-- 
2.98.0
