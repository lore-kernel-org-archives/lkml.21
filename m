Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396058;
	b=YkYmuHsTwkdJNV2xcabGQBaoLwkW8bKGBqHKTfgbN4312IEZWm1czDnWpEm7Vt4xD1VS
	 j5b6wDE0fmbUYbTfnF9h7LSsmXiLL7wPzpgwTqbyPqIiW3uEL5R+NoHj8ynwxPHp+QSML
	 QphgIMdJP71Nx7pf9pRrSZr31PALpupoGC6+teIeraNaoK82SkIiwMDk4xzKv9dcffUKy
	 EBOErgfrrmE60Uee5rMPFs5NgEPZeMlLynwKw3o4VGFMt9zcFoQ4k8L3V5lDEvW3TJm4D
	 rkLrGrh8Wz73wLvMb2iNoaujSwu11bouqQEEEQuQetDMz6pZBAXMgtGBqOB8e8Evbyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7KYMhYi4QUkct8nQj5buE1nT/5NIEap4897t+GGc86E=;
	b=YrzuI1cyRaJaCXo/7WYDaR5qYxgH9JkIHV8WPyStV2RubCYK/RRHIgR3QIkeiWrSfhtk
	 PKE7CZZcjnEQB+xvMhDNlLSMHBmztBPhGJGaCipMDn8uhwxPxHfOw1rjXjFdUBghKPjGs
	 l3aEH9kQmnqk4zas679rtXDGVVwersOVC4Y2UojY2IGJT1TNyvOyqDQ7uNJoi9fTGXu62
	 uTI25gFYP2fCk2scFlR1X0ruL22UF8FyIKe0AW8R76Xx2ZvUpTqQ0IUcJURaRih1EpvzT
	 pZieoCdNBUbMHSUdWiaHDe87cfMmPogfyko2pSDd1zWIyIBeT1sP1MsUL/Z6wVJKyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLlwEEhk;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61962606A324
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61962606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLlwEEhk
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efce145bdbso2804316f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396056; x=1799000856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7KYMhYi4QUkct8nQj5buE1nT/5NIEap4897t+GGc86E=;
        b=bLlwEEhktZ9yKciFTj+azadXeyGNT1fkpar42QrMtT2z8eaELcnqpIUTOqpapU2uIP
         F1+dpl5QszJ+cN9CoCPAECO9sMUe4LHm5TEKPSON0y7b0fY9DVfVYLyxKDRQWcRKzU1l
         By8uD3PNEcLebeFP7jFeFzAB1oB5pxcEoUw/Vyj/gcZai+XtoawVCz8cMF5CkQlA5YR0
         nHDtsORmD7eF1rSNODB2RTT5E8RgSMdRR4LWc8tqiGYlo8pgM33OS0AdYmaa3Q4BjlmA
         qfqsVYcOTiuLaLGFWbiQ3zH2aA637ojCI0gLwzpuLatrkF1VHhQk0ci6ptFVJq4x9sOF
         IMuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396056; x=1799000856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7KYMhYi4QUkct8nQj5buE1nT/5NIEap4897t+GGc86E=;
        b=VERQKLmCm5z+flGxSH1Ppmt/9OqhUu1JDFKOmhF6geQTcFN1feghyDE3Z3RhMr3FWj
         QXAxLim9dn/DhjpJxFSSE9rX9/8ey5mXXF/xyBYPSZur/zgn/tblIvk5FMOOoqOTmWFr
         UD0p1xhr/t3P6xHT4o6SfXHS1D4hUhhluWxPQT9ruXeN9KU/RXkMwsskkNTIMmZ0iyVp
         KPQjeReyjBczbQn8kBGgDEhHQJix923o4PnMjsFhhAwMtQ4lzF8muCFdyJs3HzlN6dar
         nounWeN4kFDhYKGFVrbwYBzkWHw0DYyyFOZ/Eck2iDdc1LQx8XRTlYjnhygrlUzYg1s7
         lJug==
X-Forwarded-Encrypted: i=1; AL+hErEBhnUiV4OXWj9HuJjlTLlFmYsJeb5/absrtqnmwfr79Tna36jCbKYxjJtIhne/kmgC0LC+YM8nEAc03lQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEb68/xw4CzbeMXlVSP8vG9XNi7XSC1JIQaeT/p9+c74/V9I9bU
	m5Zze56m/XkGpyjTvj0U2gPnk5TEmfAx6J57cWI3w7f+NRYouitdv0Pp
