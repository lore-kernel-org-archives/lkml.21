Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695699;
	b=WvTP3svwHv3gbw10lCprVThfob9yJgDNjA+7mDW/wWZ+294SQBc8KdqD2IPKUfIiXKPK
	 UhZWlN15Uc30z3YFKhYgsoOvvrpFnXryWHODr4d/WyFIkPZfVXFL84ffQx2gcrd/DWOeZ
	 +9hfSnJ/m+QHOVIKC7AvPRpzDZj8HNqdDDiKo5oWWYV3SyjaM3CFeR1y/moF8QcvqnS3j
	 Fjc2VKct90vbamS/EDDedACXeETkUPDxXdx87SvnaGBh8FL/zvTUsAHEe6MfdcMG0XhIK
	 PBmEWV6UVbyj6iKTGM0Ch37yVmFafXW1fsEdG/xGlR6YQA376iQrXv2Yqj9BU0Lb11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
	b=0sbQoDG59Os0rlcwbcii7vdRc3LLSpYXsmH7n72Ke6h237g0I9X1KUcrzmjhDgux7GpZ
	 zF6i1kp0307vhn03TwQzN9BGoW4e7bGxAKYs5L2CpRrEC45QlPi84Z6voz6oEwwCxJGO5
	 +sHJnwg7DPI3yk6M7rbb2Op1Nchqj9bg3HuryNgrpJLvljH+wGvE18CDrMH4KouwbocAS
	 om9g2RKw9RjsyMDWtcQHdvnP9UmPK6UbPy4kKs00OHVkRzdu/7dtPNB9oxulH1u0q3djJ
	 PXCRwER+3kjBf/bqWFu5dri3Vz3QG4K/e+HWYjdw5MVetMoy55sFUj63yIStnN9yroQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb9pbdzp;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74736606A336
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74736606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hb9pbdzp
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b567ae3c66so1352334a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 07:54:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695698; x=1798300498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
        b=Hb9pbdzprIydcESsOoOE7FeKpEbYDx+h0qxKZJpvuwrHpAMMjCjU1w2VIO4PNlV0hN
         49yhFHVleCbq+fkwWE4skLFSgzgUTXBiYyP/BYP/xpZ+jFbxmB+l9Vm9j6DKmqjkOCUq
         Ef4QzA8RJao2xS/yjE1/UA3JqjQtYYP2BQP1YsgutUbY60V6+gkZeFSKgvSsiYxhGbIG
         O9rI3brp4equF7oIrFYN26eNjy4G3Ydqfi1mEcg6Ruw083bYUzSzisP2Oi9Vovuoc/3u
         NQCR8Hk18lyi8s3RlAqBQ18yN9UF3nhWB+xhU/NmsGp58ZRti/d2zCf3IY49E4TNQoKD
         gNTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695698; x=1798300498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VU/unCTvULJkibbdUswDangr9Vy+zH/DtI6TT3Ypgxg=;
        b=O4n21Qr14YqYLJgKmP18gbXc26pqRaQq8Ye28M8cA1ofXEGNdRfbEUdCNBoT26Bo83
         qsRQR+mApPHdTlEQURlTMxjGwYtt6OpU2Avw7izHN2ST6MJHu6i3csu34Ht1e26hiPZJ
         hCH0wh2nbR7TCAL+x59HrS+QA2RLpsAbXjk3BfPIKZ0g4ulrepO+zFY6O9KZ4105RXKj
         NdFc8BF5KjjU56uRw6fokT8hdtMxhA6hHHCRZ2RtCVasGofJTpPFAhBZBdUcE9jvHmzq
         ztbX1UGTjRo9btbO/11+tJ3PvFW9W6nqAlbe5pjN8pGfHoxkWi74oAZppa6BCvlfrfow
         S3dA==
X-Forwarded-Encrypted: i=1; AL+hErHG2P9O7lIJXW7Vviakwc5eenMTovPR9MftO7EUl80qqS2QMaARjTexly2xu613Xiw8sjflMIQHZyBIHSI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFg2ELVvLfrsUceZpZ0+/CeW3NJN5Dpauz383t7qd/karqSGF9g
	ML93emOdlUnEKb0njFpS5DT27jfMec1K/pV3RxuxxNP8Usc/GSjuDMgn
