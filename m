Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662598;
	b=DLCgfBvo6lDRXMtymoLQuXU7tlXcjBXxhK9RR88JuLeWRK34L21T0SzOR+WSThl//lon
	 FNVyujkJVu3K6XOZ5zlGSzRt6qYNfwnnnC9D0XsGrwm6at9oIxShr2Fxrwiih+tFnNAbw
	 5Lz1FAy2XHiL3OAaVcGFFddZ/FVwEwC1KPDeqfxSQXjo/sNg29fm8CW+MMURz0rThaNu/
	 FqDGnHhDeOr8WsoK00aAVNrHOecyhWpPtydLfKjsu7s6Yg4TEfV1qvjN6vG9x7IPSlzc9
	 /o2xlQZCIvcjZK7ZYtn5ixJeA94hli/sYL+mS5o0JxSByxa5dNPz41AF/ro3/k9uITA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
	b=VCyFQD3T2YAiMkyqjmwjdxc4zaZDn0uHVH+hQ57MgynH3tRqFqjesjxO+LOWMUGkVu7f
	 RPayi9bFqPPc7kTBJM9ErqtiXMEN8Mu5Hfm1/fkulYPO+2xERFdZy6RT8/BMIN2mh9fm9
	 7bnIOZooiqDYtW2E4ODiT+mktw0kfZOVpDRNL95+clAlObPpUN2rv/Wsk7wVIoDSUADcB
	 Uam9lcf5aDubS/Nr6DYqEDZ141P6XT0hVWno7shnMyll3mHeWNmy2QRtkl6+acPxd9w6z
	 QnWV3oKXSPkpx7NBU6PPIQRtkSfiZasZWOhpVTuTt3Iun0SOxZXi4FfZ7DoIhKhEt5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kz4bGT+r;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DE2606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2DE2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kz4bGT+r
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-492690dd5daso2611022f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662596; x=1797267396; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
        b=kz4bGT+rwT5bgfo2Pvl+q0P87fGA6utJlAUFiDsF8eMOwHZTgpOSUPr4unQd3inTI6
         w3pGC0Md+t4sXejPkXCOVCtMVwJJw1rWBqmwwFoN6Aair6mmjExBoWvHpHO9PZlbVTeG
         YzBLkSQqm/50eD2aBiITe/VpWb9femsQAMEEU56Md67+kKn5i/sQ3uhAo0dyZZ98w9BS
         hY4ZDDoTv9zuVNWtJ8H6npYtUh7aPVXyxyci2/8wDGAT1ARRSrw72+E9kqxAXBFlYgDW
         jQCh4Hsudvet2Q3w/lofQADeyFe/hwR98APclWA5V8U3tdMDkzm8cjST5ZauJ5im5vbG
         Fq5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662596; x=1797267396;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DAohlkEfAqnjXVK5BMnvp3dwXgVEMDztLTub3/m1+p4=;
        b=hLUnH/K69TcazfcIs1Hl23lxgv85eA8MzjJh+r9/lLid3ml8g6up8GMdwp9BVygKvj
         inKFKdmgR5UYXUFOlLh1+X6mBP0a0D0m4i28GCPE9dW7ZIJD+Jr1oM5RHByA2n8ZjC/J
         0XkxPaUKRHb3vPTouA8t65X5AHEVJwPFKg8LflNj33oYWIIPtv+RFuY9GVT29hvzKUaR
         CDkMWAf2DTF0nycoM5VFYyYnByz6SNl1oYWh+i9rc35JWb8K3RFrMwS0hcAWj+cMNnoS
         P8SJJCZBX3RgEqVjCqGYJUXIe0H4H0/qNrVb1o2KJQOf2fLprLW/MiDJtuCnddW5CuMf
         TBVQ==
X-Forwarded-Encrypted: i=1; AL+hErGxCndwp7vqVcJormMf8VcRDIye5G2JuLSodDiTGhoQtm6Iddp02XieImLibpEWIUEYgWLcw1pEuJre8cg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFRorgIaMG0nLGrn8jdD29AtNYyhHIwJj4TF5pYTvWy/BU3UDd
	BACM2b4A+yfkVn/EGTXPfRudAZIlwEzhfiMDCIqxwhET+lGlJX6ILFMS
