Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797510846;
	b=rGU01AovJbg1cxYg0q48mQvxmv8/7Mo0mpHymev4KWb5vqoJT58ioGDcdDlVWH+9b87p
	 Rx3hWRjfOsybEWZ/9E5dAizzy7/KKXEJ4XZ6r9JCmunU2JIT685LAHVGNGlnageIh31wH
	 X6rnG2OzCUYzTz0IzZTa2YUO9+cWVd9Xhj6AY39adhJpwbNmaahb9SiH2VpyJwdVzEnY5
	 kq51t0/gEcVaz7vYdSvySulp34cclezLuls4iceslxNjEXHeslgnY1Imt0JEvDQwyCl1c
	 YwJ5D/MZ/oASqvx6hNXybifyrCIDmMttl+z2Ub/unDqkjPi3InRr6FAU02uurpWTkoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510846;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jrnB6/h3f9n8yPNJVEdQqhxwdjhzZ+PKjrXi/6doMcg=;
	b=euoJOd+B5dZ8DvefIjjhFZM8mdmHp/pxNEgndSnhFSYn82dYiOghN+UKqn8AKuLIi4Cv
	 H+LFx+Ru82l7sXbMN6BYx0SE9uzJj6DK4tBOzChXd1H0vYpTPhA4bdh8om+LJ3Q7FCR6L
	 SXCK/TN/7rwAqCeRa5RYxHfGHjxk99Guow2midZiwSVOFZSQLnxZNxtStFPqirEhwvBlE
	 VWwyU2THG03mBCToH3F++wV4APM7wjUlRhjfpXk/LyHcPUyGv+fEBrkL/y+CucZzHaBde
	 eP8HwcwpP038TsoWBIiAnckVzJae7jy/k0TMnlyrjD6inYDLlMCk/a9glC5vZaIK3Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=PJOBWdLV;
	arc=none smtp.remote-ip=91.218.175.64
Received: from mta0.migadu.com (out-64.mta0.migadu.com [91.218.175.64])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5262C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:34:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5262C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=PJOBWdLV
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=UN3vLbEAHCjLcvH64onFklAFkyZN7n8CQHgY8j+UFe8=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797510842; v=1; x=1798115642;
 b=PJOBWdLVKSnLN/xyDWKFPg8J8Obc3GX4O0ugKBwtwSR3Sy4Y4/5vToEohHfm3IQSKgGEINmM
 o8X6GsPPHXsgYyks1V2p/Mgj2y6JtC3ifoUjIfpeUF3IUjn7EhxORCG/lL/JXqbwdbmRwu2wQpO
 ikePm6Ghz8m7ptBmOPomqtvyFOtJtsdMRSjKJJQAKr3TG9LRahupccQBepr8LbHSTFGcAkzLu9Y
 EqY3KGl2Dq5d1Y6bbHWB9tru196M8j8VblrcOUqlA8wLbEFhI+35eNMdcRPoo82WuYfbCcw67aS
 rqe0o17r34AtG/CDmxAuQ6bkOrdnwyR3TpEP3kB6cVEeQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id be2325949e15eeaf;
	Thu, 17 Dec 2026 12:34:02 +0000
