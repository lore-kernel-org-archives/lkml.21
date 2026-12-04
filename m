Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796419110;
	b=bvR5UHDJYBRMB2TLD/sojBKlCjnHxRRdU46+PEvLzUDN/JP0Tqc6QuAiLKLxw2e2vKGv
	 mf0WgBN+az7cIc7IhWsmrJwu03iaNObNfV4VykJIEA/Q5Ws95VhXU0JSitcMqkLtIJllZ
	 nivWzh0xv18i8+B6evAVPkR50PViCitQb4YhcNN1NM3ZrEdZWMBu2ZgyLxvffFoTDtzKB
	 75NJUBGVXQkyvxnn+1gV+3BsNZJejgS4OqhLkzsb3sC/0Z+Em9A4ojzFtbIDj8DuMJDTZ
	 jcEHuMkTyHFlkaXbSEfJfHldIvSqo4nc1Y4XsBPoiB7CsFPFYnfqtD2BRefl5H8wuTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419110;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=vdwBPX2kh1mPbYQ/HHTI0TEM5KozKd00cEqYZezSo+s=;
	b=vjHOl6+EesyG6UY7hNdeA4JLX8stDqz4+uCXY4iaYJedQaAB5g7HhNmnxXjVN/7I6F6y
	 icJqGqPuLDrVg6gcFI3r6YiK23lLc5XRuk+h6lN8pA9IpeKw4KmdUmvF5gtordGcw5Wxe
	 JBxayKNocoqq8TeSd1Wx0lBnnMJ/onLdwDA7tz7W6sak45FNmPfw7UqjM8dZI9BqHlgik
	 vinzZOkMd8mV2g6tPobbrz0tVE/wJ9UbfsxLcvUcEnjB0ecHUCwyiCD/Wahbo8SsK9Z0Q
	 mL3UTXwV72triJSmir1xjF+qVPVANVCxh8Dlf8jLv+gEUeMJl1zGGFKYky23oKe50Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=uLO6gUch;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162D1606A330;
	Fri,  4 Dec 2026 21:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162D1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=uLO6gUch
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E6B19A50E0;
	Fri, 04 Dec 2026 22:18:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796419108; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vdwBPX2kh1mPbYQ/HHTI0TEM5KozKd00cEqYZezSo+s=;
	b=uLO6gUchV2t+CkmIDtPW36k4zNtfVCUDTnklw9mUk1zHbRjLO5ZrPDMpCUTgJCKrz8UBtD
	jqQnu08yKbfzykCXYrFjmtU9eIXZPqlAcKHaK+rB9AHndLXuXc+QV9/Y7ylMrtGn0lfjlI
	fusAg4Qf0aWbn3Cdqalgltzj0vJuL0VisRWPlOeP1S/dtL3do++IaWoqy0CkpSjmAZQqUz
	72FNb0CGdraYsABS0MEtj/NloularhevCOwQYUUxguv1iieHmQgLvFtQaTjno0d5P5kSA2
	wkkKOPDr5bEaJqBBJYXjL8W7kvjKYvUcqeR01bE7242m6WVhhkk2pcfN1Yvryg==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Fri, 04 Dec 2026 22:18:23 +0100
Subject: [PATCH v2 3/3] arm64: dts: broadcom: bcm2712: Expose all 20 MIP1
 outputs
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
Message-Id: <20261204-nb-bcm2712-mip-msi-ranges-v2-3-d3f31e52429d@tipi-net.de>
References: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
In-Reply-To: <20261204-nb-bcm2712-mip-msi-ranges-v2-0-d3f31e52429d@tipi-net.de>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Stanimir Varbanov <svarbanov@suse.de>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Jonathan Bell <jonathan@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Nicolai Buchwitz <nb@tipi-net.de>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

MIP1 serves pcie1, the external PCIe x1 port on Pi 5 and CM5, but only
8 of its outputs are described. A single multi-queue device can use
most of them, and further devices get fewer vectors or none.

Raising each MIP output on a CM5 and checking which SPI goes pending
shows 20 wired outputs. The others have no route. The mapping matches
the Broadcom documentation for BCM2712. On C1 every rpi-eeprom release
for Pi 5 sets the bit that enables it. On D0 it is always on.

  MIP output    GIC SPI
   0..1         196..197
   2..3         200..201
   4..5         206..207
   6            240
   7            246
   8..15        255..262
  16            275
  17            282
  18            263
  19            283

Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
---
 arch/arm64/boot/dts/broadcom/bcm2712.dtsi | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
index edae2f3584a8..dcbd1e674042 100644
--- a/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
+++ b/arch/arm64/boot/dts/broadcom/bcm2712.dtsi
@@ -690,8 +690,17 @@ mip1: msi-controller@1000131000 {
 			reg = <0x10 0x00131000 0x00 0xc0>,
 			      <0xff 0xfffff000 0x00 0x1000>;
 			msi-controller;
-			msi-ranges = <&gicv2 GIC_SPI 247 IRQ_TYPE_EDGE_RISING 8>;
-			brcm,msi-offset = <8>;
+			/* In MIP output order, the SPIs are not contiguous */
+			msi-ranges = <&gicv2 GIC_SPI 196 IRQ_TYPE_EDGE_RISING 2>,
+				     <&gicv2 GIC_SPI 200 IRQ_TYPE_EDGE_RISING 2>,
+				     <&gicv2 GIC_SPI 206 IRQ_TYPE_EDGE_RISING 2>,
+				     <&gicv2 GIC_SPI 240 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 246 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 255 IRQ_TYPE_EDGE_RISING 8>,
+				     <&gicv2 GIC_SPI 275 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 282 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 263 IRQ_TYPE_EDGE_RISING 1>,
+				     <&gicv2 GIC_SPI 283 IRQ_TYPE_EDGE_RISING 1>;
 		};
 
 		isp: isp@1000880000 {

-- 
2.53.0

