Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796975027;
	b=eNTFBew8155zFHsmVPuJh9xN1AtCh0JRiDRNOxVChOFNOv6LkkZo3ykhrU4d4aF4jPwB
	 z/3Pk2Lev3zqv5XDzcWrDX2j/GnGUNx6/JQt+/XQzLQppAc9t+2BRF7/mjQfBsntPyjea
	 An/yz0mWXkPDSpdR4i/ajDFQ45n5LObSzIpr1iG5sHamRqALKwVr1kD4w+Rf/ydA/jcKp
	 hL0hZI+j/e+vDGmxxF4Oi1Vo7XE0ZUxxIHJT7pyQOmwqm9TVkcZqLDX5nZeIG+FxPZfvT
	 iQZPumXM+GsOLvCw8Lb33B9vIov25PmwHIgABF7RZIIUZDFZKH/n996ChIJkX5AIaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975027;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VkWf/THr7LfyF/uKy3znL+nitTbq17o0DFE8qdV3+wo=;
	b=keqvy4LLK+P0QhJoL/eucmHMcNAXfJYoC9efdUmMDA85CODszP5/xjU1bLw0ao6RjuzT
	 cuhwaU9pCfbPllCozBTBH7GuXtoUfQH+0axFs60SopjQxla/UwwtnOj4McNIxeqHGR4og
	 jUzz0uX0lbSZWprTBEsNObDUZqMXy2mypySNjWGeEsjWU2z/psTtLChX7n9N4ebzVmPSf
	 AgVv656jq5nM8fFSGec+zprkq4oMRYe0eNZBPiv3WruJ2ndk9ixjh4Evm1zeuq7PvL8Z+
	 3pnGKxq5/QyhkmUQmoCDRSdLndfkLAuWATwYkJeDo5zljAcrMYgYHa65VgtXAw1l7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TJ4wWmum;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aUjQScQS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63B38606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63B38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TJ4wWmum;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aUjQScQS
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB4uPYJ1848230
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:43:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=VkWf/THr7LfyF/uKy3znL+nitTbq17o0DFE
	8qdV3+wo=; b=TJ4wWmumLUXVUoILGj0a27sPtbbKrTBLkTxwNKrBK7T1UkvmtIu
	6pMC8CXmZWyfqj/Wt1Fsq7amV7l7R/f4Zy9BTfHpDJf/8TQZKA7Rxqfxfaf+RlRF
	poz39HwGP/kzc9H/p8AhZhFUZ1o4bQ46gpZY1SnlPNqaeHcnq3othbYhLtL+tZYw
	h1cSe3KHbGv2XFGuMl2lGEezpz+bBRaUDXkaKpDaxFXSc1lmooh0BvGEyDslBlIj
	oAoemss2fqk+uXXNui3gx3Z3SkZra3sIVlUrEQXyuqSRf/aqbNsboFAJK2IkxFc8
	AxZpuqLu/K2plQ5cdbdnIvnF3R0PlqrYw+A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fb9crk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:43:45 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso413666b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796975025; x=1797579825; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VkWf/THr7LfyF/uKy3znL+nitTbq17o0DFE8qdV3+wo=;
        b=aUjQScQSVGS8tvHbrUyBrzLOXpJ2H3ut8sudA39Wn8OP+bFEWeGWxruDfWJ0f81mYo
         TuTLgCkUfN/h+18ebGqAHi0X5wN+viyK7WKc2MEYTTx+9ioChb4tGsNPMe/V9D4JAfRS
         CTT0obmiX9qsMamoMGLyOyBbaWF3ki3nZ3dklYpJaLZf+TLr7Tu6BVp4Id33yP8USIqv
         7VvFrrpDwOJv97hajwRTm2W/UVsr8hlOaEPHG4GQnYS2BXvn7Pj3j8I5j6ezLDFsleoF
         uIMMJvJhwsE9Ip/fHVbvnMwUhSYOUyWD7FUztnTgol+QyJ/cfXuU8EOLEYsXW/uDadgk
         BC5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975025; x=1797579825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VkWf/THr7LfyF/uKy3znL+nitTbq17o0DFE8qdV3+wo=;
        b=1obaEFUWJpQCeKZvIDEIF6PobHuvcnrGYcAh2LTKMwmvtQRhEFtB4rToRHfofrRL3T
         Rr5FqcSEwXtGEBDxPjLgMf+SgmfBEnmawlMboX5FKRlrkvAWJg2UpxoY0cKekxW97nJH
         U48sNlnc3tGSSLOg70lOv+JHbL61GX0b5LchW5HJirQXltS1Op2qYvMfHbSMnTOQH3Cc
         yi165M2et2T31jEtU/VSXPgBxKtVgBm/hwSeDMkq8ckpzrt0AbibkBVdLcbLlpz3gb41
         gKgZcxdejRb0inQBwbl75TAqFX2n8qJ6wJmtoadELx7JOAP3UQ3sXQaDlLMR51/uj+w9
         V1uA==
