Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798119855;
	b=3FKoxcPG9jqlTzVQxx2FKr7etpx6Zzx+rSux1/ZZef+XfaN7vFnN6g8p229c9Uq7Kd3u
	 5eeZ/bghfCu9aE6BTai+EBSR0AnCs/QYrVk4A1JI7b0O+dV5u3KV725cjwEI6vUaDvr1K
	 hbyTSiFf5nurPnn27t+i9VrtwtDiL+Lv6Z+BSLprBRWlY9wTOGuMvxjbZuesNfXg3APhy
	 q9w3gzwoNsQxeiut0H1rU8yv0d8a5jxrm0ai07R6bJkGnBL1uLLz8BUZetoI9LSt1VYxK
	 zePqO8DgU2Gl582xiJYcG+kiNPyNqV3I25Y8IUqzuNmEyTyl9rep73WwKuuoDiS718A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798119855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=/WGHiDRqD01hgjDnSm8NSifhv6MqUlmCzF0tH5k3x2Q=;
	b=eW5UJHPt8m9wBVVjeY6lAXOFT7LUzuQRPPvtVF9DmYOlILdJSV6EfJefWrjHvTshEf9i
	 YHk91UomPsrZbANwepGyeaE7uHvKvyMt591O2FU6i80v225wmbUjzNTnq4hxTb8CPEPOH
	 8snaRVstT3MrO8Dn8mCUfOn7x2MzmWVztyUVczzV6fkOoFSHJqP5bAvdLJPRmS9PjTJ3y
	 IiC5Lx+xuTtAWw36V3clOVotDTGNU61HRyMfNIntbcI3KqnUGRvAEKerysyvolXxwvwef
	 bsIyp3Cb6RzRaQOUqwP6zjYPXQEBO+53mKyGwHoiCYsr+iKBjGEu7VR8mF/cZav2QWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=NJ+HBuKe;
	arc=none smtp.remote-ip=212.77.101.10
