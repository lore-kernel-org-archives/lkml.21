Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914806;
	b=N8AvuQkyH0Grqq3Z2lkW0q1pr9ckYEjrfN18ndJxwE1ncGzHp45/hAYErvY/XcftaUy6
	 eXTHKtCQc8Ow5F7+pi8zd5mXqLBjo2pyScYi7S/oNNMVGp9BEQB0yrK8Cw+nz/iyFpw+D
	 XmPJdgeAeihnofSWIIx+Odz0pwm9ZcWNguFPufByC3SRfb01+PLReArJeM30Kcy2UFuJH
	 oeBT1dzIj4THrTxKY9uJbWzJtfXTZLHFyKWdTXosJPp4iQYfUS7ML5jHp9mFEbNSRGzLe
	 Auv06+lElz6Oo4zfHElsxFjIVqc1CT6/09g+MkBW0Wz7w4uWSWmfa+FCQJoixyIHkrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914806;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=VlcnufoUR9t0iZT379e19tf+Cu86tuTCxBd3N3exesY=;
	b=rh2abu2AMisMIN4ArskYWh+OtKrP+fWCrSJpbmIBJgan8oOYXNdNiiMa6pyOHJmttCUR
	 7LxpH94HqdJjdTy85F6uHwOoM+pj0B21Ui0u88UwOSWLcP03m8UuQTuCjsAipDsBRKCMK
	 5iQSbjfjE6yI5RCkg1rEKhmQIoqplsNP8f1qbXGE6A8ttczrZMJNd0gPeWIUGo6rHcK9j
	 xI2DzEmwpzelU2LczR49ftapebNf9EcndtEqiRuA+vlcrDr7+MnlVYWW5MmGbC2ghQUgl
	 M1RSMxhdzaH+Ujk9uSmsVlbyL1ffXt9994r/Lxr3bpd5mt/IS8CCpu+TRI1hus4Gj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="YL6sX/3Y";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD070606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD070606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=YL6sX/3Y
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 7B1A11A1A15;
	Thu, 10 Dec 2026 15:00:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 48B73604ED;
	Thu, 10 Dec 2026 15:00:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C17A411ED12C6;
	Thu, 10 Dec 2026 15:59:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914801; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=VlcnufoUR9t0iZT379e19tf+Cu86tuTCxBd3N3exesY=;
	b=YL6sX/3Yu1vph1iOTHkyD/Iei29HJCiuoCXhHY7VOKWw8r7xJ/410PHaH2GEgpy1BndKZ+
	QMvt5lZ4+mn+0mYUpnOYkiwRHZeIi7wXDE+7YUs77FHj0LVdd475Lb0RzQwrJNQCYR2q6N
	rpe2NN5q+QQnjMAJiUkSHGYPYoxp/+elEqogBczhGTPf3+JsCs8myDC1RR2BZezky0Wlcp
	Gp5c2CDTeQ6xm6WCieIf1puqci75Sj3VdOz0pF2zlVuSwtFaL1uswabRZhVOoGTUj8GJwO
	/kEvcQC9epKQhWyeq+A3cCJd80JMaiUGejuixBCMjs2N1orNr4CUJpmJ1tV5iw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:28 +0100
Subject: [PATCH v3 20/21] phy: cadence-torrent: support 8 lanes on the
 sd0801 PHY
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-20-2ccdd4be45dd@bootlin.com>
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

The Cadence Torrent PHY (sd0801) supports up to 8 lanes, but the driver
capped the number of lanes at 4. Raise MAX_NUM_LANES to 8, enlarging the
links array and the per-lane register base arrays (TX/RX lane CDB and PHY
PCS lane CDB) accordingly, so the full 8-lane capability can be used.

The per-compatible available-lane masks remain unchanged, so this alone
does not enable lanes 4 through 7 for the currently matched devices.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index eecdc4b49c47..fb5bacdda3af 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -22,7 +22,7 @@
 #include <linux/reset.h>
 
 #define DEFAULT_NUM_LANES	4
-#define MAX_NUM_LANES		4
+#define MAX_NUM_LANES		8
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
 
 #define POLL_TIMEOUT_US		5000

-- 
2.56.1

