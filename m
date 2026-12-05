Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472928;
	b=UAWyY7YSRRo3oDxJL+SwT2zx7Kbe4Ue5GT6Igvk3aZfoMOxGdonBjyVvK4xzRUL2Sku3
	 CUuovDNNN579GeTRrIYrTk+7Brfwe+xd+cf0OhbHGhNWEszQJHiJWPN9JFTYsSdTH39WO
	 Fr51IpCPKGohuQpTtxrcnxkoRkWfUeQ3JB8Lc4eZ4lUSA18H3RUOQP+QGRnv+kZu3Wx6I
	 UA5dZYz4vkxd7kUVvVJLEdSaNRDl+4oDZKo5CIulSJnfZD15RPVVg9qDslgTs2u+KVUV2
	 Uukt/NlyCOsxB3ecxI+YLRizk6uuwJXQMmlrEYqfNhYuctFTSmrIDFnZaYZ+CyxWMYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+KcGILtRlMROPKfDFFXprrPmFS+3ISROsxIl70rpu8c=;
	b=AMdp6cXe++RYO0vE18i29yYYawXpb1DK0TiFhlo/jGispYB84AIa3P4ht7RCBUcDDx7N
	 /Dql8t4BEhqFPJgyJeflOYzfludE9rC4HPbpoyz5QMasoDnp3g6XbL5odLIDyfuDKpW+C
	 LHGkflQsuLHgqocZphsEbCaxxB2Y6OxxIyAtPF+yZsCktBh1+YmYVujqEl2tIMO+xVqw9
	 rL4smItg10w7mUP92wxCvWH0zVPTqI0NsSt6PRtOFItXZ2zU0C65Eg2nlEofm2sZRGeJY
	 0o2EFygta1uuf3/dCrklLb9s5JY7yslBnAvhdALUM4kxx9wccOu2C5t7oyoPChsV0jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZH9+eyF;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D73FB606A333
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D73FB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZH9+eyF
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso1166854a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796472927; x=1797077727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KcGILtRlMROPKfDFFXprrPmFS+3ISROsxIl70rpu8c=;
        b=CZH9+eyFogCEt/NZ12xmf+gLSTOdZh0OD5rfK/9jzpvQR7fG6U2YNhS7hgyB9Frt1m
         Q+LWjJ7XeXA01hx8bgV9CVcB99nDoxgaEIiQR+Wdxp6HpOOwlpNSRIzfzRXdVqU3/OBR
         4GopFWvcM/8IXa4y50lM6lj6t6OjOn5ztRnKjsora6HvRg5CJ7hGg0uLOQtgy0qdlSAj
         xMpVcpDJrRNOfQg4LmMBG22xxKWdBialR01zYMU9ufWf1OdybAmwQCuCT+NcGMYfQu1e
         +4d/I3vbXgPST2OoYwYkmEVU0rlQ0hALLZiVsPEE+1k5I9dzw2hZr/u4rmijJo52ejHO
         n3tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796472927; x=1797077727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+KcGILtRlMROPKfDFFXprrPmFS+3ISROsxIl70rpu8c=;
        b=dtuju/T2XfAZRN3mwxtqVad4iS4h1kx6U9PeV/kQwe8NbO+HCyE6r9aCUhW0AMw6eR
         3GeTfuevgr/65XrRSwayUHsy8H/OkAe9g9ADacc2eaSdMAA1DISDe+/xWphuoDKl1I7Q
         0OTRzIiJ0UmKJHrTu9Lb/kisbr0trBr6r/4CHtCkDJqiQk04PfNjyRTpLrEqjI39aJ0p
         adYM/aMyV9HmKYtPvNdjjsmusgvMEw/4ZqVvYXpxcYWmWLHEFzl+lvIe+QiaHYgqHwy5
         rlWWcP6SXUXVw0XaL+6wZxZ2x2cJe8rs/v/Q2O5YQ4jO0CQMoshildeDSCoat/wiXqh/
         vyxg==
X-Forwarded-Encrypted: i=1; AL+hErGVZvWNqRMgQbf1jCaWlJkAfZbwSDKAkxdpnZApqtfLB3YFZu5k+ZvOhgZ9Tj7adVGA+DWcZTZtWEZUv1k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pUBnsCgA4Pjerfoo2yqlvhkNuTxoVt12mFDmdf+I9Fa515LnH
	2Kg1xNmrUFh1MNw41h4zI6ImJKFur51KGhoZp/hV0T56DBAheN3sP71N
