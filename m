Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224277;
	b=3J9IlJqqgzDA/MBK45j9Y2BLFxSkflJGUzIm+8txzaG5qZTD25AmLDIIOz47XzdpEU9D
	 DrQW5YskZ2iBPWLIejii4rcnX/X3zWx5nMQ7/IVzsBmRx3ARCm85elflrpr8aT3qTL1RL
	 ln2063/b+oLkyFAX8Tq9APewHCA65OozZUR7g8HuD7fWegYPfEu9/jsUU8w1KIW0Kxwu2
	 bpnvUzovYhXQUW7lGgntmDyQFkEXnRfT39xtzJosQrp+sf2yOl7z/lgVXXpAIzbLpfq+G
	 rfuj7aRKv4aokWhM4MnrUZXD3oz0YiURbchaqviQhPifBAF4rjSkQtSQPanv7SkICwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224277;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=AceRGa5lDqIabXk8XWgRIXFMrYLZvIuYFzyod2yhXFA=;
	b=zDzr4XfY9G+8JJgLhImnXuRg/j0bp4iOEv2SsQN6KLonBmwI0lMyxiPd+2CcFAT1kkpj
	 cdLXlU5EPa/xc7QjwOLFjeLtEb9YcPMAXPlH8QcH8/h/iJ6VEq/UCfB5vgiv4IRCLd0HE
	 4ydVxG7WYz8qPdN7/MQcZ4/1D+6P0Ei8Vjg40e1ReEx9mmsxi+0w1HBdLe4GPUsOGI+/n
	 cJVpb0xIGcwxI4mc71iFwPRLY7OFoWWOeotl7XOscwL+Wg+pJrIpR/OgohNKxewNlC9mz
	 Ag8GF885AwcdYuds2T3q2k+BfPv0FUPbGMTQVVihLH/BHvwxlmxT1ODjjVGLKqD8fKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bw1Qc9NM;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D6E606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D6E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Bw1Qc9NM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id A7F0B4E41835;
	Wed,  2 Dec 2026 15:11:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 799006075F;
	Wed,  2 Dec 2026 15:11:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 38F3711EA1C02;
	Wed, 02 Dec 2026 16:11:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224269; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AceRGa5lDqIabXk8XWgRIXFMrYLZvIuYFzyod2yhXFA=;
	b=Bw1Qc9NMBjgC5sD5hmn601gvYbqpCDmIQXLxYAxHHxupWElCXQOBf73BDwDSPWxs9otYXp
	9BEsMOipySq7i4NUsb+Zlkp0gRizUXiuGOkIaqSs+NcGLHtgvr2Zl/0Z4vov2cfdhyDQbm
	GvvwujyRP4+B+Vj1UMhVez9jX255KeCPt/cjEDA/jSuSryo1nMU1GQixIOLgZ0qF7A5At+
	jYD3PTeANVwBUPwEd1I4AJsnxMQ8ImSgEZKgJ9rG6vwA7xCV5LYQx7Q2vpQCrV8pXYOE99
	O1/1TKjrhtbCwvSnZvWyMes88Z5qnfo0OjgKhzs+iqfyhq3K7inVuSFQBFy5dQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:09:03 +0100
Subject: [PATCH v2 18/22] phy: cadence-torrent: allow config on an
 already-configured DP link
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
Message-Id: <20261202-phy-cadence-torrent-ng-v2-18-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

Allow the DisplayPort link to be configured even when the PHY is already
configured, recovering the number of lanes actually in use from the
hardware in that case. When the probe finds the PHY already configured,
the DP lane count is read from the PHY_RESET register.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 36 ++++++++++++++++++++++++++++---
 1 file changed, 33 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 3b4d52ee7a53..0cbbedeefd87 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -1310,6 +1310,27 @@ static int tp_dp_verify_config(const struct tp_link *link,
 	return 0;
 }
 
+static void tp_dp_find_used_lanes(const struct tp_data *tp_data, struct tp_link *link)
+{
+	u32 mlane = link->mlane;
+	u32 used_lanes_mask;
+	u32 all_lane_mask;
+	u32 value;
+
+	all_lane_mask = ((1U << link->max_lanes) - 1) << mlane;
+	value = tp_reg_dptx_read(tp_data, PHY_RESET);
+
+	/* only keep the lanes not in reset */
+	used_lanes_mask = value & all_lane_mask;
+
+	/* only keep the lanes with Tx differential output not into electrical idle */
+	used_lanes_mask &= (~(value >> PMA_TX_ELEC_IDLE_SHIFT)) & all_lane_mask;
+
+	/* update the number of used lanes */
+	used_lanes_mask >>= mlane;
+	link->num_lanes = __ffs(~used_lanes_mask);
+}
+
 /* Configure lane count as required. */
 static void tp_dp_set_lanes(const struct tp_data *tp_data, struct tp_link *link, u32 num_lanes)
 {
@@ -1433,9 +1454,6 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 
 	guard(mutex)(&tp_data->lock);
 
-	if (tp_data->already_configured)
-		return 0;
-
 	if (link->phy_type != TYPE_DP)
 		return -EINVAL;
 
@@ -1617,6 +1635,16 @@ static const struct phy_ops cdns_torrent_phy_ops = {
 	.owner		= THIS_MODULE,
 };
 
+static void tp_init_already_configured_links_opts(struct tp_data *tp_data)
+{
+	for (u8 i = 0; i < tp_data->nb_links; ++i) {
+		struct tp_link *link = &tp_data->links[i];
+
+		if (link->phy_type == TYPE_DP)
+			tp_dp_find_used_lanes(tp_data, link);
+	}
+}
+
 static int tp_derived_refclk_enable(struct clk_hw *hw)
 {
 	struct tp_data *tp_data = tp_derived_refclk_to_tp_data(hw);
@@ -2750,6 +2778,8 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 		ret = tp_ref_clks_init(tp_data);
 		if (ret)
 			goto cleanup;
+	} else {
+		tp_init_already_configured_links_opts(tp_data);
 	}
 
 	ret = tp_dp_reg_base_init(pdev, tp_data);

-- 
2.56.1

