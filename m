Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165983;
	b=uOhDSxFD4ERYeFjQTJ47XiaTEnmknNeTUI9dSP6b8nHi++DBjwzR9ntlMqN+W2pgeb91
	 dZb0x1qsgrt5MzV6yAHJaeJTRbdoocGIiu7uDxCHTusQFbD5q3wGNqZaFWaVKKLEMr2ku
	 ujmYpepAHK08W387zYFioxPgK3CNRSzInncw+/rgGNTM/Xo2kbQ7VtjThMHTXasDxx135
	 rnu7MieW6Mf2eO1/sEpyDSKxf6l1fOwtN3BV5tysWg/IUtoMkBidy3/UWFmhRZ8XV4cDn
	 2aeNjDWKiQSCQa8HZ83cMicwU+Rh49VrNmY4ydRA/noDSFCPqtfOcUmAveogy8C2s2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=;
	b=2elLg1fdAmAR6H2S2v8ItTlrlZXbWchM4JRlYPwybzzkE4MDLngXtUYm3fQgBwekbhdp
	 F5VpgAF4+EoLSvxY5Wef2CYPZbgvasrpSSWuBLm9TlJreVrlYefzjgqbx17siV8FyMeGK
	 tJrHU4vj30ggYI1CQEJ6wk2jeRcMkkRN0FXiYWfEXS2CxVu5RyZ+3IryFdfQBYUeedsNV
	 v7rKT92MQppnMPM3bPz1HJKEtVv7uATUfP0W5UtTR4U/3ID4K9WP5qeuLvFQu8o58mG/4
	 fLcMgjhUpziyowNp3rw5YrmWfei/h6K9AQSY2P6VkLY5ZexRu0mdzQ8FQmFxszMubbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRmOXChs;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444C6606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 12:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 444C6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dRmOXChs
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b62e916f9dso1013001c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 04:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165982; x=1797770782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=;
        b=dRmOXChs/SjQy2WgbLzZ5++kgaYDSpg41icOc1RVWFduEo5CH7AiCjHb5JWwPWRkxG
         XG6XKjTECOxd87NGTzJKxxxS4UbRhnRpzlzD2PzgIkLcAffZQsYUoBwRaKUS6dNExUns
         1svBwuvX/azIu3EBCWPBtAL4Wdl7sUOL1uuylqwFXbJaQHOQ8z+NKuuS2rOEafYAeFsq
         2EsPMC0jAQHc/1/6ao5Eag6kXXIecxn0nSzz/+9mheEMXvXOPgn/B9Tqx330onprtN+C
         AFYpdLdO7ZH4b41evc5+nsMft5CZOCuhEXAIcvD6SdA0ktDDW+mLkQx2pJacoTcLxFLl
         GAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165982; x=1797770782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S50VkXH8Y5yuUI2dN9KeW/P0cisZM49w+K8/yeUohLk=;
        b=Xf0U67ZLmHUvyF+WjaRmrPbO0vEWUhYLwmcrvqt+cu5akHu2wskuIBkWVk4sygTu8k
         KGH0xNEBJUqmg/WprQILQR2RplX16iqg8YVQnzunk54rfD78VZ6hLUGkEYnSamIZ3Ppw
         SCTmD2uXYpn+8nhu4AZOzlw4w7vGmtfbb/0xOLtg7646GG757WDRtxZuk01vfXiv4OKj
         fkRmLWWMD909IFx98yY0bkuzI2b9Q0s2PjJQNPNqtpXLuqEqmYU8yeWWkWlHIIKDVEvc
         6e/vTdzIOu7GrfOS+hE6ZS47t1drTO6uQBNLuboMZSKiVUFyvJW2tIRmKp4ggwk41qZu
         cIJg==
X-Forwarded-Encrypted: i=1; AL+hErE7x3G6pplELjpFdbVXGkjsPMn+y6C5wrRXiXxDSoRQsj+FsKFC2if0Rg1SfCqXYIxtz2aCLH1dLyqYLJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCCGMXw3cLt8dnwN0cCaI3TWNdKnxH0glbfegPDGV9ZL38gkgI
	v9q13c3rBS1EKNl4hmwPqrYM3+Mm/PebsIkF76xi1xt9XQpGtXVib/qT
