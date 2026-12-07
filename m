Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662578;
	b=acsOj+mHkDwGwe4YCxamT8jVJHc9fnS3mIlkPnAW5vNNBJ6K4JBA3KwG7Wy52L3QLdUo
	 1WTvACCvm5Qr5hSv4/5LIiNBIh6un2Hx54tJEI7UC+fPovzLUO76Kd0AQuSQiIxfV7nmG
	 whH4TvYiwVdLgMYSUQMXbkDSp5aNDipHpBonbpCXRKMoJFPoYpP6NjRwfkToH9N+ByS/e
	 bPGg9OYNxi4BotW2JowOzG8txRmirLhen3OT0VIe0T8bVUZbtwh1vJRyBP4Q1t37F8mKe
	 lrotSMpP9O2gCviLufqFYi38uxwvoq5Z1goxQdPoQY74EOWRHkA0RRRmD6KVs48px9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=;
	b=rlwVOmisi6kZRu8hg0N494mLFCLiM5r8e7jTbStd9/cqOJ3cJmwca19N/D9/d0hYlEfs
	 60b15TAwqC4NUbtVX+Vh0bEAvv6E2vWKQWhEfo7g0B4C5gY8OjjXufl2bsDQyt728eU0m
	 yDkXTz8hxg1CGCePJlAG6563A8iTVjJXeQsaMP/z0pEeluv6hiNZQraXhWJDvy5fcM+n/
	 AFSJ0lqPFdiGIloDkX9lAACg8zuN5jzRm3YAZGtJOjtJDqSMidnYRX9LPTO7WyMQeA7Ik
	 aJvyuxHfVPiCGqfpo7mOvzyjDLwij9mVKFl2vtPMHC4ndkUwH3/t+3K2dBXI95GmmTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU9n4FKY;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7632606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7632606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BU9n4FKY
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2112012f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662576; x=1797267376; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=;
        b=BU9n4FKYzFoxw/19XinDsndlLSw02vgSrrD0vEROHKKlrmrGwS5RsIHLB6WKwmmP5t
         49aPq95E2Ri44tyoXIwdcDgffMoDhyzebFOJxvXFB2vMDWDqkxuEGdGCi/bXjaPugDej
         y2Dv4KTsunnq1sWmQTknXVjjLgn9QsDdR8jFP08JTpqQIQC0/u1ch6g2KPJnbmCuQ//H
         MZfQz/W8kRqw7kbK7Oo5GCUwg/8f+OQltOuegJHClGw3/kb4QVCeElWr4aVSkFa83kXO
         gWzuyLXlMP8DVzGkzT3FqygtY8Ccp/SIb2MXCPOEQYQ/AfeEod2O2S2ljO8Znqy3TD7Q
         afHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662576; x=1797267376;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HLAgc3GLf7QElPu4sZwicVa3tP+LYbNS6v1FEg8+HlY=;
        b=BAY6Lvi8Jg3/I+TlsmXIMXsxMjNNtJm/qSZXpqA8MTEOsFvllSjeIm7pQiMc5g0GpM
         Tf/CCG923B22eKE0j3ePnVlZKhle3GH/twQ5Yg5Bv2SOAKaeBnT0Jm/F69xwrY7xV3jN
         rwZ87QVjvjkS6PoK8mB4sNBhY96SFdQ6C1EWlJxyd8Xhq4GW1r6eRZAyzGQWvMUvkRaM
         onLeKMVeT/NmCMZII5j+SlpNIgDyXhNmUiw9aFZ+gu2qy6pRm8JonoXn84hxGcWed1XJ
         GyfsjERzuDgloUHzk6EMFsgmSyLlJuTMRGnsk+nXlNOGWC10BjniiLQf7y7zbqCDL/JR
         nQdQ==
X-Forwarded-Encrypted: i=1; AL+hErH8yubslpkF8gRsyA6tE+O8zClNolI+WOr1Zz7+cK0ZLkumtpZePTTSngWVQ5eoERbrvBO1iumuT2Xl5WI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGreSjXM7VgFRuHtEITPNAC6aENpbal9kVggWFMaHYT1338ro+h
	ss68cqnyJVvh0xr/XDdEmn2ZcYx64OQoKvm5CV7SJECvvs5qp0atYMrt
