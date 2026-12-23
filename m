Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023636;
	b=eW4PcHYFwCvctJxdhnV13RCTI4mfPXpLGe6hD9QSEBvqtF40zSpP+OKQmpA9RpkWkqJR
	 vqAdCErLyLuXsOTQplXFNh93e28FT1uUNdK0kZz3bfHOUu55G9e9quCVmNGaAOWhfx/We
	 bdSFyDgpFnBv4nPUYW0FLXRIfLiGTkAr3sz0XjpqKy0hXBCr0Rp0RxlMj1ReNmmuKDHJH
	 vbV34kLRInKoFiv3wyrsbvOYSCXcZKsdYy4g7u3dHKSV1CaYClByehU5a3+xbiNGDt2jG
	 gCbd4TXnv35Hd6fRLSeNwurTN17j5M3vmEKEUrvfK5WaZrQFWynIginAJFu2su9YieA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
	b=5JtReOQxV/+tKL/04ozRYLhlOToB6btzecC0xPDwjb9cL2fdiiB4jsNajqEkUw4KOwWT
	 JP5j8zsc7WVDGf/SkgynBkqbWgzV8Z0JTye9fpTvAv3ubLdcprsiv5f2GRpzcuODz8uFV
	 lAXIwd1S/ZbTBGU9qaVYPNGAiuEDiJcMlMGsatQtaaeHvSN1T8PrJrybfVyHK9dT2V7Gi
	 DmKQ3s4eRzHgZFeErOh8ZzKfGrdlwY2c8xS5/sum1GCcEXrgzzFsUMhQEhsNDUBukcdss
	 /+mAbzNgcLc2MktDJ00P1KVdLU9UwX85lFujqPKtDvA7VLtif21EynK275q8X1P+UgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7nwMf9d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B66D606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B66D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Obg2KT6N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7nwMf9d
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8m5X33175355
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=; b=Obg2KT6Nn1Yma4go
	raBMOdag8Kxb5EF50LJwd2Im6g/ii5CaDIRL50eNbiRL/Z8TUckBWMoFiOPyw1hb
	IbET8U49Mv/IKYAoUT8d+MkY8RW90D1fBuzfjpZHtRid70tzictuXR5T7XMHNrpV
	z/HOs5gXDGINpir+gakRB4XETDmUXYYQ3Zs5L5hyNerGBxHHCbp2VB2tWHD7t0Km
	lwShbNUo8ClVCS5s3IIUPCp/z5D6SZRrisVbNaP780U4ricIsbmUjTqFwdkXiI+V
	EXhkQ/erkrU5tJh1nqQTh1043lYN2dkRS6dh/2NIdFh4hD0+IsmGwTkraeXsMy6o
	QlsSig==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yrerp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:35 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1511488a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023635; x=1798628435; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=h7nwMf9dRiet1474jiOFNLIX5WZh8nDuo+loQvW7Hk4CuEaTKJTkRm3nMr8KYb1e/Z
         seqwXJYYch0OAvUI8RogDqj8NIbAP6Hv7AyIRPfc1laLSKgMcSMCzNI8k9GJYaAs4YM1
         oLW8QR2Iy6aSin2RBIDsYT8x7CpEuWeniJ+Tp0PKQrMzR7KnqvlrsSvWBdS5+jn6KYBn
         fy1vxru2AkLlxvQhM/MYjfjMXW7Uy+aoAReqTebXO4eFWHIIWyZY+2A82mbnhrIn4I/O
         4Y9UjftZUnSKgskH5UEc/SpnxeEtbeYAuH7je9dSIEtRH/1b5YTYs9VX+n2R5JACHwIN
         Pf1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023635; x=1798628435;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVDVerEsRMCShyb9iRjH6GbDDatMHcjDJV0ECJdglUA=;
        b=TM6UUkN35I9+cZgQ1evcYWLcAYWO4Fwu0DCLtxTmdLiNrdZBg3W+DASP4/K/l72CaL
         eM6rGrGuRGQAKHnGbwCsuvzY2rcqWTAjk5wic/3pe+1LdCPfElSlRJBfmudD+FN7RZvp
         8fyjlS7LENRYEU9dnfsOjQhG6T6lQ+uc+5kKM4k+bWsWfEhCvc9h/S56no5EueHOrFbM
         RBTk6ZEqSdPgXX5mjxPWgfVnWbmKgo/9kOup+D6LE0snO6+Nxmon8Swiyv/ONYsc7Cqe
         stCp7h3SxrI6fYPG2+nsNvK8P5IttV5tEPTKCo5R9/pZeMwk7k7PmTyK8vj5au6UcYKP
         vi1w==
