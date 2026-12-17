Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511872;
	b=XoJI95kKeVpAkXUZenkU1mXuc1vc2RZWX/rz7lzoYMoNG2vroqXm3KY9JbqPodfFfAGE
	 jj6Y/ntjIy06nulsMsJKLdKBVL4t09K4z7vH6Mp/YHdJKAcnNDOj7LGr0CwjOdBWS/Omy
	 nOtXEa/FveIppRVaps3Fw0SVQ5sYVei++kSi1WKpWXiLnERf1qO26rRX2K0DMYW6qKfby
	 jKluNgaEh+7T3P1Lx10yFeWRykPvPpEDkwHn0FwfLzYnW5nzmd5rNfazlCaKab5DdR9CB
	 4qZmfu5lfhL5spBDP6G8hDV9EKii/x73VCd8UGJNNILAp7JOxrg2Mu9se34bOP/6pXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=;
	b=IziBbzqHMDJNzbmVaJdbeGJr3km199QODhu+mMisDV+Piuk7J0mq3PItZFCXHwk4iQXn
	 hZ3wH4zUFqvoniccAlfHLywR0q6N7I/fMlwa5OrrmRUrXbrkXJ25Xp/3hKU2BLArKZAPb
	 s7D1VKNcEs63Ys3jo82ZUjs3h8znJeBKtHrPB9rug7/uJ+dAnipQSwKcXOLrKh9JHEXRd
	 XrjWsYhw3x8N+gP5xJPOgYBI1z96m8nfyPpk7UYVoqPG/33tcmXv8zkYRbuGTOyPO6SRV
	 ldZYGogJp+oAIKjv7xxwJf+nRa19B+vvoJywOVkVzP13mqnlbUchwql9rUNvygWwYnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVQq0h8i;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 193E1606A69E
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 193E1606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tVQq0h8i
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso483779f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511870; x=1798116670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=;
        b=tVQq0h8iCsMaqfBKif1nfDQN52yMDBH7fHmqFgfSSNJ11zSbXWNqZ/mkOEW4yCJHP3
         UWv/O9Lw5BH+8guHkIo4EVg7+N+A9tcewRyvf6hl/kxAeEuFp5LwykNy0TjFTWE6gb0J
         DqoXrgOP7n7R/E2DShybtByjIEILGVeZnWGVuE8+yYgMDVOnza0w8aRmNAcszfTfnaly
         +bFWGqM95QaT+jbtaJg2BTUvqOcUSv8rj/4wDgEXp1tPnqkwkucb1BkKIKHvzkXkhzi6
         e/7genjphqOlCFZZFMraEDmghIG9BweZwwVOyNb2u8moUhOPpYxUz7RnoGfNJrp/wLac
         mWOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511870; x=1798116670;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDosEpXbz/RzHeDk4uOWX5v/U0NJ0mAq7cBLkK7iAKo=;
        b=mUmOMf4Vo3zvHMrIzEBaQdFKk6ZQ9uVFqV1wP4HonTPwQYO6yz7+udwmZvQWW28R/n
         W+QkUczlVjWQ6aUYtsY9KV1O80WqURMZTN2FF55H9l8dsE2C8sUsAsvE6k5EHXxhC89q
         oUCyxKYuetGZmlVjJVufUArs9ltYpb9URzRtydepWmrOyofqq7voa4Es5XpB6V40/hAq
         yWJ818p3y5fFzTwgNZ4UTknlKLEfRPkTDhKIKY1NzdhEZv2ohuhstlly3t6eG77v7vV/
         QDynqmT1m8J6xiYqsMcNt9m7ValyC69j1NlYl//lqEBYlpxEeCcS4oG3QooSOi7tkvCd
         KOLA==
X-Forwarded-Encrypted: i=1; AL+hErFDN2n5+I6sn7Nyx3iP4ZU+5vjX/NZQgQqYO1mIp8t2X7ZX1K00L4bXBAyG4er9k2d82/Mx2AQtBNDLV+8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9F/g/91UQmQNp0XA77m+qpX4jq0Mll9a0htGBngytne5AIbue
	/uj6bvYOKea6/umeFQsoSbw0j8q7CsG8VsOSYsI/fm7j/aveOzuDueh2
X-Gm-Gg: AZFdTZfh8oJoPLOzxKxDhZd3XYzHpkCBFHYTuggoEGRtwoSGReJ7pkTmPAXGiRKvmn+
	EhneTHIyNGXp2ZDgxzlFKvkJz/hJd6qpqghA5JdAgKGeuSS+NHhxjDH4vLluGCG8nieN8V8pqG5
	21c7pZYz1IhV5ZosFo6P4GixmmmpuEp1QlGLbaK5qQvRD88l7ruNgNWprDqByC54N5EijB0h+6T
	2U98eeImDEtljIraR3WwhVjhjFPyarx3hz3neTf8icyHiZ0DDzuxaDN1X9908o2uE0vQyx/8AX3
	o3gmsO8ehNkP4Y6Pk8avCxdp3sbnRTrucCQr44lclC3wODKacKCCNIv/6lg01RGejYwCceyVuIV
	WGH4QWTvJLbVLdVOQnmuPZdYrqzfgHAe1wlEGRTY5JMIuHlMpdjhtPvVypqyIsyAZHkCZ/s2Io8
	7+OksbnkudWr4LtWUOC/8YOxfjgXBL+51EpV9u3PGq+zsT5qGO7aHn54jaRjh2jfjzxAJBRAZym
	dYzhX7mtA7SN2OBGD220BhjDdspKyRyImik2m7Xl0K5yVtMjQHQm+VVN4A1NFMKs66AV7Cn1uKS
	UGL2gUKnw8xlNkArEWV2Uhfu2z4EJ8nwxMFnwl9Vj7l8sojOACKET9ONCwYuFXAloCJKcWFls6M
	Wpcv7OpgTUfO38Xm8zudD5L/qQ3Qzx6/t1etXcujmLnx9hN/UyT1RWsrgHc60UgokwCixbMmhiU
	rVeyG4HGfApk0=
