Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797908131;
	b=JUhpNU+BS6VGBkZFWmhG5HmcLJCIpaNK2KSULOFCEjjmUzotQcurh8cVondn+YdaydrV
	 l0vdWnEboaSzXZK145Wwl4tkQ1+Dz3kuVcGFahragcqcbBcKc/LqlXNp4QurXLr4LlVjl
	 kCyAplFteyQ0QHSMybuCDbefzVXNDGJfY1R6TEM9cz3keRBZmKUM7NuWPP6nPVqwNqRGU
	 95JqMBQ0xF9DHqUDPJIuaGpC+BlqnXLVlmjupXNauK6812hG7wC92UyMWfpsyu5L07kWh
	 2+o7eEgHMcS9VEfZSgLqR9l/jmbz7FtMR+kNZNEgWK+FBfQX8KcinG1cRqMVj0pr+og==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908131;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ciW5Hrl/uUfgCWO92/QmSxWB120mv/uu9bUa3Q3c6S4=;
	b=liqzTgUe9nI0mF5WNkmiEfcwZGPWe8YKyzS0lyvmkyYVZbOF7PJeBrb1YvCbwZd8gu50
	 P+oAFFjKuOH9yK92h3DUOGYleX/NIX9fhP6fB0rxI0fC33LC2klmBDF+Y+aCc15KSodjz
	 Qq4tT+HXj7uGFsJiS7E2pEiONXUIjmirzx2j0ZSFmYt0vQVn70yN7yS63UJchvidj2cIR
	 OAaDJkfYmuZuqv6vO2Kox6M4yXvLlnnPCY8cFxNWDaTidWxPhTlTwXJYSCE5ey88rY05K
	 DpvMdbk6y0mFp1Y0Ou56TOPl8n8ioOcrCKv7xxbRFfDqdhP5leKlROXXaL/GP7IwXnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOZuiVJK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7886E606A338;
	Tue, 22 Dec 2026 02:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NOZuiVJK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797908131;
	b=UfcUMm9HsCvZWtKcMIAsZ43TzVNroPhlsc0dXAmLVytqg+Yz8WQTTRb0TwGaBgcTi7Fr
	 Wu9rtuLp08V58qM1b10eLioWvCu9ydgsH3ccXwQHHK0pvy0YvBLLkUhz67H0+R1a3Kw2B
	 CVcBUX1p5Vq8Hlf0ortyQZB792JpHAlPSEptPz3zGo+uHUIymdxOADFwyPkfF7T3PLPnh
	 ZyedsyvAQzuHRLa4xVbd4BPEzCH+45opCLSeyBlW+elRz2c1MhrgnT0zZq/XzPzWB1Qfw
	 3CbD7kfhzTXF1BIOFCo/Fyt9MZf2jqOyr8Y6c4EuCM97+B1oCFRvOt4siDMfB6kL1CQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797908131;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ciW5Hrl/uUfgCWO92/QmSxWB120mv/uu9bUa3Q3c6S4=;
	b=HlqWBQ9F4rn0BaYd9eVDmwBKSscm44XtR4brbjT1lfFxldFK6hdGoo3m+vc57F8+sraQ
	 DMIoHh1Ihf6pzdMGeLGfVRCVR6ed7lvnYHv8TaAlWlkdoHhSvdraD8F0Ks6+sTO88mOls
	 pEUd9d2NLgCKhNbEBhd6KxZhxN/lcoQ+ZsCTNzvbDgx1UL1n+PjoqMF6U3Kzv5tJuqVfe
	 G5dLbSgpphVGMgjAcnPLRQTm19nfHa0QK5L9DDsB+r/q8THn80iySaIDow+mtzRfgeFG4
	 1IkLTu6188rpmmUBsXP437iRKu/hYCHrkjbcNymfJRDcA/geW+xE4ygL/5g9d2Vx4+Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5AB161F000DC;
	Tue, 22 Dec 2026 02:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908131;
	bh=ciW5Hrl/uUfgCWO92/QmSxWB120mv/uu9bUa3Q3c6S4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=NOZuiVJKwYQ0sV6JNZ8LfC1f3bz0+SAbkQjIYkxqdJcBxgI+VKBVC0fLrSJ46dpHG
	 I/X9uz+LXpK03xRcCwtLGU+D71ArkosXSSI/oNZGjMU4PyB56BQk/eerb4Vk/7N8Wr
	 /+RwU4RSrhYEtvvQIeLV85XJwrmyG0U3tYsyxhjnyYR/HQEvpHI32gWXGB59fR78uJ
	 NyejTwq2kc2gkDNREmXTmMqBjx0HsbZqs9GufoGrDKszid2BabjbGC20K+JZoLzust
	 YsCRWETB5W6/Wjie3rtoJHnhzM9OFXsavK1n0fzBQX3Uxz8r1gu/aJGJjLFHY2ss9C
	 kJcvdOw9D9QQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D97BF565EB;
	Tue, 22 Dec 2026 02:55:29 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 21:54:45 -0500