X-Gm-Gg: AZFdTZfFJdo+TfAtNV6dztiypsk+GxjF4XDCt87PJbh0qPKUOfRrSSamLzSv5zWbfXi
	NWxlKRNFH7ReZ4vk2in+pk4AKChbGIUCY8ItoG9ZY/Z/c3eF8iCQGtkbZQffcChXoDduhO49ea/
	fZ/ijNblrvmZOmPAOgoubF3clrOeSIZN1svbpaAnUA/zh2csD9rKQ0dC/8LY366x0E5AsfNTnlx
	WT/KyE/GAHCrwtLQwv2ng6sWNtYcjrEglE2EdrTiNfoQRHjrtdFeixtC/J/xtO056crd4CnVSHp
	9sBKmlaKt0v0XWAjL6YlJ/wMEBooC57nyX3AWbTAPzAQsYmBsRl6hkcqZOCIlLkq6dA6057aQmS
	uo4Lm5PdKjqGDDUCji7C/JDxn1eSVGqmhYINGy9Jy9j3s1iUFD82PMnBhxYNYtiiPOgw+b1g5Gv
	080Z34yRKIIVkNfjdl8DGapYKnfvoTMdkenT3ASTp8LyJ8Yj0YgZT+mmlou64rgcouEEXSqDnxB
	eaiWiGztr4NKosgELCbcl/nmVg1mHJTTHUqpXiS6q2o2+FcyyBKXxXwMQMCpgZwgYg7UE5CrYgJ
	FEh0AswIVwr1NJy5tGRF+SRsebXk//0XGw1bAmo=
X-Received: by 2002:a05:6a21:691:b0:40a:56b8:2555 with SMTP id adf61e73a8af0-41561b36c70mr5279045637.40.1796472927284;
        Sat, 05 Dec 2026 04:15:27 -0800 (PST)
Received: from arch.localdomain ([152.175.35.13])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm2769609a12.26.2026.12.05.04.15.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 04:15:25 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 3/3] arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1
Date: Sat,  5 Dec 2026 20:15:07 +0800
Message-ID: <20261205121507.52434-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261205121507.52434-1-jerrysteve1101@gmail.com>
References: <20261205121507.52434-1-jerrysteve1101@gmail.com>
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

Add a device tree for the BeikeYun P1, an RK3328 based set-top box from
Meibeike.

The device tree is based on unifreq's out-of-tree Linux v6.18 device
tree:

https://github.com/unifreq/linux-6.18.y/blob/main/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-1296mhz.dts

It has been reworked to follow the mainline bindings and conventions.

Hardware description:

- SoC: RK3328 (no PMIC)
- RAM: 1G DDR3L
- Storage: 8G eMMC
- Gigabit Ethernet port
- HDMI port
- USB 3.0 via a GL3520 4-port USB hub
- USB 2.0 OTG
- Two GPIO LEDs

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 257 ++++++++++++++++++
 1 file changed, 257 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

