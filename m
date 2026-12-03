Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296599;
	b=p+9qtjkzr1+H3cE2r0ymMu2+PQxYF4n4yOdN1wxbMd4PhxTFBoiKSaTL55lIO0vEFW/d
	 6+tXf9y04p01LMxShzlByEZ8GDPKRkErIuAmPxLN+1e/g5FRSjDyq7GBLaPYvwC2Bxplz
	 w5rAQB0L96E/VQ8VOqrUBu3CZfcyeaq4U5PJJ6sX/iIhgD7H/YqlLoSn1eXa30mQPT33l
	 yH/I4/aUIiW04hnS3pxOzJC0brBZZ1zTyAQIDS73/zyqa1pgvoLM/ZyHhCUYCthRpmA/7
	 jHmjGqx7HsNuG5OhIubmwaq2NfcbMcDaJ90+c/EDQnOjZ4Ol+NcnjifPOZT0YRYTlkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296599;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l1sbHBhYB82T02X7ysH37liWW1QnrimW44zJhMT3qU4=;
	b=QXSJdNBwXnBWqNifr4j4plhpZ0tUbrdDcKWlYdXt7utd0HKnAS3ICE2q7SIORPSL3BtF
	 aX2ZleL1cxDncg3fWc8ghzwWB9xvu/biYHn/0DPQw1fhYuKi2r/SsCxsVdFVR8Z/LQpdS
	 Yv4F7UIYTNBuEr9bVwPrIz21LOliHkKA/muwxqmj5AM2oqhb7BVgYcO9fbo/5QKdJM42N
	 ssFpKBlAd3hqVVirG4QfRKQ+jTnyfkhmoMtd6lt03DBSexPkpTyaLNtwJxwhuoncfHijd
	 pd99BqMplKswGPwaZK/xF/0tUN+EcKz9TB3DCrbmw5mwyl5QtYcQBM8WeI2B17JAzTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aogky38V;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJKkPuHP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 423A5606A681
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 423A5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Aogky38V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZJKkPuHP
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AHHG31091188
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 11:16:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=l1sbHBhYB82T02X7ysH37liWW1QnrimW44z
	JhMT3qU4=; b=Aogky38V9TS0PQd9R8SRUGtB2Rr8nzgqyKpJRjpktwwXTvJOAht
	ef2JTk7Lu20rz5bGU0hYVOwMtGoe7ByK1sM/GCPLInGL6qL1rm/ce26BLPv7CDOO
	2HDhN3BhezJ2jMSiu7fLmczYgStHVmM3JQ5l4DcjIGmDT0FIzFJoJfFf3FSC+Mz5
	AQxEQ/XnzN5qDkN4jsZimJcAqxqKPXAj9pe+Q8I0wzCMDathvPI2gbFaGlthDviq
	Tm0p4SXNQX+3oknQZl7Soq07LT/S46nkQ3wtW4h/yIjx8eEoITDfCfMI/QN8/glo
	T5qyELUXXZc14HA/gJUmiJ+10PpTF3PDtig==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jayjdt7t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 11:16:37 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so9382639a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 03:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796296597; x=1796901397; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l1sbHBhYB82T02X7ysH37liWW1QnrimW44zJhMT3qU4=;
        b=ZJKkPuHPqNT0hjSv7wIJ52otAj2+58aAQ2etRIswx4YCQXZIaEgKf+bu62JLCnDsXE
         TxnxZNG4Glycpj8NisrOu5EFw5OK7YKM6RhaNx4PxVFOvBbo6Ff/urm0QeONW4owxdNg
         wF+rzCMqQW5xxIZkPcyBwz+OypNGT4b84kMvnpx/0UyisaEITrw9eB32BaPd0ysweSKw
         0uHWVXc4zFgCpRFeKe7rFLY0KenrS5crWLzwS81/2EbVPQIy4vH4+OHKetJsziuKhpl0
         d9qZMqrtNuDGVHvnaboyqB2A8K+u7zpgnaYkgpkHEHpn/HR0IQ47VqXYA80JOx2kIaz1
         +evA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796296597; x=1796901397;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1sbHBhYB82T02X7ysH37liWW1QnrimW44zJhMT3qU4=;
        b=MRtQvyh3ysVqzNP248LPvvjtrBUBTucp8sDhvc+CH0yF/sx2fuOevmcWsn/NaM+sPy
         a8sMlozWeNjmoj2VmVeumVGn+4gJTqSIpiv7eaFqggCvW8+Gr+MIGjCG/v03kgqygAVx
         qZd+XmOzI2fuO9/3Y1dAQzipmpfzQBRqKQuab1c7qwYZwdbvpf2Jrr0MiVPbCmlTPayA
         NSDyWtzElsSF0diE1Qvd+Zq4cgQGOm+DzCaCPFe6Oddxq5Y/iEKo8AwoocfXyl5fKtOc
         6STiKwoXIUErjR+uT02rf4g11twoLWU8B+/xPE58HhPe7gbjzBTuCZJfI+WL+tW8WbEt
         znhw==