X-Gm-Gg: AZFdTZec9PPPER3I8EJ013ZlzO+NrAcL9gvkBSP8WwjXibXx9fjSj11SZcogwYujoWK
	4WAp/KNt0mX8PJ64SO/8KPY/NcQ3KJ65tSWvqZdv04/sNnfLfL6cE/r5/FZp3axCTBZd+u1QCl6
	brityiGyTYccPBhzUmd8YuixVjGV8I6Jqb3dsdMicY6TF8mI58GVQ6CPznLgQVnalenEXzEuG1R
	PdSbhTfxvXqsQ93MQcJGqaNRKvnCLws/MsGWDPDE1b1AC/4QViUSyfOESwUSVSxUBR35UKuj/Bo
	MLvM0vo0HZacvfufP0MCSGuqhYpyWSukewzYMNbfBv8y3oyv5fgKzjzP+7vGpm+ZC5vCnDz2uqz
	QnoaM+pqbT4flmG2EOtkO67My/yqJhaHw4AuXkzVCN5+TBvJUFYvuJSqHdvdIFoE8d8sG+T7fXD
	wYdEJYX0NRJxsbTQ1QCifR2Iopx8gU718JrW/rA9Rd/TL0qbJhiR6W/F2+wLM9nG4oy8c5FUIF8
	31Cm0ArxdtLpQFtV6XgsQkB/XREox1WWwp/JfY63xdJNoQZHBffHlNGbKnV5hjw+ooX5bZ6UpBs
	gzmLU9yWLrBmqIfaQc+vBQDT2UZuMN+R4OvgPsaDFUJxFnyNfK97hKrz5E4=
X-Received: by 2002:a17:90b:4ad0:b0:3ab:2d17:51c5 with SMTP id 98e67ed59e1d1-3b9b35f174emr1925245a91.6.1797695697723;
        Sat, 19 Dec 2026 07:54:57 -0800 (PST)
Received: from m3pro ([36.110.14.146])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4f5ffdsm5243464a91.3.2026.12.19.07.54.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 07:54:57 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	soc@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 5/7] arm64: dts: phytium: add PE2204 SoC and Phytium Pi V3 board dts
Date: Sat, 19 Dec 2026 23:54:03 +0800
Message-ID: <20261219155405.37268-6-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219155405.37268-1-idleassetsd@gmail.com>
References: <20261219155405.37268-1-idleassetsd@gmail.com>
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

Add minimal bootable Device Tree sources for the Phytium PE2204 (E2000Q)
SoC and Phytium Pi V3 single-board computer, describing the big.LITTLE
FTC664/FTC310 CPU topology, PSCI, GICv3/ITS with PPI partitions, ARMv8
architected timer, memory node, and PL011 UART console with its fixed
100 MHz clock.

Based on original work by Shaojun Yang <yangshaojun@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 arch/arm64/boot/dts/Makefile                  |   1 +
 arch/arm64/boot/dts/phytium/Makefile          |   2 +
 .../boot/dts/phytium/pe2204-phytiumpi-v3.dts  |  33 +++
 arch/arm64/boot/dts/phytium/pe2204.dtsi       | 226 ++++++++++++++++++
 4 files changed, 262 insertions(+)
 create mode 100644 arch/arm64/boot/dts/phytium/Makefile
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
 create mode 100644 arch/arm64/boot/dts/phytium/pe2204.dtsi

diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb569..4605ba7f0fc8 100644
--- a/arch/arm64/boot/dts/Makefile
+++ b/arch/arm64/boot/dts/Makefile
@@ -28,6 +28,7 @@ subdir-y += mediatek
 subdir-y += microchip
 subdir-y += nuvoton
 subdir-y += nvidia
+subdir-y += phytium
 subdir-y += qcom
 subdir-y += realtek
 subdir-y += renesas