X-Forwarded-Encrypted: i=1; AL+hErGG2sq5IP5VnoZgeprqt2mrP5o7s0o5zWS4oh3R/DN2Y73QnI83Q+UHq1QlxGtigxOZxDzwsQ+P+DrXcg8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZ4GgkQzBojUnGGpDOcqB+eICE4GXR5vOPagsdClMErx7eNlAg
	Rg/mEE1wP6J3vfDImtXS8c46/tERaEIxMnxAflcTajfideQ5EHfI24uk8kbnNX9qyVD/ZVb6FWv
	20jpTc9fHQ5OB75riIm0CQkz5lilyj/T4b7PuaYOomMn8zHjBw4UhNLgvGHi3+N5BL5M=
X-Gm-Gg: AZFdTZdC0Gni3vR5spmDZTzDmeHImWm4E7UBBoIfM7qfP/k9I25N1JY99boDf9S9/C8
	k04fpOPOwDi7dGqV53gabk4+RboYvU9qYe+UWHC4GT2Pcq9a68yQUe6IOPtqqzx8Nsx3YXQcQhA
	1lPHV+AtMTPGbjbRYfVnky+/+6ejbIbQ83c7N9T5mHehJWhOICh2T4614ZVI7NQMViX7RRNBFWh
	bs0ffd+GnqBf88A8moPPMLvVKO2R5+QFNCI96WUH98CKKPOllU68jqtte0pjYf2tf5U/sdxeVde
	slutCO9R/T1EkJAwARQoxmA4cuf7dxhxPKJUPzX13SFmvIzyXldgX2mRXjYXxM8K7X1v06h79H+
	OnQc8VtGz438nqRPHAhHeV03Ax6FFdHL1kBW4rruvbcDi/j2Md70HyZL08LtVWcVwoUykv/O+Eu
	h/Edv0Y/V0qFl/G+A=
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420607a91.55.1798023634338;
        Wed, 23 Dec 2026 03:00:34 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3bbbb8e08bdmr4420544a91.55.1798023633736;
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:33 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:05 +0530
Subject: [PATCH v2 3/3] arm64: dts: qcom:
 monaco-arduino-monza-camera-imx577: Add DT overlay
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
Message-Id: <20261223-monza_sensor-v2-3-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=3758;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=27ouODUoPKgnCna07k6yZjmWSyMJ74QBwIbppQFhNVE=;
 b=46QJEgduSy1sNx5RfMdHza02wuKdYiSzvzzaSVprAbYpSLrDQmCWHMPAzrquWTYOCvhgXVecc
 CUAQSShbz1iBBp1BK4U1XKLNEStizGWYnTwv6+4N0m7r3YpBqKFjSOp
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-GUID: 2O0r89Rjz8bc4GhNk06G8MTFp0Id6LJL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX9vVv1/fLtTHB
 ACzenyLsMwYBFlzqyzQ6EBTDc8LDyt4lrWJr+oaAIxVYG6okQJTVtbYcXffwfmUwX8GGpwTM0DB
 4lHNI68eMCthLUebarRlBsf/hUMZAM4KiZg+JT1IjvNc9CPD32HQ4HBIU2R5hNHsRvFTwDAG+nk
 VzCtPs0eTjmU5i2UTUPVadTkF1+GYCEEbsmz93+e9emUc7EP/VfLNPbCTQ+oy1T8mL/DlzWvrEt
 vpXPuns+ilb/ItET1zRdFgBq5te/lrGbf2LKLg0XcwA3oyCt6+YMQrM0bj5My2Vf5jwpSNXkurY
 NV2Y5PMCTIyAo+CURYjmloAIGBEOFitCm3YUTnrLGsg3lpsRar8i5nczxNewpTNBCz3ezksknSe
 YtnYPI87Dne+16+SQCq8Aw/hx4XY1hQsi8hgGxs7OyAxnptWc6EN7ushQBXukU2Dyz6yxIJw9SR
 vtNFq3TFjsfstt1U+7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfXx7tsNppLD53e
 4bfUZKN5MGnc6HoZxhTzcuiZpSjC3sg1hU7JyMNrzApZuZ+LjLqdHVl34a3KS5QdX5ETzoOpCp9
 nRn9srzbODPRmHfcAyXaR75JrsNYGe8=
