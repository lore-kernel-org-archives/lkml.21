Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798888964;
	b=qqIQotmbxqeFKtFtayexuLtzX8LqC8yRG/w2FDSMckNm+9DSYeYJSj27rarctuILKy2z
	 /+lV9LETUvqhzxKQuPLcmmquS6Pcr5cHq1QBYKvaFTbOSAwvRTU8SPQZFSnVqSRTPpJ9y
	 9qyRZeoExIaTYo8S/Xpj/lHygdp8IT2FEG3DdcPi03rxKccV3xnzoUQpGj92jzQtclVVU
	 NLOP3BRbxOZiEsfLVBZb8OTxGsQXHn2kHAytfVD66wMLFmg4dNesFfp6Poyznrg0EYWqt
	 LmogDIDdH8rwBaZu5zRnpLgNTubG5iz2+jvxFD1G8y9f38w2aLFxojXLUUCcxI7sxXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798888964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
	b=ZcaybzOCTaoXjz0pEoY9vm/yw146PZplfFtp/Z9XQn4kd4HGPll6p0hauKCl+tAzIM+j
	 ZX86HwbsPeA9O81Ke/IDlyGRjdFm7aCyz8OBmqgx88SkC56RUoNgXu1GIXVB2WEbD6Mfp
	 PQAB0K8dKvM3MSvYIssYtuCTK1Kj4u87MEGo0z0sZ9LJAcFXh6EdFvBz4VU6I37eaY33F
	 DkJmoYJsEDFdwUEYMP+1pFMirDYdkqhZ5sgYkSxSOgyqwpGrCZH0GFjIjDxzq5t052EPE
	 VgwETOMODHQKf1Qeetq7WdC69hRGCcCOK8KqrzRC9xCL+MHGhbUbu/K+hDqy31QWa5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvcdgZ4y;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FEC6606A68B
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FEC6606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xvcdgZ4y
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so62765425e9.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798888961; x=1799493761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
        b=xvcdgZ4yeaKEWhPV3IUiQsioNLQxSshXHNo+UETz+VK/5gHMnUYR6r0R91lcEPIRbU
         zxoNFRyLclKMjJ3i5PvEgKibDyrb9/1r4inlWkgYWoG+zJi52K4FiPFvuz8rd5DDDCux
         B7jEFHubMoCHJoW7ElNQTsqvP3QROVqiyJAdAwCKXwXiVXVXdFnWmdrHNTfHVX6NR91Z
         6FGzVhLEasSayDrowtpQ+pEH4xZYqIjPYI0d2e+WaxtUTF9O5RC/3/IDeq9qmoDTFP/d
         X39p1YOC7LEArpGE0quqdIZevwRyLX9UDfB9Bi5S1VQCSliuzPxZg2zGcdfrI1XgqAM3
         mkWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798888961; x=1799493761;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+J8uTjvZx1pPV/zCHaFyp98EtHXmMFJWwGcqPUNW6U=;
        b=aZxWCLb2mT0XiBmURFo5RIb8LTcyIlxzCZd8kH/AmNOnT1EQDxW04WBMGAc20BqMW7
         sIyLNVBZNCu+BeVuU8xDPTpe609+mfIc+8u8n/saUat3QlWjg2Kgts0dfPjSr35vUDwo
         ELoW4zQDIMqXdS2VHk5ekPWZXOfQBWUwCPQ1BbmidaftVlMlFnZbqq8Ytyh84H+v3le+
         wLrky9tqrScQkwL7LQ4XYBMC2Il0S0c6let2DXyaUZvcOemgYXVJo4jir9rFqTrLUb3+
         E3HNvCOC6EhxTjEGjRvPYU2nu9tUw9du+bxFmHHVBvXHMt/uMFG78dE8IAwCGAS1x8nv
         6tRw==
X-Forwarded-Encrypted: i=1; AL+hErEpH9dFY7l/u1d6VB2M1uGsiBzlKuXCVBryp3YIu8VzY67dK5B0ZkZXcNswB9QDa4OO7sRTMyCs/4BN6W8=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7LAmQ4HfMIMD/UXehbudyV/5snb46G4RPCwDICnEN1MZDWHE0
	fuIDBfxKxZVB8lhWAguP2RIPjUIl4hMahQ6364fte392dBVv+Z7k4my/
X-Gm-Gg: AZFdTZdMMEdprRSruAb3CBPbcSu9Hyd3TT6aAlqrRYKT6OI6GdShKKprW31FgSjih6G
	IcULM3AkdrWcC3CxoWJ07vgUj6pve1zhFudXWJ8ZCksEUT1NFULa6LASSW+S5gXdzPtE7/4h8bg
	jImy+dJ6eRHK1YRHtLgfmKdmUCugMCbddz4KjGmFfqcB4I9BTXWbHKwhLR9PsAAggljFVMt8uHw
	3qHomycTDTvISFQbrDfUB+/SuKaTE84WmS1gYi1wJMMFqHE92ObwusERcewPj0CoLJVVbCFYLNj
	LNuvrnliLo0tUyhweT3Kjpkmph6Nbz/vFDYDQG7TRkK1fop3nAFNdpkaLhX7Siwo8ZrFDWQx6lZ
	khqr8szbarl4Nwth3w8MtefpIykYut5QPPQUEfsZ1Y17rDdql/r0fR2mp3xtAuCYK4tduDpt+F7
	1C23vbts9IGg9yLVL2qsXz583ayTVRN5/XdLhkRi9fuDPOW2lKaphBinvh2rUvLN8hzfAJZYICy
	YlLomEIsCkRzL2eCV3G/XUgn77ZazcvwJWXwBJZI0ZYKpTRZhn0qK3RUmMWTG8+3eviFftOur6f
	pvpMsfbpfEb98hE0vdl+C+94y4mJOa/pIOp+9CjwWabu
