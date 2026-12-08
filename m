Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796715146;
	b=NQVB6DOOHklgwxoxyJC5ZWjgE+IRHYdYnaSKTm/ptMOzPxi55IOV9QCoCtBdV907rdkl
	 WPe/TAznwuJdseix6TR2svJL/yBVFfAPVXyQPsor0rGwV1anrCzEtyX1nF8aPOVIUp1UO
	 6diW2xg19tM23Ch0vXReL50lr5+QcsGqUOhn+xmd5MEgWAF7g/lAn+hqybHdACpuaa0Jz
	 N7A1nsUHgVRN2gxlgsQijc/Wx4xrAVK/ncjW65FnP5D5SvP1rJgR6AC50/9PPaAo3+SXJ
	 MJvK0K6rtkHIUZ/QImzwP3ynC5FEZ8pe49L7x1ChULJZ5c/HOJCOwV6fLOCe9shm4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796715146;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Debian-User;
	bh=coijC6Xf+FV18QWUA9BBWpvYxr/fwO5szKhQq32aP2k=;
	b=WMBJmOHc6KPUP+k3JmQVIUlKz4hdz+AiGxhU+XVRiFG6oz9NQXNuV7vGOYJQI5JZJA7c
	 xhC8kdiDncR0SOhkEeB7+aG35uZA3mHeUOq4AMsA+8Zy9KVVVdddIskdj6QU1u4jHIDYd
	 NUTwQnGlPaHKe0YzO/fGdlfTyr/9SQJp1HxT2GauWWYMGcAK5N3RNH0D6j284kFFOIzOS
	 OOrWBB5BQEP3hPT1ZOmMF+uTu4UQEFOPpe2h7r/Ky5SJZ8x51hiN2D1kU4ao2kiRe4YTo
	 3nHd6kyYMZO4QZuz5wyvRan/dyuuyvrLCLmuqzYengq3Z3SOeWNDE89EeSKT9U8aSLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=SwLoTLr2;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1228606A31D;
	Tue,  8 Dec 2026 07:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1228606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=SwLoTLr2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=coijC6Xf+FV18QWUA9BBWpvYxr/fwO5szKhQq32aP2k=; b=SwLoTLr246zWRI4DLFUetsTeTw
	FopGbLwrg+11vKun7U5AGHAkixilb2jFEbIncu1azWfAFGAtQx4lBa5WPtmS09rtenu0b3hKNG/+l
	JHmEZzrM8o8gOC1VKmAcOcJ4YvQ7jLnTUyFQMxFSaORtBik+dxPJNHWtNjfQq+jQXJWPitCPjv6zm
	NL79ulwibHvCd9AwNoeGCNshyccKmSRAh1YPFVGURll0Tn7w3TNDJAD1qIxexIfre/qpZXUr7QdfY
	qTjpq0kt1nAPn6G4Bazwf2CiWy6ByQ7lLVbMcw7tgCzI+KykjBvoV0xzBHqlCdeTZlhXaPXrRdBZ6
	YxhuMeIg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xapgV-0061sI-2v;
	Tue, 08 Dec 2026 07:32:24 +0000
From: Emfox Zhou <emfox@debian.org>
To: linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	arnd@arndb.de,
	daniel@thingy.jp,
	romain.perier@gmail.com
Subject: [PATCH 3/4] arm64: dts: mstar: add the M7642 SoC
Date: Tue,  8 Dec 2026 15:31:43 +0800
Message-ID: <20261208073144.2257688-4-emfox@debian.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208073144.2257688-1-emfox@debian.org>
References: <20261208073144.2257688-1-emfox@debian.org>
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
X-Debian-User: emfox

The m7642 is a TV SoC that MediaTek markets as the MT9652: four
Cortex-A73 cores, a GIC-400, the ARMv8 architected timer and an 8250
UART with an eight-byte register stride.

Signed-off-by: Emfox Zhou <emfox@debian.org>
---
 MAINTAINERS                          |  6 +++
 arch/arm64/Kconfig.platforms         | 14 +++++
 arch/arm64/boot/dts/Makefile         |  1 +
 arch/arm64/boot/dts/mstar/Makefile   |  2 +
 arch/arm64/boot/dts/mstar/m7642.dtsi | 80 ++++++++++++++++++++++++++++
 5 files changed, 103 insertions(+)
 create mode 100644 arch/arm64/boot/dts/mstar/Makefile
 create mode 100644 arch/arm64/boot/dts/mstar/m7642.dtsi

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82..68e610d6d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3340,6 +3340,12 @@ F:	drivers/watchdog/msc313e_wdt.c
 F:	include/dt-bindings/clock/mstar-*
 F:	include/dt-bindings/gpio/msc313-gpio.h
 
