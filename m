Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958019;
	b=3V1S6VIzs3SwUdQ17P5q/ksTW3SewkWBHXkeswbsA9RewmAUp7Zq7STL1/9xdQJLqfHi
	 I9Uojt1dtvGBZ1yV84FUeDijxeUTpQ/mUPcyTbSvXVT+Ka6rOp2dyogXGZzmG+yEJuo52
	 jmpfEx4I2lbnq4syeI4xmvKe4YG/N0ZbC3p0Gq47ZpJ1F+70xWn3vXT4taT+6Qd+Zotef
	 yu5oYWZMWFedsRzn2zqW2JOTB3SlSe9qxCG4SfqMti+979CnDixF4ua2wszbTFL91NQQC
	 qf8EoJG04RBi38YLKyMyZjfMFBgzpEV1D2xvDh+JirKhoor8yAsuiyoJNmOzRmy1rXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958019;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Kn5MLg2XFXR6wIx/z6D4A30e0eklPKV7/4q1sWzSUSA=;
	b=RMFtrtypzepo2URM7yiNtv5wu41lL4rlJTwZHCs2+nPK7ZCUiZIigFnS6pnqJJpM/mEi
	 Q36MiucQJqpJ/fF0/oK4scrAz4T3izkgC8JZ6KVM+t0cGMd53bzoqQ907LRssqmffVcH/
	 GhBHOQH1P0QrSjaVPeV5/93vCBZ7XMAIqKtNd2dgPcJG/lfAMvoqzJyFz8w1YbGyQ4g5h
	 qea4pf7GTMPbcSIiovdop59yAuU8X/bHTlFhiWeEwtAzLS+J+ENvtqwXa3jh4BdC4ynVm
	 GG9A/KCgc2PY/3z1TNE5q430TDug5y8pDuG6JT1IjbAIMj7SWavw1Ci1VaZDgIK373g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Iia0yhgF;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C939606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C939606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Iia0yhgF
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DC8D11A1B87;
	Tue, 22 Dec 2026 16:46:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B06EC602E5;
	Tue, 22 Dec 2026 16:46:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B06C2103C1953;
	Tue, 22 Dec 2026 17:46:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797958012; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Kn5MLg2XFXR6wIx/z6D4A30e0eklPKV7/4q1sWzSUSA=;
	b=Iia0yhgFoc0JJeS7Z1k/lukkiD/Y3ngF2T2+jvGjGipsl5sTzE0Cc98wC0yNwO75HuxL6a
	Bm9aBOG7PfDvIFLIZTquvEbOdQfKpxeYq4fzIdRwK5d55Lh4LrH9s30RSehwWek3MtSEro
	XohQgMKymLVE0sixAe0sJC1dkUYHDBk4lwkzw/5eiT5PRQDtrTl9Argn3f/+cRd1vtekHd
	MNSwJJD6+hOvcO6r5r/ZhsWZ1BmhOLJcSEFfmnNvdWm8UZinNaQ0XjR0AHySTv7aej6OJD
	uEGDgag0s7TC+ePfJBZe/66nkhvarJwJWt2hL0ZL/xgIhk4OcIZdqwShwVqzHw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:51 +0100
Subject: [PATCH v4 18/22] phy: cadence-torrent: only enable internal SSC
 when no external SSC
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-18-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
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

The DisplayPort SSC configuration was decided from two unrelated sources:
tp_dp_configure_rate() enabled internal SSC based only on the dp->ssc
configuration flag, while tp_configure_links() always re-initialized
the links without SSC. Neither considered the "cdns,ssc-mode" device
tree property, the only place that records whether the link uses an
external spread-spectrum clock.

As a result, a link configured for external SSC could get internal SSC
enabled as soon as the DP controller requested SSC during link training,
and the SSC mode in use before suspend was discarded on resume.

Make link->ssc_mode the single source of truth instead. It is still
initialized from the device tree at probe time, but
tp_dp_configure_rate() now records the mode requested by the caller
in link->ssc_mode, unless the link uses external SSC: in that case the
mode is left untouched so internal SSC is never enabled.
tp_configure_links() then restores link->ssc_mode, from the device
tree at probe time or the mode recorded before suspend, instead of
always reinitializing the PHY without SSC.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index e657fdc0e1cd..eb60ab99a678 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -1296,8 +1296,12 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	}
 	ndelay(200);
 
+	/* If spread spectrum clock (SSC) is external, do not enable internal SSC */
+	if (link->ssc_mode != EXTERNAL_SSC)
+		link->ssc_mode = dp->ssc ? INTERNAL_SSC : NO_SSC;
+
 	/* Reconfigure registers associated with link rate */
-	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
+	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, link->ssc_mode == INTERNAL_SSC);
 	return 0;
 }
 
@@ -2399,13 +2403,14 @@ static int tp_configure_links(struct tp_data *tp_data)
 
 	/*
 	 * PHY PMA registers configuration functions
-	 * Initialize PHY with max supported link rate, without SSC.
+	 * Initialize PHY with max supported link rate, with configured SSC from device tree.
 	 */
 	for (u8 i = 0; i < tp_data->nb_links; ++i) {
 		struct tp_link *link = &tp_data->links[i];
 
 		if (link->phy_type == TYPE_DP)
-			tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate, false);
+			tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate,
+					      link->ssc_mode == INTERNAL_SSC);
 	}
 
 	return 0;

-- 
2.56.1

