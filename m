Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749198;
	b=uHT8AmrGwt5CdIkXBTbodcjr1uwNKhiCVDVZ0QiRzmuuJm3YMPnPWXdXIN1n+45ZESb2
	 2cq5VBIha+MFBPfHcYtknGifkgrITtkRcJ0n87WwYj+/52G+Dl9dcftBwZakxr/LHrH+z
	 IcDTJ/JLOxt6O5a9WN/VuVop5SKg02YyOK0m6HlrMsGqyFGmUVtHOl4whxAmdQsl1emDc
	 hSx7lA5r6jmGWcTIfUTNputLw8vpPei/X78p464wxJ6JKlZPOEnP34jjcw1mZ51utH/uw
	 qsH9uiS7TLtfBIee2Lom+q43p6AzzWCf4IE4hujRmtak5GHdLLeSH3tYmBfG2WffRPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
	b=E99be+SWnQXMSKHrxPb0l1kN9/h7ZXfbTax1ShD8CVLEYDyhFLxKLfp2uL3wstZL9VZP
	 FEmC8LQtndPj3kqrGILo9vedwIjFOldmIy8vSdQSO+eZiLDE6j6+H9dw8wXsK2yb2DMTG
	 hafEti4Cg5zzGcVTBNiXS10ocPTCnoF9xMrkoCr0xRgqEWfDMOM0yljmphUQcvZs14lqI
	 /1FE5FPT5DAz/pXVO+HwXoAkyXXqHmSg3A2tccafRTJVNCsyD9zliui32y9AdHcaulX6Z
	 f1St+dtW0x88TjsuLV/I4fnLDZnIQ/mYKbLRl5k5sKO/EWD6tIhuvvIKq3Vj3lhh8XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOErcM2I;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4468B606A69C
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4468B606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZOErcM2I
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7772002c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749197; x=1797353997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
        b=ZOErcM2If4zh6vq5tK6NbdtEOpwSr9EmnztiIx+hNQV2aR3owTjvzYwSegdLi+WX6E
         CsnoGhKhZyhRPXZk46tSDUUSr4B5fqAiMfBMJ7nPE79paBcY+CpRxiGqmgjx/pUdl4IN
         54m//opTwCKSc/33hxtcYcFYvMzeMQlsMla8/wwZKLmx5KCdjsp63mG4oWAOEvvalY31
         z4r/UYANAxxZwYowJxynVTBKma0jy6ldeSspTbEoRg4OUVX9f2qOXvLWXa8eQnyJwaDk
         s1qjEBzFzsKektJe0mlNE+A95BaDmsWHVA/uaY1LBho7AP5n7rXCzHL1AaS4EZndlXUB
         t+Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749197; x=1797353997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CBlXNYrX4I94SMmWJ1cUTijbGZMbJ/6AQaNvkaDY0wg=;
        b=oyGqrljaj4oaZYJjME/cQavBHCQsH78vr7ldBqsmNBbGz7uN0JEC5khRjxs4RZ2y6b
         RQkC0QcDAvShPIwNZnC90nli+LcYLeEZAZqZtU5+r4B4XmJjRt/feC5IH6GJ109naiVI
         2adgp4w7lGtmVzWfrGlye9Q7Z+Dr0020Z2UtAksfkO5HA53Cri18Ji6yDWCLbKoDohCU
         kBFPD2WAt6YcpQZ4sifVTUjjdQRRa/95FO44Gt3pOIlE7IaPE3YXxKj+O0Ev6QoR6Hm/
         HISrVd6eVRzsdgeMTMTDkwHMktScvpoS8An8PrzmrIxEyViAW2HoPqW6RtFSsbpZpOBD
         umVw==
X-Forwarded-Encrypted: i=1; AL+hErHZ5W31GGJ6lhZhhoe39a+HtEFwZ4NRHsBBcaUtWNt3fCswSeSozWeg20a3rnA6G/TTwH9TfESPUqHPXZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiXWfBUEkyNgL0AWgyKlxa4KIOc9yC3EBVKd6lTPW68ziqKsEF
	tZ9vh+9cBK+U4ltEsGnKjmiizh4aGHBigEfcg/7BC7yaZWPB7xyHIa3c