diff --git a/arch/arm64/boot/dts/phytium/Makefile b/arch/arm64/boot/dts/phytium/Makefile
new file mode 100644
index 000000000000..e7d9cbff5710
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_PHYTIUM) += pe2204-phytiumpi-v3.dtb
diff --git a/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
new file mode 100644
index 000000000000..fbd6915f9266
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204-phytiumpi-v3.dts
@@ -0,0 +1,33 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Source for Phytium Pi V3 (PE2204)
+ *
+ * Copyright (c) 2023-2024 Phytium Technology Co., Ltd.
+ */
+
+/dts-v1/;
+
+#include "pe2204.dtsi"
+
+/ {
+	model = "Phytium Pi V3";
+	compatible = "phytium,pe2204-phytiumpi-v3", "phytium,pe2204";
+
+	aliases {
+		serial1 = &uart1;
+	};
+
+	chosen {
+		stdout-path = "serial1:115200n8";
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		/* Populated by bootloader via standard FDT memory fixup */
+		reg = <0x0 0x80000000 0x0 0x0>;
+	};
+};
+
+&uart1 {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/phytium/pe2204.dtsi b/arch/arm64/boot/dts/phytium/pe2204.dtsi
new file mode 100644
index 000000000000..aecf8d3cfd2e
--- /dev/null
+++ b/arch/arm64/boot/dts/phytium/pe2204.dtsi
@@ -0,0 +1,226 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Device Tree Include for Phytium PE2204 SoC family
+ *
+ * Copyright (c) 2021-2024 Phytium Technology Co., Ltd.
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	interrupt-parent = <&gic>;
+	#address-cells = <2>;
+	#size-cells = <2>;
+
+	sysclk_100mhz: clock-100mhz {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <100000000>;
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu-map {
+			cluster0 {
+				core0 {
+					cpu = <&cpu_b0>;
+				};
+			};
+
+			cluster1 {
+				core0 {
+					cpu = <&cpu_b1>;
+				};
+			};
+
+			cluster2 {
+				core0 {
+					cpu = <&cpu_l0>;
+				};
+
+				core1 {
+					cpu = <&cpu_l1>;
+				};
+			};
+		};
+
+		cpu_b0: cpu@0 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x0>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b0>;
+		};
+
+		cpu_b1: cpu@100 {
+			device_type = "cpu";
+			compatible = "phytium,ftc664";
+			reg = <0x100>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <1024>;
+			i-cache-size = <0xc000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <256>;
+			next-level-cache = <&l2_b1>;
+		};
+
+		cpu_l0: cpu@200 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x200>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		cpu_l1: cpu@201 {
+			device_type = "cpu";
+			compatible = "phytium,ftc310";
+			reg = <0x201>;
+			enable-method = "psci";
+			capacity-dmips-mhz = <516>;
+			i-cache-size = <0x8000>;
+			i-cache-line-size = <64>;
+			i-cache-sets = <256>;
+			d-cache-size = <0x8000>;
+			d-cache-line-size = <64>;
+			d-cache-sets = <128>;
+			next-level-cache = <&l2_little>;
+		};
+
+		l2_b0: l2-cache0 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_b1: l2-cache1 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x100000>;
+			cache-line-size = <64>;
+			cache-sets = <1024>;
+		};
+
+		l2_little: l2-cache2 {
+			compatible = "cache";
+			cache-level = <2>;
+			cache-unified;
+			cache-size = <0x40000>;
+			cache-line-size = <64>;
+			cache-sets = <256>;
+		};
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
+		dma-coherent;
+
+		uart0: serial@2800c000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800c000 0x0 0x1000>;
+			interrupts = <GIC_SPI 83 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart1: serial@2800d000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800d000 0x0 0x1000>;
+			interrupts = <GIC_SPI 84 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart2: serial@2800e000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800e000 0x0 0x1000>;
+			interrupts = <GIC_SPI 85 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		uart3: serial@2800f000 {
+			compatible = "arm,pl011", "arm,primecell";
+			reg = <0x0 0x2800f000 0x0 0x1000>;
+			interrupts = <GIC_SPI 86 IRQ_TYPE_LEVEL_HIGH 0>;
+			clocks = <&sysclk_100mhz>, <&sysclk_100mhz>;
+			clock-names = "uartclk", "apb_pclk";
+
+			status = "disabled";
+		};
+
+		gic: interrupt-controller@30800000 {
+			compatible = "arm,gic-v3";
+			reg = <0x0 0x30800000 0x0 0x20000>,
+			      <0x0 0x30880000 0x0 0x80000>;
+			ranges;
+			#address-cells = <2>;
+			#size-cells = <2>;
+			interrupt-controller;
+			#interrupt-cells = <4>;
+			interrupts = <GIC_PPI 9 IRQ_TYPE_LEVEL_HIGH 0>;
+
+			its: msi-controller@30820000 {
+				compatible = "arm,gic-v3-its";
+				reg = <0x0 0x30820000 0x0 0x20000>;
+				msi-controller;
+				#msi-cells = <1>;
+			};
+
+			ppi-partitions {
+				ppi_partition0: interrupt-partition-0 {
+					affinity = <&cpu_l0>, <&cpu_l1>;
+				};
+
+				ppi_partition1: interrupt-partition-1 {
+					affinity = <&cpu_b0>, <&cpu_b1>;
+				};
+			};
+		};
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_HIGH 0>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_HIGH 0>;
+	};
+};
-- 
2.54.0 (Apple Git-157)