X-Forwarded-Encrypted: i=1; AL+hErF3xlosy62UPncxIyth22tX2DYIWwTAB46x0Gg2DPhv2Tp4E4VneZuS4HHWiOFyz2t7hHBHg9Dc6c790iU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0SO+jWuO+/oZ8NZ51SO50qHpvoQw9hklHLnOtoMAB54mtw9P3
	Z3mfHYEwnGbMXybvtI0BfhluCVz+KCaBuYnhiZbVVPZN+42SPwEJpy6UNDHRGumXl2OtXShq6I7
	1GzxUd4MLI9q1Cr6syZcCVMvVd0CRulButqFDmVXnixLA0HK09geNFihNIQFhs6UgA0U=
X-Gm-Gg: AZFdTZelQdMdmhPxH0Km/K1FdkqRBjS6RCJphkLyNYv2ZHnqSXO7wXw9OJQGEOk8gzs
	8zGgokrp7NC1i0o6Av4gWYY4ALchedw9Ak1p+Gh8of7+AGj4Se0Tf87N09kXTuMBRx6TAE5J6Sq
	DNKwP0DvlxuJbrP/6fzVX7h9l2kdInlmFkwDYIE78yxm7wWYISeLorM/r+FbjaQH2xMXCFmMCXO
	N8FoGeQQGbrY9JtM1qxsiT9Z9bD0BtGggv0fNYtEHJsO+ah03HTzc0DNMR3le30O7vxX8iNiR1W
	IVR/JpcqO3kwhVyiSS64bXJVzuYCLNIMkoHsJ54qF3BGpxZqkMPVtwrTA/+PDM1EW4zqu+ZJ43E
	A7RxHAhVMStDh6i48OngikLbOz9J3HIS/tjQvet6fUYq7uq9yzJl65qYLcQkUQkynTOly+bPZkb
	vGC5ja6rTVcaMfTcbRlqRr8JI7AcCvbzUN//07dJWDfe4=
X-Received: by 2002:a17:90b:4b8d:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b8ba8041a7mr1524911a91.28.1796975024759;
        Thu, 10 Dec 2026 23:43:44 -0800 (PST)
X-Received: by 2002:a17:90b:4b8d:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b8ba8041a7mr1524893a91.28.1796975024300;
        Thu, 10 Dec 2026 23:43:44 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf500fccsm2127133a91.12.2026.12.10.23.43.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:43:44 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for "AD" SKUs
Date: Fri, 11 Dec 2026 15:43:34 +0800
Message-ID: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzMCBTYWx0ZWRfX8staZ4ie7CG/
 60NyVN+CYT5hAqrgBKu9fDxywzRYce+JNHj+EJULdOkqLTQfEsCnoHncOl0+JWi5Lr3nqmPCuik
 HGXagiQO8/5QMtbpkd5suFynoIrSBE4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzMCBTYWx0ZWRfX1r07jTw5UHr4
 c5hgjlqZmqeSqhfMNsL9GzvivMObJZQw8TnQElO2vHmT667Veyxp4MwPPZncLufTNEOOoHj78Dp
 edyE1JeU5llL1rC53m/tZWUkU63lA6rtqgKdiue0wBNzkQ4GQFfuQJJogUGoNYF98sga99xwjhP
 w8P2g/kgBZxm6+wAsQ7jCPAZx0jFVOjp7xM2ssRueFjrrhmx6wUeJXH9Ns7CJF1Sla3oxkc2Fjg
 IQ10ndwzfBISrhD/0ryv+CMOIehjzAtvdnV1Gtw1TzIYrkiuPiVc5aV48yy0acXfULxNnvkTzGp
 RmUVSSNJKqI9akPH5B6UwxEgcvdJWEth+D5XGYeWlfalBvLiSeTtqevWYd8oWFv72/NUsjBYI4N
 a17ibuWJAX08lpmpj5XNMzdwPkpiIcOw7uDqi9uOY9aQH6Aw40VUgH6/MPWvNMiSYsgAshsJezx
 GFMlQthtUfGDW/xpilQ==
