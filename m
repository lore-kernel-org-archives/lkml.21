Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795944495;
	b=ZP9j6dnthPOn5I6MA4/HCI9JiZLrX9+hf2OZHejLV+c+nRoSvYZvfetQjutk2z125oPi
	 za5xoot3KlowbOhEB1MpD7VZwUqbU4SgNFg02US/pYf5/7XHHf+jPTxaG7vZQ2VJJNqyZ
	 5W4oNh4RrSN4PwMZY7YsVmDsRXYEvObAK0nUohucaN5g6fn+4jUbFf+J7mmVP6+zsL1Na
	 6UneZLLC/hmzr75Z2ntR3JXweVpBh3AVp+hsKLeg+N2/IdVe3IzOEfZZIBH1SXXC/lFQE
	 N76WqjDP6EILuemoi4j/KZuHa+0OvBGhIOxMdahmWRnDJ5peHeS+jJC6bpJf0b49uew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795944495;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IQNiodbK3645v8GMP2KzIb6JQSL8JDv7xx7bgdfl12g=;
	b=eD+XiJsnrHA6V3ej5pNdyh9seZci3H/kzVJd6LyePyU9NcLHcjQDrTCbXZMCekqUABX+
	 Np4vR7nnKJVtiWBt4azsSUE8Wk+ZQyY/0xu14YgyfNxUXBNGXtow0F7oOquFrl2IbT2Tn
	 39vdFzPYaRVoac0aWD5mUzSB6h7e+GQzvky+iixxpja3oCHoOZHd4GkQ77qTpRoi4hcRH
	 uWVjRPMa2RO33hr+u94erYNxF80M3g4lH3BZI4R5A4CaTpv/+zffV/NAWoM+hp7rbCTPk
	 gKHEFBJwY4lA15RGQPyBbf76PpnZ7XctCc8+XOaJXHDVWL16/UgCOigHeuT020uRoOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE3A4606A33F
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 09:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE3A4606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso116722925e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:28:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944493; x=1796549293;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IQNiodbK3645v8GMP2KzIb6JQSL8JDv7xx7bgdfl12g=;
        b=dKrXND8WSZOsgAXGahdUlCtUSdR8yaD18DlJRj/Q17CuvcOCoWWFyonxte8urBnJwQ
         gLR8n3a44DVzacgGWcribt2pfYwmDnJmSDikOl1+yZh3xaotcfgJ8rmdW4ydwcGqZFlG
         8HQzIBIrQruzp/HqIPM4+b0qUJJQXnW+BDSf9m+x2yV7Lk+LtMpDZmlzVjNAJPpEcyef
         nw5vwJOSuO21Obyi7J6MwhQBTqXwKzpOJwulrGdA4piI2IKyLYbycOVb5j6m7+1bLywZ
         4ap1mN/9dU/X/92ye6545JdZsKL6mMBY3l8ym0a1If71gauKf6iPJDiwPtqrVaiv1kD5
         iBCg==
X-Forwarded-Encrypted: i=1; AL+hErGATY5UVVFUxT7FdCVasQ6MZ5dGyVak+ZZC5Welv7fKahT9LCCks++59omwOEyRgN6Mp0PxM5Isx/6aCa4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4K1aVUIGBSxyls0jJvzObk14xWWxW1hiXrdw4vkXgWqo3J02b
	NdZ/XQvULNgUGP44wxKGd0NSAO/MrI2Jj6f/iWXGwXPrpXagZWTlYyhh