diff --git a/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
new file mode 100644
index 000000000000..db4f51b5708f
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
@@ -0,0 +1,257 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+// Copyright (C) 2026 unifreq
+// Copyright (C) 2026 Jun Yan <jerrysteve1101@gmail.com>
+
+/dts-v1/;
+
+#include <dt-bindings/leds/common.h>
+#include "rk3328.dtsi"
+
+/ {
+	model = "BeikeYun P1";
+	compatible = "meibeike,beikeyun-p1", "rockchip,rk3328";
+
+	aliases {
+		mmc0 = &emmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:1500000n8";
+	};
+
+	gmac_clkin: external-gmac-clock {
+		compatible = "fixed-clock";
+		clock-frequency = <125000000>;
+		clock-output-names = "gmac_clkin";
+		#clock-cells = <0>;
+	};
+
+	leds {
+		compatible = "gpio-leds";
+
+		led-0 {
+			color = <LED_COLOR_ID_RED>;
+			function = LED_FUNCTION_DISK_ACTIVITY;
+			gpios = <&gpio2 RK_PD2 GPIO_ACTIVE_HIGH>;
+			linux,default-trigger = "mmc0";
+		};
+
+		led-1 {
+			color = <LED_COLOR_ID_WHITE>;
+			function = LED_FUNCTION_STATUS;
+			gpios = <&gpio2 RK_PC7 GPIO_ACTIVE_HIGH>;
+			default-state = "on";
+		};
+	};
+
+	vcc_sys_12v: vcc-sys-12v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_sys_12v";
+		regulator-min-microvolt = <12000000>;
+		regulator-max-microvolt = <12000000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vcc_sys_5v: vcc-sys-5v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_sys_5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vcc_sys_12v>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vccio_1v8: vccio-1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "vccio_1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		regulator-always-on;
+	};
+
+	vccio_3v3: vccio-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vccio_3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
+
+	vdd_arm: vdd-arm {
+		compatible = "pwm-regulator";
+		pwms = <&pwm0 0 5000 1>;
+		regulator-name = "vcc_arm";
+		regulator-min-microvolt = <950000>;
+		regulator-max-microvolt = <1400000>;
+		regulator-settling-time-up-us = <250>;
+		regulator-ramp-delay = <12500>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd_logic: vdd-logic {
+		compatible = "pwm-regulator";
+		pwms = <&pwm1 0 5000 1>;
+		regulator-name = "vcc_log";
+		regulator-min-microvolt = <900000>;
+		regulator-max-microvolt = <1300000>;
+		regulator-settling-time-up-us = <250>;
+		regulator-ramp-delay = <12500>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+};
+
+&cpu0 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu1 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu2 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&cpu3 {
+	cpu-supply = <&vdd_arm>;
+};
+
+&emmc {
+	bus-width = <8>;
+	max-frequency = <150000000>;
+	cap-mmc-highspeed;
+	mmc-hs200-1_8v;
+	non-removable;
+	pinctrl-names = "default";
+	pinctrl-0 = <&emmc_clk>, <&emmc_cmd>, <&emmc_bus8>;
+	vmmc-supply = <&vccio_3v3>;
+	vqmmc-supply = <&vccio_1v8>;
+	status = "okay";
+};
+
+&gmac2io {
+	assigned-clocks = <&cru SCLK_MAC2IO>, <&cru SCLK_MAC2IO_EXT>;
+	assigned-clock-parents = <&gmac_clkin>, <&gmac_clkin>;
+	clock_in_out = "input";
+	phy-handle = <&rtl8211f>;
+	phy-supply = <&vccio_3v3>;
+	/* TX and RX delays are applied by the MAC, see tx_delay/rx_delay. */
+	phy-mode = "rgmii";
+	pinctrl-names = "default";
+	pinctrl-0 = <&rgmiim1_pins>;
+	snps,aal;
+	snps,pbl = <0x4>;
+	tx_delay = <0x26>;
+	rx_delay = <0x11>;
+	status = "okay";
+
+	mdio {
+		compatible = "snps,dwmac-mdio";
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		rtl8211f: ethernet-phy@0 {
+			reg = <0>;
+			reset-assert-us = <30000>;
+			reset-deassert-us = <50000>;
+			reset-gpios = <&gpio2 RK_PC1 GPIO_ACTIVE_LOW>;
+		};
+	};
+};
+
+&gpu {
+	mali-supply = <&vdd_logic>;
+};
+
+&hdmi {
+	status = "okay";
+};
+
+&hdmi_sound {
+	status = "okay";
+};
+
+&hdmiphy {
+	status = "okay";
+};
+
+&i2s0 {
+	status = "okay";
+};
+
+&io_domains {
+	vccio1-supply = <&vccio_3v3>;
+	vccio2-supply = <&vccio_1v8>;
+	vccio3-supply = <&vccio_3v3>;
+	vccio4-supply = <&vccio_1v8>;
+	vccio5-supply = <&vccio_3v3>;
+	vccio6-supply = <&vccio_3v3>;
+	pmuio-supply = <&vccio_3v3>;
+	status = "okay";
+};
+
+&pwm0 {
+	status = "okay";
+};
+
+&pwm1 {
+	status = "okay";
+};
+
+&tsadc {
+	rockchip,hw-tshut-mode = <0>;
+	rockchip,hw-tshut-polarity = <0>;
+	status = "okay";
+};
+
+&uart2 {
+	status = "okay";
+};
+
+&u2phy {
+	status = "okay";
+};
+
+&u2phy_host {
+	status = "okay";
+};
+
+&u2phy_otg {
+	status = "okay";
+};
+
+/*
+ * The OTG port is routed to through-holes on the board and is used
+ * for factory firmware download, so keep it in peripheral mode.
+ */
+&usb20_otg {
+	dr_mode = "peripheral";
+	status = "okay";
+};
+
+&usb_host0_ehci {
+	status = "okay";
+};
+
+&usb_host0_ohci {
+	status = "okay";
+};
+
+/* A Genesys Logic GL3520 4-port USB 3.0 hub is connected to this port. */
+&usbdrd3 {
+	dr_mode = "host";
+	status = "okay";
+};
+
+&vop {
+	status = "okay";
+};
+
+&vop_mmu {
+	status = "okay";
+};
