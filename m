Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060422;
	b=bqTg3NSqirXvvSrQyQ0SZ0/PKUUhuFgYm2bvUJBgVZnzvEiAZcwkezLpHwiW5qIEbbWO
	 h+emK/2HtYrZPwPF7mp8gqKilxBtrMJDR8hqEvK3CGs/Xb8C+aOhGOb5p4bQdle1zWf2J
	 hNYbdTET/ofPT5X4Onx+WqBTpJXniFIJK5zYQUt4pBkoxbOtC1bbqjF2yird5cKdI79WJ
	 EUq7KTODv1vYewJL61HwdAeOuQDuxrtFa7+A2uBKjHsJ5zhxURGX3aX6M/7VuUJJhCTqr
	 xqPILwvDtrs3ePjg1AbFM3mUk+Qerc8bsQXGwOo/TXV42y2XniEEVHfsUsOR6P02UlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060422;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fsLY+VJR3U91n1eckcBK0M4Vy9nnlOy46kT6wKQYcvc=;
	b=o32H0ZVR2CYWnkbDUp7SsIG6AAhbtG2czo/KN/gMBiJyQeJcG6448UtX5HPo2OKowzrv
	 vV0v891oyej9EO3Vm5UfvgbXDuzDVc5LUZtSYvE+mEvKrlQIoljr2dQ4IrzJlnF0LBYoa
	 EBNWjzHf4+auYAZdhfaL9P7Rn8U3rAIBphy4QmuR0T7fkHJO0fqBFe86PCnuYv4sbT1Cz
	 TQ27o7Cv2GU0MkBK9HZqjboNA/TnElgCG+TL3TWdQFqR7fVAlcCwfpRx6ta1C/jdHkNHR
	 MJnGrg5gJxEJjZmbcE7n5CHXDlu6LMPYnSd0jnLB3PN3nFw3fv6FNheSiANAJK8ZPag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp58ZTBt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DF4606A331;
	Mon, 30 Nov 2026 17:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp58ZTBt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796060421;
	b=gynTpFAPeR1uaDuakt+NTSm/jzbxYTvWIWpReXcbcr7cV5T740oetUAMFh995LVkv/0W
	 kEiJN2wX1Rnr97wXi5u14PbbG4rt27dHFOK+dHRRAJzJDOyUy1oEMK80qpwOYZQEh0682
	 EM1t880krrqwfV5OccuMCQbFetBAktPymYT5EkdWmQGQinoe0Og6XZNBEU6cJDQZ/4Tw6
	 F7TnPrGDCRvE198X0teC5baYQYxwtaU9B64qg5cwD8tUe1Uvktq1V4u7lCBL4KyZ65DX7
	 2Hb9rlyWCk1w25vksdmzHBAPPl9T01Vl3vtL+fmGGWE7dsWWqVjbsVfxCFVy3ZPO8lw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796060421;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fsLY+VJR3U91n1eckcBK0M4Vy9nnlOy46kT6wKQYcvc=;
	b=0qMJVkvK3D1WFBZMlxecOIkkdn898IgKtPhvrqiXoPtnoGFnJoRdrE6Nj42qn4g8DRVY
	 SoxjHqlizLZPvHmmUcESKrK/pFt8uz2tJqZiJGm3YkbyOs8hWGSTayykhLBT6eL8D3lqF
	 HtALzsni50jWAnfiKwiL1QdUCl+DhctScgKjvr0sVmjGUFKtMxdM2b9F1cbyDgp6K3ao1
	 sd7xH5kRQCB+9HvO6az43qa89Bk/6Mp11DErZ/i9gtaj8JqRUor5sciKaJ52KUl8822XK
	 36OIzlQZ1We3/0NhboK3IHim0G+t1gTlLsNRO75lyzS9zpB4tiNwv6S0OJg+yitv0bg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A99771F0089F;
	Mon, 30 Nov 2026 17:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060421;
	bh=fsLY+VJR3U91n1eckcBK0M4Vy9nnlOy46kT6wKQYcvc=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Cp58ZTBtygAUsQJFW5a10l9S74v6AMvGLTTcp7onC37zrnxhyYj4MzT1nWCHcjgfz
	 6g/qonTJdRVKjuShp8xlvlelSvJzhYffX6Ll3lUN1xCihN9kXbfK8DvRX8ICwo21xk
	 C0TGskb40OHzkVQ2CmnCXnMeKOkR1Fm7bkobMVslPbTHjQZBEzkWUZw0T0PfL1j3Uc
	 NzbqNy24D/0uzzYjnU2P5h96pz1ydtSl0KwaVKQimYZqYdhKQqzdiQnVcrK0htNPdm
	 XXaJZPJiOGLUkA8xwAqTsTUA7Bbt2C6CzuD951jIFHLVpCugqM4wxVV/JzMMGOAzBX
	 am82jStriqH9A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 391EB4E969;
	Mon, 30 Nov 2026 17:40:10 +0000 (UTC)
