Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621266;
	b=RB8A0Hv4W/WQpoWCcSAPOOMF6Mhco76Bi2QsWmyVwHAa5N1pnwH2CcUEyCbL8ZrygZOV
	 FNogc346J7dkygq9x2GPwVzHc9qgDAkI8E7QnTBoBksKJppGZ5hRYfQNo/j2VZ30Tnncm
	 RlxLNuCFbnrec6pAHvZQ7Qsdm/ecuFJb0nN/XIAZTxGOoBs6o3xRidcPZ8xZdkQomPJyb
	 gZWYQrtBSvJO1DxlO3E0W/9mYq0nn/FD9n/C5VaR0nvRsTzquD+pF37NAIHrLCheWHmGf
	 Dj6G7cpiErgSwFG75YzLv4Vw0PvVbz8qwohx5aa12YsIHSHcOcmLx/lb+QQPBFsEXGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621266;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=k1XfyzDYZJ53Azq8YbUcopKPS5ganbK+TY9YI6Trm5c=;
	b=2XAq9kiupDcjwSFEoQ0l5tbQzb5ddkDGcMEUPYjy2OuP/VI7K/+ayV1hFYR3tE9I9WMA
	 E3LVfFZDifUHgkFPTr19+ydNXqA+marQLI1EnR3tzTzqIOplmsAu94DGeHRM52ei9BPvT
	 2RZL16h9pAQ9M6MA6vBDFqag8wwDavfB9CdYuboEJleva2PdJnnD0PJSuZOXK9Skehyf9
	 CUrTUV0iTFdIQI1WZ5f7H7zjr/Ads+3K0pjkxR6qxU+3btjSCSf7/adixenU6Bs+nwd7+
	 l7iDim3Ie+c8bfmoQZT/iYsTId/kNt/8pQ3vbqFJBbZMsdIyqyO2k9UcIQ11YcLXP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Poaetcyt;
	arc=none smtp.remote-ip=103.209.128.176
Received: from mail-m128176.netease.com (mail-m128176.netease.com [103.209.128.176])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F63D606A31F;
	Wed, 30 Dec 2026 09:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F63D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Poaetcyt
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [58.22.7.114])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b9ff551;
	Wed, 30 Dec 2026 17:00:55 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Vinod Koul <vkoul@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Sandy Huang <hjc@rock-chips.com>,
	Zhang Yubing <yubing.zhang@rock-chips.com>,
	Frank Wang <frank.wang@rock-chips.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v1 2/2] phy: rockchip: usbdp: Support DP lane polarity inversion
Date: Wed, 30 Dec 2026 17:00:12 +0800
Message-Id: <20261230090012.347079-3-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230090012.347079-1-damon.ding@rock-chips.com>
References: <20261230090012.347079-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2c62e571f03a8kunmc015dac67e782
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFDSUNOT01LS0k3V1kYFggdWUFKV1ktWUFJV1kPCRoVCBIfWUFZQk4aSFZCQxhJSENCTk
	9PTk9WFRQJFhoXVRMBExYaEhckFA4PWVdZGBILWUFZTkNVSUlVTFVKSk9ZV1kWGg8SFR0UWUFZT0
	tIVUpLSEpKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=PoaetcytCLq7WdxDcnTKKUc9auPb5TiieNfX7MtlwM8HKwrpgSHuSU0CwLmnETkdrkW0ejFaT6u7fmNrsKTKu9jp0eBj9Ly80crMkKFsNzYgXKYs1oWm0Or7dGQFfpLtsJc39fBJcx0RQyeSgSqEz2WojJs62DPNkLZPVLGI7gs=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=k1XfyzDYZJ53Azq8YbUcopKPS5ganbK+TY9YI6Trm5c=;
	h=date:mime-version:subject:message-id:from;

Boards may route the USBDP PHY DisplayPort lanes with inverted polarity.
Add support for the rockchip,dp-lane-polarity-inverse property and
program the corresponding polarity inversion bit when configuring the
DP PHY.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
---
 drivers/phy/rockchip/phy-rockchip-usbdp.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/phy/rockchip/phy-rockchip-usbdp.c b/drivers/phy/rockchip/phy-rockchip-usbdp.c
index a8a73480283f..5700acb9c8ca 100644
--- a/drivers/phy/rockchip/phy-rockchip-usbdp.c
+++ b/drivers/phy/rockchip/phy-rockchip-usbdp.c
@@ -51,6 +51,7 @@
 #define CMN_DP_LINK_OFFSET			0x28c	/* cmn_reg00A3 */
 #define CMN_DP_TX_LINK_BW			GENMASK(6, 5)
 #define CMN_DP_TX_LANE_SWAP_EN			BIT(2)
+#define CMN_DP_TX_LANE_INV_EN			BIT(1)
 
 #define CMN_SSC_EN_OFFSET			0x2d0	/* cmn_reg00B4 */
 #define CMN_ROPLL_SSC_EN			BIT(1)
@@ -191,6 +192,7 @@ struct rk_udphy {
 	u32 dp_lane_sel[4];
 	u32 dp_aux_dout_sel;
 	u32 dp_aux_din_sel;
+	bool dp_lane_pol_inv;
 	unsigned int link_rate;
 	unsigned int lanes;
 	u8 bw;
@@ -984,6 +986,9 @@ static int rk_udphy_parse_dt(struct rk_udphy *udphy)
 	if (ret)
 		return ret;
 
+	udphy->dp_lane_pol_inv = device_property_read_bool(dev,
+							  "rockchip,dp-lane-polarity-inverse");
+
 	udphy->sbu1_dc_gpio = devm_gpiod_get_optional(dev, "sbu1-dc", GPIOD_OUT_LOW);
 	if (IS_ERR(udphy->sbu1_dc_gpio))
 		return PTR_ERR(udphy->sbu1_dc_gpio);
@@ -1332,6 +1337,9 @@ static int rk_udphy_dp_phy_configure(struct phy *phy,
 
 		regmap_update_bits(udphy->pma_regmap, CMN_DP_LINK_OFFSET, CMN_DP_TX_LINK_BW,
 				   FIELD_PREP(CMN_DP_TX_LINK_BW, udphy->bw));
+		regmap_update_bits(udphy->pma_regmap, CMN_DP_LINK_OFFSET, CMN_DP_TX_LANE_INV_EN,
+				   FIELD_PREP(CMN_DP_TX_LANE_INV_EN,
+					      udphy->dp_lane_pol_inv ? 1 : 0));
 		regmap_update_bits(udphy->pma_regmap, CMN_SSC_EN_OFFSET, CMN_ROPLL_SSC_EN,
 				   FIELD_PREP(CMN_ROPLL_SSC_EN, dp->ssc));
 		regmap_update_bits(udphy->pma_regmap, CMN_DP_RSTN_OFFSET, CMN_DP_CMN_RSTN,
-- 
2.34.1

