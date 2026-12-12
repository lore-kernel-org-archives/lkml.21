Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071468;
	b=ZWUXFSqquiMcA6Vft6/5oCUcxZVtj+ds2MFqQTbCG+k4F3bNyr9K7U+MmfKgPimuNypH
	 yIDdKTQLoa3Fkx85anu5f987RQyNo1hktTiRxgNPS63zIbxJhnZ6F7hcs7sHK7RTsWEdt
	 KzfZeDReMg/scKYANQ4ISFd3MqAZymut7GHamhMOl3UmT3374+LLlQT2JlF3hX3MZly3/
	 +9AUhgie0swmzY7ty7ME0xoB1kKVfpvlqUQYH6b5taaxrPpo6Awr2nsxF55rzQ7OT4tti
	 tkBIupnOJ0VCwIqGj/bYiP3wCt0zzAPneaZiVcFEWlZhceFN9rPptkd20PBXfJMCI9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071468;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxie58zR4/JW7vqsXzF1LKErCaPavjE15MsKw9L73R8=;
	b=aPuHF3Ue0iTeXkw0Fg92cjurQMsYv0tcvgLd/F9afvcq9nkmFFqM7ENBKekzcJISFjXb
	 qs3VlHltwbeU8ZeJBJxp0TkYct7ejGsosGohB4UWEUB7J6JluwSgtiS8+9WtLSHv5d3IL
	 DlK49c4FAgW+kqahTFDQyjA6+tAWLEkDYORntPGlxZ1lplFHnJme7LF2smuC+ogbWxEAt
	 g1WaUtiyySG86CN0W2Ic249mTXoxgsUH1HSOOS8yK8IhBfgW4M+2u6nlVXmO4hiSlp22H
	 C2t2eOUB7U/8G0WMIWoSOM4V7pEJIZHVtisyekoHE1IWsig2wPikS6pEPcyoetFldRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A80E60A263E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:31:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A80E60A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso13710615e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:31:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071467; x=1797676267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxie58zR4/JW7vqsXzF1LKErCaPavjE15MsKw9L73R8=;
        b=Xq8Jmo0517VPv1RvAJCr5Z1aR3Zxn5AU+KoCv2ktHXPfGk0sFHq0alkhY9ZUcx1VC2
         9A1IBdawg0F9GvopJSnBq4EpWoMjQ4FQPvkVvdUDGJopjdjbWxjykhmbM6kXuT3ZxvZQ
         HaGOiyHkQHf2smlNo6ikf2LWbar5dXQrr2LuA5+lhxn7Jw59inOOYrncvCcYGLr3BaTk
         vG0DWEBr0q+ImqMu2xIrULLU8/LwFzKZTwvcKKb5Wwh1QsURqYko0RTZEoqvnIz6GvXH
         Ge+vnxDyesuNoMnJWk70a7zZ5ethQ8VKzk/7HP3T0Ef89TrW4b5c1gP88MXr8PixJAVC
         JDvQ==
X-Forwarded-Encrypted: i=1; AL+hErHjZzlspGKAwIiQ+IZEeMy6oox79xkD0OT9dVE/DSpdFW1blM9+hCHaTSkonXnqM5xxR1jE0haU+y0G/aE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1HozB5g4ZHDVpIkQSshGiEHueSbbboVS2MTBvR3OmSn9rLt/P
	Uji6RrHi+SRO7O7fHLR65ighr3sA9qladH9L4RBKiD8DdvDQQkYD2wa7
X-Gm-Gg: AZFdTZcRBUB6GGb6G/dIJmGBvUFCW9rALuQ4NFl8MaWAaBemVU+wfduKMQqbte6b5RV
	qPrhAEUUGPMREFuZSa+ap16agJLxvmOd3Mf3n03A2uzKi6NTSrYXNpsUwglrPBRUhsZBF1Oab7B
	gYXPE4SmAmLSfcR3GIW4I19rCZdVO8JkeRC/GYvlxuH3lLR5CAYr3jQxjuxNS9uasLhMwMUSRiQ
	r3p75xHPRz7qzmIDgwfPsyNDPVDFbubjod5/d33r4msB6osMR0n/EfniIRVw/venWdH1j1wTK/C
	bdS9AdsGMGLWeN3HQlq+TLdynUxPQB6GWoEyN6pTdSQZW9Z3nAqT65h0tOeSxqSahzNuvQN8bSs
	E/nUXLqD/z6e1dd2/YDKmBskuqBiJ91k8hONPBubzKDyxOEdFbSgqN+afFH3eBtkV8fvC59syaL
	VQGAX6Tzj1JbSJVD4Utx8XwNDIsPxTpXvjWXSdT+HQTrBG6H7IL7MTgkzMWfm/5dai5wmpgN4d9
	4b+YiXSx98LLP2Xs0xThslPYk4dK5C/Wo4hacsWDgdtfOsbjdwTquhWPK7+EKX8dE+eUprxgLjP
	BirPzjcxcO+LLuYdm9IcVS0eMIgBfHA6Hh35pH5ackKAFlMn8X5+NNvez71ekG5KtBaAAUxAnso
	YAm6ehqcbVQF84M94fG3PCLZ2
