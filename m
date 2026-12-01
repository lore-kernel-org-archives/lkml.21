Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095735;
	b=fDmmdYUzQhW7bFSW911GMhUcbu/jULKuBkZUmPmj7mFaPCnxAkAsbUNLxjI+YVvqVLRL
	 BDBjUXKOCFM+p10KJvVlHUEPvSBq3oNu2vCmDK9GJxDobYz0axKkXUCduHUUdWSxySD9f
	 IyBQ9BN78adFzgs+bp0OVaI0podrKkbiUaJOBl43sfRx6hzZD7kdRdhcpMbB93FDyRBMQ
	 T63470/X9p4jvJVaezKXZP4iXimIcBz/oktQopJloYPHKal5WxL2d40QOQG45SunWnZQR
	 lnpAdM3CHbY8nxk/4YwIgCntuKtPLlt5mFojKN4Zgi0rFgJzxcIPd05kUxaLoHdWuBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=an+Frl6pP/Lg1iA9xWNxRRWTYKTGzY9stBHVCMJ4vso=;
	b=P9KdpRScaq/cYx7RKvvjiy06jbI8+V122kVfPUa/+Ejio5jq4v4cZBPF/E9E+qPmqQPz
	 ajoQ38c555wX/WpmpaP2WZyK+5UlNtJpxBTIJkkgKtxd8i8d2d5mS9FuG0fecttkdZxfL
	 evftwprrApWSBHRAXDo0a+1hOWeC96wCUGPatSwk+7+MoSh1oFlgECWmlCa0f1p1yhiH3
	 smajGXMl4DP6V677DReV6d3qwNkE9ZbvFMYSANtYxQ9a29IM8ut1JKNhZ581qoKO5ezpI
	 LmaeLwpNiB+YToQJuUIWa4JD3WLX5qkIyGZxso8QYJeJD4EAcdd975WbZggpAzeK1DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e/U+VeGu";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMrcatcD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A3A606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 03:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A3A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e/U+VeGu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bMrcatcD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L9T7024667
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 03:28:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	an+Frl6pP/Lg1iA9xWNxRRWTYKTGzY9stBHVCMJ4vso=; b=e/U+VeGupbB8zFC+
	2wg/ijtosuTxoCbIgRyw9ZIbJ0d5hThdE5BAIv2Coo5lJom8vsY6/DZrDEIJPgMu
	Zo9EfE57avQ+b+W3B/TCXYA3cbTGdwmV1ghFuHkuZcVY9FQhUgoyhIi7+XBR1JO3
	OM6FPVGBoAHZ1XRGIOQM3yb6CNgVsU7jJ+3bKUSFULLKZqTM67KxDa46gcaOd/JR
	lJ4tdJubnZmgJnq0r+KGN/ylmjAG3qTWNqUYE8A430wDJNqwzSDgtqngy7mahNFj
	kzJAlouzKDssME6UgjHifNnAGmeI7kXZmgHs33jmb+eOqrqYGcFRfPawI/vgAiCW
	Ft9CVA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgsedd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:28:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5383c05fb2fso138131341cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796095733; x=1796700533; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=an+Frl6pP/Lg1iA9xWNxRRWTYKTGzY9stBHVCMJ4vso=;
        b=bMrcatcD8lejCMPDPKsoNTQiqR/LIv3I1wdYtjySK7TlzxdWkn6MNd4W9gzyRauL1X
         7Eql0Z1mwCyXjSQ/YW3c9Bf8pnOWvq9dqdibreD6UAh6Ks2aESwd9Og32TOTS3N1eqvG
         CgkdmPB8WZ6bIr8dY9sch9avjfBFCy663Df0JDJ5KmDyJH8VFay205pW5K51ZtfVKy9T
         X/L0oQE/7S1eNOXcyuzN2+JGrGa30guCEIgmlJ/3gfaJ3ovI3/vCcWwNYOTcvuahkpo0
         9+pENXdELEc3sWy7nNLbVGCxWXqGUxD2o7bzv9+dztWCqBE6KBjPqTK8tyRGJ792NYyP
         B8lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095733; x=1796700533;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=an+Frl6pP/Lg1iA9xWNxRRWTYKTGzY9stBHVCMJ4vso=;
        b=S2agUtJ0Lkr+DjNeWFlIFuEf6YDEPoxvSt5jCSB/EYdYqxMSWcPp1lCdOvC3OmM74h
         Fk2RzuODMBziQEC9j7QPSmdovzf44PjoCSlyCSoz2olrKh2zcy9fuBioHtKNPlefMulj
         fzCVtwo6x83iV+Gq1hu+rndnILT6IFArmlfLvJp0imk5fsSPKpS1r0jm+bwk4+tAeH4c
         LbDG7cPv75z/E+zNN2NJIdHzdq52hqfGEOQEpG7wmovVdUfiarZoAd4dhQi9LLYb6wuo
         DmNaF58EVOUvwgq3qh1L1WcZj4FvEFjmI1uslP/YK2s9/J14ExW/rikw3fqLfQ4PoEpH
         nYmQ==
X-Forwarded-Encrypted: i=1; AL+hErEavGSER65EP9OLByZa8uvNQ2W8ON73oRB6A+QNMGpZ3EDe7hukDstAoUoLeS3xwmmWA6Ojk7vojUMjHHo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9eHbMRdnYK3hhNy2eFk/uY23m0D6vPFZWHvSil6POmXZmsMQdg
	U5vnpMB6T4oVd942HXFX3BLCDPC1eb1AnjE17ImKNm12Tf36ahpBrrsd6X7e+gs9pxFNMJiLn/W
	ikoKJ1ehjn5IIYbFdHLV0x1HFmu2gk4smiS1QOMesoY4zfT4odfXQWa8iG657A+aRWJQ=