X-Received: by 2002:a05:600c:8709:b0:4bd:bba8:3ca1 with SMTP id 5b1f17b1804b1-4bdcf88fc41mr532946785e9.3.1798888961503;
        Sat, 02 Jan 2027 03:22:41 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm1350394675e9.2.2027.01.02.03.22.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:22:41 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] arm64: dts: qcom: sm8250-xiaomi-pipa: enable display
Date: Sat,  2 Jan 2027 11:22:21 +0000
Message-ID: <20270102112221.5509-4-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270102112221.5509-1-illania22@gmail.com>
References: <20270102112221.5509-1-illania22@gmail.com>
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

Enable the display subsystem for the Xiaomi Pad 6 and describe the panel
supplies, dual-DSI controllers, panel endpoint graph and pinctrl. DSI1 is
the bonded slave and uses the DSI0 PHY PLL clocks through
assigned-clock-parents.

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 122 ++++++++++++++++++
 1 file changed, 122 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
index f11e4e244..0a94a3b00 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-xiaomi-pipa.dts
@@ -79,6 +79,26 @@ bl_vddneg_5p5: bl-vddneg-regulator {
 		regulator-boot-on;
 	};
 
+	display_panel_dvdd_buck: display-panel-dvdd-buck {
+		compatible = "regulator-fixed";
+		regulator-name = "display_panel_dvdd_buck";
+		regulator-min-microvolt = <1300000>;
+		regulator-max-microvolt = <1300000>;
+		gpio = <&tlmm 36 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+	};
+
+	display_panel_dvdd_ldo: display-panel-dvdd-ldo {
+		compatible = "regulator-fixed";
+		regulator-name = "display_panel_dvdd_ldo";
+		regulator-min-microvolt = <1300000>;
+		regulator-max-microvolt = <1300000>;
+		gpio = <&tlmm 13 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+	};
+
 	gpio_keys: gpio-keys {
 		compatible = "gpio-keys";
 
@@ -447,6 +467,83 @@ backlight: backlight@11 {
 	};
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_dsi0 {
+	vdda-supply = <&vreg_l9a_1p2>;
+	qcom,dual-dsi-mode;
+	qcom,sync-dual-dsi;
+	qcom,master-dsi;
+	status = "okay";
+
+	panel: panel@0 {
+		compatible = "xiaomi,pipa-nt36532", "novatek,nt36532";
+		reg = <0>;
+
+		vddio-supply = <&vreg_l14a_1p88>;
+		dvddbuck-supply = <&display_panel_dvdd_buck>;
+		dvddldo-supply = <&display_panel_dvdd_ldo>;
+		reset-gpios = <&tlmm 75 GPIO_ACTIVE_HIGH>;
+		backlight = <&backlight>;
+		pinctrl-0 = <&sde_dsi_active &sde_te_active_sleep>;
+		pinctrl-1 = <&sde_dsi_sleep &sde_te_active_sleep>;
+		pinctrl-names = "default", "sleep";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				panel_in_0: endpoint {
+					remote-endpoint = <&mdss_dsi0_out>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				panel_in_1: endpoint {
+					remote-endpoint = <&mdss_dsi1_out>;
+				};
+			};
+		};
+	};
+};
+
+&mdss_dsi0_out {
+	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in_0>;
+};
+
+&mdss_dsi0_phy {
+	vdds-supply = <&vreg_l5a_0p88>;
+	status = "okay";
+};
+
+&mdss_dsi1 {
+	vdda-supply = <&vreg_l9a_1p2>;
+	/* DSI1 is slave, so use DSI0 clocks */
+	assigned-clock-parents = <&mdss_dsi0_phy DSI_BYTE_PLL_CLK>,
+				 <&mdss_dsi0_phy DSI_PIXEL_PLL_CLK>;
+	qcom,dual-dsi-mode;
+	qcom,sync-dual-dsi;
+	status = "okay";
+};
+
+&mdss_dsi1_out {
+	data-lanes = <0 1 2 3>;
+	remote-endpoint = <&panel_in_1>;
+};
+
+&mdss_dsi1_phy {
+	vdds-supply = <&vreg_l5a_0p88>;
+	status = "okay";
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -498,6 +595,31 @@ &slpi {
 	status = "okay";
 };
 
+&tlmm {
+	sde_dsi_active: sde-dsi-active-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-high;
+	};
+
+	sde_dsi_sleep: sde-dsi-sleep-state {
+		pins = "gpio75";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-pull-down;
+		output-high;
+	};
+
+	sde_te_active_sleep: sde-te-active-state {
+		pins = "gpio66";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+};
+
 &usb_1 {
 	status = "okay";
 };
-- 
2.98.0

