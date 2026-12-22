Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957918;
	b=YwKbnqxefYqfWtSI3j5S17ZYzbjQAtHXF7lzvT7TDM5Epzy4cLPqlTQtXJBBVO79yjq4
	 f/yAnTKLVWzDI/kJF6t5VLHKjCm4IFaSxNA7NKyJ3v7lUavfJo3MtSdAJev2rZNEPHXFV
	 UOfHOhSm4ukT3qxe7btQxsbsXz1tmD60N+UJ/5uX+skyY09MCL0v6zPXvrtrlq71BqO/Z
	 RFWJHh8cJ/hrNCvaTGZdYrUVJ+RIVi28wYRaMSHxD58QpL6CyR5L6cljV5C132TWaMtMQ
	 8aSd/flXIlQKvinUlhZ6cJ7v2yb38IQUxxdhIk3pFNBTXmxsEJgkGLCDoZIBxfAZfXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957918;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=pzt4E+xtthrjcY40ODptXK2H/q3uk0iFHy8laTVxzUw=;
	b=bOPS7yzBk5WG8wOxGt88OnUCf/SqtnJTy1cK+/Jveqwjg35wKGwDttzADz0nCvy7iQpj
	 xyMx8cmW46EJ3XETo/WHurLJJ0zfqTZmzZ0gEXYrgTGlbs/Hi7KeVQ+Rpghi5nHKbTdEh
	 niyC7oqR1wsQmNISil+ZICR4Mh5GepmJxQbMN/etbiU+zK5om58n49sIpv+JRywWM62Ow
	 junZQchO4MuyGTJKT5DOv/5A72G23kAX4xN8YJ+vc+Omy4STUu2GF1jZvWL6u/3YnaC2x
	 un3KTNV20gJnStYQRmyz5xT2IIvxkkYb0z6hDevYXsScurrpIgdSTVhGuighZdSdipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="Jq3Z8kR/";
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E35606A686
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E35606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jq3Z8kR/
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 7F93D4E41A77;
	Tue, 22 Dec 2026 16:45:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3C650602EC;
	Tue, 22 Dec 2026 16:45:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 884BB103C1215;
	Tue, 22 Dec 2026 17:45:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797957910; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pzt4E+xtthrjcY40ODptXK2H/q3uk0iFHy8laTVxzUw=;
	b=Jq3Z8kR/I9zSGsLAR4ET6RUvkBSbN7ElcEGotQF8tINRy/8owngXQH1kq/jEXNg8TvOU8K
	DZkLUKzAqRfmZG2xcBUvChFn8D5g1XqdZ6Ej6F71b++xa5RdbwDcACwW3Jpsd5n+b49gvl
	ooW+y3YpofDY7wh7JExkdEO3HDM8u5Vh6GTMOuNqut6htkEfBBGk+xOUDZWYC9mwMq5eDE
	yRyJcAwSsPy++PDjou0UJVQnInATXtQ7hBXAZ7Cv2E6xUjCWqYlyOvbq90QsQp8sD6yGqq
	8NU/UIuoyKlqB4qYyJhHWBD4MdW/z5RoBacZwR3ayCTjcYPzCaXqbiemuvPaVA==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:34 +0100
Subject: [PATCH v4 01/22] arm64: dts: ti: k3-j7200: Fix QSGMII overlay by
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
Message-Id: <20261222-phy-cadence-torrent-ng-v4-1-5319a401a2e0@bootlin.com>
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

