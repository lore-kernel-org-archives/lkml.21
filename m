Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725487;
	b=PEgkjbiCVfkBB9JcsPmZI5knUrYHZyWVN7ryaLQAE1Hh9qHwt59Tdxx8Emv4WqUYs/pz
	 xdL9Gj1sCiMD6xlBuxp9DwrVUQEE4mlpHZDP1v6KBcTIOD7Su6KRqY7LkqeGffh57HaGJ
	 uGH4rQLPkOPdWYNg8/QV5Bf8BtxOH1gLNUVR3KbBcKfa9KqOWO+3uwcJthGmegteGNge5
	 SM9dD1zjyhYrv8/w8jt0koS0JOBXpXmptPwyqeJ/O+1XjiIkaZVBt9pqFbuyE6n00V0F5
	 4tvhxf5kZYlvY9ZZhx7nwgeE/qLuYWkfcFyb22rpPHY7TSPL5JAqn1XBDljgcNZjYjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
	b=O9k5qk7DoCU7GblPtdhfKY/brsW/Iqr8IBP3x5oM0KYPMLQ8g68kaxSJ3MhLquiucBRP
	 nXEdiOnKnuZU2K+kdlhvIHbIDXARpNH+/CVRzooELRIq5mJuKL6V/YVHAmbMGklyhfO63
	 3oWsrGNrENAJW0mv0YmtCM1cSffo22vihnfNeux2/+QTwa1UhUJRRhNQcrdqPKV3w0y8z
	 Wjmy39zPN9zmaz8/EOdpu8ZecFZLYnS6I5S0pclWBjY6BOqC8FcRTeuTfJMBWXDaipGhX
	 3V3lLE7QyHzqjcsGDKI8JYOi+48yAprWrZjXHWaeX5Qde7CPy6GM7csZtsPNjgKloFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jn/sg+6k";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqdd3jzl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33AD2606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33AD2606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jn/sg+6k;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vqdd3jzl
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87ODK81432270
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:24:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=; b=jn/sg+6kT2j3wIdb
	oohpBxm5O0IdFQOr1JD1gf2OZWu6CN4XRWgbjhv0APu4MuExgjX4WfGKK/kuWqaG
	AZwD++K6KEI3Rsp+FvLfsG4nYBBkcULXlsAJFkr7w9Mu7HL9HSAFBrdFRgTqciCx
	I9hqykSMUHNKO1aVt4WpNPlASqaksF4WDpLCdL90bHRB//odM6QikbnS9GvuR0Lu
	8qOoPGIgMtM/0QNeneIpZAHqzyIyvcsJnLCmuaMGh7qEhKHAGnnlg5adC2VUamDR
	7DhaF7fnIK7NLVJXBCtP1NTwCfCm0p83oHaIF0sxs6OpSUEwFb6Zn9eFUWKTnhfa
	GWd4wg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfp8ney-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:24:46 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921e1950a0dso84458336d6.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725485; x=1797330285; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
        b=Vqdd3jzlMOiFhPM9tlBx2Mj9ZnAh6S2gt2DlLSaJFYLt/pnhPcAcfFdEdVSlu/ZEUw
         YXxXArAs9F961U0wzGaqX2WsNNDshgOYBc3h9pv1Qc/9VglDvJ/Xx2SqtOaUrWZUWI3V
         1xQoZRyLsTYwgjkQtdkQSxUfHP0WRcrXrIitF0NAh6WyzA1yszmQ6hUIStTj2W2nrroQ
         I/noOGLd0bFmO1zjJ6mOn4glFGCdjnZ7S5BPyHxD/z4nCNHJMDHP5rds617PRXMLCoRA
         BnpJPto+uHXpzJ0HCAOG5+mE30CX68Mg2A7PPx8uo8VrDPLXJ2FWY42qwCl30PFmeUoo
         NY0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725485; x=1797330285;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7jCiUBglPh4IdKJVczm6939USIvGS/pjUXKb3/ecPIk=;
        b=FQUBNXFO9b1/yoUcyr+UCBrvnl7xVm84DrPUvFDSeTHXA2quzB8dlTlQcyLbtpZKVx
         ZCxgeg9ImNyYNJyDc16chHBvzwQFX/+OQX1Od51/yKW54UWD8yhUSx33eLqHijDa4DUR
         bx2MR1wS57IHvivLJz26vNygutee0EJ6p/iVwoNZuFAfmUEssPCVjJ1HqHY5tEsGrPmL
         4MHI4wqpRRSSDWuUOWuvYRIGDslrSLkvdByd5v5nwtmSyT0iZzbpQa5H1sVJ0HcFsakO
         sDn/39QtsLlV433GuD4d359xsF1YE3niF70v/VCuYe0r3BYBJAeNkynjWMa1HrwxUIsI
         3Gvg==
