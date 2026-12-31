Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.234.120.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798761362;
	b=k34ONLLtTn1amfXiGWi6gs2Q9n1gTcS65mWi+gabKM3mWESsejlkP/RY4ianWnID/a4b
	 5cwcc6rxcyCbTcwEYmT+DGFbuOey1KQy4AbrBLGKNHpk/3UUIMytcJPdGOSAAcCeVbImj
	 p+rjldzht2e/MOj/hrO+3RnoaaWWskVmhrrl8kl5Kb2oKzu5zAZFudGajq0Law+k7/KGQ
	 k4b0ERXLSeLW0rUaONy2b+BKaoZ5YKj/v2MLxEQ3B3OGapl9Q9cmSEzheHPhwhdyYC6Wk
	 2EPgp1Bht//uQHBiYLMKqxYUFEGylZyGqNeY0g/4GsM4mJwiK9MVC669f/Xclzbe5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798761362;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8tGDpSCRlVF+6TeKj0Z5L0Kh7RPIbVv37pUTfoqH9kk=;
	b=04TeKgNKTCsG8YzAJH9Vn8M7Amqum7zIpii5mPISNxqqRQojNVv4Ha4D+NEeFCBkdHVj
	 Tw5labQEVU5wQ5k1DA/oOS8VewpClV5OGUQIUoPAWhltsy89GVvay/XYUEzoNrqGe49Tv
	 aANX9SNo/kg+ph9fxLTGBlWhHhic0ZmX2NcCtWs7cc5UnoHya/32hoJL2ikh9iV95N0Gd
	 I6ryT2hB1XwC5Ii9GUuZqwjaojEkdhkbLCeViLU2ULXLoX8Hjjfbt4IOxTSQDSD5bLJXV
	 mEWpnyEign7ZftxoTHkGZZwZuYu87bGpy7QJ4vSHL3EzUNp5EDOM6zoSeglrDFVTNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=erikinkinen.fi;
	spf=pass smtp.mailfrom=erikinkinen.fi;
	arc=none smtp.remote-ip=172.234.120.78
