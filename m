Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336583;
	b=Y2BB5nqcFV5XWwClc1xRHm0bU+WJOZJC+m8KNUw1civ4Rgw55V9nOBb8fGTJvt5rszYH
	 EeNwPSh8Pyw/11E31Z+SumDCdNH4BmeZluob95GxvYLpdp3py8SLJU9Vu/BYxWq+89doy
	 8gNM60WNt5B5LQy3FTiJ6mwVbCvxq9rrE5QID+HcMvR86v+6EPtTKhMSaIBmFCiMl4r0x
	 vLkG2PsD+UjE+lREusBS0HHFQvoPLRT2vI7bJxtY150F/AfwvstAVhMPBNCWfU80XB5UF
	 yVpdIl9p03S/9f2/kxuFBRTj4DmNHI54iqIBIl8jZrveO99zS7Eo9A2ljDBJfIxUq8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336583;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sPKkShbaNchFevJ/Ziu9jLF9748Vxi3mMcplknH9TdI=;
	b=AVbx9UfPL4sj4cz0guuO6BomK5FNuAy6yNFXs5gH5vb6soE3qcLRUhEUvbw8viihJN5V
	 tdndXQGdW4dZUoHnke9QPxIB5vLVPgbPtdm/9Z/HrZixYd43++FFW8lzZHuYgdBT/I2mC
	 wXdqtZlHsCGm3pErC5z/tGuB96XGtAjoCPpe40BeuCOxNcIc94WtJDsY/FS/02xoIbmSW
	 Xfc7GVqu/1+4FqLGcUATKTDsBndjwvKEmrUDlX4fnaq0SOslUhWJ7ikbAYqkK5uPr5wNE
	 YzyHzlxYR0gAid6b96Yb4X4W23KGNKnce02BvrlZn7HB1R35qCwy47BliNqGOwek5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="k/ricD4D";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UVIZE/gV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9212A606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9212A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k/ricD4D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVIZE/gV
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFBLHGe1748469
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sPKkShbaNchFevJ/Ziu9jLF9748Vxi3mMcplknH9TdI=; b=k/ricD4DgSwvxgna
	BAb9g+cwudchcYu3mtBV5boTDSlSt99D0LR6Wv87QmdK4QAzQG7wuyugr5JIm781
	4f5DvipP4OuTC2+1MqytHmz2O/H0AnHwuShsEQqqwllsVV1AsaS2U8KvuZryrL2o
	ZCH93tNQJWDP28dGc4eazY2rNX9HxYD3yCbH4I6ujOdCMK6xMathQ6twaKVZff25
	MTWuS+ce7uO3+IyibIRDMCJRxjWLulBfXldDUITpu3YkExrmnNQ7k9HSc93xq4L2
	uXODjnsEdi5Qx+nVtKdgb3fUfx6COkmL12wsDdQRo2nHG/OBzsxO3n6nyvW7zlhz
	yvh/5Q==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma1fgm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b85db0745eso715769a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:09:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336581; x=1797941381; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sPKkShbaNchFevJ/Ziu9jLF9748Vxi3mMcplknH9TdI=;
        b=UVIZE/gVKteR1Pdv2schQ5m3QtP5Es0b6QJUIq7/pcVEe24rzPtZ1cnjDhpig3KOHd
         xBQcX4fs+8vJkJG7gBE9TCr9l2WwQg6KAgqO380un6hLa6/gn/CeEaeLxVOW1WzNPfZo
         qTYD2VcfLFvL4UIUJTXtYOHB80/mthbNPqb++CdaE36bIMswq8e/rwtsU06e36UUJxnF
         a8r3mkKFOkjLg0c5C28CvzfvPIzpGSZrgzHzSi5YrQK8hDUUbseW4i5fr3/ViZfk1vbv
         YiFmwE9OPf63tfIe6fcxTSoR9HIxBC6430XGgcEWfgt2i5IdRD7PFcI9tNWU295uPxqA
         IqiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336581; x=1797941381;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sPKkShbaNchFevJ/Ziu9jLF9748Vxi3mMcplknH9TdI=;
        b=weYt4Afs0MJ8/YfDCbkhPk6jtRiX4Y/6Pnye/zJFWwQiW1bjYymLpeR3DxknC1+Cv5
         nNKVhHFYFRVW8zSbyuWad3k9kvnSy7HklmtFUNUYFS04vZffcDNrJqZAvIuGY70pNH31
         psneqkJ/KoU1Gq5QRL3d6GfMiZ5+cjVt6ff3f8TpGK/KN5NO4AHNlUI75b6PMLll0TN3
         N1tQECz9G7YZcyI4zNzrXMh0JRLYlAr+XSUZz0LigytaLfyx4vkkUdR9mWWoPtlAfzYQ
         1T7k7W0ZJSMvqJfq5V900kJpS8gr8HO3BTmSX2YyAAj/9vtggc/+cBGlVSBiZOlXLQ30
         AWjw==