X-Gm-Gg: AZFdTZcU8yalLXmNPoribWc6Ez5kxb91VelT4YmLwLAscGETAx1hib8/t7OsCgK7/lc
	XZGfVpYOVX3i8h6sNMd00DJDYHRuywD6nldwqyfOl2tNv14A293xa7vtnUcZNobxkAIvTKTTVJS
	YFmfWkoD79uxnxogVJT8HLp+zVslpLptY/Ij3bZeVIkt45wdIX/PDm0qq1tQIs5Ky3VeDXuX7KG
	5IUOo7+1dF0WrMA2SAU7A/ld8oSTgrtSdY4kott6d/UK18szwikvaLLqaM5jsRJV4OQZABMUxKf
	syOXpqGYgFOjoMvRGPyrJq1ILHo8gD95nzvgi0NqLdTR/45qPEOaDW0g2eYadIoP966AzhuMefX
	/yTcW3VI3RyqwmFpJPwuBA6I5g2Iz7sT4ozgj5cbnF6cn+PQOpju/kFoJKcI/zEMc8OnITqo9Op
	VGIL/tyA2Bv73zcSazuIdJP+PiaT5nJitlZqRmaPQ95cFNTIdDwKal+ryhV00OXyzTQ3qBgCyrU
	jGKNnvdvmiiUpUSC2yyXEmDFdGfvNqHHh1Hx89UMmj+2jkzY7vwGu+EVVF9og1wOCoBIEOO4506
	0QqAAEuyfT6nIug+WyW/BJjukVc3+fMyZf5Li3jLDSdjzoaCFKtvBnMJfGRAbWd5uxpvXrpw5aj
	YJfBpcR9FqU0s7J/cwA==
X-Received: by 2002:adf:e008:0:20b0:48d:ee35:b3fe with SMTP id ffacd0b85a97d-4d1e291e0e9mr16270731f8f.8.1796662596330;
        Mon, 07 Dec 2026 08:56:36 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:e157:3256:2dc2:48fd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm31884996f8f.9.2026.12.07.08.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:35 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Mon, 07 Dec 2026 19:55:58 +0300
Subject: [PATCH 10/19] clk: mediatek: Add MT6895 vlpckgen clock support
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
Message-Id: <20261207-clk-mt6895-v1-10-50b3bea13c96@gmail.com>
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

Add the driver for the muxes of the MT6895 VLP clock generator, which
feed the SCP, SSPM, SPMI and PMIC wrapper blocks among others.

The vendor kernel for MT6895 references the GPT bus clock mux in
VLP_CLK_CFG_0 and the APEINT 66M mux in VLP_CLK_CFG_3, but does not
describe them. Take their layout and parents from the vendor driver
for MT6983, whose other VLP muxes mostly match those of MT6895. On the
stock firmware the frequency meter agrees with the selected inputs:
26 MHz for the GPT bus clock on input 0, and 65.2 MHz for APEINT 66M
on input 2, osc_d4 of the 260 MHz ULPOSC.

vlp_scp_spi_sel is described with a 2-bit field like vlp_scp_iic_sel:
both have the same four parents, which the 1-bit field in the vendor
driver could not select.

Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 drivers/clk/mediatek/Makefile              |   3 +-
 drivers/clk/mediatek/clk-mt6895-vlpckgen.c | 189 +++++++++++++++++++++++++++++
 2 files changed, 191 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/mediatek/Makefile b/drivers/clk/mediatek/Makefile
index c902531fae24..2cd1f94b0510 100644
--- a/drivers/clk/mediatek/Makefile
+++ b/drivers/clk/mediatek/Makefile
@@ -35,7 +35,8 @@ obj-$(CONFIG_COMMON_CLK_MT6797_MMSYS) += clk-mt6797-mm.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VDECSYS) += clk-mt6797-vdec.o
 obj-$(CONFIG_COMMON_CLK_MT6797_VENCSYS) += clk-mt6797-venc.o
 obj-$(CONFIG_COMMON_CLK_MT6895) += clk-mt6895-apmixedsys.o clk-mt6895-topckgen.o \
-				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o
+				   clk-mt6895-infra_ao.o clk-mt6895-peri_ao.o \
+				   clk-mt6895-vlpckgen.o
 obj-$(CONFIG_COMMON_CLK_MT6895_IMP_IIC_WRAP) += clk-mt6895-imp_iic_wrap.o
 obj-$(CONFIG_COMMON_CLK_MT2701) += clk-mt2701.o
 obj-$(CONFIG_COMMON_CLK_MT2701_AUDSYS) += clk-mt2701-aud.o