X-Gm-Gg: AZFdTZcxnRp3if9/+Um6ZXAsIePzfUeFIM40XtPUggPp66UwMy8XOen4/L1PY6yzzKb
	u7t1tdtS+qHFglltaoIy4VDb6Zsj6Qw+YmuDeHROdmNx80fHFWcty68QkPEYRs+CF48Xd4hFdZt
	FiWxeKQHznVWxS1Z9HyI+9wX73AwAq5M1QqWJ1CSIvPMbD8oy/lLFl44ZjzfWCrtgsJwYnnCvJw
	9ptijZrVA7w62cTEoVk9nwd1EJ8KOwcg582DFpxaORcu4HJ/x3gvCYdRYq+nmQPHHW4lLinc66X
	+Fyxu7g/hNTDO9eWAVEMMCGjfYYBRvxR/4yg+0OVGvy/pHzWLEGsaJCusJTuKm7/FNiRJXPdQT8
	pdhrWuPOtes/vRipdPhABFTGOsSQwyUGbFs/Z+hviUnN1YXsE+AklRzilL9PXs9aDq3VtY99U/j
	qL/zibPBWzkvrgmwWPzPDIu5sLnSXHPyDmkoyE0iWpn8gSaOusyHBBU92h+Gll6JZ51hom+2L9w
	5JvmX7UE0YzYumA8pYTcYIv/CCyQXZdwbxwPqYI9w5qM4GDUWzx5sFTTsrY1xvUByn96JnGTubS
	8rkrPdQ6TqHw9OFZFVupAWe1zBYWYb7qiWYucDLSGTHz7Qvx4aMk+0692hGfFODRK+YhsRYbYn+
	chq98G2SRKPfOiI3Zb28bu+GwzUWJgG2vRO25IJbIxMxl6A==
X-Received: by 2002:a05:600d:8402:b0:4a3:5a91:5f61 with SMTP id 5b1f17b1804b1-4bb88806287mr477334805e9.14.1795944493048;
        Sun, 29 Nov 2026 01:28:13 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:12 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/9] phy: amlogic: phy-meson-g12a-usb2: add T7 support
Date: Sun, 29 Nov 2026 09:28:03 +0000
Message-ID: <20261129092810.146043-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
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

USB does not work on the Amlogic T7. The chip has the G12A USB 2 PHY,
but some tuning values differ, and the port also has to be released
from reset and set to host mode in its own control registers. Without
this the port never becomes ready. The T7 values come from the vendor
kernel and are close to the S4 ones.

A warm restart also leaves the PHY stuck: USB works after power-on but
fails after a reboot with "Host took too long to start", until the
power is removed. A short reset pulse does not clear this state. The
PHY must be held in reset for a moment and then released.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-g12a-usb2.c | 95 ++++++++++++++++++++---
 1 file changed, 83 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
index 5fe9d484d349..d0ef75439493 100644
--- a/drivers/phy/amlogic/phy-meson-g12a-usb2.c
+++ b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
@@ -13,6 +13,7 @@
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/regmap.h>
@@ -147,10 +148,21 @@
 #define RESET_COMPLETE_TIME					1000
 #define PLL_RESET_COMPLETE_TIME					100
 
