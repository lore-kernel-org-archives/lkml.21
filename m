Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826038;
	b=fdPIifVBVCQ1M1YTFTZqsapTRGhXZPkXYKpuPbOKNTbW7zOqv9OjD2k3F/03ih/JM1zL
	 hHrCZ0W5+0RkgHdUuH2nKpM5hXxXUf5nSt71kUL3dH0D0Ejj86xgTnB1gwzCiLTFyP2Kk
	 RJIYjatohIyjNgLoTTq9DV0ofIecZbtmadc1c3J5CxW/dsk5NjEi/BU/5ylk4Y0PDYE72
	 fqJqGOzJdEIMAZTDLuLCSTUCrWwda+AvJxZsQexqCp2n8LkvCCn0oN3M86uSPvSpU2+uJ
	 Amc9Apr+znyJXOzU8GMmsQwoEj8erI97tHLGekgngmgldWIddc8cXddbf3EDTe+MmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FQuVevpfidxdhAlAg4lbzR4N4D1oOfkZiFMZqErNvm0=;
	b=OW1znMhabHRP1iW47qlL3YbPCEPzZFwEs8WWi8RXvYULJZFOLpOytJ/EFGAQ13uSpT7Q
	 SlBAkCP3za/1I2MbsSAFsc56UQm4uRFxhOb8oUiE+iKGY1T97v2Bxx1laPm1ClSbiHcio
	 HkWi+wFzUGOIKjFL/8A+oF9mNHhiC0APuPl0G6Ri7vmL/OKpNxfXMzwt3/3DPp72XCzWW
	 asnilQQXBU5/zjsQolA5laTVrfCXrx1dflu1BTX+GLkn1L10UJybwgsBntqEcwN7eSBRb
	 uKaUIPYK4KcPP5fxOeylGM9bnBUEL7DPwR8wD1tuPeE6UYpVAtEtnoaO/Vfstnq0W0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY9ioGWP;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F5B60A2604
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2F5B60A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lY9ioGWP
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso496584a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826037; x=1797430837; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FQuVevpfidxdhAlAg4lbzR4N4D1oOfkZiFMZqErNvm0=;
        b=lY9ioGWPI1aQxYbQRa+qf3Xhz+1arYR9JPI8uLst3H7UFQFbs1wIp4B72LOknzZwpU
         yf78b7IMj/ux3cAAnIgCFFNcMhidfrSY+TYsmEqrKs1rbl7b/PZHPZ+8dcOCvQbXZEpT
         U676lqzMvlC1cSEauwJg7aVRjuBlhnA3gDchVbvarJh+xKXUMnRNBx4EWl5O5R7frMsG
         TInTQjw6KhCJuXAFDLej/nsOriB3UHdhpzbP/vfSmkPILK1vEvJ/kKQ1T5+VmHhyxfwD
         agiRLb+EXNw0ZMH8+O58ORmVXRo/E9mPmfPFoKlNnuJqpkwWQqG8VsaEgxia78rN2k1E
         8HbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826037; x=1797430837;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FQuVevpfidxdhAlAg4lbzR4N4D1oOfkZiFMZqErNvm0=;
        b=jppz310DRurNcBWOfypZEsNs0KblBJl1/lu0Rg5K1klkCHSXxF9OUVOz3L1Z4eyaMt
         YlueGkc7FNTGNKzWWA61RRcyTgVSb9rk4n+YwD/pfRoVPoURQ0AoGlepc68Obr0DHhYY
         Br1QoconBmN3v+NTucMlV+pCEaGi/6b2VFqPY0yrX9PToVmo/rxbVBARV1GXC2EXKMEA
         X0Mw0G0JnkM9ensVKrtvGiu4KkleQBtmuiHMT6L7sYsvnS3fBIEvullNlVN7wUNERqkd
         A7N2HvsuFnkM5gj3lN5+8PCkwI6NPGR9LVuk0qLpIfetgHA5f27d7jJzvi3ocXMHWdID
         op5w==
X-Forwarded-Encrypted: i=1; AL+hErFjRhoe8UvlUqRLK58o3quewJlTUy87NcIZV9fJGGF9Vn5s9WBI38Cgo9Ba6pmkKE17vJqbks6MtA8MJKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBRwfmMM6dZKSypv31VDcWEyU9VjrTcKS2hOzq5lzEa/ddmArX
	BSWg5FY4WE2f8sGVgfzaf5AIyRqKhZvyG3zq9A3P4ZT5lDIfFsPerXRV
X-Gm-Gg: AZFdTZcIArgw66iKCeqBnXadH8ido2XsjhWXuf3PiiGM9rAYVtkm+M6fYGfMl7I+Oo9
	WumcZztRUCy5coE1Hjn9Mg+G7YpDjdpESz5CPWDxamoAZYByrN5TYFmso8AEJ5xH61hFrqrHizO
	0vVm5ViEEdmR5fMJ6Raywl37pdL3GrH6KIjdk/tWWtlEzyXOmtZWLbI1VYPkQR9see6W+Y9D74G
	RfNfTH12XFRKKaZGv8int2AHv4phzOK6S0MveioAmeK+uUnrJMgfpWJhSn/21Yb4hMkwhLzZDe5
	h29UU8mTisvq0tSgfudY0DMrvw0E1mV0BPmj7+l1d82mzLWGW2zrxlerkS8Y6jLG5VWztvhCNj3
	gvisG32aXM+Lv1O8Fn/3BWNRcuj2ZMClx0fk99l7QoXSuPINo95/CuQPrvhFQkAY2mgDIE6Ms00
	lu5s/BQreOSCb1vKRa8LeA2vA56JbqWkXvmv2FT5Ydw83yLs9LAEfrKaJfhtUcziNcQ/N1jWpQh
	5OFUvItTXTYEHA7ytYYBxcj9fxX49cMoE9gIak3yaFJfvvmFEtfaPxhSmgY9ryssnFwjwIYu3hD
	AdSW/wFfEgOvP25OtchwJYcgb0kImQT1ODOteqgHzwKaxVTMri5ld4mSDupD1vmP/MZEYcJfKB9
	xA1W8ywEgGtXa1w==
X-Received: by 2002:a17:90b:1f8b:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b86f0efc93mr3278371a91.7.1796826036994;
        Wed, 09 Dec 2026 06:20:36 -0800 (PST)
Received: from arch.localdomain (ec2-95-41-72-88.ap-east-1.compute.amazonaws.com. [95.41.72.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884cbb83dsm2353790a91.13.2026.12.09.06.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:36 -0800 (PST)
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
Subject: [PATCH v4 3/3] arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1
Date: Wed,  9 Dec 2026 22:20:15 +0800
Message-ID: <20261209142015.722249-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142015.722249-1-jerrysteve1101@gmail.com>
References: <20261209142015.722249-1-jerrysteve1101@gmail.com>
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
