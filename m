Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667979;
	b=baKPofIUzcSoY5xZACy+t6M9GnkItNXROaMqWS16RH1oIZmESHhiK/4UHiI1nTV/6Rt+
	 QjtYl9Eq2l6mGrPmKsRSZraAUUwOcEv9uYgLSkDwOrlYCtJ2OdvEWD1DG4FVscwyq4wOG
	 STWZdHUBwlVCiQqbD4ux/OeZZYbqW9OeH52EItFBsStlQOEwOcyF4LMF4rCJxaHXbx6jn
	 Q7g7BPjvJhwRGkXHvgoi2cgyReyWWMX7P0J8uBAqnbfMAbFvdYJZJgs+J7vbtsomyZLUu
	 LpAftFxlOmo1GNU4oyJyJaSYa3fqFHx7vo8uxBmkZhHGhDTk0lRfKP34/cmvFwt9Fug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=;
	b=4Ihkg3c2rw5ny3vkj7aE5tTO+3GYedTGszQzzDYmk5Ljogc7b5s/FFusYSgnxXDxL0fi
	 B3NuPH0AuT/tfWzShuCwyvFaN0oc+iWeaw1wnp8yfYVyFhRaxV3u9uEdJpN6tThdXHeVk
	 3xi2+NE8UBoJrSf3RJtkcdKypxNORyBYU4wvbgs2r5T5vJR5uNeDXUbPOdJdnzzmL80fE
	 aEhJZ+xdmhp+aTl7/3enX7DpdRgOQSP0gXiigrw3Oj16CUcg0bfHr6utFZAC/BoxRGLy+
	 MHR/sC4uWHcNqDpdbgIh6AwhrADXdjweAnlw4bSvRfX0pCGuiWb7m+tDOkL/6gxg2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sProXq24;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F2C360A381E
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F2C360A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sProXq24
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3095832f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667977; x=1797272777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=;
        b=sProXq24byIcAdHhyt62gSYM2qzUGQXdIJ0sy2habLQmcbkEwRPYVQ8LrgffnpoMM7
         OI/58QLGgECdCvITJ0LJIinmDwzmHSsCWZTwu0nMfYUKa8rmpSyc5Xp/g0eQXnh/qbwD
         K4mdzyWrKhiknhOqbWcvNv5v0nvtESNQgGDU1s6xnNkEqXIdMlY36LqA7p4BZR+d7m7g
         pU8IiA6/4drukKN54M2MUvONorM0M0gnK/FzcIovLgmdUTR7uw/NkP/dhJJoro60m58W
         nl9DOjgeU5CC3KrKVLrGh6PB9nIMMXwkroSWo+XM8pxPDoogWRb26fDowRV6gWZFSjPW
         ZUZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667977; x=1797272777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kycbcCgvCfW6mJnaHnZ7eVE2wKz+sbhj16aofjN3Z2c=;
        b=S1VfsJ2uUTmOEDpt9N30lR6cnNGrHpeJgnFZqgtJTQNXeEi7ICWf79DZLWAz9g9dMt
         aq7AcH0B1V06XGbrml2zWAAGAWEUBbYZujhNO5vjFGZud4mQZZtJdIQvUXCW83FevkSj
         3xkg4v5zqlFYQliHwU/SFfOpSAty348jSIbqZYtFnRKIPsnOy09teKU0v3noR2QsjhvJ
         49JD+SGr4pBLmykyGNKvvykSz49u4jRwQljhkDzIgca717/fUW/D0BEgRu5xlph3Ck56
         W6lcuq+hhNyg+/9JU1pY8dRTZKKBZexl0TkUUSehrPAJMAspwfvgMcd2Se8AfskG+47K
         gZ2w==
X-Forwarded-Encrypted: i=1; AL+hErGCWm2IywfEndlxXFdO5RBhUhXZMWdzE7HXSW65LbpBYHS9HF0YYPv0UbEupfcIkD6DFiWn1hn18YO+CIY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOya7OP0wst7RnZB5NNfI2kkGwifolyAMZ7NPIW681dY2+kzgz
	gnnooE0AXE2QtB/Esm03eJGd4UPiUOqilyn2lM6wt5icmliD2jMHi/l7
X-Gm-Gg: AZFdTZf32RwZxLTh4bh/o3Zt0RkBEiSyVtkNKUrlTMjVUjaWJfUjkY8XD1XwbuW0mTM
	OOxiR6o+D84FtEKh5mbLoigWhSZaH81uAGoLJddQNPtedYgSXNsA4lIw47MQD67vuXTNhdhAyOX
	aSZy3iTkGO/LM62oOBnTn4JFkqumk9kyGqnU04SF5lJL9sMqCmHlQZzbqzcJ7yXcATka6wQ8CI6
	nGY86JGeYI7PAvOo+SHoOsgpCYX0PWiq/vDUjKNwgw+5qpHWG+bgdc4Lpjj9xoCPI9nfwMNXG+M
	eM7FwEcvZq54rEn/zbKxy1f3VTgQch+MmoAIsnjsEcXWCdEYZanqHd9A6vc6ZiFTxZy+cWkZKDv
	YToPfDvbZdXyhZdqm772d5EmLWXYkV4b1itusd99NZgNcUJLya8RwbNn+x3Z2J6vKTJ7u/kO8TC
	YHy39L5VTLSRK4FWoFDpICFcAG8cZne79QCbz6B8WvXOuWXCEqaZQ7zTWMj+YfTBfuiO9t5TDmo
	8KjjTV8FpjV7f8DyPVvW5B7+MuvFFL7qs2pHHRVTvINif7LSTd5MloafuCoitZfukx3IWNHwz6L
	+4o+nNESzE+c3EEiEA3lmonJ79ZvLPFT54qJH1EjESUXSIbdfHOsauPi/jthXWl/DkKBhveu40U
	J95lSVfO/dsUfQwWB4GGwYMHWw6VUquRl5GJys8nbdhnrG4qyp5+TH90=
