Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798461921;
	b=iR+fjPGL6QBsMiY7B0NabwTM8dQWdtQIwUun81ihRsdOLhxUJdo1XgDUCUyy8XNYzLx1
	 h+qBcnugxW7kePeotqj16YZfGPwU/HolWXdE9rwNfU1ahKcfVPHM5QYo4ojad6sXA348j
	 050XEwVUaa4YOnahpvRBrkN/Db8v1cVIo1hIVaQq80d7iu/eYt1NYakxlPU3s94pP2oCF
	 sJrJWFROe5YN5K2zGTEDmYfeQh98rG506Wpqkg2I0HJjSs7vkkl+/lUPkejoteHofGy2h
	 RzOpueqgkPz0VagJanb/wej++3y5OTGyZYUWYkvRCjaw9s2vlly2xll7fNBtX1fy8Ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798461921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
	b=exgrrCUUAHZwVlUcY7UFwcQF19n/tkbuUBXofz4C+3c5jh/7SycTylyPA7Qc7Z3vA5PA
	 LnOC6Mdg+3jIiRIrenXxPO7AdQFZLiKcwzd35x3NCAlYEdTuqKT1eVpkO21cE6gIDx+ba
	 YzT80LwH9gd09e1fscMzeOYIVeYfqd4AVZGKAO6oHCstAjWCkxgtkOeTMEABpFRC1nPi9
	 w8lPjQQPRpQrM/lBfyt2oX/Jr9bkEJPx/3mPRXER5N78rmTerO+b9ipYfuQJOYVGVmQKq
	 7uCSXIeGQkMiFqPkhA3559nUvmpL39hNJn0pJ9RO1ylGfVtHTKzcDYh2weBdBFB7gPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIIp60eb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.70