Received: from mx3.wp.pl (mx3.wp.pl [212.77.101.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0661606A327
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 13:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0661606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=NJ+HBuKe
Received: (wp-smtpd smtp.wp.pl 19647 invoked from network); 24 Dec 2026 14:44:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1798119845; bh=/WGHiDRqD01hgjDnSm8NSifhv6MqUlmCzF0tH5k3x2Q=;
          h=From:To:Cc:Subject;
          b=NJ+HBuKeLs6ts4FfU3CjkBP73prz/7RqkoAVGPCqoE+K/GCD97UboqzdXbUl7OQ49
           szGxA+CLvL3ydNbMlHc30eNxRGVxlJ3r3v4N4/4yeVukXKuOgQEcE61y0Atf52Spo1
           UHz52pQMqKvcSIFFHVnf9orBCzWSb/D1EOTu/JTZanie6FMv30ZMlNYmA/70PysvMG
           D25PWkhyh14pf2l4uobNiX2D5sTL7Qq6IE8MxYeFyIDh3cVRz9vFBpGhCNHV0Ngxzh
           i0aV1DcP4f+KEvo3LDqWbuCq2DokFyK/aeQA7BXuSfczD33qo1cY1XmT6BgBf4WE2j
           Lr5NeYVaQ1Ojw==
Received: from D5441 (pub-142.188.multiplay.pl [178.219.142.188])
          (envelope-sender <adamszyma@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP; 24 Dec 2026 14:44:05 +0100
From: Adam Szyma <adamszyma@wp.pl>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: konrad.dybcio@oss.qualcomm.com,
	val@packett.cool,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] arm64: dts: qcom: Add support for Dell Inspiron 14 Plus 5441
Date: Thu, 24 Dec 2026 14:43:54 +0100
Message-ID: <20261224134354.37472-3-adamszyma@wp.pl>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224134354.37472-1-adamszyma@wp.pl>
References: <20261224134354.37472-1-adamszyma@wp.pl>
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
X-WP-MailID: 8ed9c1613b989df416168c414d922998
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000D [wYMk]                               

The Dell Inspiron 14 Plus 5441 is the X1P64100 variant of the Inspiron
14 Plus 7441 and shares the "Thena" platform with it.

Unlike the 7441 it has only two speakers, both on the first SoundWire
bus, and no touchscreen. The panel backlight is driven by the PMK8550
PWM, as on the 7441. Audio over
DisplayPort is wired up for both USB Type-C ports.

Assisted-by: Claude:claude-sonnet-5-6
Signed-off-by: Adam Szyma <adamszyma@wp.pl>
---
 arch/arm64/boot/dts/qcom/Makefile             |   2 +
 .../x1p64100-dell-inspiron-14-plus-5441.dts   | 138 ++++++++++++++++++
 2 files changed, 140 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 616596156..fd93cda96 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -595,6 +595,8 @@ x1p42100-lenovo-ideapad-slim5x-oled-el2-dtbs := x1p42100-lenovo-ideapad-slim5x-o
 dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-lenovo-ideapad-slim5x-oled.dtb x1p42100-lenovo-ideapad-slim5x-oled-el2.dtb
 x1p42100-lenovo-thinkbook-16-el2-dtbs	:= x1p42100-lenovo-thinkbook-16.dtb x1-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= x1p42100-lenovo-thinkbook-16.dtb x1p42100-lenovo-thinkbook-16-el2.dtb
+x1p64100-dell-inspiron-14-plus-5441-el2-dtbs	:= x1p64100-dell-inspiron-14-plus-5441.dtb x1-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= x1p64100-dell-inspiron-14-plus-5441.dtb x1p64100-dell-inspiron-14-plus-5441-el2.dtb
 x1p64100-microsoft-denali-el2-dtbs	:= x1p64100-microsoft-denali.dtb x1-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= x1p64100-microsoft-denali.dtb x1p64100-microsoft-denali-el2.dtb
 x1p42100-microsoft-sp12in-el2-dtbs	:= x1p42100-microsoft-sp12in.dtb x1-el2.dtbo
diff --git a/arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441.dts b/arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441.dts
new file mode 100644
index 000000000..5c37618ef
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/x1p64100-dell-inspiron-14-plus-5441.dts
@@ -0,0 +1,138 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) 2026 Adam Szyma <adamszyma@wp.pl>
+ */
+
+/dts-v1/;
+
+#include "hamoa.dtsi"
+#include "x1-dell-thena.dtsi"
+
+/* Only two speakers, both on the first SoundWire bus */
+/delete-node/ &right_woofer;
+/delete-node/ &right_tweeter;
+
+left_spkr: &left_woofer {
+	sound-name-prefix = "SpkrLeft";
+};
+
+right_spkr: &left_tweeter {
+	sound-name-prefix = "SpkrRight";
+};
+
+/ {
+	model = "Dell Inspiron 14 Plus 5441";
+	compatible = "dell,inspiron-14-plus-5441",
+		     "qcom,x1p64100", "qcom,x1e80100";
+
+	backlight: backlight {
+		compatible = "pwm-backlight";
+		pwms = <&pmk8550_pwm 0 5000000>;
+
+		brightness-levels = <0 2048 4096 8192 16384 65535>;
+		num-interpolated-steps = <20>;
+		default-brightness-level = <80>;
+
+		pinctrl-0 = <&edp_bl_pwm>;
+		pinctrl-names = "default";
+	};
+};
+
+&sound {
+	model = "X1E80100-Dell-Inspiron-14p-5441";
+	audio-routing = "SpkrLeft IN", "WSA WSA_SPK1 OUT",
+			"SpkrRight IN", "WSA WSA_SPK2 OUT",
+			"IN1_HPHL", "HPHL_OUT",
+			"IN2_HPHR", "HPHR_OUT",
+			"AMIC2", "MIC BIAS2",
+			"VA DMIC0", "MIC BIAS1",
+			"VA DMIC1", "MIC BIAS1",
+			"VA DMIC0", "VA MIC BIAS1",
+			"VA DMIC1", "VA MIC BIAS1",
+			"TX SWR_INPUT1", "ADC2_OUTPUT";
+
+	wsa-dai-link {
+		codec {
+			sound-dai = <&left_spkr>, <&right_spkr>,
+				    <&swr0 0>, <&lpass_wsamacro 0>;
+		};
+	};
+
+	displayport-0-dai-link {
+		link-name = "DisplayPort0 Playback";
+
+		codec {
+			sound-dai = <&mdss_dp0>;
+		};
+
+		cpu {
+			sound-dai = <&q6apmbedai DISPLAY_PORT_RX_0>;
+		};
+
+		platform {
+			sound-dai = <&q6apm>;
+		};
+	};
+
+	displayport-1-dai-link {
+		link-name = "DisplayPort1 Playback";
+
+		codec {
+			sound-dai = <&mdss_dp1>;
+		};
+
+		cpu {
+			sound-dai = <&q6apmbedai DISPLAY_PORT_RX_1>;
+		};
+
+		platform {
+			sound-dai = <&q6apm>;
+		};
+	};
+};
+
+&gpu {
+	status = "okay";
+};
+
+&gpu_zap_shader {
+	firmware-name = "qcom/x1e80100/dell/inspiron-14-plus-5441/qcdxkmsuc8380.mbn";
+};
+
+&iris {
+	firmware-name = "qcom/x1e80100/dell/inspiron-14-plus-5441/qcvss8380.mbn";
+	status = "okay";
+};
+
+&panel {
+	backlight = <&backlight>;
+};
+
+&pmk8550_gpios {
+	edp_bl_pwm: edp-bl-pwm-state {
+		pins = "gpio5";
+		function = "func3";
+	};
+};
+
+&pmk8550_pwm {
+	status = "okay";
+};
+
+&remoteproc_adsp {
+	firmware-name = "qcom/x1e80100/dell/inspiron-14-plus-5441/qcadsp8380.mbn",
+			"qcom/x1e80100/dell/inspiron-14-plus-5441/adsp_dtbs.elf";
+
+	status = "okay";
+};
+
+&remoteproc_cdsp {
+	firmware-name = "qcom/x1e80100/dell/inspiron-14-plus-5441/qccdsp8380.mbn",
+			"qcom/x1e80100/dell/inspiron-14-plus-5441/cdsp_dtbs.elf";
+
+	status = "okay";
+};
+
+&swr3 {
+	status = "disabled";
+};
-- 
2.53.0