X-Proofpoint-ORIG-GUID: 2O0r89Rjz8bc4GhNk06G8MTFp0Id6LJL
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2ba9d3 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=nFBmfCUKH4FirDOTGbYA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230041

Monaco Arduino Monza board does not include a camera sensor in its
default hardware configuration. Introducing a device tree overlay
to support optional integration of the IMX577 sensor via CSIPHY0.

The IMX577 module provides the sensor clock from its on-board oscillator.

Co-developed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile                  |  3 +
 .../qcom/monaco-arduino-monza-camera-imx577.dtso   | 71 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  2 +-
 3 files changed, 75 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 61659615615ea764d10ce2682d58c810a9cda087..0ddf349fbdaf8f2edef9455d84cdec597084baa9 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -94,6 +94,9 @@ dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza.dtb
 
+monaco-arduino-monza-camera-imx577-dtbs	:= monaco-arduino-monza.dtb monaco-arduino-monza-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-camera-imx577.dtb
+
 monaco-arduino-monza-el2-dtbs	:= monaco-arduino-monza.dtb monaco-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-arduino-monza-el2.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..dee2f4d8cb5876b677fac0ca641704ba90d2ee9e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza-camera-imx577.dtso
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+#include <dt-bindings/gpio/gpio.h>
+
+&camss {
+	vdda-phy-supply = <&vreg_l4a>;
+	vdda-pll-supply = <&vreg_l5a>;
+
+	status = "okay";
+
+	ports {
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		port@0 {
+			reg = <0>;
+
+			csiphy0_ep: endpoint {
+				data-lanes = <0 1 2 3>;
+				remote-endpoint = <&imx577_ep0>;
+			};
+		};
+	};
+};
+
+&cci0 {
+	status = "okay";
+};
+
+&cci0_i2c0 {
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	camera@1a {
+		compatible = "sony,imx577";
+		reg = <0x1a>;
+
+		reset-gpios = <&tlmm 64 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam0_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cam_clk>;
+
+		/*
+		 * The IMX577 module derives its supply rails from the connector's
+		 * 3.3 V input using on-board regulators, so the sensor supplies
+		 * are not controlled by the SoC.
+		 */
+		port {
+			imx577_ep0: endpoint {
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
+				remote-endpoint = <&csiphy0_ep>;
+			};
+		};
+	};
+};
+
+&clocks {
+	cam_clk: cam-clk {
+		compatible = "fixed-clock";
+		#clock-cells = <0>;
+		clock-frequency = <24000000>;
+	};
+};
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c72e46af1e0ba4a249a77e6490311..95f467a333b793c2903bd641cfd57efb5e24bb0f 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -29,7 +29,7 @@ / {
 	#address-cells = <2>;
 	#size-cells = <2>;
 
-	clocks {
+	clocks: clocks {
 		xo_board_clk: xo-board-clk {
 			compatible = "fixed-clock";
 			#clock-cells = <0>;

-- 
2.34.1

