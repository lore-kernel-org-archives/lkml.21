Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205612;
	b=bXn/eNMjZy6Z7spmLSzBHNBnYFPw7nZ6nsueaQXn9VXY8S97mJemsIE5VhMOahkjPZWn
	 cSLZBRRQiwDfmSCwZO56dxKFkwVCbTmR7myu8+t+TgSncWCMgeHOPZXuaCkghAa0IyDLP
	 8KrfUGT2GGqPSzzs8gK7ePrHGyNHifLeqLRqnpwPRkyIUIBZCwa/w5UJIaXMdue/fWmlH
	 bwnMmS70kCeYqHTIg4PdRnQTPFtM4GvZcrn8xlLSb5aONA8KBEQSB+Nb/3o8NlwWeNmzo
	 laxVbWDmCAx7/YdPkp5cBKrWa1KOulfv34+CLvrS0gduYAXcRb/BVQVmXZQzgMctl9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=;
	b=x7VVS4zlCW9eohD/RolR9kbHZfbTJpHgPKZnmjxlX6QE/heFtRPQrR6OlaxrtFzBAXoq
	 3qywiHSezFFlp9/6UROcmxAbbFIO5zhTldbwEtLg7fQMc6Y1qL4eRevyxt4li65BQRqt8
	 DR/Ga+MPJzEpPD3VaIWypVJPRaav16cMoDQu9hF00k7w172zGRjjk+7yG8NLN28q90NR5
	 ppy4zAISKL4rN8KEYNSkRJe84rLUyH3u8oVRlSJtwCBVaLqnJb31dHNkejkNrmXu0Ki1d
	 pu4YXS2jHRQ9rPumpeKQVWhmDlmQ/MaVIEJHN4dJJR7pABi7sZDM8ecnHxKlJEwbBbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVmEMaOI;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D016C606A693
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D016C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZVmEMaOI
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d581da0aaso1733817966b.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205610; x=1796810410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=;
        b=ZVmEMaOI89gY4302ankhcTw4Mg6WebNjNex0JHy177VWauGv5YZsbk8WZyyuwnfcxg
         ceIKgSB0wga+SgV4d5z2Vaa4wseTmc5G7GEOe2hDwhzxeTAZNEg1nIFhqYOAxjW/15so
         +ruBgz7DTJAQY+PsKpmIScn4Z/VpKnF3oLyz03limtS4Ij3x0BqwP7jGivZUDSOoSMTC
         yta+1UNrinMifzXHESFu0G5VBDCNdnl5/RtF8dBoKrL2igKlsjDgaT0BU18jkCULq4SL
         blUaDwPyDqe2IO4V6rV5EqEpU/jH7MSfQzD1swtCSjwei2o4qJ2uavTRIgfWFhbNuzKn
         1FxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205610; x=1796810410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S9pGOAh78Ai4E/d02ImzTtt5nH5KDkoF88N8MNxa+2s=;
        b=Hfv1z9w0TMkjvMJzrOldV+vkWqFbkD8lL2k6RCk0hlJuy18EPit/2OQ0SGjy706FSl
         w8Y/z6pH8Z92uEBbu81Jbp6zFPb7yTCabn+0QvqEF2JZhcFpQENNFv/hCIgI1cixNDz7
         sdq99nRXX25SSOg9g5UqBPdDsaFYRchlrzx43s8sJYi5I2qHrf9o9sUOo8Ztjc+xQzI/
         eR0QHgrlsqiSzOoK/qj+1C4ulfa9McHmOo7t4ZAhvLkZFfVZPPtHlebJNDADRd1ChAHh
         3o3YCHlAP54ykH0PgeRbeTFUTDOT7mT6KvUysYm05FS1lEe7Dp7RwEbstnKDfpQJ+HBI
         FJew==
X-Forwarded-Encrypted: i=1; AL+hErGq4Wp9RO57lhxgFWCh1TqGdOVD5g4M0e+gz2bEFoPcnYVqoEVuZX0f2BD+FuVMNQXRysLXobRql1gd0qY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/lP67lnWuDoKnO/Xw2p/9t42pw3fYFBoQMPVb7Zt9VWWuUWKLe
	l4KOwETrrMb+bnt0hw7w3b0b9PzC9r4D3SOJ7IWJsC13H/C/5xf2D0Wl
X-Gm-Gg: AZFdTZdf/psihSd3sawWbrvEiEmq7Jo6KSY8umxmfrPE3kPwB/HYkjuRPJMyYNv1bVu
	wRl13qou4/0KBR9ONMtTEGxXfN7fZlVGSpziwmBJQc2mSz0p2qT2VGZ7F9lDasqbxrChRXa4QJa
	QpXXRGbOxgRPG3AZbDLykuK2ZefHRcY7Cb265HBCyqHUkWeKFQkJgAG1rNriU1wMbRdWbLqlX80
	MpgSBoO+tBeDIW8NSHk5AjioAIbYP/NTsSl8F+zPYt+mPPbJnTK4EGbzxVwqMhHL0ctuW2EfQCo
	S/8bAS/2dVYF57As1zw0GkDTWz8Y1roQ0Sinwizc5z44YFPbEdlCizQH8xPHzaoOfyLvubKsCT9
	yjoSvQxeRXY7RqF7RnrJJZNhxbRMOU0p6rsVbAI/2uExDboQw/K37LMPv1amGIYqbJLHVxiG8Ia
	es4hrekNHlSllAO9z7+ciJpC7re+k9MtzaZ78G+HhSWIxFidIguQhx3fqMvBu9uwgchhE+No1lW
	pslwDLzE49UcobKXAQCnHpmbx2+aDyjXhKnxg/zC1E1Dz/n6hC1wER03lA9zIcclwG5HyU4pLgN
	VIGvoszX1rl7wRJQ124K03KX+1JX2pdwqEHkbTeU