diff --git a/drivers/clk/mediatek/clk-mt6895-vlpckgen.c b/drivers/clk/mediatek/clk-mt6895-vlpckgen.c
new file mode 100644
index 000000000000..17c662935117
--- /dev/null
+++ b/drivers/clk/mediatek/clk-mt6895-vlpckgen.c
@@ -0,0 +1,189 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) 2021 MediaTek Inc.
+ * Author: Ren-Ting Wang <ren-ting.wang@mediatek.com>
+ * Copyright (c) 2026 Alexander Letuchiy <asalde.le1@gmail.com>
+ */
+#include <dt-bindings/clock/mediatek,mt6895-clock.h>
+
+#include <linux/module.h>
+#include <linux/platform_device.h>
+
+#include "clk-mtk.h"
+#include "clk-mux.h"
+
+static DEFINE_SPINLOCK(mt6895_clk_vlp_lock);
+
+static const char * const vlp_scp_parents[] = {
+	"tck_26m_mx9_ck",
+	"univpll_d4",
+	"univpll_d3",
+	"mainpll_d3",
+	"univpll_d6",
+	"apll1",
+	"mainpll_d4",
+	"mainpll_d7",
+	"osc_d10"
+};
+
+static const char * const vlp_pwrap_ulposc_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d7",
+	"osc_d8",
+	"osc_d16"
+};
+
+static const char * const vlp_dxcc_vlp_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d4_d2",
+	"mainpll_d4_d4",
+	"mainpll_d4_d8",
+	"osc_d10"
+};
+
+static const char * const vlp_spmi_parents[] = {
+	"tck_26m_mx9_ck",
+	"clk13m",
+	"osc_d8",
+	"osc_d10",
+	"osc_d16",
+	"osc_d7",
+	"clk32k",
+	"mainpll_d7_d8",
+	"mainpll_d6_d8",
+	"mainpll_d5_d8"
+};
+
+static const char * const vlp_pwm_vlp_parents[] = {
+	"osc_d10",
+	"osc_d4",
+	"clk32k",
+	"tck_26m_mx9_ck"
+};
+
+static const char * const vlp_axi_vlp_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d2",
+	"mainpll_d7_d4",
+	"mainpll_d7_d2"
+};
+
+static const char * const vlp_oscd10_26m_parents[] = {
+	"osc_d10",
+	"tck_26m_mx9_ck"
+};
+
+static const char * const vlp_26m_oscd10_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10"
+};
+
+static const char * const vlp_apeint_66m_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"osc_d4"
+};
+
+static const char * const vlp_sspm_parents[] = {
+	"tck_26m_mx9_ck",
+	"osc_d10",
+	"mainpll_d5_d2",
+	"ulposc",
+	"mainpll_d7"
+};
+
+static const char * const vlp_scp_iic_spi_parents[] = {
+	"tck_26m_mx9_ck",
+	"mainpll_d7_d2",
+	"mainpll_d5_d4",
+	"osc_d10"
+};
+
+static const struct mtk_mux vlp_ck_muxes[] = {
+	/* VLP_CLK_CFG_0 */
+	MUX_GATE_CLR_SET_UPD(CLK_VLP_SCP_SEL, "vlp_scp_sel",
+			     vlp_scp_parents, 0x008, 0x00c, 0x010,
+			     0, 4, 7, 0x004, 0),
+	MUX_CLR_SET_UPD(CLK_VLP_PWRAP_ULPOSC_SEL, "vlp_pwrap_ulposc_sel",
+			vlp_pwrap_ulposc_parents, 0x008, 0x00c, 0x010,
+			8, 3, 0x004, 1),
+	MUX_CLR_SET_UPD(CLK_VLP_GPT_BCLK_SEL, "vlp_gpt_bclk_sel",
+			vlp_26m_oscd10_parents, 0x008, 0x00c, 0x010,
+			16, 1, 0x004, 2),
+	MUX_CLR_SET_UPD(CLK_VLP_DXCC_VLP_SEL, "vlp_dxcc_vlp_sel",
+			vlp_dxcc_vlp_parents, 0x008, 0x00c, 0x010,
+			24, 3, 0x004, 3),
+	/* VLP_CLK_CFG_1 */
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_P_SEL, "vlp_spmi_p_sel",
+			vlp_spmi_parents, 0x014, 0x018, 0x01c,
+			0, 4, 0x004, 4),
+	MUX_CLR_SET_UPD(CLK_VLP_SPMI_M_SEL, "vlp_spmi_m_sel",
+			vlp_spmi_parents, 0x014, 0x018, 0x01c,
+			8, 4, 0x004, 5),
+	MUX_CLR_SET_UPD(CLK_VLP_DVFSRC_SEL, "vlp_dvfsrc_sel",
+			vlp_26m_oscd10_parents, 0x014, 0x018, 0x01c,
+			16, 1, 0x004, 6),
+	MUX_CLR_SET_UPD(CLK_VLP_PWM_VLP_SEL, "vlp_pwm_vlp_sel",
+			vlp_pwm_vlp_parents, 0x014, 0x018, 0x01c,
+			24, 2, 0x004, 7),
+	/* VLP_CLK_CFG_2 */
+	MUX_CLR_SET_UPD(CLK_VLP_AXI_VLP_SEL, "vlp_axi_vlp_sel",
+			vlp_axi_vlp_parents, 0x020, 0x024, 0x028,
+			0, 3, 0x004, 8),
+	MUX_CLR_SET_UPD(CLK_VLP_DBGAO_26M_SEL, "vlp_dbgao_26m_sel",
+			vlp_oscd10_26m_parents, 0x020, 0x024, 0x028,
+			8, 1, 0x004, 9),
+	MUX_CLR_SET_UPD(CLK_VLP_SYSTIMER_26M_SEL, "vlp_systimer_26m_sel",
+			vlp_26m_oscd10_parents, 0x020, 0x024, 0x028,
+			16, 1, 0x004, 10),
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_SEL, "vlp_sspm_sel",
+			vlp_sspm_parents, 0x020, 0x024, 0x028,
+			24, 3, 0x004, 11),
+	/* VLP_CLK_CFG_3 */
+	MUX_CLR_SET_UPD(CLK_VLP_SSPM_F26M_SEL, "vlp_sspm_f26m_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			0, 1, 0x004, 12),
+	MUX_CLR_SET_UPD(CLK_VLP_APEINT_66M_SEL, "vlp_apeint_66m_sel",
+			vlp_apeint_66m_parents, 0x02c, 0x030, 0x034,
+			8, 2, 0x004, 13),
+	MUX_CLR_SET_UPD(CLK_VLP_SRCK_SEL, "vlp_srck_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			16, 1, 0x004, 14),
+	MUX_CLR_SET_UPD(CLK_VLP_SRAMRC_SEL, "vlp_sramrc_sel",
+			vlp_26m_oscd10_parents, 0x02c, 0x030, 0x034,
+			24, 1, 0x004, 15),
+	/* VLP_CLK_CFG_4 */
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_SPI_SEL, "vlp_scp_spi_sel",
+			vlp_scp_iic_spi_parents, 0x038, 0x03c, 0x040,
+			0, 2, 0x004, 16),
+	MUX_CLR_SET_UPD(CLK_VLP_SCP_IIC_SEL, "vlp_scp_iic_sel",
+			vlp_scp_iic_spi_parents, 0x038, 0x03c, 0x040,
+			8, 2, 0x004, 17),
+};
+
+static const struct mtk_clk_desc vlpck_desc = {
+	.mux_clks = vlp_ck_muxes,
+	.num_mux_clks = ARRAY_SIZE(vlp_ck_muxes),
+	.clk_lock = &mt6895_clk_vlp_lock,
+};
+
+static const struct of_device_id of_match_clk_mt6895_vlpck[] = {
+	{ .compatible = "mediatek,mt6895-vlpckgen", .data = &vlpck_desc },
+	{ /* sentinel */ }
+};
+MODULE_DEVICE_TABLE(of, of_match_clk_mt6895_vlpck);
+
+static struct platform_driver clk_mt6895_vlpck_drv = {
+	.probe = mtk_clk_simple_probe,
+	.remove = mtk_clk_simple_remove,
+	.driver = {
+		.name = "clk-mt6895-vlpck",
+		.of_match_table = of_match_clk_mt6895_vlpck,
+	},
+};
+module_platform_driver(clk_mt6895_vlpck_drv);
+
+MODULE_DESCRIPTION("MediaTek MT6895 VLP clock generators driver");
+MODULE_LICENSE("GPL");

-- 
2.56.1

