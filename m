Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885852;
	b=sU0N8Qlryk1zJJ1p3w6llN/VTO58RmsQIooIiLIObTedkv89aq14HwBuYWv3e8DYieH/
	 oc4jc+TbZGnGC+kJ8dUf49vVtUiouUqG9TkJoxjdiVN6Ox82Ch1qjd0tB8KhLRONB0DTK
	 KImDOR4q7ep+J5j6Tq40aQZoJ0hVn6nH8Z1seiWoKwq2VSdG7NBEnuPwgufYZ8N5ZTBpR
	 p396WFvfagDL5hYfBlK+umEA5ahOe4u7N7rvj0NUbT4FkeSWyOFoPYCwmNr9KKKcQjFJS
	 wxRP6yra7ow0+m2bubYz/WzB0EWuCXZFgm5a9dCD+aAuFZv307eYZeCqLY9UuGw4bKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
	b=RrpcQH/CZv18z9Ve53SKoBx8sJaRWIZvKQP5acuwzriEo65+BN+TcCW4ElNTClcBvFsv
	 awY+1lybSdiqCILSU8BeLeUWeo3yDbm9rls0DVp441XwNgamYC2cqTJBDlnxDStf22cbF
	 WYEu2FVXN9ohKKYaJuhkWbM+8ZGHUT5qGtG8dbrJ/HfBp/CQxhTG423H52qYQ5aDc7W6o
	 r0yw+Z3NT9V0JkiDfhmmYgkFPWTPSHK7xxkADLAHPpoAxYdJvA07Ck4yi3Jlif7o57m39
	 8OSEoDmliJ3byy/QZt4BzxWu/Vpl8SXw7JlFx71bO0VNztXjLmRqzduG1HIlzfv+ngg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6aQhRW3;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A212606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:57:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A212606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6aQhRW3
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so1504445b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:57:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796885851; x=1797490651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
        b=X6aQhRW3dd45gOvzM+CnAbJ3VB1uX7IFZyIVIhy3VTc9LyX8Z7RgJAICc771ibCye+
         +uzN0CnEGL/OtZR2Noi8gx4dJLujNfzr+WyIjAvEFatHS12jsN4oiv4pHI2qRfX3MdvX
         Mix3kBdQQDylDCOtqoeg2sX/rTGlbIHLhr+dSpcR6/3NoxFhe/lY0zvp6+e0JYS3+Ope
         wEePQbXVp7EO4V3owwo2QVso28bUdW4RQ7RfxLl2/zaA1maZ1KvmJcjYx81Po6/K+qY6
         MvD2U9q3gs0QNkoBMFr+kMYLm6icZcj374a3trJaPEpYV3JaE8/WMxge4MVyZoBbi5+a
         FZtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885851; x=1797490651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z4FJPnI3JseXnnd70ElJ9kRm07HKfwLi3MgQZm3h1g8=;
        b=fwIOINvRJ5VVWVC4yifwbJHvEo57VXgVqpGpcwqq1sk5B/vxavuQgukC9bELRRfXnW
         SyUE0gPHNQvzkR6Ui/35afFwL76d0XuTtBCE8mmCBr3zD+LZNMI24KRPdgXIQI8GXoFN
         sExQN8+HHlv45efVcr2lnBuUwbRjcF4ZXIrZYcOaHATN9fA415Lb3SgGYFTbofwf11sE
         DMnEp6wjnOgHuShAcwp8+4V6hKpwUmemoXXB6r9KVhdcGavEzAMuX5YJndD/LRAY3pPf
         UuSfVy0JEUIu+gWJ34dsdU7y688PK+YuGGpeshtJoTcecFyYNalDbNK/ADD3XJuCMNl0
         bqNw==
X-Forwarded-Encrypted: i=1; AL+hErFuBoCzDQ46m/jFBcrklw3cQWQ7U4A5xvkU8N4901rlybblmdjkrWwucPvxNWj3gkF6si2wIjMyBssozsY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQHxHQtgOhKzAlhbiUCzuocKoZSUwbRKc2egipkcDfeipEgcAw
	9XEPlY6sEvcnN/xMgxoLRNIDBxg0yOnK7b9zZngLGe+DifEUumLGd2HX
X-Gm-Gg: AZFdTZeHww+tR8iIXWNplI3sOtCIJ/PRHeR4iv5RYRgcxx/5RbcAic4NWh0l9IcC6jO
	mzvZzYZZN53MAMTUMxE55H9x8F0f88KwSsKt+YNHtUFQ44xhbMDf6StjQWiaU/yjhfsv77xj+Lj
	/ldP17nh4x2FawFiWV/bd7aALmFPz6yJVuV40IaewF+kKnI762Eg8qvxs9peVsX22tf9aUSpM2J
	9iCwKZ4nsnKNpCOzpiKaxMnCaXys6zm8LMPQqfey2/vh/9Vhm7RkoPFYxQyXBmDRPObjQ72Brc7
	JpoI279y+JESXRCVmCQys2dp6H1jpeunfq0+S1QtJhRQNMr3aKtoZxfqeCkTXI2wDsmM1PzuoEW
	udCm53i3v7N5R5cK85g/Y5Wf3qg+tBOfZDm3gag5kZbZz+EIvNwcke6fWC+o5plu3atkbVMJIwz
	RY9aUIZE6LoaMj1Tll0H//38fYUmRjdjp3fh5TU/JWreSG/9q5a6OBh4pQUAlG3CLxqWabqlK2w
	i4dR02j2h5b7Pjw5GDscMOrnaUKb/Jk+Gr2/fcN3rTihm5g22sAnfU3vkDXsDAHq4KCLju8Cf5y
	mKCim267v3N2zGYj25IvG2PdvhRGgwUN5mKdAeCzSQv1uFrpJ0ht1w0082Jwffr/6x38d7XaD6d
	kVmxk
