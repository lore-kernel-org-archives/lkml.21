Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407416;
	b=I6+9GPLrksXaWWOtOU92EdBeBAR7yCGsuLZfWVX/jZnlZGqZxcOMsuZhvZMJKVpx7M76
	 hfsU5bC+uD1dGATEoMbVyYWNQfvFcv2DWdrQ7nWtb/sKX9QXbmcEacljZg6YnnXLAvgpC
	 faulz0qkQ+KARF0pNTUSAduTgNd0+G7frDIVYkp01ipQ8DsBQtL9FhE+6ENWOrcg4iwl+
	 xc1CGHO4NdQ0d8jr9Q7onNqUfLoayWOe4nTVg6mJOGAwfMHO/IYVyFjUoXf+O3JrCV4eT
	 vRt/k7YzrLx3gTKsyao1Q/XbiV2onL6CVDNCj+Dg31Fy7pMVsDqGBC/dWmR+8KgN4pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407416;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
	b=Xp1fyE1l78400sDdBTix9UBgd24LHshqEKF9feGa+6JFN+BurPbtR9k8Dh/7nCXilJSg
	 TotoRHzi7b6h/3uoQ5LBTDhUuVLLvCoFQUmOzG0UmxCrm7vMG0W/uqCaJNqwY8YtczMwy
	 iOosJ3nBMNuVFCv9WPX0u9uyKJhn3QtnFuUG14ujU4MaErq99MWsM5lSxoXdoDw/Ee5Ny
	 q//YwO6ldb99T+p1Q95fDqsEwYxomiFjWtSMeNGuaMNTlT47vGjBMAtHkkenN+/UfPYTc
	 4Y0RaedIoxQuKr2Wjy8rOQaDrRUi0IgOXDpxUYhV+aBw70otVbhsmzFFQuc7vjFuzKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNxjftJD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIwHi5ao;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A0C606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A0C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNxjftJD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WIwHi5ao
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG244LZ733543
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=; b=mNxjftJDkpa8BpRg
	sr2yEUC+VLMlk7EsX1tSMiHvrwhtAT0wcxggaF5NHcHe4fYYI7U+KBaXAWF9skSL
	71UHoZrgvY5QSrqwKxbSVOMB+zF0mAB0pZv8i59YwI14/mrXM/pk/Y/HukZ+Iwg2
	iORKcJt2qiqzl1Fpe4NW5/+eCYVOF+H4yaNiptBw/fmDaScNprd4zErTDXb0ftt/
	Q7B9T4XoSMELOr48YyFQ1WBlGnpJKjOfnWO9fD8t/Y3E3Hi082cxb0fc+Pui04IQ
	gOQLSLl4e/cXW91Ym+S9j5/CopB+K7/6BWa89CnV5b4Ru6BCtmTg4b5RB7AZkiZv
	iOWgbQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjh7gs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:50:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b406934d8fso362365a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 23:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407414; x=1798012214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
        b=WIwHi5aoSutGlW2YthvC7tSMQMiJuXkTSnJoM9zzhpsM3fA5pt91HGdXfdDEuzzGrZ
         Shd6ZCi9U6abROAJM0/EPmgM5Zrz+g6zGUSlv6V2JLfk4ML6nXMS5JG+9OXqSXjqDxLq
         VtXsJkOZp1xgePCDl+XLQPlHIN7iqDfZYF86lWbMkrv0DBYVatHjyDCHKOwmqQ6wxSvW
         wxKVZQWawFNT5Z2GGgLiYCBoJYKxNNC/cAg8JnQR4zvsjSK61Qu7q6Fnq/NJe9h/fNzN
         nfVYoji9cfOep3lQib53fJlJFOftgBgN0V2TgNpPcMgjA1GDsWmmEld+0iVj+KY2Ycn9
         13Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407414; x=1798012214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYNIcFA9Lovv6rURCwkgC3CYW67J4JvvdvZbW8PGhwY=;
        b=Sb6Ns9edCZ8IK2l1INBnvAhiMAaiUAKdOlzwaiS3uC3zDEuWI7OKl63WUNdsBd1Wn+
         CQFz3eb8OvKXWjscRJ8ts2PBlCIiMhf20neSJYY7rqJAJdbUxtvcWKJWaq+F9CJbo8+x
         9oAAJrzfzCdGmMSTjN0tjTgMIS867pZ7666MDxU8hcLObzl3iAg/NTIuO0y+m5HSxMrn
         52gC0UC06R87hLQqr6MR+hTOmTu7MV4yTkP2/x+OLNGzngQSupYqghVZVzLl4vw8Np5p
         9jeUMPlbiamEL0blC4AjFREPbpG+8aPYWC4ezJpWMXisb6JqyBOmEvOd0b/kGw+9xkVc
         rg6Q==
X-Forwarded-Encrypted: i=1; AL+hErF2wU3/5trMlNEjPakaDK0aTSPtTE5QDoylNNfXYX2eaDtWCCFChTzN85OSHzS6IikH0MIvTPhCmMQGsUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEHJ4ta/eNm7SOfsslGbTTjQtC6AWEW0PHBrAs8e/U3cGeFzFN
	XwGrF3kY7fdzoksD2kmhIuhmpgPFIiPNFjU0RsH/M0MHhXS4IL13ZE39F5/D+TNtcZemWj2vS+j
	4eDqHlLesphNRvJw5Ibafqh5tqsUPe8hYKC1QX7uzKcMtl4n09QUWKSk8rgDZG1KQ4AE=
