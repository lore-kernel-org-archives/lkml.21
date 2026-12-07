Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662590;
	b=Kp6hqvii+V7y4g0kjO9AS8X+mvOwAbXVNTapjnnH7uvmTI8gRJIOHOa3c4A1Cc/Pu6FJ
	 tBZtHYnVj7I8aDOGsl9m8woLXMxaWTksGFvXJ4/RSSoYYRYJblWr213FDFPInIBLs5Mi9
	 3I2r1ILpYTUIeGbmkjhG4bZkt0fah8RvUTbpIbVNtdrCr1+gbdQkcCixPDPPWUXu/g95F
	 ndCbQTNc0Z3j4RjpXm89Me1Uo/qA3wJnI7C3BEpIUWFA54VGYlUtPEZ2X5B6rk/vZHW4W
	 0VGV3kTJrY5bvV5haGr1lCRmq4h3bdLsEbUJwDMHo3Y07d+PGGdNiDvDXHqpYCAzVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
	b=g9Te2MfVnhm5BtE2cMDZReDhE3AFIrOLUxZxLH4/6VyYgLfaSjEg5FxUyIxW2EMlsrJE
	 XhaOueyrIEUNe5L+FWiuOUfNZLz6MngiQ+9bPCZyLBSjSq6HMA0hU15qgySLmJfYm3yz6
	 ckXrD9yWLRbtcUryuDiHzRAO0qmV4gEwM1rR7ai+fmJFs2cbJeZpHnJmktR8BPaBrXy+b
	 xKhIkE4G+iuDYjj2kXm/3CeyL2UNELQQ3ZlYNMdG/GOJgSboFeOqzLwT/dy14k9QYNISx
	 6/B8kIiAxYk70teimxBEzmeQNVqtlF9Ko8ubpBA/sa8QAL7XFIxIVqKZ/8IWhD21enA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCymwEGg;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C456C606A335
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C456C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aCymwEGg
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso31791445e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662588; x=1797267388; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=aCymwEGgs2zHcF3eXZCNG2ScyawvundYsMBWGuT2PohU21/a+Ok2D5Ma6ohvURqyuU
         w0p3jkc/NAlt+KRhiMoXY9QP9coVf+pgVR0E2eQbbj8AqbNd4EAqvoB8dO3bu18POoKd
         Ej0Xbq2pTKB5Mh5VU7RWuRWgAIlrVPNV6Vubw6qaI+Ay66F1dX6RPNioeX/WY7BLwtSJ
         0kvAVcpJxmL+/hEU9ALpYUvNb7yKgYqJxnPwQz9ndgKZFa17K3hCckn4C/shuju0ufh0
         8WSKzzRaLz17PcpovPyTii1YRI3NEdF9JIsPOxeTQgjgmBWOaZ7+NZsZszwLBjt+r+Jl
         4DXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662588; x=1797267388;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3jX3dSoIctd9KqTYkDDHmCXYIFyb8SGsKhkQBgn/o0=;
        b=Fk7y/ZapqHhLkAzzWiT9O1TTJmSHyHf1w+mh2cu2WXExoWptTsofyxV8MTeTRMXpNP
         zLoDgeESFWfIx8clb/P2WgR2bewJlDgePkanQmcLtE0Ym4niE6iFayrh2Rlhp+8xA9Kb
         8ls8V7jSwpWFhFFAFZ88dWtwqjkq+2Akti1C1jrF6FX/hBQ1K9iyiyMogAPR04KuXSIS
         R94UU7s3pwUctD0z454+cqd04PtQOYQs53BlzqmzMeJkBJ7USRvsqWTjoiPYHMh6rGBC
         zf2KtRyZLPfZy73l4Hz2JFQ63qraVHm+BlPNTpSwK7HTvJ58cHM8+NMACWAf/RY1ZJEh
         a0aQ==
X-Forwarded-Encrypted: i=1; AL+hErE/TYCSuCydqy6Tj5tlXAA8h6gCtlYE5zJPRFCzYQzpc5iqQyQhmQ+K0BTv8XKXhRi422RZ7+4gW3Cxop4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9aU0rmkFRU7R2SXmIsdK/136Tqc77LcWNG4HcvZh3hvdLFE5mM
	gXF2k1evNy8rrGcUErwmHei2OFhBCkc2XHPbRkCF6wxZQk2Zb/s4m/gC
