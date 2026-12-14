Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272472;
	b=hpY848x1MkvMGSFt5DUq49D48HGFqkJakNXRiaTsOm3j/p+nh3/Z0ZQy6R6ECNeQRcBr
	 AD2sieOhISwnW/gCMifaFsNSd90aTG+LzwkcCaVb8MozGi1P0tkR5aVvWBtH8PmNmNAI3
	 +JYXUuvzidsmoOesXnvD6ibQH2Zq0mlhGgChxLAo3iA3F5zOotmyF0GVvNpYcpf/EAqId
	 3JzvHuK0H24X/lVBkg2UlwfhKh0M2X7bYdsJszXGZgnhN5dY6/EyCEWXhM4/dOWJB1Kd7
	 j9j5qxftprv6CwzRM5FPhoYVeWese2HKoWw5E4HO468/aDXUuEPeaWdWTSDsB9N/8Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
	b=cpaJgqmgElxK4A3qqCv4HUG/qC40qohhi1xmWUcD6B7IOAPZV7K0i8o9ZMefl8C/VnWE
	 Cj0YM5R1KA/JYVtqMGbrHQRW4afbp26ixVmEfbso6CVWGgCwlTRklAj3yr2cjc00C3+OJ
	 4VaWtshh9RbM/FyoWwbWftdxBKPZJM0hCaSkK/CFKfLnzB8Qclwxc6zUbSGobfv3BAU4c
	 Dcqayt4k/Dr1N5sq3FxuGDPE1XMW99SCWl2yYQtMgtqjbJn/Lz4s+q0CeMvoaFLqEYxiY
	 /M+ktLJ0sTi3DMBwMAcn5pXIlAGlROEhTihuaB1W/2nB246EurB6xIjct0jCohyBw5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlD173bs;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF1B606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF1B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlD173bs
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so17324715e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:21:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272471; x=1797877271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
        b=hlD173bsPoesMA0lYcdupm9YMvoXoObJHw/EThFqng9NzwTtTV4AQRZOr12ZLB/Cde
         r78nAplcCf78p84VyXnf6VIw/9iOPwC5OFK9aT5WLq4PzIUc8x8aivbZMKLZ7Uj/sIQR
         ncQQDehhxTQ8a4QxpxmvqCwwUgC5wRkTB25JrtuW+iBPpz8ZR26oC6WbiMVvkKHpcF+d
         Bx5QNV/Uk/mQnAXcCWfwFpI90mQLRRkjJxNP2Yiba6bUZYms/AObzPTwOeixIzQqtSK2
         nAA7cIjI0RgQS15hUDhgyPC1QXTO/uCvyzNAF2ZEyUPoo1qwn0k4zB9hHp2Ig5EGLdqB
         aA0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272471; x=1797877271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwwzHaq/4/IaXgondmM83EPJFxKEukjvIYY+qLwJSWE=;
        b=vSH1eXD0SvhnsuLHjkhjDjMLqOn0AVIAf4VjJgzoVJXKIIjgz/CVgTkHLr7tSAec+/
         gjH6kLaHUq9R1dsGGiXU7YGKRh8hd+yDdPyq/XoZsd4nQvcJc8CNRyo5HtTSTi0wLA4t
         pu7UycM2fhD61CDapglOHF5Vwr1lEJJa+js6u4+KOMkchIKgWrY4PeVEzlXke2tuEGNt
         Pka3kQqvo2QGb/qgsey9NTCwYvY2SzkglpP0qjqzlFQ8+ADjc7m03VqspeXNo1cK89TA
         cKT37wJarAZkcpGJh98FedZJNbEAX0WLBU9Zn84MKGSw36XsUOWkTFIkwXx7ERkGYnBL
         b+OQ==
X-Forwarded-Encrypted: i=1; AL+hErHG/jIBsxfrRN2sQZmK9MXHtzGJHTaiF2ktPpgKp2aPxeo0eEN4iy+W0CShjsJNsZcsdKzcHboO7waTazs=@vger.kernel.org
X-Gm-Message-State: APuU4Z96QZ7hoz7xdhg+3tlU0aO4wB0gva0eaJkcUHEkKToUIBK5tx90
	dCbXoiCFTIKnxPpcPdxW7OM+SAy4silYVrws8hzzRPBTHVkxPwxHQzIY
