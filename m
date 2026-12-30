Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612390;
	b=lc/7RxaPzAYNCBVhgFdRkqVol+bqGUJuvNyBEXKMx4wvf8jAyxroxtWRBdUtswmqdJzQ
	 357M7HvcYnzlOaU44Zh2shWm+pQYMCS7Nez0JalPMZmI7od2KBZTpE+5iZdxEtdffUIHc
	 At5oN2O6MilYMCHCv82lnVc06ylDsaVrWJmEC5rPHJs5rt9qZcsuHLb3JJN05drxSJZzZ
	 PsfUNeSRkaOEqfw7skBNfryoN1jpDT081wGO84W/Hmavl/tEQoJpXOBpl3SmD6y2qOAki
	 ARYK+6zNbkcE+ZspjwEv6KGKW3nqgDnYrYD06f24qbkSuijemED+vfxubfNWpzqWNug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612390;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a7N679vjMU324xNf2GbGXCpeQhw+RthFAW3m7AIuvjE=;
	b=Kt9uIhgQr3ScxeHY5b8AJvnpqhT6sL4v5KDZfW3vUIqRfOQYQUgVYicB1ZonnF1culCl
	 5a/Fz1rMYcKAHcJM2A/CRPc1bSeQm36iFRV2jYM9nsAOBzyenY1U4fG78tkxyb368HRAd
	 pPWA7CYGCW5GlWIu0t+vSlVpmb26n+R4o7Wln2e48YWCyHYS2Xg8yhX/6C5erwWdu8O5V
	 TVN63MCfJJq700APIT50aesOpVbTLkgAQdGLjHzxw6jZGFTxGfenlFfbKfvUMCQTB2yYB
	 5apP+ltDS8c49TXyCY1CCD4LWI6BJC2bV3K2G9Ib1cIJjTYrihuzaMMWk+tavDa7pbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6S7OLiC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1+FXfb2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D95E606A689
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D95E606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k6S7OLiC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1+FXfb2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbBPt3092253
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:33:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=a7N679vjMU3
	24xNf2GbGXCpeQhw+RthFAW3m7AIuvjE=; b=k6S7OLiC3kyXfmdX44psXv6S8ax
	2zKl4jJi3PO4VWtlsA4f0jGGpZdotP+UT9LgWuxnb8h7uRraQnjx7e7pbMZUuQhl
	XVoN466U8kmGnsxr/23jssLxIz6NkP2UJUT9Cj09ffAmN8q8oicFohKEOBZJSsQF
	mxLa7CfoiOwx8E7ycirbwMCRnbcaJIRey/pjqKS1K9c+Ry6BiKsmNgk4DC4Q6fLm
	LCS2+0LnSmq+oB9zJ18zpFZke+LH6mh0Rg9Ufi+x78l8BMdfq2pHL3c/RnSP5Ay2
	BP2LUnJtPQOKDZIjHXCSdUr1zNOo01dVHs7qYAoNlK48G9s/eiwMGkfMvQA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvmawhar9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:33:08 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce412136ba7so3003347a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798612388; x=1799217188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a7N679vjMU324xNf2GbGXCpeQhw+RthFAW3m7AIuvjE=;
        b=c1+FXfb2e05wvWYyK/1RXdgBYJDt60Zgt0j7cxqobGDA8n+gZI467JDYxBugNv9mXH
         mFBUpX/wPTZ2kHZQwYoJG0wis0zO6rceTTuKieInTZRO2ydyeT+gp3btHm9EMtTzU242
         XEUUhjfk0Oxvo7LgWRD2hSD194+zXhSNlggPIQa2LNjhID3JF0bybO5JmBQCLnahVrYR
         vBV/DDldsQPlNoCNeTyikd2Qx3jav09MnKW55ySQYCPjEPWqf8NBW1XW5pCWPxDawKyx
         BZ4hxzHs2eQbeHHij6lIL9D9FqLuPuhprPoY8DPetyyYJY80tD6+OwRvj9f+Jy6b0e+C
         F4GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612388; x=1799217188;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a7N679vjMU324xNf2GbGXCpeQhw+RthFAW3m7AIuvjE=;
        b=ai4QO5ZUmEa0f61zwB7lCREzGCsjVXahAJL9mZfF+Am7BjRgJL9qUDF2F3VStnjn14
         S1bI786+NrdGS7Bagf1uui8HyuYf9iHmCenGnP/vISFJMaCk65RY6GIW2fdt7dK8QGV3
         2oSmYSOuUXJRLuxmvy4GpeVlH6j3Ho4VpJU+FKtVv9gDeA//UyDrNV9kc8O3Un8AqWIX
         GF2UYzsyiY+H5l01S6tkjxXw5cPNyPkdEN9K0vlv7UByYiYRaoMoi+eoeP4mJCJONS2S
         m+yYaEdWlzOQg5RskVqD2AxyMsciHxFZ3JT0ql5ZQDBcb3q93OjzrbAkaJEk24VLV0yU
         z3dw==
