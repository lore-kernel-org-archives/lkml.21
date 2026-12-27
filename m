Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798396058;
	b=QueBTG7hrb+AmoB+tsGuxtQa+DowPzl1RlL/hCi3Cr+417i8WxH7ntpl0wLWms7sLXRS
	 cBnKDkvyPzLMxmrHGLvH//067sguc8MFZV+d38VCYyOUr+/NwPGQWurGa0lGW96zCm8Ws
	 heaoN3rHiTSwHClB0BpG+AyElB4GLvwoGZuEY4FEdiOdwcgLq+J1XCcKkepdOaPD0+a3/
	 JayeIbDYZbMDQaLu2kXuoWpYfCXlfrLp8IBhJHIITth4lxtRNKQ45vpBpgXOY7qE4XEi7
	 llyOXL28dWy7o4VtJTEclNghosITVAHtXDnnVOgfhVnP1B6Vh90RQnBWZVUrJ/drGKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pQkCNTkFhRiwkagy0DZGlsox+VbcC5C7b/fDCQmLqfk=;
	b=JjiYujroYd3ZncBmQ7EK7R6tGIxoDZMSwIHfz+Nd591ljjLXX/kdRQzliNjs9HjKGUNG
	 8v1ulgBxhYELFYprRNyJCZ+g8oqVpn1iv+VYQd3bwB1scHmwZfNz20d95cejFyk04XW7F
	 2F4mlCnR25Iqpi8fTz9JRUY72/uAWLfiGjUjDYRaCi2peUKU7gKgeT5B+LVZ/6JpOupB+
	 88PMyYhO4uljZCyzDrIbZGXTLyVxyaCvXydKypcVxoGKIUV9aZNhqAi9A3DnyZX4fclrI
	 kF0NTCGp33WrCIMKl8Qrf/+Jj2akVBibb4Ls+gpsj5469KCq/becVDmMu6U9NfZ63Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DefsqI3i;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BCF606A334
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 18:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BCF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DefsqI3i
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso33479425e9.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 10:27:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396056; x=1799000856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQkCNTkFhRiwkagy0DZGlsox+VbcC5C7b/fDCQmLqfk=;
        b=DefsqI3iA6pIc0OecnP7ifnk9Wxl+eMW+Cb1dbVhV3wfXlyvVqMHfRaKtwd2uoKtIj
         GZ5Kil+oHEExFxJ3ZRkbmAjBVBJlAYE0xkABnv9B37HxLAEfqG5W34ozXFEFeNgJvKVn
         GbUXnU7bpPWsBVDxqRiGskyPwJdTbgS0DxawKVa3Efnh8vBMaR3Be2SAW4jQVkEyUHMG
         +ov10fsappbjMFiXDooeG7mjPDXho9R4i0NidtIlHQkRAj85UN7Kg3FGyYxkRHcYR5hR
         vZbI+TPOSNn0/smUa/LwAIi+zyNDgAmb7NQiBiQU7OqTlJ42SUqmTSD6wVi+qM/JZe/G
         EEEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396056; x=1799000856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQkCNTkFhRiwkagy0DZGlsox+VbcC5C7b/fDCQmLqfk=;
        b=rCYt4ZeZiJ+oRoaJOOcjFmhgzUdOppn3SlI3yuVAF5DSMbU+48ik58YCS1t/6GCc24
         Ffgu+NZMANgfTZHUH4AtkiQ4W1xUzrGPHkTfceeYrLj5dzYtlLQpsN0bkk5Dni1VDsxf
         w/dGMnGn4iFMdilU+FmP9Au+M8P9YhU17rGMvHx2Qh760GSa+nuFe3xsHrpZNDJGIdA7
         qEFr43zXTUwcnaeW4D93snQJpzqNE7ZbHsbHeejs027B+PE2Of0Aj6raLN8DCmaTQWeB
         FWyHDWqE25Qpj32zQRtZryq2nH+PgDQZZB4ZMjv6oLrwHr+zj+G0Plc6AduVMBe1vWKE
         8Qjw==
X-Forwarded-Encrypted: i=1; AL+hErGqwr6YDMkHRvKmtiq+8uyW+9zDQNwcu7RMztIrOqPaID3rR6Gw+A24Ft5QPt9I0JuQ5156ugc0KxSisro=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA9hyvUAUKD/fVmYyjxOtW+txAHwrKyxPT7CPIO/dPYRIw/WiO
	/lBFeTUDGi4kn69ivPTdHDoJpEuH5EVeYYv0cwQVkRmtEnPrfuS3PVsV