X-Received: by 2002:a17:90b:4f:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b86f508961mr6129448a91.63.1796885850797;
        Wed, 09 Dec 2026 22:57:30 -0800 (PST)
Received: from drobotics-thinkpad-t14p-gen-1.. ([183.243.208.134])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89fa419dasm1136213a91.1.2026.12.09.22.57.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:57:30 -0800 (PST)
From: Baineng Shou <shoubaineng@gmail.com>
To: vkoul@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: Eugeniy.Paltsev@synopsys.com,
	Frank.Li@kernel.org,
	dmaengine@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baineng Shou <shoubaineng@gmail.com>
Subject: [PATCH v4 2/2] dmaengine: dw-axi-dmac: configure memcpy outstanding requests
Date: Thu, 10 Dec 2026 14:55:13 +0800
Message-Id: <20261210065513.429109-3-shoubaineng@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065513.429109-1-shoubaineng@gmail.com>
References: <20261210065513.429109-1-shoubaineng@gmail.com>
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

Add AXI_DMA_FLAG_HAS_OSR_LMT for the snps,axi-dma-2.03a compatible and,
when set, raise the memory-to-memory outstanding request limit from the
reset default of one to eight - the measured optimum on the X5 DSP DMA.
Older compatibles keep the reset value.

X5 DSP DMA (405 MHz, 128-bit), 4,096,000-byte copies on channel 1:
  outstanding=1: 1175.693 MB/s
  outstanding=8: 2960.436 MB/s (+151.8%)

Signed-off-by: Baineng Shou <shoubaineng@gmail.com>
---
 drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 13 +++++++++++++
 drivers/dma/dw-axi-dmac/dw-axi-dmac.h          |  8 ++++++++
 2 files changed, 21 insertions(+)

diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
index 940b196b69d1..37e574cb2cd3 100644
--- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
+++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
@@ -52,6 +52,7 @@
 #define AXI_DMA_FLAG_HAS_RESETS		BIT(1)
 #define AXI_DMA_FLAG_USE_CFG2		BIT(2)
 #define AXI_DMA_FLAG_ARG0_AS_CHAN	BIT(3)
+#define AXI_DMA_FLAG_HAS_OSR_LMT	BIT(4)
 
 static inline void
 axi_dma_iowrite32(struct axi_dma_chip *chip, u32 reg, u32 val)
@@ -122,6 +123,12 @@ static inline void axi_chan_config_write(struct axi_dma_chan *chan,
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
@@ -1518,6 +1525,9 @@ static int dw_probe(struct platform_device *pdev)
 
 	chip->dw->hdata->use_cfg2 = !!(flags & AXI_DMA_FLAG_USE_CFG2);
 
+	if (flags & AXI_DMA_FLAG_HAS_OSR_LMT)
+		chip->dw->hdata->axi_rw_osr_lmt = DW_AXI_DMAC_MEMCPY_OSR;
+
 	chip->clks[0].id = "core-clk";
 	chip->clks[1].id = "cfgr-clk";
 	ret = devm_clk_bulk_get(chip->dev, ARRAY_SIZE(chip->clks), chip->clks);
@@ -1670,6 +1680,9 @@ static const struct dev_pm_ops dw_axi_dma_pm_ops = {
 static const struct of_device_id dw_dma_of_id_table[] = {
 	{
 		.compatible = "snps,axi-dma-1.01a"
+	}, {
+		.compatible = "snps,axi-dma-2.03a",
+		.data = (void *)AXI_DMA_FLAG_HAS_OSR_LMT,
 	}, {
 		.compatible = "intel,kmb-axi-dma",
 		.data = (void *)AXI_DMA_FLAG_HAS_APB_REGS,
diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac.h b/drivers/dma/dw-axi-dmac/dw-axi-dmac.h
index d8dd07efe60f..f23561b99af6 100644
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
@@ -287,6 +289,12 @@ enum {
 	DWAXIDMAC_HS_SEL_SW
 };
 
+/* CH_CFG SRC/DST_OSR_LMT fields: outstanding requests = field value + 1 */
+#define CH_CFG_H_SRC_OSR_LMT		GENMASK(26, 23)
+#define CH_CFG_H_DST_OSR_LMT		GENMASK(30, 27)
+/* Memcpy outstanding requests, encoded as count minus one */
+#define DW_AXI_DMAC_MEMCPY_OSR		7
+
 #define CH_CFG_H_TT_FC			GENMASK(2, 0)
 enum {
 	DWAXIDMAC_TT_FC_MEM_TO_MEM_DMAC	= 0,
-- 
2.34.1

