Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511874;
	b=elCF+lDQH74sV1VDYZyz0RBGrP7EL9tlCfz09uM3vKmfKlB+Mxo7RNWhkC0bqvKpDkFh
	 4OVOmDxUKArsd+30GI1tV+2mjF9Ev59HTJPS8mfi/lMeb3lVn6zBI5gpgsNpm5rEmesfN
	 fEWfLNEKrUluc1J/apt485DozMyMZii2Ab/C0mzWJ3rjGuJEtJLPxwsxO8NU0JOeBDyyK
	 QsfGTiJRCrbyBXPy9/nrjl98ZYloC/HDnfGiUSX/jaqxKF0Uyxc/ebDEllw6fl3GJ0Rbe
	 olVIqTE5Gc8aIGsd1PT0IibiV74uio3o7ywx1sFp/P7I7N4NA0x6KcZ22gYsCEsYACg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
	b=d9DJB7tkvh4fFSa4LrNYmV788rO7VBjIJrV7fwdgv6SCPB6fmQx/X3fsxX0OThHojkAp
	 C1VnJUpRK+zsjDe/hBYB7J49o6OR76KHY97kjuustSC561z44Wi2QYsvJ2F/C5fRvwqDP
	 y9F9SN1gkarOLgOFCHH2vmPSnH4/GrbweMGJbwGJrf4KBpqyylO7fC9yDurwDj/wlAUbi
	 x9lGoGyHxASPA1xdbpBdIWFqdyAcqagq/m5le2mrABRTcWrYXGAww/VqJaMAIpKuiDT3v
	 udqme9TwR5dyOZNQyxCs7oDeyp6fF5KZS8vJoQesUGn78S1wjdE7EZ7hLO5uAdfCykQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmc40hoK;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC224606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:51:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC224606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bmc40hoK
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so489494f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511872; x=1798116672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
        b=bmc40hoKyrGmTIFCp2OH1WvADxobH2w+5N8s8GkaqnkZinHuxU1/vOQfADCFb+JgIT
         pI/KZQ4Of8CMqEzM5Gx2twLgrnfazJB8PqT8BZYlkqbRRmK4U/IGkEQyehSkeixKsOdA
         RQORqud88gMaYTvegoFgLCgaAooJdSYFT2EWj84FlGlBbzUPJSzCT6D3KjJxwCMtaprk
         M77nksMma9c3BX6zqad1rJ61ukV069jXmCJL95gL6rJhjD/2MfMfJszn9NCUE5saWF+i
         vNmD5Ua95kBcrdYp/Lw3RFzKrFeTLCZfSXzX2XrB7EYy+uO8cNPFufaEUlOkAj83QeBu
         SGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511872; x=1798116672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kNyRAtKx4zKP5yJauMUF0jGwFgCu8KSb6AG9dBOHNPw=;
        b=d8JfBHQw0Fd6nS+PLxX36H8RSnBVd5WnXkeveFb0fo5IDVfx+AXyJM6VRYETcmrlsH
         kDrRgJX0P+fYM6B0nBWsuIrfPkGUvTHaY6KaU0fe/Mu00cHMI+wRY3n98a+uiqigvoQ2
         bbu5j5yODaz12K7UtyvWRWwF5G94MEKgeFiiyUVYfs0wI0z8qkD+osjV8mjnO1H0KW23
         IrgIyO2eaXfirqR0ftpmGm1J6xnVhXhaRCMbCBX4d1zr4EvmYe2w0AfrIyoGnw0WZtSf
         i+drkXqxr/FSAMDCIuTu4unkvXTnS1Nmnj5VW1xpIiQNDGlYfnRaFT5dOee5YR6KoozY
         ZuKQ==
X-Forwarded-Encrypted: i=1; AL+hErGq/kTVu39I8jl+xJF4D8b+vKenhWAKu+mX+yjuazYI0YRaN4TQlz/W8YRGSGw/Qdsa2LW8DdsDYPdMsWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc+thiLHqfM9Z+Zpe7rakfo8Q17CfV1AmB1IIzGKnfnA3ws4qJ
	gZ+rKPqwW+IxN5HU+Ph9pWxgdSMp16YJv7XHN1fgVUV4H6jiIUOkr9YL