X-Gm-Gg: AZFdTZfIgaFmkwJaNFEM0vx7HOPE1S801I3nxgW6hHjmQX6wN33K5NuoSrcEljgJ960
	Yb3tBLC6WfdaXvP28HyUjtIOAZVg6bvnyDOwgojm7JFJjHzvu1suzXS3oAoILFlIYe3adeeK/Km
	5M5DVmaXlSWxJZCV4y8AmJR/73lYGJymcb2OJkdEZfKkZeHMPzbu+xU2N808/wjsoOLWuIrY66E
	uivpKEMN7hVQNLj2/2KaaLctPxbxRRBIcxHHXRWQMY+gxwG5nQWSxV90lZJ0SrnlqKuLOSjoZFZ
	z3TdoUmGWfF8FtHO4dRqXiGMURsspkOpu40MiQvr9Dy+XIW6B8aZeWOp7aKil/BIwMxDAFo9Xqg
	xEeTsgZroTJgZ5Scz/m4fC7xxxvsKyy6TMPReqQBzgJryLMupoHAN5OzruC3QaYtOPgsu3xVIBB
	M3xVCO7Coj2VKS+qB5cgVgR/bnzDBaYuAOxqBhXXTbz9ab01xPA9mCIZa/dzgRu/tIB09bJoBUo
	1CvrHV67fCGIPDZj9wu5OSJeVQU9ZAXy83dyUV0K4Yv2+UnY5Y2RcBvfBcpK7Rn/QGIbhxd39YF
	zkVqwypbzFgJJICpxdY9dONe/xFG06f/3ma+O/U4rbdlJswdkmkn8V8aIxMm7rmCbhKree1kxzB
	uWYpqouA96Xk3m6VdzjFvIyB6QWboZqIvMTLpV5MPhcIJb+IvceEzDmPkKa8dpvTjzZq+8+gyRN
	h5ZXop6i1vN5K6fyw+RHI=
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr284070395e9.32.1798396056410;
        Sun, 27 Dec 2026 10:27:36 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:ed2f:af9e:d82c:597d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm55489483f8f.9.2026.12.27.10.27.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 10:27:36 -0800 (PST)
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
Subject: [PATCH v2 2/7] arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
Date: Sun, 27 Dec 2026 18:26:39 +0000
Message-ID: <20261227182644.3573308-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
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

The RZ/T2H and RZ/N2H EVKs use ETHSS mode 6 by default. Supporting
other modes through overlays requires a base device tree without the
mode 6 Ethernet configuration.

Move the shared mode 6 settings into a separate DTSI and include it
unconditionally from both board DTS files. Leave the board-specific
PHY settings and default configuration unchanged.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
---
v2:
  - dropped including dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h
    in rzt2h-n2h-evk-ethss-mode6.dtsi
v1: https://lore.kernel.org/all/20261223220709.169970-3-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    |  2 +
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    |  2 +
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 70 ----------------
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    | 84 +++++++++++++++++++
 4 files changed, 88 insertions(+), 70 deletions(-)
 create mode 100644 arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi

diff --git a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
index 84b9d535d6fb..403a799410b1 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g077m44-rzt2h-evk.dts
@@ -63,6 +63,8 @@
 #define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(27, 2, 0x0)	/* IRQ3 */
 #define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(31, 1, 0x0)	/* IRQ13 */
 
+#include "rzt2h-n2h-evk-ethss-mode6.dtsi"
+
 #include "rzt2h-n2h-evk-common.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
index 6d6cf3457d6b..b5c208f13b8d 100644
--- a/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
+++ b/arch/arm64/boot/dts/renesas/r9a09g087m44-rzn2h-evk.dts
@@ -78,6 +78,8 @@
 #define GMAC1_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(17, 3, 0x0)	/* IRQ15 */
 #define GMAC2_PHY_IRQ_PIN	RZT2H_PORT_PINMUX(13, 7, 0x0)	/* IRQ14 */
 