X-Gm-Gg: AZFdTZdeY54fwWyZMAyIPCqGuYYTFVXMLI9XAsKtil/9EA66K82bvZ1Kbt+8u0TQ/A5
	bC3kS2O1RfGBO6FzeQXDH7oodh6GE10GpLapvAV8zEF8QzMDPEFwGMc9HPzj5FwogyBdLbnzhGF
	11Xguw7FUReSUi/8zGf8hhf+tQda4gfWIO9bX4X5ggUjpyIM40FpcZzydZgXUo/R8CGCeSwZrXf
	c2i3BR+ymWwlC3t1nswQLj8AuvtIXmrhYsZ8A88tByJfYtQyBHQ7VHNOgbPOepPd8YNZp1JYuPz
	Apwv/g3FvfajVrzDib4Zh4h8qpzUkOYnj3xTg32uQBJbBQgvPLBUQB+PI5VUBPj6kUBtyDCjhKU
	Ibk2lp3MVJIZiAYVgkQfCVqic3OAe6gx/HFH+FAgZqtRtL/06tifgY2uTNhtxAj+FdApIjH2iJB
	sQAqnCxcrPKgtfsMIjekDrD81P2rNt2bn1jzCaAxArba1KO0jo3Uq7YZvVdlKYsTgz7yk2U+2t0
	sRk6lfMHwhznCLVIj4DhiQoJJ4BA1lwADY4Kj+fKDeRAO4WtEHJxfMqroN1B1mJ/+qLHqhy9WnS
	BCiH+jMcQHkzuJ9G/cNLqW+M9n6RFB4lcdys1nLDKHAL0kiO2xtgh3nWvpUJUipuEJgZ
X-Received: by 2002:a05:7300:d50e:b0:387:4867:8052 with SMTP id 5a478bee46e88-389fc4b0e26mr4249214eec.0.1797165982200;
        Sun, 13 Dec 2026 04:46:22 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:21 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>
Subject: [PATCH v11 2/2] ARM: dts: aspeed: Add ASRock Rack B650D4U BMC
Date: Sun, 13 Dec 2026 18:15:41 +0530
Message-ID: <20261213124542.127482-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
References: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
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

Add device-tree support for the BMC on the ASRock Rack B650D4U server
motherboard. The board supports AMD EPYC 4004/4005 and Ryzen 7000/8000/
9000 processors and uses an AST2600 for out-of-band management.

Upstream support lets Linux and OpenBMC use the existing AST2600 drivers
with a shared hardware description. The board's ADC channels are exposed
through IIO-to-hwmon for voltage monitoring.

Link: https://www.asrockrack.com/general/productdetail.asp?Model=B650D4U

Reviewed-by: Andrew Lunn <andrew@lunn.ch> # MAC0 and MDIO nodes only
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 arch/arm/boot/dts/aspeed/Makefile             |   1 +
 .../dts/aspeed/aspeed-bmc-asrock-b650d4u.dts  | 169 ++++++++++++++++++
 2 files changed, 170 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts

diff --git a/arch/arm/boot/dts/aspeed/Makefile b/arch/arm/boot/dts/aspeed/Makefile
index 6874b621d..fcb94e62c 100644
--- a/arch/arm/boot/dts/aspeed/Makefile
+++ b/arch/arm/boot/dts/aspeed/Makefile
@@ -10,6 +10,7 @@ dtb-$(CONFIG_ARCH_ASPEED) += \
 	aspeed-bmc-ampere-mtmitchell.dtb \
 	aspeed-bmc-arm-stardragon4800-rep2.dtb \
 	aspeed-bmc-asrock-altrad8.dtb \
+	aspeed-bmc-asrock-b650d4u.dtb \
 	aspeed-bmc-asrock-e3c246d4i.dtb \
 	aspeed-bmc-asrock-e3c256d4i.dtb \
 	aspeed-bmc-asrock-paul-ipmi-card.dtb \