X-Mizu-Trace-ID: be2325949e15eeaf
X-Migadu-Flow: FLOW_OUT
From: David Lishchyshen <david@daika.dev>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: David Lishchyshen <david@daika.dev>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org
Subject: [PATCH 2/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K
Date: Thu, 17 Dec 2026 14:33:14 +0200
Message-ID: <20261217123324.454337-3-david@daika.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217123324.454337-1-david@daika.dev>
References: <20261217123324.454337-1-david@daika.dev>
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

Add initial Device Tree for the Xiaomi TV Stick 4K (codename soul,
model MDZ-27-AA), an Amlogic Meson S4 S905Y4 based streaming stick.

Hardware features described:
 - 2 GiB LPDDR4 RAM
 - 8 GiB eMMC storage (HS200)
 - White PWM status LED (PWM_G)
 - PWM CPU voltage regulator (PWM_J)
 - UART_B serial console and SARADC
 - GPIO hogs for onboard MediaTek MT7663U USB Wi-Fi/BT power and BT reset

Note: USB controller nodes are not yet present in upstream meson-s4.dtsi;
when USB support is added, the Corigine xHCI node will also require
usb2-lpm-disable for reliable MT7663U operation.

Signed-off-by: David Lishchyshen <david@daika.dev>
---
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 192 ++++++++++++++++++
 2 files changed, 193 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d81..4c60ef19e4f2d 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -89,6 +89,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxm-vega-s96.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-wetek-core2.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-s4-s805x2-aq222.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-s4-s905y4-khadas-vim1s.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-s4-s905y4-xiaomi-soul.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-a95xf3-air-gbit.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-a95xf3-air.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-sm1-bananapi-m2-pro.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
new file mode 100644
index 0000000000000..16b25681f3bee
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
@@ -0,0 +1,192 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2026 David Lishchyshen <david@daika.dev>
+ */
+
+/dts-v1/;
+
+#include "meson-s4.dtsi"
+#include <dt-bindings/leds/common.h>
+
+/ {
+	model = "Xiaomi TV Stick 4K (soul)";
+	compatible = "xiaomi,soul", "amlogic,s905y4", "amlogic,s4";
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	aliases {
+		mmc0 = &emmc;
+		serial0 = &uart_b;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x0 0x0 0x80000000>;
+	};
+
+	reserved-memory {
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		/* 52 MiB reserved for ARM Trusted Firmware */
+		secmon_reserved: secmon@5000000 {
+			reg = <0x0 0x05000000 0x0 0x3400000>;
+			no-map;
+		};
+	};
+
+	pwm-leds {
+		compatible = "pwm-leds";
+
+		led-0 {
+			color = <LED_COLOR_ID_WHITE>;
+			function = LED_FUNCTION_STATUS;
+			default-state = "on";
+			max-brightness = <255>;
+			pwms = <&pwm_gh 0 5000000 0>;
+		};
+	};
+
+	main_5v: regulator-main-5v {
+		compatible = "regulator-fixed";
+		regulator-name = "5V";
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		regulator-always-on;
+	};
+
+	vddao_3v3: regulator-vddao-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDDAO_3V3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		vin-supply = <&main_5v>;
+		regulator-always-on;
+	};
+
+	vddcpu: regulator-vddcpu {
+		compatible = "pwm-regulator";
+		regulator-name = "VDDCPU";
+		regulator-min-microvolt = <689000>;
+		regulator-max-microvolt = <1049000>;
+		vin-supply = <&main_5v>;
+
+		pwms = <&pwm_ij 1 1500 0>;
+		pwm-dutycycle-range = <100 0>;
+
+		regulator-boot-on;
+		regulator-always-on;
+
+		/* Voltage Duty-Cycle */
+		voltage-table = <1049000 0>,
+				<1039000 3>,
+				<1029000 6>,
+				<1019000 9>,
+				<1009000 12>,
+				<999000 14>,
+				<989000 17>,
+				<979000 20>,
+				<969000 23>,
+				<959000 26>,
+				<949000 29>,
+				<939000 31>,
+				<929000 34>,
+				<919000 37>,
+				<909000 40>,
+				<899000 43>,
+				<889000 45>,
+				<879000 48>,
+				<869000 51>,
+				<859000 54>,
+				<849000 56>,
+				<839000 59>,
+				<829000 62>,
+				<819000 65>,
+				<809000 68>,
+				<799000 70>,
+				<789000 73>,
+				<779000 76>,
+				<769000 79>,
+				<759000 81>,
+				<749000 84>,
+				<739000 87>,
+				<729000 89>,
+				<719000 92>,
+				<709000 95>,
+				<699000 98>,
+				<689000 100>;
+	};
+
+	vddio_ao1v8: regulator-vddio-ao1v8 {
+		compatible = "regulator-fixed";
+		regulator-name = "VDDIO_AO1V8";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <1800000>;
+		vin-supply = <&vddao_3v3>;
+		regulator-always-on;
+	};
+};
+
+&emmc {
+	status = "okay";
+	pinctrl-0 = <&emmc_pins>, <&emmc_ds_pins>;
+	pinctrl-1 = <&emmc_clk_gate_pins>;
+	pinctrl-names = "default", "clk-gate";
+
+	bus-width = <8>;
+	cap-mmc-highspeed;
+	mmc-ddr-1_8v;
+	mmc-hs200-1_8v;
+	max-frequency = <200000000>;
+	non-removable;
+	disable-wp;
+
+	vmmc-supply = <&vddao_3v3>;
+	vqmmc-supply = <&vddio_ao1v8>;
+};
+
+&gpio {
+	/*
+	 * The onboard MediaTek MT7663U USB Wi-Fi/BT combo chip requires
+	 * power-enable and BT reset lines to be asserted high to enumerate
+	 * on the internal USB2 bus.
+	 */
+	bt-reset-hog {
+		gpio-hog;
+		gpios = <GPIOD_10 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "bt-reset";
+	};
+
+	wifi-power-hog {
+		gpio-hog;
+		gpios = <GPIOD_6 GPIO_ACTIVE_HIGH>;
+		output-high;
+		line-name = "wifi-power-en";
+	};
+};
+
+&pwm_gh {
+	status = "okay";
+	pinctrl-0 = <&pwm_g_pins1>;
+	pinctrl-names = "default";
+};
+
+&pwm_ij {
+	status = "okay";
+};
+
+&saradc {
+	status = "okay";
+	vref-supply = <&vddio_ao1v8>;
+};
+
+&uart_b {
+	status = "okay";
+};
-- 
2.56.1