X-Gm-Gg: AZFdTZeBkLUbMIDXpwAvVrMTXNqgtRtafHzD5DHR8mpJw1O1P7uV6tRToqfCduk+L7P
	9+NIQTpHk2rP6Eo12zp2XTIi5DA28IzmGbsq8C0iY8ExEUxMOJc+PF2KSG6B3/7TnTlPkcn8Tvt
	H4DVmmmIUBb7Vq9BKM9MvZ51t2dWq6rdQ4DggxsqKn3x2w3PeX5LL07ibUE70IHz35ZhiJ8aRtv
	l2BqMyXYVAJLhYe8OvqGT7KS6CWIhYTZEaT15oRr5uuvYWc9qTuu3gjke9kLrZUdY/NIG5aSwRu
	gUNxBXr9i8GhieTrsXeH8g5Gv0Fs0VShvHdxntILjZhvk4SLF9fDDRaLpCMAjhQpqFId8yPgQLW
	NXu0JYX9AP4P54CBlddjjFwb6iPWdoZsp2Tn9PK40aZKQ1PAySj84N64cOEIcFbgURc2UgFb+Kp
	WpPbeOOGkfezTpOOsvp4o26lznX6fR7aY0cNDUboznkvE+/l/0m8lspqZYQGa+5D813Que1WsSN
	MK5q4Jv5gYJooo+UlDCLADlb6bim2WCgGacvEtm3t04BH2vmXfvowCb52n7o9Gz6txgnKgKxWz6
	RlnIiLRIwY9Vg/FpZQREryCyn+6pijeIRtyqOZSHBRDVG0l/ffKyl/VZvOpus2Pn3Z9BAw+J
X-Received: by 2002:a05:600c:670d:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bbeb6ef3a8mr222911545e9.4.1796662588220;
        Mon, 07 Dec 2026 08:56:28 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:27 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:56 +0300
Subject: [PATCH 08/19] clk: mediatek: Add MT6895 pericfg_ao clock support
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
Message-Id: <20261207-clk-mt6895-v1-8-50b3bea13c96@gmail.com>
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

Add the driver for the MT6895 pericfg_ao clock gates. Unlike the
pericfg_ao of other recent MediaTek SoCs, each gate group has no
separate set and clear registers: a single register gates the clocks
whose bits are set.

The vendor driver parents the gates of the second USB port to the muxes
of the first one, usb_sel and ssusb_xhci_sel. Parent them to usb_1p_sel
and ssusb_xhci_1p_sel instead: the second port does not release its sys
clock domain from reset while usb_1p_sel is gated, nor its xhci clock
domain while ssusb_xhci_1p_sel is gated, whatever the state of usb_sel
and ssusb_xhci_sel.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile             |   2 +-
 drivers/clk/mediatek/clk-mt6895-peri_ao.c | 107 ++++++++++++++++++++++++++++++
 2 files changed, 108 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index 9a280915976f..06db20ffaac2 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,7 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
 obj-$(CONFIG_COMMON_CLK_MT2701_BDPSYS) += clk-mt2701-bdp.o
