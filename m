Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224187;
	b=5lEHWrsuo9KJP5x6kH0Mqx1zeJYY2P660CZr6iGm1R1nRYsF8mlNQdecvzHyRko+EzlE
	 cHcP91IgZXLB3kZfnt/PdUuHvqhrVzp8IbE5Gqu8lyeM0XTkAwrRJPqPa5vzwLJyu8drY
	 VHC2AgAF/LQI1iVDhTlmmsiL9Ucdz3VvpSnPtdmzIkwK4Z6+WA8rTGuWLEuHiAOrd0HQ2
	 eEZrQ0OeleQ75cp6IgVSNuKdTl3IN+ss1rNeVIszcnoSlrSJu/5E+EyIbJIKttx40avD8
	 B5nnnlUNUzLxiH4LvpKadFuDla5qzRpD3/jAJj9Ul0tkRtYi5htECFbDb2DOIkkgi0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224187;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=spXOf1kJDtgClXNoQlNEaof3tBmAEN5ZsIgLIeOrAGI=;
	b=F15T26qNPC83dJRd4Nj2ADL7c6DOhUh+N8Te6x18r65X/LluOZZfl1JiyfuezwBPqztC
	 Etjmw+mU8LRe+QeWoyQdwck0MCjPJBqswi0bfHx1dmdPpNv+dWDl8/hyLXZtHRUB1icZS
	 cvg6s3rQmwuJJ7fBV21xBXfYs64lGyKknlwURJ4e98G35nQWIVsIuHV9Yvms6ZwqWSqGg
	 he2DFrBH93PYrzJlLMDsdl66+/SinGmfRRVJQghjsd8e0zw3nlVihnyRUTAQAfiE+4BzY
	 7g4wIuPgEJxCaxEiXGB6ixvIqMPucmzyAReY/oYCucvGHjzU84RqWK5+H/0xeMSb7+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qfu79lpa;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4339D606A333
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4339D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qfu79lpa
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id F1C5E1A18E3;
	Wed,  2 Dec 2026 15:09:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3E2D6075F;
	Wed,  2 Dec 2026 15:09:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 42DA811EA1BEC;
	Wed, 02 Dec 2026 16:09:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224182; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=spXOf1kJDtgClXNoQlNEaof3tBmAEN5ZsIgLIeOrAGI=;
	b=Qfu79lpaU/rmzhXYhzSX7Fhffrmf8HElKVV/t9r/k2nbprKjPeQFIYiu7yZKdIDNVoM/V5
	sN5f8/mRdMrk5XsFQ4wIC+Mk+x838ihJhanWfjOmvu/5XUvQw5CKNFAB7hzA7c31KClko0
	Z2/WVGKQTmA6mOpqrFOSSRwQhygg/cI0B0lC/9Mflf0tPFnbjpxqN6frjRDcWOCLPIQBQH
	ueTnSvframhcD1pjcsaYcMztoi9bxyaxueQJw4DPcybajJHZoDZlTNraG5anUu7UUQ6F9h
	RqrJekJ+Qyh8RfKAVAwg3XqlUUvOLfNJAoPLZM5Fyv5RGpCQbz0w2HOzDBm0UQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:08:50 +0100
Subject: [PATCH v2 05/22] phy: cadence-torrent: make cdns,num-lanes
 optional again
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
Message-Id: <20261202-phy-cadence-torrent-ng-v2-5-0b493387347b@bootlin.com>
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
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3

Make the cdns,num-lanes property optional again by defaulting to 4 lanes
when it is absent from the PHY node, restoring the behavior before it
was made mandatory in a previous commit.

Fixes: d09945eacad0 ("phy: cadence-torrent: Check total lane count for all subnodes is within limit")
Cc: stable@vger.kernel.org
Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 1e178aa2ffd7..42d60102c0f8 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -27,6 +27,7 @@
 #define REF_CLK_100MHZ		100000000
 #define REF_CLK_156_25MHZ	156250000
 
+#define DEFAULT_NUM_LANES	4
 #define MAX_NUM_LANES		4
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
 
@@ -3033,13 +3034,8 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 			goto put_child;
 		}
 
-		if (of_property_read_u32(child, "cdns,num-lanes",
-					 &cdns_phy->phys[node].num_lanes)) {
-			dev_err(dev, "%s: No \"cdns,num-lanes\"-property.\n",
-				child->full_name);
-			ret = -EINVAL;
-			goto put_child;
-		}
+		cdns_phy->phys[node].num_lanes = DEFAULT_NUM_LANES;
+		of_property_read_u32(child, "cdns,num-lanes", &cdns_phy->phys[node].num_lanes);
 
 		total_num_lanes += cdns_phy->phys[node].num_lanes;
 

-- 
2.56.1

