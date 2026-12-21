Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821727;
	b=2u7QTWcZhc0IqoGSTqkmGFxO2cwgOBaUBei4tRzJLm7SRdd/9rM5fGVPUVZzj3UfT3PM
	 GvYjQCz5PK9eLCf1vJgofQsvw6ntouvcXzALHmDdBYnVXjo71gXAJAjshxHUEl5XYgamb
	 pjPI8MOVs3TdZJJbz3Ha94BchpQA8Pc67xek5Irg9feJUOvwrDcwiW0xXBqyeCO1t3yK2
	 ofJ2hhyYnVUKJSOCxQQc0NIu+bvcESKPUHXAw/5JcpMByYPJAI0jN9mZAYvfnlZaiiZxR
	 5vm6xtaZ2wyiAjQDbQQIUAbLloT5L9NLeH4Mj6Nmhd4dqrJT/bwrceZq96/ewJG8/2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
	b=meLfkuTqwmoa+r6SJ9uJbBGyBLi4jEZDZFIQGv7K2nPAUFUWywVl/vgvQTdK/v7O1YX7
	 kJFSnJ+MNFIbmJxFRHa3UgoNXnjPBAgA8OkLXjPdx6HNmjFDFb9mFiHFutW2vnPFV2pkG
	 b8jSa12X1yOTtT+CT2Rpe8gT+7cYsaLuqiYyQHKtFZo7WZEXfLImE6Ezm35asL32n0KhA
	 D5vA3k7/VXf2FWg+Mpnnau4rSME94akR30DMIprZz13VDX9yIXnDnz0PPp1j3+cKCcZAN
	 hEx6KQ0H2KZ192O1LLtqJeuYiGG5HdflI1arfcCxlpUVGNkuDktx71db1qUm3qdawLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzaCfXvW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G5SfM+tl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA45606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:55:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEA45606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hzaCfXvW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G5SfM+tl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0wKaS1883134
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iY
	cLniAcnE=; b=hzaCfXvWpw3CErbuQcVkoh1J+dvA+eEHlEaQIdXjtqArzzBUORw
	ViW0XnSwd6rrzrMTNo382nl0fpHKf5tY2rIsDsidIR4lOJoxstSwxN/czEZfetx7
	uyOjQHA0eG9Nmf4XVexeybHK9siHcktRxAWoWEIaa3UJ000LamtQjYnJSUtwtFD+
	0lHi/SMiY8f4hvl8puu/qDFmH74yhkZLTJBWpGU0CVjyPnlgXurc41ikjKA8NiDl
	RUfQhn9rcSbfbbF6WaWs63S4H3RueqHJ6CMaFpTgMf9Qcz+gxwg1ozOCILsji9HE
	WCpK4/bQ08eswxW42IS5Bkw9MgOaKYVedlA==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6mh3u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:55:25 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1c68ac7feddso1093072c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797821725; x=1798426525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
        b=G5SfM+tllM6RBe4IPPZ25y7mo6bB3O/Aez16Ea4l6aJfGfXLQlLF3N0O1sTwb0V5z3
         H5oChEK1pbtEpAlvEiCpysIiA0cJGiUzaetc3K9ALc2WstuzatcQn2OKEqHdgaWBN9t7
         lK0NHcQeoIZA/UvTl+gRecxncvyms0y0G5/HbkB+VGxi7cfjbHLedz/XUU9Uwa1BrprD
         mW1Occ0QbgcAQcqmk4vU6Pdp19AAB4YBEt07a4+hHKSduNsKckJG+yfMwJ1pghaLqJH/
         avr9Kyg9TAfzTz72odHe4AIZa2H7+/tMyZn2WHVI2f2+od6u66jC04cg0MCvowC4l8I8
         eFRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797821725; x=1798426525;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLmxZTFieg7K/LDR/h92VQ8v7nQdF0kJ1iYcLniAcnE=;
        b=hxn53hukBpLo9FdNMfoVN+0aLB73T9MdeooGARmenu5CZwr9IDwFc8kvaqb/7HkzCz
         p0ijJcUFF+wHm768bduI2nIqV/WaH5WwvY8cap61bZJr8zCVCynFWbHcA7pFCMWMbuGl
         aatD3NHVO1divfUPC86FbGxff2ZMLIUv0D6ha9W6Es4s6ibVLjDtle2a/ercyaadc+ZC
         HeT+GJ7avW/1GLM9PNS5u++7Z4ogVTMh74Wo3WMthzmSkVrOihEigrJeiYO+OmiBm8yg
         CplFl9IQ9bRldmEbRZHgj6GKDdk/4CeBrQX2424UQQAVP1DD52nE/Dli2PGY1eqxvlH+
         B1OQ==
X-Forwarded-Encrypted: i=1; AL+hErEwVpMpZ32xXNfU9dI1bP2Mj3cEoFBrV6mXvX4HxTrdvGD+FW6BSRuLNb4MPD1lZ5aHYsvT+r3CvOxb2OQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTqwzoOA/23bafE2ZjI9K1NnxNj0weT3TqOZXu+DXZopq+Db4Z
	7OXYasVFnJPp0McbY3qau5r1suLlQJpq0Ur/YyXbM1eTClKubcC+l6NSb6cwi8lCDHZ/AKLqqsZ
	o8t+DMLs4tRqZ0zUeua6mQT9jj4V8MpX0dobiEHNeJhedWDRopnzPsQZtI3WbTVzTnco=
