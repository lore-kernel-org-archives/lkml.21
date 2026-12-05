Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796499967;
	b=SRpkq0X3Ff81KqypA3hI64xoFHyP7fY3yr3nI5rEHMxemi7G+LP1arPJatKpKeQ+0hlo
	 K5TEGnybxziMNoSpdBz5gdYDpUmAeeUTn8W/1ViTK/2rvKOr/kIvHyy8BhbyIj0fiZjJV
	 ernjKiC2bjPRDjL+cbd11dSMWdgO2ax81IM5aH0XE88hB7NYohPlZlDIYHdYymt2oe2zr
	 ck8d/Pigd4gn6ipf4bPwJW91JxwMS1hKLEbq8fYms2ZaQZa4X6v6m5u7y+N/iLtaJlrqr
	 jAFxNQhz7S613+OuSLagZGPCIBr1NSKBTFEkO5dIANHhsnl7ftGLY9SUCiZsNImsOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796499967;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PXQH8aHpfH3Fr1XoGiaZUXmaB2oXQEJ4PBFWXscZGBs=;
	b=uId6u+5bHg4Fe5vP9UlfhvgG7Cnyz73HSukrKcBmyQF+EZJqs42crG1m0TuacpRqqhl4
	 ZW5ZLUegSYUX8hbTHvszDicKkiFrDuWdHlEK/4gzn0D2cJeRGSh94nI6et7ioQrUTZaOu
	 okXVQ26Ijr2mmVrVnQoNlyBzz+W1iNF/e+XBFN5iCGzbnsr5A4ndD0d3mAtkUbg+nwdKo
	 mdvv5IuGj1i1qBh7pUyzKSUl2lhZ+SJ0T7Znxa8ujjRnGflsZn8YbB+UpGLspWsR9WGjR
	 2qc8jfheA1EJ0IxgR+ofGakmZ3LdGUr16AaEV3dz7PIa0kQyHJN6Ztwetcfm8qgBvdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l3lB7Uv2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C45C606A31F;
	Sat,  5 Dec 2026 19:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C45C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l3lB7Uv2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmOki1375669;
	Sat, 5 Dec 2026 19:46:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=PXQH8aHpfH3
	Fr1XoGiaZUXmaB2oXQEJ4PBFWXscZGBs=; b=l3lB7Uv2tSBhUjDRk9Qy+cWIPgo
	Z4pDYddrxjZr1kHMapmvhpp34vwCck4WA0utfpjq2SL0Kdkjvwa4AdYNut4JYAAv
	ux30svvqjqJZF9gXfMO3NXQh3Sgmt64lo4ky46KjPyd9ODhLpT/kWI7YCDh7fZ8q
	AJi2aGIORNy6usur8Scd4VHzrGJlLFE+1tq3fXsuzG7GrLquRQ1lmAZO6aSPflAb
	y146hOf1A3HR+MtULaTKXgp3MjCpjOivJ5zEa+nMuBmGAtFdfsQ/rAdfU9y0RJe7
	rxFlFcKmcO8wRNphFqOkHOF7Yc9+fIUR8P/h/Z4ulqAIlhusjqluoQ4qjGQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw89wts-93
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 19:46:04 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57S8nu3536824;
	Sat, 5 Dec 2026 07:28:08 GMT
Received: from hu-devc-hyd-u22-a.qualcomm.com ([10.213.103.158])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B57S8jm3536800
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 07:28:08 +0000 (GMT)
Received: by hu-devc-hyd-u22-a.qualcomm.com (Postfix, from userid 4818662)
	id 327E36BF; Sat,  5 Dec 2026 12:58:08 +0530 (+0530)
