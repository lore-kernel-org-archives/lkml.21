Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970003;
	b=UzS2Qf117On866ssu+5kr1rmmCaq6SiWEL6EXawZJIlnJssuG6iTcojan5O8l/p2Juxc
	 YNfZlky/hU5urzJeIU7IRnz8iEss9tVjIyuQJCPHoIGzCkeCLguNNFwG7UdxxscgHAVsd
	 ct6aLqZd4DVd/Iw+UEtsSPahEeRhI2EB2fwHI2AndTyhFnsfJnZ/LigUvoVgfP5LpakBF
	 Er1E0c9AbgVnGy6EPRsIt5akVMqT32Mlw9+VMK8PwAWxKBAb7sTKJBP4e/6n6+gfGe/Pv
	 xNmZ4FO0hxVezINq3CCrRHuGkUNTGktsS3sxBr0rhun3jaEubdbGClhb/dkbXtsqPvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970003;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
	b=PGcbYC6Y3TlnlGt26BKEAYUo2eAwXLMNTMqeh8uP3J/SE2yDnU+tR0FfYSfxRFVPC7Ch
	 hejlt5v2h6wFI4w1i7P65q67AoCeYmQemsgfOZI9RPXIbeQw+zfGNt6QqHcFVkIrWcguy
	 MXyYtTtpTYlgrKGAn/iRA11sl74BJUIwAvWN9KJ9cX9mQTRS6gDOyMP2/K7q22/6DZ5bd
	 CXjo/0L4L6ZzKIuqRItQyIifMu2JqR+cnH7CIaRobx6NN/KT5aO+X33PjoRlZXfyFiCr+
	 F3yKrQXCxhiITQnyFlzZlmo9nxcIshx5DheI10DhL7FdWs5s7cEyK0gBFEAGWd55S8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YC9ZLMIM;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E0A606A682
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95E0A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YC9ZLMIM
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso945241f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797970001; x=1798574801; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
        b=YC9ZLMIMtZldewad22n23zNpgTnFJe3wa4nqz4J9Nf+B8K3J4rqRFFpx5VnoUg9exV
         MoEZGezKLfunpKmxCxzIO0LshCnmteH9cOH3E1Ban/dXlbuBUeMnZz/GfLAtn2cQVdgM
         50RW1EjYzNxbruOXqwjodauLDHZmWdiq3qB0iI0fcyQZsXSsPGBrKUf1U4JHqWy4u6N3
         2lVi4hlHqkYyKl/6EPrlqSdikwdXmnaHLBhgwzFHvkyxUBjGNGV6T6ZRSTJSapvorQYm
         7T8MRQS3+j+YSesT19dnDwG2CiA7CFaDGeWmr+OjU8kNaybA0AKBzyu76VJ5t3Zfcu4b
         u93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970001; x=1798574801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh6wPdSvuG7dkn+WW+pmaLP5ICQkBB1uI7vs+2dnZLo=;
        b=oQiKlt90RGW8yglz3enxZTjqz5wDoDmslM/2cRKggUE6dpxYDcONsDus622tAckRL8
         YqiGsLoJlNoDVtvr+RXKjSo7DAZdTQiwX7J/X+gdIhAl2p/DFpXei++bZtNf+0Qxhqkj
         g6k14LU7sKZBnLnmcuqfK7PVuxMJsXqInmVttf/fWbvmqHxwV7VIDDbsC7o7UmWq5nqZ
         IKPXa9g24Ey6UKsyhEcYc0esI9Ls8/VNaZoXtugRoVFeIiazz94/UcR7lSqWvKkpjtPB
         O+wdePZTEpuLZzZWquABCcc0XT8TG3VJSCaQjpM67+ecBXYZM+VHfDl+/ztpY0qwNrHj
         txZA==
X-Forwarded-Encrypted: i=1; AL+hErG++umYgdORZ6mLQ//ki1rhYJWXzVEBZIEdy/ztRGfgXgC73huemd9gCHjujT0ZjkJU0CRwN9rEG198XNk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqqPTJN+nUrZjN2jOsjsti3jebk+gezOI+UFvBMor1DnCkwECp
	/tlfHnkiy7rQ0KID7LPPqcbtJl8RsuXWkIWuuDKraFgNC/GpFSLhzPpOD4sRqVd0WXs=
