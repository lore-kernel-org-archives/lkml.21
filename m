Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798063641;
	b=myWBfLKQbWAxvczcxiVLa+IfMPnnvkrVh9YL4KZf96IMlSveuUuS2SS24M9QUCsp1SXt
	 vo8Y0vp1v7wSxGKKF557xQGKfJVrY6mEUidQu6g/nSqgrWmHDXeMmnpkmIlhSIishIeNg
	 FUvGJObLQ+/uYxCqJwTppbGmDV3Delw/WbILBVaVA6S89+636syhtreh+w8lQMKDjrJCc
	 wrqxduHoTlJOL4goG0/zLWuv2Aq2e+sq6W+kHQ5U51RMBwEc1JshHSMXDFtP4dt1HQBUw
	 bJeABPkgn8szqw4ve9gkLvUufH51rbWyFDj30qptH7QbcPqf9/sh0cTZpATljub5aaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ohya+o5+rcxmXLYNRvZ3zSY0hWC1eqEEn3PXfCkqVbM=;
	b=Nd6iSfmg0G4P0ks5NfdZvGQi+4dUPGYl+6oHNnhIAKEMOtLWXcean1plYy4GIZmU0mN1
	 GyYe/+P15E8LNIyyXGv38+d2SLRAWztczYjjl61MW1gX3yMmPQ0L97MVI4dbZxK4u93r0
	 NNEXgBfH0D+58gDcY9mdHLDIkk+jrSEIiudn60kHrRYR+Ap1lU0IuCXbYCuHILWpVf8Ho
	 6LnfdgPiAhmCz1XSubVdCB5KRU0J1ugIBVKBbqbeHBAcSQO6fmTjR9ReULGsWJv1oJ46z
	 2uwRL/yX3pw6yEhMljlEqsOsqZ0LBLyJRQe8/8v5XGlUX41FAyjz7r831pP8MgPGaRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tajgsDY1;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC79F606A680
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC79F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tajgsDY1
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so21493875e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 14:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798063639; x=1798668439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ohya+o5+rcxmXLYNRvZ3zSY0hWC1eqEEn3PXfCkqVbM=;
        b=tajgsDY1xedgG7SAGR4JkqKXZiALHFzYle74YeRu/QYnty3Vl1TcJCiyY0ll/gbfnD
         ZVWpJxviiTa5GOSoBl72hPvolzj45FfNK6fdg6TNkWePT5bGrlH6MoV2K6JrAXoG8md5
         3l5KRkR0OcrMsFZ5gEefBgglKGPSPrKgwQvhQxEyd4UIrU+vtz1p+Bbyh+ji2/PV1MlP
         AjVsAiZ/+Fy2tpO3yp7MmD1E0ASLXSO3viHlQp0GOTgUYOvIC7oMdX7kDYVkJoxYhiFF
         HI081yYBOJdTrMLBjyIuKQEwPTdzrNtJBgTURSbvRUBfAgdGAfPVR5B0AXW+AFRqZkJs
         5gxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798063639; x=1798668439;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ohya+o5+rcxmXLYNRvZ3zSY0hWC1eqEEn3PXfCkqVbM=;
        b=NhdiK1k32JDEjFqwhSxei/4eyGWMewRb78N+SznakgSTlmFp5zmBrYzE2QJlgcnNxr
         FaCWt7IMUbS8wxiMel7KqVzPPbczdcRm73FPljgEWNOemGUC0EjQ6kkzTPtzxpHlhCfT
         LSrRBiYLyHdrfX3ilyA7VYzFEqfyQ0pFwrTTj33IADyiAvC0pOEzEhe0KFP73BRZpSU0
         0KkM+YYou7+eiVj7x3S49YBUZaWKtSFAuXr/ISoAfuGHoEQJ2eDuWVOmHTVs2YfAONO4
         vxhfE1ZgiQ6d2qqHw00yeA0LdP8TBTo4v0nxRFe4DA6HFyU5kr+hXpA+Feq620jokgd6
         BmPw==