From: Fernando Monticelli via B4 Relay <devnull+Fernando.Monticelli.cern.ch@kernel.org>
Date: Mon, 30 Nov 2026 14:40:09 -0300
Subject: [PATCH] arm64: dts: qcom: x1e80100-medion-sprchrgd-14-s1: Enable
 PWM backlight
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
Message-Id: <20261130-arm64-for-7-5-v1-1-c67eb7f42a47@cern.ch>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqDMBBA4avIrDtgbGrAq0gX+ZnoFBplolKQ3
 L2xXX6L907IJEwZhuYEoYMzL6lC3Rrws00TIYdq6NquV+reopV3rzEuggYf6C35aFzQjgLUZhW
 K/Pn9xuffeXcv8ts1gVK+RthGmXEAAAA=
X-Change-ID: 20261130-arm64-for-7-5-caecf7bd4bed
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, ggo@tuxedocomputers.com, 
 Fernando Monticelli <Fernando.Monticelli@cern.ch>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796060409; l=3446;
 i=Fernando.Monticelli@cern.ch; s=20261130; h=from:subject:message-id;
 bh=u46OMmdEKQXGz9dKgSpo6x9ptlBsjcfZK3TbKnxlxBY=;
 b=P8U6QpinkeNWMnA0ccIfzHE/6oQQRfbnK6TVhiu/pNTywgYd1+Wh0FwcUHxaxeXsTIx6htu5E
 7Y9+B/uR8M7DrSGYlu9XlkKlaOO0uXUScVR9dfiYLVn90bWu8JdBA1/
X-Developer-Key: i=Fernando.Monticelli@cern.ch; a=ed25519;
 pk=I/3Wph1Zz2cDgjBGY03IXvUaL5iq6PZZEatU/bxj7Tw=
X-Endpoint-Received: by B4 Relay for Fernando.Monticelli@cern.ch/20261130
 with auth_id=1699
X-Original-From: Fernando Monticelli <Fernando.Monticelli@cern.ch>
Reply-To: Fernando.Monticelli@cern.ch
Content-Transfer-Encoding: 7bit

From: Fernando Monticelli <Fernando.Monticelli@cern.ch>

The CSOT MNE007ZA3-2 eDP panel used in this laptop only supports
brightness control through its PWM input pin (DPCD 0x702 = 0x81:
BACKLIGHT_BRIGHTNESS_PWM_PIN_CAP set, BRIGHTNESS_AUX_SET_CAP clear), so
the DP AUX backlight that panel-edp registers ends up with
max_brightness = 0 and brightness cannot be changed.

The Windows ACPI panel configuration (\_SB.GPU0._ROM) describes the
backlight as PMIC PWM on PMIC index 1 (pm8550), bank 3, 9 bit, 2 kHz.
The PWM input of the panel is connected to pm8550 gpio9. Routing LPG
channel 4 to that pin through function "func1" does not work on this
board (the panel stays dark at any duty cycle), but routing it through
the DTEST1 line does. The backlight enable is pmc8380_3 gpio4, which
the Windows display power sequence drives high and the firmware already
leaves high.