X-Forwarded-Encrypted: i=1; AL+hErEL7x9PeseT5KtrCYm1ZFhHOtKDAmh8F2cL3cAi6pBzTzFjZv598f0NrZUf3+TFD4Og7eymqrt87viZJfo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXNYKde58Io4X6D89KN7DCAyqyJujDahIgRHqVJ65vjnn/9VRk
	T0cS3zmYHlOFWxy+bxE8UMEi9DVztlT781PnXIH5pjLwKMXEA7k9tgW/q9pIqVoVMbouMcuyeln
	SiaFZVNSgC/SJ9ZWQ6vbb61KMnjEpV1rNpwLGUeNj+nZc/4slbmTWYiOp5XorgAVa1Vo=
X-Gm-Gg: AZFdTZeJTGe/KCKfbMSnyvp4QdQQJUOiDjTRn7aOuOIJsn2b2sF1MbhN2l3l5REcajL
	c3H2aFg7AVvE+Gu1Hj8vLqB+gmw27FUa6Jip1PApDBGnkBZhmivhYej3xU+EQqfQoavMC96N6AJ
	B0sn73XSXldm6g9vNSFmttmhFqoU/irQfefWiNWTs33JwOlhW26Tz5brZdQzXgpW4uZtaf1Mygn
	piRV4w7F/Q1hFEKS7iwvPzvgsfgt1HMK7TpRlmf4i+WDYdyxzDQSfFnelojQaGTzQazNiPHpo+r
	WXb6GS5e1GbBLGlsi/GQhFUVySuzkhC4wGPflKDij+ljEgKmmTWFHzGmoX4B9GUqen52a9wvosF
	RKvtWtE/6wNJQDa16xwkj6pD5BMtq2j72ZG23H8QF/0YabMFluZ239ycfY6inXoTvPAtRRONIcv
	JN6OU=
X-Received: by 2002:a17:90b:2f8b:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b931c9cad5mr1134706a91.8.1797336580209;
        Tue, 15 Dec 2026 04:09:40 -0800 (PST)
X-Received: by 2002:a17:90b:2f8b:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b931c9cad5mr1134687a91.8.1797336579688;
        Tue, 15 Dec 2026 04:09:39 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:39 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:55 +0530
Subject: [PATCH 8/9] arm64: dts: qcom: maili-mtp: Enable S5KJN5 camera for
 Maili MTP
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-8-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336537; l=2822;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=D690/IlyWvRCbSn69VR1Sog7qAWAMSaK11/wdyzts7Y=;
 b=GniAUmDATTf9ncQrZiplL1dQ9FwIC51KxrOP043pVHfs1tlXnae9ZRSu1rOEqF9bvexNNv1Ip
 y5iqhhLCTMNC3Pe4b5ZrqjwSwh4nz3iuBVIsGhHbaSTI9WPbF1lRKCE
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX7zozfhu21+0a
 L/kLkCyYAZ2i0bM0U9eew7JWQF6qRot42LlCdTdGd6INEJ9laSh8IdM/7smNb8pTFZ2xHcDXZWd
 J3IQ67JB4+hDInpPLXC6kePnTB7UxRk=