X-Gm-Gg: AZFdTZdppEiXiLkKVGzYmAmOkecPAvWqarP6sTFSh1gXezanOEE7J94FDge2cY1i3jE
	5m9PF21e6uX03S2rCxtfNSA7r8n4ywnH8tlmBBcn3iw5DtJE3k5hOrZmIYwIuGplS64B2qvjl+H
	3GZENF4QeloGz5wRvXkfk8sMH355hnrGX2c9FLL6L2kPHE6/qhSsI2aqIIAKTWi+BJXx0f9yCk3
	g2RHHxZ4QbVUdVp1dXuXVXH0/utQ3YISX0tWAu9G5KkC6zv4mV7GxIIDkUBL4/mdEM8BrA+qB9m
	YE9B1RCiiKRhdLbgN8+3oVyLAL3EM06jbPmg2lHBUYrMuOsha4QFJzUpz083DtdXhdwTAYPDMIm
	REiK1/Q6JQsBASnnGA0uAv8hR4yigTvSRXRyotmketpdj5wxs4DAXLNFZ+7n3OKgKU3MxPikkSZ
	GZgJjbDC1/anQvHu8g4flPs0y2+iHmdhyINpNLX6vxlCWqoPuHGiT4prnXR9eZvzxqYcUz6Q5zZ
	0SzE5xNze+ja/foLvOh9G49cvLdiDQxAEx196bts8MDoDPAYfCeMqdzn8C2UxA3Yh/aa7h8cFwI
	e7n2m/9+NjSh/Pn8a8uy1H89itCvJmotu72sb6MsHUv5dd7eHYMgLeAJTHaVFQgTzrWiClP3tug
	maqya9ey9EgOLfEcVkPVrZIBOd7WvZ1eLTV0JpnOha6M8c+tD98i3qLvt9Kj3lMN/S0V/mM0J9x
	gJ18syIt4RwI89tDvAn1A=
X-Received: by 2002:a05:6000:2381:b0:4ef:fa41:79e0 with SMTP id ffacd0b85a97d-4effe7c2e6bmr27685157f8f.16.1798396055720;
        Sun, 27 Dec 2026 10:27:35 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:35 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	linux-kernel@vger.kernel.org,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH v2 1/7] arm64: dts: renesas: rzt2h-n2h-evk: Share GMAC1/GMAC2 pin groups
Date: Sun, 27 Dec 2026 18:26:38 +0000
Message-ID: <20261227182644.3573308-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261227182644.3573308-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

The GMAC1 (ETH3) and GMAC2 (ETH2) pin groups of the RZ/T2H and RZ/N2H
EVKs differ only in the PHY interrupt pins.

Move the groups into the common EVK include and let the board DTS
files select the PHY interrupt pins. This also allows the ETHSS mode
overlays to reuse the groups.

Split GMAC2's MDC and MDIO pins into a separate group so that the
Ethernet switch can reuse the remaining ETH2 pins.

No functional change.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - no change
v1: https://lore.kernel.org/all/20261223220709.169970-2-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    | 115 +---------------
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    | 116 +---------------
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 130 +++++++++++++++++-
 3 files changed, 137 insertions(+), 224 deletions(-)

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
index d21367cef534..84b9d535d6fb 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
@@ -59,6 +59,10 @@
  */
 #define USB_OTG		0
 
