Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802300;
	b=kzfOzC80qXpKo6/hCsvXqGgeyWXWiRqTtlNXvSHj9a9whnk//DznBHdSF561gJKGmYI1
	 sUdVQooSIpc2KAR/szhYBQMTdCR+ULu1md46s2OHlnfc5mO9oq2AA8vcRblBX3zR5FT2n
	 KA4s/Qk2dchUB7VWCITQNzrKi5Owu1LahbDrZmIhnW7w4JP/XvkPp/LCrvSQBtncsjD0L
	 LjlHbNg92flVEINwdlhDh5kn1GgYvYV6Wxqvy7uUbLfqC/UoiJYWZvkqlIxnlk9L06yod
	 eQEW7XH61iDI3Je8FW7rcpxI/TXObBqFTI4RpW6vsJtgQLa3Yamzx4jJhJiNYV2upWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
	b=WEveIEu7PosacbbuAcHjtAqTHoJM8kFffdoY0ALOwMxphDTgEt1eRsqkTlzM6qVNEnMc
	 VZtqeMR/k++5aWX3fCyV5FJXC81EzT7CnlziiSwwhjdESGm8kmx2GTNi5OwPdIxe91Gfg
	 QVS11YCuW/imszBqOmZh1Ju/MXVRp1KW0ujis0umluWjKlw1DXyjunumD15m9qHVNmHfG
	 s56d1NOmq64o9zb+pTz/kNpupAG7THf9OM6QGlx24BykTXL+SseCHdWsOLa9TOu+kI6gh
	 yDhkiBrsQNwpG+I6lX/zuftmH2usvCqu7QBG586S+orkV456snM5H3ney3MmtgOG5RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoU9kT8L;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754B4606A334
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754B4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RoU9kT8L
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f402a5e13bso2910565ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 23:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796802300; x=1797407100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=RoU9kT8LfaU96pRF/DprKOiWYbyusNaMqRjY/a0+g4uPZ9iNoHM4fFoX+TDgibHIOw
         I8lDKDThJtnrM7HefTLKdxd0pEyKd3uckwVoVfrVu1tGD7xNNisYni8hMavqPrmLQ7AS
         rZTEndPINfNgJPUmh2eCCeA2Glwv9xUJbzvoysa6yKMf98cWeufy/R34yMtSsRV9wKxk
         fn+n1+VYWLFBjkaIZ43tDfejL6ndc3Bvvd+ojBWcWNfKtUOFyHCle4xb0i7CiBl53nAK
         qD65sfXIXZV6w/uPv2rSjVqIOjeCG+UBVpVMMfLiF5B1VkPnGgSjwl5mbecLQ14WTCfY
         h+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802300; x=1797407100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjOU7YARtrXAbkjxgoW/D83MupO/fBHcHqOARUheMbc=;
        b=NR4ObhK3Fgy9LMDcZ1AckKOzL9uGmpWplJLidAk1vT3RpZ7Hop1FzTanrTn2zshQ2c
         2l308EUKtuoo7gC1xpM1s5GQzBGD0GtPaw5mQ0pRxPiAcpPhzIbU2G1WvqQ/4be4SMm+
         ua1NtJRxxpLL2vkbG5cNHUcj+MzWiDqgHU0ffNQWrm1fqyAZ1JfI7qNGkPCNsgzZng/1
         nhU+oRVEvkx58T7QX3XQ9qyOKAML1uFHUiIAAb5Um+TyxMkAfIgXKYs2x5kKWNr5QMUW
         NAosmZdhE8s6ZvW0wb7A6T0OkE6F7KcnEBJIt84nQE9aBK4VwT/Qo92mI1z4IkVqThJC
         +iRw==
X-Forwarded-Encrypted: i=1; AL+hErGZ7Q+/n4oiN2q9f2f0ykaiCIJvCcnve9aysbRXH8d/4fp+WfIDaWxhtZ2PZ7xHj5aTDx8St9J4CczI5yI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8nFkrrjjvUeJKoZrjHzaUSt9lW8LtljixjDfuDUo5lKSC0l9J
	8z19oY75JTEelMH3jhHqLYvXy8q+Hztm8Ppmxg8OTaJFdtlHrmdxAux9
