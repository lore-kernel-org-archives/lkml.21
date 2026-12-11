Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967593;
	b=eQ9lKsN87jaB2Nc/ttGg/Xag/h16Jq9KariVKmaT38+jdGJCiOI8abbktWiK114fkFyI
	 QgA83TIoOu9vxCsRSBjBTD7Xk25SZXhDb26u6jqtHbJB1dnXpDRH9yQCnqnbsJMSH/2/m
	 QKNbPdzOn2+VDVrQDHTt/6z31uRPRWzP/kqf6VKgIzbz9eoJtgRHYEzkJ66mF4REWjR7l
	 RJry7Uc0GaxcDODdVsfAaAX20Xe0+lLW5ztDGgrV61qcpq1/iZoclZiOJIjc+JuWDzQFF
	 k14+bG9MItFTTkdeq8zpf/RIBGhxGVl2Beb54/bBGrgVv9Vdmdtabvb9xPt24erZayw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967593;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 X-Mailer:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=KMUYhMVsIjzv74I4rcXRoAB/i4CQ64y4NhnqeNwUD3U=;
	b=P4lO+qD6u7lnqPY4UxDaNBOx1bE0iCZatYvElBp2i/7xxLKE+phHXnSVew51cCBg/KY/
	 GXyUNmn3IJq3xpL5W7mw9VH82vZNZEnG4YcYOzdLYKmCfQCGbGlCQpdsM2iwZqCBoH9wC
	 DaEz7e6Z/55+LUfXOKufrDuti/U3uwyJ3sKiB5bvvXtQKC5UzbgpJo/iJdNgoVUURm2yv
	 OyhB67ApazWdwCxNIvxtcABOBoqewfkqc2pkbizgIZ5zpTn4QQBQCJn7Bd7TBuYnk+njf
	 KDGCGT8Tgm91ErDQHzXdHpfRYV23oWiGoBjj3/81t3S1X1QXVEwDQLTzYzjIXPmi0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asailor.org;
	spf=pass smtp.mailfrom=rsend.asailor.org;
	dkim=pass header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=Tpi2Ri+g;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rNzbr+1A;
	arc=none smtp.remote-ip=54.240.11.134
