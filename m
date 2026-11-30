Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796004519;
	b=EilwD1WaaHCYSnRSfy7t5xM0b9DuILDU2mRDKN4deLl9xEn83UjkvnRbgiPwDd+xXhur
	 LGRlGfcjJq25y5fvmFCluqBIYisvYF3ThXJ0QBPp8hTix9LCfPxJ4vKl8q7tevueFLFzD
	 zCG7JZZ+aWCkBYHKHI2GSN86V6sasGnv1roWEu4hBjpkC6j3Pguv0SXU+rzkzxQcXeAZy
	 9yolAIb8T3Zmaf7dOLFsg7FQpUpS9BUxFRTYeLfCG/s9z9th4lroI5h/kJMkyJ29QfuQ1
	 3iUNnkqu0FMQS4WDng4RSNmmSfqf4y1gGvXW4F4Db0aSRThfIDoQ8N4eW1ArlRMiveQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796004519;
	h=DMARC-Filter:Received:DKIM-Signature:X-GPT-Reason:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H1To/lK32nSJQIv7MtDIhzGQIxn3cpBlDKH1xuIG2B4=;
	b=uhXCaa1MEEtCcCcOcFzMBD3UJJk26Y1rYSzOvceRT1GU8EsXQKIONxim/MQKzvQgYk1L
	 EAoJ/tmzibBqyXkcmvGwoILEdeC/rw8JIQ50t9ZGo6IFGYbDj+WUA/M4j1WycQQU4jofG
	 678kpi6uVJOs6hAV4DugQGb6UIwJauJkNgiXVugePzBM/hnYZIHzXQ6P6sIt0DrIt4Yl/
	 ycRH/5+QwEwFwZ6y5/Krsr9pZeIE0Ci4zm23/yO6+zKnrqjLdOh4G2P69+cWNM/ue7Emy
	 bf1n4NYXlHH/Cs0/dRsztsI1jeQT1JZrv0fykX1bwLkn81YQ5YV4RvnZ4YV0P1B5G1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=NEepFVUV;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2186606A329;
	Mon, 30 Nov 2026 02:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2186606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=NEepFVUV
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 1FDDA411A9;
	Mon, 30 Nov 2026 13:08:31 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796004511;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=H1To/lK32nSJQIv7MtDIhzGQIxn3cpBlDKH1xuIG2B4=;
	b=NEepFVUV9LMRufHvabHAOAffpUzkKrqYgIV8+jdhZOA7cCSCDfGLuj3vPw2G2vhaS1WLlI
	P4InS5KQhctT4pB0fhjU+hpmpJTmewpx2MtyBk+UVC0rq+sjfG6J2E3vEPtsvRi6ZNDcvt
	pofxxreyvhZDISiKx4U/R+fMSdvbhC2hAdJKPSWx1ZFJMdePsAneF2JjaTM1T1IZ6ZlCI2
	4v3EK+DKdOge4i2ySrDB0OVy1oQvXL2XWbTgGUYePoW1N1+XzZ/+8PbeUUQq+nQYDYyiGv
	4qYtEqhFucqHAzL+GVFx/DOLXn3z9WttQFVxiIf23VQ6vyP5Y86XAJXUoTCDcQ==
X-GPT-Reason: This email is classified as legitimate personal/professional
	correspondence. The sender (alastair@d-silva.org) perfectly matches
	the intended recipient mailbox (alastair@d-silva.org), and the
	content is a technical "RFC PATCH" regarding "soc: sunxi: sram" which
	is consistent with software engineering or kernel development.
	There are no phishing red flags, no urgency tactics, no suspicious
	links, and the From/Return-Path domains align perfectly with the
	mailbox's known identity.
From: Alastair D'Silva <alastair@d-silva.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [RFC PATCH 04/13] soc: sunxi: sram: Add A733 system-control RESCAL support
Date: Mon, 30 Nov 2026 13:07:49 +1100
Message-ID: <20261130020758.3593663-5-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130020758.3593663-1-alastair@d-silva.org>
References: <20261130020758.3593663-1-alastair@d-silva.org>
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

Register a syscon regmap for the Allwinner A733 system control block so
consumers such as the HDMI TOP PHY can access the RESCAL calibration
register.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/soc/sunxi/sunxi_sram.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/sunxi/sunxi_sram.c b/drivers/soc/sunxi/sunxi_sram.c
index 2ccaeacf8c70..9651ed5c5c6c 100644
--- a/drivers/soc/sunxi/sunxi_sram.c
+++ b/drivers/soc/sunxi/sunxi_sram.c
@@ -328,6 +328,7 @@ EXPORT_SYMBOL(sunxi_sram_release);
 struct sunxi_sramc_variant {
 	int num_emac_clocks;
 	bool has_ldo_ctrl;
+	bool has_rescal_ctrl;
 	bool has_ths_offset;
 };
 
@@ -357,9 +358,15 @@ static const struct sunxi_sramc_variant sun55i_a523_sramc_variant = {
 	.num_emac_clocks = 2,
 };
 
+static const struct sunxi_sramc_variant sun60i_a733_sramc_variant = {
+	.num_emac_clocks = 2,
+	.has_rescal_ctrl = true,
+};
+
 #define SUNXI_SRAM_THS_OFFSET_REG	0x0
 #define SUNXI_SRAM_EMAC_CLOCK_REG	0x30
 #define SUNXI_SYS_LDO_CTRL_REG		0x150
+#define SUNXI_SYS_RESCAL_CTRL_REG	0x160
 
 static bool sunxi_sram_regmap_accessible_reg(struct device *dev,
 					     unsigned int reg)
@@ -373,6 +380,8 @@ static bool sunxi_sram_regmap_accessible_reg(struct device *dev,
 		return true;
 	if (reg == SUNXI_SYS_LDO_CTRL_REG && variant->has_ldo_ctrl)
 		return true;
+	if (reg == SUNXI_SYS_RESCAL_CTRL_REG && variant->has_rescal_ctrl)
+		return true;
 
 	return false;
 }
@@ -396,7 +405,7 @@ static const struct regmap_config sunxi_sram_regmap_config = {
 	.val_bits       = 32,
 	.reg_stride     = 4,
 	/* last defined register */
-	.max_register   = SUNXI_SYS_LDO_CTRL_REG,
+	.max_register   = SUNXI_SYS_RESCAL_CTRL_REG,
 	/* other devices have no business accessing other registers */
 	.readable_reg	= sunxi_sram_regmap_accessible_reg,
 	.writeable_reg	= sunxi_sram_regmap_accessible_reg,
@@ -424,7 +433,8 @@ static int __init sunxi_sram_probe(struct platform_device *pdev)
 	if (IS_ERR(base))
 		return PTR_ERR(base);
 
-	if (variant->num_emac_clocks || variant->has_ldo_ctrl) {
+	if (variant->num_emac_clocks || variant->has_ldo_ctrl ||
+	    variant->has_rescal_ctrl) {
 		regmap = devm_regmap_init_mmio(dev, base, &sunxi_sram_regmap_config);
 		if (IS_ERR(regmap))
 			return PTR_ERR(regmap);
@@ -486,6 +496,10 @@ static const struct of_device_id sunxi_sram_dt_match[] = {
 		.compatible = "allwinner,sun55i-a523-system-control",
 		.data = &sun55i_a523_sramc_variant,
 	},
+	{
+		.compatible = "allwinner,sun60i-a733-system-control",
+		.data = &sun60i_a733_sramc_variant,
+	},
 	{ },
 };
 MODULE_DEVICE_TABLE(of, sunxi_sram_dt_match);
-- 
2.53.0

