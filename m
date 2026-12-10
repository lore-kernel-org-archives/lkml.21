Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914786;
	b=NKKgqcxBpUmx95nVjZN/kPSnS9FA2aJsti/l8qNa8cAjZ5c/RqzPpZ3ubTOQ2NUztQ/Y
	 9zrdvU7hKl2k5ezx2HqFn8wQDIVF6Vstxu/UYYsipbMnfh/WpUmDRu29TgZKF2rJw80u9
	 6xTpS/ZDFyGhHDVx1+xwhzYF6XwogNVAC7HiFgSelOWISUITuF1I7ihANU3Qbl5rsGOtl
	 PYAidv4ieS13+MiI2StHaW3ieUgyFvkzgxTdwYRMA+UTiWfM46MTJiycjF+xSrsrlrL4h
	 nQ9eO9shYahx4lVIYg6fJwmqMJz0dK5IikLMC13n7/lZXqusNe7R5LVgFfvbXfJyD2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914786;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=AW/3+huGEDDdiB/Id/mEWcYL8p+GG7iQULodUb+E4hI=;
	b=GP5Khn5HIzY/ixxNyj3dlshZy1zzpZfZIm33/yIIC88gYDa9nzxb31Fw8mDreQStCTnx
	 7AQNgnjyrWsA7QV5hYlx79IAT0fpm5i+i6KB4tzLH+9LmwohvaHd9DSG+YR/EfbvhFTfB
	 bzJEWZhPv0hkoNegcZuZY+XHrky/SCbVB/oevZ3OTAznvE3e8KiHVDs1U+o9/H6V43Twy
	 8LKS3qaA56U9Dt92DuRdrQ72LOqZjWr9fDmT+Lh4o/uOXwCcFsUwQrOf4b019OCYyjkjG
	 A5YGwh6/Rj4lk2eR8Iajra6Ax4BI/X3DBmmhmpL0Z8Sb2pmNuis1MmXhRZDpFVLjd3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vAW2nhvP;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D641A606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D641A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=vAW2nhvP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id EF98DC026E3;
	Thu, 10 Dec 2026 14:59:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5C2BE604ED;
	Thu, 10 Dec 2026 14:59:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 400F611ED12D8;
	Thu, 10 Dec 2026 15:59:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914781; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AW/3+huGEDDdiB/Id/mEWcYL8p+GG7iQULodUb+E4hI=;
	b=vAW2nhvPWL0025pXA0fHb8aRKLNOeY587yiHx+JFYyx9PdL+cBHYbxfUIItG2wg6gOq3DS
	1viTUC6xGO4Zz6n6h3tlakHQKCiKKs6PIaERxxB1F84hwEIF1G4mOunvkrgJ2/piFI+7eb
	sdoseONjcwl6PEr/JI7ykayJbmBZXm96K/9JyYlRZOEDhfB9nvIRnmNt7yLuPeUE8J1YVn
	CqEUs4rTfsK3hhiXRvdUJ6SDQQ055Dr15GfTR9A2yBzzn/oKNRvAlYP+1cLP5upLLFGzAb
	/JOSy04VF/wjAOPPaDqJ8U2vbX7thIYNE3GU0tHn8y3biXaQKBqLuUNuHBbKdQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:24 +0100
Subject: [PATCH v3 16/21] phy: cadence-torrent: allow config on an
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-16-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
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
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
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

Allow DisplayPort configuration requests even when the PHY was already
configured from the bootloader. Recover the active lane count from
PHY_RESET by examining the lane reset and transmitter electrical-idle
bits, so lane and voltage configuration use the previously configured
lane count.

Rate changes are still skipped when the reference clocks have not been
initialized and their frequency is unknown.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 37 ++++++++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 40ebddcce821..f9ca0d1f6699 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -1338,6 +1338,27 @@ static int tp_dp_verify_config(const struct tp_link *link,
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
@@ -1461,9 +1482,6 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 
 	guard(mutex)(&tp_data->lock);
 
-	if (tp_data->already_configured)
-		return 0;
-
 	if (link->phy_type != TYPE_DP)
 		return -EINVAL;
 
@@ -1902,6 +1920,16 @@ static int tp_refclk_driver_register(struct tp_data *tp_data)
  * ***************************************************************************
  */
 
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
 static void tp_reg_fields_init(struct tp_data *tp_data)
 {
 	tp_reg_field_init(&tp_data->reg_phy_pcs_common_cdb, PHY_PLL_CFG, GENMASK_U16(1, 0),
@@ -2803,6 +2831,9 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 		ret = tp_configure_links(tp_data);
 		if (ret)
 			goto cleanup;
+	} else {
+		dev_dbg(dev, "already configured\n");
+		tp_init_already_configured_links_opts(tp_data);
 	}
 
 	phy_provider = devm_of_phy_provider_register(dev, of_phy_simple_xlate);

-- 
2.56.1

