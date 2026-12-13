Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797155382;
	b=WjjDkg/yBipeG61YeEc67SbdqD/TXFqE9Gj1I4tfVQkQZZpqH0h9UI4GPpJ4FfdlGPIa
	 l1gsN6+y6Qy01WajNKNFe5kJwIHbeLxBbHs5PlqAK/qMOerJp0s7cVOpwfphlzgDb2AI4
	 Q9Gfsaw/dt31RDQVw2lcPi2GeqNwEJgIkWqSHFeQRG9LyBF6f8r50fNchBVZn9K7F90Rk
	 7T0K/UdPxx36UuRq3eOE2jZ3xJ11Tm3yaLYEw7zXBrQKDw0pHd2tFU/nO4qXga5KaDbtX
	 ImGaJ1gqGpN3i6rJwZgLm3I3BkcYvtjIDx5rIy8Qws5hTT1CZ4MwAcyCKhgg/cWN89w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797155382;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=aSq5CvfLxkCxTUI/9BsW1ixmo/tTi8kmqWHtxzKYkG0=;
	b=uE40Q3712p1prhZk3K4qO9ArmxmpBtI3j2A+BHPqfrhQd45pCQpicnATCqIxR4JXdqRq
	 5NKUxffwXPEDnYz2iyGgnxPuKe3DAwUkavnGtY6tTNCNSA+q2OKSnkdqJM2AbGbdJaRVh
	 w9fbenUhZbwJAa8LdHOqH/hvFefK6s5mHfue97i5ioz/N4JtwgSqXLGIYqL2l9ILEM1M6
	 Q7FI1M+dtm+RU3lt2UrX8UrN6K4DE7LSZE32yZSqbk7L5CfM6mVM+Bu6DO+QQ4NXqgdPn
	 Tym6XNLm0Uh22OJgtx2KT8Aq60nyld55NRng/azrMxdsjxJ4FFOhojFg4vV+S2F/nNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063B8606A329;
	Sun, 13 Dec 2026 09:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063B8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1797155374tfcc890d6
X-QQ-Originating-IP: z20CE5f2I3PEzEGtnMNPZen9WGVOPg7Yso8o4ewCG8k=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sun, 13 Dec 2026 17:49:32 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 7602375560210913563
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Sun, 13 Dec 2026 17:49:02 +0800
Subject: [PATCH v3 04/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Enable USB 3.0 and HDMI ports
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-dragon-q6a-feat-fixes-v3-4-d8bd3ca545bf@radxa.com>
References: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
In-Reply-To: <20261213-dragon-q6a-feat-fixes-v3-0-d8bd3ca545bf@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Shigeaki Asai <asai.6265@gmail.com>, Kel Modderman <kelvmod@gmail.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3979; i=sophon@radxa.com;
 h=from:subject:message-id; bh=jCvZxPPZwNdbZIASFq7SqruCM2oWYfUechgcFbNbLu4=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlyWQo/nHgOee1ZEjJxLt++hKMZ/zQnqMpZb+W4pCBrY
 MbYJv6po5SFQYyLQVZMkUUhnmEue2XutadipXowc1iZQIYwcHEKwET0PRkZ+j8+aHZz//yTT+H4
 ywPVFfUpjxn2/PFPmnZhW0fPsx25DYwMs/W2BGyeq8qX5hOa+UFVTJClTEX1/cEfH8IF6j2Cjy9
 gAwA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: N5S+tyx3wsjk66KvoXc5VZJyNDu/qL56APiJOnt6pa6+zRdVx5GwBGF2
	6QkJFh/me5Hh/2dHITiq7GZZikYsY245WBzJSKD2REiTdoHdI6duhw7HSdngZQxx7Y9apJq
	0j4vWc6LHQe1JKaw7hw4XBc6KbR+9IcueWvUcMxQmZl2GQIJ0fqnkcgSfrWidUy/38pbDED
	M3+BTPnsoh7CLL7rMT7KL4Etab362e9O4ueAvYTOGHreX6nG300eVHxpqNN4yLXjY98Zkbf
	1Dghl2H0wZ98LFGt9op8dEWVSMen6XB2ts+d9LTnhDnQO6CFQ1DndAkuIn9/XdUOgZpgdde
	5UTrVYO/usCkDikmQj8O+PkB/zS0T/dvpIJ+kc+s1X66o7otjtHFItmpP3+7cpoLceSWCrY
	wXbxtjJjQfnJpugWqRwYP7YaESBsyLKhztp+K4ak2xfmZ4iqn/tOjImqKQ8hypsfTpEz+OC
	MDhathC+cUoeltRkmhpo+cEkg96296cP5TIRWq4P9xYB3+un7iLwD/A36YSd+IPOT2Dl5eJ
	LKBqNGIHNMSajNgo7Isyz/BtnT3NQxv8zVSJIZ6JJa8ErZKV7NMy4XIwAlwA8m/1IGxU/9n
	VJsK/3w7IInyTlrp6AqnutXSwWCGEbwwXxuCihxFXEFoyRh6cHrsFWPOL9GKz4Yxme0iXKg
	pL2C12ne/dIdlh/yBQ/iNmgX9T9egJ0oVB7eQbdoPe2O6AJOV0g2r0CGSZnySFOAQOPualx
	XHkWWX+pWJ67Mcq2jnEgCdE94pbVFzYCCF8oBP77P1RBqxIC8eeVaaYd3Zel32kmoe/MA5I
	wCiNZKv0Tt2taXJBAiPVrzFnNFq4pZzkX/u7QjvxPXJ93uipnx4CXCa1wlz7xJ8z05rCfuU
	WnmIV1J8RJ3AkB577EfDpnQ0YTqEekGMsT7sqP3LtnraqRqxVjZ/9UqsGjj2pz+5g+VPRYY
	gjp2YMneEwdwp5erkCTGYbrk4QuJFYfYegfuyMpYHwY8w1LzocKE6iBqn3GwDVcHS45QTey
	BfPPmhzQxZpc41cm21FElfeoUmjf6UpkHBwJmo+O03tykAzUHcLzbnO0u79JCEv6YjQ2meH
	Q==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

This board doesn't feature a regular Type-C port. The usb_1_qmpphy's
RX1/TX1 pair is statically connected to the USB-A port, while its RX0/TX0
pair is connected to the RA620 DP-to-HDMI bridge.

Add and enable the nodes for the features to work.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 151 +++++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 6372b6a9538e..56de1d1c7f04 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -119,6 +119,72 @@ usb2_3_connector: endpoint {
 		};
 	};
 