X-Received: by 2002:a05:600c:5493:b0:4bc:2e1b:ba0f with SMTP id 5b1f17b1804b1-4bc368d04bemr15841805e9.26.1797071466720;
        Sat, 12 Dec 2026 02:31:06 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:06 -0800 (PST)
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
Subject: [PATCH v2 8/9] phy: amlogic: phy-meson-g12a-usb3-pcie: add T7 support
Date: Sat, 12 Dec 2026 10:30:54 +0000
Message-ID: <20261212103055.170862-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

USB 3 devices on the Amlogic T7 only connect at high speed. The chip
has the G12A USB3 + PCIe combo PHY, but nothing sets it up.

The G12A sequence alone is not enough on the T7. The PHY must be held
in reset and released, the way the vendor driver does. The USB 3 lane
also needs its reference clock, spread spectrum and transmit levels set
in the USB control registers, and two analog settings differ from the
G12A.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../phy/amlogic/phy-meson-g12a-usb3-pcie.c    | 108 +++++++++++++++++-
 1 file changed, 103 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
index f94c08b17267..de65c9b2d2b6 100644
--- a/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
+++ b/drivers/phy/amlogic/phy-meson-g12a-usb3-pcie.c
@@ -10,6 +10,7 @@
 #include <linux/bitfield.h>
 #include <linux/bitops.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/phy/phy.h>
@@ -50,22 +51,50 @@
 	#define PHY_R5_PHY_CR_ACK				BIT(16)
 	#define PHY_R5_PHY_BS_OUT				BIT(17)
 
+#define PHY_R6							0x18
+	#define PHY_R6_SEL					GENMASK(18, 17)
+
+#define USB_R3							0x0c
+	#define USB_R3_P30_REF_SSP_EN				BIT(13)
+	#define USB_R3_P31_PCS_TX_DEEMPH_3P5DB			GENMASK(25, 20)
+
+#define USB_R7							0x1c
+	#define USB_R7_P31_SSC_EN				BIT(0)
+	#define USB_R7_P31_SSC_RANGE				GENMASK(3, 1)
+	#define USB_R7_P31_PCS_TX_DEEMPH_6DB			GENMASK(21, 16)
+	#define USB_R7_P31_PCS_TX_SWING_FULL			GENMASK(31, 25)
+
 #define PCIE_RESET_DELAY					500
 