X-Gm-Gg: AZFdTZe+5B6UWPxGzPXgIhPzsbvrt62Asb/QbMXLP6FCgXl2jW9fzgo5MEkOYN7AuST
	RJexzMEgJ9q4apWekpj1xe1d6qe0+4Ib7JC82VkYfqZOVr8Uc7LNQwzd+t5DJWnFJEaGpuUOdPw
	tDvihDqENPfnsweVy3pT1mHIrL/cKZHlD672lFMvtagteek6NQNTIrevrQMbMLHDe+4BitB1rAc
	r94uq2L247XlD5yaxv33V/+FJj815jXLFKjXJMYMeMnzpjitf3p2lzQygmjig1b5sJ3e6RiCl86
	GlsYfhZUsPmqHwL2xY5xleh2hnux+NRDiD93ljBXSz2+Cdk7ZzhuRytRknJCxJpcfjTf/xlrY7+
	BppUWsbs5V2hLC16HSjmi8RyJRtUIw0QTmWlgliWao7KPFzv8LYADuxtn0QaJPSysbAhwWvHDPa
	9BeiEmTRHT+1k2rzEesiHVz/wdSmEN5o0WZUyXc44Q
X-Received: by 2002:a05:620a:1b85:b0:93b:fde4:4923 with SMTP id af79cd13be357-949bab54ac2mr6495045485a.63.1796095733453;
        Mon, 30 Nov 2026 19:28:53 -0800 (PST)
X-Received: by 2002:a05:620a:1b85:b0:93b:fde4:4923 with SMTP id af79cd13be357-949bab54ac2mr6495041285a.63.1796095732862;
        Mon, 30 Nov 2026 19:28:52 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2679643285a.38.2026.11.30.19.28.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:28:52 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:26:09 +0800
Subject: [PATCH v3 3/3] arm64: dts: qcom: hamoa-iot-evk-camera-imx577: Add
 DT overlay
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
Message-Id: <20261201-hamoa_evk-v3-3-d3dba76b3267@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796095663; l=3219;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=QhxnCSre+M4pgJFwe0PFkFBnQTbIMCgwU9A+YNUXsr4=;
 b=6zqJVCXdeZ41xkX5TcaHsR5dq8o4xwxEFmp0Yr2mxcFitbT9bagFBXnSCrGNGK/PL5W/rueAn
 Mcf93dtyUvlBDL/ehbXaQogAM9+3YYGRNTUiGRBNacwNBhVtBe44Gs1
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX2sx8pOGNyXL6
 OFOVKlQTMi0RqfK21fRbVAE5iciUpRKjFKijaRlbIEb4e0IHjc1DAzNsc/xPgX/4+H5UpOdUoKS
 dZdf+yM91viUrhrQH8zXq9xWZObIX/993RKAMI20HWb0S3cr5DTAp8CQ8mKCi+sSvTk9VmV4sMU
 f/3xV2589hFHcc+vC15NYAim9uNmByc49Wrp5uq7aSI7lODB6dee/CGNt/7qW7Fa0+gdRg2JPcV
 qTYDOEFfM6AEVqpRjnf2h7jVO1GrSUWK3uQ7l0PtypIL9u8jp9jjDqhPX8lg2cDoYyvKQ2LIrm6
 SvPR9rr1mDO7lIS5mXp/+bnpurRaJkIqTMy719/71vtn5IzHdM2aKG8+NWuigxMkwVj6KMbw4yY
 h52W0hOzC/cq5/KWzKurEt3dhmGqTb31h6qp+fOke7PG3Zb9tRtUovqeQTxnjxutqDt0hlWGTT7
 eXBsvCI3UKkvjO3CGbg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfX6Kf8agbfi67u
 p2ZQJUOzjblPEIPSXYPrnloPv43Zip1gYKJUZokFZVXr/l4e7nWGMJT6EU4KL9a9rkPxNsuarpJ
 GzS8BNeiym4YpdC6jMHDymUjYO3hVIk=
X-Proofpoint-GUID: _HzEkbtkDaz49ToZG7RVnp1CXtfF4KKN
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e3ef6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=mAyPl-DPwURhq-uS1GcA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: _HzEkbtkDaz49ToZG7RVnp1CXtfF4KKN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010013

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
index 19310879349d0d9292bd48e5da54d9938ec92deb..42de869a7ae2434398c71fe65a54cac84b5c7bc4 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -33,6 +33,9 @@ hamoa-advantech-som-db5830-el2-dtbs	:= hamoa-advantech-som-db5830.dtb x1-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-advantech-som-db5830-el2.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk.dtb
 
+hamoa-iot-evk-camera-imx577-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-camera-imx577.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-camera-imx577.dtb
+
 hamoa-iot-evk-edp-dtbs	:= hamoa-iot-evk.dtb hamoa-iot-evk-edp.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= hamoa-iot-evk-edp.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso b/arch/arm64/boot/dts/qcom/hamoa-iot-evk-camera-imx577.dtso
new file mode 100644
index 0000000000000000000000000000000000000000..f490e4cb2e6d422d3d2b42b4a6c532ef5cd418f6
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
+		pinctrl-0 = <&cam1_default>;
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
+				link-frequencies = /bits/ 64 <600000000>;
+				data-lanes = <1 2 3 4>;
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