X-Proofpoint-GUID: PzNBOgY6bJPcR96kHcXD92J8NytsOA0S
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b212e05 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=2OLIcDlHICjy9cVqpt0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfXxETpdR+SKbcx
 d6b7kJjDMO1CaJM8E2V3O0Hns4TWFM91xc9zitwjsQkTExyX3VO6br1UCvxHM2cVZVc+WUO/NHe
 FCpxeXqt25TgVBBT2d453KzBD4UJtQkg6BqJMl8Rboc4qvChWnlynqQh8VyoL/lNKyk5cv+OV2T
 stspSsEHGzNk/WdcBp2EW9olDwcSbzeFR5rmIP41Lpu/c58iYO7lcLYfiJ4uuUa+HF2m7PVykMU
 FCiUJJNxUQ04ecYKHOroZ0UwWY4KBcET13o9yFMmkLvypW/OU0q6zL8hiU1OqLI5bmhFIbN9+4W
 DNUcscJY0qzFVZiuFeO/MPvlT2WT7bVmnTpfPVy7xd421qufWuabZe7Y/zzhh5QAhnoxc9YWn7G
 y6q0yPBK7e4hJhVBobc7cTppI0qAV+a/DGghDmvezyooFmZLnHELiJFInhc1HqJF/OgAybWtvnR
 OhXC/dgfc8EBJ+L0OfQ==
X-Proofpoint-ORIG-GUID: PzNBOgY6bJPcR96kHcXD92J8NytsOA0S
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

Qualcomm Maili MTP carries a Samsung S5KJN5 rear camera sensor on
QUP I2C9, connected to CSIPHY2 via 4-lane CSI-2 D-PHY.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/maili-mtp.dts | 74 ++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
index a5d6f4107290bce1cf02b81ba85d31f186de48af..428e801322e397b9d25ac283cf1c1e7a2a53c05b 100644
--- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
@@ -8,6 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/input/linux-event-codes.h>
 #include <dt-bindings/leds/common.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "maili.dtsi"
@@ -805,6 +806,72 @@ vreg_l7n_3p3: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_inep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l1d_0p9>;
+	vdda-1p2-supply = <&vreg_l3g_1p2>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn5_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_inep>;
+	};
+};
+
+&i2c9 {
+	clock-frequency = <400000>;
+	power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>;
+	status = "okay";
+
+	camera@10 {
+		compatible = "samsung,s5kjn5";
+		reg = <0x10>;
+
+		reset-gpios = <&tlmm 3 GPIO_ACTIVE_LOW>;
+
+		pinctrl-0 = <&mclk2_default &cam2_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <19200000>;
+
+		afvdd-supply = <&vreg_l5m_2p8>;
+		vdda-supply = <&vreg_l7m_2p2>;
+		vddd-supply = <&vreg_l1m_1p0>;
+		vddio-supply = <&vreg_l4n_1p8>;
+		vddio1p2-supply = <&vreg_l2n_1p2>;
+
+		port {
+			s5kjn5_ep: endpoint {
+				link-frequencies = /bits/ 64 <1248000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
 &pcie0 {
 	status = "okay";
 };
@@ -1002,6 +1069,13 @@ &tlmm {
 			       <144 2>,	/* CXM UART */
 			       <211 1>; /* NFC Secure IO */
 
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio3";
+		function = "gpio";
+		drive-strength = <16>;
+		bias-disable;
+	};
+
 	sw_ctrl_default: sw-ctrl-default-state {
 		pins = "gpio18";
 		function = "gpio";

-- 
2.34.1