X-Gm-Gg: AZFdTZfdmQp1Em5MyaXrEPXlDyXPX2cZ2KSwN1IyoK/hYisGajyb8hdecniZ8W6QGNW
	GUVM0I73Epzbs0TpFWSVJ+RUYinKpo3HharfytqpFN+reJSpLSxIJXugOMSTfFVItSILjW2mv2x
	mMokCzliyuLFpwtcs0U72tsRHpXEfQwukD0BTVXKWiImp2docz7mez7o+bDq5eVRX7phVe6wuHV
	DtbDiy5tuxyCHSidzD6QuCHil80WrkKjxVy3oUqb8JenePrGCUVwoOV59FYk98Mn5BqCehfu74Y
	Zk+Oj4HgZ4+g4IMRvVm0DP3OKQO4evw+PxSTlN9MZP4PjavFTfNLW3AOo9B1d94R6to1ObKetpm
	9cZgyv1luCqmpo6pkmne7O4bALjLg/A2vooLSjahBN6V1jn0rdjcOgF8KOE/hwQLEE25n8yEA90
	iKfDo5pY6+ICxpJ/mptzcNGjqV/f6nvYHzBT3ypnC8YHqjtAhmb23Fn9Cg4GF94HQBW6v6dQC8h
	UqD53d0lVRqPmXAm7ntEs8XjK9innokApqkm9Z32VFxP+O3MCrfgIaqoanyk1AUcypEXliQyW69
	mJfzV5b2rEoeQ7+2X/92HoJpPF703TLV2/mQ9ZevGVc/s2FU8N6yi6gu7LxJQ9aGwDlFopuf
X-Received: by 2002:a05:6000:384:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4d1eae4563bmr20661832f8f.45.1796662576268;
        Mon, 07 Dec 2026 08:56:16 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:15 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:53 +0300
Subject: [PATCH 05/19] clk: mediatek: Add MT6895 apmixedsys clock support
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
Message-Id: <20261207-clk-mt6895-v1-5-50b3bea13c96@gmail.com>
References: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
In-Reply-To: <20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, Lee Jones <lee@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 mfd@lists.linux.dev, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2

Add the driver for the MT6895 apmixedsys PLLs. univpll, mmpll, tvdpll
and imgpll are shared with other masters and are voted through the
hardware voter.

MFD_SYSCON is selected because the hardware voter is looked up as a
syscon.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Kconfig                 |  10 +++
 drivers/clk/mediatek/Makefile                |   1 +
 drivers/clk/mediatek/clk-mt6895-apmixedsys.c | 128 +++++++++++++++++++++++++++
 3 files changed, 139 insertions(+)

diff --git a/drivers/clk/mediatek/Kconfig b/drivers/clk/mediatek/Kconfig
index def289c1d8c1..8ea40f08a24f 100644
--- a/drivers/clk/mediatek/Kconfig
+++ b/drivers/clk/mediatek/Kconfig
@@ -373,6 +373,16 @@ config COMMON_CLK_MT6797_VENCSYS
 	help
 	  This driver supports MediaTek MT6797 vencsys clocks.
 
+config COMMON_CLK_MT6895
+	tristate "Clock driver for MediaTek MT6895"
+	depends on ARM64 || COMPILE_TEST
+	select COMMON_CLK_MEDIATEK
+	select MFD_SYSCON
+	select REGMAP_MMIO
+	default ARCH_MEDIATEK
+	help
+	  This driver supports MediaTek MT6895 basic clocks.
+
 config COMMON_CLK_MT7622
 	tristate "Clock driver for MediaTek MT7622"
 	depends on ARCH_MEDIATEK || COMPILE_TEST
diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index a0bba466bb93..5e66dae32a41 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -34,6 +34,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_IMGSYS) += clk-mt6797-img.o
 obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
+obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-apmixedsys.c b/drivers/clk/mediatek/clk-mt6895-apmixedsys.c
new file mode 100644
index 000000000000..753650e17fda
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-apmixedsys.c
@@ -0,0 +1,128 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-pll.h"
+
+#define MT6895_PLL_FMAX		(3800UL * MHZ)
+#define MT6895_PLL_FMIN		(1500UL * MHZ)
+#define MT6895_INTEGER_BITS	8
+
+/* PLL voting registers in the hardware voter */
+static const struct mtk_pll_hwv_regs pll_hwv_regs = {
+	.set_ofs = 0x190,
+	.clr_ofs = 0x194,
+	.done_ofs = 0x140c,
+	.set_sta_ofs = 0x1464,
+	.clr_sta_ofs = 0x1468,
+};
+
+#define PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+		 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+		 _tuner_reg, _tuner_en_reg, _tuner_en_bit,		\
+		 _pcw_reg, _pcw_shift, _ops, _hwv_regs, _hwv_bit) {	\
+		.id = _id,						\
+		.name = _name,						\
+		.reg = _reg,						\
+		.pwr_reg = _pwr_reg,					\
+		.en_mask = _en_mask,					\
+		.flags = _flags,					\
+		.rst_bar_mask = _rst_bar_mask,				\
+		.fmax = MT6895_PLL_FMAX,				\
+		.fmin = MT6895_PLL_FMIN,				\
+		.pcwbits = _pcwbits,					\
+		.pcwibits = MT6895_INTEGER_BITS,			\
+		.pd_reg = _pd_reg,					\
+		.pd_shift = _pd_shift,					\
+		.tuner_reg = _tuner_reg,				\
+		.tuner_en_reg = _tuner_en_reg,				\
+		.tuner_en_bit = _tuner_en_bit,				\
+		.pcw_reg = _pcw_reg,					\
+		.pcw_shift = _pcw_shift,				\
+		.ops = _ops,						\
+		.hwv_regs = _hwv_regs,					\
+		.hwv_bit = _hwv_bit,					\
+	}
+
+#define PLL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+	    _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+	    _tuner_reg, _tuner_en_reg, _tuner_en_bit,			\
+	    _pcw_reg, _pcw_shift)					\
+		PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,	\
+			 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,	\
+			 _tuner_reg, _tuner_en_reg, _tuner_en_bit,	\
+			 _pcw_reg, _pcw_shift, NULL, NULL, 0)
+
+#define PLL_HWV(_id, _name, _reg, _pwr_reg, _en_mask, _flags,		\
+		_rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,		\
+		_tuner_reg, _tuner_en_reg, _tuner_en_bit,		\
+		_pcw_reg, _pcw_shift, _hwv_bit)				\
+		PLL_FULL(_id, _name, _reg, _pwr_reg, _en_mask, _flags,	\
+			 _rst_bar_mask, _pcwbits, _pd_reg, _pd_shift,	\
+			 _tuner_reg, _tuner_en_reg, _tuner_en_bit,	\
+			 _pcw_reg, _pcw_shift, &mtk_pll_hwv_ops,	\
+			 &pll_hwv_regs, _hwv_bit)
+
+static const struct mtk_pll_data plls[] = {
+	PLL(CLK_APMIXED_ARMPLL_LL, "armpll_ll", 0x208, 0x214, 0, PLL_AO, BIT(0),
+	    22, 0x20c, 24, 0, 0, 0, 0x20c, 0),
+	PLL(CLK_APMIXED_ARMPLL_BL, "armpll_bl", 0x218, 0x224, 0, PLL_AO, BIT(0),
+	    22, 0x21c, 24, 0, 0, 0, 0x21c, 0),
+	PLL(CLK_APMIXED_ARMPLL_B, "armpll_b", 0x228, 0x234, 0, PLL_AO, BIT(0),
+	    22, 0x22c, 24, 0, 0, 0, 0x22c, 0),
+	PLL(CLK_APMIXED_CCIPLL, "ccipll", 0x238, 0x244, 0, PLL_AO, BIT(0),
+	    22, 0x23c, 24, 0, 0, 0, 0x23c, 0),
+	PLL(CLK_APMIXED_MAINPLL, "mainpll", 0x350, 0x35c, 0xff000000,
+	    HAVE_RST_BAR | PLL_AO, BIT(23), 22, 0x354, 24, 0, 0, 0, 0x354, 0),
+	PLL_HWV(CLK_APMIXED_UNIVPLL, "univpll", 0x308, 0x314, 0xff000000,
+		HAVE_RST_BAR, BIT(23), 22, 0x30c, 24, 0, 0, 0, 0x30c, 0, 5),
+	PLL(CLK_APMIXED_MSDCPLL, "msdcpll", 0x360, 0x36c, 0, 0, BIT(0),
+	    22, 0x364, 24, 0, 0, 0, 0x364, 0),
+	PLL_HWV(CLK_APMIXED_MMPLL, "mmpll", 0x3a0, 0x3ac, 0xff000000,
+		HAVE_RST_BAR, BIT(23), 22, 0x3a4, 24, 0, 0, 0, 0x3a4, 0, 7),
+	PLL(CLK_APMIXED_ADSPPLL, "adsppll", 0x380, 0x38c, 0, 0, BIT(0),
+	    22, 0x384, 24, 0, 0, 0, 0x384, 0),
+	PLL_HWV(CLK_APMIXED_TVDPLL, "tvdpll", 0x248, 0x254, 0, 0, BIT(0),
+		22, 0x24c, 24, 0, 0, 0, 0x24c, 0, 9),
+	PLL(CLK_APMIXED_APLL1, "apll1", 0x328, 0x338, 0, 0, BIT(0), 32,
+	    0x32c, 24, 0x40, 0xc, 0, 0x330, 0),
+	PLL(CLK_APMIXED_APLL2, "apll2", 0x33c, 0x34c, 0, 0, BIT(0), 32,
+	    0x340, 24, 0x44, 0xc, 5, 0x344, 0),
+	PLL(CLK_APMIXED_MPLL, "mpll", 0x390, 0x39c, 0, PLL_AO, BIT(0),
+	    22, 0x394, 24, 0, 0, 0, 0x394, 0),
+	PLL_HWV(CLK_APMIXED_IMGPLL, "imgpll", 0x370, 0x37c, 0, 0, BIT(0),
+		22, 0x374, 24, 0, 0, 0, 0x374, 0, 13),
+};
+
+static const struct mtk_clk_desc apmixed_desc = {
+	.plls = plls,
+	.num_plls = ARRAY_SIZE(plls),
+};
+
+static const struct of_device_id of_match_clk_mt6895_apmixed[] = {
+	{ .compatible = "mediatek,mt6895-apmixedsys", .data = &apmixed_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_apmixed);
+
+static struct platform_driver clk_mt6895_apmixed_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-apmixed",
+		.of_match_table = of_match_clk_mt6895_apmixed,
+	},
+};
+module_platform_driver(clk_mt6895_apmixed_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 apmixedsys clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

