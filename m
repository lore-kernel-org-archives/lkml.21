Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693603;
	b=vRg5Ib3rueunQrBjcJDYATBO7qky7vrKXKJBs8kexJxc4Vf7Y/bXWG/SDbMHzGbjpLz5
	 eHaeT94bfo7aG9HIQA4l9QnpqjPX/1vzV2ZIaASgm981Lfrtl0apfGz9M1FYrMoDvONS7
	 rd7amBUt/b4zn7L6jY3V4QF/xukdqInF2FQQD3rTRlHdImiG2DVu8/zAQvf+8CFAMldfm
	 e2C0nDW/MxqXVEAvK2G9ZAQrewEHVDT2T5KzRUMo6rQyC69/nT0o1cq5ifQK7MEWsXf5/
	 NNpXcGSXFVg/5PX3NZ6C3VkHlNN65tQrHdPL5Vz3JYUnIG+8CPPZ/5dgQxwKnNxZy3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693603;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ix55BBQACwdlUJ6bniDLtR9mwcm+1tCkwDcvbi6WIiM=;
	b=pIxRk7r7wBY+aRlUYAp4Adr4s/YlT0oP3xUbf19bPy9My2ua0BcPffNHH87m2ZIUSNKf
	 f6MZOcEqP4NEOvB48wK34m54erxiZE1LAA+VnbmG87uTjP8PiWoE8bnWwYnBjZPN2ihw9
	 ufKyeaJkD3njo4IeE6/dPJ85CaWxszVPjfp253FT3XND4KKxY9un8drBcR39lf0YFVPiH
	 RNpX8BUBotSwJ7GU+mNOXoEQFKl0vhNbaF1rI06r/ieNRXzQ7jJGiq0IFcICFIQgOHAqe
	 2EsEKKoBRj2JDdVjdiuE4Or0X28LwPHL/jpvDByW1433dLIHU8sg6EVW3urnvz/LO1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpYjX6RY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EBC606A33B;
	Tue,  8 Dec 2026 01:33:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LpYjX6RY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796693603;
	b=lR72Xt3pjyqxyL+H35jnHJMqvpoaDLOthsLNdrry/BuSbDpyhZmCfSKDM5S70+RaO6bk
	 HtuM97J28ti7UeNmFQIIlXhmlE3ZGpMMQrYH+VWrAnChTpOBE+pV8tPnEGrCPq1jDJLGX
	 jfGw6x7ZMFcOEUMzwUcEM5Q5gsaAPSTUYak+bcxdjR5ahRMF9dgWWl7vA7U94eG0i1c0K
	 tw7HDUeLGPcEmRH1XoYUrpmGo9cQ9ARp6omQhgh6RV4BcirF4L+aQlREcs0I03Tu7IUyh
	 Y3ywWoU5j+QLZFEvEEgNfP65N7ppQG/uSjENotgQUYIiwf5DB16+n1i1ogrku+ANXDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796693603;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ix55BBQACwdlUJ6bniDLtR9mwcm+1tCkwDcvbi6WIiM=;
	b=cnzoAUAYXp3K9Vme36lg37IohDN40aC7UKPXQs/47T/fb1P1llGAu6Wc6dmxBkfbNCEe
	 gl8LfKZojIBRfvIACc5x1QSxaJ9dX3jIuFjE4AykmvLKZ1oQ66534pFlKjsiF9V+uceKc
	 ty0cGy2j6WQfTz3btjBza0EZoHNnznHzVfYcH/bGLTwBidBBTNcc++xgcsHwig2HnFJH+
	 Th6P9kfTVXYGr6SXOlcOx8//mB37lgZI68INxBcQ5qr06cbUnB0Ya7x2Yv6ddtDHemTc4
	 HQ9W/UX1g0rCZmoDIVytUsFhDi+OFkUci+t9xNWOOHRJGdU5DL23KE7TPdhc4n+dkQw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 612A11F00A04;
	Tue,  8 Dec 2026 01:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796693603;
	bh=Ix55BBQACwdlUJ6bniDLtR9mwcm+1tCkwDcvbi6WIiM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LpYjX6RYGcFX0BxbCX2SWdxVntcK/ZFkpAX68cHEok7KHi3xR2i6qttO/Wuu63tt+
	 EqkMmUezHL16L2WI1OAmQDtGTNRA5YerunSfuVaWJCDCZfItNAL3zTSMijlnJPUQW6
	 xRRv5E3MkHWkHapbKeZJqmz0Jziimx5ZE4fZ/rt5h7nEIu7lYG2hRS8kwSoPI4flBP
	 dTzPSKSJYTegYEb7TY2dTe8jTiY8B2dcn8Fh1RmhXUI0ZWY9GVIOjB7vN+0OMk0yB/
	 zgPkFEGdmeFdcIS48S+IVPgonxzwM5SQO0zFAHr5zpmFkB1xLA90Q6cggXMQ7ooDbD
	 BBGp4rjk02ggw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5B725106B;
	Tue,  8 Dec 2026 01:33:21 +0000 (UTC)
