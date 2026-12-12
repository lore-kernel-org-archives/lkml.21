Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080006;
	b=nm3oXIGWZ+GGPBFBH7tXDn3cBjZCUtDgBLn//cgZczp6EOoZLn+kkx2CPK3PUzrUfD1f
	 rBClIpssigltUv2hI1tUVxC8S0aSlFK+RWlMMVnTmDBGRXyjkrp6MefHd4lbcj4MggRak
	 po6hxT0EIAAf07PthVPNoasNT+mCDBecfAskKYrcNoogD+xVtTSEgrhiVN6DWw+bBbj71
	 SOK8CT67WJljPzilosxPWBTGIEbLjY4pH+XA3lLVwlehEIl+9sPubCemuvMdIvzbndGUm
	 kjifstWAg1oymk9OjjwzEUFGbpoaoQQQEWLXnVMKYPUFk7VDkZ92MPoP3hLWrZtAd0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
	b=29jICiCOplF3HeHuBzvetvUwp5n26VwOARnXHx4obn/Yh9rZN1WbJPC0+RKnoWVBK5p7
	 Do1bDEE5jhr4czOhNskbw9YtD2OAGAyZLEhV1DaEqjt1o6SvH/VD24sKz31hZwTaLKMMb
	 yCzoIFV7Gz7cAmq5FKPAXqfXcHHK6DVakFDHtrPBRY/3sIySTK6F782jiIanQQc9nDuJL
	 EbpCaSDTAMgbkiqk3rH8C+gfk4whg6sWHsCHR7dpuu8enN7nyIgG27qka5FiaS8vavCTW
	 2X/BmKZ/R8+S7EDL5/EiXoTBWefNQQtqjoka7jcMkv7VcN6o3PthHaC/ugYPzP4D/ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryWuMq39;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3B2606A32E
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF3B2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryWuMq39
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so1974237a12.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 04:53:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080004; x=1797684804; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
        b=ryWuMq39AJkznIwCRZWkGz0rTVSOV4QiHbwIE/lL56M4XF/k8nvpRPUaffTxV0I/ee
         acz3DmVehmdu8CW+9FVbH/ulIyNHvGlcgFrRTBMEE3QvzEqg31VBeY4bpi7j5MvmBh2K
         /M8ElZ37MOYcHhIfCmXpyMBUsR5s1ek7QL+QWTz7CloyBk0NP4EJKL1ZxTHqYb+NiFxg
         vcto/CNwKvoDIGOY8dZn69gFkbTNIWBIJSKo7ZS6fdoRfNjmq+/mpOrckdU25bEDdckp
         YRBZ7yyCWZ4/tAMptNO7/1Z6bFzE1NpZl/RgBUFFkWQeQUvMGUDWcUyd6/WZiQJtjHXV
         EPMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080004; x=1797684804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TIZnDApWB/WjUaz7HFih1BtYmaozumUlYxwZa58QUWc=;
        b=UW9+GPunMQoPg+CK9v2Jh3tSU24LGNASTjfitlGNvssY/aSYqBC9+u3f+TDz9+rh6/
         AbV6LgGZukge65t5pN8XCgXanvkKOCtLlI2zbWCkJDRPuGl3bNJ8I8fIgcRRPmzH7uTi
         za1u3UHrSiiS3P5CL0a164SGvfG7GWtbgBl3vmG6znZgpnKp/6HC7EicckxbZvKYZx7P
         Uhiz+KwJmVMLsGwuuhKn0sn8/fdSVEVG5HimI6QWBC5EnhQHOLHtkMvY+doHrrX2/5Sd
         DX5cqdVl1SYFi6jiGx0IW/gc4mEFqFkKTr7oKnMC1ZMfoXNTdsc+T3hPvSOulYqBPUsS
         82fA==
X-Forwarded-Encrypted: i=1; AL+hErHwRQeCfmUBQd8IYrNFWR7FoGWtY3Q2oYu+OaISa5SnhxHmQppVVgRaDR7PdeXuIni3OX9+JvCAZpXd9i8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd+/b6UhX32BSsCQZtjEvYV34Vo5y0V8uHc0mH0B88WTQjlszP
	xz4Drzmi42jhBku3U1a76P/c2SN6C0AKDvviwS3iBXEEWpkDJJEs82teEF/HKmT6
X-Gm-Gg: AZFdTZcwQpNCTOw3hWLOrqUvzBIdwejEDFzuGa1YOAfjzzdRNcLDV6lm5UvXhwTg4S5
	Qx1gPuIdtxPbyHkIygDqeOEKD+sCmpM3Xt0ZXRfO4Zn+MqNkeBVPzV4R+NJePfuwEYdgoAGpqRw
	YHvNcp0wnVLXmB55HPolW1WEwbhGDd3RdILqen0Atj5gCpb82Bs7vLBqxvgFffL21zD5NyVeYUJ
	rdYvh1rVwjzKyjogNaB2566mq9RJqOwrX6FRCpf5YH+ZSeV6yldphb70GB9z2AYTV7emvjERHRs
	YFpbQx4Shb5nEpmMjHKYCII7aSnDI5BO+jWpY8XwLwfaq+ioqZwxZB1zVJf585PjI2eTm9pTPAy
	k5xVBpI+wWLNK2peo6ksuqroew29tSHp/8ClIoVJ9mNXuW5pjwDkp8rjz/YRigZyCiHvXheMrJK
	7qcSmFVW8VUC5sDIJqK3xbsnRKejjFlnn95+A8mFK2dh0GkU2CFfFydmdZeXkEYrdR9h0FEWj+L
	/IxsBgNPc7QyK4+X27UH2syxR/WuHlt/sbq8rjobv/DlQuiCBQY4zRIl3Ngqt9xpb7GH7An5CKG
	uyWzO85InOBRBGqmJUEpDvwHkGY=
X-Received: by 2002:a05:6402:27cb:b0:6bc:ab23:6feb with SMTP id 4fb4d7f45d1cf-6c3c233bf96mr472455a12.3.1797080004301;
        Sat, 12 Dec 2026 04:53:24 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e5d53f9sm94316a12.36.2026.12.12.04.53.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:23 -0800 (PST)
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
Subject: [PATCH v4 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:11 +0100
Message-ID: <20261212125311.1494299-4-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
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