Received: from mail-lr2-f6.google.com (mail-lr2-f6.google.com [74.125.230.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F87606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87F87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIIp60eb
Received: by mail-lr2-f6.google.com with SMTP id 38308e7fff4ca-3c2b628d437so32416041fa.0
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:45:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798461920; cv=none;
        d=google.com; s=arc-20260327;
        b=fbZGchzAA1RS+d2EH9B5UjMGYVakOGSZ2awj8m0XycsKWlSdiZ8fTPCRULy/ztLHxe
         6qLUEhqENifBBurE74cbUxvMKUU4oTuk4L97rbtBAVNFyxXqs+7ba/FoZnqQ75pixugO
         90JK09wQGRuknoS04Ohvt+Cmv15eH4M2WhOn5rC6R3FA9dtTEKmVnlQPJOf1AqX883Uc
         FTOkpk57OPZ9I4CRCKNNAs9JZXaEdMVdB2X6xAbTdZrVXdzxKeD+6tvJuBQrqRjnV2Wy
         5VV5F1L3UYowlzi9/OIYTEN2D/tHkfSIk0H7ELujUGkGbbQO4E8n6ve3cCMLmA/WJ/Ps
         9CuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        fh=SiRWc4ON8zOjo7STiGwmzJT6J6+PyoNg0tuRMpzgGHU=;
        b=LEdKDBl+ubiJGwSiI2xNiT5Ga05eQZrT6UmjN0yX2BzKKOq6Wojg9wnNlMAPr7SIL5
         41Ohb3Wtp+WYRKD8c4W0KSpGRgzjnu/ffYjuz+VdCQqC2vENzwdEpssOfbNfDswS7bO7
         USIXGeMeKn8gxuMJx8nh7RAutvyEnJMCqm2Qk06IY7t8FoFuIG/mClByeApNMrYCnIPh
         mnSb6X+Zic7rgOh935MqautW5I3x6WfV9u6vW5Kb96dVmXTn9aCGkfwUrHzit3g6avuQ
         wJU5F4y1nv5osEGGQC3fNfzY1hUTl5VpaHB4knywUenhULQs0XXz1yTBG8Q4aKSqNjMN
         RDHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798461920; x=1799066720; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        b=aIIp60ebQF96glyonOad0hjGlPpfnwviCc9GqHrW7zVZef34MP7mMMc6HgmlMxy1ZW
         7U8sTjzNR2fUbtQcioCRohSxQ7ArekbD5ZcDEUHPE4QDPCMMBiCwxvHavtlOUOVewtoa
         CllocI7yPzvfuMObAh/QdpBAlbwSpXSrEG2whG8hdwxT4j2xYWEl6AoKQQXCxmxovzI9
         y4xcb5MQDVuktYyv7vw8ixr6/Ni/g9rRt9VByLopdnDK41jamTNIxfne5gDZxPVqBDFR
         yi0cOhnXxkqH33Ga3UQL9S9Df1eU6P2ZgbjNPib8xKr5IAl8enhhMXsYZoo+O1QlmSoo
         IINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798461920; x=1799066720;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6SE8BO0qRh63yWDKU51glI2ctDvWb5v9CBoJJySs0KQ=;
        b=fXBfPqwv5rhp2IkjwFMbPGol7PToSoZCqthNAtrM7VJFQ4AKbjGvh2bSV5u885/JX+
         a8sgvuqKLgCfB/j/iOyTHLlgOBqo+6feWSkoBmyyc60kyPNegJvwxyX6ztaUSi9KqyNv
         o/cgDwbGcTxybre7T/9t278h69gMWQ5wRf76w4XwN7QXjIz9IHqH2Qt04tiBLdcCSdOi
         CEVIPuVvvnq7ONAYtj98jf5SHjAMe2XLPuWgnhRFqyT5zCBGo4J5ZZA0BJcuApHN6ASy
         U83YgAOqqJoQhVs3p3ZxF/NrPmxd/xxyBkKhrO7NwcP1h4yWkWYvsPHHrJTO+8uDDCj/
         Bxog==
X-Forwarded-Encrypted: i=1; AL+hErFtoEVhnWd9phTdLASPYAjXHjA6UfUf9C+qGdi5zGjLfEhVJNmncj0O6TyuR3dfjaAv+0zQxsWtVlz4yY0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXJ8NXC91zQZ4xt3rN5U3N2CJ/7TaPpMeC9mCj40Xc728b4hXG
	3rUsN1BEwIAst9aL9iPqjiFPULTBg6oPOCNemLyScLVVXK1BE+TvdixhrKGpTcEb7RIWX4ASLOw
	j8QJAfy81cYt06tTb0UOabjuHtCfn11o=
X-Gm-Gg: AZFdTZdEDOvIA4CiirGCU3HM49AWZP00knl4qcdWW9Hb18qK5J8BWE4NbpkanaMcOwL
	HdWOXm4+z7yhWFB8a2y3swvAhQPzwkPExdoKk8ydh6K3HHWvqq37SHdfB7vaayrx3HhpaaLigau
	jKxFkKi0uDx0G04Zu5qFI/vEnT4OXU/ECh6zF349yCtufck7oM/y5pDgJSmztvATtSsJcbJLnEU
	S/btNwNCj3JO6nHNQNiIHjFsyYB39JGRBp7hLP+DvQtTKzUpWQ7Li3dsYYM+sh8vBnYhq97nssx
	bQVcI1wcHIc4pNwe4NhOgkHlK2gWp3G0FNRtMsGZv9HNaQJiKb6jNXqYr6SjJ0yiZZUM0YsDwl2
	WTDjTlBJ67kmH3zZ9AwXKcqxsSpXSutWkbIXqDhTeY6CHHLgtmOnGRzL4a1s6vyRLEqWI0oIV0P
	2xrgZqJ9a13MMagQ==
X-Received: by 2002:a05:6512:3c95:b0:5c5:cf8a:b0f3 with SMTP id
 2adb3069b0e04-5c5cf8ab3d2mr3040049e87.14.1798461919413; Mon, 28 Dec 2026
 04:45:19 -0800 (PST)
Received: from 406964657835 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 28 Dec 2026 04:45:18 -0800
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
Date: Mon, 28 Dec 2026 04:45:18 -0800
X-Gm-Features: Aa3M54o-ga_6tnQIMdvMcMvsZ4Cp3sjPUKUHDeHN9muVJoz_NABec4iKqYDuXLo
Message-ID: <CAKoTxXOkhDHZgTfMztvfJcKLcTLKRoMmpPOKeWThp79WXTg+Yg@mail.gmail.com>
Subject: [PATCH] drm/imx/lcdc: use clipped framebuffer address
To: Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>
Cc: Fabio Estevam <festevam@gmail.com>, imx@lists.linux.dev, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The plane check calls drm_atomic_helper_check_plane_state(), which clips
the source rectangle when the requested plane extends outside the CRTC.
The update path still uses the unclipped framebuffer address, so scanout
starts from the wrong pixels in that case.

Switch to drm_fb_dma_get_gem_clipped_addr().

Signed-off-by: Bingxian Yan <yanbingxian86@gmail.com>
---
 drivers/gpu/drm/imx/lcdc/imx-lcdc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
b/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
index 30469f98acd1..1edb77bed8c9 100644
--- a/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
+++ b/drivers/gpu/drm/imx/lcdc/imx-lcdc.c
@@ -151,7 +151,7 @@ static void imx_lcdc_update_hw_registers(struct
drm_crtc *crtc,
 	u32 framesize;
 	dma_addr_t addr;

-	addr = drm_fb_dma_get_gem_addr(fb, new_state, 0);
+	addr = drm_fb_dma_get_gem_clipped_addr(fb, new_state, 0);
 	/* The LSSAR register specifies the LCD screen start address (SSA). */
 	writel(addr, lcdc->base + IMX21LCDC_LSSAR);

-- 
2.98.0
