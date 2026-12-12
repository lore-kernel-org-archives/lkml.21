Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064011;
	b=ZI8hSa7R4HoKCbj+yhA9QOojIsPNg1Rybizgp2y0iPLQbONcr2D5mE1hfMUlGCliAs3k
	 2yKPXqRjxUb5Tk+7n7OcyhIafZRExrkf24Us71JAyJGVl2xfMfdC+anoz/kPlGhfYeadF
	 g2HB++KXY0sY+xR70IclE6M4cJpmz5+enl0bTZimSiELKv01gzJLsSliPppMWIn6IDjlf
	 sFoCC30l6hLUU60Q6WIkxQbYB74V9SgNP35tyCh4zUpkesBRZ3yR/fvtTHO1wU63J0MHm
	 d09kJ7VuxftebMVgPPGRDJgsA+bEuVk94cQdyy/Of3dCrj1Y9r90shHxox4wh57mEhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m+S6+j0ELd3QzbBgA6DXTkPp4+zUx8Fxl7cGIi7uqw0=;
	b=grQki/Ss04tdfh74Kmnmn5CwwMR4opiRu8KZoUckHdwgHKfjKrUqQn0W2i8J/kLATLk5
	 rjWv1wS7fb1pC5oGfhaU69MkMkJw7xWaBsUqUQyzThmDPt5ujFiZus3Oi7Bl+v2gonckh
	 dfUqWHsORfLOZPxsjgjA4bpokaXsTLN9zIeuzRCC1Es4WG7jl5a22b9/smJiy/6Mgh8yQ
	 czBi4fLf7BE/6hffDpDXKSlGjM2TzKXAVUiNIMwXotLEv+Dej8UtNLhQUndJ9upJeKTih
	 ggy0JfbZCjVI64Q+2NBASbWlSzzWRezfCwosoEjaO3W3c7hDhMA8HBtBNdmWd5NUkIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTGZ0Q5H;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A02606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 08:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A02606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bTGZ0Q5H
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce12f7fb764so706547a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 00:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797064011; x=1797668811; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m+S6+j0ELd3QzbBgA6DXTkPp4+zUx8Fxl7cGIi7uqw0=;
        b=bTGZ0Q5H/2FtWEAnBvUK2QEEJzZMVANMSoxMTrtoQdB4P2+UU0nXEv6r0Y/Mnw5CF+
         qAKYYM68yLNV7PEcldnBo97pWauggeZd6UghV5XDUCH371Xtj2hFiFrFNpJNxpO2+hVt
         VKTiHh7q/DNcRLsYtJfqbH+uqjl9VLNo79S9TlG8THrQ2Wfc4kpKORhJjf9H/4it2fk5
         /w/ooVvFDM6BHbxPMmx2Hq2hkbgNwUK3smkU8WaJePpatxmv4b0iSKXOBdJbukLb2gGe
         R0CaT3WPVDs0Vc676uUAP/ecCgAJC0iJSRlV0paGkJBkUOgMWMWPJ9Tks7FB6ZlrwTGp
         kgtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064011; x=1797668811;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=m+S6+j0ELd3QzbBgA6DXTkPp4+zUx8Fxl7cGIi7uqw0=;
        b=uPqJIwil65fhQddITIb2uDR3xY8vnQT8SlWhx6yPxK0b5sMOvMjpNmm5xi65Jyuxfk
         whMlpNof7coY98UdIXysNrQdV/axNXfXdls0ih5Gvv3Q56AoVTAVcres11B12sjymJRv
         wSKSnReovvzmSVrGHcem5QmETRPQdMbFmKNsCWUEKpGPugwXNdTzBNXSNefV5OVbpiOM
         /3p4jO+xhSo4LbIgf8vvUffpjhAI2xp314/mueq1rHrryZWeOhAoQ5e+yS4c/b/u+KVC
         9BpqHF9kGIdE0YXPbwWxC3gzeQw3b1Y+obShjuivk/ugQK7qnd7Hl+NIUH1a4dryWMLx
         hEoQ==
X-Forwarded-Encrypted: i=1; AL+hErHz+twSy/baHAqHYyryu3YAtzqnZDE/6FdwjWeDzv6iGeyFB8WXzycROq97oLGeAjAZpNg2oJWEdpRAtD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQgO+tyZR9zNTr5pw4UwQdls/ufsuSDqZ+kC0i4XXaD88NgPtE
	MX6omoO+II8Kg7vQx/56yyLzQJdsHML7hVxYVLYHhHVl0azMQCybxcz8
