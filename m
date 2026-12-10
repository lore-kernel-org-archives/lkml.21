Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796869921;
	b=TTnjJeoSYr30WJIterpk6xNeItzidX2+YKU2lMaGk5ClA8ttr5hN+Bm+3jRvqqMl7dwK
	 KUfBRI658xvDMcuK01RgRMErtNS21mg+dSO6cYHyQ20b1BBcjkMx8U47sYPEMoLToCxJS
	 hMmj/sUQTvO5k38IpUyT5BhIGCH8nkH1MWG0vVLiO3jRkHn0Ze/CwuV3b1+adOiSPE1eG
	 iJdkY97etZvAhBTfBMy0Yng56AexkaIDdGxpfYRhlHhbNwssPrYSCaADPPo22AkSmY1yd
	 ufROOT8xn8SX/DNTnJSRcYybYI7Zlmi2zoyINGgNzXbMqOVQpu0crsH5SfAzUndifxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ui9k863Z/f9+KTkNFfLUebNMyxJ9jLbI7l44zlxwOv0=;
	b=DcyzHy+yjgLVhiEzzjBxUHDclulPKs5FPe3+i/o8C5cD4cM6zDT+BXTFbHVFIhzNrJPl
	 cBr1VJh+gBLSrKcetorqhLzvXnpbyCTkUxA2sv9vJQfyY+Rn0aU0yBezNrrrakkQEc6vn
	 VXPTAFL5J9l/NU+0ZlL9/yOZibhR8mDaEF3ZGvm9qEs8w+rHuhwus1y30BlkBXgnX8OTW
	 mNYQtZP31gbOfZ1ve5zZ/gM0YS/4mvPb6GMFEKRud6qfRPbqqwqBljD2dhPOIM6vzgFIt
	 bSvIkAw2zE5ZkV+4vwhyz0aRZGjhuGlpYP7cGJf0uSpXeG20Qysamobo9btWVkSAD3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsmjDRjK;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27F1606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D27F1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZsmjDRjK
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso623659a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 18:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869920; x=1797474720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ui9k863Z/f9+KTkNFfLUebNMyxJ9jLbI7l44zlxwOv0=;
        b=ZsmjDRjKQ/MigSyAZWF6cLQra4oP+EW6H9JDW1tM1p9id/aQHEYJnNnL++KpVMt6Re
         W8bweEGit+A9H9tgLYKSSpukk8DRJtiv3FMIsu7iYEu1gmZoN8bhCoTDN5jXdLwkqfB+
         W+5VtVIAabFf2YP0B0tIzd5aOmnKFdSF67BY8+9SjsUSDe9UZkENFtDAOfVzVbgmu6oi
         JqEzLeDPz7gF1DSqLnwPSG58Ppaal2Wo511yqqxeI3FZbKOCy8so3y2Wy5HG6xaRt2Rd
         YyPWQ5aY9LqQ87KQ+70mgms55FAE+wDYZgMV5KOLj9MHKYELat1M5RfR77wh5SZYnMEA
         W7Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869920; x=1797474720;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ui9k863Z/f9+KTkNFfLUebNMyxJ9jLbI7l44zlxwOv0=;
        b=mihTZlrQskMh2uZI/RHPXujieI5cCvIMfVwA3t0LmOi+9Fso4xB4CSRgKe2uLRrFzc
         GclTaervGJ8LiUP2iAbYW+T7uxtxtsCD6KJX4iRRb1mJDuG3EdsACKM4h8NJKpGqlJ1E
         mfHLF9vnYLECja9THwGAFYtugmgXv/DMRNnIgKq8qOo+HLu0unlow1mnNKLfY33LOnn7
         uMvarm7kQJvXvGpLWObRyRB+K80lLHPHwva36CbZQ0CuwEA9GalKmkiZeligzeoT7Sdb
         u8YiSmU92h7pYMH06I8aRRu5YCmxnW9NGN5CCDZPCr0MGrLzq9ShoQwCtgNo2aLoUB7N
         Nh0Q==
X-Forwarded-Encrypted: i=1; AL+hErEo4EIlUnDu7PQxwDMS3ZJHaVt7FI6drfbOwV+zGdxIVSE0dr+y+3cRCyUHjRc2n/RUwfVEooocQYHofPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uED/gCLI4HJlBN4Fj5Ff8e3m8y/bIwm5aDAOMshugsdOhbHcncq
	va0L5DKv3knfLe/dMlEinrb56R72NQS9DURvzCe4PLLECTGjLuatK9/P
