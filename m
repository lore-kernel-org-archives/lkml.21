Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161115;
	b=Svjv0Kdpx1vwi82S43Hq9KTvtZhaMy4EUOmChdLTbQDLoRUPtvY8FheUp1D0Ox5MQv5a
	 NlWQ9UqnIlx+0JCtJItYIfa8ZaHONeNYjZjECNRsg3IZ4bKtMdh+vZFKgXEcoGFuBmz1W
	 vuFdqBEfzpcL0cIyByilM3/44w2v/NL0gGqmDTv5+d2hOS9OTsuL9ueWEdVwSNh3uyzoo
	 skoEjtiAw4qKa6Ah1f0pkUV+IsI7n2enVpr78lz4NqOwZldIcvmQ7gMItmYUrk7Bk9dXP
	 VlNrVpn+8n1sHWhKfRupFMKfwBG8/lCB6IRxsgnP+R+CRCgQYeYEAvMufX+B2xON30A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161115;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ansyZbzqVc4rYrn9Esl7q/bzpmJdm/8oIkofP9DXoJo=;
	b=tl8Z6WQpoglkZ/kM51hpvQGHxQ2PaGl82+6DhP2NcOeQHjIcnYF2UhUlpNS4DjIc7agp
	 x+g3LDGrbKizebBl3TWDo4ZLrwSeWmefus8IpJsvAchy6abl8M9uER/pZ1KDSR3E8grpl
	 DTeqMhdmklsffBEsG+tkoA2rkJ5PQBsELEN2lhEzKbwwn6uRtFnREqaxWzsHz0CRJJWwa
	 MY/PKMqwKUd09mHs8RrcXJxZ1lQ9jFEs8ODBeTR/X0B+ojhSQhA219+vc7+dM0hPtx9ck
	 L2BP1tYPuYBVZ+aIxxJhPtQ5LpxL3Yu2po44IDrI4Fh2zPh7erq107qV66goufiyTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68EE606A697
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 11:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A68EE606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so1374808f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 03:25:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161113; x=1797765913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ansyZbzqVc4rYrn9Esl7q/bzpmJdm/8oIkofP9DXoJo=;
        b=GvJCSr0a08fjDKbCDC6J9+w3msxi0OaUM0sNftTK9VsA41OokvRpLe5/BHb1qQ2wTA
         0P2uWA8TBInnl3BjQhp7j01QqoFhXh5KMysIWgi/YbsfKfmBpLLv17WWuy9NuAbP/Oss
         ywKGvfXDchA0iKXGoUP52MvK7TS5PZos7a0tWg3hYpFwNPijwA81MtlZA4glOlRqrVfZ
         EVndiPVFGpVddEXwt9PjkxIR2Tge6Cjo3YNMlwjafdg9Lo3ojmbKpuytYKQkeUNOSqlJ
         zdrDzrEy4EOhjmGTrO5Kzz8l2Bs5Jk0JiPYB9GQ9yuvCbzyH5t2tnxHdeW75ZJ9TxQAL
         GEhg==
X-Forwarded-Encrypted: i=1; AL+hErH3vMhRZTXPL2JuUl1E5rU89ajhWC1PiYmmtN5MXF/vV9CUuUljt8Sz89u0DpydCa8FuImQnf8MuCUTPJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH869gWcV9r7PuXETn37eyLsQo2Bc3kym24hoKWW+L3/tV4XRts
	NxToSUEu++ycCs0rKVHQrEjb2zkjKN8amXja6e9vBjQM/B3Xce/eZc3N
X-Gm-Gg: AZFdTZfBfy1eeyWUrOrf6Xk/4lvG5dh0gfINsYQ28Vr4p+CiqdDC/ZqNAo73IwDnk5G
	GkpMCyxLeQcZw1Zipm8dEqgoTi4OsRkAhGjTjfUkv81eBGdOabE7H6HUpASgCXUO1LQUcMavoPz
	nkJ0fSvbwNeV/S4hw/khUsDV8GCS+9pBNxbRFCRAXXYkTEr1RkijXFbbo75jz4UUWx1fMM86NQX
	sC+FP5zarNLBbedaNT0cDG+QaG9qD0Rxhw2l3bccIYfNgqHOWdFKLTw/UfvHX5kDkbam2zb4GqI
	4CMpzklZrxY2Vz9kWZr1tur/4DKRFVcmWm7TDXqXExaRvyT8b+SBD0fexJrjl1PSRGWSO9xAYXy
	IGEBc611e3qDuEARhixt7jekghKMAbVk05zqMAcNbx2Nf3NUekwGnMBmmXhcIOeBHuvsN6IAE15
	o1832lNvcsr3BZt8zDvj1TRkfjgof2f2S3rBFTBALiqFKQ8D5rQ2W9iEyA4IXFY8oHi1DZIcYUY
	fprNfWP2cWczr9dUdAdZsN4TmrmbUSv3GBK2D2xY4hBQb4AOw/dZ8ZUe/I/8AvA/2TmLsCt3hHg
	I7SpmjPDlMk4MWX6pHQky/yMLfo2TqQhz4UX9vsq8WjfPMcT8MBnOmAHTT1/A1aRvWlCLE/t02S
	D2Z/007EQDqSsei5R/a5ZgKL/
X-Received: by 2002:a05:6000:2503:b0:4a6:ac28:eb57 with SMTP id ffacd0b85a97d-4e55a8cecd9mr5308383f8f.17.1797161112938;
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:12 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 02/10] phy: amlogic: phy-meson-g12a-usb2: add T7 support
Date: Sun, 13 Dec 2026 11:25:01 +0000
Message-ID: <20261213112510.961141-3-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/phy/amlogic/phy-meson-g12a-usb2.c | 95 ++++++++++++++++++++---
 1 file changed, 83 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb2.c b/drivers/phy/amlogic/phy-meson-g12a-usb2.c
index 5fe9d484d349..b20156ebf5a3 100644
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
+			fsleep(RESET_COMPLETE_TIME);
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