X-Gm-Gg: AZFdTZe8u9DFefrifWI9rgrfcVn9cH/rSEw2Pcyd04mD9F5zR1SX3JQzitAeuFnPfGC
	iDWJd0mTijbZZcTJHpH96KXcDF30AaTHiyzjuCmfS1es6hG6TAVnZU5oyyaxsFxzFjWtrtbyt5I
	EvEbPWCKEQ36GbOihCCoYFPuQIzNbV5lciSn29uJKtdHLWjQX2K/jTQkDxxEDTuYoRCPFUiReJW
	8fPUNIQnngnNrgbYxbMcEQsxJSaXu8TjccPzn2hAZxI6UJe/7eXnBV49oaNuhk4eCTxKF+7rcVd
	gmYDQPZxPHOx3+Vs4C6Z31tYblMUSbtVKhZNzM2wPoIYPk5GVepCyBIv9CZ6IC2uEF4xYOuKdx0
	g0J481cb3up1QBi28hQr9wGVQ0JeEOpvG+6CJYFqxwY1KXVLqx+bAieFNXbz6CWgHJvrJWm/zYk
	5SYKLEJXPJg609kegpgI/S+HoHkX0k8wN63kFSac6762XE6IbHFX7yrd1c8SWkdE2Sp6spsfNTf
	AYxMlJjwpymyp5O0WHPF1XE2RKyyLf9C8tcBm+2TTYXonD5g76dVgnzFs0CPomne94/OU3IT9Ce
	zdH4ojBf/s69iYh91V863hlD5uy8dq2s1T6TwD+8iR0FRE/G+Ci7Y82mqz+INu6NsS/Y8L1ubJJ
	WhtvRmLDzwmNWja/cd2o=
X-Received: by 2002:a17:90b:35d0:b0:3ac:8af9:4a6a with SMTP id 98e67ed59e1d1-3b8e06d4b5amr872429a91.42.1797064009057;
        Sat, 12 Dec 2026 00:26:49 -0800 (PST)
Received: from arch.localdomain (ec2-18-162-110-22.ap-east-1.compute.amazonaws.com. [18.162.110.22])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm4125160a91.2.2026.12.12.00.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 00:26:48 -0800 (PST)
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
Subject: [PATCH v5 3/3] arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1
Date: Sat, 12 Dec 2026 16:26:29 +0800
Message-ID: <20261212082629.81478-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212082629.81478-1-jerrysteve1101@gmail.com>
References: <20261212082629.81478-1-jerrysteve1101@gmail.com>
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
 arch/arm64/boot/dts/rockchip/Makefile         |   1 +
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 256 ++++++++++++++++++
 2 files changed, 257 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 175c788e698a..e8d698a46b3e 100644
--- a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/Makefile
@@ -28,6 +28,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go2.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go2-v11.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3326-odroid-go3.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-a1.dtb
+dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-beikeyun-p1.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-evb.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-nanopi-r2c.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) += rk3328-nanopi-r2c-plus.dtb
diff --git a/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
new file mode 100644
index 000000000000..3b741b6e1e55
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
@@ -0,0 +1,256 @@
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
+		ethernet0 = &gmac2io;
+		mmc0 = &emmc;
+	};
+
+	chosen {
+		stdout-path = "serial2:1500000n8";
+	};
+
+	gmac_clkin: clock-125m {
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
+	vcc_sys_12v: regulator-12v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_sys_12v";
+		regulator-min-microvolt = <12000000>;
+		regulator-max-microvolt = <12000000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vcc_sys_5v: regulator-5v {
+		compatible = "regulator-fixed";
+		regulator-name = "vcc_sys_5v";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		vin-supply = <&vcc_sys_12v>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vccio_1v8: regulator-1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "vccio_1v8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vcc_sys_5v>;
+		regulator-always-on;
+	};
+
+	vccio_3v3: regulator-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "vccio_3v3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&vcc_sys_5v>;
+		regulator-always-on;
+	};
+
+	vdd_arm: regulator-vdd-arm {
+		compatible = "pwm-regulator";
+		pwms = <&pwm0 0 5000 1>;
+		regulator-name = "vcc_arm";
+		regulator-min-microvolt = <950000>;
+		regulator-max-microvolt = <1400000>;
+		regulator-settling-time-up-us = <250>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
+	vdd_logic: regulator-vdd-logic {
+		compatible = "pwm-regulator";
+		pwms = <&pwm1 0 5000 1>;
+		regulator-name = "vcc_log";
+		regulator-min-microvolt = <900000>;
+		regulator-max-microvolt = <1300000>;
+		regulator-settling-time-up-us = <250>;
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
+			compatible = "ethernet-phy-id001c.c916";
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