diff --git a/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
new file mode 100644
index 000000000..522c4d53e
--- /dev/null
+++ b/arch/arm/boot/dts/aspeed/aspeed-bmc-asrock-b650d4u.dts
@@ -0,0 +1,169 @@
+// SPDX-License-Identifier: GPL-2.0
+/dts-v1/;
+
+#include "aspeed-g6.dtsi"
+
+/ {
+	compatible = "asrock,b650d4u-bmc", "aspeed,ast2600";
+	model = "ASRock Rack B650D4U BMC";
+
+	chosen {
+		stdout-path = "serial4:115200n8";
+	};
+
+	iio-hwmon {
+		compatible = "iio-hwmon";
+		io-channels = <&adc0 0>, <&adc0 1>, <&adc0 2>, <&adc0 3>,
+			      <&adc0 4>, <&adc0 5>, <&adc0 6>, <&adc0 7>,
+			      <&adc1 0>, <&adc1 1>, <&adc1 2>, <&adc1 3>,
+			      <&adc1 4>, <&adc1 5>, <&adc1 6>, <&adc1 7>;
+	};
+
+	memory@80000000 {
+		device_type = "memory";
+		reg = <0x80000000 0x20000000>;
+	};
+
+	reserved-memory {
+		ranges;
+		#address-cells = <1>;
+		#size-cells = <1>;
+
+		gfx_memory: framebuffer {
+			compatible = "shared-dma-pool";
+			alignment = <0x01000000>;
+			reusable;
+			size = <0x01000000>;
+		};
+	};
+};
+
+&adc0 {
+	pinctrl-0 = <&pinctrl_adc0_default>,
+		    <&pinctrl_adc1_default>,
+		    <&pinctrl_adc2_default>,
+		    <&pinctrl_adc3_default>,
+		    <&pinctrl_adc4_default>,
+		    <&pinctrl_adc5_default>,
+		    <&pinctrl_adc6_default>,
+		    <&pinctrl_adc7_default>;
+	pinctrl-names = "default";
+	aspeed,int-vref-microvolt = <2500000>;
+
+	status = "okay";
+};
+
+&adc1 {
+	pinctrl-0 = <&pinctrl_adc8_default>,
+		    <&pinctrl_adc9_default>,
+		    <&pinctrl_adc10_default>,
+		    <&pinctrl_adc11_default>,
+		    <&pinctrl_adc12_default>,
+		    <&pinctrl_adc13_default>,
+		    <&pinctrl_adc14_default>,
+		    <&pinctrl_adc15_default>;
+	pinctrl-names = "default";
+	aspeed,int-vref-microvolt = <2500000>;
+
+	status = "okay";
+};
+
+&fmc {
+	status = "okay";
+
+	flash@0 {
+		compatible = "jedec,spi-nor";
+		reg = <0>;
+		label = "bmc";
+		spi-max-frequency = <50000000>;
+		spi-rx-bus-width = <4>;
+		m25p,fast-read;
+
+		status = "okay";
+
+#include "openbmc-flash-layout-64.dtsi"
+	};
+};
+
+&gfx {
+	memory-region = <&gfx_memory>;
+
+	status = "okay";
+};
+
+&gpio0 {
+	gpio-line-names =
+		/* A0-A7 */     "", "", "", "", "", "", "", "",
+		/* B0-B7 */     "", "", "", "", "", "", "", "",
+		/* C0-C7 */     "", "", "", "", "", "", "", "",
+		/* D0-D7 */     "", "", "", "", "", "", "", "",
+		/* E0-E7 */     "", "", "", "", "", "", "", "",
+		/* F0-F7 */     "", "", "", "", "", "", "", "",
+		/* G0-G7 */     "", "", "", "", "", "", "", "",
+		/* H0-H7 */     "", "", "", "", "", "", "", "",
+		/* I0-I7 */     "", "", "", "", "", "", "", "",
+		/* J0-J7 */     "", "", "", "", "", "", "", "",
+		/* K0-K7 */     "", "", "", "", "", "", "", "",
+		/* L0-L7 */     "", "", "", "", "", "", "", "",
+		/* M0-M7 */     "", "", "", "", "", "", "", "",
+		/* N0-N7 */     "", "", "", "", "", "", "", "",
+		/* O0-O7 */     "", "", "", "", "", "", "", "",
+		/* P0-P7 */     "button-reset-n", "control-reset-n",
+				"button-power-n", "control-power-n",
+				"button-nmi-n", "control-nmi-n",
+				"", "",
+		/* Q0-Q7 */     "", "", "", "", "", "", "", "",
+		/* R0-R7 */     "", "", "", "", "", "", "", "",
+		/* S0-S7 */     "", "", "", "", "", "", "", "",
+		/* T0-T7 */     "", "", "", "", "", "", "", "",
+		/* U0-U7 */     "", "", "", "", "", "", "", "",
+		/* V0-V7 */     "", "", "", "", "", "", "", "",
+		/* W0-W7 */     "", "", "", "", "", "", "", "",
+		/* X0-X7 */     "", "", "", "", "", "", "", "",
+		/* Y0-Y7 */     "", "", "", "", "", "", "", "",
+		/* Z0-Z7 */     "", "", "", "", "", "", "", "";
+};
+
+&i2c7 {
+	status = "okay";
+
+	eeprom@57 {
+		compatible = "atmel,24c128";
+		reg = <0x57>;
+		pagesize = <16>;
+
+		nvmem-layout {
+			compatible = "fixed-layout";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			eth0_macaddress: macaddress@3f80 {
+				reg = <0x3f80 6>;
+			};
+		};
+	};
+};
+
+&mac0 {
+	nvmem-cells = <&eth0_macaddress>;
+	nvmem-cell-names = "mac-address";
+	phy-handle = <&ethphy0>;
+	phy-mode = "rgmii-id";
+	pinctrl-0 = <&pinctrl_rgmii1_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&mdio0 {
+	status = "okay";
+
+	ethphy0: ethernet-phy@0 {
+		compatible = "ethernet-phy-ieee802.3-c22";
+		reg = <0>;
+	};
+};
+
+&uart5 {
+	status = "okay";
+};
-- 
2.47.3

