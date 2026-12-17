Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511870;
	b=WNJpXwxOKIXGR6I7EDUgvkjnT93KZ1lG4M0F1nyq+r1ZlXCOKdA08WK+3FB5OybGc3lc
	 zGMtK4HCdLARRqAw8786+bbOiqjTRrL3HyDAZafnrL5kynZmevPDId7suuOOCIeQ1PGji
	 buYNeJc9nvAkKUzMVFJrXQNA/3gFKiSLz5FU4TlLvDt6+rJvAa/rNmoy1NbFRc0CeffR8
	 DrfcpLBQ02ywdy6bh5JgY6htLJaU3H1KsRo3Xd1KPbBXNdNz13c6S+WmH7PgLGKehrvM2
	 y+YIMPQK7x6sev1k6iXbyQU1k9CwHwQJpgpfZWmv33yYBc7THcpPfdDm+UDWYDl4eGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
	b=i4+II6lAVvobJhtyfB6X1UrijCx8cStJPAu1mcNjpdH02iZibCZtqcgOIdyZcUUGLizL
	 3GX/hVIGcYedwtGB1+8SIFEjiYqkZSEI8hmUI5MgA2TO8Uc67AmhHilEfE7aa51qumtJS
	 8bLPer1x6fglpbev9v9fh+21WrSTiMqKLHF2i867dhvU9ANO1t/jHn6FgL8+OtzF6I5Uv
	 s2b3xQ/zugmOHIZaZjwJJUESd8VwMyFLvrnxjYey6qO38tDnZsA6y54l1ViukZ0SOFSay
	 FKMHqeU6R0Oa++cNfwqdIhJ474BDJQpUiKloMGwIKITBSHHgsGkpsGh9JSQPCpJV1Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7ZnSCM3;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046D3606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 046D3606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V7ZnSCM3
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ec860521d9so375097f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511867; x=1798116667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
        b=V7ZnSCM3/G3WCZcEGjjnmw2SJIjcvtP9FWuCxrNVITXIjc/cG0kBWRpAPzdY0aTuZV
         i7hzQjrRejYhlz5zp72fTIQwGt3x2ZNHk0tyaNh7CtOTMCfwDSsEnJMn7E9HqCqhtjLo
         Ic349su85Vz3XWIxE1+i3lcpBdqE2lmJPa0Wz4IlOrDAJP7UxlqgZYsshwi/PVJ8m0Kc
         LV8zPMzkL1VoAl8I+U++Q1N7E66wPr+h4Xfecby9xbZsTMnCyE7cVJlDwlnfqhO8FFTS
         o6HJYY1W8WBEGyu6+F4Hglzi1ASHxD7Or4JFOfqN3qkkzjHZTG48jjnH/Is7nRYXBemj
         /0fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511867; x=1798116667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bBsIRRDay6DmoBVDBu+H2vKXOkIpnQ3CKaOwoKYZXSU=;
        b=eVToItvTzMa/TYCmZjuqFWY9Udt0os2s1Uy7o9X7jInR0KzPqM6cokktacrC276uBT
         NacRF73kvMA9TxUCZ+kTwJmGVf/ZI4i35TWvAVdKf166uFlUjYhtebSz46W75c2+E0t8
         OyDzeG+Ygl8bh88UTn9Lhk6QC7N1c0Rct+6B6bh3ty214CwpxgE3iTvWhVX3odJ4M+ze
         VYpIwzUOA+3sFCx2t6Q09hIOTQHPAeh9LNSxUkzqEmfBCQ0ee/YpFTmDm/YanM94y+0H
         LvfYK2hLWrrp7XltKxms3vucCUEgg6paf/dBb6vDkv3a7lOlhRb9hbuovEZLSkjP8WWm
         NX9w==
X-Forwarded-Encrypted: i=1; AL+hErEMzJxyFviAPKcazNavphI8LYfeR3CUwF0cLaiBwKgsKu8rZcvtfJ1EP9fA5l2mUGAzEnOOHSaEHtx0mHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQSOakX99SgyVCcPOFEKSZxykCWcuzVjcwX+AHNtOlsQv2JGOg
	HvOEmlmABySBdlI3CU7bP6cDxzH55ey36gJxy3OdhxQFH4zbwO4J5mhr
X-Gm-Gg: AZFdTZdDivwIYetuMph5Qj0DUz5rz6YFcRygJwxK+Z8MPTj9SAdUbNGedKl82y4OSac
	zCtpcodSw4K7AJIta8vs2+OOPVzQHDeFrwbzWUUsGgonwpxVytdUYy9rfoZw+wsStPNdbuuzPfQ
	+EhS4qqfjGGrfwU5OIIj0a1cnBzWetEbizJhJGBt9ZNoj69GNsfCqqetGCKI/YPxAxqopOtYaf0
	oYpDf1X6ZOgfM7RrOHMXtYkSOJPBNuDD9jx1Fn9BKOdhMaryLeEkZ0c2opNHKnEOHx5InAlmLrB
	mSo+Fgxs5GpXtLJnLddisqtvCSDuLF10/W1TnKTfqTBoLJpHuTF3m/F8Nh0iCDOVgZ81cevZYK9
	McEKtoJBXGFC49AJ8k1Am87e0AQJA+x9h3PaFcMTzs8u/eGZjctB4Cpk1gl7QHJv6jbM2wMTIv7
	a4ujEpxa0wOt7twL1QaOVnpMM8iKCMsCZOWYNNqI0qk3aQbLk2P04kQuYW7+pnbq3Q/AWyNhfaS
	fbEd/XrTe9oIEv/TkRUIfBmLn7mxHo7rpwxNomYb9dGbxmKN13gRfFmzhSLn6EQsavs2uM0eAeI
	9KOjYqOu0hNwy08HwZ83SqSinmuH1B/wb3p2AWUoIihqJvxAVlEOTfuxcubupxCRfpIxE9o8dQL
	v4C9BOIMb/baF2QOVnclTkzymB4CN8eEMif9AapdzhZ3mnY1V+oHS5YjEzY4qnK06LX36kLFTci
	26OrGH87EqfE0=