Subject: [PATCH v2 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and
 OLED)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-sp11-5g-dt-v2-2-88a5dc3ecf74@gmail.com>
References: <20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com>
In-Reply-To: <20261221-sp11-5g-dt-v2-0-88a5dc3ecf74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Dale Whinham <daleyo@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797908129; l=7836;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=lDYQpQr0ADZGhoMwEUsEKMNvGUp+it/G9Cd478NY9hg=;
 b=E3TrVfB4II5A7Cbi/LyWrBffKBD7B+IVMjTY0o+TBiKa2o29Yrx65W256YFQNLi/O7jHg0ZXz
 V5AuzYzmtdzD18z20im6/JawsHtgWqggJvIEKgww0Ry+5Oh5FDDYdTo
X-Developer-Key: i=jimmie.lin@gmail.com; a=ed25519;
 pk=3KDRF1RQ/9A7ZUVTdRVEZnVrGltdmq1bRocsOYeXezI=
X-Endpoint-Received: by B4 Relay for jimmie.lin@gmail.com/20261011 with
 auth_id=1164
X-Original-From: Haipeng Lin <jimmie.lin@gmail.com>
Reply-To: jimmie.lin@gmail.com
Content-Transfer-Encoding: 7bit

From: Haipeng Lin <jimmie.lin@gmail.com>

Add devicetrees for the 5G variants of Surface Pro 11 (Snapdragon):
LCD, X1P-64-100 and OLED, X1E-80-100.