+ARM/MSTAR ARM64 TV SoC SUPPORT
+M:	Emfox Zhou <emfox@debian.org>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	arch/arm64/boot/dts/mstar/
+
 ARM/NOMADIK/Ux500 ARCHITECTURES
 M:	Linus Walleij <linusw@kernel.org>
 L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
diff --git a/arch/arm64/Kconfig.platforms b/arch/arm64/Kconfig.platforms
index 49dcd7be8..65eb05f57 100644
--- a/arch/arm64/Kconfig.platforms
+++ b/arch/arm64/Kconfig.platforms
@@ -308,6 +308,20 @@ config ARCH_MA35
 	help
 	  This enables support for the ARMv8 based Nuvoton MA35 series SoCs.
 
+config ARCH_MSTAR
+	bool "MStar TV SoCs"
+	select ARM_GIC
+	select HAVE_ARM_ARCH_TIMER
+	help
+	  This enables support for MStar TV SoCs, now part of MediaTek.
+
+	  These are arm64 television SoCs with Cortex-A73 cores and the usual
+	  ARM peripherals: a GIC-400, the architected timer and 8250 UARTs
+	  behind a register window with an eight-byte stride.
+
+	  Currently covers the m7642, which MediaTek markets as the MT9652,
+	  and the boards built on it.
+
 config ARCH_NPCM
 	bool "Nuvoton NPCM Architecture"
 	select PINCTRL
diff --git a/arch/arm64/boot/dts/Makefile b/arch/arm64/boot/dts/Makefile
index f2d7cd6eb..249fa4778 100644
--- a/arch/arm64/boot/dts/Makefile
+++ b/arch/arm64/boot/dts/Makefile
@@ -26,6 +26,7 @@ subdir-y += lg
 subdir-y += marvell
 subdir-y += mediatek
 subdir-y += microchip
+subdir-y += mstar
 subdir-y += nuvoton
 subdir-y += nvidia
 subdir-y += qcom
diff --git a/arch/arm64/boot/dts/mstar/Makefile b/arch/arm64/boot/dts/mstar/Makefile
new file mode 100644
index 000000000..ecf49c66a
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0
+dtb-$(CONFIG_ARCH_MSTAR) += m7642-ffalcon-65s535d-pro.dtb
diff --git a/arch/arm64/boot/dts/mstar/m7642.dtsi b/arch/arm64/boot/dts/mstar/m7642.dtsi
new file mode 100644
index 000000000..10cf8eb53
--- /dev/null
+++ b/arch/arm64/boot/dts/mstar/m7642.dtsi
@@ -0,0 +1,80 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * MStar m7642, marketed by MediaTek as the MT9652.
+ *
+ * The UARTs on this SoC have an eight-byte register stride, which reg-shift
+ * describes below.
+ */
+
+#include <dt-bindings/interrupt-controller/arm-gic.h>
+
+/ {
+	compatible = "mstar,m7642";
+	#address-cells = <2>;
+	#size-cells = <2>;
+	interrupt-parent = <&gic>;
+
+	psci {
+		compatible = "arm,psci-0.2";
+		method = "smc";
+	};
+
+	cpus {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		cpu0: cpu@0 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x0>;
+			enable-method = "psci";
+		};
+
+		cpu1: cpu@1 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x1>;
+			enable-method = "psci";
+		};
+
+		cpu2: cpu@2 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x2>;
+			enable-method = "psci";
+		};
+
+		cpu3: cpu@3 {
+			device_type = "cpu";
+			compatible = "arm,cortex-a73";
+			reg = <0x3>;
+			enable-method = "psci";
+		};
+	};
+
+	gic: interrupt-controller@16001000 {
+		compatible = "arm,gic-400";
+		reg = <0x0 0x16001000 0x0 0x1000>,	/* GICD */
+		      <0x0 0x16002000 0x0 0x2000>;	/* GICC */
+		interrupt-controller;
+		#interrupt-cells = <3>;
+	};
+
+	timer {
+		compatible = "arm,armv8-timer";
+		clock-frequency = <12000000>;
+		interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 14 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
+			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
+	};
+
+	uart0: serial@1f201300 {
+		compatible = "ns16550a";
+		reg = <0x0 0x1f201300 0x0 0x100>;
+		clock-frequency = <123000000>;
+		reg-shift = <3>;
+		reg-io-width = <4>;
+		interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>;
+	};
+};
