Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914810;
	b=NW5Qk7k6UDeGmjUwiGwX7JdkBRynOQ6YunPaS6AzF9S6/KkEXJDXDrhoZw/FEWhmQfQR
	 YpRTfOQPQtl/Vv+03vuj2lETJObRHHYKZ4Lzkas2Uo7t1a4I/J24GqhFZtK0tDNgUSA/D
	 MhHQj07JJ9oRLEbrujM1UhuOFZSBi63E3qsGT1QnN3RualpW/kPXVZlR96aVjkzdvUJtQ
	 raXU6Devx1mPo30ulLljazZIvCW1xydlt1nqj3tLehFExxr8Jd6cql4xs2jroGdCrsCtW
	 T1KDqIepLBSpuwwZirny/IuxL7PHjPt9BfUqeSeggj89EjAbfQDNPgrF/Y1aYW00ewg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914810;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=l4Bn2uPqq7VP0SDyrb25gOKQw6Ath76c+7toxC2VQ9o=;
	b=kRMtd7q5wa0rRDTtiLEI1YTnbKvbkbPSmtk1yS8rdLINHSLkOCdAUsOiB5SNWfRFzIm2
	 NxDDadvI/+5B0bVsEWM4vaW6m0idKJxs/NG2Q8yMtlFDmNBXyNzTWzOK2Rw3y5m1Vl/FO
	 YyThVMhm5cfIm8E7ZmCtR5QyOVSR4tZ5pcJFIJc6FsBvx5iSAPkYFWvIZP0dJF9YCqA3Q
	 a9w+EFJyNviVkbq58Nitj0lMzo4apjyZPSWJAzpnMEdcgZQBZzdApeZpxu2sWBPjIvGjo
	 elbYJeHds2b89jKgByn1UuK0QRU3gdcK0YWy1Hop2m42u4m1L015x6iZjAAGudPiyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v6kd9ruo;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036FA606A6B1
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036FA606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v6kd9ruo
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A408C1A1A17;
	Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 759DF604ED;
	Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2025C11ED12C4;
	Thu, 10 Dec 2026 16:00:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914805; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=l4Bn2uPqq7VP0SDyrb25gOKQw6Ath76c+7toxC2VQ9o=;
	b=v6kd9ruoXXsOiVtzgz3z2VIDNi0NAn9TtW4OqXK54sZRfb5N1DtcNzo1tQMDD36lJl4wyW
	/gD8iTGW9egx0EQru+Z/vl4xN650/bjMkuujgFR5K9U/Vq3QRFzrKHrYTJ5q0BIwphG3Un
	KHFgvPgkxLJha5mn0Zenutuc4KEaKDTadjPR6+hWaklVTAc9l5b1lcIAA6Km9n2FTPifJG
	0VF7oH8EP529WPCU0yZCqwcjfNAY0rAHYdkft+pRlqg/scGcnTnDAtQQSQFPJgLyXXWwC1
	K0dbE4y6tf0jWSyNqhdM1BahvV6ESW5FD1ZQJOoK6yLQ5kFj97c8qgC9vMYkEw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:29 +0100
Subject: [PATCH v3 21/21] phy: cadence-torrent: allow forcing a PHY
 re-configuration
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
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

In case the Torrent PHY was configured by the bootloader, the driver
currently detects it as "already configured" and skips configuring it at
probe, relying on the bootloader's programming. While this is usually
desired, it can be useful to be able to reconfigure the PHY completely.

Add a module parameter that, when set, ignores the "already configured"
state at probe and always re-configures the PHY from scratch, by first
putting it in reset. This is convenient for debugging and for platforms
where the bootloader configuration cannot be trusted.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index fb5bacdda3af..984d89b34df5 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -21,6 +21,11 @@
 #include <linux/platform_device.h>
 #include <linux/reset.h>
 
+static bool tp_force_reconfigure;
+module_param_named(force_reconfigure, tp_force_reconfigure, bool, 0444);
+MODULE_PARM_DESC(force_reconfigure,
+		 "Always re-configure the Torrent PHY at probe, even if already configured.");
+
 #define DEFAULT_NUM_LANES	4
 #define MAX_NUM_LANES		8
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
@@ -5132,7 +5137,12 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup;
 
-	tp_data->already_configured = tp_is_already_configured(tp_data);
+	/* When forced, ignore a configuration left by the bootloader and always
+	 * re-configure the PHY from scratch.
+	 */
+	if (!tp_force_reconfigure)
+		tp_data->already_configured = tp_is_already_configured(tp_data);
+
 	if (!tp_data->already_configured) {
 		bool ref_clk_changed = false;
 

-- 
2.56.1

