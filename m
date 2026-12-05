Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796497200;
	b=kIYyWWhWKRgeP9fsg2Blpp1sNG3fSQA1JlDNwZbvVAJIInw1I5a/ClZPNcBF/pSldRy9
	 s3Xq7QS0riOb/wItcJnxaND4KrSYrT2YbclakzQiZKIuukSpzRGwmSnRpPEONx8aJwmsb
	 w5CaO8S/P5O12SMuUyXiFYOKcGurgqe97zPp/WvhvtnoGL7PeJ4pLI+oF+h09xpq3mfIm
	 QourR/BTO1HCamU1P0CkYddL7FM5awhVfqXjl1gBe2hzadle+Lz4HehS2z7ceSTHAnp9F
	 qoAUtH1YM0iMLIGuwoRqtfkKsLuJKKBqvAUG0HpplaQRckZHL1H3lKq/v5gFDs2eBCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796497200;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bqrqNJbON2wU/R4iEspPdeZ/0Y0ruqfXPWXnVyZq9pU=;
	b=jvSy+S7NVCmkVEkVzLvYukkCxoWMq0aGp4T+vep75oU9Pd6XdRNATEBos86+mu7H2Nlr
	 dLSFtp5xWNgt0y99Cy1kEr78fPh3pkx+GIIimJLcIgcNc325n32D/nEnKRB7F+s+E1Bok
	 gNrjLBRQ6al2uED8X+KSaCv3XBh72oHmrzd2DEceTbenayM2hVzKyUHWvBIjbbKcdytDI
	 2sQH/kjcsrKWlw+tVMs349TRtyJJ7lMsfepeznReh0d7d04qYB3CxaUYfkHdEjK9FpnQj
	 JjOLBn/OA+FswsNj93/kCdyKDvQzNHvWqo7mouAnf2fSiuQdQmRAdNG9wRBfNFWJnBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeTVhG3e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAE03606A31F;
	Sat,  5 Dec 2026 18:59:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAE03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeTVhG3e
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmQxN2653994;
	Sat, 5 Dec 2026 18:59:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bqrqNJbON2w
	U/R4iEspPdeZ/0Y0ruqfXPWXnVyZq9pU=; b=DeTVhG3ezBKPIU67x0p12a/eR4u
	3zDgZIwO+VVljNFfxuDjM0TR9TUJ0IA6sKzPQfPOF8F5gZe/0FYe213EJBs63Op/
	TQb1D5R/SSwEahktUsENcHDysYiuVdYw4sb90w/WtVD52yw2n1lLQ6HjJXsA3oae
	GOyKeg4kgbeHHULeXXTpi+XNiTuHr2JlG6aY0aW2wYl1vkItEH+ov4oSxmxpEm+x
	HDSpStGpFaDQkoRlpqXr/DaRphtFSqRqPg+2MK/5TqjQn8TAB+uhSvZpPPPMjdoi
	SedjPcW+sd3U0BsYNuxHwmFosvEZaAOXuuR10rQkod3WKGpVQl3qj/XA6CA==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4su9q-685
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 18:59:57 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B57S8KE3536815;
	Sat, 5 Dec 2026 07:28:08 GMT
Received: from hu-devc-hyd-u22-a.qualcomm.com ([10.213.103.158])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B57S8vP3536799
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sat, 05 Dec 2026 07:28:08 +0000 (GMT)
Received: by hu-devc-hyd-u22-a.qualcomm.com (Postfix, from userid 4818662)
	id 1E6AF6BE; Sat,  5 Dec 2026 12:58:08 +0530 (+0530)
From: Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Abhishek Reddy Sudugu <abhishek.sudugu@oss.qualcomm.com>
Subject: [PATCH v1 1/2] arm64: dts: qcom: lemans-evk-qep170: Add PCIe switch iommu-map overlay
Date: Sat,  5 Dec 2026 12:58:06 +0530
Message-ID: <20261205072807.4076019-2-abhishek.sudugu@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: r7glFkkB69iKXxM49jqwkcieZTu3fAdK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX34BG324CrVm4
 A7SHR/FKtDnmRyYiOQTXYlWUkQpsirAscdsix52ViAWlN2930uUReykTjG2SgIbQNle8zW1Nbkn
 /1ZYUvCY9IPqwgWByii+9Dnqn0noOOs=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b145f2e cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=QwTtfNyoRGFt7mWj44EA:9
X-Proofpoint-GUID: r7glFkkB69iKXxM49jqwkcieZTu3fAdK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3NSBTYWx0ZWRfX7EG3Cvnv9p+d
 teg1/fBa/AhiMYN5K67knqin+wFvkLnYJun4tXfQdfNWmO0ZO+KBJlXSV4/wPgLu2QyGKOxeBbD
 AaWZgiUCWLpU96PjXml9srXAZXSq4WKKCjF6QPIhxd4/dFw1H9gZzp/skUSexHSmU3NJ3yoLbei
 Gk3xdpmTrBtE0MHmPm8t9MfxsphO1KusICHOwqITmeVFzhM9/U8z4xe259QJezs953IzmSmd2v7
 Nl03N/iL2cz8YQgxIKdUhSSCTKactaeCKdK4gEe0tkLjW47eWMfomdxCmnZjfyHZtcq3WfnSHjL
 BUtiNVRzxX/NFhV5mnW2qkGxaR2oR8nvDBrXClrrfB9kz9lmb0Wb215xJtVaVO4qm55lVxYH9ZX
 9sbYzw+wVVh6VID/HveD9ji1iIppvkwDn9AMtQwNEUDp1g3ng5JCipCPC/hyCN1yvbde0HRXWcg
 AhmRmKmv7/Wvq9mqO+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1011 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050075

The QPE170 is an IO expander add-on board that connects to the
Lemans EVK via the PCIe1 interface. It integrates a PCIe switch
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
 .../boot/dts/qcom/lemans-evk-qep170.dtso      | 26 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-evk-qep170.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index daf9e3f895b8..156234b8e666 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -61,6 +61,8 @@ lemans-evk-el2-dtbs := lemans-evk.dtb lemans-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-el2.dtb
 lemans-evk-ifp-mezzanine-dtbs	:= lemans-evk.dtb lemans-evk-ifp-mezzanine.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-ifp-mezzanine.dtb
+lemans-evk-qep170-dtbs	:= lemans-evk.dtb lemans-evk-qep170.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk-qep170.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= mahua-crd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-fairphone-fp6.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= milos-nothing-asteroids.dtb
diff --git a/arch/arm64/boot/dts/qcom/lemans-evk-qep170.dtso b/arch/arm64/boot/dts/qcom/lemans-evk-qep170.dtso
new file mode 100644
index 000000000000..0588078b4870
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/lemans-evk-qep170.dtso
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
+	model = "Qualcomm Technologies, Inc. Lemans EVK QEP170";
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