X-Gm-Gg: AZFdTZemvP847z4BM5xhApR9ar3e9g5HFLEypni30ZOxMcgrw2Q5T2LlHafOSk4kWdc
	WYdJb7X1ZkiRAFRSbyIajTjIsTsZ7MQR4aWvR8W9lM5EaPVYnOP4HgMl3/UreWgMWTLDuUKnGwa
	B0mscCnXN8RnlWcN9m8dQFTs+UegI83V8LrWs+f7uvJshRe5h9/VCZTlPrdugOw9Z84ACY5H6o1
	d7QNxpyJVr8KKLFfZ9zn9goaiF43PMA/IceR4ELQAtEg4xoX3b4xi1yP6+RGtgbCC4FOvA2SfyP
	7XEJcDRFknytPTUI3ND7uZ9i6s3weDn2xizJuT5/K+kO4SyrbpX96nVTdQNbs78K2PyTsT525Hk
	/kqp9RwBsIs56nXyoukhRo8YIE2JzP023cyp2mkTHDEnXFGniytONe3ife35UKMMWHWYSBppbIV
	83nuMv78BYAVFxn4OqczTQXl+xi+yrP4gIPsqaYYm8MwWJM+BFci4E5hLv+coHpwvrTFu9TNHN3
	EHO+HMzqnEV2mfwqjesHPvgitVg9BVFWFIhFRoE8usH2HmiQ3HIfCKlYe/CbnZMDltQli49w3lB
	++EhXFrzLe/LjnxEGc2uMDxgZ7dBmTNgc4quhgG3oDU9IZeJToCI1GUCGPmP+366zg==
X-Received: by 2002:a05:600c:4e09:b0:4bb:7347:d5df with SMTP id 5b1f17b1804b1-4bd8a8020a6mr5721455e9.13.1797272470919;
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ee9e:26e7:a321:f165])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27beed39sm334614085e9.1.2026.12.14.10.21.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:21:10 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 14 Dec 2026 18:21:09 +0000
Subject: [PATCH v6 2/3] mmc: renesas_sdhi: Make tmpport2 register
 configurable per SoC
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
Message-Id: <20261214-sdhi_hs400-v6-2-03c8ec67199b@bp.renesas.com>
References: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
In-Reply-To: <20261214-sdhi_hs400-v6-0-03c8ec67199b@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272469; l=5405;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=QsBiW4oOauq78FdFfXI/XrFS/9ylhzuw3rKcAUAVQtI=;
 b=SHKBtCRFhvjJUmDXMIMWMwHz5Tz+oyX2tDO6ehy6eyVzv1tS/F7Hep5wWMEVGtLHdFWECRr2l
 JXSohfPClJzCXctyd4vHLQkl3FqwT5RHuBUljL/+RzlH/aVVdlhMbau
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
delay and does not require the OSEL bit.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v5->v6:
- Moved the TMPPORT2 HS400EN/HS400OSEL macros to renesas_sdhi.h and
  dropped the OSEL comment from renesas_sdhi_core.c.
v4->v5:
- For easy maintenance, started using tmpport2 rather than using
  OSEL bit
- Restored the macro SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL and
  added a comment.
v3->v4:
- No change.
v2->v3:
- No change.
v1->v2:
- No change.
---
 drivers/mmc/host/renesas_sdhi.h               |  3 +++
 drivers/mmc/host/renesas_sdhi_core.c          | 14 +++++---------
 drivers/mmc/host/renesas_sdhi_internal_dmac.c |  4 ++++
 include/linux/platform_data/tmio.h            |  1 +
 4 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/mmc/host/renesas_sdhi.h b/drivers/mmc/host/renesas_sdhi.h