X-Forwarded-Encrypted: i=1; AL+hErFC2UQnyYpWeNqGAwXnHv1DF2/EJP+EbrwPGqI806gEIOLMWheiWaHayJYlYOR3Nq7njgfycV/iP1K3kk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiefLqX8WWe3u0gEXK5sbAZ4AnLnGtY13TCAWG+j1N4qStj12E
	op8L19L3kojeW96ZWcr63LrgbHpdHz2OByBzyJnr63zz3T4nPf8So5lNkk1gDSAJMgA6UdV2yOc
	KbGYQKyHBreFqhRL9ONvjK93DvUiUHnasE63V/UkJeq0wRXvP3Q7MUwOgGOrLx22hPdE=
X-Gm-Gg: AZFdTZf7wFTYqQiB8Nwl1+Cu5m74AOpdwpjNq7dXOytGpzYczZdoD+jtjn/4LjkLEZq
	QazCuBgU7iDbRYJ6XUFm44f1L/hyai4b5QrjIBy7qa04E8ljhHpcVWXEidSnHVsGS2fFWlCiKYy
	N3Zk6iHsX8+RdwbpvZhR9Sgjo3E6w/uYL9Qcp4c5p+c0wE5yo24uIGes5Lo30M8i7DmNQdIGCu5
	Szc7eFZn78LVNIJVhKKw2EALaRqRMwGUkYTBaztbkHh7YmOAxzy9ee8CfDbS8jC/AwRdW8Q+XuW
	zoiYjzBSvYvwy6c/HttElCxjgEXjIbwsHcv+bOuldZReTSK8EbNyF/1lDrdOFQPp29hJFdg7Nq7
	z9pWCQpDn9O5+tZwwal3Rjf993tN8h2o9IWMs8FCuYeV6Mor1iScEQY/1jdxDy4a69qKRDRuyY4
	7lmJVHCT6id0b7vyRyXQJMpN2tO7+NYhRf//YH5Kp0Sw==
X-Received: by 2002:a05:6214:4402:b0:921:2578:9091 with SMTP id 6a1803df08f44-921e24791f9mr184701876d6.35.1796725485061;
        Tue, 08 Dec 2026 02:24:45 -0800 (PST)
X-Received: by 2002:a05:6214:4402:b0:921:2578:9091 with SMTP id 6a1803df08f44-921e24791f9mr184701726d6.35.1796725484587;
        Tue, 08 Dec 2026 02:24:44 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:44 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:56 +0800
Subject: [PATCH v4 06/10] arm64: dts: qcom: hamoa-iot-evk-camera-imx577:
 Add DT overlay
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
Message-Id: <20261208-hamoa_evk-v4-6-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=3247;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ucWQbAMKRhk9pmMOMc67d+bH7Ayi6rVzIUzy9TPGi7w=;
 b=xdWTfCJ2Hg+4SOQ8yyf0UrX1O6qk1y4W8ZZVb31cnouqEwKs8EkjcveibQD5pW/3V9HGSMLvt
 MnyX0Zxk7EqAisV13O8BjOGlu3xgFBfaKbfFUlJptS5I+uQnqfA3Ck2
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX0nbuuQGpkl0s
 iv0+wWnvSs5PFptDdIsMEDh4g0KK0J4i4Qp59D8y41W+/WQzkln3AYAgaJOLI9Cg+jJQdwjeKHQ
 +3qsRK/A1BglNxsnERj6IKkL3K93vQU=