+/* PHY interrupt pins of the GMAC1 (ETH3) and GMAC2 (ETH2) ports */
+#define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(27, 2, 0x0)	/* IRQ3 */
+#define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(31, 1, 0x0)	/* IRQ13 */
+
 #include "rzt2h-n2h-evk-common.dtsi"
 
 / {
@@ -253,117 +257,6 @@ can0_pins: can0-pins {
 			 <RZT2H_PORT_PINMUX(24, 4, 0x19)>; /* CANTX0 */
 	};
 
-	/*
-	 * GMAC1 Pin Configuration:
-	 *
-	 * SW2[8] ON - use pins P33_2-P33_7 and P34_0-P34_5 for Ethernet port 3
-	 */
-	gmac1_pins: gmac1-group {
-		irq-pins {
-			pinmux = <RZT2H_PORT_PINMUX(27, 2, 0x0)>; /* IRQ3 */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		md-pins {
-			pinmux = <RZT2H_PORT_PINMUX(26, 1, 0x10)>, /* GMAC1_MDC */
-				 <RZT2H_PORT_PINMUX(26, 2, 0x10)>; /* GMAC1_MDIO */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		refclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(34, 6, 0x2)>; /* ETH3_REFCLK */
-			drive-strength-microamp = <5000>;
-			slew-rate = <1>;
-		};
-
-		rx-pins {
-			pinmux = <RZT2H_PORT_PINMUX(34, 0, 0xf)>, /* ETH3_RXCLK */
-				 <RZT2H_PORT_PINMUX(34, 1, 0xf)>, /* ETH3_RXD0 */
-				 <RZT2H_PORT_PINMUX(34, 2, 0xf)>, /* ETH3_RXD1 */
-				 <RZT2H_PORT_PINMUX(34, 3, 0xf)>, /* ETH3_RXD2 */
-				 <RZT2H_PORT_PINMUX(34, 4, 0xf)>, /* ETH3_RXD3 */
-				 <RZT2H_PORT_PINMUX(34, 5, 0xf)>; /* ETH3_RXDV */
-			input-schmitt-disable;
-		};
-
-		txclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(33, 2, 0xf)>; /* ETH3_TXCLK */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-			input-schmitt-disable;
-		};
-
-		txd-en-pins {
-			pinmux = <RZT2H_PORT_PINMUX(33, 3, 0xf)>, /* ETH3_TXD0 */
-				 <RZT2H_PORT_PINMUX(33, 4, 0xf)>, /* ETH3_TXD1 */
-				 <RZT2H_PORT_PINMUX(33, 5, 0xf)>, /* ETH3_TXD2 */
-				 <RZT2H_PORT_PINMUX(33, 6, 0xf)>, /* ETH3_TXD3 */
-				 <RZT2H_PORT_PINMUX(33, 7, 0xf)>; /* ETH3_TXEN */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-		};
-	};
-
-	/*
-	 * GMAC2 Pin Configuration:
-	 *
-	 * SW2[6] OFF - connect MDC/MDIO of Ethernet port 2 to GMAC2
-	 * SW2[7] ON - use pins P29_1-P29_7 and P30_0-P30_4 for Ethernet port 2
-	 */
-	gmac2_pins: gmac2-group {
-		irq-pins {
-			pinmux = <RZT2H_PORT_PINMUX(31, 1, 0x0)>; /* IRQ13 */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		md-pins {
-			pinmux = <RZT2H_PORT_PINMUX(30, 5, 0x10)>, /* GMAC2_MDC */
-				 <RZT2H_PORT_PINMUX(30, 6, 0x10)>; /* GMAC2_MDIO */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		refclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(31, 0, 0x2)>; /* ETH2_REFCLK */
-			drive-strength-microamp = <5000>;
-			slew-rate = <1>;
-		};
-
-		rx-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 7, 0xf)>, /* ETH2_RXCLK */
-				 <RZT2H_PORT_PINMUX(30, 0, 0xf)>, /* ETH2_RXD0 */
-				 <RZT2H_PORT_PINMUX(30, 1, 0xf)>, /* ETH2_RXD1 */
-				 <RZT2H_PORT_PINMUX(30, 2, 0xf)>, /* ETH2_RXD2 */
-				 <RZT2H_PORT_PINMUX(30, 3, 0xf)>, /* ETH2_RXD3 */
-				 <RZT2H_PORT_PINMUX(30, 4, 0xf)>; /* ETH2_RXDV */
-			input-schmitt-disable;
-		};
-
-		txclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 1, 0xf)>; /* ETH2_TXCLK */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-			input-schmitt-disable;
-		};
-
-		txd-en-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 2, 0xf)>, /* ETH2_TXD0 */
-				 <RZT2H_PORT_PINMUX(29, 3, 0xf)>, /* ETH2_TXD1 */
-				 <RZT2H_PORT_PINMUX(29, 4, 0xf)>, /* ETH2_TXD2 */
-				 <RZT2H_PORT_PINMUX(29, 5, 0xf)>, /* ETH2_TXD3 */
-				 <RZT2H_PORT_PINMUX(29, 6, 0xf)>; /* ETH2_TXEN */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-		};
-	};
-
 	/*
 	 * I2C0 Pin Configuration:
 	 * ------------------------
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
index 9d54e7650957..6d6cf3457d6b 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
@@ -74,6 +74,10 @@
  */
 #define USB_OTG		0
 