X-Gm-Gg: AZFdTZdheJsCL3dluEHI9Qt/CUXgvFQpo3Z9Ua07b/lnGTWxhNGB5gkRcKhAz+WUWUr
	h29EQgI2LGf7kszLGoZufyHXZmmrruUKO37ky+Slf26mpq45/UZS3u91jLmCsCLNlALySNuIXIq
	299kMdnzbAfb5rk5OqdQBqATpoGHpX+MLUy6f9wBhm3k+MmnwFHKygmQqG+bmq9Wsg90Olyo7WI
	BfKz+0CtyxaGKK8+gdgwDRtUYoXWwzvXvgPEzuDgFQ/Rl0uhbHyClQmjXTLEEGISa80FWqI6GdS
	uhj4Wo7BSD1Kx2DbSLHAZV1Skx+mAPBK9plLRERt8k6NbLJWyYSxFXGpS5ya12qzYMZYkPyp7FU
	C5L4Dakv4LBLoNkzlv73o/7mgprZ2Ai7LubQwxyzQ35pcs170JDWVHAtELP1YNy7O6lEhACMhqs
	SQO226Dz+I9d4+MWIba7hBl3z9CxNdOieEqXeAr8wCINNUxhbIBWJNj7fJkago6l8gZTh/uqljw
	ietaA==
X-Received: by 2002:a17:90a:2cc5:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b9576f1bcfmr106840a91.6.1797407414205;
        Tue, 15 Dec 2026 23:50:14 -0800 (PST)
X-Received: by 2002:a17:90a:2cc5:b0:3b9:576f:17e9 with SMTP id 98e67ed59e1d1-3b9576f1bcfmr106819a91.6.1797407413561;
        Tue, 15 Dec 2026 23:50:13 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:13 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 3/7] arm64: dts: qcom: Introduce monaco-embedded.dtsi as a placeholder
Date: Wed, 16 Dec 2026 13:19:50 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-3-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: fnkSkPp6xmeMseflaAsWss6Jee0NWTl_
X-Proofpoint-ORIG-GUID: fnkSkPp6xmeMseflaAsWss6Jee0NWTl_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX29LEPo2/PCaR
 KRPz44+C+TmMe9LVBKDfOBJRzjYBVLSDn6Tubl73uns5vHP/g8hUjXy5JeJnGxrrINwoRlSC3F6
 1/D+RLIsmjAm1Eh97G7TfJdMc12Vjc8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX0m9RVwTkWg2t
 ukoZAV//VpYej3/goXsxZ92AMG8jlOemutFo/QBHto4rrqEFVvjIVYt09XG9OVhfAm3sy/9Uanu
 3PVL30G+KhKU0myTzcx/Cd3L1vRT1HtS3efW5v7er0JNSxizLKpCzCRi+qYDGQY7JtpRIm1fHRI
 +Nn3YB6axSMd3KjFvTaLFYz3i6JaTruV4n5jVctmbKR5e+rGYLrFoAGUvxm30K3KTfjpip35j+B
 e4hzqCeO493tiQ+/mLlNviINy+GhVvSnyMVAtX+dhzkMPjcpryXUxjSjgcW4wF/WWEcSAkUnEXh
 EFkp+tm4gtiMKgyShNkxjIUWkuRuz9AwgIX4Zm6gXgPYowh0ZQI6cZrf1ZA1x2DO3fPK0RLgrgZ
 WFpRYq8BT6fvUM78dudEmJNa8pdjL/O6hz4lPIBMVKCMRiGHlFvJ3WTV8ECmFge/yYVQLyCIHZo
 SPXBY2+wuwdxcSvK3bg==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2242b7 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=B_4i2mNSNnvwaCToDK0A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

Monaco is a Qualcomm SoC family with two variants: the Embedded variant,
where platform resources such as clocks, regulators and interconnects are
managed by the operating system, and the GearVM variant, where they are
managed by a VM acting as SCMI server. The current monaco.dtsi covers the
Embedded variant only.

Introduce monaco-embedded.dtsi as a placeholder and switch the existing
Monaco boards to it. Later changes will move the Embedded variant settings
into it, so that monaco.dtsi can be shared with the GearVM variant.

No functional change.

Co-developed-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 2 +-
 arch/arm64/boot/dts/qcom/monaco-embedded.dtsi  | 6 ++++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts        | 2 +-
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 2 +-
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 2 +-
 5 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..e138b592114f 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -10,7 +10,7 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
new file mode 100644
index 000000000000..c2bb55cb9583
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/monaco-embedded.dtsi
@@ -0,0 +1,6 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include "monaco.dtsi"
diff --git a/arch/arm64/boot/dts/qcom/monaco-evk.dts b/arch/arm64/boot/dts/qcom/monaco-evk.dts
index 539c9c80a808..6906b13213af 100644
--- a/arch/arm64/boot/dts/qcom/monaco-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-evk.dts
@@ -10,7 +10,7 @@
 #include <dt-bindings/sound/qcom,q6afe.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..d74dc2f1f395 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -5,7 +5,7 @@
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 
 / {
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..f464bb0dcfb6 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -8,7 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 
-#include "monaco.dtsi"
+#include "monaco-embedded.dtsi"
 #include "monaco-pmics.dtsi"
 / {
 	model = "Qualcomm Technologies, Inc. QCS8300 Ride";

-- 
2.34.1