X-Gm-Gg: AZFdTZet1l/Z7/6KC3qUcJ3zNnJVq7SQ0IvYy3Zdn+BeMFjiVKPKVnG59/Bnuvmcn8m
	F7foOZ7W9wJWqfv5yFYDv9Sr81tByrU/sRV7JwoUX32T9ILEYDKQFzo1+97YihcCn3gBF2ZtKDo
	1+TEl9H9ZWrdaiv+R+TRhLodVY1Um5Muhd+npA6ivL2EVTaiG8lI3H5VYJgVbOrbVZegBpEOGE4
	jrVjimF4Nbmce5wAjdrl3Th0i7yoSnOqQfBGDKoH/aA749yfNiNh6k0dOcWezYEW6M0RH8j06O1
	cl1iaD+Bk8hy1KX4cktbhPAE8h+Kp6FaJJXiHl6dx6v3Bk/EfvGI/kfstJeoPdV6q/g/lor2OYR
	IYNPUZHWHZt6JhPgWuOl0+LsxlvehTGaVfHSbuMnU1IFAT5ICcJo5uM7ml0xPwPwsaIa4jN55aO
	LkG42v+UvB/APLrUAJVzSvfv3NTeUzbwGEqLBRAnCrd+zy4obZBZeCAQamzbcmKt3FbcJiOk4jQ
	FZUSA97klaRcQIqsftD8DGQyyEmauvP/mu/henQLJeOsqbsE5oHmwGRERq4L1qH1K46xRXb05gQ
	oOab3VURD9uIqSK/HjJ/1PmH96XsQCkuakAf27VtUt1vzTOUvdxUifc4du+1XoRPxnCFBhzaP06
	1SUbG80pTm+Tq
X-Received: by 2002:a17:902:da86:b0:2f0:39c6:8ec8 with SMTP id d9443c01a7336-2f42c34fc9amr22335545ad.2.1796802299913;
        Tue, 08 Dec 2026 23:44:59 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de2f9sm10265935ad.45.2026.12.08.23.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:44:59 -0800 (PST)
From: Zi-Yu Chen <zychennvt@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	linux-i2c@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Cc: Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Zi-Yu Chen <zychennvt@gmail.com>
Subject: [PATCH v13 3/3] arm64: dts: nuvoton: Add I2C nodes for MA35D1 SoC
Date: Wed,  9 Dec 2026 15:44:41 +0800
Message-Id: <20261209074441.2726458-4-zychennvt@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261209074441.2726458-1-zychennvt@gmail.com>
References: <20261209074441.2726458-1-zychennvt@gmail.com>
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

Add I2C controller nodes to the MA35D1 SoC dtsi file.
Also, enable the I2C2 interface on the MA35D1 SOM board and
configure its pinctrl to allow communication with the onboard
NAU8822 audio codec

Signed-off-by: Zi-Yu Chen <zychennvt@gmail.com>
---
 .../boot/dts/nuvoton/ma35d1-som-256m.dts      | 20 ++++++
 arch/arm64/boot/dts/nuvoton/ma35d1.dtsi       | 72 +++++++++++++++++++
 2 files changed, 92 insertions(+)

diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
index a029b660e8dc..488567f830a6 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts
@@ -57,6 +57,18 @@ &clk {
 			   "integer";
 };
 
+&i2c2 {
+	status = "okay";
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_i2c2>;
+
+	nau8822: audio-codec@1a {
+		compatible = "nuvoton,nau8822";
+		reg = <0x1a>;
+		nuvoton,spk-btl;
+	};
+};
+
 &pinctrl {
 	uart-grp {
 		pinctrl_uart0: uart0-pins {
@@ -100,6 +112,14 @@ pinctrl_uart16: uart16-pins {
 			power-source = <1>;
 		};
 	};
+
+	i2c-grp {
+		pinctrl_i2c2: i2c2-pins {
+			nuvoton,pins = <1 8 4>,
+				       <1 9 4>;
+			bias-disable;
+		};
+	};
 };
 
 &uart0 {
diff --git a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
index 7228ad4735b5..28488889f564 100644
--- a/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
+++ b/arch/arm64/boot/dts/nuvoton/ma35d1.dtsi
@@ -372,6 +372,78 @@ uart15: serial@407f0000 {
 			status = "disabled";
 		};
 
+		i2c0: i2c@40800000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40800000 0x0 0x1000>;
+			interrupts = <GIC_SPI 13 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C0_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C0>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c1: i2c@40810000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40810000 0x0 0x1000>;
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C1_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C1>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c2: i2c@40820000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40820000 0x0 0x1000>;
+			interrupts = <GIC_SPI 97 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C2_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C2>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c3: i2c@40830000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40830000 0x0 0x1000>;
+			interrupts = <GIC_SPI 98 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C3_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C3>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c4: i2c@40840000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40840000 0x0 0x1000>;
+			interrupts = <GIC_SPI 123 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C4_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C4>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
+		i2c5: i2c@40850000 {
+			compatible = "nuvoton,ma35d1-i2c";
+			reg = <0x0 0x40850000 0x0 0x1000>;
+			interrupts = <GIC_SPI 124 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&clk I2C5_GATE>;
+			clock-frequency = <100000>;
+			resets = <&sys MA35D1_RESET_I2C5>;
+			status = "disabled";
+			#address-cells = <1>;
+			#size-cells = <0>;
+		};
+
 		uart16: serial@40880000 {
 			compatible = "nuvoton,ma35d1-uart";
 			reg = <0x0 0x40880000 0x0 0x100>;
-- 
2.34.1