diff --git a/drivers/clk/mediatek/clk-mt6895-peri_ao.c b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
new file mode 100644
index 000000000000..4b0e86e118f1
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-peri_ao.c
@@ -0,0 +1,107 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/clk-provider.h>
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-gate.h"
+#include "clk-mtk.h"
+
+static const struct mtk_gate_regs perao0_cg_regs = {
+	.set_ofs = 0x3c,
+	.clr_ofs = 0x3c,
+	.sta_ofs = 0x3c,
+};
+
+static const struct mtk_gate_regs perao1_cg_regs = {
+	.set_ofs = 0x40,
+	.clr_ofs = 0x40,
+	.sta_ofs = 0x40,
+};
+
+#define GATE_PERAO0(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao0_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+#define GATE_PERAO1(_id, _name, _parent, _shift)			\
+	GATE_MTK(_id, _name, _parent, &perao1_cg_regs, _shift,		\
+		 &mtk_clk_gate_ops_no_setclr)
+
+static const struct mtk_gate perao_clks[] = {
+	/* PERAO0 */
+	GATE_PERAO0(CLK_PERI_AO_UART0, "peri_ao_uart0", "uart_sel", 0),
+	GATE_PERAO0(CLK_PERI_AO_UART1, "peri_ao_uart1", "uart_sel", 1),
+	GATE_PERAO0(CLK_PERI_AO_UART2, "peri_ao_uart2", "uart_sel", 2),
+	GATE_PERAO0(CLK_PERI_AO_PWM_HCLK, "peri_ao_pwm_hclk",
+		    "peri_axi_sel", 8),
+	GATE_PERAO0(CLK_PERI_AO_PWM_BCLK, "peri_ao_pwm_bclk", "pwm_sel", 9),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK1, "peri_ao_pwm_fbclk1",
+		    "pwm_sel", 10),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK2, "peri_ao_pwm_fbclk2",
+		    "pwm_sel", 11),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK3, "peri_ao_pwm_fbclk3",
+		    "pwm_sel", 12),
+	GATE_PERAO0(CLK_PERI_AO_PWM_FBCLK4, "peri_ao_pwm_fbclk4",
+		    "pwm_sel", 13),
+	GATE_PERAO0(CLK_PERI_AO_BTIF, "peri_ao_btif", "peri_axi_sel", 14),
+	GATE_PERAO0(CLK_PERI_AO_DISP, "peri_ao_disp", "disp_pwm_sel", 15),
+	GATE_PERAO0(CLK_PERI_AO_DISP_H, "peri_ao_disp_h", "disp_pwm_sel", 16),
+	GATE_PERAO0(CLK_PERI_AO_SPI0_BCLK, "peri_ao_spi0_bclk", "spi_sel", 17),
+	GATE_PERAO0(CLK_PERI_AO_SPI1_BCLK, "peri_ao_spi1_bclk", "spi_sel", 18),
+	GATE_PERAO0(CLK_PERI_AO_SPI2_BCLK, "peri_ao_spi2_bclk", "spi_sel", 19),
+	GATE_PERAO0(CLK_PERI_AO_SPI3_BCLK, "peri_ao_spi3_bclk", "spi_sel", 20),
+	GATE_PERAO0(CLK_PERI_AO_SPI4_BCLK, "peri_ao_spi4_bclk", "spi_sel", 21),
+	GATE_PERAO0(CLK_PERI_AO_SPI5_BCLK, "peri_ao_spi5_bclk", "spi_sel", 22),
+	GATE_PERAO0(CLK_PERI_AO_SPI6_BCLK, "peri_ao_spi6_bclk", "spi_sel", 23),
+	GATE_PERAO0(CLK_PERI_AO_SPI7_BCLK, "peri_ao_spi7_bclk", "spi_sel", 24),
+	/* PERAO1 */
+	GATE_PERAO1(CLK_PERI_AO_DMA_BCLK, "peri_ao_dma_bclk",
+		    "peri_axi_sel", 5),
+	GATE_PERAO1(CLK_PERI_AO_USB_FRMC, "peri_ao_usb_frmc",
+		    "univpll_192m_d4", 8),
+	GATE_PERAO1(CLK_PERI_AO_USB_SYS, "peri_ao_usb_sys", "usb_sel", 10),
+	GATE_PERAO1(CLK_PERI_AO_USB_XHCI, "peri_ao_usb_xhci",
+		    "ssusb_xhci_sel", 11),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_FRMC, "peri_ao_usb1p_frmc",
+		    "univpll_192m_d4", 15),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_SYS, "peri_ao_usb1p_sys",
+		    "usb_1p_sel", 17),
+	GATE_PERAO1(CLK_PERI_AO_USB1P_XHCI, "peri_ao_usb1p_xhci",
+		    "ssusb_xhci_1p_sel", 18),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1, "peri_ao_msdc1", "msdc30_1_sel", 21),
+	GATE_PERAO1(CLK_PERI_AO_MSDC1_HCLK, "peri_ao_msdc1_hclk",
+		    "peri_axi_sel", 22),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2, "peri_ao_msdc2", "msdc30_2_sel", 23),
+	GATE_PERAO1(CLK_PERI_AO_MSDC2_HCLK, "peri_ao_msdc2_hclk",
+		    "peri_axi_sel", 24),
+};
+
+static const struct mtk_clk_desc perao_desc = {
+	.clks = perao_clks,
+	.num_clks = ARRAY_SIZE(perao_clks),
+};
+
+static const struct of_device_id of_match_clk_mt6895_peri_ao[] = {
+	{ .compatible = "mediatek,mt6895-pericfg-ao", .data = &perao_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_peri_ao);
+
+static struct platform_driver clk_mt6895_peri_ao_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-peri_ao",
+		.of_match_table = of_match_clk_mt6895_peri_ao,
+	},
+};
+module_platform_driver(clk_mt6895_peri_ao_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 peripheral clocks driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