X-Proofpoint-ORIG-GUID: jwnXQVEUr3LJmXf4edF9aOW8muQr4jI8
X-Proofpoint-GUID: jwnXQVEUr3LJmXf4edF9aOW8muQr4jI8
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1ba9b1 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=q3QdCvBA9fhNntr7U0IA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110030

Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
have NSP2/3 fused off. Booting them with the full feature DTB results
in crashes when the kernel tries to bring up the fused-off remoteprocs
and the NSP2/3 CoreSight nodes.

The "AD" suffix is shared by part numbers across product lines, and
these parts form the Lite tier of the Nord family. Name the files
"lite" after the tier, so that they describe the hardware configuration
rather than an ordering code.

Add nord-lite.dtsi, which deletes the nodes describing the fused-off
hardware: the CDSP2/3 remoteprocs and their SMP2P nodes, the NSP2/3
TPDA, funnel and static TPDM nodes, and the TNOC input ports connected
to them. Add nord-lite-rrd.dts, which includes nord-rrd.dts and
nord-lite.dtsi, and a nord-lite-el2 overlay carrying only the EL2 SMMU
mappings for the remoteprocs present on lite SKUs.

Build lite DTB targets for RRD board only for now, since RRD is the
only board seen with lite parts so far.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Dependencies:
- [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
  https://lore.kernel.org/all/20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com/
- [PATCH v7 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
  https://lore.kernel.org/all/20261211041204.948381-1-shengchao.guo@oss.qualcomm.com/

 arch/arm64/boot/dts/qcom/Makefile           |  5 ++++
 arch/arm64/boot/dts/qcom/nord-lite-el2.dtso | 19 +++++++++++++++
 arch/arm64/boot/dts/qcom/nord-lite-rrd.dts  |  7 ++++++
 arch/arm64/boot/dts/qcom/nord-lite.dtsi     | 27 +++++++++++++++++++++
 4 files changed, 58 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/nord-lite-el2.dtso
 create mode 100644 arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
 create mode 100644 arch/arm64/boot/dts/qcom/nord-lite.dtsi

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 065c50d46501..8224067375ed 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -207,6 +207,11 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-lilac.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-maple.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-sony-xperia-yoshino-poplar.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8998-xiaomi-sagit.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-lite-rrd.dtb
+
+nord-lite-rrd-el2-dtbs	:= nord-lite-rrd.dtb nord-lite-el2.dtbo
+dtb-$(CONFIG_ARCH_QCOM)	+= nord-lite-rrd-el2.dtb
+
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= nord-ride-embedded.dtb
 
diff --git a/arch/arm64/boot/dts/qcom/nord-lite-el2.dtso b/arch/arm64/boot/dts/qcom/nord-lite-el2.dtso
new file mode 100644
index 000000000000..e3bd9bb5c097
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-lite-el2.dtso
@@ -0,0 +1,19 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/dts-v1/;
+/plugin/;
+
+&remoteproc_adsp {
+	iommus = <&apps_smmu_0 0x09e0 0x0>;
+};
+
+&remoteproc_cdsp0 {
+	iommus = <&apps_smmu_2 0x0360 0x0>;
+};
+
+&remoteproc_cdsp1 {
+	iommus = <&apps_smmu_2 0x0760 0x0>;
+};
diff --git a/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts b/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
new file mode 100644
index 000000000000..be1048f90379
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-lite-rrd.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-rrd.dts"
+#include "nord-lite.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/nord-lite.dtsi b/arch/arm64/boot/dts/qcom/nord-lite.dtsi
new file mode 100644
index 000000000000..72988aad5fb9
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-lite.dtsi
@@ -0,0 +1,27 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+/ {
+	/delete-node/ smp2p-cdsp2;
+	/delete-node/ smp2p-cdsp3;
+	/delete-node/ tpdm-nsp2-cdsp-llm;
+	/delete-node/ tpdm-nsp2-cdsp-llm2;
+	/delete-node/ tpdm-nsp3-cdsp-llm;
+	/delete-node/ tpdm-nsp3-cdsp-llm2;
+};
+
+&tn_ag {
+	in-ports {
+		/delete-node/ port@3e;
+		/delete-node/ port@3f;
+	};
+};
+
+/delete-node/ &nsp2_funnel;
+/delete-node/ &nsp2_tpda;
+/delete-node/ &nsp3_funnel;
+/delete-node/ &nsp3_tpda;
+/delete-node/ &remoteproc_cdsp2;
+/delete-node/ &remoteproc_cdsp3;
-- 
2.43.0

