Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796986342;
	b=oflcntu8QsyYvTdkx5FioDofgdc1/3ShFj+gRm4/PBVO4QnHsoLKfPI45P+cZ+/dueTy
	 J+B7zU6FmC7Q0ychHCN+ytZoUe8f8gts6OrJZmZdWFDPr58SAQIVhOOUqWhZInYsuZyNF
	 3CGtbnolbshiHf0Rgk5kZKyXOjxx6+a0IFsWbnW4mMDc9R5Rh8cXf8gyvyq73VXuw4RAL
	 Vwdln1dKaBYQk5M2OLh49v9ieL4h91XBrZc732Uqx2uhYMKxvC1EIX5zOLc4afoMCrF2w
	 WzwQUjkBHGDEqyMVUx1dxGl4Z6rjilaQ81itVE6mLiuFqTBf+MLkM7aoU5z7lZmqpVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986342;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qTLKof5ukp5xWwF3gmw3mATtVI7fKl698AMlMbTOBCQ=;
	b=AiaqNTha2RoDg56YydHhSg6FdGp2xZj1Bv4w+Az56Gb6yotWmB609wW4nC8K/Rf2rRR+
	 Xv6pA+oJOWCSdH5bCQAR/q33yG19KnjfS3TtoQx2+n8HlltOgrvBZRrPdxrYxpfs60dqA
	 JFr3g3YUm4o0IV81RT5YCM06XKLV196Om5LtqfUszOwlvf4Cj02Z7yzYyiUfM9fRw2WeN
	 //5NOsD55drpe1fkSMe+g6YMLocNwFSKRMJGli0ok5Rak8/+70zBopppY/jyX//+YhwJ4
	 wvNvzqCOYQhCbqYah73FsHcsDSa0WkW94XWn4GpAXI239daLATScgDLifdXpkPiV7Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dzW/gxD+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5D4606A31A;
	Fri, 11 Dec 2026 10:52:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dzW/gxD+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796986342;
	b=cjMwFjoOIMtgIILI9/ukp/XWZ2B5AKOoYGpSyO8E/HCXDjs+1BIb0CYRscuOTGw2pvd/
	 j7/t6xsE8X57xkYl2/S+8uQMaFgYjZH6W28L0/pwFJ6oa/mfitwA+9c/lKQRshJV6xx88
	 tl9w2qAXjXq4i2HI0Yw8uP8EHHS2Enw0qW/ZzehaSQZ7c/wfgwhHSLvP0Kbow2vODOmgJ
	 zjh+LTEw73UkrMMX02nAjqVWwgxa+qm8zS4W7AxFmPyO3bDXE+e0Bkrb7yC3gnOccSUjr
	 5e/0BycVewEEGBW+zy/PruwuUOnqdiQwwvkr9KhW7CbWzgcG2BAUlvWjccUoGAL/iqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796986342;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qTLKof5ukp5xWwF3gmw3mATtVI7fKl698AMlMbTOBCQ=;
	b=D2Z+f8YbdN2kT2XWkzOqSEHq/RvnMVe6J/bBCOglx7YBvgHuBl5bv5GE1rdKXHSS+ure
	 zXGnr2YnUG5awHlTCPb0lg7QRMGTM+juunUkLKVrZc3IdMvk7+NHq+YNcDRxI10XO5XSP
	 BZD6mMzMKU5kHoWvc3WXnEMwuRKcQHgTSvwfG0ZJa5wTXDyxA0ES9pgGQaXgY3Z8Jx1RZ
	 vgyZ0IXLX3ftXzZggzeBTVJCIigMZkqh8T811hA42oHLuw9VEfRhSvTFRDIDJnE671rDX
	 AkcLwheU+QUfzal9SG7CeYX02XC23zTiR1pnx1MGe0ucmze7TGNejAa3vFHMqmdDJTQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6E6471F0092B;
	Fri, 11 Dec 2026 10:52:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986342;
	bh=qTLKof5ukp5xWwF3gmw3mATtVI7fKl698AMlMbTOBCQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=dzW/gxD+GueMypjzqVm5E3SDSda1htAYpx5Xb3OzbC9vCtDvrju5WnLgtT30R1een
	 0r4w6wlP+2JIEwtoFWqv5ye9wWE3AfxEhwJINA0NYCE3K6RIzN/+uJhGNKCGrEB8/6
	 FWPKxk2ddjP+lPd37QB9ZPWlIup3CByKkv4MkAhCHGK5ff8YvaEVT4+LWOuBRSb2xo
	 fYHt6QHE0RrpBcPm35gfEzMKvx5M42XE6sTzvsKR30IBDhgPcI/Ut3Gq/qmbDgqmI1
	 OKZ8i9J9+rZlBSLnuvz599hSmrvbV9teTo2rjZ8y5sZofwR2GgOikbeTx/jdfjSP2W
	 N9qnFHNDVk/SA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C0B5352785;
	Fri, 11 Dec 2026 10:52:20 +0000 (UTC)