X-Forwarded-Encrypted: i=1; AL+hErEwUUO5fC3XdteyqKXOF9ZqCCNuYoJyNx0nOgjF9hXg4aZIOrxBFq4caT13E2FZohLAwNcXKUP2ZAmV8fY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzKHv2F64eWVqrD0JLG0CloWsnLskGiABsr1oZ4w8VECI2clF8
	dUMNA60T8GWgfmtuoveYil3XwD5vvo7PQUkYqxL3Rs7wC0wCXOKBzTty
X-Gm-Gg: AZFdTZffecRniS92FHo4refXGuPQjsufwOttX78q8Blol37omIqtZa+8Nie1/62chAy
	Z6pO1ZQnxFSUlJHUH/HxOd3asvmolc+FDJU2+43FMent/xjudiM/z4DM9fvzrzMn7Lm4tqIyD8c
	XwRzf7LsZsy6UWHGCip70Nl32rB7LVPxUoUCAJzIkT71B4cqMyLEiEnGiVMPM6jsQmEtZZ3YGcL
	OJ0F+U8fx32KQgdVjnQBCL+2xYCvAO9qL9NvLfgS1ZJ0FjXRFQG6WBJAAGB3XXrHYulaCbyWucF
	yHHHJkl9Nye5rG1H7TBtFZvyK+V5jTMdeQtQTAaDz7vcI/ubfFFUlYxR2E5NCe4rbA6okQFgtWx
	tSmDD7w+IibNKV4SkYXsNq0peJAOE7dng4Ig1S/cKCSCLJyDQuJLFHCO9CUr0JFA8nPNfxnIl0W
	xxxzHzu8aZFgczf0Q/R0EieASW9oOQpgW8F9TNN6owU2lDOWUUxZESqvkeNyEE5ABXNjQH3PaqT
	gG6VHqw8/SUuEx7RyLeTrMXQLcQVc42pTQKkP3kdJ8ti76uBz2H20S7P0fWm6KiEt7Oc2rQWmLw
	14BnDEV0S574t1PpSQPtv5tFRnFCmO7VR+ZsKCqBDqV9cb07V6LMqvDZhP8YDpZv3s8l5CgZh6P
	W6WvBiFcvmDWfm3EQQDz0VrGG+PWXDLYQe99Z+NNUBuwjtugbqqufGpyQLp5FeOqbUGgexQHQKs
	hEW1KdqpKtIOtTGurJ/R3hncWgx5e9LV4=
X-Received: by 2002:a5d:5f51:0:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4f00dbfd874mr12061825f8f.24.1798063639150;
        Wed, 23 Dec 2026 14:07:19 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:1eaa:9091:77c5:f9bb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6743205f8f.29.2026.12.23.14.07.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:07:18 -0800 (PST)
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
Subject: [PATCH 2/7] arm64: dts: renesas: rzt2h-n2h-evk: Separate ETHSS mode 6 setup
Date: Wed, 23 Dec 2026 22:07:04 +0000
Message-ID: <20261223220709.169970-3-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261223220709.169970-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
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
 .../dts/renesas/r9a09g077m44-rzt2h-evk.dts    |  2 +
 .../dts/renesas/r9a09g087m44-rzn2h-evk.dts    |  2 +
 .../dts/renesas/rzt2h-n2h-evk-common.dtsi     | 70 ---------------
 .../renesas/rzt2h-n2h-evk-ethss-mode6.dtsi    | 85 +++++++++++++++++++
 4 files changed, 89 insertions(+), 70 deletions(-)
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
index 000000000000..3a66b7d95de2
--- /dev/null
+++ b/arch/arm64/boot/dts/renesas/rzt2h-n2h-evk-ethss-mode6.dtsi
@@ -0,0 +1,85 @@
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
+#include <dt-bindings/pinctrl/renesas,r9a09g077-pinctrl.h>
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

