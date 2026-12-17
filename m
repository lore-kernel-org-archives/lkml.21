Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538373;
	b=pqP6roMYe0NWTRiDWEq7aeSGFlVunOYDDlVARO3XhFUPdigb49vsTQdxJaFm8p7uBLt+
	 eS3wA9CsbhS5rhH0eqVkyES3tv0+DBk02PCCy2LFhZGiIZCHz6KI1qSDi52WWmZG5U7My
	 uXZ9cxTW5dKndIgKiQpld48zxnxw8V9GosIL7cNMo0Gz3CcsPc/mHFn3bl20ROJgfQIL8
	 OGDNCGkD7791MW383MW5ZS+vNfMomvYJTWUE0p2ot2gS019wlPNEymmR110jYK5uxTLAU
	 5XGZ9EfjjXh3VzNcUHcKEAj9hT92AmUJhXuAQqDbtrbSYH+0rDDkbuAsk0CrypQ94NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
	b=wqUEbsJF5GC/h+I041frJmKmraZQZT0H9RBXve5kC98AQBz/lhXk4KIs4qtK1wjGQ62h
	 Z6QXKrdC75OMZTNcBhsPNTjkfbQ/iaRMMd31/u0BT+4cvOdCeKjvX/0JfeOFJ76MUI3FC
	 5ITgPapcWI947F10R18/gjpqYw0+OIAoSf/xN39HcIpH0uZI9UgqGUGGKBe03iYqmRMuC
	 SEifOkZB0UyPadEO/JMiUh+HyQnB7fPoju+NQgJh+l0XQkQLqeRUm3RdNRnoO75IGLdIQ
	 WrGTOI4yaqxxzyc1XbX0gJ/GdAG1B5C4VOlTyL3XvkOu2a/ETr/Xs20gMpVlMvR6l/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A4TVYHcJ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51BA6606A691
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51BA6606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A4TVYHcJ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso9795285e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797538372; x=1798143172; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
        b=A4TVYHcJd2OOXnTht30yOvnR14UExpkP//8/IdCLp2Yf942QJNFNR3JEG/oLZ5oCH1
         NRWWAqztK28enWTV2Wu+smXqlB4NdukjoQzd3gLp8AmgEfElr06Dxm6XRt7zetU0Sxgy
         P0AV8WnzwHPWngHf8gW+JSKy/KY7Nxh1liCNg83aTO1LZt6rq7kZwYHm5OLP08OBjy1g
         zYqPkd7IToPcMHjXhjmSAO9G7MRfH9TNeAH/ieR52uT5u2EUk5IDTY3PoES6gJp0nO4E
         Z1UBiR5nfSaeb06GRLitzdMqjVGOnK9O75PMryX1Ed6ed4+Ah4F0kcnMEW+6Ja3A1fW+
         4sYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797538372; x=1798143172;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LkIDzVXh+dmi8Ss8S97pR6hoSIf+TcEH0UIH5R+79kU=;
        b=m6mNMK9b1/a0oQDISMb6OkAPbS3eLQmU5wjh33dykv1dcMznZBQA4Lb0SMwilh96Yw
         98YC9bYqg54v6a3tZqzLpYfzJDoPo5RLKCX54i++9U2YAWvt9RY/I/rJpDsoJnivdt9N
         MjR1uyYLoqutSVgS3tBCrrxGjw+r8OYOY9uvBn9d784fdbRHOScaNsrlfVoFK9XrH/Tr
         7fRHy4qyQEuZm93RCBXhkFaabznw99ZMSdOKoSyg+VmTBfKNgPqTWYHI47oCdn+yB0lT
         5SvP+jMa2BEBKc/FZV3jcpmVSJwouAeILk8pU4+3T1AoB41CvGcbOlYxHl+dlJh3Ud/y
         CS6Q==
X-Forwarded-Encrypted: i=1; AL+hErHdXRDMh4yiBrvJHZGKhjfvLoAkuC67H+CNcEgeEv08iHH856XejXv4fzwvSwYdUQXsCURkb0cSFA6HD6w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBVqrv0M1p0T33Dmyg42nqblJyna7JJ/flC9bbxs4vaWHHnFGs
	dBFqxvVPO4vHWCturVnJFxiZFpBAAGomesn17NteWS4xvCoffTwWXXhQrsp+jpEqDjQ=
