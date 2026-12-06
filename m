Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585741;
	b=DqTy/+iVyjIBi5DnYfD91gL0z8k9qhDLEiMxWY6ERj5oZ2WjQdS8t4FWJfBgSer/DDCi
	 UG5ZNhyr3ez4hfKoH7Pun8RGjNMIcya9uVRjy1aFNLndD6MvU5qGKs4y10i2mi1gxORQz
	 G7oqbnBzBYP2RvGx80qoBdkTyLH/uJ4wKnM9mfiZW4RuW4wSAYutlSfU6mkpdpvnd+66W
	 Vx08OpcfIf6JNlQuZz+Fbquc5tqfJFdmXnij7r2BMHJJuNCEninEY2dkuB0oxdqqz3do2
	 87Z+ejPmYJBBZmmd8a8hiVX5f6ftrlRsGAoHOaz/Q59znwVbrbWj3Zxl3F1uxYzImXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=;
	b=yKYRLNGhLml4eZ3KuRh4Ivp+gfqvjNX+pTir/ZMsihXawGWRrbPeHg3EXAmNirsFy3pl
	 BGHoGPACJXikIAWtD8C3zqxVo5NQ1FW0ZOW7OTofCU3Nc2ip+7vLs4uADt1tJdlkWJADF
	 PvUhHhlrcumXHwAGFWbBWBkuHfqByRmLyy+cC/ObhVacWGvyMOCA4UPLDCXYGue6EOsa8
	 LZabGeCfOdU/B1oVSfwp37iIi4qjfNGBgjbyNH+LhKcOaouD1vMA1PSyt2tR8zINTdlhv
	 MAcUH5MnG1acHs6HNgfkaxlS+ugXxeiHzHUOxubMf2Gx4miHi3ooTB1Sy4RuUE8FvRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCT0ecJs;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC3E606A683
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 19:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC3E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCT0ecJs
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1805103f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585739; x=1797190539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=;
        b=nCT0ecJsG9E+S622x7w/YMtDufz41mek3B+rS1FFMo3HpWjScsb2YJRcBAGbPertSn
         aKK6EhGjo9ongHxoQFhyWvZu917XK8qEkD2qtk5l/t8Qjnu1Tmc2SMyh4FKwRZJC0nC+
         GrK2CDuF7g4JnAIbYdrF3CMSSKX7XRklUwcxZtY7gSROmkUkOAPJjzunt2qgN5JWB4oZ
         65YxPFL/Z0JEavDzPaUDVW7nI19Wa8huNfQ+eXNyLpL1fAaujTBQX9gKaThSBinvEnWO
         oBRhESq5NMB2ptCyKQ2RAUNbUHp/1t1PyKKqO4+A+wOrs0r8oT00lQNsFU5DRXDhkdTL
         a8Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585739; x=1797190539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=830a62MbN2fmsR/LyuqPjtnnTMPY5IhHeb7RbYPZoWU=;
        b=AZTT+QVXKh9MGgboyQPTUE3uPmnNVPw/yW/YCjY2gueFeJZv0uAkqMEq4Dey/iuQn1
         iYj407+PoyOYZTUEZWy1HjH+a7IovY4nERIA1YYLD9cbQVcvg2pVT1qdoOkl3DCb8oXn
         FfYLNuBQuL7+gNSWzR8aj7AZKA5edndhGodzCTqd/V6yA9nUwo6mbAEUZ10FclHE3wVd
         lD0EL/NlBUPRg5tJjJamxnNDOZiC9x7fYu7zQBiXO6FyV4lzUvcsPkBnQCpGOee2trPB
         XUTbiMeITBNhwoCPURbruSFcsTPePU5YQvSlmGK8s95NxeHhwCtoe5KfKgBHeDFIh5nZ
         3WmA==
X-Forwarded-Encrypted: i=1; AL+hErFr9axIeq9KphG0Hdr+d3M7Ow7UhBsfGgp0FestnNH/YAXymZ6rDloPVoQ8TT/EdJ4iRlf9GEIGUQqGmQU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuDSPrR0oBu1La8bsMyguGaDiS1mD3f1M/NI7/opVfrNz6w0ve
	MOvYFbBIQpJyE6yMzFuCKM7u9VnKP40bsYTsD7z9wWmaqVmDmvW0KeRY