X-Gm-Gg: AZFdTZeoSrgBj6SeBw0Bz5+I9u7V37mo3BjOU26a1E3j5KZx47p5zRrHktEJ/QxzLed
	HF6+hMKZn6aizcGXd7ojlQLL/zqMUr944UnvtyWiO54Zq4s2xdoK9zb5RDWI2uPzRpU60gQELCJ
	Y8VOgd6OsSea6ofwT5ihfvmEpzAJ69+1j8LXwnmRrC8TgGY11WEWAC0nv7JAL6VYyn2jhMYAKHF
	O/fr+iDkAXR9pkfu0UUNZgbhrOoJzf15G8RrXscv8jkmID7Bn4lOWk1rvT97gZ8xf6B5SSxg18f
	SWNDEzMmv8bBAceCh7+hXh4GHCBSA5ndhv3tNuSruW4C8xxlJ1svllXd2DQGP+5wDZPBnFWdd5M
	LQAbpiGAELs0UHmBp3LoYlsFcleRvS2TFi6wqeXC8x0g3wIrCIXp87pInYtj/ikxc/UWgw70SiA
	2g2wRW7IYAcyeBOlEDcrVZ8/EvMkpXQyL++9aIsooTZWjojMjuy/nt7DsnYh9EMbjLAums1hfYa
	jqAWPl64wlkXe+2/9oOFCesdhE6voDgQ+GWxqyeqlt3L8vctkpA+d0B2/QnoWOlqZqGneURE9Xb
	0IZO+qP+vZ5MhOw2dzJuui84siVixal2My5apn+NN2xhVZMPaZ9JK2rVf+U=
X-Received: by 2002:a17:90b:4c0a:b0:3ac:ffb8:1809 with SMTP id 98e67ed59e1d1-3b86f6dc5f5mr4570953a91.39.1796869920105;
        Wed, 09 Dec 2026 18:32:00 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a05289f6sm993900a91.3.2026.12.09.18.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 18:31:59 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v3] dmaengine: dw-axi-dmac: configure memcpy outstanding requests
Date: Thu, 10 Dec 2026 10:31:50 +0800
Message-Id: <20261210023150.2809716-1-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Add a per-instance outstanding-request limit for memory-to-memory
transfers, programmed through the CHx_CFG SRC/DST_OSR_LMT fields
(count-1 encoding) for both read and write directions. Peripheral
transfers keep the reset limit of one.

The reset-equivalent limit of one outstanding request remains the
default for the generic SNPS platforms, with a slot for SoC teams to
raise it on their specific compatible.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 .../dma/dw-axi-dmac/dw-axi-dmac-platform.c    |  9 +++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h         | 24 +++++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..5cfaf7adbf08 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -122,6 +122,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
 			 FIELD_PREP(CH_CFG2_H_HS_SEL_DST, config->hs_sel_dst) |
 			 FIELD_PREP(CH_CFG2_H_PRIORITY, config->prior);
 	}
+	if (chan->direction == DMA_MEM_TO_MEM) {
+		u32 osr = chan->chip->dw->hdata->axi_rw_osr_lmt;
+
+		cfg_hi |= FIELD_PREP(CH_CFG_H_SRC_OSR_LMT, osr) |
+			  FIELD_PREP(CH_CFG_H_DST_OSR_LMT, osr);
+	}
 	axi_chan_iowrite32(chan, CH_CFG_L, cfg_lo);
 	axi_chan_iowrite32(chan, CH_CFG_H, cfg_hi);
 }
@@ -1518,6 +1524,9 @@ static int dw_probe(struct platform_device *pdev)
 
 	chip->dw->hdata->use_cfg2 = !!(flags & AXI_DMA_FLAG_USE_CFG2);
 
+	/* memcpy outstanding request limit, encoded as count minus one */
+	chip->dw->hdata->axi_rw_osr_lmt = DWAXIDMAC_OSR_LMT_1;
+
 	chip->clks[0].id = "core-clk";
 	chip->clks[1].id = "cfgr-clk";
 	ret = devm_clk_bulk_get(chip->dev, ARRAY_SIZE(chip->clks), chip->clks);
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..3907d0f5ef80 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
@@ -30,6 +30,8 @@ struct dw_axi_dma_hcfg {
 	u32	priority[DMAC_MAX_CHANNELS];
 	/* maximum supported axi burst length */
 	u32	axi_rw_burst_len;
+	/* memcpy outstanding request limit, encoded as count minus one */
+	u32	axi_rw_osr_lmt;
 	/* Register map for DMAX_NUM_CHANNELS <= 8 */
 	bool	reg_map_8_channels;
 	bool	restrict_axi_burst_len;
@@ -287,6 +289,28 @@ enum {
 	DWAXIDMAC_HS_SEL_SW
 };
 
+/* CH_CFG SRC/DST_OSR_LMT fields: outstanding requests = field value + 1 */
+#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
+#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
+enum {
+	DWAXIDMAC_OSR_LMT_1		= 0,
+	DWAXIDMAC_OSR_LMT_2,
+	DWAXIDMAC_OSR_LMT_3,
+	DWAXIDMAC_OSR_LMT_4,
+	DWAXIDMAC_OSR_LMT_5,
+	DWAXIDMAC_OSR_LMT_6,
+	DWAXIDMAC_OSR_LMT_7,
+	DWAXIDMAC_OSR_LMT_8,
+	DWAXIDMAC_OSR_LMT_9,
+	DWAXIDMAC_OSR_LMT_10,
+	DWAXIDMAC_OSR_LMT_11,
+	DWAXIDMAC_OSR_LMT_12,
+	DWAXIDMAC_OSR_LMT_13,
+	DWAXIDMAC_OSR_LMT_14,
+	DWAXIDMAC_OSR_LMT_15,
+	DWAXIDMAC_OSR_LMT_16,
+};
+
 #define CH_CFG_H_TT_FC			GENMASK(2, 0)
 enum {
 	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
-- 
2.34.1

