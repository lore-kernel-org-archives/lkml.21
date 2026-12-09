Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796824539;
	b=sdp8OPdzhhK66MEmetS4Mmy+xACcQtc95ACoAqdpvu23IpzI9/qgYx3Aeud0+in4mQF0
	 PezJNm/RnbwJ9FgXk51/j7A88myHIbtheaVD5VkOPCmSLCzcD+Ee258O6bl+3QBQkhOxe
	 7QfOFTx64FXMDA1InN3vzqj2uLBHx2cGzkPEiVZHXxcaAeDtrIN/yXoMV3xjLC14vezjg
	 FCYnStBrNNt77AC4qKajNIQEUuK2UPd6lNcpDeAFfkqx1UIlWa32F3WvONvu7zMmB+nqJ
	 nQJg03EDbhTO/Ta17BmFGcgIAJ19VtFJakaX0tTD3IkyiD4nX69phqVgJzCIBm9A6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796824539;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Last-TLS-Session-Version;
	bh=Jiw4t/ux5tdRqhcUBEnjagvS48uNFt0bFydXQ15mwps=;
	b=sAzTBbHPwvCCswEdrPv88Y6i/YRlhVEef0ERaamkUnlOJLZMSxfK66+KLLbgzE6v3AXD
	 NT48znLJhm9I3xxYggSrg/SQQfoi6rxQzAMMeq1XKp3AElmNgYQ1IIUcMVEseYklO5opI
	 Gmu5pxNWb2HKuvjauPbv8rL3oJUjPWBVw0qAOBpvxBXLj6QnkijbHA5OQsGlvJDVAOHL8
	 N4Xl0Udfb4rff907X0sUhZqDYn2PHeLf2CNSBuNHfsZ4e93f37GDtU4lFGDHKJGaT0yKy
	 dCqw07faA/fabBUCc8MZgDTJRb4F8s84IWrfvc8JuTOHB48uknST5iA6ReZH5RJN5zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TpU3lIXU;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55EE2606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 13:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55EE2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=TpU3lIXU
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id ECCDCC08CA2;
	Wed,  9 Dec 2026 13:55:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D53EB601DE;
	Wed,  9 Dec 2026 13:55:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4F0B311ED185E;
	Wed, 09 Dec 2026 14:55:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796824532; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Jiw4t/ux5tdRqhcUBEnjagvS48uNFt0bFydXQ15mwps=;
	b=TpU3lIXUaSqPWFvMiordLM5svleJ7M38+EBrxXBU1VcmnsUx7mg7Ab1UlmQSq4erzEoO4j
	IR/Cer0bL8c8K91uIyMMlKCZ6QkxnAbaei5w7810quxEI+GK9TZfViOalqGQcWdvrNSngX
	eJZYkhYtBV7n82OAu1yq/eOukZg7P23F/TQqLuT4t4r9UxsBAdeJAoJ6LKGWtA60AUjaEK
	AJCbmWZ0vIX+vOW97fLHJDJYz63WRr1BeA4Jlf2drU5yRI7AvrMgMb0zTrlK9Lx1xdlEGZ
	5AcanON7EUl7eac/Q9iPberPjguphAuzubq1qq3jIknJyz/MBvJ1HumgUiGB3A==
From: Miquel Raynal <miquel.raynal@bootlin.com>
Date: Wed, 09 Dec 2026 14:55:10 +0100
Subject: [PATCH v3 2/5] arm64: dts: nuvoton: Add QSPI0 node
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
Message-Id: <20261209-perso-ma35d1-upstream-dts-v3-2-ea3af72cf809@bootlin.com>
References: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
In-Reply-To: <20261209-perso-ma35d1-upstream-dts-v3-0-ea3af72cf809@bootlin.com>
To: Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>, 
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org, 
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
X-Mailer: b4 0.14.3
X-Last-TLS-Session-Version: TLSv1.3

Describe the quad-SPI controller available on Nuvoton MA35D1. Bindings
for it have already been contributed.

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>
Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
---
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..9eec44128d28 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -431,5 +431,16 @@ mdio1: mdio {
 				#size-cells = <0>;
 			};
 		};
+
+		qspi0: spi@40680000 {
+			compatible = "nuvoton,ma35d1-qspi";
+			reg = <0x0 0x40680000 0x0 0x100>;
+			interrupts = <GIC_SPI 57 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk QSPI0_GATE>;
+			resets = <&sys MA35D1_RESET_QSPI0>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.0

