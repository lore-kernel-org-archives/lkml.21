Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969100;
	b=kfoyBpd8M0wtG03lCxvk0u8fzK2xjIpeppxxeK3Hj2Rt3FzJ1mpwRhtSa8k0l6jpdfYk
	 9Q/NHk6XuJJeDNb0qt7oiyqjG2q78LFgxaVLnmU24lDqRz227x8pxouFArFFYi+PDU1JU
	 fRy8Sm9pUXoGRaj6MXF4RUFWFJuuTzJTLFZKmPtfdIUQDd9h20dR+4vvWO3pWmVf3o2qM
	 O6rIXVh/HTzbCG8bZ9Cg3KQSgy2WByu17j3xFEqHGbgM4Zb0Az7zIoo7lj3tLULxUue2Z
	 xgL0mJ7/mSTwIyq2ZKUdPpPiQZBBQZS+ihnnxyn4OM/lJIrMCA1ypD9Q/n6rANmEmKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969100;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wKRnZz8yOIbXnMzulRk3nW54tZDnZfqUcZtJkOzBrOI=;
	b=bvlPRmj+zKjn1+cyOX385/ZDQNhPCIybxhrF0uMXzecRCw3pw0wSE4sz9vqNPWEOCLkJ
	 ToyqShZpbb3MF+hEUBPCwIbsAQtPjKDNnqCmGTMSoAK6jweDLlEx2eW317ey5IWiZ+iJm
	 np08PsgwMIuR4Chlp/EsqyAoWhx3lXB4onT246s24sOx0jJfi/318TmzztXVhPdCfsJWQ
	 8K+Q9msKuDVFjHHYTizEk69iULDHME59SqJV6aBN2fq9oLd7BrGTojcjxOIRcFM2WKsyE
	 SUiXJmopbmPSvKfi20tpw77dy6FayNSgrG203eM1FxAjhnFazDkiSV7UcFtjE00k+wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=daika.dev;
	spf=pass smtp.mailfrom=daika.dev;
	dkim=pass header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=KM+Txh+X;
	arc=none smtp.remote-ip=95.215.58.39
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E03EC606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E03EC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=daika.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=daika.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=daika.dev header.i=@daika.dev header.a=rsa-sha256 header.s=key1 header.b=KM+Txh+X
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lP9bx6dRr6p8MIyAbDfUf1fIChGh+YXkEOxvs+EPQn4=;
 c=simple/simple; d=daika.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797969098; v=1; x=1798573898;
 b=KM+Txh+XARQOEWqLjlYUW98nTzCWHyaBsULfi9FXkBV7L/Qrhs81A+nHH3JKsbXoDSGBTsJM
 0TYhXgEWhCnpscfOw6Kb7q0rAs27sHzlfyCBJ01C70hqH82mJd4MI/rjIhScakNAk8dkLIla9Z5
 iDvXjWrL0Q9yhaCueRSuy3e/i1V8tkac2GAojzmXlW7hnMCwKftKtX4Yb5wbS1mv8kfSf3VQjrT
 55rkV4HLlymYMyBrp7KgoINvOG2SSlc+aQOun0GwiRtnpCNArdpIWlwrOx34rk7ZzZyAS1iZNyZ
 7Ys89PdbdL+Mfwzg+REvRoPdEVb6ANqB10zAEd1u0zBaQ==
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 80ee3792eb86d24b;
	Tue, 22 Dec 2026 19:51:37 +0000
X-Mizu-Trace-ID: 80ee3792eb86d24b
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
Subject: [PATCH v2 2/2] arm64: dts: amlogic: add Xiaomi TV Stick 4K
Date: Tue, 22 Dec 2026 21:50:57 +0200
Message-ID: <20261222195107.440675-3-david@daika.dev>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222195107.440675-1-david@daika.dev>
References: <20261222195107.440675-1-david@daika.dev>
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

Note: USB controller nodes are not yet present in upstream meson-s4.dtsi;
when USB support is added, the onboard MediaTek MT7663U combo chip will
need GPIOD_6 (power) and GPIOD_10 (BT reset) managed properly, and the
Corigine xHCI node will require usb2-lpm-disable.

Signed-off-by: David Lishchyshen <david@daika.dev>
---
 arch/arm64/boot/dts/amlogic/Makefile          |   1 +
 .../amlogic/meson-s4-s905y4-xiaomi-soul.dts   | 172 ++++++++++++++++++
 2 files changed, 173 insertions(+)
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
index 0000000000000..a98c8ac2a8161
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-s4-s905y4-xiaomi-soul.dts
@@ -0,0 +1,172 @@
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
+	led-controller {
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
+		pwm-supply = <&main_5v>;
+
+		pwms = <&pwm_ij 1 1500 0>;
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
+&pwm_gh {
+	status = "okay";
+	pinctrl-0 = <&pwm_g_pins1>;
+	pinctrl-names = "default";
+};
+
+&pwm_ij {
+	status = "okay";
+	pinctrl-0 = <&pwm_j_pins>;
+	pinctrl-names = "default";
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
2.98.0