X-Received: by 2002:a5d:6f13:0:b0:490:a3e7:8af3 with SMTP id ffacd0b85a97d-4d1ea1d5fc3mr21099675f8f.35.1796667976534;
        Mon, 07 Dec 2026 10:26:16 -0800 (PST)
Received: from Lord-Beerus.station ([93.146.104.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173e9514csm26068527f8f.43.2026.12.07.10.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:26:16 -0800 (PST)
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
	Shawn Guo <shawnguo@kernel.org>,
	Joseph Guo <qijian.guo@nxp.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Josua Mayer <josua@solid-run.com>,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Hugo Villeneuve <hvilleneuve@dimonoff.com>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Antoine Gouby <antoine.gouby@toradex.com>,
	Marek Vasut <marex@nabladev.com>,
	Qiu Guochang <guochang.qiu@cn.bosch.com>
Subject: [PATCH v6 10/13] ARM: dts: imx6ul: Share Variscite PHY clock and update PHY options
Date: Mon,  7 Dec 2026 19:25:53 +0100
Message-ID: <2ccb130e2c5d02760b46afbccd643508276ae401.1796660600.git.stefano.r@variscite.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796660600.git.stefano.r@variscite.com>
References: <cover.1796660600.git.stefano.r@variscite.com>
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

Move rmii_ref_clk from the ENET2 file to the VAR-SOM-6UL common
file. Symphony needs the same clock but must not include the
Concerto FEC2/MDIO configuration to obtain it.

Encode the Micrel RMII clock selection as <1> to match the updated
binding.

The existing Concerto descriptions hold PHY reset for 100 ms but
do not specify a delay after releasing it. Use the reset timing
validated by Variscite: assert reset for 10 ms and wait 100 ms
after deassertion before accessing the PHY. Apply this timing
through the shared Ethernet files to both the existing Concerto
boards and the new variants.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v5->v6:
 - 

v4->v5:
 - Replace the broad Concerto conversion patch with a focused Ethernet
   update. Move the audio, storage and carrier consumer updates into
   patches 7-9 alongside the corresponding shared-file changes.
 - Retain the existing ENET1 and ENET2 option files and move the PHY
   reference clock into the module common file for Symphony to reuse.
 - Encode the Micrel clock-selection property as <1> and apply the
   validated 10 ms assert / 100 ms post-deassert timing through the
   shared Ethernet files, including the existing Concerto boards.

v2->v3:
 - Use the shared storage and wireless option DTSI files.

v1->v2:
 - Use the shared WM8904 codec DTSI in the existing Concerto boards.

 .../dts/nxp/imx/imx6ul-var-som-common.dtsi    |  8 ++++++++
 .../dts/nxp/imx/imx6ul-var-som-enet1.dtsi     |  6 ++++--
 .../dts/nxp/imx/imx6ul-var-som-enet2.dtsi     | 19 ++++++-------------
 3 files changed, 18 insertions(+), 15 deletions(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index d2a9877344ce..ef838ae07297 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -20,6 +20,14 @@ memory@80000000 {
 		reg = <0x80000000 0x20000000>;
 	};
 
+	/* ref_clk for micrel ethernet phy */
+	rmii_ref_clk: rmii-ref-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <25000000>;
+		clock-output-names = "rmii-ref";
+	};
+
 	reg_3p3v: regulator-3p3v {
 		compatible = "regulator-fixed";
 		regulator-name = "3P3V";
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
index 6b1e34347bec..ace6d9f35b87 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet1.dtsi
@@ -5,6 +5,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 &fec1 {
@@ -37,8 +38,9 @@ ethphy0: ethernet-phy@1 {
 		clocks = <&rmii_ref_clk>;
 		clock-names = "rmii-ref";
 		reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-		reset-assert-us = <100000>;
+		reset-assert-us = <10000>;
+		reset-deassert-us = <100000>;
 		micrel,led-mode = <1>;
-		micrel,rmii-reference-clock-select-25-mhz;
+		micrel,rmii-reference-clock-select-25-mhz = <1>;
 	};
 };
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
index f0ed71798617..a207a720bd30 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-enet2.dtsi
@@ -7,15 +7,6 @@
  * Copyright (C) 2026 Variscite Ltd.
  */
 
-/ {
-	rmii_ref_clk: rmii-ref-clk {
-		compatible = "fixed-clock";
-		#clock-cells = <0>;
-		clock-frequency = <25000000>;
-		clock-output-names = "rmii-ref";
-	};
-};
-
 &fec2 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&pinctrl_enet2>, <&pinctrl_enet2_gpio>, <&pinctrl_enet2_mdio>;
@@ -33,9 +24,10 @@ ethphy0: ethernet-phy@1 {
 			clocks = <&rmii_ref_clk>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 0 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <1>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 
 		ethphy1: ethernet-phy@3 {
@@ -44,9 +36,10 @@ ethphy1: ethernet-phy@3 {
 			clocks = <&rmii_ref_clk>;
 			clock-names = "rmii-ref";
 			reset-gpios = <&gpio5 5 GPIO_ACTIVE_LOW>;
-			reset-assert-us = <100000>;
+			reset-assert-us = <10000>;
+			reset-deassert-us = <100000>;
 			micrel,led-mode = <0>;
-			micrel,rmii-reference-clock-select-25-mhz;
+			micrel,rmii-reference-clock-select-25-mhz = <1>;
 		};
 	};
 };
-- 
2.47.3

