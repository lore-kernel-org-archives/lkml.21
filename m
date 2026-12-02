Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.13.80.246
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206334;
	b=LgOKxJ7Ta2YETysfFZ/HehzyKGqoV+m5iAxNiD9rr9/xnEIE6+mLyqCKkdFATJX2i4S8
	 oUPviz+40+LyDp5tJ5YKYtHDQrjdIpbjxg/arS9WqQwOBjk5U125XuqloBxikAYQVbxZx
	 C+4roY6NHk0K/vybgJofA35Ooe5oCBXCRu7lcT1JLwOLBvU6ICS8eaLlDUfZtxrREkuwV
	 gqai75VUoHtNzqlDdRk3cPix2CVc73ej487u+jNxzBuigEske9e8bQEV7dZoyRlTgtRgE
	 0cvWrJOQw0tMcTrCvhpLzxK3mLIL7rL78vtIuxUStle5yygK4P+LHIPQBT8WpT+5onQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206334;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Last-TLS-Session-Version;
	bh=vdwBPX2kh1mPbYQ/HHTI0TEM5KozKd00cEqYZezSo+s=;
	b=qLKQPjUlCjqskThGtbZxMFLIM4+XrsAS/CEtmzgUShVVyPKHmlBXCjz3DVuShEfG+pMJ
	 sCKnSwhrZ2WTxobCf8m+Hl8aeXVqFwWpwrR7EPMmQUPmLPJNQmB86AaDDTfuozmZjslpf
	 JfKCP1czcL3yc43/kOp+7WPfehlFbKWWY/6YPrJj4gBLeCSdWUfWIXrFJLh2L5Ar5jSi0
	 qYPvNeIHu6s9cFsqr9RkiRo4DKYH0aMVEg5OZeiEN7BGHuH7fO6goqJ/TkPuL+2O5fQj0
	 7MfUn0AWAlgWZaDHrQua7WIr9HIREe7FTHjbhwWOLK2FhG/f2W3fSE3lzykz9itYkfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tipi-net.de;
	spf=pass smtp.mailfrom=tipi-net.de;
	dkim=pass header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=FEiYhXoy;
	arc=none smtp.remote-ip=194.13.80.246
Received: from mail.tipi-net.de (mail.tipi-net.de [194.13.80.246])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5858606A6A0;
	Wed,  2 Dec 2026 10:12:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5858606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tipi-net.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tipi-net.de header.i=@tipi-net.de header.a=rsa-sha256 header.s=dkim header.b=FEiYhXoy
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BCB6FA52F8;
	Wed, 02 Dec 2026 11:12:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tipi-net.de; s=dkim;
	t=1796206332; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vdwBPX2kh1mPbYQ/HHTI0TEM5KozKd00cEqYZezSo+s=;
	b=FEiYhXoyyGZoLNeVrE3jd3LAZ51GqRhKoKiKoefrysjN6wxou3vrK9+IdDG2THMZNgWUNq
	xppZJiVoIT4lpyR+a39akL3dzsYvy4d+JHA6LjPs4biaketGljrXZL5Exs68KyMC+mC22T
	R9YsdPaG8VfJ4EZnJQkyJmkRj6o6X9hjuslpWx3EPJ8r8hAT9eq/8pO5djh37B1CDWvPDD
	Gisa/fyRL0sAcXaIEZomzMjtTgOXxVyUWWwoA9pO2d8KDiv/xYZ2FZNNCOiA5RBz5Uqp/W
	hMl4CherO2+nYBg3GQ5Cp610cAVXDPyoGiI3rSRYK0jePrq3PRQhjAuMgEeYJQ==
From: Nicolai Buchwitz <nb@tipi-net.de>
Date: Wed, 02 Dec 2026 11:12:06 +0100
Subject: [PATCH 3/3] arm64: dts: broadcom: bcm2712: Expose all 20 MIP1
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
Message-Id: <20261202-nb-bcm2712-mip-msi-ranges-v1-3-eb3db393f2e2@tipi-net.de>
References: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
In-Reply-To: <20261202-nb-bcm2712-mip-msi-ranges-v1-0-eb3db393f2e2@tipi-net.de>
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