X-Forwarded-Encrypted: i=1; AL+hErGuc4NlMWhbMTL7zLyXKVOAbBkaK40dvto5coKKakfTjG82AQUMt8rMiM+9M4ghSJ3Z2i6Mi8vWmBl1aSQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN9BOWKgfdikRVs0Ohxv3Mft476XN/CuZoh+HlOnu12N+nEZlw
	RQI6jfyatEKm5HDrfqq8Tzf4WEoVorjaI0fA2tJ/nBUp7CnQhXlnQU+r5E/sqHUF6/8Hg4VG5Bn
	AvBO9tKl1+RePFOeucc2iltCEBDN5USb37CzsX8ZHcVSSDJYjZP1YWCcknfRNwdaFdUY=
X-Gm-Gg: AZFdTZexrLV/3mTvTTtxktKOhATQ5IqafC4zbShLM4FbLbhamI2NxmsLSCh16b/cTco
	iduPM/K8IXYYdk/Zur++sQ00nSj3min3Vo7knYiVkcxLQBUeusjMfn5xJsky1pIu7A20C8yJ1kD
	2GRJY3xbpXEZuqvpDCikr4z4Q/TrfEMyonNFjsL5FFId+7Ep/VXF8pyegbzO5j+9s9ZC4q9MTRZ
	D8aDHdajyPvZuVXKyslJt4YPq4dt49VA1Js9Dx9VZtZTVnb5fIkwM+t/TtWoLpStvk4b27pR/zN
	IxsatDQIXAujKh64vMm2dK+vCSFhjidBAO/4dNKZVDqvqxZQ0oXmTrSy9zVRHcZl6mH4ICKiAoM
	J6L7Iv1CuFKTdBDurqC4AF95qj/bh2GGruVVHqTSPRgE+BN+WXXS1jts3J3I93qgbheBMvp7160
	/igZW26x95tlEZaw/7WKo=
X-Received: by 2002:a05:6a20:a105:b0:42f:772d:ebb2 with SMTP id adf61e73a8af0-430dd31dffcmr23536954637.13.1798612387745;
        Tue, 29 Dec 2026 22:33:07 -0800 (PST)
X-Received: by 2002:a05:6a20:a105:b0:42f:772d:ebb2 with SMTP id adf61e73a8af0-430dd31dffcmr23536931637.13.1798612387228;
        Tue, 29 Dec 2026 22:33:07 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm23037014a12.23.2026.12.29.22.33.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:33:06 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 2/2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Date: Wed, 30 Dec 2026 14:32:46 +0800
Message-ID: <20261230063246.2151156-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
References: <20261230063246.2151156-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-GUID: xyAMCsSYru9A8jcMWUg3QSCd-p4DuW0l
X-Proofpoint-ORIG-GUID: xyAMCsSYru9A8jcMWUg3QSCd-p4DuW0l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX5Av9CL41Kz5m
 85atl86ftOLrdK/F8wmcMSclFAnsUArvIOZSlS0yTFWeAXUn9yM/q2/abLc8zIwNWStwNSNwPXA
 a288747w6zXKA46LYdbsSocilQZJIyU=
X-Authority-Analysis: v=2.4 cv=I+/w19gg c=1 sm=1 tr=0 ts=6b34a5a4 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=yzENNbaWJlfnLhQGrngA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNSBTYWx0ZWRfX47ju4v0mtrom
 ns3KDL42E9VHX2mU4AIaqsFFx5pk1SbohkW/LqNJR9RTz0xyiwY15Jg6jS5yJ6NCqFZwlT21WDA
 cbefKWHePpu/Ye+PS2aXuZaW4PY+mXe7b4o1HWnL5NpZTmO2hpuzgLJ1X0JD/c0EPxd2h586Pbt
 LVYv2flpEwaKwNn1/lhpSVYIvsM82YN/o+APGw2yU7qzKvbcsHZTIFGoCisrarOrWm3hcqJj4Ib
 eSBpAAR7zESoRtBUDWKSAMRfdRZSPJtjiQ/XxktBi+DDsYO9RX36+gdJWZmmOfC4+20A317LBpe
 qcofe5tkZ5xVAU/JU2rE+HfYHgppFUqehtl+rMaJZ9Ln0wkPSSqX8fHOlqw+4QUZJzyGkuqglyW
 M7qz5cfLTEL6e/HHlnKsHRPJAVwDO8K3x2IG4a/pN9yhDMGuw6f5iFUMfqQysX/PIFw506RI7h+
 B2ZiJLTeetaf6s1SE2g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0 phishscore=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300025