X-Gm-Gg: AZFdTZcgkA1bQyGfv9j+NRy7cSTsVUt+d/lVKjASs6+pJprennZ/whbw8BWzHD5exhm
	EhAO/hA84lea4Mg2sSukANw/v/4Yupb8ThNpWkzmXe8GuPpe8i7Yd0bFR1TodkzWyYn8aCWuWmI
	KQbAYdHHLoGy+XMJucksOkh4Ze+t1WF1pOvO1mIAJofaT+jC3hDgCPtAe6HN6qYgx9twdkiirH0
	46nhROYyLOv7yha2PwBUwzsDnQU/Mu7EocYCVaJCBFBJPC1vSfpIGX/ZmJlS12QsT+sUtEm3e1e
	a4qwrHNzMSSXdqZnK3Rc9tV+Rr4gpLQBQfUfYxV8G2P2pP3gms5UEvCZA87F+Jil8YIs9dpt+TK
	ZJ6EvJFzYoGEUc6C/hBjTBdMR1dduYFFwZ2MCK9INkyNTBYHKujjIou7nWAeCnybzLIazD2p5Jz
	Q+ti9ftjM63Fr8RWVt7j+tO4iFZDxkjCNzPwzmwauFJzdAfot285h2+CcSxTB2sERRHZp0RBWVu
	M4y+2MvzuMS5ugLtNIkGev4Zlqr2RxMVB3DfYbyAkkcNSg+UEoRGHmPu9Zk6dYjAUhz5hj6ijcX
	EtrcWUZUUCPZptHw2lkI5dfN4e0NZGwUetzwHok+P0H6AqHKkM0ibY5HP/n2kwXk0UuFENJ4Sen
	10LLVCnWoaMabdOr+wn9EGiEduWWOc98SxGq6sWS4aHzm+gG0WLCIrl8z3KEvwJFRKJw9GKZ5qT
	c4AL4aJGjnn4w=
X-Received: by 2002:a5d:6f0a:0:b0:4ec:7b4f:39c8 with SMTP id ffacd0b85a97d-4ec7b4f3b23mr1814223f8f.27.1797511872012;
        Thu, 17 Dec 2026 04:51:12 -0800 (PST)
Received: from bojack.localdomain ([187.13.215.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm12870195f8f.40.2026.12.17.04.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:51:11 -0800 (PST)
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
Subject: [PATCH v7 12/19] ARM: dts: imx6ul: Enable ADC1 on VAR-SOM-6UL and DART-6UL
Date: Thu, 17 Dec 2026 13:50:08 +0100
Message-ID: <a2891e1a47235e25dbe7331580a5c799e8098df7.1797508448.git.stefano.r@variscite.com>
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

Connect ADC1 to the fixed 3.3 V reference on i.MX6UL and i.MX6ULL
modules so the ADC driver can report the voltage scale.

Signed-off-by: Stefano Radaelli <stefano.r@variscite.com>
---
v6->v7:
 - Group the ADC changes for both modules in one patch. Add the 3.3 V
   reference regulator together with its first users.

v5->v6:
 - Move the VAR-SOM-6UL reference regulator to the codec patch.

v2->v3:
 - Set the ADC reference voltage to 3.3 V on both modules.

 arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi | 8 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi         | 5 +++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi   | 8 ++++++++
 arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi          | 6 ++++++
 arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi        | 5 +++++
 arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi         | 6 ++++++
 6 files changed, 38 insertions(+)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
index 415154c8e19d..e4c3ffff8176 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-imx6ull-var-dart.dtsi
@@ -27,6 +27,14 @@ reg_gpio_dvfs: regulator-gpio-dvfs {
 		states = <1300000 0x1
 			  1400000 0x0>;
 	};
+
+	touch_3v3_regulator: regulator-touch-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_3v3_supply";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &fec1 {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
index 617224662492..cceec59334fd 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-dart.dtsi
@@ -10,6 +10,11 @@
 
 #include "imx6ul-imx6ull-var-dart.dtsi"
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_enet1_gpio: enet1-gpio-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
index 13fec4cfe450..14357015dc90 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som-common.dtsi
@@ -38,6 +38,14 @@ reg_gpio_dvfs: reg-gpio-dvfs {
 		states = <1300000 0x1
 			  1400000 0x0>;
 	};
+
+	touch_3v3_regulator: regulator-touch-3v3 {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_3v3_supply";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+	};
 };
 
 &clks {
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
index feea24c0e068..3164e05a2cd9 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ul-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019 Variscite Ltd.
  * Copyright 2025 Bootlin
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 /dts-v1/;
@@ -16,6 +17,11 @@ / {
 	compatible = "variscite,var-som-imx6ul", "fsl,imx6ul";
 };
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
index 369d5d452913..f88209152931 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-dart.dtsi
@@ -10,6 +10,11 @@
 
 #include "imx6ul-imx6ull-var-dart.dtsi"
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_enet1_gpio: enet1-gpio-grp {
 		fsl,pins = <
diff --git a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
index 7049ac0283bd..88e64afa0a61 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
+++ b/arch/arm/boot/dts/nxp/imx/imx6ull-var-som.dtsi
@@ -4,6 +4,7 @@
  *
  * Copyright 2019-2024 Variscite Ltd.
  * Copyright 2026 Dimonoff
+ * Copyright (C) 2026 Variscite Ltd.
  */
 
 #include "imx6ull.dtsi"
@@ -14,6 +15,11 @@ / {
 	compatible = "variscite,var-som-imx6ull", "fsl,imx6ull";
 };
 
+&adc1 {
+	vref-supply = <&touch_3v3_regulator>;
+	status = "okay";
+};
+
 &iomuxc_snvs {
 	pinctrl_brcm_bt: brcm-bt-grp {
 		fsl,pins = <
-- 
2.47.3

