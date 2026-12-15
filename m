Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374868;
	b=LKywSEN8u0mUtZQOjWdqkksg0uBlqC4m5dMXjWOt4vCT6SymeREq6E3RKQmGqNrGyciI
	 m6wtdfSB8q9BLUWRwfaUMD1JqTglrHi5f2Utch0IhUrLnQgyStq3zwJFgity5JWZPT+2g
	 ADmjX0fFS4t5KSMJWS+4zzLLv4Olg/y+3baNGU6MkrC1l11UyXBx3Rxf1qM1WsKm+GsfD
	 EgZYCB7USixtQ1OypQfq0jlbmh9vKvhKO3FyAIPNXpm2zPVCNLw6YBwKSuNcjdEtnAAX9
	 iX8RcYJ7FPl5LMOuLcFxqtaHI1PpmCVf9EauZ09KrsMlFXnwaWkWZ7qjatQTZ7YC1JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
	b=e5Nj0otA8AhrRgdgRO7rzm7XCRTuwzBy4qn27k+l0DfN8PoYL/Sv/snkphoUxXQMDqae
	 E+PVFGla1gkv9Y2vheCPZvw2NpFLJ5QZfMoW/nThekrbZwTMdqfA9WwTaqKihzzze92aB
	 kzeN8Zf4BvfvVq09v/BfqktVLjdkfB1VvMBL8Vot+dY/NtdvnkInQuCGIfRhQhWPV8DNN
	 EYB9NsINQyPVKi55mP7TZRO/3DeZLJ296E+MXcsqXwKT3dUkMQba7gsSQbMf22E/0Ylot
	 yzAnye290SUygm/E/rcDjeudsxyNUD8oIWBYbmTfGG+rYoyw4bjIbq8dUo1apBKfm7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orN7QUav;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8697606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8697606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=orN7QUav
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so815842f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374866; x=1797979666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
        b=orN7QUav2oOHzBxOM5tHXKg34TtXcKkJAGStIaZmol5DW4VGvvRE/G34Xl3Tmw2Lbm
         dC8hkXq2KWo/LaSeguNnB4ly221Wbto4D7KCaTdS48IkhC+99QwV8D7lAgV17FqsUDVy
         t5MLCRVmXW63D3Hgu0CWQeJwHIDnQM4n0C3bfMeBRKEjelXMnN0noE3RkjC10gBl9p77
         Jrn6GJb+o+Q+YFYg9u6hwj5zzLWhO4Ku9cKw7EM/5Fwp5uhZWnxi7CCp6INok1/K8LNR
         VK7zVjcuscbLPYoOYWHFR2HJEArZrqdTSVhptEDXkFcr2ooTHy5YgUxOjB0kAg4iM3ss
         v5Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374866; x=1797979666;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
        b=Tdnlm3wx7zLo9HUR9DVqnDYNk8Jm2n4iVdPd7p8Bu9GR7TmCYVEwbgRgCt2BAXlYsp
         oThIued4wHSUcke0EsOk/v2qdekVGve8bYE3P+oIiVHRWq32zZhUAiN2Uriu5dzMpvGN
         s5mj4wKjxQIRj06wl3RlTlwi/SAnpCAz1jLB8j64vnUCZ6wbZDNo1FBqTBid/mo+argp
         ArQMFTb1fvf4P0Ot5yJHmT40SZgymdSQcNCGjxmh+JMpUiUsHqC1FOBgqA9l+rEyT41L
         LYzufoy2ne3x4L5RotWeHi4haPMDghVcOvTUvF3I4sO2q/XsMA/uQE2EGE+DWeh/enjW
         0pgg==
X-Forwarded-Encrypted: i=1; AL+hErEe1RGfOKTHnncfPYYFC0n5I4NMuOU61B5i2Ge5VLVVcXeGCyRctjfHDaxOz9lgSWyE2+gf+ClHWYWWroA=@vger.kernel.org
X-Gm-Message-State: AB4q+uElA127c44dG74lXJQ1AefgVriz4PwubSmK9/tgzGVq67r2f77c
	gTw1SzIDdoQ3x4jT4d69mdzTWmFbCDgx2d9fJuS7KWZxFo6t/jysdV4tM2teieRK
X-Gm-Gg: AZFdTZfbIi+xcPJh4R9HXekwq4RCZWE9ILouuCglQwD7euHNERsyjybmzxsyEBA411i
	SnrV7zE9YltPNmxGYArRRbFt8DxtbJ9WU8Yq/kcqd0IacxG8ck9pckva3IHnBHnwJupbJUfHfv2
	QW5aJeuYci0h0U5+p6ANyYdtbSajmNltdbRLLLYYsyU90i5fvFM3BvQRBrZl1/xRm+EGwzVRYZT
	uF6hA7bcpdlXBOTTvYKt6UkQ8OV+ImP4XeZ6BsJIRq0mbwFMbm7fXBmMVdcALPY/+DTaYcAL1an
	/zIGWSDRdfFkUfBJ0KyBJp3K1k09PUs71iY33cJ7QWPD7S8cfmYZC9ZJTkbkLCvLFm8vaCHGmOb
	n5f+cBPS9u7RTOwHe7pxyUo1AqatqDAfBSNpnih0ph4HoE5/IniIffbR83CskmnQLdLJ6KxEexB
	z/hmANrzJ0hEBdEFmuqftDMw4D/q/jhZxmUVQA1D8/qnHlyyr4+Fi/r3Dq+DEdBJgEAaE0r9wCM
	piA6fIHGHkPYUVVuo01erMOM5stM75UovMYNOAhyQO93J9OCnzD98wy29V5voUZ1yoc1spxBRYw
	RUrZw67LXjyakPNEHOcwOMNKgw==
X-Received: by 2002:a05:6000:24ca:b0:4c3:c220:c1a0 with SMTP id ffacd0b85a97d-4ea5d095dd4mr1204855f8f.56.1797374865832;
        Tue, 15 Dec 2026 14:47:45 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccc00b5sm1386491f8f.59.2026.12.15.14.47.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:47:45 -0800 (PST)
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
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Tue, 15 Dec 2026 23:47:38 +0100
Message-ID: <20261215224738.191955-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224738.191955-1-wafgo01@gmail.com>
References: <20261215224738.191955-1-wafgo01@gmail.com>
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

CFE loads and starts the PMC firmware at 0x4000000, so this memory is
reserved.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/Makefile           |   1 +
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 150 ++++++++++++++++++
 2 files changed, 151 insertions(+)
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
index 000000000000..329b79bbcb1c
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,150 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * ASUS RT-AX56U (BCM6755, BCM47622 family)
+ *
+ * Author: Wadim Mueller <wafgo01@gmail.com>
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
+	compatible = "asus,rt-ax56u", "brcm,bcm6755", "brcm,bcmbca";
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
+
+	reserved-memory {
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges;
+
+		/* CFE holding pen for the secondary CPUs */
+		secondary-boot@0 {
+			reg = <0x00000000 0x00008000>;
+		};
+
+		/* PMC firmware, loaded and started by CFE */
+		pmc-firmware@4000000 {
+			reg = <0x04000000 0x00100000>;
+			no-map;
+		};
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

