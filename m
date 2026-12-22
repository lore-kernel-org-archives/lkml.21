Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938940;
	b=f0STfHxLCCmcWNLS/9f13jM1Y0nO5EJljlVfQK8RfrqWvuQAQYKMro5iJLpEZ4qBveZX
	 FfTLianDyWNAWKxoPOfdDPa5Pn0Zu/PXUyOB72tjbaCz8wBc0Z+W28xyXGZMqFGmKET1t
	 4h69cYjl8/w4INhsalMwSMJanMPqivwihzgj96BTvwAW4mwvmCz9otP/Pgexb9B2Q0mbf
	 Eo9o4iZ7adSCimVUM/GPoMY2UN7V53No3ZY+n/YDHJA3tpeSlXt8xlRE8SQqIC6TQ5WOS
	 +NfmHB+YAx3syLLSKaVBB3LEYL/lk4J3HfL22eBdJoQ3x3IzEzQtj/VPTCIRdGwuhzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=SnjvgriRXtPhokfecSTUdhjWaX0IsU7dScJSg4Fy/WU=;
	b=TwBS55d2to4BP81IT6dsgf/c5qBIdz+dzlQIj3ivlSCmGnol/dfC6ZqjH9psQ98Cv4wL
	 b9rhPOmATS+5a4n6UakgGu0Ngo8PWOyqxBYzXsrFlk9bKI1G/C0C5zx7orczBvQDZWODJ
	 Sd3eZs56pxt+EPtWq1F3MwYd3SVh1vhMigFUPw1ahMLtd9aACdGXXcCj/Gw+L2x5AeSzk
	 yAMYltL95hZleAGAnLgMYRKgAY9id3Sysnoe7WxLn25J/8suIyjlhogjZ5SsAdzZx+/pO
	 qlVxrCtxqBm8xuaDzEPxoLBCQQHWPjpqCOfjMToJv+nJWIxbReVbIhjVgfk74GiuRbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0M5uWEk8;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AE860A2624
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1AE860A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0M5uWEk8
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso626529f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 03:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938938; x=1798543738; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnjvgriRXtPhokfecSTUdhjWaX0IsU7dScJSg4Fy/WU=;
        b=0M5uWEk8kAJJ8ztMxgmFJxysh2MqhfjzDLGmlgjp0IAUfrPbyQq/YcgVTKlF3lYDxP
         TYdmzBRnkY2VQn+7dTpyVlt/7KHTcBIgbQnx7wzOsbUMhrLSZMddgQBMzUsX9+EfeEaq
         4vWrcBfa+DaFAh+3a8AaI5VwH5UP/dPDnkf43+jyt8ClKuPUWXuqls1EjYoqHKIv9jt3
         zmjsNJrolshAO60orMPLAvaSAbVUNoxovxL8T5MoOH+xeTi5WyZkQsD5Az67WBKrSax2
         n2VbaHLI+xDnlyLYVHnsiBTTOaFqYCQmnnapfmLIym8/bmnJUh5dmKLDvmU+ddLIInus
         HdlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938938; x=1798543738;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SnjvgriRXtPhokfecSTUdhjWaX0IsU7dScJSg4Fy/WU=;
        b=RlHoSvzDjy7+kyN4lZxJzkwH4LyAPFSggmZHckX6wdWMsec/VVSBp8iYttSsaWx34Y
         BXAeUbG92EUZ64QWBkSSoiQQsT8vUb9HaFOeSt5gqEzaI0V6m6to0BSBqh+KdpEfIKFl
         EbljjXePgAaqgEqAxwDl8Co71ChuYX07y/KakQlLasUPAyh+D5mFFJGu309wDrvz2r2p
         ji8QWJCdCF4hyB3uPzx9aV3LsiTSlk66fViVEL/uf2Tr/tdWg9pOIBBEfPKXRVMPCIG9
         ym7mmHKL9P43aXejiG622HC6dUq62FLq4A3JNxkJs0PsUvrx9s2InfCn7v57xjgPGISd
         h/CA==
X-Gm-Message-State: AB4q+uG/N5/kNj5c+EIcp0vgbgLqu20UWy95uvLijxhp3Y0rsFriKlAj
	1pdHXB1Oi1OElgjn7eb7yMOUhA55/SjR+zIKjJ02BjDoHHL2bhxYQfFm