X-Forwarded-Encrypted: i=1; AL+hErHQsxypfp48rWXJkU5BcY0o9/Dsdej6oEBc4r+F5K8FEew0oKx5PMfYJLp96s5WZ7n/pDwAEVVEyW/lxsg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8FSOxSzZoiASuy7uebY0ugpjcKMVlJngtt8kFKrmQniwf6lAHz
	WXRZcJ+QZkxK5+RvdhAfowuv3NQyHBxm6SjpQbfO79cADbz+i9RgRxzbLDCskGpw8iUmEKOLmXZ
	BkAZa+CLY1GqR+C+yB4IJ8oK988XrK9JHLC+OhkMpNL+GWi3KcoZ5pXrfYG1+IzuFtHc=
X-Gm-Gg: AZFdTZfdb/1/4pRZQnajZbgaEjkgJuWLAavmyR2W1eNBhFeQU4jRySRYCXe+0MEM9oZ
	n6EnB4NG0zGm6cYOifFg3sQzEHChkChvFn1xRBAKQgtE8pGcGymeZ0rX3O8fh/NxqidFBLZX7n7
	HfA9h9/9F3/d1N6GGJVuLNITBY9RvrVFy9HshYrfQNGGejZzsp0gW2eGpPwempkdYdDZ4M0Il11
	YASGHK1VTZv8f2Y9H7+QhpptmDeicTHnyjp3GvW7fx0TFnnc1Y6zfuwD9hSjtpy6FA2ia5JGzLO
	2as2YIOpZrqD5JrW950qo8YnmltCP9P24T7lna4y27o6eHYCAHTx2F6Ki7L8j8vhPUdkKejnkVw
	YcGRAgP2HR6QEZnmpC72T59lDPZPKQiAhvUMe/DtXYCAOaAVKRrRa5Q5+9UV8SLcNf+JizmwQSH
	74pgUCRS+Z
X-Received: by 2002:a17:90b:4c12:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b41c95408emr41894731a91.42.1796296596816;
        Thu, 03 Dec 2026 03:16:36 -0800 (PST)
X-Received: by 2002:a17:90b:4c12:b0:3b0:a831:5acc with SMTP id 98e67ed59e1d1-3b41c95408emr41894690a91.42.1796296596070;
        Thu, 03 Dec 2026 03:16:36 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784e6d1sm3922223a91.5.2026.12.03.03.16.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:16:35 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
To: andersson@kernel.org, dmitry.baryshkov@oss.qualcomm.com,
        konradybcio@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, mani@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, sarthak.garg@oss.qualcomm.com,
        pradeep.pragallapati@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        shiraz.hashim@oss.qualcomm.com, monish.chunara@oss.qualcomm.com
Subject: [PATCH] arm64: dts: qcom: lemans: Add SDHCI support for SD card via overlay
Date: Thu,  3 Dec 2026 16:46:25 +0530
Message-Id: <20261203111625.1526521-1-monish.chunara@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-ORIG-GUID: BNiHxBNDyhVDih3ohrvN_MzGE_5AfWm1
X-Proofpoint-GUID: BNiHxBNDyhVDih3ohrvN_MzGE_5AfWm1
X-Authority-Analysis: v=2.4 cv=QpLLTlyd c=1 sm=1 tr=0 ts=6b114f95 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Hr3stWKlhALAsxpZSMsA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfXx0OmE129mpzO
 pOUIPhrsLz67Grz/4XDJEepQZ7MY/4DVo20KPJAecT4e2oJrHZXmZ+dLfRoXvaBRfymhMCeas+9
 u+r8N6NwlXpiUpByO3HDhVzLr+gNFQA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NCBTYWx0ZWRfX/rHPevBc70u8
 IOyT34NCoWN3RSMkfMZjEDw/OsGhgfSiRnC2ZE88OdtsZ1gcgrslYIBWBAhsaScGcP6QuV8Tkth
 U7FiHEQ+O9Qm9nF3UzawA9TrijWsHtl/bLdyQNQ8Q0KsYjVE8KaurgK1mQu/c9oXPJOAh0T+pna
 D5ubWBhgsob7PU9O2lMN58ojyG4K/7QkvX9kzg5feLyQ0saKAQeMSKauUKKS/TmuEYa8PibyGHX
 SrLaiq80KzkfxUeWFUYtwn+wanxs+I875HwWNA5IMSD0R88bEBBVlutW69CWswVskVqthMU/Gzx
 p+LW2Jpufw9qXcGsNfiM7/ZZy2QxwELkTLpPJWS1S6tPWEFmmAGudBSyEdq/UOP0T5uwH8iNZdU
 hCXTVzReUcP3Yi6Vsu8gePTxor4C694ok6Glr4tS9Va7ENfOK4xXqliFY8Of7MYkPC4zeC8nA2O
 9wevGYVsJxF/WC6HbTg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 bulkscore=0 adultscore=0
 phishscore=0 impostorscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030044

