Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803598;
	b=zchZJDNreBDTZVRupywo9alreO+i32vYHxGPrR15vTWQbDDbzGWxiuDvgf8sYtZ0tezE
	 v8disN5ddUtsK6NV5v3haQCWsxiDR3YFgZorWoMo+L3D8zDp2n2K0MY5pOOilSCTw/76h
	 xF1G+HDly2AGko3Tm1i+UMNAnoeJ6yJOALP927VLKUDzXJw8hmfi5AgtaoesXl/bv+MMg
	 GMqa0fccgcoPVuXAOCQS20giuEmdwclF+RWEb5D5NjOIbNoKqGo3lFdPfFcpoDS6GQTXu
	 gAj97cfqE3f/psl+0xymTfT57eEsIIXsqKqxtKCZnaPuEaysvBW5laMksSHKmzkjNvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
	b=Fr/Ecu58D4SDwFUKaNFUZO53Je5byrV1r05bfXXFnFylSCejBKPeAgUpheiRtwkJRHGP
	 B2ONQkZof3OZMiISvanyyeyC99404BZzAraWUqEzMiKXOJWR7wR91wkgpHQn7+sD1J15P
	 KfSFNAEGlCoVb+Vvcc+K2/BXB3xngMwaa4KczxJjeME6zAn72Lh/WJJVi1IZcyzTaVJhU
	 +o4fNqzKs4jW9ggIGlVSfk7+1Q6sJkiw98G8TXUNrrigElFLjHp1NbCj1GQCXjC7irib/
	 hUEJbmmiiRMIcJUMHE0rttNHFL3IlVvT8tw/hAQ9HMP24K4z8NVuG8axvLc/JZ5lffw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8iShv24;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9D12606A6BA
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 08:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9D12606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8iShv24
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so628932a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 00:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796803596; x=1797408396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
        b=b8iShv24oxohkxupvZJ4bHEj6pK0hQX7sXLzliuJk6MFK8Idw92/WRIflvthlPSiBR
         2M+GZ6nRGIVZ5AyIpDfzxHyksBpYY9sYZwqmaZ+zhupLX7jLxpMKROBBq1viTx+4iEwR
         U8acS5ndk+ZtoLm7CLSjmUz2UIiMXJrYQGqfWnnC8S0q/Twg5W7zYdeMiG7g3frx+Ve9
         0CyoCeiB1/xpdub3q9qZSl+IZXlZVY3FownnGsfcyi/FT6qFRYuK4DhQ41XrPJmNWZei
         XTdgSmO8IcYzmJFVFA+zR5aYw3gEd82dRr6AcRuyOc6e59zgLBQWc/z5nR9JzAQfWZ2l
         kQEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803596; x=1797408396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydHnN+rFPsjrkr9x3hUSKj6RCM7Fh2N8PSMDiGftrnw=;
        b=OhjuDzKL1QJpVUINZHel/7QSPfHzWG8+SU1ojeJCFSKXMqyCduqYZ9fhLbwlewwr9e
         /cnfShNer/5VxBl7CpYkwjKXAT+hl8Uo3MA6Vdfbd/GjoKQQZmuKAFjqYYVx8vuwDGfz
         73X3WCnajWhTowD+wtIE4K0pxp01mypjoEDHpVudf9d1NraZ6B1l9gV6Ww+SDUCsXjbq
         6c43xXJLYDt3WSZfUsAO5dlepqipviYqIZyu3kxx2bpWDryAjg9eBzizFOTm4trQTReY
         nBQdFw09Au4Uimc/h4uEGv6fIu2ONwbnZmHGCxLw5kwdD92xONMbdPNjniRFRH2Ts3Lo
         i0IQ==
X-Forwarded-Encrypted: i=1; AL+hErEFGkZm9hiKEkrMk6H2rgBg4ZKIcRrBwramM/nS9w/hkqOHybXAzAODxJeQVhtDkWsiuCrv9zmHrIAkPoY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLciLmv62tLLZKD7HqNLSiDAgn3Eork6GydzpjOSJxjVp6TzSf
	9vu+pi2lwbDvvAJvCiR9V1sYJNoqTFqyo3AstujBnwxK+XtY0hdBf4kv
X-Gm-Gg: AZFdTZdGSnt0PdA0JASrTynXlAJ9utb6yNCuzlwzbkQ2dF1/5/ji438d3XZtfW+oTzd
	lLDzST47kIJZSGrn6Srpi829xAGnrQn/NQkTz5tmIzLuFU2GGuWXaQq6MGPqB4G3e6sYrFEpaCk
	KtBEsVbCU3qAM0W1MF0gjL1fd7QOkWHn6ojjTql8ue+0zqWnmkoIA9VF5DqH/Q4CKzHK+/6RV85
	inD4M2zt5I2sCZEzYCUijNBtYe/dnt3vFUeTDAftKc/gKo6KJ2TAsu3TmL3HfxY2JOhzUEvosXa
	tLgIipmNPzY0gk4pKWuD1uSbqEkFKneIvABCY0Kzdwwugt9htM/EXj5Os5jZdS6NnBUOrGE+0XP
	BwdjQiWOUNqUkom8lmrkHa92+wkPm2iQiHqcJLPno/DDPvavvcgtv/1v++ukiXYnQxRno4UCEaN
	lqx6cuWHaF86BzVHIjcl9xlDHiLUrpnBVqoF3x4aNwHK0qsA8hZmqgL8ghQfrHKqU4zuyZcIGyS
	Qm2oz4K3uYQoiGo1BadihO9/ZNtpVo/SuzNC3bfm/sSXZ6veR6IT9h1LoTysqa2uglS5iTagFv9
	gKUAc7Y06WiZvaplBrAXzXFvoOW4sjumm1kmpADuJ50kyfKB
X-Received: by 2002:a05:6402:2108:b0:6b6:4dcd:967e with SMTP id 4fb4d7f45d1cf-6be65e57e7cmr891247a12.20.1796803595926;
        Wed, 09 Dec 2026 00:06:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:bfe9:2afd:b7e0:2df])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be65e250cdsm483755a12.4.2026.12.09.00.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:06:35 -0800 (PST)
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
Subject: [PATCH v3 4/4] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Wed,  9 Dec 2026 09:06:29 +0100
Message-ID: <20261209080629.24676-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209080629.24676-1-wafgo01@gmail.com>
References: <20261209080629.24676-1-wafgo01@gmail.com>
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
 .../dts/broadcom/bcm6755-asus-rt-ax56u.dts    | 143 ++++++++++++++++++
 2 files changed, 144 insertions(+)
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
index 000000000000..23e2788be939
--- /dev/null
+++ b/arch/arm/boot/dts/broadcom/bcm6755-asus-rt-ax56u.dts
@@ -0,0 +1,143 @@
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