X-Received: by 2002:a17:906:3b04:b0:c29:3c97:c994 with SMTP id a640c23a62f3a-c513ab47f35mr2478920066b.35.1796205610104;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1313240866b.62.2026.12.02.02.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] arm64: dts: broadcom: bcmbca: bcm4908: Add DT for TP-Link Archer AX6000 v1
Date: Wed,  2 Dec 2026 11:00:06 +0100
Message-ID: <20261202100006.157858-3-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202100006.157858-1-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com>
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

The TP-Link Archer AX6000 v1 is a router based on the BCM4908, with 1 GiB
of RAM and 128 MiB of NAND. Describe its buttons, its USB ports, the four
LAN sockets on the SoC's switch, and the bootloader and firmware
partitions of its NAND.

The case numbers these LAN sockets in the opposite order to the switch
ports: socket 1 is port 3.

Port 7 of the switch is left out: the crossbar can connect it to the
SerDes, which leads to the 2.5G WAN PHY, or to the RGMII pins of the
BCM53134S, and bcm_sf2 cannot route the SerDes yet.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 arch/arm64/boot/dts/broadcom/bcmbca/Makefile  |   1 +
 .../bcm4908-tplink-archer-ax6000-v1.dts       | 113 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts

diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
index 9a8461d91c8c..2fe00776b59f 100644
--- a/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/Makefile
@@ -5,6 +5,7 @@ dtb-$(CONFIG_ARCH_BCMBCA) += \
 				bcm4906-zyxel-ex3510b.dtb \
 				bcm4908-asus-gt-ac5300.dtb \
 				bcm4908-netgear-raxe500.dtb \
+				bcm4908-tplink-archer-ax6000-v1.dtb \
 				bcm94908.dtb \
 				bcm4912-asus-gt-ax6000.dtb \
 				bcm94912.dtb \
diff --git a/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts
new file mode 100644
index 000000000000..145e52e05ee4
--- /dev/null
+++ b/arch/arm64/boot/dts/broadcom/bcmbca/bcm4908-tplink-archer-ax6000-v1.dts
@@ -0,0 +1,113 @@
+// SPDX-License-Identifier: GPL-2.0-or-later OR MIT
+
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/input/input.h>
+
+#include "bcm4908.dtsi"
+
+/ {
+	compatible = "tplink,archer-ax6000-v1", "brcm,bcm4908", "brcm,bcmbca";
+	model = "TP-Link Archer AX6000 v1";
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00 0x00 0x00 0x40000000>;
+	};
+
+	gpio-keys-polled {
+		compatible = "gpio-keys-polled";
+		poll-interval = <100>;
+
+		key-led {
+			label = "LED";
+			linux,code = <KEY_LIGHTS_TOGGLE>;
+			gpios = <&gpio0 22 GPIO_ACTIVE_LOW>;
+		};
+
+		key-wps {
+			label = "WPS";
+			linux,code = <KEY_WPS_BUTTON>;
+			gpios = <&gpio0 23 GPIO_ACTIVE_LOW>;
+		};
+
+		key-restart {
+			label = "Reset";
+			linux,code = <KEY_RESTART>;
+			gpios = <&gpio0 26 GPIO_ACTIVE_LOW>;
+		};
+
+		key-wifi {
+			label = "WiFi";
+			linux,code = <KEY_RFKILL>;
+			gpios = <&gpio0 30 GPIO_ACTIVE_LOW>;
+		};
+	};
+};
+
+&usb_phy {
+	brcm,ioc = <1>;
+	brcm,ipp = <1>;
+	status = "okay";
+};
+
+&ehci {
+	status = "okay";
+};
+
+&ohci {
+	status = "okay";
+};
+
+&xhci {
+	status = "okay";
+};
+
+&ports {
+	port@0 {
+		label = "lan4";
+	};
+
+	port@1 {
+		label = "lan3";
+	};
+
+	port@2 {
+		label = "lan2";
+	};
+
+	port@3 {
+		label = "lan1";
+	};
+};
+
+&nand_controller {
+	status = "okay";
+};
+
+&nandcs {
+	nand-ecc-strength = <4>;
+	nand-ecc-step-size = <512>;
+	nand-on-flash-bbt;
+
+	partitions {
+		compatible = "brcm,bcm4908-partitions";
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		partition@0 {
+			label = "cferom";
+			reg = <0x0 0x100000>;
+			read-only;
+		};
+
+		partition@100000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0x100000 0x3900000>;
+		};
+
+		partition@3a00000 {
+			compatible = "brcm,bcm4908-firmware";
+			reg = <0x3a00000 0x3900000>;
+		};
+	};
+};
-- 
2.56.1

