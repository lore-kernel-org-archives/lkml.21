Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224181;
	b=kjojbbjI5iYVzcZyfI6guQ+bAgN99o5YwuLSxUtiBJxmqc3w2WhZe2mvpZ+Z4khi+ST+
	 Un7FTOb8jtnCTBjWpM8mr7OiKN8yR88zmtyvxGC5xzhVnludkM5tPRM6zRUptks0Do/Jj
	 48Cx+sutTrJ5++PKGg/P57C3G4zi8vj071HG8U2IN4yrlmwBebenI24pbI0BP0aP27RcM
	 UgPJIsgHFcZAFZ02j19SkMiiyDiQjwrJOTwvJhQ4E2nhnSoHMWEM5W6TVq7+TUt7MrBWI
	 vZqj8kRBVStFio4JtZiFePnUrQuDy4IH3JkZwO5itPHzUnn6FeDGj0cMPRjVEBXGHIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224181;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=UjTi2WgBuY4K6mA4vz1cuzMKJc9RdTqMDx3SXQKS82c=;
	b=gjrJm2Fag+c8XYgVFmWjCTWpan9wXb/Qa9VDSGLDYraIKeA/vMHjX+wm06QjbbCjqMFI
	 gj0OlpoFgBvvLeQ1Pqot6lczzplZv2kw83fcvltEzkaPjePhmaeBsuFUh+Icr93+ivYkt
	 Z7ftNaq1ubNk7y8e5eY7IQjS3OuYPPwwIIaSgcFVOTFDg6qp27OYxhK68jF8slZq1kJ3V
	 wYWR6MnHtqo4ek8pACoNve2E+O2BbExUjaeUxPU5U7S+mgC69uZzktPT3i7UZQ5eRXEkk
	 UnzlGQonRgKtJvH7maD+J6Uj31Z7LGwFMFTQpWEy13P6+zB4juXlFvSMlVCWF31MG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tTizn8MC;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8533A606A329;
	Wed,  2 Dec 2026 15:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8533A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=tTizn8MC
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 1FDD7C01336;
	Wed,  2 Dec 2026 15:09:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1B21F6075F;
	Wed,  2 Dec 2026 15:09:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 39EFA11EA1BA3;
	Wed, 02 Dec 2026 16:09:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224176; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=UjTi2WgBuY4K6mA4vz1cuzMKJc9RdTqMDx3SXQKS82c=;
	b=tTizn8MCndwJv9GBjJXI04MkrrSswQEs3xNBYPwyrsjaTutvzPVO6+2OdLIXbCermkw9Zy
	QGxjlOfUyf8idRsx9aUZ3KK32XRFa6wRMPg/j1tR3w47hPyE6rHtIcP2ekyt9Qtv2BKnDv
	MESWOWhL5dI3xNHYhCK74JspHBkHFdOuQWyK9+JvEmfJ0cJ7vjBHnqWx/hTCCFr/2zGaGk
	Pjpr8XiV9pS9EyLj51O2prWhr94rOn0JZMjk5W1gQP6Tk708/5MgfSR6PfBiIUHRh2Dp49
	mjnoDlLHBFdADTYNcORJq9SyYLig6kQiiF/ziysaWpryrk5YMoJshcOCqie4VA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:08:49 +0100
Subject: [PATCH v2 04/22] dt-bindings: phy: cadence-torrent: add phy-mode
 constants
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
Message-Id: <20261202-phy-cadence-torrent-ng-v2-4-0b493387347b@bootlin.com>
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

Add the CDNS_TORRENT_MODE_* constants to
`include/dt-bindings/phy/phy-cadence.h`. They are used by the Cadence
Torrent PHY driver and referenced by the "cdns,phy-mode" property to
select an optional configuration for a given PHY standard.

The Torrent PHY supports multiple standards (PCIe, USB, SATA, XAUI,
SGMII, ...). Some of them expose additional configuration options,
each encoded as a bit in "cdns,phy-mode":

- USB:
  CDNS_TORRENT_MODE_USB_IO_11V selects the 1.1 V I/O supply voltage
  (instead of 1.2 V), which affects the TX full-swing magnitude
  multiplier configuration for the USB TX/RX pad supply.

  CDNS_TORRENT_MODE_USB_G1 limits the link to SuperSpeed Gen 1 (5 Gb/s)
  instead of Gen 2 (10 Gb/s, SuperSpeed+) to reduce power.

- SATA:
  CDNS_TORRENT_MODE_SATA_LP limits the link to SATA Gen 2 (3 Gb/s)
  instead of allowing Gen 3 (6 Gb/s), to reduce power.

- XAUI:
  CDNS_TORRENT_MODE_XAUI_LP restricts the link to 1X operation
  (3.125 Gb/s lane rate), dropping the 2X rate (6.25 Gb/s), again to
  reduce power.

- SGMII:
  CDNS_TORRENT_MODE_2500_BASEX overclocks the link to 2500BASE-X
  (called "SGMII+" in the user guide) instead of 1 Gb/s.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml | 8 ++++++++
 include/dt-bindings/phy/phy-cadence.h                          | 7 +++++++
 2 files changed, 15 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
index 827f76e5edba..b91a957ef422 100644
--- a/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
+++ b/Documentation/devicetree/bindings/phy/phy-cadence-torrent.yaml
@@ -101,6 +101,14 @@ patternProperties:
         $ref: /schemas/types.yaml#/definitions/uint32
         enum: [1, 2, 3, 4, 5, 6, 7, 8, 9, 12]
 
+      cdns,phy-mode:
+        description:
+          Specifies an optional mode of PHY for which the group of PHY lanes is used.
+          Refer include/dt-bindings/phy/phy-cadence.h for the constants to be used.
+        $ref: /schemas/types.yaml#/definitions/uint32
+        enum: [0, 1, 2, 3, 4, 8, 16]
+        default: 0
+
       cdns,num-lanes:
         description:
           Number of lanes.
diff --git a/include/dt-bindings/phy/phy-cadence.h b/include/dt-bindings/phy/phy-cadence.h
index 0671991208fc..ed2c11b3150d 100644
--- a/include/dt-bindings/phy/phy-cadence.h
+++ b/include/dt-bindings/phy/phy-cadence.h
@@ -15,6 +15,13 @@
 #define CDNS_TORRENT_DERIVED_REFCLK	1
 #define CDNS_TORRENT_RECEIVED_REFCLK	2
 
+#define CDNS_TORRENT_MODE_NONE		0x00
+#define CDNS_TORRENT_MODE_USB_G1	0x01
+#define CDNS_TORRENT_MODE_USB_IO_11V	0x02
+#define CDNS_TORRENT_MODE_XAUI_LP	0x04
+#define CDNS_TORRENT_MODE_SATA_LP	0x08
+#define CDNS_TORRENT_MODE_2500_BASEX	0x10
+
 /* Sierra */
 #define CDNS_SIERRA_PLL_CMNLC		0
 #define CDNS_SIERRA_PLL_CMNLC1		1

-- 
2.56.1

