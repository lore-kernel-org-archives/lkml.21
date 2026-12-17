Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532781;
	b=ziAwY22YDX60BcZqDzoYvMuEQVpv9xCXDhj6RKQ2NsnGvARShuDx1FVrp3ikkCy7Hu7X
	 L0Vd4QlYKeQLJpiOD4MFXwinMyWPqWtyILuxYrRI1tgJ3BYvQrho/JC4rLcEY5FB6vEA2
	 q74Hnx3e2BmJ6xZOuC4QP+nNLaqc2JL3zl6UnubzGwj6aVWCXBLGCCxr07CU5tSgRvXPH
	 bbc1Z0yZp9SSZiA3yimHrX8OKSugKd86mrbWoD1QiSKbPoceDfEr+nVHx+lJ6EbVcAsOH
	 jt4sGrsBq7JEKxZ25gjGnVHTTq6mpNwgyngb9ysdB1Ly1MF6Bb4IcKh1F0/gtzaJD9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
	b=gZfo1iBcHjzZMSsKO1SCTwEr8/wVSPj+z53jTDj82l9Hxb5pKY2ZH9P+T+hGA3trPGsU
	 Yq2R0fntKG9vHitrKSm1qMg8EW4WreiEMbkLQzoWiBITsn3sqR9gTcpU1cY5vmPBg9rpN
	 aOGBRymUtWzRE8mBKNoC3JMtdCPzo4fUJc75u1xgdljuQRprQ6t7rrPjZHhkAzAME90p7
	 3WJQYxCCGSXMHK2rv+HKFiVG6uXkTkBq1h2itan1UpdHufWTG3VSX/YProZVxrnZhRV4n
	 Hc4AlJvm0npkdwJVbeP/+C1et1KE01AKygPXx8KC71XKTPRbM/YL4k0iQ41Jfvi4fwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPf43JBY;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82829606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82829606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPf43JBY
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so827651f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532780; x=1798137580; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
        b=EPf43JBYmgod1Lx+VjVR2+cxtOLXEkNsBno9H2aHACCWiNOJhI2stxcEQFN7MjdHUp
         30JudsGyYKMpKFMH9+tQjzS7dZwRGkArhzldLOLutdRvGwL14+nBTY9VEXfmRh+8qJBv
         B1fM3hhxh+yRh3koEkBzqAkkiwerB4ubOqSXGxYYXaFa0at7yf5BZMPZEln4f+CcAGsC
         NrQT0IUBfVB7NzbYHQamxwVvK38m7BLT/Svi11wqN4ovFLGQrJVeZ99vq77/gIydNTKp
         A8MnO4aLtcuc2X2c1gBFLmtW6RNORFs9zm5V1cy8H8TWqo0SmJb9+v2nk6+35+X6mQHf
         ZXEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532780; x=1798137580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c75aAsyT3V47l7XeksrQF0fSspzGKIxStMC/zoeguMw=;
        b=22ZHbM1ew9FKPxlAfjRaavRZE2Tgbk/SZT4qSg16Vh3cE2CmzIDdivyqqITH1jjTkp
         EUXTj2uDIeq4HbkeUu8Uw368zqNcLDJ50xLomktePrbYJVOe2bJOmAOj725SEzYzewcO
         gsRlJ5si8uXQ//adMAD0OqSooQPWHhz+MXLX389lzsMdh/SfBTebB7Ed4zoG1p+uDcq8
         juexJjGw9q0AgWWg2fmFSrsnlINiQQa8Dk68MqwQ3unt7Y80VcZ8IpZJlz0zeEVbIj2+
         nbkIio/3RwjQA7/Jo31pJc3ZIAJAXM6xmdEDSNxF/6no20nqFNu8i4/edw6uLz2b0COG
         5Ayg==
X-Forwarded-Encrypted: i=1; AL+hErEJxADbTb3i+YuuZGU3hNH9xr6Qu+i0xHGunowS2401Pheq31QwAnxNugPDuOuPLXAhzqOJq1hUWtde5rQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiT5G5H9ReLWD1RWopYirCCRL8Jt5khmCIAs3oRVf0pjzLoqS8
	qYthGv//Qaxef3GpPS7aYe7YkDtcbWRwB8N58twqvaxwQWzJ5v+Q4p7Vk1lJtA==
X-Gm-Gg: AZFdTZc09CCMo4FHCVtZM7s9XycMrrWr2n/0o6TT83ii4XJKjdOD8eKgtQQ+KtEnOUI
	mmNjgDRnf2t3XNI43g375MW3p990qNvrp6VRyCZ0kY1S7Rk4CUHlnmSG8lpkNkIrdqF9vjVwZvU
	H2YvIqzbw4saFpUrDataV9g1Ee0L7/r5mDnAe5+mN/nfYmM7iBM8MINk3/RCkUXq46Ubakx0WRe
	0SaGrRTg1WRWX2oilOMFnTUuJpig04QFdHMdm50/uBOPHBMfoVSsrZslOByf+vSqzn0rf91M7wk
	Iz/Zaz9kDaY0xWuKSIaGLGXk0d7e1PlAB0zOSXjNAq9Q+IvnorN9jW+sBB+lKb11oeBYjoZ4Mlh
	c27iQEOhQDNop6dnNzEOG6uO2cEmeFWDvpe7a1BeqT4RJrrlHvelbi+NyZkbf3B97Lh5+n5B4K/
	Top+PjNkPslWMgBS7MmN5cRQQXerPncg9k3PNtS0RbU0T2ot7XlI/MZC7YYJy8AJ5hdrjNeMqhZ
	sQo+svjJOZnIc27MY6TjOnGOYoMq+4syr/X0lH+vRONi3kyF7+OU9YNoeLl4UamkmLieZOkAjBN
	glld1uCV8v/aiDIVwC6Mr+20hc+4xaEicvXdJlZLX2gMZdRl64Na7pbSOcmsa7u02UJYyW3WsOT
	jaqfI7ap68Q/M
X-Received: by 2002:a5d:6f0b:0:b0:498:a72d:c097 with SMTP id ffacd0b85a97d-4ec1f58446dmr4851784f8f.19.1797532779940;
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:a2af:d8db:2126:510e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm3315757f8f.12.2026.12.17.10.39.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:39:39 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 17 Dec 2026 18:39:37 +0000
Subject: [PATCH v7 2/3] mmc: renesas_sdhi: Make tmpport2 register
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
Message-Id: <20261217-sdhi_hs400-v7-2-16833f932065@bp.renesas.com>
References: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
In-Reply-To: <20261217-sdhi_hs400-v7-0-16833f932065@bp.renesas.com>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>, 
 Ulf Hansson <ulfh@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-mmc@vger.kernel.org, linux-renesas-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797532777; l=5428;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=9B2u5tUqaRhOlch1vYnvnnhu6DcFleZDBTKl3mvBVPI=;
 b=tAiR6RKAxqJMXrj8x8QNh3pF/RKkqiCn7HetKBc/WTY6tGIbYqhKrdVfdgWIkoVFk+pAmVRqU
 mFNk2LGl67kBuzncEsfu48eDXXH5Gf4z4LovLyGTz4zjzP5GPKYqp3Y
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

RZ/G3L and R-Car both use SH_MOBILE_SDHI_SCC_TMPPORT2 but interpret
its bitfields differently. R-Car uses BIT(4) (HS400OSEL) to control
HS400 data output timing, while RZ/G3L uses the lower 16 bits for tuning
delay and does not require the OSEL bit.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v6->v7:
- No change.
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
index 247577e6e8ec..41a5368fb385 100644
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