Describe the pwm-backlight and wire it up to the panel.

Tested on a Medion SPRCHRGD 14 S1 (X1E78100, BIOS 1.04): brightness
keys and the GNOME slider work across the whole range, and the
backlight survives suspend/resume.

Signed-off-by: Fernando Monticelli <Fernando.Monticelli@cern.ch>
---
 .../dts/qcom/x1e80100-medion-sprchrgd-14-s1.dts    | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/x1e80100-medion-sprchrgd-14-s1.dts b/arch/arm64/boot/dts/qcom/x1e80100-medion-sprchrgd-14-s1.dts
index 9b599917c15a..b161c98ba219 100644
--- a/arch/arm64/boot/dts/qcom/x1e80100-medion-sprchrgd-14-s1.dts
+++ b/arch/arm64/boot/dts/qcom/x1e80100-medion-sprchrgd-14-s1.dts
@@ -52,6 +52,20 @@ wcd938x: audio-codec {
 		#sound-dai-cells = <1>;
 	};
 
+	backlight: backlight {
+		compatible = "pwm-backlight";
+		pwms = <&pm8550_pwm 3 500000>;
+
+		brightness-levels = <0 2048 4096 8192 16384 65535>;
+		num-interpolated-steps = <20>;
+		default-brightness-level = <80>;
+
+		enable-gpios = <&pmc8380_3_gpios 4 GPIO_ACTIVE_HIGH>;
+
+		pinctrl-0 = <&edp_bl_en>, <&edp_bl_pwm>;
+		pinctrl-names = "default";
+	};
+
 	chosen {
 		stdout-path = "serial0:115200n8";
 	};
@@ -997,6 +1011,7 @@ &mdss_dp3 {
 	aux-bus {
 		panel {
 			compatible = "edp-panel";
+			backlight = <&backlight>;
 			power-supply = <&vreg_edp_3p3>;
 
 			port {
@@ -1084,6 +1099,11 @@ &pcie6a_port0 {
 };
 
 &pm8550_gpios {
+	edp_bl_pwm: edp-bl-pwm-state {
+		pins = "gpio9";
+		function = "dtest1";
+	};
+
 	rtmr0_default: rtmr0-reset-n-active-state {
 		pins = "gpio10";
 		function = "normal";
@@ -1103,6 +1123,16 @@ usb0_3p3_reg_en: usb0-3p3-reg-en-state {
 	};
 };
 
+&pm8550_pwm {
+	/*
+	 * The panel PWM input is on pm8550 gpio9, which LPG channel 4 only
+	 * reaches through the DTEST1 line (the func1 path does not work).
+	 */
+	qcom,dtest = <0 0>, <0 0>, <0 0>, <1 1>;
+
+	status = "okay";
+};
+
 &pm8550ve_9_gpios {
 	usb0_1p8_reg_en: usb0-1p8-reg-en-state {
 		pins = "gpio8";
@@ -1114,6 +1144,16 @@ usb0_1p8_reg_en: usb0-1p8-reg-en-state {
 	};
 };
 
+&pmc8380_3_gpios {
+	edp_bl_en: edp-bl-en-state {
+		pins = "gpio4";
+		function = "normal";
+		power-source = <1>; /* 1.8V */
+		input-disable;
+		output-enable;
+	};
+};
+
 &pmc8380_5_gpios {
 	usb0_pwr_1p15_reg_en: usb0-pwr-1p15-reg-en-state {
 		pins = "gpio8";

---
base-commit: dde0308a2f8867806a444df1fdd7e685b1c56d5b
change-id: 20261130-arm64-for-7-5-caecf7bd4bed

Best regards,
--  
Fernando Monticelli <Fernando.Monticelli@cern.ch>


