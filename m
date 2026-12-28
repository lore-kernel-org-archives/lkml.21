Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798463239;
	b=EAdkINZ7pr6v6He7Nj1ecfiFovsXuoLrykpc2iCTCZ3b7ZXXfEvX7HM0XG5XD7Ak2sCe
	 xKi8miJ7EAong4oyXTrGxrQJxMHu/3TOifSlwrTrmZsRrdyQevVhfosL2Tz7vUjje1ORk
	 3Hyr+fSQrboAZjJLZjkCm2TRLqW943kOTCOszY6qWopb8oP3s+OfTJvHtCUlz283HxYtQ
	 Qy2/Z17jWGgOoJoJ/DBmqiOfe9DfKevW24gZRAQV4cdCcNAdseVJ5X3Fg6qviWfYjT7C1
	 gsA80xbBQ5JHhmiMqHoF3FmcQQsg5OJhWE0XX/N/OtPrWNRn4DPfN+k+QvyjMJuw1jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=N87q7zAKk51jdi+KJoNz87ywg5eUZtHYQJkrbGEAr1o=;
	b=FvYmy+Y6kU0NCnpVlosv0bK+FAIwwPr/OSSP9wxcbbByteOzjJtJKRdm7e8wZ8w67htJ
	 r7v5JQhx1GqqWBicMbnhu+uMin7BSFnMmtTwjVRzQRH8uW9ZogeHyvpG5c+nzGy5iSe4/
	 UdEeNbRoP6QXUuBFJWVHxA8jJMampi3CBWq3PPi/2vvkAolRKFDpuk7yzCenjfHStMBrl
	 5oskL3xP+26vqX0FeLMedVyRF+qzlFtctBiITqKQli5UehCiXrAP/2PIj0rNdASbocP/C
	 Ml1fUie/k0jZUSouhFH0jnZdknMd08syLrDPyNeAcTHWsggsReUfoH4cldqcuCwV5MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTPmlTAE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.73