X-Proofpoint-GUID: YWJlTlsOl4q-z0j-nl3d2gJ_G7uWK1dH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXwpZ1rOAKcmAO
 5vqMtJMlvUWwyZosWPz57ro8rdCJ4lTi2PFl/r3GD0TyYoXtvihI/ZDldzCHkX/wdUGYys3ngti
 H5XiJ8zUR3mfB7zTtYYQuKhjqUeYgj7TxDcuIgqJme7hwVtgOXiMIehbV1OVo1/khWWCNEUEaUY
 1rU55jSjIWhZuT4LDzmAw9hkyGeQLblM9fgTo1L6YDdrFAotI3Cr4usK0OedVouaSGWtHteWHi3
 RA3a+QrBPUb8K8/2NfFrhHN9f7CVo1Pyb+kHIxnL0YeF9WSu0yXF6PdAu6XwgvU3K+2ca5wEoBL
 Ft4UViH8Kc/ZCG3hVFt0IXUbg/MuYIQwMkX6bMhG00tD3rAk1roMNyJ3KUyq/cUIrLCY9L2pDAN
 JgFatgeqPRZs7ndKvbmFRPG2OTjkALU9LZaeIrYsP5eYb9ug3ciZabROSU0PeWlnx2afhubLTrN
 Doxx93rRVf2LuFkHKAA==
X-Proofpoint-ORIG-GUID: YWJlTlsOl4q-z0j-nl3d2gJ_G7uWK1dH
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b17daee cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=mAyPl-DPwURhq-uS1GcA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Enable IMX577 via CCI0 on Hamoa IoT EVK.

The Hamoa IoT EVK board does not include a camera sensor by default.
Add a DT overlay for the optional Arducam 12.3MP IMX577 Mini Camera
Module, connected to CSIPHY1 over a 4-lane MIPI CSI-2 D-PHY link,
clocked from MCLK1 and powered from the CAM1 3.3V supply.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso | 76 ++++++++++++++++++++++
 2 files changed, 79 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 9072da5c38485a70239c41bb9499dc505907361d..d2ca8e9ecd5d834b0d37a6585783e18205b5736e 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -34,6 +34,9 @@ hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk.dtb
 
+hamoa-iot-evk-camera-imx577-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-camera-imx577.dtb
+
 hamoa-iot-evk-edp-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-edp.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-edp.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..25ca2b208e49501533cff00f0d44505cf8e92fa2
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
@@ -0,0 +1,76 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/clock/qcom,x1e80100-camcc.h>
+#include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
+
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy1_in_port {
+	camss_csiphy1_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy1_out_ep>;
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c1 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 110 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk1_default>, <&cam_reset1_default>;
+		pinctrl-names = "default";
+
+		clocks = <&camcc CAM_CC_MCLK1_CLK>;
+		assigned-clocks = <&camcc CAM_CC_MCLK1_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		avdd-supply = <&vreg_cam1_3p3>;
+		dovdd-supply = <&vreg_l4m_1p8>;
+
+		port {
+			imx577_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <600000000>;
+				remote-endpoint = <&csiphy1_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy1 {
+	vdda-0p9-supply = <&vreg_l2c_0p8>;
+	vdda-1p2-supply = <&vreg_l1c_1p2>;
+
+	status = "okay";
+};
+
+&csiphy1_in_port {
+	csiphy1_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&imx577_ep>;
+	};
+};
+
+&csiphy1_out_port {
+	csiphy1_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy1_ep>;
+	};
+};

-- 
2.34.1