X-Received: by 2002:a5d:5958:0:b0:4b7:adf9:409f with SMTP id ffacd0b85a97d-4ec1da7ebdbmr2512719f8f.49.1797511870422;
        Thu, 17 Dec 2026 04:51:10 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:10 -0800 (PST)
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
Subject: [PATCH v7 11/19] ARM: dts: imx6ul: Add LVDS support to VAR-6ULCustomBoard
Date: Thu, 17 Dec 2026 13:50:07 +0100
Message-ID: <90c7d94f8a1f4e476caf3ae1d571c66ce004bd08.1797508448.git.stefano.r@variscite.com>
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

Move the panel and its timings out of the Concerto carrier file
so both carriers can share the LVDS description. Use PWM1 for the
backlight on VAR-6ULCustomBoard and keep PWM4 on Concerto.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Split LVDS support out of the initial DART-6UL patches. Add the
   panel include to the i.MX6UL and i.MX6ULL boards here.

v4->v5:
 - Share the panel timings with Concerto and use PWM1 for the DART
   backlight. Omit the display on i.MX6ULZ.

 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  1 +
 .../nxp/imx/imx6ul-var-dart-lvds-panel.dtsi   | 30 +++++++++++++++++++
 .../imx/imx6ul-var-som-concerto-common.dtsi   | 23 --------------
 .../nxp/imx/imx6ul-var-som-lvds-panel.dtsi    | 24 +++++++++++++++
 ...l-var-dart-emmc-sd-card-6ulcustomboard.dts |  1 +
 5 files changed, 56 insertions(+), 23 deletions(-)
 create mode 100644 arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
index caf401ece8f7..6c87e3ad8c94 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -9,6 +9,7 @@
 #include "imx6ul-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ul-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi
new file mode 100644
index 000000000000..75af399a35ab
--- /dev/null
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart-lvds-panel.dtsi
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: GPL-2.0+
+/*
+ * LVDS panel backlight wiring for DART-6UL on VAR-6ULCustomBoard.
+ *
+ * Copyright (C) 2026 Variscite Ltd. - https://www.variscite.com
+ */
+
+#include "imx6ul-var-som-lvds-panel.dtsi"
+
+&lcd_backlight {
+	pwms = <&pwm1 0 20000 0>;
+};
+
+&pwm1 {
+	pinctrl-names = "default";
+	pinctrl-0 = <&pinctrl_pwm1>;
+	status = "okay";
+};
+
+&pwm4 {
+	status = "disabled";
+};
+
+&iomuxc {
+	pinctrl_pwm1: pwm1-grp {
+		fsl,pins = <
+			MX6UL_PAD_LCD_DATA00__PWM1_OUT		0x110b0
+		>;
+	};
+};
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
index 8cc345ea1a4e..5abb620801ee 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-concerto-common.dtsi
@@ -45,29 +45,6 @@ led-0 {
 			linux,default-trigger = "heartbeat";
 		};
 	};
-
-	lvds_panel: lvds-panel {
-		compatible = "sgd,gktw70sdae4se", "panel-lvds";
-		data-mapping = "jeida-18";
-		width-mm = <153>;
-		height-mm = <86>;
-
-		panel-timing {
-			clock-frequency = <35000000>;
-			hactive = <800>;
-			vactive = <480>;
-			hback-porch = <40>;
-			hfront-porch = <40>;
-			vback-porch = <29>;
-			vfront-porch = <13>;
-			hsync-len = <48>;
-			vsync-len = <3>;
-			hsync-active = <0>;
-			vsync-active = <0>;
-			de-active = <1>;
-			pixelclk-active = <0>;
-		};
-	};
 };
 
 &can1 {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
index 996b37d35d6e..f2ce219d9f3f 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-lvds-panel.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 / {
@@ -41,6 +42,29 @@ lvds_enc_out: endpoint {
 			};
 		};
 	};
+
+	lvds_panel: lvds-panel {
+		compatible = "sgd,gktw70sdae4se", "panel-lvds";
+		data-mapping = "jeida-18";
+		width-mm = <153>;
+		height-mm = <86>;
+
+		panel-timing {
+			clock-frequency = <35000000>;
+			hactive = <800>;
+			vactive = <480>;
+			hback-porch = <40>;
+			hfront-porch = <40>;
+			vback-porch = <29>;
+			vfront-porch = <13>;
+			hsync-len = <48>;
+			vsync-len = <3>;
+			hsync-active = <0>;
+			vsync-active = <0>;
+			de-active = <1>;
+			pixelclk-active = <0>;
+		};
+	};
 };
 
 &iomuxc {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
index 58019e185887..aa0a7eade4da 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart-emmc-sd-card-6ulcustomboard.dts
@@ -9,6 +9,7 @@
 #include "imx6ull-var-dart.dtsi"
 #include "imx6ul-imx6ull-var-emmc.dtsi"
 #include "imx6ull-var-dart-6ulcustomboard.dtsi"
+#include "imx6ul-var-dart-lvds-panel.dtsi"
 #include "imx6ul-imx6ull-var-dart-6ulcustomboard-sd-card.dtsi"
 
 / {
-- 
2.47.3