From: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
Subject: [PATCH v1 2/2] arm64: dts: qcom: monaco-evk-qep170: Add PCIe switch iommu-map overlay
Date: Sat,  5 Dec 2026 12:58:07 +0530
Message-ID: <20261205072807.4076019-3-abhishek.sudugu@oss.qualcomm.com>
X-Mailer: git-send-email @GIT_VERSION@
In-Reply-To: <20261205072807.4076019-1-abhishek.sudugu@oss.qualcomm.com>
References: <20261205072807.4076019-1-abhishek.sudugu@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3OCBTYWx0ZWRfX54NZbDM3EdWn
 NOjAIudvDfY+5ZFbFnZaGHH0toOJFlFsXvu/NYUjIDTEcipmxNrdpp9VQB0wE9Vyve0JrE9JiVL
 yEbc7k3fxpORFDMNhHzN7MrzGEEZuvE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3OCBTYWx0ZWRfX7PDRYrJ5q03O
 Q0ejRZ4Xo+uqpYBpfHiCcvNEzLIgCBEc0NyVC9ghrCRRoTMDM9QmiuxPijROgiwL7AerMBfj2AR
 v6WeZOO0PJfKw0FKQ2HE89VGsYXwfdgFXg56734dmpCw56i31kh3Do28acRmQAWVX238fuNanLx
 rD6JQiLaNAR/FWXL8FzR+S8DQBubmqhuT8pckHEgysDNrBG/RXzLEZT3cnGWSrihuYquwIqgnJ+
 bB+GnQqvzYaVDe8rG3RosneuCQeA2TwN1dOkFK610MyM/XIhufmJYaO3e7T3/28AMpn3Zftbwpm
 lJqU6dyUeFmuLsQDnzxymk5YRt0ukMlMId+ARm0aunmwwmAwXhDZRNxVX8Fpn6HC2vyumCnOIJZ
 DOSqvvLWEfgfSArV1RBQFm671fVKIq9c4Xn5iPVRZaHKez50SoMo82P5u7K7s+DG6wirHt+1+q6
 J0z5g1hn4tjv83K7crQ==
X-Proofpoint-GUID: 7CbGWeqMONIta7-FKL64okl2QfG1qfvv
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b1469fd cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=QwTtfNyoRGFt7mWj44EA:9
X-Proofpoint-ORIG-GUID: 7CbGWeqMONIta7-FKL64okl2QfG1qfvv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050078

The QPE170 is an IO expander add-on board that connects to the
Monaco EVK via the PCIe1 interface. It integrates a PCIe switch
with the following downstream ports:

  - 1st DSP is routed to a PCIe Gen4 x4 expansion slot.
  - 2nd DSP is routed to PCIe Gen3 x4/SATA 3.3 x4 lanes.
  - 3rd DSP is routed to an NVMe M.2 slot.
  - 4th DSP is connected to the on-chip xHCI USB controller,
    which drives USB 3.2 Gen2 Type-A and Type-C ports.
  - 5th DSP is connected to the on-chip AHCI SATA controller,
    which drives the SATA 3.3 ports.

Add an overlay to configure the iommu-map for all devices visible
through the switch, assigning each a unique SMMU stream ID
(0x0080-0x008b) to enforce DMA isolation per device.

Signed-off-by: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             |  2 ++
 .../boot/dts/qcom/monaco-evk-qep170.dtso      | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/monaco-evk-qep170.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 156234b8e666..ae55134a02b7 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -81,6 +81,8 @@ dtb-$(CONFIG_ARCH_QCOM)	+= monaco-ac-evk-ifp-mezzanine.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-el2.dtb
 monaco-evk-ifp-mezzanine-dtbs	:= monaco-evk.dtb monaco-evk-ifp-mezzanine.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-ifp-mezzanine.dtb
+monaco-evk-qep170-dtbs	:= monaco-evk.dtb monaco-evk-qep170.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= monaco-evk-qep170.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8216-samsung-fortuna3g.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-acer-a1-724.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-alcatel-idol347.dtb
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk-qep170.dtso b/arch/arm64/boot/dts/qcom/monaco-evk-qep170.dtso
new file mode 100644
index 000000000000..18179bc1d4c2
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-evk-qep170.dtso
@@ -0,0 +1,26 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&{/} {
+	model = "Qualcomm Technologies, Inc. Monaco EVK QEP170";
+};
+
+&pcie1 {
+	iommu-map = <0x0 &pcie_smmu 0x0080 0x0 0x1>,
+		    <0x100 &pcie_smmu 0x0081 0x0 0x1>,
+		    <0x200 &pcie_smmu 0x0082 0x0 0x1>,
+		    <0x220 &pcie_smmu 0x0083 0x0 0x1>,
+		    <0x240 &pcie_smmu 0x0084 0x0 0x1>,
+		    <0x260 &pcie_smmu 0x0085 0x0 0x1>,
+		    <0x268 &pcie_smmu 0x0086 0x0 0x1>,
+		    <0x300 &pcie_smmu 0x0087 0x0 0x1>,
+		    <0x400 &pcie_smmu 0x0088 0x0 0x1>,
+		    <0x500 &pcie_smmu 0x0089 0x0 0x1>,
+		    <0x600 &pcie_smmu 0x008a 0x0 0x1>,
+		    <0x700 &pcie_smmu 0x008b 0x0 0x1>;
+};
-- 
QUALCOMM INDIA, on behalf of Qualcomm Innovation Center, Inc. is a member 
of Code Aurora Forum, hosted by The Linux Foundation