X-Gm-Gg: AZFdTZf+EFheKiJTnaU8GmQVtJjZKnstMcCsPxxwozx+ffZiGIn9IdwJQ1XzdIJLvpn
	i9cj/moNMcxIOi1fxHZaJ/wOaosg0JcMyw9BQHvB2O9TaFQ3wuxuIy/IpDli0pHLO+gUudo1zmQ
	rtTG9rI+Ix8lZxmS8A2wH/FwM6qmCU+9nWhxZ1JlWwzLeDARxsSMCt03W9+/Z5d4iefqgDdTHFt
	qQ0YBzf0NYMvcDh7en0f84pj4XcdYxoB3mj3MdbIgRPIxXEsTaep1wEsO/+fD+UBWKwo02QfRW8
	iKkzvLRfelHXx1uFhdb85Jaxlqf2aT/mK3dxg2swr8wLjVZkreUnIDwQoVydJCTDknQkQ0ad9jA
	KK2LagbdnapdoODc8O0xUu1fi9oWJaKrouIOH9X3dIHO8YGEjH8H6R2coEzsOxQtowSSQyMqrZm
	S9DWyUUJ9XX2xXbxtZcf4tlKtIiXh/vW91mkEfvf63mLNzxv3CPDOe4fGOonr/EYPyjvaVL7uHh
	y4qRNm50oelMVEjZaNo42QgmhU6XIcpHfxScqERAZoC3wLY4JQkLlfT319AZwF2/cVPiZLoB6zH
	tZsZ2vpdYwMP23asEn7orB2Y0B98tDh4g6BNdEIWmn8bcHkAvF+uWnPeRdHwQf+rrL4E/xweuff
	GHn754/taVQ7FJpGyuuvnERQvd1r9iBW1uA==
X-Received: by 2002:a05:6000:4702:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eff7a218d2mr5400003f8f.9.1797938937921;
        Tue, 22 Dec 2026 03:28:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Tue, 22 Dec 2026 11:28:56 +0000
Subject: [PATCH 6/6] arm64: dts: renesas: rzg3l-smarc-som: Enable XSPI
 flash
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
Message-Id: <20261222-xspi_rzg3l-v1-6-0dce0df2eb7d@bp.renesas.com>
References: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
In-Reply-To: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=2134;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=LF8+uH9mhT/96OuhG9zgQfa32V+Q57/ajtGSDgJje/0=;
 b=MCaCp6CIIeWIIse+lY/YJkA+ZePi8tkZmbQysdicQcFY0Qok9T5kblxUln3gCFBOA2jhTVJan
 DN67oe9CMYIDzKKT1RK/zH25gaPL0HZF5DVhRiNv+4XNJ4jvp6UZpl2
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add the XSPI pin control group and enable the XSPI controller on the
RZ/G3L SMARC SoM. A SPI NOR flash is connected to the controller and
is described with partitions for the bootloader (bl2), the FIP and
user data.

The XSPI I/O pins operate at 1.8V, so set power-source to 1800 in the
pin group.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi | 50 ++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
index c315571cc60c..a88eaa06c6c1 100644
--- a/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi
@@ -428,6 +428,17 @@ sd2-pwen {
 			pinmux = <RZG3L_PORT_PINMUX(K, 2, 1)>; /* SD2_PWEN */
 		};
 	};
+
+	xspi_pins: xspi0 {
+		pinmux = <RZG3L_PORT_PINMUX(L, 0, 0)>, /* XSPI_CKP */
+			 <RZG3L_PORT_PINMUX(L, 1, 0)>, /* XSPI_CS0# */
+			 <RZG3L_PORT_PINMUX(M, 0, 0)>, /* XSPI_IO0 */
+			 <RZG3L_PORT_PINMUX(M, 1, 0)>, /* XSPI_IO1 */
+			 <RZG3L_PORT_PINMUX(M, 2, 0)>, /* XSPI_IO2 */
+			 <RZG3L_PORT_PINMUX(M, 3, 0)>; /* XSPI_IO3 */
+		output-enable;
+		power-source = <1800>;
+	};
 };
 
 #if (SW_SD0_DEV_SEL)
@@ -482,3 +493,42 @@ &wdt0 {
 	timeout-sec = <60>;
 	status = "okay";
 };
+
+&xspi {
+	pinctrl-0 = <&xspi_pins>;
+	pinctrl-names = "default";
+
+	assigned-clocks = <&cpg CPG_CORE R9A08G046_CLK_SPI1>;
+	assigned-clock-rates = <100000000>;
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		vcc-supply = <&reg_1p8v>;
+		m25p,fast-read;
+		spi-tx-bus-width = <4>;
+		spi-rx-bus-width = <4>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "bl2";
+				reg = <0x00000000 0x00060000>;
+			};
+
+			partition@60000 {
+				label = "fip";
+				reg = <0x00060000 0x007a0000>;
+			};
+
+			partition@800000 {
+				label = "user";
+				reg = <0x00800000 0x00800000>;
+			};
+		};
+	};
+};

-- 
2.43.0