X-Gm-Gg: AZFdTZeZGXJ0rjknEiUuTB+8HdBDSrJPVGgw6Qs6PtbPSC3X/Lr3XqSJ5onSovJXWLZ
	7JP9j1lG1zJvogZOokaj96t/HaWwrWgPEvg7qNrpRKKd1QMhafQeHB4OfTVXZZ70IGrOl8LHbzI
	N+HCDVxhVo4jbyAC8LWJjBlX/v+ps3z8RakOOJDkw3PKo1B2sawaHP6brQVe3o16HdmZBqOpYDc
	k8I+I4wL6hawBHv5m6LHuuZawCpoS+loW7WF4S2NDOwBlD/7xP82IU6T8BNRph38mVookQVUExu
	tKf18cZ+VpP6AKcD7dOci67o89Kaha9PPZelQ7ZzE2E20oaDLJThR2M1JU9nbjS8GR/FEI2C559
	ibqwl5ZPY81bLwM+05CrcBolSUGnZS+/afRNPoRUsWeqID5Tmq7cbGbMzKNxr6osz5dXlQ4VWLi
	Ht4aYtrID248bg8F3lIpc1gHae5JnYP7wwBAcHyCfBuPU=
X-Received: by 2002:a05:701a:cc48:20b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c1506b3e49mr5532119c88.30.1797821724584;
        Sun, 20 Dec 2026 18:55:24 -0800 (PST)
X-Received: by 2002:a05:701a:cc48:20b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c1506b3e49mr5532081c88.30.1797821723958;
        Sun, 20 Dec 2026 18:55:23 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm19938800c88.6.2026.12.20.18.55.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 18:55:23 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v2] arm64: dts: qcom: nord: Add DTs for "AD" SKUs
Date: Mon, 21 Dec 2026 10:55:09 +0800
Message-ID: <20261221025509.555162-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAwNyBTYWx0ZWRfX0JSaYlpIlih0
 HShBK8tTeEuN8TYcGu3H0kPzQY2wsp8sV7AsGOjtltyl/cMwAKKuXq6j9f9us9clh43NAu5anld
 vOED3UK89pKfEUdcX7WTangUFuxxAwUu4kbVAVWIFuFFddReKQus1LA5hcvUhgPPEhr2BwTILSf
 xiMSf9PuScVVxCWnNOuls2tM9O/dS9+/qX9+dD/rarS6rigTWsKMgqG0oWXO7l+TnFgI2KEDj2s
 w+jrnq8qJIu/lNxHOjoaZCCAx3bKyrOC2SVaV1vQw67Zf4DI6OkeihXEzJzl93J5GlVywtqtUqL
 eHK/FnIrgY7YaWxyAPpCB458k1HTt4Kh925CvptQz8ylowN0w1aVTAx5oQKgOtJYLHSylRupdhg
 4P9frOHZFVhdbgnfZOMEJu8ArWXPAnr821GoKEdkemRNCM01LkSmD0iicjlZHCeij78BnvQwbuC
 MXrRqMhAxeGn1WU8AFg==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b28951d cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Vx965ILQehnTELMknTMA:9 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-GUID: vfWmKXYivzE9er9B_E3z3JK0YeEy1U9c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAwNyBTYWx0ZWRfX2as5uQOLEkUr
 6/vCbrkM9GBR9B2J92nF476E9nbPtAF1zJGh34GyufZyZBMcCA0dxRskDJ5FqV26oDJd1xEdd9u
 +8oSvFou7RC8El5pLE/SOhSAqNf/WVk=
X-Proofpoint-ORIG-GUID: vfWmKXYivzE9er9B_E3z3JK0YeEy1U9c
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210007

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

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
Dependencies:
- [PATCH v3] arm64: dts: qcom: nord: Add EL2 overlay for remoteproc SMMU mappings
  https://lore.kernel.org/all/20261210-nord_soccp_el2_dt_change-v3-1-bb20e0b5dc62@oss.qualcomm.com/
- [PATCH v8 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
  https://lore.kernel.org/all/20261218082531.536405-1-shengchao.guo@oss.qualcomm.com

Changes in v2:
- Rename "lite" to "sku-ad" (Krzysztof)
- Disable the nodes for fused-off hardware instead of deleting them (Bjorn)
- Add labels for CDSP2/3 SMP2P nodes to disable them by reference
- Add AD DTs for nord-ride and nord-ride-embedded, as Ride boards are
  shipped with AD parts too
- Link to v1: https://lore.kernel.org/all/20261211074334.988348-1-shengchao.guo@oss.qualcomm.com

 arch/arm64/boot/dts/qcom/Makefile             | 11 ++++
 .../dts/qcom/nord-sku-ad-ride-embedded.dts    |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts  |  7 +++
 arch/arm64/boot/dts/qcom/nord-sku-ad.dtsi     | 52 +++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi            |  4 +-
 6 files changed, 86 insertions(+), 2 deletions(-)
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
index 000000000000..a107eb771d48
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride-embedded.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride-embedded.dts"
+#include "nord-sku-ad.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
new file mode 100644
index 000000000000..a13ea5b9bd18
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-ride.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-ride.dts"
+#include "nord-sku-ad.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
new file mode 100644
index 000000000000..ca2accfec016
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/nord-sku-ad-rrd.dts
@@ -0,0 +1,7 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "nord-rrd.dts"
+#include "nord-sku-ad.dtsi"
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