+#define U2P_R0							0x0
+	#define U2P_R0_HOST_DEVICE				BIT(0)
+	#define U2P_R0_POWER_ON_RESET				BIT(3)
+	#define U2P_R0_ID_PULLUP				BIT(4)
+	#define U2P_R0_DRV_VBUS					BIT(5)
+#define U2P_R1							0x4
+	#define U2P_R1_PHY_READY				BIT(0)
+
+#define PHY_READY_TIMEOUT_US					1000
+
 enum meson_soc_id {
 	MESON_SOC_G12A  = 0,
 	MESON_SOC_A1,
 	MESON_SOC_S4,
+	MESON_SOC_T7,
 };
 
 struct phy_meson_g12a_usb2_priv {
@@ -158,9 +170,31 @@ struct phy_meson_g12a_usb2_priv {
 	struct regmap		*regmap;
 	struct clk		*clk;
 	struct reset_control	*reset;
+	void __iomem		*port_ctrl;
 	int                     soc_id;
 };
 
+static int phy_meson_t7_usb2_port_init(struct phy_meson_g12a_usb2_priv *priv)
+{
+	u32 val;
+
+	val = readl(priv->port_ctrl + U2P_R0);
+	val |= U2P_R0_POWER_ON_RESET;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	val |= U2P_R0_HOST_DEVICE | U2P_R0_ID_PULLUP | U2P_R0_DRV_VBUS;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	usleep_range(10, 20);
+
+	val &= ~U2P_R0_POWER_ON_RESET;
+	writel(val, priv->port_ctrl + U2P_R0);
+
+	return readl_poll_timeout(priv->port_ctrl + U2P_R1, val,
+				  val & U2P_R1_PHY_READY, 10,
+				  PHY_READY_TIMEOUT_US);
+}
+
 static const struct regmap_config phy_meson_g12a_usb2_regmap_conf = {
 	.reg_bits = 8,
 	.val_bits = 32,
@@ -178,7 +212,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = reset_control_reset(priv->reset);
+	if (priv->soc_id == MESON_SOC_T7) {
+		ret = reset_control_assert(priv->reset);
+		if (!ret) {
+			udelay(RESET_COMPLETE_TIME);
+			ret = reset_control_deassert(priv->reset);
+		}
+	} else {
+		ret = reset_control_reset(priv->reset);
+	}
 	if (ret) {
 		clk_disable_unprepare(priv->clk);
 		return ret;
@@ -224,7 +266,8 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	 * (0xac5f69e5) is the G12A R18 value with MPLL_DCO_CLK_SEL (bit 13)
 	 * set, which is exactly what the A1 path adds here.
 	 */
-	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4)
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
+	    priv->soc_id == MESON_SOC_T7)
 		value |= PHY_CTRL_R18_MPLL_DCO_CLK_SEL;
 
 	regmap_write(priv->regmap, PHY_CTRL_R18, value);
@@ -248,14 +291,14 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_ADJ_4_0, 0) |
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_VREF_4_0, 0) |
 		FIELD_PREP(PHY_CTRL_R20_USB2_BGR_DBG_1_0, 0);
-	/* S4 uses edge-drive trim 2; other SoCs use 3 */
-	if (priv->soc_id == MESON_SOC_S4)
+	/* S4 and T7 use edge-drive trim 2; other SoCs use 3 */
+	if (priv->soc_id == MESON_SOC_S4 || priv->soc_id == MESON_SOC_T7)
 		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 2);
 	else
 		value |= FIELD_PREP(PHY_CTRL_R20_USB2_EDGE_DRV_TRIM_1_0, 3);
 	regmap_write(priv->regmap, PHY_CTRL_R20, value);
 
-	if (priv->soc_id == MESON_SOC_G12A)
+	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_T7)
 		regmap_write(priv->regmap, PHY_CTRL_R4,
 			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_7_0, 0xf) |
 			     FIELD_PREP(PHY_CTRL_R4_CALIB_CODE_15_8, 0xf) |
@@ -263,13 +306,15 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 			     PHY_CTRL_R4_TEST_BYPASS_MODE_EN |
 			     FIELD_PREP(PHY_CTRL_R4_I_C2L_BIAS_TRIM_1_0, 0) |
 			     FIELD_PREP(PHY_CTRL_R4_I_C2L_BIAS_TRIM_3_2, 0));
-	else if (priv->soc_id == MESON_SOC_A1 ||
-		 priv->soc_id == MESON_SOC_S4) {
+
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4 ||
+	    priv->soc_id == MESON_SOC_T7)
 		regmap_write(priv->regmap, PHY_CTRL_R21,
 			     PHY_CTRL_R21_USB2_CAL_ACK_EN |
 			     PHY_CTRL_R21_USB2_TX_STRG_PD |
 			     FIELD_PREP(PHY_CTRL_R21_USB2_OTG_ACA_TRIM_1_0, 2));
 