Received: from mail.erikinkinen.fi (mail.erikinkinen.fi [172.234.120.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B58360A261E;
	Thu, 31 Dec 2026 23:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B58360A261E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=erikinkinen.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=erikinkinen.fi
Received: from toolbx (91-152-59-168.elisa-laajakaista.fi [91.152.59.168])
	by mail.erikinkinen.fi (Postfix) with ESMTPSA id 88F6E20234;
	Thu, 31 Dec 2026 23:55:58 +0000 (UTC)
From: Erik Inkinen <erik.inkinen@erikinkinen.fi>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Igor Belwon <igor.belwon@mentallysanemainliners.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mediatek@lists.infradead.org
Subject: [PATCH 5/6] arm64: dts: mediatek: Add initial MT6878 support
Date: Fri,  1 Jan 2027 01:55:48 +0200
Message-ID: <20261231-mt6878-initial-v1-5-6f23e4566dd1@erikinkinen.fi>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
References: <20261231-mt6878-initial-v1-0-6f23e4566dd1@erikinkinen.fi>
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

From: Igor Belwon <igor.belwon@mentallysanemainliners.org>

Describe the four Cortex-A55 and four Cortex-A78 CPUs, PSCI, GICv3,
the architected timer, watchdog and three UARTs.

Use the CPU IDs, affinities and cache geometry read on the Volla
Phone Plinius. Each A55 has a private 64 KiB L2 and each A78 has a
private 256 KiB L2. All eight CPUs form one DynamIQ cluster and
share a 2 MiB L3. Partition PPI 7 by CPU type and use SPI 35 for
the DSU PMU.

Include the runtime PSCI idle states and their latencies. Omit the
suspend-only state from the idle governor's choices.

Signed-off-by: Igor Belwon <igor.belwon@mentallysanemainliners.org>
[Erik Inkinen: Keep the core devices and UARTs, use the UART reference
 clock, match CPU types and addresses to MIDR and MPIDR, and add cache
 geometry and CPU cooling cells. Include the EL2 virtual timer
 interrupt.]
Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
---
 arch/arm64/boot/dts/mediatek/mt6878.dtsi | 452 +++++++++++++++++++++++
 1 file changed, 452 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mediatek/mt6878.dtsi

diff --git a/arch/arm64/boot/dts/mediatek/mt6878.dtsi b/arch/arm64/boot/dts/mediatek/mt6878.dtsi
new file mode 100644
index 000000000000..6cb4b62edd64
--- /dev/null
+++ b/arch/arm64/boot/dts/mediatek/mt6878.dtsi
@@ -0,0 +1,452 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * MediaTek MT6878 SoC device tree source
+ *
+ * Copyright (c) 2025, Igor Belwon <igor.belwon@mentallysanemainliners.org>
+ * Copyright (c) 2026, Erik Inkinen <erik.inkinen@erikinkinen.fi>
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	#address-cells = <2>;
+	#size-cells = <2>;
+	interrupt-parent = <&gic>;
+
+	clk26m: clock-26000000 {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <26000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu0>;
+				};
+
+				core1 {
+					cpu = <&cpu1>;
+				};
+
+				core2 {
+					cpu = <&cpu2>;
+				};
+
+				core3 {
+					cpu = <&cpu3>;
+				};
+
+				core4 {
+					cpu = <&cpu4>;
+				};
+
+				core5 {
+					cpu = <&cpu5>;
+				};
+
+				core6 {
+					cpu = <&cpu6>;
+				};
+
+				core7 {
+					cpu = <&cpu7>;
+				};
+			};
+		};
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x0>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <267>;
+			cpu-idle-states = <&cpuoff_l>, <&clusteroff_l>, <&mcusysoff_l>,
+					  <&system_vcore>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_0>;
+			#cooling-cells = <2>;
+
+			l2_0: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <65536>;
+				cache-line-size = <64>;
+				cache-sets = <256>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu1: cpu@100 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x100>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <267>;
+			cpu-idle-states = <&cpuoff_l>, <&clusteroff_l>, <&mcusysoff_l>,
+					  <&system_vcore>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_1>;
+			#cooling-cells = <2>;
+
+			l2_1: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <65536>;
+				cache-line-size = <64>;
+				cache-sets = <256>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu2: cpu@200 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x200>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <267>;
+			cpu-idle-states = <&cpuoff_l>, <&clusteroff_l>, <&mcusysoff_l>,
+					  <&system_vcore>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_2>;
+			#cooling-cells = <2>;
+
+			l2_2: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <65536>;
+				cache-line-size = <64>;
+				cache-sets = <256>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu3: cpu@300 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a55";
+			reg = <0x300>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <267>;
+			cpu-idle-states = <&cpuoff_l>, <&clusteroff_l>, <&mcusysoff_l>,
+					  <&system_vcore>;
+			i-cache-size = <32768>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <128>;
+			d-cache-size = <32768>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_3>;
+			#cooling-cells = <2>;
+
+			l2_3: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <65536>;
+				cache-line-size = <64>;
+				cache-sets = <256>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu4: cpu@400 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a78";
+			reg = <0x400>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			cpu-idle-states = <&cpuoff_b>, <&clusteroff_b>, <&mcusysoff_b>,
+					  <&system_vcore>;
+			i-cache-size = <65536>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <65536>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_4>;
+			#cooling-cells = <2>;
+
+			l2_4: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <262144>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu5: cpu@500 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a78";
+			reg = <0x500>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			cpu-idle-states = <&cpuoff_b>, <&clusteroff_b>, <&mcusysoff_b>,
+					  <&system_vcore>;
+			i-cache-size = <65536>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <65536>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_5>;
+			#cooling-cells = <2>;
+
+			l2_5: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <262144>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu6: cpu@600 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a78";
+			reg = <0x600>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			cpu-idle-states = <&cpuoff_b>, <&clusteroff_b>, <&mcusysoff_b>,
+					  <&system_vcore>;
+			i-cache-size = <65536>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <65536>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_6>;
+			#cooling-cells = <2>;
+
+			l2_6: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <262144>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		cpu7: cpu@700 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a78";
+			reg = <0x700>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			cpu-idle-states = <&cpuoff_b>, <&clusteroff_b>, <&mcusysoff_b>,
+					  <&system_vcore>;
+			i-cache-size = <65536>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <65536>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_7>;
+			#cooling-cells = <2>;
+
+			l2_7: l2-cache {
+				compatible = "cache";
+				cache-level = <2>;
+				cache-size = <262144>;
+				cache-line-size = <64>;
+				cache-sets = <512>;
+				cache-unified;
+				next-level-cache = <&l3_0>;
+			};
+		};
+
+		idle-states {
+			entry-method = "psci";
+
+			mcusysoff_b: cluster-mcusys-off-b {
+				compatible = "arm,idle-state";
+				entry-latency-us = <648>;
+				exit-latency-us = <1172>;
+				local-timer-stop;
+				min-residency-us = <4570>;
+				arm,psci-suspend-param = <0x02010007>;
+			};
+
+			mcusysoff_l: cluster-mcusys-off-l {
+				compatible = "arm,idle-state";
+				entry-latency-us = <863>;
+				exit-latency-us = <1237>;
+				local-timer-stop;
+				min-residency-us = <5700>;
+				arm,psci-suspend-param = <0x02010007>;
+			};
+
+			clusteroff_b: cluster-off-b {
+				compatible = "arm,idle-state";
+				entry-latency-us = <50>;
+				exit-latency-us = <144>;
+				local-timer-stop;
+				min-residency-us = <2460>;
+				arm,psci-suspend-param = <0x01010001>;
+			};
+
+			clusteroff_l: cluster-off-l {
+				compatible = "arm,idle-state";
+				entry-latency-us = <57>;
+				exit-latency-us = <134>;
+				local-timer-stop;
+				min-residency-us = <5700>;
+				arm,psci-suspend-param = <0x01010001>;
+			};
+
+			system_vcore: cluster-system-vcore {
+				compatible = "arm,idle-state";
+				entry-latency-us = <2400>;
+				exit-latency-us = <4800>;
+				local-timer-stop;
+				min-residency-us = <35200>;
+				arm,psci-suspend-param = <0x020100ff>;
+			};
+
+			cpuoff_b: cpu-off-b {
+				compatible = "arm,idle-state";
+				entry-latency-us = <35>;
+				exit-latency-us = <82>;
+				local-timer-stop;
+				min-residency-us = <1890>;
+				arm,psci-suspend-param = <0x00010000>;
+			};
+
+			cpuoff_l: cpu-off-l {
+				compatible = "arm,idle-state";
+				entry-latency-us = <25>;
+				exit-latency-us = <57>;
+				local-timer-stop;
+				min-residency-us = <5700>;
+				arm,psci-suspend-param = <0x00010000>;
+			};
+		};
+
+		l3_0: l3-cache {
+			compatible = "cache";
+			cache-level = <3>;
+			cache-size = <2097152>;
+			cache-line-size = <64>;
+			cache-sets = <2048>;
+			cache-unified;
+		};
+	};
+
+	pmu-a55 {
+		compatible = "arm,cortex-a55-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_a55>;
+	};
+
+	pmu-a78 {
+		compatible = "arm,cortex-a78-pmu";
+		interrupts = <GIC_PPI 7 IRQ_TYPE_LEVEL_HIGH &ppi_a78>;
+	};
+
+	pmu-dsu {
+		compatible = "arm,dsu-pmu";
+		cpus = <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>,
+		       <&cpu4>, <&cpu5>, <&cpu6>, <&cpu7>;
+		interrupts = <GIC_SPI 35 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+
+	psci {
+		compatible = "arm,psci-1.0";
+		method = "smc";
+	};
+
+	soc {
+		compatible = "simple-bus";
+		ranges;
+		#address-cells = <2>;
+		#size-cells = <2>;
+
+		gic: interrupt-controller@c000000 {
+			compatible = "arm,gic-v3";
+			reg = <0 0x0c000000 0 0x40000>,
+			      <0 0x0c040000 0 0x200000>;
+			#address-cells = <0>;
+			#interrupt-cells = <4>;
+			interrupt-controller;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			ppi-partitions {
+				ppi_a55: interrupt-partition-0 {
+					affinity = <&cpu0>, <&cpu1>, <&cpu2>, <&cpu3>;
+				};
+
+				ppi_a78: interrupt-partition-1 {
+					affinity = <&cpu4>, <&cpu5>, <&cpu6>, <&cpu7>;
+				};
+			};
+		};
+
+		uart0: serial@11001000 {
+			compatible = "mediatek,mt6878-uart", "mediatek,mt6577-uart";
+			reg = <0 0x11001000 0 0x1000>;
+			interrupts = <GIC_SPI 397 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&clk26m>;
+
+			status = "disabled";
+		};
+
+		uart1: serial@11002000 {
+			compatible = "mediatek,mt6878-uart", "mediatek,mt6577-uart";
+			reg = <0 0x11002000 0 0x1000>;
+			interrupts = <GIC_SPI 398 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&clk26m>;
+
+			status = "disabled";
+		};
+
+		uart2: serial@11003000 {
+			compatible = "mediatek,mt6878-uart", "mediatek,mt6577-uart";
+			reg = <0 0x11003000 0 0x1000>;
+			interrupts = <GIC_SPI 399 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&clk26m>;
+
+			status = "disabled";
+		};
+
+		watchdog: watchdog@1c00a000 {
+			compatible = "mediatek,mt6878-wdt";
+			reg = <0 0x1c00a000 0 0x100>;
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 12 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