X-Gm-Gg: AZFdTZdGpsRQqxJxNsq9WSZBfUKogjSU8+Pcwlse8lEd2PYE9/1wCDxC8xEWHnX+K15
	mO7THT53+vlRAFbLR1UmQ3DfTVqdy34mxhnSW38ZvwMkYeOFHt4LGTQmbds1nuMVtioEbq3ejPI
	HuM5ZV6bbWpk4MmDzf2nv9UuQAn6R/iNf6SWWssduJOzWJUK6t1RruuRBbz4WSBhDCWsVUu6bha
	Z6JD28DgRyNxGWdg/0yjKTuolCFZpgVRVkYxLRX2h3Ac3rD215Jrug1mGX/adCF697KewY+B81g
	X9wglmnoP34J8P4iWJnCXthsCLhKPrPvm58nIWXyNYyeRA1Ss4MMyKWDZZZrgNCHyh6klIo/lgl
	21Sjrc6+dlf0VFTxq1xd+SFIOq3Po07JYYfZBd5oht951WqAfpFpEunYi5ffyl0IwJzqd234QV7
	B94zq5rHzBlvVCJpf7V++RuP+rDyZXaWTeCJIv91xiywZbhI0YXCwo4tmURTFApQqUn9SplAntB
	BXW5KsyLfcYrhOkxA7EvVy7ky71oxF23QJIYtJlpD2OXRzlEeUGbY5++r5Uk9e3Az6ac08JpBaH
	wK9GvkYo0rUQvqG13xdna9yjrA==
X-Received: by 2002:a5d:5d12:0:b0:4cf:fdcd:68dc with SMTP id ffacd0b85a97d-4cffdcd6b0amr25214427f8f.31.1796585739347;
        Sun, 06 Dec 2026 11:35:39 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm18977134f8f.22.2026.12.06.11.35.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:39 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v2 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sun,  6 Dec 2026 20:35:28 +0100
Message-ID: <20261206193528.136838-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

BCM6755, 512 MiB RAM, 256 MiB NAND, CFE bootloader.

Working: serial, 4 CPUs, watchdog, reboot and NAND (read-only, stock
layout). The base MAC address in the CFE NVRAM is described as an NVMEM
cell for the Ethernet controller, which will be added together with its
binding.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 132 ++++++++++++++++++
 2 files changed, 133 insertions(+)
 create mode 100644 arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts

diff --git a/arch/arm/boot/dts/broadcom/Makefile b/arch/arm/boot/dts/broadcom/Makefile
index 2552e11b5e31..84e5d0d049cb 100644
--- a/arch/arm/boot/dts/broadcom/Makefile
+++ b/arch/arm/boot/dts/broadcom/Makefile
@@ -38,6 +38,7 @@ dtb-$(CONFIG_ARCH_BCM2835) += \
 	bcm2835-rpi-zero.dtb \
 	bcm2835-rpi-zero-w.dtb
 dtb-$(CONFIG_ARCH_BCMBCA) += \
+	bcm6755-asus-rt-ax56u.dtb \
 	bcm6846-genexis-xg6846b.dtb \
 	bcm947622.dtb \
 	bcm963138.dtb \
diff --git a/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
new file mode 100644
index 000000000000..cad20ec1bf5b
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,132 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Stock CFE has no PSCI, so the SoC uses brcm,bca-smp for the secondary CPUs.
+ */
+
+/dts-v1/;
+
+#include "bcm47622.dtsi"
+
+/ {
+	model = "ASUS RT-AX56U";
+	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcm47622",
+		     "brcm,bcmbca";
+
+	aliases {
+		serial0 = &uart0;
+	};
+
+	chosen {
+		stdout-path = "serial0:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x0 0x20000000>;
+	};
+};
+
+&{/psci} {
+	status = "disabled";
+};
+
+&CA7_0 {
+	enable-method = "brcm,bca-smp";
+};
+
+&CA7_1 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&CA7_2 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&CA7_3 {
+	enable-method = "brcm,bca-smp";
+	cpu-release-addr = <0xff800568>;
+};
+
+&uart0 {
+	status = "okay";
+};
+
+&mdio {
+	status = "okay";
+
+	wan_phy: ethernet-phy@8 {
+		reg = <8>;
+	};
+};
+
+&nand_controller {
+	brcm,wp-not-connected;
+	status = "okay";
+};
+
+&nandcs {
+	brcm,nand-ecc-use-strap;
+
+	/* stock layout */
+	partitions {
+		compatible = "fixed-partitions";
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		partition@0 {
+			label = "cferom";
+			reg = <0x0 0x100000>;
+			read-only;
+
+			nvmem-layout {
+				compatible = "fixed-layout";
+				#address-cells = <1>;
+				#size-cells = <1>;
+
+				base_mac_addr: mac@106a0 {
+					reg = <0x106a0 0x6>;
+				};
+			};
+		};
+
+		partition@100000 {
+			label = "image";
+			reg = <0x100000 0x5f00000>;
+			read-only;
+		};
+
+		partition@6000000 {
+			label = "image_update";
+			reg = <0x6000000 0x5f00000>;
+			read-only;
+		};
+
+		partition@bf00000 {
+			label = "misc1";
+			reg = <0xbf00000 0x800000>;
+			read-only;
+		};
+
+		partition@c700000 {
+			label = "misc2";
+			reg = <0xc700000 0x2f00000>;
+			read-only;
+		};
+
+		partition@f600000 {
+			label = "misc3";
+			reg = <0xf600000 0x100000>;
+			read-only;
+		};
+
+		partition@f700000 {
+			label = "data";
+			reg = <0xf700000 0x800000>;
+			read-only;
+		};
+	};
+};
-- 
2.56.1