X-Gm-Gg: AZFdTZcxI5TZq2QCsRxgdFtyY8jTjDK5t8vv4koSWfqe3e67JjyooCnfdiMjOcbIXj4
	ChtJUVDWSlky41EDdG8MHbD5bWUt0JGmwcfjdrow4XBaf7HiPnCOZRl4yzVUKDfcR/T0B+OrSZe
	9JPmnw4RHWjC3SJEgdiMTsjb9GQzHdYokG42uUIqrx+uF4U5+SdAYcXxRpy/vcBlF2MbJE9z6Xq
	9PPB7PHj5P+bK6bJjpI+vQlASjoL6BR10WPRActVD2XVXcdLUM7BDYJFToq25wYfVnPDSCElHJY
	E4ahmIjJJETL0lwKoZWo/zVzydVS5azVDNch4mWL8NWjeEpfdtcv4TSS9N78SxpRewiH3aJsPsk
	ncOLdOrcb3651q/gCicD7iDFcfVJpyRI3S8G3tA1rPpYhzRfIZMZzIB/CCpToM0hdtbelGDw2KU
	kw8q+RLRRpxUVdUqqnz5aFN/f8jXxgyqF0mBogTSzKh235diOFQyZsYHHpxL5+ExIrHJxLuVUAU
	aov5pZvgpdAf0M2qsOFb4d+tVSoJPZFb3KDSHghjRAOtkbcJh9zmbpRdoPMd4dEgvNYPL35cAZo
	7G6sYItK2HyCb+AjbcCl/RlnU69/srXpYkS9YpbFzEakJPWOxtlMCfg457N7FHh5PShGya90cA=
	=
X-Received: by 2002:a05:6000:2f86:b0:4ef:df65:edcd with SMTP id ffacd0b85a97d-4f00def0ed3mr5912325f8f.38.1797970000879;
        Tue, 22 Dec 2026 12:06:40 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm13005547f8f.31.2026.12.22.12.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:06:40 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Tue, 22 Dec 2026 21:04:47 +0100
Subject: [PATCH 3/8] drm/meson: move the G12A RDMA reset to
 meson_rdma_setup()
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-meson-flip-fixes-v1-3-888a015f0f3c@baylibre.com>
References: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
In-Reply-To: <20261222-meson-flip-fixes-v1-0-888a015f0f3c@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Nicolas Belin <nbelin@baylibre.com>, Sam Ravnborg <sam@ravnborg.org>, 
 Artem Lapkin <art@khadas.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797969996; l=1557;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=RA1k4RRaUdBDs44UvkHhXYpT4Xw/z+SZqOSvEXb7QU8=;
 b=GHO0KUBndKGjy+bf2AzXvfsX+/Vc4C4cdlaijxujzYrh9g04HbJ68ZGirLcbMeT65rvO8wKHE
 c96vewFmkGbAstFcdZNjL0lEaWGS5GCdsiVXKX491yeqAYtAyaodSoT
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=

An RDMA replay can outlive the vsync IRQ. To stop it on a modeset,
we need to reset and configure the controller without allocating
the table again.

Read back RDMA_CTRL before restoring the configuration.

Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_rdma.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/meson/meson_rdma.c b/drivers/gpu/drm/meson/meson_rdma.c
index 130382178c63..02ab3011c568 100644
--- a/drivers/gpu/drm/meson/meson_rdma.c
+++ b/drivers/gpu/drm/meson/meson_rdma.c
@@ -35,13 +35,6 @@ int meson_rdma_init(struct meson_drm *priv)
 
 	priv->rdma.offset = 0;
 
-	writel_relaxed(RDMA_CTRL_SW_RESET,
-		       priv->io_base + _REG(RDMA_CTRL));
-	writel_relaxed(RDMA_DEFAULT_CONFIG |
-		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
-		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
-		       priv->io_base + _REG(RDMA_CTRL));
-
 	return 0;
 }
 
@@ -61,6 +54,13 @@ void meson_rdma_free(struct meson_drm *priv)
 
 void meson_rdma_setup(struct meson_drm *priv)
 {
+	writel(RDMA_CTRL_SW_RESET, priv->io_base + _REG(RDMA_CTRL));
+	readl(priv->io_base + _REG(RDMA_CTRL));
+	writel_relaxed(RDMA_DEFAULT_CONFIG |
+		       FIELD_PREP(RDMA_CTRL_AHB_WR_BURST, 3) |
+		       FIELD_PREP(RDMA_CTRL_AHB_RD_BURST, 0),
+		       priv->io_base + _REG(RDMA_CTRL));
+
 	/* Channel 1: Write Flag, No Address Increment */
 	writel_bits_relaxed(RDMA_ACCESS_RW_FLAG_CHAN1 |
 			    RDMA_ACCESS_ADDR_INC_CHAN1,

-- 
2.34.1

