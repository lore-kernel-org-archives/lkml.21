Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.254.200.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918741;
	b=HJTU+xri2bq+/6ypcK4KwIkaqxJ7VrdjfUzdJpl7aEVDKiChyXuh9j+PF7XASr+FbVIl
	 QcIH2vKUUmsh4dAuHvkgkdk9zxn0wqGZjzBNbHCWE4bIUy4XfVFp5FuKsXuE8bzupElyU
	 PU0Qf7QnjQtNlmxUZZOWimvUDyIt6XqFgnCgjPLXzIuaCGbtN1zlX5UkQuMxThBi3PdoM
	 srN52pH/OAd/bCCBMS8m9ZjlxD2WVNb7k8hu0/ZqI2u4WbEwSOUkPiRpUtvzfGVdVBLhl
	 JlbdhSocTCA609tG0kLYxm99ooHXYnxukgmosK7OwIvzGJx1EkwlPjFdKRzz/JtS5ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918741;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=cvkwCW3qkIC3aolinU1k4BfqQt5dc8zZn3r2BoyYXZw=;
	b=V0sD8g0hWJFfBFyFIxR9QoIm+ov64ahjuyp5xKZujuc1EXE87qb6y1lO+cgwxW2NCj0I
	 OHf3gaBb2Bl2+/g2hr96bgVeeUtvUVSMQgo2pMF73MQSGjfVhLSPMqY/aE5YEwBXS6cyB
	 97UEm8spQiWhMbCa05ackXXie6u/Qw2XJuzJbG0/Lqw89L1m9Vt31HM7VqnFzEGOuLdoa
	 TLArzRHvZeWYkyPlR5r2rVtjvJGwGNDmM8a95tsm6ybFUNr1X6RNJL1LaP7uKEqgD8+BY
	 g+8GhES7RU0sdGCMMXhcXA/oOkOEHIFat3x4vADgNJb0y1tW7ObGyw7osuQo4YW1Z8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.254.200.128
Received: from smtpbgsg2.qq.com (smtpbgsg2.qq.com [54.254.200.128])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C46606A684
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C46606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918726t560ea88e
X-QQ-Originating-IP: w9a8RB4sM0CfptYKSzzQZd7f+UIK3nLFQ5K8tv4gXA0=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:25 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 4038609543475359346
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:10 +0800
Subject: [PATCH v2 04/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-4-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3979; i=sophon@radxa.com;
 h=from:subject:message-id; bh=5moZKYro1Xj/ftEAf4TvWjj5LpmEvDIjo82Wx22b0uc=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3dKv7I1dtlpvcXCh+Vy0bYb/z577Qn6zRYrfv53o
 VcJl0VhRykLgxgXg6yYIotCPMNc9srca0/FSvVg5rAygQxh4OIUgIls2cTI0JmevPXbmU+Ouu5u
 izJPZPx75X788nIFvZ1fhHba5f9fdZrhn+IWQ+N8T7/f0zjUmD/eqRJSU9P6oP9X5VXRg4Zptez
 rWQA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NCjYbQ0FTrEVMPhPlpXwPYq3ptoAWIln8r/SRAzquB/xSUpoVFRUS5yd
	mJgE5TMknYi0X+XGhfBp0kD88FPKfmb8UDMwBGCagWfOnp3J27BfkhaZIdIQzw3xqNGta16
	gd5ki2dnELpX4rnObz46+MDA3Um+F5GM8P2J4k/w/X8IEvbsJOJwnmhrhq0znYXOvqPRaQH
	qRf0AkUlB6q5cbgJjbYijbg6VOtqxNyVMfAh6VKvxDTiM12bahRcaiiqO67XtuDtqJ97ry9
	kshZi2ZCqnAWHYriJlUz6F0dawAmXaYm7441KdzFQjoQw6PrHhVY8HYqvEHXe3v3hGSfpXV
	TJhS/jwP4/AwpdfqJ/CqnMlu1KNdg3hKyThA2CWqvjnofwnKMQhnXiJZVOHwRL3H9WmuXJB
	KeSlPs5uS5ZSCouBIU2BLd5by+ITQCLEY3lowzyMJJej/zI431UVXiIkRJkihyKZyYZ2ObP
	+YmfRo2j7Hh9Vgx09vjX04+1RKgKnVp/CudjvRmUZdu8/Fx1kjerU7Ilo4gIT4R1PBdDwkQ
	fv1D2/wLyQPgWF8NmQFgtj0fIpCTcoIlLeAqYn5vIFu/MSNapafCRyerv2ohF1J92sSwFsp
	oAYyBrnoF6iqiwSAVu/MabkPS0ZlAm59bwpY0aZacFT/JJXwQY3iQTSRp2j7yK2YVqKaP6/
	E3R8+a40kkV2shcRJjh98VD1vG5YWNuwJTOZkjFzKeAeYG6ZhGBTOH2EoYVc4pm/3MMn+U3
	6NeIXrXzVZk9yK0u0j1wPMYsIQhbW8wUDP313/9skAtxfBckI9AWQiIRRfpePN01WBTLPVk
	05V+NE0RiwcMSDuqi3BH8R6EV6MQHGr29avLaZYyzsmSXHyPc4PYP6Bbsb43UFWB4wl4GSW
	Jq9E3dgnx803nv63wOlPSDRGb8Mg/ZCYvlm7BVBeBuY8iSIWCRStdi8qY13Jk+xlFtJw16k
	kBbFq1k5+VtPWOz0QipypXVEki7plc25GiqKZgBsC+wZsnS/nDG5rsbgZiIE62cAXgWLDV7
	gOKknZ4uJilEPOzX0SUzeW4lI5vv8WfgQIAWikLL0wiA9gxVWn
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
index 6372b6a9538e..cd5759d07ec5 100644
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
+	vdda-phy-supply = <&vreg_l6b_1p2>;
+	vdda-pll-supply = <&vreg_l1b_0p912>;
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