Nord "AD" SKUs, such as QAM8797P-AD and IQ10800MD-AD, have NSP2/3 fused
off. Booting them with the full feature DTB results in crashes when the
kernel tries to bring up the fused-off remoteprocs and the NSP2/3
CoreSight nodes. Both RRD and Ride boards are shipped with AD parts.

Add nord-sku-ad.dtsi, which disables the nodes describing the fused-off
hardware: the CDSP2/3 remoteprocs and their SMP2P nodes, and the NSP2/3
TPDA, funnel and static TPDM nodes. Add nord-sku-ad-<board>.dts for
nord-ride, nord-ride-embedded and nord-rrd, which includes the board
DTS and nord-sku-ad.dtsi. Add labels for the CDSP2/3 SMP2P nodes in
nord.dtsi, so that they can be disabled by reference.

The AD board DTS files override the root compatible and model inherited
from the full-feature board DTS. Otherwise the full-feature and AD DTBs
of a board are indistinguishable by compatible, and a loader selecting
a DTB by compatible, like systemd-stub with .dtbauto sections, may boot
an AD board with the full-feature DTB, or the other way around.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/Makefile             | 11 ++++
 .../dts/qcom/nord-sku-ad-ride-embedded.dts    | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts  | 12 +++++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     | 52 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi            |  4 +-
 6 files changed, 101 insertions(+), 2 deletions(-)
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 238f75831f78..29d43dcbcc72 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -218,6 +218,17 @@ dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd.dtb
 nord-rrd-el2-dtbs	:= nord-rrd.dtb nord-el2.dtbo
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-rrd-el2.dtb
 
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride-embedded.dtb
+
+nord-sku-ad-ride-embedded-el2-dtbs	:= nord-sku-ad-ride-embedded.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-ride-embedded-el2.dtb
+
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-rrd.dtb
+
+nord-sku-ad-rrd-el2-dtbs	:= nord-sku-ad-rrd.dtb nord-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-sku-ad-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= purwa-iot-evk.dtb
 
 purwa-iot-evk-edp-dtbs	:= purwa-iot-evk.dtb purwa-iot-evk-edp.dtbo
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
new file mode 100644
index 000000000000..67aacce71bee
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride-embedded.dts"
+#include "nord-sku-ad.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. SA8797P SKU-AD Ride";
+	compatible = "qcom,sa8797p-sku-ad-ride-embedded", "qcom,nord";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
new file mode 100644
index 000000000000..471ce9cb14ed
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride.dts"
+#include "nord-sku-ad.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. SA8797P SKU-AD Ride";
+	compatible = "qcom,sa8797p-sku-ad-ride", "qcom,nord";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
new file mode 100644
index 000000000000..95ae22d6e0fe
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
@@ -0,0 +1,12 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-rrd.dts"
+#include "nord-sku-ad.dtsi"
+
+/ {
+	model = "Qualcomm Technologies, Inc. IQ10 SKU-AD RRD";
+	compatible = "qcom,iq10-sku-ad-rrd", "qcom,nord";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
new file mode 100644
index 000000000000..7c3e976bc14e
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi
@@ -0,0 +1,52 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+&nsp2_funnel {
+	status = "disabled";
+};
+
+&nsp2_tpda {
+	status = "disabled";
+};
+
+&nsp2_tpdm0 {
+	status = "disabled";
+};
+
+&nsp2_tpdm1 {
+	status = "disabled";
+};
+
+&nsp3_funnel {
+	status = "disabled";
+};
+
+&nsp3_tpda {
+	status = "disabled";
+};
+
+&nsp3_tpdm0 {
+	status = "disabled";
+};
+
+&nsp3_tpdm1 {
+	status = "disabled";
+};
+
+&remoteproc_cdsp2 {
+	status = "disabled";
+};
+
+&remoteproc_cdsp3 {
+	status = "disabled";
+};
+
+&smp2p_cdsp2 {
+	status = "disabled";
+};
+
+&smp2p_cdsp3 {
+	status = "disabled";
+};
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 3d40ba850956..27a1cea55356 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1013,7 +1013,7 @@ smp2p_cdsp1_in: slave-kernel {
 		};
 	};
 
-	smp2p-cdsp2 {
+	smp2p_cdsp2: smp2p-cdsp2 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP2
 					      IPCC_MPROC_SIGNAL_SMP2P
@@ -1035,7 +1035,7 @@ smp2p_cdsp2_in: slave-kernel {
 		};
 	};
 
-	smp2p-cdsp3 {
+	smp2p_cdsp3: smp2p-cdsp3 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP3
 					      IPCC_MPROC_SIGNAL_SMP2P
-- 
2.43.0