Enable the SDHCI controller for SD card on the LeMans Draco EVK using a
device tree overlay. Add the fixed vmmc supply, the GPIO-controlled
vqmmc supply that switches between 1.8V and 2.95V, and the card-detect
and SD mode pin configuration.

As on the LeMans EVK, the SoC has a single SDHC instance that can be
routed to either the SD card slot or eMMC, so storage support is kept in
overlays rather than the base board DT. An eMMC overlay will be added
once hardware with eMMC populated is available.

Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
This patch depends on the LeMans Draco EVK base support series:
https://lore.kernel.org/all/20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com/
---
 arch/arm64/boot/dts/qcom/Makefile             |  3 +
 .../dts/qcom/lemans-draco-evk-sd-card.dtso    | 57 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans-draco-evk.dts |  1 +
 3 files changed, 61 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index e34b6cd8409e..45257b32989d 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -72,6 +72,9 @@ lemans-draco-evk-el2-dtbs := lemans-draco-evk.dtb lemans-el2.dtbo
 
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-draco-evk-el2.dtb
 
+lemans-draco-evk-sd-card-dtbs := lemans-draco-evk.dtb lemans-draco-evk-sd-card.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= lemans-draco-evk-sd-card.dtb
+
 lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
 lemans-evk-camera-dtbs	:= lemans-evk.dtb lemans-evk-camera.dtbo
 
diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso b/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso
new file mode 100644
index 000000000000..e81bc933df31
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/lemans-draco-evk-sd-card.dtso
@@ -0,0 +1,57 @@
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
+&{/} {
+	vmmc_sdc: regulator-vmmc-sdc {
+		compatible = "regulator-fixed";
+		regulator-name = "vmmc_sdc";
+
+		regulator-min-microvolt = <2950000>;
+		regulator-max-microvolt = <2950000>;
+	};
+
+	vreg_sdc: regulator-vreg-sdc {
+		compatible = "regulator-gpio";
+
+		regulator-name = "vreg_sdc";
+		regulator-type = "voltage";
+		regulator-min-microvolt = <1800000>;
+		regulator-max-microvolt = <2950000>;
+
+		gpios = <&tlmm 12 GPIO_ACTIVE_HIGH>;
+		states = <1800000 1>, <2950000 0>;
+
+		startup-delay-us = <100>;
+	};
+};
+
+&tlmm {
+	sd_cd: sd-cd-state {
+		pins = "gpio59";
+		function = "gpio";
+		bias-pull-up;
+	};
+};
+
+&sdhc {
+	vmmc-supply = <&vmmc_sdc>;
+	vqmmc-supply = <&vreg_sdc>;
+
+	pinctrl-0 = <&sdc_default>, <&sd_cd>;
+	pinctrl-1 = <&sdc_sleep>, <&sd_cd>;
+	pinctrl-names = "default", "sleep";
+
+	bus-width = <4>;
+	cd-gpios = <&tlmm 59 GPIO_ACTIVE_LOW>;
+	no-mmc;
+	no-sdio;
+
+	status = "okay";
+};
diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts b/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
index 00a0a4315bf3..14b8fdefd443 100644
--- a/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/lemans-draco-evk.dts
@@ -16,6 +16,7 @@ / {
 	aliases {
 		ethernet0 = &ethernet0;
 		ethernet1 = &ethernet1;
+		mmc1 = &sdhc;
 		serial1 = &uart17;
 	};
 
-- 
2.34.1