+	connector-3 {
+		compatible = "usb-a-connector";
+		vbus-supply = <&vcc_5v_peri>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb3_con_hs_in: endpoint {
+					remote-endpoint = <&usb_1_dwc3_hs>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb3_con_ss_in: endpoint {
+					remote-endpoint = <&usb_1_qmpphy_out_usb>;
+				};
+			};
+		};
+	};
+
+	hdmi-bridge {
+		compatible = "radxa,ra620";
+
+		pinctrl-0 = <&dp_hot_plug_det>;
+		pinctrl-names = "default";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				hdmi_bridge_in: endpoint {
+					remote-endpoint = <&usb_1_qmpphy_out_dp>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				hdmi_bridge_out: endpoint {
+					remote-endpoint = <&hdmi_connector_in>;
+				};
+			};
+		};
+	};
+
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		label = "hdmi";
+		type = "a";
+
+		port {
+			hdmi_connector_in: endpoint {
+				remote-endpoint = <&hdmi_bridge_out>;
+			};
+		};
+	};
+
 	leds {
 		compatible = "gpio-leds";
 
@@ -533,6 +599,19 @@ &lpass_va_macro {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_dp {
+	status = "okay";
+};
+
+&mdss_dp_out {
+	data-lanes = <0 1>;
+	remote-endpoint = <&usb_dp_qmpphy_dp_in>;
+};
+
 &pcie0 {
 	pinctrl-0 = <&pcie0_clkreq_n>, <&pcie0_reset_n>, <&pcie0_wake_n>;
 	pinctrl-names = "default";
@@ -754,6 +833,22 @@ &sound {
 			"AMIC2", "MIC BIAS2",
 			"TX SWR_ADC1", "ADC2_OUTPUT";
 
+	dp0-dai-link {
+		link-name = "DP0 Playback";
+
+		codec {
+			sound-dai = <&mdss_dp>;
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
 	wcd-playback-dai-link {
 		link-name = "WCD Playback";
 
@@ -997,6 +1092,58 @@ &ufs_mem_phy {
 	status = "okay";
 };
 
+&usb_1 {
+	dr_mode = "host";
+
+	status = "okay";
+};
+
+&usb_1_dwc3_hs {
+	remote-endpoint = <&usb3_con_hs_in>;
+};
+
+&usb_1_hsphy {
+	vdda-pll-supply = <&vreg_l10c_0p88>;
+	vdda33-supply = <&vreg_l2b_3p072>;
+	vdda18-supply = <&vreg_l1c_1p8>;
+
+	status = "okay";
+};
+
+&usb_1_qmpphy {
+	vdda-phy-supply = <&vreg_l1b_0p912>;
+	vdda-pll-supply = <&vreg_l6b_1p2>;
+
+	/delete-property/ orientation-switch;
+
+	status = "okay";
+
+	ports {
+		port@0 {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			/delete-node/ endpoint;
+
+			/* RX0/TX0 is statically connected to RA620 bridge */
+			usb_1_qmpphy_out_dp: endpoint@0 {
+				reg = <0>;
+
+				data-lanes = <0 1>;
+				remote-endpoint = <&hdmi_bridge_in>;
+			};
+
+			/* RX1/TX1 is statically connected to USB-A port */
+			usb_1_qmpphy_out_usb: endpoint@1 {
+				reg = <1>;
+
+				data-lanes = <2 3>;
+				remote-endpoint = <&usb3_con_ss_in>;
+			};
+		};
+	};
+};
+
 &usb_2 {
 	dr_mode = "host";
 
@@ -1063,6 +1210,10 @@ &venus {
 };
 
 /* PINCTRL - additions to nodes defined in sc7280.dtsi */
+&dp_hot_plug_det {
+	bias-disable;
+};
+
 &pcie0_clkreq_n {
 	bias-pull-up;
 	drive-strength = <2>;

-- 
2.56.1