From: Phani Sahasra Akkinepally via B4 Relay <devnull+phani.akkinepally.oss.qualcomm.com@kernel.org>
Date: Fri, 11 Dec 2026 16:22:15 +0530
Subject: [PATCH] arm64: dts: qcom: add TSC2004 touchscreen support to DLC
 panel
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
Message-Id: <20261211-rtp_touch_enablement-v1-1-4359f3e4dace@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAN7VG2sC/z2PXW7DIBCEr2LxXEuwGDC5ShRFy7KuqeqfAq4qR
 bl7SVL1bUaab0ZzE4Vz4iJO3U1k/k4lbWsz6q0TNOP6zn2KzQuQYBVI3ee6X+t20HzlFcMnL7z
 WXtthiNHwqCKKhu6Zp/TzrD1fXr4c4YOpPrr+Epm/jrZXXzGxY6W5rZ06NMzambZmkKQ0Q1Ngn
 Q4e4kRkPRqtOQ7Pnn9qNACWg57AQGBnxxHRklNkvAfpnXXtgvT2QQUs3NO2LKm2r6hglHECJi8
 u9/svZS8miBQBAAA=
X-Change-ID: 20261203-rtp_touch_enablement-3644dd5e81da
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986339; l=3349;
 i=phani.akkinepally@oss.qualcomm.com; s=20261202;
 h=from:subject:message-id;
 bh=UkXcTPXqpqeGAiLI8tMmVeoYlTvAO0psRkMNFVU1TL0=;
 b=rydmDjTvrEj49x2M/ycLoZsMJ6FvUjddsXB0oHuT7QNpwxPrn44HUjGsu+mJhXMV1TNeomGlH
 zJ6gUrYG6mFDItc27XK7nBWaQNc0N9gvqXW2eDtF2ReE4UF4y6vwrFc
X-Developer-Key: i=phani.akkinepally@oss.qualcomm.com; a=ed25519;
 pk=ZNfsDUHyB35yu5HJTup3icAw/w6E35mX/pzvYLE/47I=
X-Endpoint-Received: by B4 Relay for
 phani.akkinepally@oss.qualcomm.com/20261202 with auth_id=1719
X-Original-From: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
Reply-To: phani.akkinepally@oss.qualcomm.com
Content-Transfer-Encoding: 7bit

From: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>

Add the TI TSC2004 resistive touch controller support on the DLC
panel overlay so touch comes up together with the display.
It sits on i2c4 at 0x48, with its interrupt and reset on the
TLMM and a fixed 3.3V regulator for its I/O supply.

The touchscreen min/size limits and the Y inversion are taken from
calibration of the DLC panel's resistive touch surface.

Signed-off-by: Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>
---
Add the TI TSC2004 resistive touch controller to the DLC panel overlay,
so the panel's touch surface is brought up together with its display.
The controller is on i2c4 at 0x48, with its interrupt and reset on the
TLMM and a dedicated fixed 3.3V regulator for its I/O supply.

The touchscreen min/size limits and the Y inversion come from
calibration of the DLC panel's resistive touch surface; they are parsed
by the tsc200x driver at runtime via touchscreen_parse_properties().

This overlay applies on top of the DLC0697 panel overlay, which is
listed as a prerequisite below.

Validated on sc7280.
---
 .../boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso    | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
index 2542abe59d34..c254af0f4e7e 100644
--- a/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
+++ b/arch/arm64/boot/dts/qcom/shikra-iqs-evk-dlc-panel.dtso
@@ -7,6 +7,7 @@
 /plugin/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/interrupt-controller/irq.h>
 
 &{/} {
 	model = "Qualcomm Technologies, Inc. Shikra IQS EVK DLC Panel";
@@ -16,6 +17,19 @@ backlight: backlight {
 		gpios = <&pm8150_gpios 1 GPIO_ACTIVE_HIGH>;
 		default-on;
 	};
+
+	touch_panel_extavdd: regulator-touch-panel-extavdd {
+		compatible = "regulator-fixed";
+		regulator-name = "touch_panel_extavdd";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-enable-ramp-delay = <233>;
+		gpio = <&tlmm 63 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-names = "default";
+		pinctrl-0 = <&touch_panel_extavdd_default>;
+	};
 };
 
 &hdmi_bridge {
@@ -75,4 +89,30 @@ panel_te_pin: panel-te-pin-state {
 		drive-strength = <2>;
 		bias-pull-down;
 	};
+
+	touch_panel_extavdd_default: touch-panel-extavdd-default-state {
+		pins = "gpio63";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+};
+
+&i2c4 {
+	status = "okay";
+
+	touch: touchscreen@48 {
+		compatible = "ti,tsc2004";
+		reg = <0x48>;
+		interrupts-extended = <&tlmm 85 IRQ_TYPE_EDGE_FALLING>;
+		reset-gpios = <&tlmm 76 GPIO_ACTIVE_LOW>;
+		vio-supply = <&touch_panel_extavdd>;
+		ti,esd-recovery-timeout-ms = <1000>;
+		touchscreen-min-x = <263>;
+		touchscreen-size-x = <3724>;
+		touchscreen-min-y = <124>;
+		touchscreen-size-y = <3917>;
+		touchscreen-inverted-y;
+	};
 };

---
base-commit: 1a1280df2ec93881cd639ca7b0f60af8773b3aab
change-id: 20261203-rtp_touch_enablement-3644dd5e81da
prerequisite-patch-id: a5ee3752035ac00542032673b92dfcc69a533ed4
prerequisite-patch-id: 85226eb3f252be7688aa6c71c599209767026096

Best regards,
--  
Phani Sahasra Akkinepally <phani.akkinepally@oss.qualcomm.com>