The 5G variants have a Snapdragon X65 Modem (SDX65 17cb:0308) on pcie5.
UEFI powers up the modem and leaves it running (gpio221 VPH load switch
and PM8550VE gpio4 power-on high, PERST# released).
Windows does not power it on from ACPI, only off or power cycles it.

Describe the pcie5 supplies and pins in the common
x1-microsoft-denali.dtsi and model the VPH switch there as a boot-on
fixed regulator, to keep modem power and the power-on line as left from
UEFI (same behavior as X1 CRD, X13s, and SP9 5G). pcie5, its PHY and the
regulator stay disabled in the common file. The LCD and OLED 5G board
files include the corresponding non-5G board file and enables these
nodes, to keep pcie5 or modem rail enablement out of non-5G units.

Also add EL2 variants similar to other X1 boards.

The pins match the Qualcomm reference design and verified against
Windows ACPI and UEFI state:

- CLKREQ# on gpio150 (pcie5_clk), pull-up, 2 mA, from the PCIe5 D0
  power-engine entry in the DSDT.
- PERST# on gpio149, no pull, from the PCIe port helper's per-port
  reset list.
- WAKE# on gpio151: ACPI exposes only a virtual interrupt for this port,
  so this is the reference-design pin.
- The modem's VPH load switch enable on gpio221, 4 mA, no pull, as
  left from the UEFI.

Tested on a Surface_Pro_with_5G_11th_Edition_2077 (LCD): the link
trains at Gen3 x2 as under Windows, the modem boots its own firmware
into mission mode, and with the matching MHI MBIM channel config it
registers and passes data over 5G NR.

Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
 arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi  | 71 ++++++++++++++++++++++
 .../dts/qcom/x1e80100-microsoft-denali-oled-5g.dts | 24 ++++++++
 .../boot/dts/qcom/x1p64100-microsoft-denali-5g.dts | 24 ++++++++
 4 files changed, 123 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 9072da5c3848..e5ba2478587a 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -570,6 +570,8 @@ x1e80100-medion-sprchrgd-14-s1-el2-dtbs	:= x1e80100-medion-sprchrgd-14-s1.dtb x1
 dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-medion-sprchrgd-14-s1.dtb x1e80100-medion-sprchrgd-14-s1-el2.dtb
 x1e80100-microsoft-denali-oled-el2-dtbs	:= x1e80100-microsoft-denali-oled.dtb x1-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-denali-oled.dtb x1e80100-microsoft-denali-oled-el2.dtb
+x1e80100-microsoft-denali-oled-5g-el2-dtbs	:= x1e80100-microsoft-denali-oled-5g.dtb x1-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-denali-oled-5g.dtb x1e80100-microsoft-denali-oled-5g-el2.dtb
 x1e80100-microsoft-romulus13-el2-dtbs	:= x1e80100-microsoft-romulus13.dtb x1-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= x1e80100-microsoft-romulus13.dtb x1e80100-microsoft-romulus13-el2.dtb
 x1e80100-microsoft-romulus15-el2-dtbs	:= x1e80100-microsoft-romulus15.dtb x1-el2.dtbo
@@ -596,5 +598,7 @@ x1p42100-lenovo-thinkbook-16-el2-dtbs	:= x1p42100-lenovo-thinkbook-16.dtb x1-el2
 dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
 x1p64100-microsoft-denali-el2-dtbs	:= x1p64100-microsoft-denali.dtb x1-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
+x1p64100-microsoft-denali-5g-el2-dtbs	:= x1p64100-microsoft-denali-5g.dtb x1-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= x1p64100-microsoft-denali-5g.dtb x1p64100-microsoft-denali-5g-el2.dtb
 x1p42100-microsoft-sp12in-el2-dtbs	:= x1p42100-microsoft-sp12in.dtb x1-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-microsoft-sp12in.dtb x1p42100-microsoft-sp12in-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
index cc7cbd46c0d7..a545ee86234d 100644
--- a/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
+++ b/arch/arm64/boot/dts/qcom/x1-microsoft-denali.dtsi
@@ -324,6 +324,29 @@ vreg_wcn_1p9: regulator-wcn-1p9 {
 		vin-supply = <&vreg_wcn_3p3>;
 	};
 
+	/*
+	 * Switched VPH rail for the SDX65 modem, only populated on 5G SKUs.
+	 * UEFI powers the modem up and leaves it on.
+	 * Leave its power-on line (PM8550VE GPIO 4) untouched.
+	 */
+	vreg_wwan: regulator-wwan {
+		compatible = "regulator-fixed";
+
+		regulator-name = "SDX_VPH_PWR";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+
+		gpio = <&tlmm 221 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+
+		pinctrl-0 = <&wwan_sw_en>;
+		pinctrl-names = "default";
+
+		regulator-boot-on;
+
+		status = "disabled";
+	};
+
 	sound {
 		compatible = "qcom,x1e80100-sndcard";
 		model = "X1E80100-Microsoft-Surface-Pro-11";
@@ -1016,6 +1039,24 @@ wifi@0 {
 	};
 };
 
+/* SDX65 modem, only populated on 5G SKUs which enable pcie5 and its PHY */
+&pcie5 {
+	vddpe-3v3-supply = <&vreg_wwan>;
+
+	pinctrl-0 = <&pcie5_default>;
+	pinctrl-names = "default";
+};
+
+&pcie5_phy {
+	vdda-phy-supply = <&vreg_l3i_0p8>;
+	vdda-pll-supply = <&vreg_l3e_1p2>;
+};
+
+&pcie5_port0 {
+	reset-gpios = <&tlmm 149 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
+};
+
 &pcie6a {
 	vddpe-3v3-supply = <&vreg_nvme>;
 
@@ -1258,6 +1299,29 @@ wake-n-pins {
 		};
 	};
 
+	pcie5_default: pcie5-default-state {
+		perst-n-pins {
+			pins = "gpio149";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
+		};
+
+		clkreq-n-pins {
+			pins = "gpio150";
+			function = "pcie5_clk";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		wake-n-pins {
+			pins = "gpio151";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
 	pcie6a_default: pcie6a-default-state {
 		perst-n-pins {
 			pins = "gpio152";
@@ -1309,6 +1373,13 @@ wcn_sw_en: wcn-sw-en-state {
 		bias-disable;
 	};
 
+	wwan_sw_en: wwan-sw-en-state {
+		pins = "gpio221";
+		function = "gpio";
+		drive-strength = <4>;
+		bias-disable;
+	};
+
 	cam_indicator_en: cam-indicator-en-state {
 		pins = "gpio225";
 		function = "gpio";
diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
new file mode 100644
index 000000000000..93d6a346e063
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ */
+
+#include "x1e80100-microsoft-denali-oled.dts"
+
+/ {
+	model = "Microsoft Surface Pro 11th Edition (OLED, 5G)";
+	compatible = "microsoft,denali-oled-5g", "microsoft,denali-oled",
+		     "microsoft,denali", "qcom,x1e80100";
+};
+
+&pcie5 {
+	status = "okay";
+};
+
+&pcie5_phy {
+	status = "okay";
+};
+
+&vreg_wwan {
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
new file mode 100644
index 000000000000..d62c329f9c10
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ */
+
+#include "x1p64100-microsoft-denali.dts"
+
+/ {
+	model = "Microsoft Surface Pro 11th Edition (LCD, 5G)";
+	compatible = "microsoft,denali-lcd-5g", "microsoft,denali-lcd",
+		     "microsoft,denali", "qcom,x1p64100", "qcom,x1e80100";
+};
+
+&pcie5 {
+	status = "okay";
+};
+
+&pcie5_phy {
+	status = "okay";
+};
+
+&vreg_wwan {
+	status = "okay";
+};

-- 
2.56.1