X-Gm-Gg: AZFdTZcYCozuxXhYKPRN83s9JWmBtX1SGF8pE7okdhDvj/rQJrGYxZ6NaNaun66g8uB
	6nVBEwoZrVpcKtOdju/nYf7TIjQIdJoltk7WslqAnjc7v4g3wLtIVoG/o0ZUIbqdww18wewRMra
	Exe5eOgoc4y4VdSALUUgYi2r92n6teThK7lXUFvZKMtFQkYqVq8gbVDOJLEurXz42HEj38pMGOA
	uvwPN7MXD9hmm0qYzK/mqc6x6s+fWjf1LmY1Nc5o1lVBLSs4XLxn0UvWM5pF3CRs7fKSDpYTRrf
	kfSHTrwHBkAiaSsn9c4/sJ6CtSo4CFY1NEQBNIlnLmB6krUeJjNfMjM7+KyvLbZpGR1lHWN+4co
	nSzAsnjTEldvTsuF8ij3REl9Zc57F8l12pOjkTTwfEml+Rxc/jSVPbHVrb1CjZ0CHyCFxlmomio
	7RgHxsxT02LOqALfqXl5MA76EtQTiqXHhibFdkVKHE7Xjm9DzTCp3+Lg2MCZURHawYsdCIAnJIq
	01Scmvf0EguZU1keR/IeeFZtuYjNLHSxQ+Sgr//0PtrhY4mHVoKi4DDphScnT+SYy1NRIEpiqrr
	VP1DP4Z/RF3Kt2UWAvVRUubE9njZINjZZVD7vYv6nZH0Rs4qX+ji/lNUjygBXlQ4DVp/clczgUz
	rw61TGZ/TGr3rTHDrZ6fJ
X-Received: by 2002:a05:693c:20ce:10b0:36e:b05e:9a74 with SMTP id 5a478bee46e88-389bc5c857amr69323eec.30.1796749196953;
        Tue, 08 Dec 2026 08:59:56 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bc9fsm51987381eec.6.2026.12.08.08.59.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:59:56 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Simon Glass <sjg@chromium.org>,
	Jonas Karlman <jonas@kwiboo.se>,
	Vladislav Leonov <vlad@zlab.su>,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4 4/4] ARM: dts: rockchip: Add Luckfox Pico Mini B
Date: Tue,  8 Dec 2026 16:59:48 +0000
Message-ID: <20261208165948.1280063-5-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208165948.1280063-1-weihong.guan@gmail.com>
References: <20261208165948.1280063-1-weihong.guan@gmail.com>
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

From: Simon Glass <sjg@chromium.org>

Add the devicetree for the Luckfox Pico Mini B, a small board using
the Rockchip RV1103 with 64MB of in-package DDR2, a 128MB Winbond SPI
NAND and a microSD slot. The console is on UART2.

Signed-off-by: Simon Glass <sjg@chromium.org>
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---
Changes in v4:
- Drop the SD card and SFC pinctrl, now the dtsi's defaults

 arch/arm/boot/dts/rockchip/Makefile           |  1 +
 .../rockchip/rv1103-luckfox-pico-mini-b.dts   | 89 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts

diff --git a/arch/arm/boot/dts/rockchip/Makefile b/arch/arm/boot/dts/rockchip/Makefile
index e9f9e0ac3..f1cd927e6 100644
--- a/arch/arm/boot/dts/rockchip/Makefile
+++ b/arch/arm/boot/dts/rockchip/Makefile
@@ -1,5 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0
 dtb-$(CONFIG_ARCH_ROCKCHIP) += \
+	rv1103-luckfox-pico-mini-b.dtb \
 	rv1103b-omega4-evb.dtb \
 	rv1108-elgin-r1.dtb \
 	rv1108-evb.dtb \
diff --git a/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
new file mode 100644
index 000000000..9f377d865
--- /dev/null
+++ b/arch/arm/boot/dts/rockchip/rv1103-luckfox-pico-mini-b.dts
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Copyright (c) 2023 Luckfox Electronics Co., Ltd
+ */
+
+/dts-v1/;
+
+#include "rv1103.dtsi"
+
+/ {
+	model = "Luckfox Pico Mini B";
+	compatible = "luckfox,pico-mini-b", "rockchip,rv1103";
+
+	aliases {
+		mmc0 = &sdmmc;
+		serial2 = &uart2;
+	};
+
+	chosen {
+		stdout-path = "serial2:115200n8";
+	};
+
+	memory@0 {
+		device_type = "memory";
+		reg = <0x00000000 0x04000000>;
+	};
+};
+
+&sdmmc {
+	bus-width = <4>;
+	cap-sd-highspeed;
+	disable-wp;
+	status = "okay";
+};
+
+&sfc {
+	status = "okay";
+
+	spi_nand: flash@0 {
+		compatible = "spi-nand";
+		reg = <0>;
+		spi-max-frequency = <75000000>;
+		spi-rx-bus-width = <4>;
+		spi-tx-bus-width = <1>;
+
+		partitions {
+			compatible = "fixed-partitions";
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			partition@0 {
+				label = "env";
+				reg = <0x00000000 0x00040000>;
+			};
+
+			partition@40000 {
+				label = "idblock";
+				reg = <0x00040000 0x00100000>;
+				read-only;
+			};
+
+			partition@140000 {
+				label = "uboot";
+				reg = <0x00140000 0x00100000>;
+				read-only;
+			};
+
+			partition@240000 {
+				label = "boot";
+				reg = <0x00240000 0x00800000>;
+			};
+
+			partition@a40000 {
+				label = "ubi";
+				reg = <0x00a40000 0x075c0000>;
+			};
+		};
+	};
+};
+
+&uart2 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&uart2m1_xfer>;
+	status = "okay";
+};
+
+&wdt {
+	status = "okay";
+};
-- 
2.56.1