+	if (priv->soc_id == MESON_SOC_A1 || priv->soc_id == MESON_SOC_S4) {
 		/* Analog Settings */
 		value = FIELD_PREP(PHY_CTRL_R13_MIN_COUNT_FOR_SYNC_DET, 7);
 		if (priv->soc_id == MESON_SOC_S4) {
@@ -287,23 +332,39 @@ static int phy_meson_g12a_usb2_init(struct phy *phy)
 	}
 
 	/* Tuning Disconnect Threshold */
-	value = FIELD_PREP(PHY_CTRL_R3_SQUELCH_REF, 0) |
+	value = FIELD_PREP(PHY_CTRL_R3_SQUELCH_REF,
+			   priv->soc_id == MESON_SOC_T7 ? 3 : 0) |
 		FIELD_PREP(PHY_CTRL_R3_DISC_THRESH, 3);
-	/* S4 wants a higher HS disconnect reference than the other SoCs */
-	if (priv->soc_id == MESON_SOC_S4)
+	/* S4 and T7 want a higher HS disconnect reference than the other SoCs */
+	if (priv->soc_id == MESON_SOC_S4 || priv->soc_id == MESON_SOC_T7)
 		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 3);
 	else
 		value |= FIELD_PREP(PHY_CTRL_R3_HSDIC_REF, 1);
 	regmap_write(priv->regmap, PHY_CTRL_R3, value);
 
-	if (priv->soc_id == MESON_SOC_G12A) {
+	if (priv->soc_id == MESON_SOC_G12A || priv->soc_id == MESON_SOC_T7) {
 		/* Analog Settings */
-		regmap_write(priv->regmap, PHY_CTRL_R14, 0);
+		if (priv->soc_id == MESON_SOC_T7)
+			regmap_update_bits(priv->regmap, PHY_CTRL_R14,
+					   PHY_CTRL_R14_DISCONNECT_THRESHOLD_S4,
+					   FIELD_PREP(PHY_CTRL_R14_DISCONNECT_THRESHOLD_S4,
+						      2));
+		else
+			regmap_write(priv->regmap, PHY_CTRL_R14, 0);
 		regmap_write(priv->regmap, PHY_CTRL_R13,
 			     PHY_CTRL_R13_UPDATE_PMA_SIGNALS |
 			     FIELD_PREP(PHY_CTRL_R13_MIN_COUNT_FOR_SYNC_DET, 7));
 	}
 
+	if (priv->soc_id == MESON_SOC_T7) {
+		ret = phy_meson_t7_usb2_port_init(priv);
+		if (ret) {
+			dev_err(priv->dev, "PHY not ready\n");
+			clk_disable_unprepare(priv->clk);
+			return ret;
+		}
+	}
+
 	return 0;
 }
 
@@ -348,6 +409,12 @@ static int phy_meson_g12a_usb2_probe(struct platform_device *pdev)
 
 	priv->soc_id = (uintptr_t)of_device_get_match_data(&pdev->dev);
 
+	if (priv->soc_id == MESON_SOC_T7) {
+		priv->port_ctrl = devm_platform_ioremap_resource(pdev, 1);
+		if (IS_ERR(priv->port_ctrl))
+			return PTR_ERR(priv->port_ctrl);
+	}
+
 	priv->regmap = devm_regmap_init_mmio(dev, base,
 					     &phy_meson_g12a_usb2_regmap_conf);
 	if (IS_ERR(priv->regmap))
@@ -391,6 +458,10 @@ static const struct of_device_id phy_meson_g12a_usb2_of_match[] = {
 		.compatible = "amlogic,s4-usb2-phy",
 		.data = (void *)MESON_SOC_S4,
 	},
+	{
+		.compatible = "amlogic,t7-usb2-phy",
+		.data = (void *)MESON_SOC_T7,
+	},
 	{ /* Sentinel */ }
 };
 MODULE_DEVICE_TABLE(of, phy_meson_g12a_usb2_of_match);
-- 
2.56.1

