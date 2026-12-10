Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914686;
	b=CYuJx2kcvEYcgYRBqDSswsLneqIr7Z1PjgY8OMXVRu3Ry4YLafm6+Ua9o3BfoYnHxdkS
	 6CUkvWP29Jql+paiL1pvdgYkCWdf+uCqUomERZGpmIs4ZTPbdcEN0o6dTI1jNtQA4z8zp
	 Lr3CJmp3bos6XWt0YRKk1ruC8l+huKGEJRGRV70LZwICZLTjrNCL6EzZVNnuJ6GzAfC/V
	 ITS8EZcdWlZoR2GjCDUpV64b/3f0ezNsGOUWdcHxTcxUnjL14utnQ43i9AcZOBSfIYtbS
	 Rkz8zQN1i47T6Yd5KdGBollRbKtcqcG+qsr36O91Hd8Vw8qmgPRnOs23rFMj+Scv3+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914686;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=pzt4E+xtthrjcY40ODptXK2H/q3uk0iFHy8laTVxzUw=;
	b=atTJp6I39KqIVNaIk/RiF/nfIgMgr/P2Wp9TETG/ug21M6Pe74UUcjr/vv8vHczRzt2R
	 z5XZ8bLyC2yPBwo6izPizs7HYDof4eUf3kW4aBTKW7u5kYBd/KfQc8KGoQH8RiyFaPsjF
	 VJlSatbxE12pxoXLY8cA7XmcvXsvgI0wYmBxQYUIx3Q7J28l8JxMRuDo9HOt5S/g1Zqke
	 CitgqHttSDm6y7LF2zimfrMvj75tHWQwSLi3mCwonknNSOeKmsdNHpMRZRUf6m2nMj8IL
	 jhLSDP8ckCgL6/fbSAwzYyJZuDT7oXwTC1IB2bZCyi/DUCArq93kNkyP7pCVYZAEjWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T4lPIfjJ;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA4D606A33C;
	Thu, 10 Dec 2026 14:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA4D606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=T4lPIfjJ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 2BE881A1A16;
	Thu, 10 Dec 2026 14:58:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E8D48604ED;
	Thu, 10 Dec 2026 14:58:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 64B4511ED12A8;
	Thu, 10 Dec 2026 15:57:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914677; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pzt4E+xtthrjcY40ODptXK2H/q3uk0iFHy8laTVxzUw=;
	b=T4lPIfjJD94pW6AeTea6AuPhY1IhjgExiMRlfoTJ67pw6jLw2YJSCJKhMoP0zh4OHquH/z
	J73CaUF2JOnkiUUDLhUayZcY7BLaVEJD3ANmeZACPDOHk+aBYK2tVlfnal8jiNvvuFNxeu
	iqcZpFg1tG/vnwruhmoV31l4wBHwRX3CMd5nhT+5OE6dS5mTwcprebLW18g/Gt9+tkAF2Q
	QEcQYA+QpzcBbZJHGbrwL57I6xI3BlzFQUclxL/tIN/Kd9hS57HMHQMtxvr+j4N9jIqt/q
	rN1Q3njyVTRa13ewlkEJ/p9AkuxWpYC3GuyjS6HIE8MnjtPGgZwCybWhn48mKg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:09 +0100
Subject: [PATCH v3 01/21] arm64: dts: ti: k3-j7200: Fix QSGMII overlay by
 adding SERDES PHY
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
Message-Id: <20261210-phy-cadence-torrent-ng-v3-1-2ccdd4be45dd@bootlin.com>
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

The CPSW5G QSGMII ports in the overlay reference the GMII-SEL PHY, but
do not reference the SERDES PHY. CPSW expects the SERDES PHY to be
configured for these ports, but the overlay did not guarantee it.

Add serdes0_qsgmii_link as the "serdes" PHY for each of the four ports,
and name the existing GMII-SEL PHY "mac". This lets an enabled port
request the shared SERDES PHY even if other ports are disabled.

Fixes: 496cdc82e05f ("arm64: dts: ti: k3-j7200: Add overlay to enable CPSW5G ports in QSGMII mode")
Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso b/arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso
index 6432ca08ee8e..5c4181cf019c 100644
--- a/arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso
+++ b/arch/arm64/boot/dts/ti/k3-j7200-evm-quad-port-eth-exp.dtso
@@ -32,7 +32,8 @@ &cpsw0_port1 {
 	phy-handle = <&cpsw5g_phy0>;
 	phy-mode = "qsgmii";
 	mac-address = [00 00 00 00 00 00];
-	phys = <&cpsw0_phy_gmii_sel 1>;
+	phys = <&cpsw0_phy_gmii_sel 1>, <&serdes0_qsgmii_link>;
+	phy-names = "mac", "serdes";
 };
 
 &cpsw0_port2 {
@@ -40,7 +41,8 @@ &cpsw0_port2 {
 	phy-handle = <&cpsw5g_phy1>;
 	phy-mode = "qsgmii";
 	mac-address = [00 00 00 00 00 00];
-	phys = <&cpsw0_phy_gmii_sel 2>;
+	phys = <&cpsw0_phy_gmii_sel 2>, <&serdes0_qsgmii_link>;
+	phy-names = "mac", "serdes";
 };
 
 &cpsw0_port3 {
@@ -48,7 +50,8 @@ &cpsw0_port3 {
 	phy-handle = <&cpsw5g_phy2>;
 	phy-mode = "qsgmii";
 	mac-address = [00 00 00 00 00 00];
-	phys = <&cpsw0_phy_gmii_sel 3>;
+	phys = <&cpsw0_phy_gmii_sel 3>, <&serdes0_qsgmii_link>;
+	phy-names = "mac", "serdes";
 };
 
 &cpsw0_port4 {
@@ -56,7 +59,8 @@ &cpsw0_port4 {
 	phy-handle = <&cpsw5g_phy3>;
 	phy-mode = "qsgmii";
 	mac-address = [00 00 00 00 00 00];
-	phys = <&cpsw0_phy_gmii_sel 4>;
+	phys = <&cpsw0_phy_gmii_sel 4>, <&serdes0_qsgmii_link>;
+	phy-names = "mac", "serdes";
 };
 
 &cpsw5g_mdio {

-- 
2.56.1