+#include "rzt2h-n2h-evk-ethss-mode6.dtsi"
+
 #include "rzt2h-n2h-evk-common.dtsi"
 
 /*
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
index ff5e43ac9348..5ecb5ee91dc6 100644
--- a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-common.dtsi
@@ -8,14 +8,10 @@
 #include <dt-bindings/clock/renesas,r9a09g077-cpg-mssr.h>
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/leds/common.h>
-#include <dt-bindings/net/mscc-phy-vsc8531.h>
-#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
 #include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
 
 / {
 	aliases {
-		ethernet3 = &gmac1;
-		ethernet2 = &gmac2;
 		i2c0 = &i2c0;
 		i2c1 = &i2c1;
 		mmc0 = &sdhi0;
@@ -169,34 +165,10 @@ &ehci {
 	status = "okay";
 };
 
-&ethss {
-	status = "okay";
-
-	renesas,miic-switch-portin = <ETHSS_GMAC0_PORT>;
-};
-
 &extal_clk {
 	clock-frequency = <25000000>;
 };
 
-&gmac1 {
-	pinctrl-0 = <&gmac1_pins>;
-	pinctrl-names = "default";
-	phy-handle = <&mdio1_phy>;
-	phy-mode = "rgmii-id";
-	pcs-handle = <&mii_conv3>;
-	status = "okay";
-};
-
-&gmac2 {
-	pinctrl-0 = <&gmac2_pins &gmac2_mdio_pins>;
-	pinctrl-names = "default";
-	phy-handle = <&mdio2_phy>;
-	phy-mode = "rgmii-id";
-	pcs-handle = <&mii_conv2>;
-	status = "okay";
-};
-
 &hsusb {
 	dr_mode = "otg";
 	status = "okay";
@@ -210,48 +182,6 @@ eeprom: eeprom@50 {
 	};
 };
 
-&mdio1 {
-	mdio1_phy: ethernet-phy@3 {
-		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
-		reg = <3>;
-		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
-		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
-		reset-assert-us = <2000>;
-		reset-deassert-us = <15000>;
-	};
-};
-
-&mdio2 {
-	mdio2_phy: ethernet-phy@2 {
-		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
-		reg = <2>;
-		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
-		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
-		reset-assert-us = <2000>;
-		reset-deassert-us = <15000>;
-	};
-};
-
-&mii_conv0 {
-	renesas,miic-input = <ETHSS_ETHSW_PORT0>;
-	status = "okay";
-};
-
-&mii_conv1 {
-	renesas,miic-input = <ETHSS_ETHSW_PORT1>;
-	status = "okay";
-};
-
-&mii_conv2 {
-	renesas,miic-input = <ETHSS_GMAC2_PORT>;
-	status = "okay";
-};
-
-&mii_conv3 {
-	renesas,miic-input = <ETHSS_GMAC1_PORT>;
-	status = "okay";
-};
-
 &ohci {
 	dr_mode = "otg";
 	status = "okay";
diff --git a/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
new file mode 100644
index 000000000000..9ed64a78a0c6
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
@@ -0,0 +1,84 @@
+// SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+/*
+ * Ethernet configuration of the RZ/T2H and RZ/N2H EVK boards with ETHSS in
+ * mode 6 (default): GMAC0 is the CPU port of the Ethernet switch, which
+ * controls ETH0 and ETH1, GMAC2 controls ETH2 and GMAC1 controls ETH3.
+ *
+ * Copyright (C) 2026 Renesas Electronics Corp.
+ */
+
+#include <dt-bindings/net/mscc-phy-vsc8531.h>
+#include <dt-bindings/net/renesas,r9a09g077-pcs-miic.h>
+
+/ {
+	aliases {
+		ethernet3 = &gmac1;
+		ethernet2 = &gmac2;
+	};
+};
+
+&ethss {
+	status = "okay";
+
+	renesas,miic-switch-portin = <ETHSS_GMAC0_PORT>;
+};
+
+&gmac1 {
+	pinctrl-0 = <&gmac1_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&mdio1_phy>;
+	phy-mode = "rgmii-id";
+	pcs-handle = <&mii_conv3>;
+	status = "okay";
+};
+
+&gmac2 {
+	pinctrl-0 = <&gmac2_pins &gmac2_mdio_pins>;
+	pinctrl-names = "default";
+	phy-handle = <&mdio2_phy>;
+	phy-mode = "rgmii-id";
+	pcs-handle = <&mii_conv2>;
+	status = "okay";
+};
+
+&mdio1 {
+	mdio1_phy: ethernet-phy@3 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <3>;
+		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+		reset-assert-us = <2000>;
+		reset-deassert-us = <15000>;
+	};
+};
+
+&mdio2 {
+	mdio2_phy: ethernet-phy@2 {
+		compatible = "ethernet-phy-id0007.0772", "ethernet-phy-ieee802.3-c22";
+		reg = <2>;
+		vsc8531,led-0-mode = <VSC8531_ACTIVITY>;
+		vsc8531,led-1-mode = <VSC8531_LINK_ACTIVITY>;
+		reset-assert-us = <2000>;
+		reset-deassert-us = <15000>;
+	};
+};
+
+&mii_conv0 {
+	renesas,miic-input = <ETHSS_ETHSW_PORT0>;
+	status = "okay";
+};
+
+&mii_conv1 {
+	renesas,miic-input = <ETHSS_ETHSW_PORT1>;
+	status = "okay";
+};
+
+&mii_conv2 {
+	renesas,miic-input = <ETHSS_GMAC2_PORT>;
+	status = "okay";
+};
+
+&mii_conv3 {
+	renesas,miic-input = <ETHSS_GMAC1_PORT>;
+	status = "okay";
+};
-- 
2.56.1

