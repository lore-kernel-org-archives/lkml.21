Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647737;
	b=WAP2RLaMv1gMEGi7o8sXWINpJGGRmg7EwpMCSqDNavBZi0ZBZpXtcoa3nj4zV4gewf9+
	 CFokfJOZL/F/07kjLm9C7vTmhzgeUECr2wp30aqUmmegFmEq4ReaqNIOUkdsdywCdBsrD
	 ORdp6HuzPkUWHHi2bNVVZtbL+MB11Q7HVuepVFFhGjB2aZM0bs9PW25SPQ4Qd24buIjmO
	 YlMc6QJjWx8wPKMhJjrm8pwA74PITvfXQZBsjRR8W6vymL2a47SY+KeYSagOYgG+aha9x
	 FpH6ilHv16UMcXyyPThEcRcyLgeRlHRbh3tfPPRfked3S7Syq5V0TL3/90Lk5IKFeGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FQuVevpfidxdhAlAg4lbzR4N4D1oOfkZiFMZqErNvm0=;
	b=0u/HuNPkTdJN82T5Eku9xGqHS95sk6/hzSPRCOPB7m7VwozJZdzUgt7oRPZ+lOLq5vCm
	 jznRWrRbRSZ3Rzqc+44pupUqPZ8mIOl6Mn9HtSgUTHJIg8MOe250oPxzipwQszs95oQZe
	 iAFp8Cgyb8Us9kQ5kp/FditHfWiXZaytvG8sVpcQzyzTYbaRRZJwooIO8MNCRtvXGyfvE
	 bx4V5JrwgkWfsSE6SFSwLcOZNTmdrGdzWvfg7O6kiCGt9RFfZL/yWGXXurE9vxdVwidFU
	 na3Srp6kAfByg1mSZHvH05wsyi1U0T1lApQC8dyWS89ZvU0qc51Uz/F2fbzoalabXzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfvdXKNV;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343A9606B289
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 343A9606B289
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HfvdXKNV
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1815084a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647736; x=1797252536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQuVevpfidxdhAlAg4lbzR4N4D1oOfkZiFMZqErNvm0=;
        b=HfvdXKNVtHezmCPETXlwP3lVb4iU49VotnlbQeTnTpx6X7G+M1KvuqGNaFthAqpVUV
         eW3cC7YTknjif5YiCLCn0O5G729PIH0WmBcTQbmL0fAr+u+8XgUN6/k+Nsku3Z2l+Wvc
         A7VaDulRyIvPxgD/xWJ5lScgGdz21QKB6Lm88bJW8Gv8l7ki2a5CQz9JSYOyfU5RWQVb
         GQ6oyA53dDFg0+wmS75D8zoOC1ez2Ban6FFX66kbU4QeDAbvzbIwi6wGXX5ZfRhLKDNt
         EF5m1atr+52cMdJcsT5yjp1JfAz8RZWPp4yxy/5IYj207O2I5CIVvJaMAUSj6h5yB1kr
         opuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647736; x=1797252536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FQuVevpfidxdhAlAg4lbzR4N4D1oOfkZiFMZqErNvm0=;
        b=ouCKu9VUXBaw045dVivWkFaUZMUksWT3WFYdNmJpFhQwR/F0AdSlnGH6pCB9Nxglq8
         KvrWbf5wxfMolVJ1wLQYE1DFkZTwnm3qW9ByYN6QTv19viAHCLsZuGAfj+VpuAYt8CIn
         9k9MFGCWId5yCmcjdlJAfNqf4StkRAn0pxM6qT3EYnbSX7fbPktekghst7WBAOedVmRV
         HIsCuA/EALKjzSMCD1y6itsZYPxLJBvNtoxvOD8aDJMEdQ4wDVqu2ipybnmoD6/fotVU
         Py6VZA7bj4khKt89MQLcy98FfpOHdTQL9Scf2XqeQfblZPSfbKl72ZFxbley++NYQk4p
         dHFA==
X-Forwarded-Encrypted: i=1; AL+hErFD8Zzlj45L3ASFamUVd0W01k60KcPo7GxAEZIT3yMgnCgCEJuywUYat4RjIWqCsVCM+0BrV5rphyXPEhA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdhg1PiQU2q+xneP6kIMWdOuPbqbwv7f/xH22wYcbtQuVEYjjV
	VSS1QWpaL2sbQ0csKRUy+WMo36XGwS8LW9jMvf6kkdCRBAoVnbRtkr/GSCU8ug==
X-Gm-Gg: AZFdTZdQ0GXf8U2+cyVrQNDCaAkkbo0rM0v1RUueWQR3pm8C4lmjYFcLbAGuoW2i0Cx
	C9nEJxKYyrXG/w83dHVKP9OpTPkRmWjJviAXDjBcjoEIPGv4mTNEg8QROhB+gS1t3UiacJxwEyx
	qGv3kfBdBlZV1R1UHD7yp4VMAJUKuY6a5pED2dUqG4d9IJLJpn5tvU9pm5GOzpUNhSoli6YDNAP
	mv5tLTGuACt1OQE5DuQ4PQWdkxphYbgbvrxBYSnlFAeGS8m+ZhWpoYk1C+BBSa/p3J8b0zrzjtU
	tmu4HKSYJvdfNdsM+gKfQj4UAEUxz4IW4x5StB5i2wVDd7MbbznxfTwRVzKz+tAzPi4nxhpaQwP
	iMjzib0GY0Z+oPCeR+WJv8ga8YY98Rg9LKV875Jd2Mrf2hbPPs1x6XmkN+uiiXrZJrF+jnaQ2H9
	HHT2EquoeEsc9OsBgkArX7+W9pIzijt2wty8eaEx1uLWof+O2NGqMMH4FqRizXmvS80eIR91ugI
	Wa+18i3FF5uQJb22US7Fadsp1UeoENGbLrdpUSXf12xlA6jHud1N2X67dEoQX7UwPkWdFAA9gc3
	+Sh6tzP5k65WKreVpkjVQRr3KZOemxx8x2RoSFY=
X-Received: by 2002:a17:90b:1dc3:b0:3ac:7a5f:2cee with SMTP id 98e67ed59e1d1-3b5cbce918fmr8965519a91.39.1796647736332;
        Mon, 07 Dec 2026 04:48:56 -0800 (PST)
Received: from arch.localdomain ([152.175.35.92])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128bf1f0sm5925705b3a.22.2026.12.07.04.48.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:48:55 -0800 (PST)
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
Subject: [PATCH v3 3/3] arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1
Date: Mon,  7 Dec 2026 20:48:38 +0800
Message-ID: <20261207124838.434594-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207124838.434594-1-jerrysteve1101@gmail.com>
References: <20261207124838.434594-1-jerrysteve1101@gmail.com>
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
 .../boot/dts/rockchip/rk3328-beikeyun-p1.dts  | 258 ++++++++++++++++++
 2 files changed, 259 insertions(+)
 create mode 100644 arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/rockchip/Makefile
index 9cbe2730e116..346700d2ff9d 100644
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
index 000000000000..e047be8ee8af
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip/rk3328-beikeyun-p1.dts
@@ -0,0 +1,258 @@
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