X-Received: by 2002:a05:6000:240e:b0:48e:60ed:b012 with SMTP id ffacd0b85a97d-4ec1fb49425mr3358004f8f.57.1797511867223;
        Thu, 17 Dec 2026 04:51:07 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:06 -0800 (PST)
From: Stefano Radaelli <stefano.radaelli21@gmail.com>
X-Google-Original-From: Stefano Radaelli <stefano.r@variscite.com>
To: Frank Li <Frank.Li@nxp.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: pierluigi.p@variscite.com,
	Stefano Radaelli <stefano.r@variscite.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Benjamin Hahn <B.Hahn@phytec.de>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH v7 09/19] ARM: dts: imx6ull: Add DART-6UL on VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:05 +0100
Message-ID: <54269fe4e4daee1cae1de6471e2b727bd4d92570.1797508448.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797508448.git.stefano.r@variscite.com>
References: <cover.1797508448.git.stefano.r@variscite.com>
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

From: Stefano Radaelli <stefano.r@variscite.com>

Use the i.MX6ULL SNVS controller for the Ethernet PHY reset and
RTC interrupt on the DART-6UL with eMMC and microSD.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Limit this patch to the basic i.MX6ULL DART-6UL board. Handle the
   VAR-SOM-6UL pin muxing fix separately.

v5->v6:
 - Split out the i.MX6ULL module and carrier changes. Include the DART
   board with eMMC, microSD and WM8904 and its Makefile entry here so
   the ULL wrappers have a user in the same patch.

 arch/arm/boot/dts/nxp/imx/Makefile            |  1 +
 .../imx/imx6ull-var-dart-6ulcustomboard.dtsi  | 18 ++++++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts | 19 +++++++++++++++++++
 .../boot/dts/nxp/imx/imx6ull-var-dart.dtsi    | 19 +++++++++++++++++++
 4 files changed, 57 insertions(+)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/Makefile b/arch/arm/boot/dts/nxp/imx/Makefile
index ca8a9383ce9c..784b69026af2 100644
--- a/arch/arm/boot/dts/nxp/imx/Makefile
+++ b/arch/arm/boot/dts/nxp/imx/Makefile
@@ -636,6 +636,7 @@ dtb-$(CONFIG_SOC_IMX6UL) += \
 	imx6ull-tqma6ull2-mba6ulx.dtb \
 	imx6ull-tqma6ull2l-mba6ulx.dtb \
 	imx6ull-uti260b.dtb \
+	imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dtb \
 	imx6ull-var-som-concerto.dtb \
 	imx6ull-var-som-concerto-full.dtb \
 	imx6ulz-14x14-evk.dtb \
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
new file mode 100644
index 000000000000..bc975ffaf372
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-6ulcustomboard.dtsi
@@ -0,0 +1,18 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Variscite VAR-6ULCustomBoard for DART-6ULL
+ *
+ * Link: https://variscite.com/carrier-boards/var-6ulcustomboard/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_rtc: rtc-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER7__GPIO5_IO07	0x1b0b0
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
new file mode 100644
index 000000000000..58019e185887
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+/dts-v1/;
+
+#include "imx6ull.dtsi"
+#include "imx6ull-var-dart.dtsi"
+#include "imx6ul-imx6ull-var-emmc.dtsi"
+#include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
+
+/ {
+	model = "Variscite DART-6UL with i.MX6ULL, eMMC, SD card on VAR-6ULCustomBoard";
+	compatible = "variscite,dart-6ul-imx6ull-emmc-sd-card-6ulcustomboard",
+		     "variscite,dart-6ul-imx6ull",
+		     "fsl,imx6ull";
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
new file mode 100644
index 000000000000..369d5d452913
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+/*
+ * Common dtsi for Variscite DART-6ULL
+ *
+ * Link: https://variscite.com/system-on-module-som/i-mx-6/i-mx-6ul/dart-6ul/
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com/
+ *
+ */
+
+#include "imx6ul-imx6ull-var-dart.dtsi"
+
+&iomuxc_snvs {
+	pinctrl_enet1_gpio: enet1-gpio-grp {
+		fsl,pins = <
+			MX6ULL_PAD_SNVS_TAMPER0__GPIO5_IO00	0x1b0b0
+		>;
+	};
+};
-- 
2.47.3