index 4f8ed1d8efee..a1e79cc847a3 100644
--- a/drivers/mmc/host/renesas_sdhi.h
+++ b/drivers/mmc/host/renesas_sdhi.h
@@ -25,6 +25,8 @@ struct renesas_sdhi_scc {
 #define SDHI_CLK_MASK_DEFAULT		0x80000080ULL
 #define SDHI_MAX_DIVIDER_DEFAULT	512
 #define SDHI_SD_CLK_CTL_DIV1		0xff
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4) /* only for R-Car Gen3+ */
+#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
 
 struct renesas_sdhi_of_data {
 	unsigned long tmio_flags;
@@ -42,6 +44,7 @@ struct renesas_sdhi_of_data {
 	unsigned long sdhi_flags;
 	u64 clk_mask;
 	unsigned int max_divider;
+	u32 tmpport2;
 	u16 clk_div_mask;
 };
 
diff --git a/drivers/mmc/host/renesas_sdhi_core.c b/drivers/mmc/host/renesas_sdhi_core.c
index 17ac01ff5e82..0e105512baba 100644
--- a/drivers/mmc/host/renesas_sdhi_core.c
+++ b/drivers/mmc/host/renesas_sdhi_core.c
@@ -333,9 +333,6 @@ static int renesas_sdhi_card_busy(struct mmc_host *mmc)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_REQUP	BIT(24)
 #define SH_MOBILE_SDHI_SCC_SMPCMP_CMD_ERR	(BIT(8) | BIT(24))
 
-#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL	BIT(4)
-#define SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN	BIT(31)
-
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_1_8V	0x1
 #define RZG3L_SDHI_SCC_HS400MODE1_TMPOUT_3_3V	0x0
 
@@ -488,9 +485,8 @@ static void renesas_sdhi_hs400_complete(struct mmc_host *mmc)
 			       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_RVSCNTL));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       (SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) |
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       host->pdata->tmpport2 |
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DTCNTL,
 		       SH_MOBILE_SDHI_SCC_DTCNTL_TAPEN |
@@ -625,9 +621,8 @@ static void renesas_sdhi_reset_hs400_mode(struct tmio_mmc_host *host,
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_DT2FF, priv->scc_tappos);
 
 	sd_scc_write32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2,
-		       ~(SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
-			 SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL) &
-			sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
+		       ~host->pdata->tmpport2 &
+		       sd_scc_read32(host, priv, SH_MOBILE_SDHI_SCC_TMPPORT2));
 
 	if (sdhi_has_quirk(priv, hs400_calib_table) || sdhi_has_quirk(priv, hs400_bad_taps))
 		renesas_sdhi_adjust_hs400_mode_disable(host);
@@ -1238,6 +1233,7 @@ int renesas_sdhi_probe(struct platform_device *pdev,
 		mmc_data->clk_mask = of_data->clk_mask;
 		mmc_data->max_divider = of_data->max_divider;
 		mmc_data->clk_div_mask = of_data->clk_div_mask;
+		mmc_data->tmpport2 = of_data->tmpport2;
 		dma_priv->dma_buswidth = of_data->dma_buswidth;
 		host->bus_shift = of_data->bus_shift;
 		/* Fallback for old DTs */
diff --git a/drivers/mmc/host/renesas_sdhi_internal_dmac.c b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
index eaf21f93f5d3..8d50b652de9d 100644
--- a/drivers/mmc/host/renesas_sdhi_internal_dmac.c
+++ b/drivers/mmc/host/renesas_sdhi_internal_dmac.c
@@ -124,6 +124,8 @@ static const struct renesas_sdhi_of_data of_data_rcar_gen3 = {
 	.max_blk_count	= UINT_MAX / TMIO_MAX_BLK_SIZE,
 	.max_segs	= 1,
 	.sdhi_flags	= SDHI_FLAG_NEED_CLKH_FALLBACK,
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
+			  SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
 };
 
 static const struct renesas_sdhi_of_data of_data_rcar_gen3_no_sdh_fallback = {
@@ -140,6 +142,8 @@ static const struct renesas_sdhi_of_data of_data_rcar_gen3_no_sdh_fallback = {
 	/* DMAC can handle 32bit blk count but only 1 segment */
 	.max_blk_count	= UINT_MAX / TMIO_MAX_BLK_SIZE,
 	.max_segs	= 1,
+	.tmpport2	= SH_MOBILE_SDHI_SCC_TMPPORT2_HS400EN |
+			  SH_MOBILE_SDHI_SCC_TMPPORT2_HS400OSEL,
 };
 
 static const struct renesas_sdhi_of_data of_data_rz_g2l = {
diff --git a/include/linux/platform_data/tmio.h b/include/linux/platform_data/tmio.h
index 99b05c8c840a..274288a327aa 100644
--- a/include/linux/platform_data/tmio.h
+++ b/include/linux/platform_data/tmio.h
@@ -72,6 +72,7 @@ struct tmio_mmc_data {
 	unsigned short			max_segs;
 	u64				clk_mask;
 	unsigned int			max_divider;
+	u32				tmpport2;
 	u16				clk_div_mask;
 };
 #endif

-- 
2.43.0