Received: from a11-134.smtp-out.amazonses.com (a11-134.smtp-out.amazonses.com [54.240.11.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E92C606A681;
	Fri, 11 Dec 2026 05:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E92C606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=asailor.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rsend.asailor.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=asailor.org header.i=@asailor.org header.a=rsa-sha256 header.s=resend header.b=Tpi2Ri+g;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=rNzbr+1A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=asailor.org; t=1796967591;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=o2Mv6IopQ7IAbF7MMELXyVi4OKDRiNVUT4D9Ygy49yw=;
	b=Tpi2Ri+gKwoFrl7/Ez3lIOZniCz3ZgDDB6gokEsyewKn89hy4gcZAV38GnFx/mFJ
	3Pvk6M0DKv6yVO17SHGXTtgqOAVgaBlFlFImIOw5UdUuHTTeVAniEWQAy7aakxJF/fH
	MlrsPWO3zbR6BqoSSiA0LouWfsbAlZwGYkXe7gUs=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796967591;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=o2Mv6IopQ7IAbF7MMELXyVi4OKDRiNVUT4D9Ygy49yw=;
	b=rNzbr+1AiR9vtvTmehocqwyOUHmGoFH+UGkqXO0K/89gjAFs+S/qf9wuphnbHTNK
	KrfX1Ndv3Hrz9Nr+M+du1a3RlL+K8Heph4J01VP/dwCYh+IZNujVMJMbzQWS0tx+6bU
	9nueO75j2i2TizL4H7rE8CSoiGLLPAO2XKIdROmc=
In-Reply-To:
 <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
References:
 <010001a2639c7236-3ae4d8cc-1534-4f3f-b19d-a0ef3c4232f1-000000@email.amazonses.com>
X-Mailer: git-send-email 2.56.1.windows.2
From: Aethersailor <me@asailor.org>
To: heiko@sntech.de, devicetree@vger.kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] arm64: dts: rockchip: Add NLnet XiGuaPi V3
Message-ID: <010001a2639d6d46-765a31b9-8895-488c-af05-1222e187d9e3-000000@email.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Fri, 11 Dec 2026 05:39:51 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.LKYkO4ZnB31t8r5ASdUG7Zg3F9nIEylx41jWc2Re+v/QBeJiSm7F3/e6kqYa6Ul5ejXiiAZ81bUeCtknawiOZTTYNcGuEhETSFTno5F/zTJJf7kEwyh8JT+/vx8TsOaDjcJM7viQJj4qENHW/YFLo1MHj0r8FWmihWuKqqenh0Q=:1.us-east-1.bUdgMqWxfG2SVsrQjgiKGviqCgupN9bd/NLnQooLs3w=:AmazonSES
X-SES-Outgoing: 2026.12.11-54.240.11.134

From: KCrO <2209352301@qq.com>

Describe the RK3568-based XiGuaPi V3 =
carrier with onboard eMMC, a
microSD slot, two RTL8211F Gigabit Ethernet =
PHYs, HDMI, USB, a PWM
fan and PCIe expansion slots.

Use the common RK3568 device tree. Keep the eMMC and microSD aliases
stable and use the SoC's CPU cooling map alongside the board's four
fan cooling maps.

GPIO0_D4 controls the PCIe reference-clock, Wi-Fi and =
WWAN supplies.
Model their shared enable and the separate supply inputs as =
shown
in the V3 carrier schematic.

Link: https://github.=
com/immortalwrt/immortalwrt/commit/edf9154f6d2436da3af2d66606044c3ed8401639
Signed-off-by: KCrO <2209352301@qq.com>
Signed-off-by: Tianling Shen =
<cnsztl@immortalwrt.org>
Signed-off-by: Aethersailor <me@asailor.org>
---
Changes in v2:
- Keep the PCIe clock supply enabled at boot and during =
runtime,
  matching the other regulators sharing GPIO0_D4.
- Enable the I2S0 controller used by the HDMI sound card.
- Keep the SD supply on at probe and let MMC cycle card power.

diff --git a/arch/arm64/boot/dts/rockchip/Makefile b/arch/arm64/boot/dts/ro=
ckchip/Makefile
index 442d322a2..2378ec7c9 100644
--- =
a/arch/arm64/boot/dts/rockchip/Makefile
+++ b/arch/arm64/boot/dts/rockchip/=
Makefile
@@ -171,6 +171,7 @@ dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D =
rk3568-rock-3b.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3568-wolfvision-pf5.=
dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3568-wolfvision-pf5-display-vz.dtbo
 dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3568-wolfvision-pf5-io-expander.dtbo
+dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3568-xiguapi-v3.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3576-100ask-dshanpi-a1.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3576-anbernic-rg-vita-pro.dtb
 dtb-$(CONFIG_ARCH_ROCKCHIP) +=3D rk3576-armsom-cm5-io.dtb
diff --git a/arch/arm64/boot/dts/rockchip/rk3568-xiguapi-v3.dts =
b/arch/arm64/boot/dts/rockchip/rk3568-xiguapi-v3.dts
new file mode 100644
index 000000000..85507376b
--- /dev/null
+++ b/arch/arm64/boot/dts/rockchip=
/rk3568-xiguapi-v3.dts
@@ -0,0 +1,759 @@
+// SPDX-License-Identifier: =
(GPL-2.0-or-later OR MIT)
+// Copyright (c) 2021 Rockchip Electronics Co., =
Ltd.
+// Copyright (c) 2022 AmadeusGhost <amadeus@jmu.edu.cn>
+
+/dts-v1/;
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+#include <dt-bindings/interrupt-controller/irq.h>
+#include =
<dt-bindings/leds/common.h>
+#include <dt-bindings/pinctrl/rockchip.h>
+#include <dt-bindings/soc/rockchip,vop2.h>
+#include "rk3568.dtsi"
+
+/ {
+	model =3D "NLnet XiGuaPi V3";
+	compatible =3D "nlnet,xiguapi-v3", =
"rockchip,rk3568";
+
+	aliases {
+		ethernet0 =3D &gmac0;
+		ethernet1 =3D &gmac1;
+		mmc0 =3D &sdhci;
+		mmc1 =3D &sdmmc0;
+	};
+
+	chosen {
+		stdout-path =3D "serial2:1500000n8";
+	};
+
+	adc-keys {
+		compatible =3D "adc-keys";
+		io-channels =3D <&saradc 0>;
+		io-channel-names =3D "buttons";
+		keyup-threshold-microvolt =3D =
<1750000>;
+
+		button-reset {
+			label =3D "reset";
+			linux,code =3D <KEY_RESTART>;
+			press-threshold-microvolt =3D <0>;
+		};
+	};
+
+	hdmi-con {
+		compatible =3D "hdmi-connector";
+		type =3D "a";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint =3D <&hdmi_out_con>;
+			};
+		};
+	};
+
+	leds {
+		compatible =3D "gpio-leds";
+		pinctrl-0 =3D <&sys_led_pin =
&net_led_pin>;
+		pinctrl-names =3D "default";
+
+		net-led {
+			color =3D <LED_COLOR_ID_BLUE>;
+			function =3D LED_FUNCTION_WAN;
+			gpios =3D <&gpio3 RK_PA4 GPIO_ACTIVE_HIGH>;
+		};
+
+		sys-led {
+			color =3D <LED_COLOR_ID_BLUE>;
+			function =3D LED_FUNCTION_STATUS;
+			gpios =3D <&gpio0 RK_PA0 GPIO_ACTIVE_HIGH>;
+		};
+	};
+
+	fan: pwm-fan {
+		compatible =3D "pwm-fan";
+		#cooling-cells =3D <2>;
+		cooling-levels =3D <30 75 135 195 255>;
+		pwms =3D <&pwm7 0 40000 0>;
+	};
+
+	rfkill-modem {
+		compatible =3D "rfkill-gpio";
+		label =3D "M.2 USB Modem";
+		radio-type =3D "wwan";
+		shutdown-gpios =3D <&gpio2 RK_PD7 GPIO_ACTIVE_LOW>;
+	};
+
+	vcc0v6_ddr: regulator-vcc0v6-ddr {
+		compatible =3D "regulator-fixed";
+		regulator-name =3D "vcc0v6_ddr";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt =3D <600000>;
+		regulator-max-microvolt =3D <600000>;
+		vin-supply =3D <&vcc_sysin_b>;
+	};
+
+	vcc_3v3: regulator-vcc-3v3 {
+		compatible =3D "regulator-fixed";
+		regulator-name =3D "vcc_3v3";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt =3D <3300000>;
+		regulator-max-microvolt =3D <3300000>;
+	};
+
+	/* The PCIe clock, Wi-Fi=
 and WWAN rails share GPIO0_D4. */