X-Gm-Gg: AZFdTZfO1ahn1qCr/J9HQrMEiJgUOHg5/fUFvaqCmh693tTqd5MSYi18q6rifCWO34q
	e/VPAtdCcV6Sq71AXqP/fDCjhms0Oz21F3ldXWprGd5xp30dfOdeM3BzgqKCV1BxN+8YQtVYIwR
	VxYtJwN/0QDsTl2IpKQ8hqpUQ2+oDkjBY+QS9a1w2vBHCOVvADUVelFtpCGVyo5fOLh2+QkNzAa
	Wg35W8/guewUHfvOxBlShdRav9YM8BECFHdxHhkYZwACTGsn+5zmuY49pUZ0eNNxTqCI2Q2nTuk
	9ViJLOyzwbWNqGeUusnGpzSTaPcoll2GZaHBVO7P6yFxqUA13Jjrcq9lJ34QMxy14d5SRAnnMuf
	NK7217LmfndhPRSJ7YMENi/aunSm73QEtKUCxpI8lGWiO4pg8ST2DBCnumkTGp1Zy2cDh2c6bgN
	MA0aF6jxc03ZBoLkTRdQspIbeFCR0zwrBgJLDnW+8EooW1E9ZyWonBOLr6V6xuCUbmdCImwwTcb
	zhNVwT3zldLkZbN2loX6+PWN5RgRTrb+ARmC6KBlh3+bQbnkP9b3VfDpkRPqkdZK+7sa/8hMul/
	nz6gDA1qYy6ph2lrcaIHugmFnQ7lWJ3z7gpZDH2Xe5oGOUPR/CiYQGVx3fu4d4RDHVkuhw==
X-Received: by 2002:a05:600d:10:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bd9e0cc90cmr45149115e9.17.1797538371811;
        Thu, 17 Dec 2026 12:12:51 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm231971535e9.0.2026.12.17.12.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 12:12:50 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Thu, 17 Dec 2026 21:12:43 +0100
Subject: [PATCH 2/3] arm64: dts: allwinner: sun60i-a733: add spi support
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
Message-Id: <20261217-a733-dma-spi-v1-2-6c4db198b44e@baylibre.com>
References: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
In-Reply-To: <20261217-a733-dma-spi-v1-0-6c4db198b44e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3896; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=eilfiDYRPy0esYFlXSCWhDXadlJ+Tobn8s5q2c7LNak=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNkqTvb38qUuHE8JDpgzqeLsqoKuW0eCTv5IuutcqTZ1o
 oPhk9lFHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiIeQojw/ImgX06Ncy5Sbta
 bk+LcMlq5NFJcnibMuFxFue7pFmeMxgZtijcWHVnruTqPyeWWfsuDRO7ddU/Wyj17K7uVz36X9W
 EmQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

The A733 has five SPI controllers with the same IP as the A523.
Like the A523, one of them (spi1) also supports DBI mode.

Add device nodes for them, and the spi0 pin groups on port C.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
index 108eb3103109..d1988d7930bc 100644
--- a/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun60i-a733.dtsi
@@ -197,6 +197,22 @@ mmc2_pins: mmc2-pins {
 				allwinner,pinmux = <3>;
 			};
 
+			/omit-if-no-ref/
+			spi0_pins: spi0-pins {
+				pins = "PC12", "PC2", "PC4";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+			};
+
+			/omit-if-no-ref/
+			spi0_cs0_pins: spi0-cs0-pins {
+				pins = "PC3";
+				function = "spi0";
+				allwinner,pinmux = <5>;
+				drive-strength = <20>;
+			};
+
 			uart0_pb_pins: uart0-pb-pins {
 				pins = "PB9", "PB10";
 				function = "uart0";
@@ -507,6 +523,67 @@ i2c12: i2c@251c000 {
 			status = "disabled";
 		};
 
+		spi0: spi@2540000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02540000 0x1000>;
+			interrupts = <GIC_SPI 24 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI0>, <&ccu CLK_SPI0>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 23>, <&dma 23>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi1: spi@2541000 {
+			compatible = "allwinner,sun60i-a733-spi-dbi",
+				     "allwinner,sun55i-a523-spi-dbi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02541000 0x1000>;
+			interrupts = <GIC_SPI 25 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI1>, <&ccu CLK_SPI1>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 24>, <&dma 24>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi2: spi@2542000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02542000 0x1000>;
+			interrupts = <GIC_SPI 26 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI2>, <&ccu CLK_SPI2>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 25>, <&dma 25>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		spi3: spi@2543000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x02543000 0x1000>;
+			interrupts = <GIC_SPI 27 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&ccu CLK_BUS_SPI3>, <&ccu CLK_SPI3>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 26>, <&dma 26>;
+			dma-names = "rx", "tx";
+			resets = <&ccu RST_BUS_SPI3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		gic: interrupt-controller@3400000 {
 			compatible = "arm,gic-v3";
 			reg = <0x03400000 0x10000>, <0x03460000 0x100000>;
@@ -736,5 +813,20 @@ rtc: rtc@7090000 {
 			clock-names = "bus", "hosc", "ahb";
 			#clock-cells = <1>;
 		};
+
+		r_spi: spi@7092000 {
+			compatible = "allwinner,sun60i-a733-spi",
+				     "allwinner,sun55i-a523-spi";
+			reg = <0x07092000 0x1000>;
+			interrupts = <GIC_SPI 210 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&r_ccu CLK_BUS_R_SPI>, <&r_ccu CLK_R_SPI>;
+			clock-names = "ahb", "mod";
+			dmas = <&dma 53>, <&dma 53>;
+			dma-names = "rx", "tx";
+			resets = <&r_ccu RST_BUS_R_SPI>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
 	};
 };

-- 
2.53.0