Received: from mail-lr2-f9.google.com (mail-lr2-f9.google.com [74.125.230.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD57606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD57606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTPmlTAE
Received: by mail-lr2-f9.google.com with SMTP id 38308e7fff4ca-3c260d08c2eso31691761fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:07:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798463237; cv=none;
        d=google.com; s=arc-20260327;
        b=nQ5h0J8UPoWMwL40jAlJ1YZcU8RNeJOnI+cV3B4Ha09kOSKhXn1jNoeAHFF9H1NWX6
         3TAu7LIO/yOaksIW/5ene+xTO94EQKROkFPaXfSYvgwH7l2FR8m0RnzTQEatRiOB5/ac
         jnKO+h5qcs6z3W+/QryZn+Tl63mtMXKExdKk3eyTEedrbwPHo2WAyvGgScgg8Kf7N1jI
         sF2bU7F+Et+UJqplpkiwMymGVwLKyvUP4ABVZqv78zvp80uYIq507YtREsXzemvLKM+F
         Gj2Zxj7EoEZqHzMWId/5aGMj3ukqRjFl3FduRHqaNOilQTHTrhWfm4iaM3eEyWf+CDSL
         JoWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=N87q7zAKk51jdi+KJoNz87ywg5eUZtHYQJkrbGEAr1o=;
        fh=eUNgAimKm95nXpoY61y6qnW2M3YtN66Gm5tsAw9r17Y=;
        b=pjjgggQUP3QX4PLKklPAl+HOlCrPWixPEYVd0CP2+B7Xl4yW0mM4qIOmhd0lch1+Ou
         OXLbYiAljdagNMODMloFe3p7a6qqbdcOBJFU/G6EplUMrHhYKiBLYRxbVgBtrxpNDQAL
         45mWFdsSQXQZUhtvROCrFnnlYQXwt/pJNE43Jq3i2kyup9A+56wN0Q/kML/xBC8aRHBv
         N2gS3KrKgPFovkfNeUk/KB/PZpqweGMPkh2N+K0/OB/3BQGmpL7h7xZGbSI7uMlGKLui
         WXqIjNoDU+ggUVmdMhPGO78v5ouEa25xAsFXGQOgh8XDxaB3kLdo42JW6d10rLADxUkw
         iIDw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798463237; x=1799068037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N87q7zAKk51jdi+KJoNz87ywg5eUZtHYQJkrbGEAr1o=;
        b=UTPmlTAEhH5gnxiyuzVuMh5pHbNTjCZTd0D2HJw1uAGgDLRd0S2TJOGEeULDAfCNAy
         Me7yQd48Pfqqf8kXUea+E4B2V62yN+vSct/AGdoDFE6YIcA1y4i6JivKFL3JRTwKK5yj
         vdV9heMc1Y6w5QfSYssr0tXRaTdnv/XixK8NAjXyyk/nVUBJeRk7BQgJACF6+skibihD
         FwhPHZMUIr644HgYEpVDRlPtSEtS2jLacKyV7jQbUCoeGx3X6YmQ3hXUvc3ABmIEtldI
         J0P81KrfZf6kqNbra7tyP+++u9+DFv/q0/OqhmphEth5zcj6spS2OjdqlxmlRvD1GCH5
         G+bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798463237; x=1799068037;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N87q7zAKk51jdi+KJoNz87ywg5eUZtHYQJkrbGEAr1o=;
        b=cHBN9+C31PA39bJENxQ4rzEjg+5E9GtPgVvWj0tPX8ZWJuMfcDn1wnsVzeV5bVcZY7
         TOF4r0CLWctEmWEZ4D06LY2C5YBteBtw/dj4DLWavM++qbz2rxMrCWhnCwEerOPez0aH
         Q4lK3gaGQZqtBpmvxtc38ihQ/tXCxkuMIrK414zaMuFl8XcAolc9iSF1Jpr7NCVqKpUF
         pDQTZIT3kt5qAi07cREX+sZowtivm7MKsIPu23j1zG/OrE7R7/aMSQ6IDREf6kSiKm1a
         B8CJMKQBTP0ejrBnbDK+TusLcBBvqBdsypBq7e+im7wP07UuZ0T8HpEI3dIcLXJc/HyU
         HZHA==
X-Forwarded-Encrypted: i=1; AL+hErEItqnQBrLXv1f4YpHyaIjMsD/Ew+VH32gG6SZ9yKIB3ptWwluI72hYsV3PTruTSEMGca6q5LreoWBmgxg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvmSIxWkKJttoXZ3fDaORtmfTgBJlTHrZ8NXL85dPhVjClpsJK
	LefbkF+AqwOjvhX3f4UDWEWeq5aDKPu+sAsjwaHfiXLFebg06uff1fCxfUFwW9+aZorbNL3fsiU
	JRK6Kvib5yruzJEh9szCCAMxspj778Tg=
X-Gm-Gg: AZFdTZehH2+ZFpMSFKepOHy/N7oynRK+zUaHKRKgcHtaR+MTpjlaCmxXEr03ACJ7INU
	a2BqIdquBae2gRGOP91KDTJJcIYD84kZ5H6IZ/7mS3/EMw5VHh1zBUIVy9cefUpvLzrmawp9zbh
	hVIz2RjqEbAv/5PKF2X83ggTm2f2D2z2W0lKQp2p/toCuh4WzrIJLRehenVIMH21TR0gwpVy9s9
	BzjAD/jVE8Kkp0uuReZTiWamy9D7WpQWOI3Xc0yyCLK7TdEw6jEbiMbCZVbHfYGWkGXqnfcgilM
	ZMQlWr4DjGfIYDlb1ELq1tVDljH+sTMQuXW3SA3Ms3Vgr7HC7+LSaaySttYdQu3lJtunxRmiTfJ
	OG0za/bQRy/6c1AsvwFYlt3GCzhupF2wdwXp1eZcZYQo3OT3kXy6XdWKWFj5Ls81K3+dE+umAii
	f8VBwaXvTTC3Q0kg==
X-Received: by 2002:a05:6512:3d8d:b0:5c3:8fd0:4b24 with SMTP id
 2adb3069b0e04-5c5a3cff730mr4539113e87.35.1798463236774; Mon, 28 Dec 2026
 05:07:16 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 05:07:16 -0800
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
Date: Mon, 28 Dec 2026 05:07:16 -0800
X-Gm-Features: Aa3M54oO8HRaoGof1mfJetirSinVTAjJ2bVc-ZDTNfuUErhd4V-2yA4-sZyxehs
Message-ID: <CAKoTxXO5ethFFeSagCGaV1Kjh1rHCjH1PequgE6=aMzbqxgk+g@mail.gmail.com>
Subject: [PATCH] drm/pl111: use clipped framebuffer address
To: Linus Walleij <linusw@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The plane check validates the alignment of the framebuffer address and the
update path programs it.  Both use the unclipped source coordinates even
though the plane state has been clipped by
drm_atomic_helper_check_plane_state().

Use drm_fb_dma_get_gem_clipped_addr() in both places.

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/pl111/pl111_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/pl111/pl111_display.c
b/drivers/gpu/drm/pl111/pl111_display.c
index f5fe5c5e0df3..74fafe91edbf 100644
--- a/drivers/gpu/drm/pl111/pl111_display.c
+++ b/drivers/gpu/drm/pl111/pl111_display.c
@@ -117,7 +117,7 @@ static int pl111_plane_helper_atomic_check(struct
drm_plane *plane,
 		return -EINVAL;

 	if (fb) {
-		u32 offset = drm_fb_dma_get_gem_addr(fb, pstate, 0);
+		u32 offset = drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0);

 		/* FB base address must be dword aligned. */
 		if (offset & 3)
@@ -413,7 +413,7 @@ static void
pl111_plane_helper_atomic_update(struct drm_plane *plane,
 	if (!fb)
 		return;

-	u32 addr = drm_fb_dma_get_gem_addr(fb, pstate, 0);
+	u32 addr = drm_fb_dma_get_gem_clipped_addr(fb, pstate, 0);

 	writel(addr, priv->regs + CLCD_UBAS);
 }
-- 
2.98.0