+enum phy_g12a_usb3_pcie_soc {
+	PHY_G12A_USB3_PCIE_G12A,
+	PHY_G12A_USB3_PCIE_T7,
+};
+
 struct phy_g12a_usb3_pcie_priv {
 	struct regmap		*regmap;
 	struct regmap		*regmap_cr;
+	struct regmap		*regmap_usb;
 	struct clk		*clk_ref;
 	struct reset_control	*reset;
 	struct phy		*phy;
 	unsigned int		mode;
+	enum phy_g12a_usb3_pcie_soc soc;
 };
 
 static const struct regmap_config phy_g12a_usb3_pcie_regmap_conf = {
 	.reg_bits = 8,
 	.val_bits = 32,
 	.reg_stride = 4,
-	.max_register = PHY_R5,
+	.max_register = PHY_R6,
+};
+
+static const struct regmap_config phy_t7_usb3_regmap_conf = {
+	.name = "usb",
+	.reg_bits = 8,
+	.val_bits = 32,
+	.reg_stride = 4,
+	.max_register = USB_R7,
 };
 
 static int phy_g12a_usb3_pcie_cr_bus_addr(struct phy_g12a_usb3_pcie_priv *priv,
@@ -193,12 +222,57 @@ static const struct regmap_config phy_g12a_usb3_pcie_cr_regmap_conf = {
 	.disable_locking = true,
 };
 
+static int phy_t7_usb3_reset(struct phy_g12a_usb3_pcie_priv *priv)
+{
+	int ret;
+
+	ret = reset_control_assert(priv->reset);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+
+	ret = reset_control_deassert(priv->reset);
+	if (ret)
+		return ret;
+
+	usleep_range(100, 200);
+
+	return 0;
+}
+
+static void phy_t7_usb3_setup(struct phy_g12a_usb3_pcie_priv *priv)
+{
+	regmap_update_bits(priv->regmap, PHY_R6, PHY_R6_SEL,
+			   FIELD_PREP(PHY_R6_SEL, 2));
+
+	regmap_update_bits(priv->regmap_usb, USB_R3, USB_R3_P30_REF_SSP_EN,
+			   USB_R3_P30_REF_SSP_EN);
+
+	regmap_update_bits(priv->regmap_usb, USB_R7,
+			   USB_R7_P31_SSC_EN | USB_R7_P31_SSC_RANGE |
+			   USB_R7_P31_PCS_TX_DEEMPH_6DB |
+			   USB_R7_P31_PCS_TX_SWING_FULL,
+			   USB_R7_P31_SSC_EN |
+			   FIELD_PREP(USB_R7_P31_SSC_RANGE, 2) |
+			   FIELD_PREP(USB_R7_P31_PCS_TX_DEEMPH_6DB, 0x20) |
+			   FIELD_PREP(USB_R7_P31_PCS_TX_SWING_FULL, 127));
+
+	regmap_update_bits(priv->regmap_usb, USB_R3,
+			   USB_R3_P31_PCS_TX_DEEMPH_3P5DB,
+			   FIELD_PREP(USB_R3_P31_PCS_TX_DEEMPH_3P5DB, 0x15));
+}
+
 static int phy_g12a_usb3_init(struct phy *phy)
 {
 	struct phy_g12a_usb3_pcie_priv *priv = phy_get_drvdata(phy);
+	bool t7 = priv->soc == PHY_G12A_USB3_PCIE_T7;
 	int data, ret;
 
-	ret = reset_control_reset(priv->reset);
+	if (t7)
+		ret = phy_t7_usb3_reset(priv);
+	else
+		ret = reset_control_reset(priv->reset);
 	if (ret)
 		return ret;
 
@@ -208,6 +282,9 @@ static int phy_g12a_usb3_init(struct phy *phy)
 			   PHY_R0_PCIE_USB3_SWITCH,
 			   PHY_R0_PCIE_USB3_SWITCH);
 
+	if (t7)
+		phy_t7_usb3_setup(priv);
+
 	/*
 	 * WORKAROUND: There is SSPHY suspend bug due to
 	 * which USB enumerates
@@ -219,7 +296,8 @@ static int phy_g12a_usb3_init(struct phy *phy)
 	if (ret)
 		return ret;
 
-	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0, 20);
+	ret = regmap_update_bits(priv->regmap_cr, 0x1010, 0xff0,
+				 t7 ? 0x20 : 20);
 	if (ret)
 		return ret;
 
@@ -272,7 +350,7 @@ static int phy_g12a_usb3_init(struct phy *phy)
 
 	regmap_update_bits(priv->regmap, PHY_R1,
 			PHY_R1_PHY_LOS_BIAS | PHY_R1_PHY_LOS_LEVEL,
-			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, 4) |
+			FIELD_PREP(PHY_R1_PHY_LOS_BIAS, t7 ? 5 : 4) |
 			FIELD_PREP(PHY_R1_PHY_LOS_LEVEL, 9));
 
 	return 0;
@@ -402,6 +480,19 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regmap))
 		return PTR_ERR(priv->regmap);
 
+	priv->soc = (uintptr_t)of_device_get_match_data(dev);
+
+	if (priv->soc == PHY_G12A_USB3_PCIE_T7) {
+		base = devm_platform_ioremap_resource(pdev, 1);
+		if (IS_ERR(base))
+			return PTR_ERR(base);
+
+		priv->regmap_usb = devm_regmap_init_mmio(dev, base,
+							 &phy_t7_usb3_regmap_conf);
+		if (IS_ERR(priv->regmap_usb))
+			return PTR_ERR(priv->regmap_usb);
+	}
+
 	priv->regmap_cr = devm_regmap_init(dev, NULL, priv,
 					   &phy_g12a_usb3_pcie_cr_regmap_conf);
 	if (IS_ERR(priv->regmap_cr))
@@ -428,7 +519,14 @@ static int phy_g12a_usb3_pcie_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id phy_g12a_usb3_pcie_of_match[] = {
-	{ .compatible = "amlogic,g12a-usb3-pcie-phy", },
+	{
+		.compatible = "amlogic,g12a-usb3-pcie-phy",
+		.data = (void *)PHY_G12A_USB3_PCIE_G12A,
+	},
+	{
+		.compatible = "amlogic,t7-usb3-pcie-phy",
+		.data = (void *)PHY_G12A_USB3_PCIE_T7,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, phy_g12a_usb3_pcie_of_match);
-- 
2.56.1

