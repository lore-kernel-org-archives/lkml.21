Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528767;
	b=ElWI0HnNbOvHua94axQ66GdTypITTf8B64p15rh9FadLa6oxXw2KDjQY0QM8FiiS4tik
	 lyKW8afo2UAbFHykACberCYVR9Rc5NgMT+rza1YhjpJzJWZlTVCvvdYpDXoiULH5dV4hx
	 bQW4yS/n8H8YfaHyUq4IBLvZX4mscyHKs7WkTryXHhZ25lCJqUOSZMjbE1/4j4ktCPAla
	 1ve87CmmsIxU2Du88E78a/RWoTD2vPV/UjMJv6Gmvc/WgZ/sycHkbILSeS4Q83aisFYvT
	 HXLkpIxQwZ7SyQABURNx4vVzJ5KrZBY3WMPCOEw0gtYSP2NPvCihkZHlhfHCXxoueOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wMNUXMNVavgWc3ExIFO7A/8IAbIRGm8vt47/ifQLMh8=;
	b=SZUIKjOdcBwNJo9d2p8MK0+w/8ZESjys7A4N5Y0xLdEHZy+TxnW7brmNxDxMUhZN6QjY
	 xmEO6bLpGAV3Nrwyi6vkS9cn2je7esRdN8sdFvZ1CIG7lZejpgMPLeWvUfJHlB4t27EGG
	 OBiE+EUAKQMwIxDosZ/qnCeQsjxiu/GTy0nJVqLemjHOv53imBb7SmJtnmnE/1Y51Tppi
	 LKqBFCqP2EZtRtTN7xn5BIsPMH5K/krktXKUElrtYdwWpCRsIRiFdRzvkFyoiDE6hSTJT
	 /Mi04GJNyORcYKyJVhXQBS4DKb/isfGg1KGcYsEawd2vh7whngldAbuj9QWBny+nkmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bC0gWaXI;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97686606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 03:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97686606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bC0gWaXI
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4422333c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 19:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796528766; x=1797133566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wMNUXMNVavgWc3ExIFO7A/8IAbIRGm8vt47/ifQLMh8=;
        b=bC0gWaXIgio6isU6rWXZo9cLtjDGv8OVVJJ7Kw/mHrbVv6bO32Bhds8Nwrkof1Tvfp
         MEs5opjc1QToGmSHeYERt/BPHVgJzBMuZuBfri2h6F86TDpuyg2zUg3b4fGwQyP2MW1D
         CcW6XFitoP4Gqsc0FH6HmEsayF0aSNTiHZXGyhl5u2NCrlz9xNm2g5s3uOT7QT6yiqhI
         7+nTzVfPTe4vbwKAL/ljPPSeBp2xXn+h2PQxEN0MsDcaJIvzoGcswGXmTdMEEgt4WsIm
         8AR9M9lAlZQziKZa/3uIf05rtxVLVmt9wqbDo9dB9hVnS1eirKQId/rDdTym/v91FeDp
         Sh/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528766; x=1797133566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wMNUXMNVavgWc3ExIFO7A/8IAbIRGm8vt47/ifQLMh8=;
        b=fbnRyDaeCq1NnEp+K/olyOpgqXdRR9rJe+MeW/+d8wna96evF8lLFEmIqUOHRuiWbo
         bLjdWNoGbYKARL+YNhTFfsCQEoQcq+hrm+1PC2IAqSxDTLMyu2rmt/wkbJaGks0+b6Sb
         etG3jGa2F6XnNuqmsNCmVoHsnf5TADuFxENxHGU2Vzq5MO99XnnLCRadEJBVPKD8T+AY
         pIvjyi5qvclCFaNSSXPG6e6alr71r0hR6ASTUpgOr1PGFLEMV/JHvNrJLFB4Vf3PjwE7
         DZXB2bKr78VTRDlLynOlIWL2AM9NYhCB4NKAYGcHeZCaopJ9a6GMSSTTzbPArxRd0TPJ
         nyug==
X-Forwarded-Encrypted: i=1; AL+hErGgEVuGrklnKOU81E00c1FCAZfjCBAeUhXNLmryXN4Pz1Zcqq4we4V6KAxIgSSXQJo5ruUZEt+fdpWpOCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aUWcqx0w7JA6eApivE4BgoB0014z8VmeRFQCGaPjPkssDJWBe
	eksk/cTY/HJrkkEYU26qrlG0i4wi2GFTUuGkUuiUQ0rs5Umbh6D/GxKM
X-Gm-Gg: AZFdTZfxe2sFflQbrRLZV2KEf3CDcI8acNwsq5PMLxuSgcPHyvroCbPMdNd2619uh0D
	sXUgiMUuNr+h+ruO4sYjhp/lKlKcguyAJXNRvpba0qCzrSnv7Brx8crOfQa8VsHOrZJgql26KU/
	8XOY1St2kJVnzR4Yp34xyrlrzST4f+dUL6DX88CrY4bHk9qIGBRHB3dtTOF0HWXlWXe1m/TQjWD
	RkijVm7eKhqMzy5opbiPYujv9NVCeVLXQUQefY6QniDlCmLyBjmyjxmjAaKdJqPQ1StCsv3n4dO
	NpVLxXwv/TCYCnt/nU88V+bt9N7FKRb+2fNhDfHAFiDldp5blPkdeNggafsFDfIlG2CkGPn61+i
	qtB2fFNzujlCugE9lSU0gdXlcCiTzraKDBRvEVkMSWKosVVWiqpkaTeBJvnljta9s7aYjOikH/Q
	q6zGtN0O9zpCUVrmWq8HX9fsAeFoDVe8/7WuyV2itkU2MHxPh1fPc5Z66ge4ndBwBmUBwcgsZZu
	iTmxoFGMYjVtOZG2daTkLz9kymekY97gvCWlQovNGzLXpui8Nu/oHUanwPKieRl8nyRrr8+zf+F
	EO04nOZzMOhT3OGgeqYvKgqYiGoY/MGj9jUIOys=
X-Received: by 2002:a05:701b:2509:b0:1ac:91b6:8dfd with SMTP id a92af1059eb24-1b5d710622dmr8169300c88.31.1796528765579;
        Sat, 05 Dec 2026 19:46:05 -0800 (PST)
Received: from arch.localdomain ([152.175.35.65])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm21586625c88.13.2026.12.05.19.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:46:05 -0800 (PST)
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
Subject: [PATCH v2 3/3] arm64: dts: rockchip: rk3328: Add Meibeike BeikeYun P1
Date: Sun,  6 Dec 2026 11:45:45 +0800
Message-ID: <20261206034545.183825-4-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206034545.183825-1-jerrysteve1101@gmail.com>
References: <20261206034545.183825-1-jerrysteve1101@gmail.com>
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
index 000000000000..0748ee148d8a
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
+	vdd_arm: vdd-arm {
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
+	vdd_logic: vdd-logic {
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