+/* PHY interrupt pins of the GMAC1 (ETH3) and GMAC2 (ETH2) ports */
+#define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(17, 3, 0x0)	/* IRQ15 */
+#define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(13, 7, 0x0)	/* IRQ14 */
+
 #include "rzt2h-n2h-evk-common.dtsi"
 
 /*
@@ -340,118 +344,6 @@ can1_pins: can1-pins {
 			 <RZT2H_PORT_PINMUX(12, 1, 0x19)>; /* CANTX1 */
 	};
 
-	/*
-	 * GMAC1 Pin Configuration:
-	 *
-	 * DSW5[8] ON - use pins P33_2-P33_7 and P34_0-P34_6 for Ethernet port 3
-	 */
-	gmac1_pins: gmac1-group {
-		irq-pins {
-			pinmux = <RZT2H_PORT_PINMUX(17, 3, 0x0)>; /* IRQ15 */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		md-pins {
-			pinmux = <RZT2H_PORT_PINMUX(26, 1, 0x10)>, /* GMAC1_MDC */
-				 <RZT2H_PORT_PINMUX(26, 2, 0x10)>; /* GMAC1_MDIO */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		refclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(34, 6, 0x2)>; /* ETH3_REFCLK */
-			drive-strength-microamp = <5000>;
-			slew-rate = <1>;
-		};
-
-		rx-pins {
-			pinmux = <RZT2H_PORT_PINMUX(34, 0, 0xf)>, /* ETH3_RXCLK */
-				 <RZT2H_PORT_PINMUX(34, 1, 0xf)>, /* ETH3_RXD0 */
-				 <RZT2H_PORT_PINMUX(34, 2, 0xf)>, /* ETH3_RXD1 */
-				 <RZT2H_PORT_PINMUX(34, 3, 0xf)>, /* ETH3_RXD2 */
-				 <RZT2H_PORT_PINMUX(34, 4, 0xf)>, /* ETH3_RXD3 */
-				 <RZT2H_PORT_PINMUX(34, 5, 0xf)>; /* ETH3_RXDV */
-			input-schmitt-disable;
-		};
-
-		txclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(33, 2, 0xf)>; /* ETH3_TXCLK */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-			input-schmitt-disable;
-		};
-
-		txd-en-pins {
-			pinmux = <RZT2H_PORT_PINMUX(33, 3, 0xf)>, /* ETH3_TXD0 */
-				 <RZT2H_PORT_PINMUX(33, 4, 0xf)>, /* ETH3_TXD1 */
-				 <RZT2H_PORT_PINMUX(33, 5, 0xf)>, /* ETH3_TXD2 */
-				 <RZT2H_PORT_PINMUX(33, 6, 0xf)>, /* ETH3_TXD3 */
-				 <RZT2H_PORT_PINMUX(33, 7, 0xf)>; /* ETH3_TXEN */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-		};
-	};
-
-	/*
-	 * GMAC2 Pin Configuration:
-	 *
-	 * DSW5[6] OFF - connect MDC/MDIO of Ethernet port 2 to GMAC2
-	 * DSW5[7] ON - use pins P29_1-P29_7 and P30_0-P30_4 for Ethernet port 2
-	 * DSW13[7] OFF; DSW13[8] ON - use pin P13_7 for IRQ14
-	 */
-	gmac2_pins: gmac2-group {
-		irq-pins {
-			pinmux = <RZT2H_PORT_PINMUX(13, 7, 0x0)>; /* IRQ14 */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		md-pins {
-			pinmux = <RZT2H_PORT_PINMUX(30, 5, 0x10)>, /* GMAC2_MDC */
-				 <RZT2H_PORT_PINMUX(30, 6, 0x10)>; /* GMAC2_MDIO */
-			drive-strength-microamp = <5000>;
-			slew-rate = <0>;
-			input-schmitt-disable;
-		};
-
-		refclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(31, 0, 0x2)>; /* ETH2_REFCLK */
-			drive-strength-microamp = <5000>;
-			slew-rate = <1>;
-		};
-
-		rx-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 7, 0xf)>, /* ETH2_RXCLK */
-				 <RZT2H_PORT_PINMUX(30, 0, 0xf)>, /* ETH2_RXD0 */
-				 <RZT2H_PORT_PINMUX(30, 1, 0xf)>, /* ETH2_RXD1 */
-				 <RZT2H_PORT_PINMUX(30, 2, 0xf)>, /* ETH2_RXD2 */
-				 <RZT2H_PORT_PINMUX(30, 3, 0xf)>, /* ETH2_RXD3 */
-				 <RZT2H_PORT_PINMUX(30, 4, 0xf)>; /* ETH2_RXDV */
-			input-schmitt-disable;
-		};
-
-		txclk-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 1, 0xf)>; /* ETH2_TXCLK */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-			input-schmitt-disable;
-		};
-
-		txd-en-pins {
-			pinmux = <RZT2H_PORT_PINMUX(29, 2, 0xf)>, /* ETH2_TXD0 */
-				 <RZT2H_PORT_PINMUX(29, 3, 0xf)>, /* ETH2_TXD1 */
-				 <RZT2H_PORT_PINMUX(29, 4, 0xf)>, /* ETH2_TXD2 */
-				 <RZT2H_PORT_PINMUX(29, 5, 0xf)>, /* ETH2_TXD3 */
-				 <RZT2H_PORT_PINMUX(29, 6, 0xf)>; /* ETH2_TXEN */
-			drive-strength-microamp = <11800>;
-			slew-rate = <1>;
-		};
-	};
-
 	/*
 	 * I2C0 Pin Configuration:
 	 * ------------------------
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
index 224d133e3a0f..ff5e43ac9348 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
@@ -189,7 +189,7 @@ &gmac1 {
 };
 
 &gmac2 {
-	pinctrl-0 = <&gmac2_pins>;
+	pinctrl-0 = <&gmac2_pins &gmac2_mdio_pins>;
 	pinctrl-names = "default";
 	phy-handle = <&mdio2_phy>;
 	phy-mode = "rgmii-id";
@@ -258,6 +258,134 @@ &ohci {
 };
 
 &pinctrl {
+	/*
+	 * GMAC1 Pin Configuration:
+	 * ------------------------
+	 * Setting                          | RZ/T2H      | RZ/N2H
+	 * ---------------------------------|-------------|--------------
+	 * Use pins P33_2-P33_7 and         | SW2[8]: ON  | DSW5[8]: ON
+	 * P34_0-P34_5 for Ethernet port 3  |             |
+	 * Use pin P34_6 for ETH3_REFCLK    | -           | DSW5[8]: ON
+	 * Supply 1.8V to VCC1833_3         | CN40: 1-2   | JP9: 1-2
+	 */
+	gmac1_pins: gmac1-group {
+		irq-pins {
+			pinmux = <GMAC1_PHY_IRQ_PIN>;
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		md-pins {
+			pinmux = <RZT2H_PORT_PINMUX(26, 1, 0x10)>, /* GMAC1_MDC */
+				 <RZT2H_PORT_PINMUX(26, 2, 0x10)>; /* GMAC1_MDIO */
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		refclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(34, 6, 0x2)>; /* ETH3_REFCLK */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+
+		rx-pins {
+			pinmux = <RZT2H_PORT_PINMUX(34, 0, 0xf)>, /* ETH3_RXCLK */
+				 <RZT2H_PORT_PINMUX(34, 1, 0xf)>, /* ETH3_RXD0 */
+				 <RZT2H_PORT_PINMUX(34, 2, 0xf)>, /* ETH3_RXD1 */
+				 <RZT2H_PORT_PINMUX(34, 3, 0xf)>, /* ETH3_RXD2 */
+				 <RZT2H_PORT_PINMUX(34, 4, 0xf)>, /* ETH3_RXD3 */
+				 <RZT2H_PORT_PINMUX(34, 5, 0xf)>; /* ETH3_RXDV */
+			input-schmitt-disable;
+		};
+
+		txclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(33, 2, 0xf)>; /* ETH3_TXCLK */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+			input-schmitt-disable;
+		};
+
+		txd-en-pins {
+			pinmux = <RZT2H_PORT_PINMUX(33, 3, 0xf)>, /* ETH3_TXD0 */
+				 <RZT2H_PORT_PINMUX(33, 4, 0xf)>, /* ETH3_TXD1 */
+				 <RZT2H_PORT_PINMUX(33, 5, 0xf)>, /* ETH3_TXD2 */
+				 <RZT2H_PORT_PINMUX(33, 6, 0xf)>, /* ETH3_TXD3 */
+				 <RZT2H_PORT_PINMUX(33, 7, 0xf)>; /* ETH3_TXEN */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+		};
+	};
+
+	/*
+	 * GMAC2 Pin Configuration:
+	 * ------------------------
+	 * Setting                          | RZ/T2H      | RZ/N2H
+	 * ---------------------------------|-------------|--------------
+	 * Connect MDC/MDIO of Ethernet     | SW2[6]: OFF | DSW5[6]: OFF
+	 * port 2 to GMAC2                  |             |
+	 * Supply VCC1833_2 to ETH2 MDIO    | CN9: 2-3    | JP35: 2-3
+	 * Use pins P29_1-P29_7 and         | SW2[7]: ON  | DSW5[7]: ON
+	 * P30_0-P30_4 for Ethernet port 2  |             |
+	 * Supply 1.8V to VCC1833_2         | CN39: 1-2   | JP8: 1-2
+	 * Use pin P13_7 for IRQ14          | -           | DSW13[7,8]:
+	 *                                  |             | OFF/ON
+	 * Use pin P17_5 (T2H) or P03_1     | SW6[1,2,3]: | DSW8[1,2]:
+	 * (N2H) for the PHY2 reset         | OFF/ON/OFF  | ON/OFF,
+	 *                                  |             | DSW12[7,8]:
+	 *                                  |             | OFF/ON
+	 */
+	gmac2_pins: gmac2-group {
+		irq-pins {
+			pinmux = <GMAC2_PHY_IRQ_PIN>;
+			drive-strength-microamp = <5000>;
+			slew-rate = <0>;
+			input-schmitt-disable;
+		};
+
+		refclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(31, 0, 0x2)>; /* ETH2_REFCLK */
+			drive-strength-microamp = <5000>;
+			slew-rate = <1>;
+		};
+
+		rx-pins {
+			pinmux = <RZT2H_PORT_PINMUX(29, 7, 0xf)>, /* ETH2_RXCLK */
+				 <RZT2H_PORT_PINMUX(30, 0, 0xf)>, /* ETH2_RXD0 */
+				 <RZT2H_PORT_PINMUX(30, 1, 0xf)>, /* ETH2_RXD1 */
+				 <RZT2H_PORT_PINMUX(30, 2, 0xf)>, /* ETH2_RXD2 */
+				 <RZT2H_PORT_PINMUX(30, 3, 0xf)>, /* ETH2_RXD3 */
+				 <RZT2H_PORT_PINMUX(30, 4, 0xf)>; /* ETH2_RXDV */
+			input-schmitt-disable;
+		};
+
+		txclk-pins {
+			pinmux = <RZT2H_PORT_PINMUX(29, 1, 0xf)>; /* ETH2_TXCLK */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+			input-schmitt-disable;
+		};
+
+		txd-en-pins {
+			pinmux = <RZT2H_PORT_PINMUX(29, 2, 0xf)>, /* ETH2_TXD0 */
+				 <RZT2H_PORT_PINMUX(29, 3, 0xf)>, /* ETH2_TXD1 */
+				 <RZT2H_PORT_PINMUX(29, 4, 0xf)>, /* ETH2_TXD2 */
+				 <RZT2H_PORT_PINMUX(29, 5, 0xf)>, /* ETH2_TXD3 */
+				 <RZT2H_PORT_PINMUX(29, 6, 0xf)>; /* ETH2_TXEN */
+			drive-strength-microamp = <11800>;
+			slew-rate = <1>;
+		};
+	};
+
+	gmac2_mdio_pins: gmac2-mdio-pins {
+		pinmux = <RZT2H_PORT_PINMUX(30, 5, 0x10)>, /* GMAC2_MDC */
+			 <RZT2H_PORT_PINMUX(30, 6, 0x10)>; /* GMAC2_MDIO */
+		drive-strength-microamp = <5000>;
+		slew-rate = <0>;
+		input-schmitt-disable;
+	};
+
 	/*
 	 * SCI0 Pin Configuration:
 	 * ------------------------
-- 
2.56.1