+	vcc3v3_pi6c: regulator-vcc3v3-pi6c {
+		compatible =3D "regulator-fixed";
+		enable-active-high;
+		gpios =3D <&gpio0 RK_PD4 GPIO_ACTIVE_HIGH>;
+		pinctrl-names =3D =
"default";
+		pinctrl-0 =3D <&pcie_en>;
+		regulator-name =3D =
"vcc3v3_pi6c";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt =3D <3300000>;
+		regulator-max-microvolt =3D =
<3300000>;
+		vin-supply =3D <&vcc5v>;
+	};
+
+	vcc3v3_sd: =
regulator-vcc3v3-sd {
+		compatible =3D "regulator-fixed";
+		gpio =3D <&gpio0 RK_PA5 GPIO_ACTIVE_LOW>;
+		regulator-name =3D =
"vcc3v3_sd";
+		regulator-boot-on;
+		regulator-min-microvolt =3D =
<3300000>;
+		regulator-max-microvolt =3D <3300000>;
+		vin-supply =3D <&vcc_3v3>;
+	};
+
+	vcc_3v3_wifi: regulator-vcc-3v3-wifi=
 {
+		compatible =3D "regulator-fixed";
+		gpios =3D <&gpio0 RK_PD4 =
GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-name =3D =
"vcc_3v3_wifi";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt =3D <3300000>;
+		regulator-max-microvolt =3D =
<3300000>;
+		vin-supply =3D <&vcc_3v3>;
+	};
+
+	/* U5 switches BAT+ to =
the M.2 WWAN slot. */
+	vcc_4v0_5g: regulator-vcc-4v0-5g {
+		compatible =3D "regulator-fixed";
+		gpios =3D <&gpio0 RK_PD4 =
GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-name =3D =
"vcc_4v0_5g";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt =3D <4000000>;
+		regulator-max-microvolt =3D =
<4000000>;
+	};
+
+	vcc5v: regulator-vcc5v {
+		compatible =3D =
"regulator-fixed";
+		regulator-name =3D "vcc5v";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt =3D <5000000>;
+		regulator-max-microvolt =3D <5000000>;
+	};
+
+	vcc5v0_usb_otg0: =
regulator-vcc5v0-usb-otg0 {
+		compatible =3D "regulator-fixed";
+		enable-active-high;
+		gpio =3D <&gpio0 RK_PA6 GPIO_ACTIVE_HIGH>;
+		pinctrl-names =3D "default";
+		pinctrl-0 =3D <&vcc5v0_usb_otg_en>;
+		regulator-name =3D "vcc5v0_usb_otg0";
+		regulator-min-microvolt =3D =
<5000000>;
+		regulator-max-microvolt =3D <5000000>;
+		vin-supply =3D <&vcc5v>;
+	};
+
+	/* sourced from vcc5v and bat+ via =
rk817 sw5 */
+	vcc_sysin_b: regulator-vcc-sysin-b {
+		compatible =3D "regulator-fixed";
+		regulator-name =3D "vcc_sysin_b";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt =
=3D <4000000>;
+		regulator-max-microvolt =3D <4000000>;
+	};
+};
+
+&combphy0 {
+	status =3D "okay";
+};
+
+&combphy1 {
+	status =3D "okay";
+};
+
+&combphy2 {
+	status =3D "okay";
+};
+
+&cpu0 {
+	cpu-supply =3D <&vdd_cpu>;
+};
+
+&cpu1 {
+	cpu-supply =3D <&vdd_cpu>;
+};
+
+&cpu2 {
+	cpu-supply =3D <&vdd_cpu>;
+};
+
+&cpu3 {
+	cpu-supply =3D <&vdd_cpu>;
+};
+
+&cpu_thermal {
+	trips {
+		cpu_low: cpu-low {
+			temperature =3D <40000>;
+			hysteresis =3D =
<5000>;
+			type =3D "active";
+		};
+		cpu_warm: cpu-warm {
+			temperature =3D <50000>;
+			hysteresis =3D <5000>;
+			type =3D "active";
+		};
+		cpu_hot: cpu-hot {
+			temperature =3D =
<60000>;
+			hysteresis =3D <3000>;
+			type =3D "active";
+		};
+		cpu_hall: cpu-hall {
+			temperature =3D <70000>;
+			hysteresis =3D <2000>;
+			type =3D "active";
+		};
+	};
+
+	cooling-maps {
+		map1 {
+			trip =3D <&cpu_low>;
+			cooling-device =3D <&fan 0 1>;
+		};
+		map2 {
+			trip =3D =
<&cpu_warm>;
+			cooling-device =3D <&fan 1 2>;
+		};
+		map3 {
+			trip =3D <&cpu_hot>;
+			cooling-device =3D <&fan 2 3>;
+		};
+		map4 {
+			trip =3D <&cpu_hall>;
+			cooling-device =3D <&fan 3 4>;
+		};
+	};
+};
+
+&gmac0 {
+	assigned-clocks =3D <&cru SCLK_GMAC0_RX_TX>, <&cru =
SCLK_GMAC0>;
+	assigned-clock-parents =3D <&cru SCLK_GMAC0_RGMII_SPEED>;
+	assigned-clock-rates =3D <0>, <125000000>;
+	clock_in_out =3D "output";
+	phy-handle =3D <&rgmii_phy0>;
+	phy-mode =3D "rgmii-id";
+	pinctrl-names =3D "default";
+	pinctrl-0 =3D <&gmac0_miim
+		     &gmac0_tx_bus2
+		     &gmac0_rx_bus2
+		     &gmac0_rgmii_clk
+		     &gmac0_rgmii_bus>;
+	status =3D "okay";
+};
+
+&gmac1 {
+	assigned-clocks =3D <&cru SCLK_GMAC1_RX_TX>, <&cru SCLK_GMAC1>;
+	assigned-clock-parents =3D <&cru SCLK_GMAC1_RGMII_SPEED>;
+	assigned-clock-rates =3D <0>, <125000000>;
+	clock_in_out =3D "output";
+	phy-handle =3D <&rgmii_phy1>;
+	phy-mode =3D "rgmii-id";
+	pinctrl-names =3D "default";
+	pinctrl-0 =3D <&gmac1m1_miim
+		     &gmac1m1_tx_bus2
+		     &gmac1m1_rx_bus2
+		     =
&gmac1m1_rgmii_clk
+		     &gmac1m1_rgmii_bus>;
+	status =3D "okay";
+};
+
+&gpu {
+	mali-supply =3D <&vdd_gpu>;
+	status =3D "okay";
+};
+
+&hdmi {
+	avdd-0v9-supply =3D <&vdda0v9_image>;
+	avdd-1v8-supply =3D =
<&vcca1v8_image>;
+	status =3D "okay";
+};
+
+&hdmi_in {
+	hdmi_in_vp0: endpoint {
+		remote-endpoint =3D <&vp0_out_hdmi>;
+	};
+};
+
+&hdmi_out {
+	hdmi_out_con: endpoint {
+		remote-endpoint =3D =
<&hdmi_con_in>;
+	};
+};
+
+&hdmi_sound {
+	status =3D "okay";
+};
+
+&i2c0 {
+	status =3D "okay";
+
+	vdd_cpu: regulator@1c {
+		compatible =3D "tcs,tcs4525";
+		reg =3D <0x1c>;
+		fcs,suspend-voltage-selector =3D <1>;
+		regulator-name =3D "vdd_cpu";
+		regulator-always-on;
+		regulator-boot-on;
+		regulator-min-microvolt =
=3D <800000>;
+		regulator-max-microvolt =3D <1150000>;
+		regulator-ramp-delay =3D <2300>;
+		vin-supply =3D <&vcc_sysin_b>;
+
+		regulator-state-mem {
+			regulator-off-in-suspend;
+		};
+	};
+
+	rk817: pmic@20 {
+		compatible =3D "rockchip,rk817";
+		reg =3D <0x20>;
+		interrupt-parent =3D <&gpio0>;
+		interrupts =3D <RK_PA3 =
IRQ_TYPE_LEVEL_LOW>;
+		pinctrl-names =3D "default";
+		pinctrl-0 =3D <&pmic_int>;
+		system-power-controller;
+		wakeup-source;
+		#clock-cells =3D <1>;
+
+		vcc1-supply =3D <&vcc_sysin_b>;
+		vcc2-supply =3D <&vcc_sysin_b>;
+		vcc3-supply =3D <&vcc_sysin_b>;
+		vcc4-supply =3D <&vcc_sysin_b>;
+		vcc5-supply =3D <&vcc_sysin_b>;
+		vcc6-supply =3D <&vcc_sysin_b>;
+		vcc7-supply =3D <&vcc_sysin_b>;
+		vcc8-supply =3D <&vcc_sysin_b>;
+		vcc9-supply =3D <&dcdc_boost>;
+
+		regulators {
+			vdd_logic: DCDC_REG1 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-initial-mode =3D <0x2>;
+				regulator-min-microvolt =3D <500000>;
+				regulator-max-microvolt =3D=
 <1350000>;
+				regulator-name =3D "vdd_logic";
+				regulator-ramp-delay =
=3D <6001>;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			vdd_gpu: DCDC_REG2 {
+				regulator-always-on;
+				regulator-initial-mode =3D <0x2>;
+				regulator-min-microvolt =3D =
<500000>;
+				regulator-max-microvolt =3D <1350000>;
+				regulator-name =3D "vdd_gpu";
+				regulator-ramp-delay =3D <6001>;
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			vcc_ddr: DCDC_REG3 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-initial-mode =3D <0x2>;
+				regulator-name =3D "vcc_ddr";
+
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
+			vcc3v3_sys: DCDC_REG4 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt =3D <3300000>;
+				regulator-max-microvolt =3D <3300000>;
+				regulator-initial-mode =3D=
 <0x2>;
+				regulator-name =3D "vcc3v3_sys";
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			vcca1v8_pmu: LDO_REG1 =
{
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt =3D <1800000>;
+				regulator-max-microvolt =
=3D <1800000>;
+				regulator-name =3D "vcca1v8_pmu";
+
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
+			vdda_0v9: LDO_REG2 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt =3D <900000>;
+				regulator-max-microvolt =3D=
 <900000>;
+				regulator-name =3D "vdda_0v9";
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			vdda0v9_pmu: LDO_REG3 =
{
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt =3D <900000>;
+				regulator-max-microvolt =3D=
 <900000>;
+				regulator-name =3D "vdda0v9_pmu";
+
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
+			vccio_acodec: LDO_REG4 {
+				regulator-always-on;
+				regulator-min-microvolt =3D <3300000>;
+				regulator-max-microvolt =
=3D <3300000>;
+				regulator-name =3D "vccio_acodec";
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			vccio_sd: LDO_REG5 {
+				regulator-min-microvolt =3D <1800000>;
+				regulator-max-microvolt =3D <3300000>;
+				regulator-name =3D =
"vccio_sd";
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			vcc3v3_pmu: LDO_REG6 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt =3D <3300000>;
+				regulator-max-microvolt =3D <3300000>;
+				regulator-name =3D =
"vcc3v3_pmu";
+
+				regulator-state-mem {
+					regulator-on-in-suspend;
+				};
+			};
+
+			vcca_1v8: LDO_REG7 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt =3D <1800000>;
+				regulator-max-microvolt =3D <1800000>;
+				regulator-name =3D =
"vcca_1v8";
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			vdda0v9_image: LDO_REG8 {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt =3D <900000>;
+				regulator-max-microvolt =3D <900000>;
+				regulator-name =3D =
"vdda0v9_image";
+
+				regulator-state-mem {
+					=
regulator-off-in-suspend;
+				};
+			};
+
+			vcca1v8_image: LDO_REG9 {
+				regulator-always-on;
+				regulator-boot-on;
+				=
regulator-min-microvolt =3D <1800000>;
+				regulator-max-microvolt =3D =
<1800000>;
+				regulator-name =3D "vcca1v8_image";
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			dcdc_boost: BOOST {
+				regulator-always-on;
+				regulator-boot-on;
+				regulator-min-microvolt =3D <4700000>;
+				regulator-max-microvolt =
=3D <5400000>;
+				regulator-name =3D "dcdc_boost";
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+
+			otg_switch: OTG_SWITCH {
+				regulator-name =3D "otg_switch";
+
+				regulator-state-mem {
+					regulator-off-in-suspend;
+				};
+			};
+		};
+	};
+};
+
+&i2c5 {
+	status =3D "okay";
+};
+
+&i2s0_8ch {
+	status =3D "okay";
+};
+
+&mdio0 {
+	rgmii_phy0: ethernet-phy@1 {
+		compatible =3D "ethernet-phy-ieee802.3-c22";
+		reg =3D <0x1>;
+		pinctrl-names =3D "default";
+		pinctrl-0 =3D <&eth_phy0_reset_pin>;
+		reset-assert-us =3D <20000>;
+		reset-deassert-us =3D <100000>;
+		reset-gpios =3D <&gpio3 RK_PB7 GPIO_ACTIVE_LOW>;
+	};
+};
+
+&mdio1 {
+	rgmii_phy1: ethernet-phy@1 {
+		compatible =3D "ethernet-phy-ieee802.=
3-c22";
+		reg =3D <0x1>;
+		pinctrl-names =3D "default";
+		pinctrl-0 =3D <&eth_phy1_reset_pin>;
+		reset-assert-us =3D <20000>;
+		reset-deassert-us =3D <100000>;
+		reset-gpios =3D <&gpio3 RK_PB0 =
GPIO_ACTIVE_LOW>;
+	};
+};
+
+&pcie2x1 {
+	reset-gpios =3D <&gpio3 RK_PC1 =
GPIO_ACTIVE_HIGH>;
+	vpcie3v3-supply =3D <&vcc_3v3_wifi>;
+	status =3D "okay";
+};
+
+&pcie30phy {
+	phy-supply =3D <&vcc3v3_pi6c>;
+	data-lanes =3D <1 2>;
+	status =3D "okay";
+};
+
+&pcie3x1 {
+	num-lanes =3D <1>;
+	reset-gpios =3D <&gpio3 RK_PA1 GPIO_ACTIVE_HIGH>;
+	vpcie3v3-supply =3D <&vcc_3v3_wifi>;
+	status =3D "okay";
+};
+
+&pcie3x2 {
+	num-lanes =3D <1>;
+	reset-gpios =3D <&gpio2 RK_PD6 =
GPIO_ACTIVE_HIGH>;
+	vpcie3v3-supply =3D <&vcc_3v3_wifi>;
+	status =3D "okay";
+};
+
+&pinctrl {
+	leds {
+		net_led_pin: net-led-pin=
 {
+			rockchip,pins =3D <3 RK_PA4 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+
+		sys_led_pin: sys-led-pin {
+			rockchip,pins =3D <0 RK_PA0 RK_FUNC_GPIO =
&pcfg_pull_none>;
+		};
+	};
+
+	pcie {
+		pcie_en: pcie-en {
+			rockchip,pins =3D <0 RK_PD4 RK_FUNC_GPIO &pcfg_pull_none>;
+		};
+	};
+
+	pmic {
+		pmic_int: pmic-int {
+			rockchip,pins =3D <0 RK_PA3 =
RK_FUNC_GPIO &pcfg_pull_up>;
+		};
+	};
+
+	usb {
+		vcc5v0_usb_otg_en: =
vcc5v0-usb-otg-en {
+			rockchip,pins =3D <0 RK_PA6 RK_FUNC_GPIO =
&pcfg_pull_none>;
+		};
+	};
+
+	gmac0 {
+		eth_phy0_reset_pin: =
eth-phy0-reset-pin {
+			rockchip,pins =3D <3 RK_PB7 RK_FUNC_GPIO =
&pcfg_pull_up>;
+		};
+	};
+
+	gmac1 {
+		eth_phy1_reset_pin: =
eth-phy1-reset-pin {
+			rockchip,pins =3D <3 RK_PB0 RK_FUNC_GPIO =
&pcfg_pull_up>;
+		};
+	};
+};
+
+&pmu_io_domains {
+	pmuio1-supply =3D <&vcc3v3_pmu>;
+	pmuio2-supply =3D <&vcc3v3_pmu>;
+	vccio1-supply =3D <&vccio_acodec>;
+	vccio3-supply =3D <&vccio_sd>;
+	vccio4-supply =3D <&vcca1v8_pmu>;
+	vccio5-supply =3D <&vcc3v3_sys>;
+	vccio6-supply =3D <&vcca1v8_pmu>;
+	vccio7-supply =3D <&vcc3v3_sys>;
+	status =3D "okay";
+};
+
+&pwm7 {
+	pinctrl-0 =3D <&pwm7_pins>;
+	pinctrl-names =3D "default";
+	status =3D "okay";
+};
+
+&saradc {
+	vref-supply =3D <&vcca_1v8>;
+	status =3D "okay";
+};
+
+&sdhci {
+	bus-width =3D <8>;
+	max-frequency =3D <200000000>;
+	mmc-hs200-1_8v;
+	non-removable;
+	pinctrl-names =3D "default";
+	pinctrl-0 =3D <&emmc_bus8=
 &emmc_clk &emmc_cmd &emmc_datastrobe>;
+	status =3D "okay";
+};
+
+&sdmmc0 {
+	bus-width =3D <4>;
+	cap-sd-highspeed;
+	cd-gpios =3D <&gpio0 RK_PA4 GPIO_ACTIVE_LOW>;
+	disable-wp;
+	pinctrl-names =3D "default";
+	pinctrl-0 =3D <&sdmmc0_bus4 &sdmmc0_clk =
&sdmmc0_cmd &sdmmc0_det>;
+	post-power-on-delay-ms =3D <800>;
+	sd-uhs-sdr50;
+	vmmc-supply =3D <&vcc3v3_sd>;
+	vqmmc-supply =3D =
<&vccio_sd>;
+	status =3D "okay";
+};
+
+&tsadc {
+	rockchip,hw-tshut-mode =
=3D <1>;
+	rockchip,hw-tshut-polarity =3D <0>;
+	status =3D "okay";
+};
+
+&uart2 {
+	status =3D "okay";
+};
+
+&usb2phy0 {
+	status =3D "okay";
+};
+
+&usb2phy0_host {
+	status =3D "okay";
+};
+
+&usb2phy0_otg {
+	phy-supply =3D <&vcc5v0_usb_otg0>;
+	status =3D "okay";
+};
+
+&usb2phy1 {
+	status =3D "okay";
+};
+
+&usb2phy1_host {
+	status =3D "okay";
+};
+
+&usb2phy1_otg {
+	status =3D "okay";
+};
+
+&usb_host0_ehci {
+	status =3D "okay";
+};
+
+&usb_host0_ohci {
+	status =3D "okay";
+};
+
+&usb_host0_xhci {
+	dr_mode =3D "host";
+	status =3D "okay";
+};
+
+&usb_host1_ehci {
+	status =3D "okay";
+};
+
+&usb_host1_ohci {
+	status =3D "okay";
+};
+
+&usb_host1_xhci {
+	status =3D "okay";
+};
+
+&vop {
+	assigned-clocks =3D <&cru DCLK_VOP0>, =
<&cru DCLK_VOP1>;
+	assigned-clock-parents =3D <&pmucru PLL_HPLL>, <&cru =
PLL_VPLL>;
+	status =3D "okay";
+};
+
+&vop_mmu {
+	status =3D "okay";
+};
+
+&vp0 {
+	vp0_out_hdmi: endpoint@ROCKCHIP_VOP2_EP_HDMI0 {
+		reg =3D <ROCKCHIP_VOP2_EP_HDMI0>;
+		remote-endpoint =3D <&hdmi_in_vp0>;
+	};
+};