From: Haipeng Lin via B4 Relay <devnull+jimmie.lin.gmail.com@kernel.org>
Date: Mon, 07 Dec 2026 20:33:01 -0500
Subject: [PATCH 2/2] arm64: dts: qcom: Add Surface Pro 11 5G (LCD and OLED)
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
Message-Id: <20261207-sp11-5g-dt-v1-2-d42a76be08b5@gmail.com>
References: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
In-Reply-To: <20261207-sp11-5g-dt-v1-0-d42a76be08b5@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Dale Whinham <daleyo@gmail.com>, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Haipeng Lin <jimmie.lin@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796693601; l=7226;
 i=jimmie.lin@gmail.com; s=20261011; h=from:subject:message-id;
 bh=0RDejDcT2DpLDlsXadz1frh2sbpelxMmh8C+JJLfiP4=;
 b=F1sbg3ePNuKmwM0ggy6wv6uMxMRI3Ee8jJqrFsH6yzgl/okinDFiZhz+TtnbVXTclTUm0ic3t
 zsRZoKcoG98CdrWigESpnpLqrFbxGqp05KVC1tRjfMbd8hUn5lhfYvN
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

Add a common 5G fragment (x1-microsoft-denali-5g.dtsi) enabling pcie5
and its PHY and models the VPH switch as a boot-on fixed regulator,
to keep modem power and the power-on line as left from UEFI
(same behavior as X1 CRD, X13s, and SP9 5G). The LCD and OLED 5G board
files include the corresponding non-5G board file plus this fragment to
keep pcie5 or modem rail enablement out of non-5G units.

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

Suggested-by: Dale Whinham <daleyo@gmail.com>
Signed-off-by: Haipeng Lin <jimmie.lin@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  4 ++
 .../boot/dts/qcom/x1-microsoft-denali-5g.dtsi      | 83 ++++++++++++++++++++++
 .../dts/qcom/x1e80100-microsoft-denali-oled-5g.dts | 13 ++++
 .../boot/dts/qcom/x1p64100-microsoft-denali-5g.dts | 13 ++++
 4 files changed, 113 insertions(+)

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
diff --git a/arch/arm64/boot/dts/qcom/x1-microsoft-denali-5g.dtsi b/arch/arm64/boot/dts/qcom/x1-microsoft-denali-5g.dtsi
new file mode 100644
index 000000000000..44ac3495b742
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1-microsoft-denali-5g.dtsi
@@ -0,0 +1,83 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Microsoft Surface Pro 11th Edition dts fragment for 5G SKUs
+ *
+ * Copyright (c) 2023 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ */
+
+/ {
+	/*
+	 * Switched VPH rail for the SDX65 modem.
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
+	};
+};
+
+&pcie5 {
+	vddpe-3v3-supply = <&vreg_wwan>;
+
+	pinctrl-0 = <&pcie5_default>;
+	pinctrl-names = "default";
+
+	status = "okay";
+};
+
+&pcie5_phy {
+	vdda-phy-supply = <&vreg_l3i_0p8>;
+	vdda-pll-supply = <&vreg_l3e_1p2>;
+
+	status = "okay";
+};
+
+&pcie5_port0 {
+	reset-gpios = <&tlmm 149 GPIO_ACTIVE_LOW>;
+	wake-gpios = <&tlmm 151 GPIO_ACTIVE_LOW>;
+};
+
+&tlmm {
+	pcie5_default: pcie5-default-state {
+		clkreq-n-pins {
+			pins = "gpio150";
+			function = "pcie5_clk";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		perst-n-pins {
+			pins = "gpio149";
+			function = "gpio";
+			drive-strength = <2>;
+			bias-disable;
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
+	wwan_sw_en: wwan-sw-en-state {
+		pins = "gpio221";
+		function = "gpio";
+		drive-strength = <4>;
+		bias-disable;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
new file mode 100644
index 000000000000..dd34e7abf320
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1e80100-microsoft-denali-oled-5g.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ */
+
+#include "x1e80100-microsoft-denali-oled.dts"
+#include "x1-microsoft-denali-5g.dtsi"
+
+/ {
+	model = "Microsoft Surface Pro 11th Edition (OLED, 5G)";
+	compatible = "microsoft,denali-oled-5g", "microsoft,denali-oled",
+		     "microsoft,denali", "qcom,x1e80100";
+};
diff --git a/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
new file mode 100644
index 000000000000..ab654cc908e8
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1p64100-microsoft-denali-5g.dts
@@ -0,0 +1,13 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Haipeng Lin <jimmie.lin@gmail.com>
+ */
+
+#include "x1p64100-microsoft-denali.dts"
+#include "x1-microsoft-denali-5g.dtsi"
+
+/ {
+	model = "Microsoft Surface Pro 11th Edition (LCD, 5G)";
+	compatible = "microsoft,denali-lcd-5g", "microsoft,denali-lcd",
+		     "microsoft,denali", "qcom,x1p64100", "qcom,x1e80100";
+};

-- 
2.56.1


