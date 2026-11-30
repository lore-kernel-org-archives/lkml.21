Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035802;
	b=OVPpdqE25Asn7cDvc+SESF76E3YVJcjIiVY9bbeavBEKiDrSEEx/5RWDudtF3HaDLp0x
	 tH1gTtqXo/9DCw6JLxgtJmLw76jh+Lpvc0UU/ONafOFgi4bhBvSw+Zww1dRhQS+HOiHpc
	 38n26nvA7J0Mrq6lHPQOFt/cQ4pdjW8QJNlhxRVQcAMdHPO85msuDIHarHtK70xT1buvq
	 Sw/++DswsGncgeOwcFot38qLPgHrWbjNpZSJ482wJDkgBnpj6rQ3ZiQZNRD6+9phgouOf
	 1fewDrCxlvUX5oLO3z6ho+bykRO7IB15TcwCFdypJCyDPRFPnrLdYV4XqWjJCNMZ9hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
	b=RknLQIvl6qRYmDw/O/A3//XQORnigZdK7hWV1IuoBOapCWlzs9MMGMexGgQyI9SbtEzz
	 3cx1E40nh26wwryfXMYVKHQt4sdqjSJWTpYS7d38tQ4I+mphf2fPzbJZ943Kk4BjFO6ji
	 tq95MkkFpWso3rNZyYWV2B9cpJygqQb3RCvk7pPAiouwcK4pNCdcxK/i3KbDHZMZsFrOa
	 ma8BnwU89oVLyUdf15A9vUeNyO3IZ0liKEWPxFrJu7GxTCXxwkDFsC4Q69LUcvm4G8ihg
	 XcLQHqEeoiymvahIXueSIjOPqG4b1WMaN7JY9tZMuR3LxK6coC6wVgccOv8hk40UIug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mE1t9OZf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OxtqhRiq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEBD5606A680
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEBD5606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mE1t9OZf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OxtqhRiq
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VCK82004321
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OnNvaGswt+c
	ROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=; b=mE1t9OZfvMwUtkdm4mFaW72AFOE
	z8luB6UV94iyH1PCnLvJx2VsX6Jvqj5MEKkDlLeIhaM+U2ZMeiEJ838D2NMBoRQy
	irTcFJmlw1tQKWdwZwhJF+636JoSfXE63hBOAU6JC3WbHWM770vNMKyOC1utUabs
	cUuXHouvoMtCwTMkzV2u0ggTngxLS9DDtsoiLluQ+EjzMu0VqjdM2vm5VqOpfr9X
	XuOrxVXlGo+7KVYeBCY24Go9s2qewBG0bpuDbsauVqLGkpa5DPYCh5CLD97PD/bV
	2l81kqLllxuuyglu4YL5dzKu42G9tx4+i+ixnWNgwiBUCakDFCV550KTJCw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gxg4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:00 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so791704185a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:50:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035800; x=1796640600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
        b=OxtqhRiqTkPd4fN323gLWrkjuLb1juf+tVn7CX2yVz9JZk+5S0fLpGrJ/VfjxzcGoI
         uMvEVfbDi96HtqAObBw0cRPCMcvcrdqw+GOC58jRyUIYXjbmwgeEYGPnObSMhq/2A/qZ
         wXY7kqDcR3wzi9QrhQFPX87EY8MOYkpoDbET3pNDiYsWCZ75GMzUGo2K23mNYrmYJSv3
         Ikvt8BTEYdd8ciI+jxledxLClURyTYGG8PotpyT4pY1PCKQqP2Jikb5SLGDarpKOOCSg
         ZOuUTrKnyL+ndpMFBfJjtcbF3tBLFMCXrqPPsox9zdYUbv4SP4AltRMvBT7oipIYn32b
         7egQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035800; x=1796640600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OnNvaGswt+cROF2q4aJ4ZEaL4rPRyJw584DkCRKHxJc=;
        b=2HRFcU8aWuP+RB0MMPh8j3zOiPB8tomxNnVr6njEmg5jyppDg8gyA3cSaec0RKnDh2
         uqw7TjhSzh9dxdE1CkbV5/8j8cgacGiJIewS68owbr1lY+YzfXSkn0mIEnAwYjukDUbs
         WG8QbNmYHVD6hTT1tA0jLdrD/qI1PeLkHd5JcrvBxCzaQmpXfSfNFMC99zORf+INBQaG
         Yu4VLJAVBybYu/ZhS4G7yRvrE+0ly/bBqDcKIMXxFRypOEpxdEJfGnuqkllqETX1uiXA
         GIYCFnPl2YmWpJET3Ysb+UC40tN77mKRFQ0mXMTasEZtIjErvzWqVPvtvHPFm58ioRPL
         sGkA==
X-Forwarded-Encrypted: i=1; AL+hErHwpBbHomiWpvp5ctO/B9SEx7YalKMdlTzo3SKDHpfJyRGLDYpz85BlmVvtgaOpgUktvVPP5f2T5BrA0ng=@vger.kernel.org
X-Gm-Message-State: APuU4Z90J/oqLDjR4h5JYGD9G0D7NedkaVZwDPEK4qcNOYcR2BKxAGAQ
	PO5Ckicl0DdBMDmf/V9eDOOsO7ed6QkRB4YTySSfkefiebRTkIjUALoBKdeHmQmzlCIexAuz2x1
	xIJWDm/OWxTZGcCznMa9XX5qStgU/Wf4YMkNuubkYUTsvA/X5FgdgM1IDX1nStFDDebA=
X-Gm-Gg: AZFdTZcZqd/KJUH+tLY34j2PnP35l28+Co6nrsX22GEKfPXjthfV0JzJbucXhUSzzaV
	SAlxQ7aHGOhTxPH+wn8UZJmxfHA7zJxUL39o+yVEnDxKBNnwBhu/dExdgDhWLjSKqpPl3Rz8EqF
	nE4qePcBbZRCfeQ3eh/fjtbpqJXnMMwFlFtTfd8ArRYgKZ6lJjiBItzoKodQPWkGq7bPHFECcA6
	9kgR4vl23TeYoV1zP4zccDW7aKzItgAnaEfsZvCi4aIbWcIsvpQYdtHGuZ1htptQGjwA1Cx+jX/
	Kv0WGVoJnicHjtofANIkS+X01yxkxtOyNMSLpoG3V4UVReNW2XuVbxTBmWmKlAUyJhYoS3gNtJK
	H5fWBBPMInMEBd3muHg2q5L5+c0YhiJhlzEzgX1BvFVvQIp5DkfeLIw4vnXCbIt5za5q0tC5VvQ
	==
X-Received: by 2002:a05:620a:469e:b0:949:7493:7c09 with SMTP id af79cd13be357-949bab2b324mr5945515985a.47.1796035800158;
        Mon, 30 Nov 2026 02:50:00 -0800 (PST)
X-Received: by 2002:a05:620a:469e:b0:949:7493:7c09 with SMTP id af79cd13be357-949bab2b324mr5945513685a.47.1796035799727;
        Mon, 30 Nov 2026 02:49:59 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:49:58 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 01/10] dt-bindings: interconnect: add the Qualcomm SM8250 Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:46 +0200
Message-Id: <20261130104955.1288089-2-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: y8x5uRPsZAY5Ees-O6PsoFVBP0XTEAh1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX7lDDd19Vb+mN
 Q6HnWB9RT/E0NTLh3Smp7BpQJFveBQFdrixyiZ7jZdM9n5EsMqooAeh7Nk2awBJIdX70KREXpwN
 NlECIxsy1uPwY+fKQlIejd8grlu6B1U=
X-Proofpoint-GUID: y8x5uRPsZAY5Ees-O6PsoFVBP0XTEAh1
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d54d8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=M41CIS_5RSKsciRy9_IA:9 a=IoWCM6iH3mJn3m4BftBB:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXyIm0+mEX4l+N
 7nuKsncXr/mErx7Mg7M0DYPjZgBBhm5IseEq+DM79tN8q4ZZCKUeUZ2+sb4Qp5wilB2oVWtnyyX
 ZTaV6+alIZptdRmvZF1G6ijg+8Iz+l8HZPJbYopQb22IkuUJmaJVvXZhvUv42GTujSI/gplVfFv
 X48T+9Gc/uWc8/5VP/LMDBKZvJ/fs1mRAYQkRD0mTFWRiqA6WR28tiANZiEabSCqd4T+SDvQRW3
 NIQaGoj3V0nhUGtTQci5LfhzpzTHf3dLXFvZw660DoZ3QI1bFjUL1oyTN8142JuzHOg9uSvCTFU
 JHDHVI191hDs0YrocjsZ1ev/IJ0ZKpbAcfaIrBDz7Tci/fsIGZPixRYAy2jXWc6e2ZiwxBO1UTU
 lGvoqKz9/OMBi6eWCRGcN4jiC55APvjejcN5XMnR0qqswpaF7JiJ24XvD8IAHLd9CIVWrsbiDXc
 TY13NuBi8JAnGP46RhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the binding of the SM8250 Titan camera NoC. The camera NoC connects
the camera blocks to the multimedia NoC and DDR.

It is an interconnect and not only a clock: each camera block has its
own ports on the camera NoC, and the votes on these ports set the
camera NoC clock rates and the rail level.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sm8250-cam-icc.yaml     | 149 ++++++++++++++++++
 .../interconnect/qcom,sm8250-cam-icc.h        |  21 +++
 2 files changed, 170 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
new file mode 100644
index 000000000000..a3d77e7e6886
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sm8250-cam-icc.yaml
@@ -0,0 +1,149 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sm8250-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Titan camera NoC
+
+maintainers:
+  - Atanas Filipov <atanas.filipov@oss.qualcomm.com>
+
+description:
+  The camera NoC connects the camera blocks to the multimedia NoC and
+  DDR. It has one node for each camera NoC port and one node for the
+  camera AHB (config) path. Clients request bandwidth on paths that
+  start at these nodes.
+
+properties:
+  compatible:
+    enum:
+      - qcom,sm8250-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera AHB clock
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: core_ahb
+      - const: camnoc_axi
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: MMCX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  interconnects:
+    items:
+      - description: config path from the CPU to the camera config space
+      - description: camera NoC HF port to DDR
+      - description: camera NoC SF port to DDR
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
+      - const: sf
+
+  '#interconnect-cells':
+    const: 2
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - power-domains
+  - power-domain-names
+  - operating-points-v2
+  - interconnects
+  - interconnect-names
+  - '#interconnect-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,camcc-sm8250.h>
+    #include <dt-bindings/clock/qcom,gcc-sm8250.h>
+    #include <dt-bindings/interconnect/qcom,sm8250.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac42000 {
+        compatible = "qcom,sm8250-cam-icc";
+        reg = <0x0ac42000 0x8000>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+                 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "core_ahb",
+                      "camnoc_axi";
+
+        power-domains = <&camcc TITAN_TOP_GDSC>,
+                        <&rpmhpd RPMHPD_MMCX>;
+        power-domain-names = "top", "mmcx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_AMPSS_M0 0 &config_noc SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI_CH0 0>,
+                        <&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI_CH0 0>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-300000000 {
+                opp-hz = /bits/ 64 <300000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h b/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
new file mode 100644
index 000000000000..5afbe0372de7
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sm8250-cam-icc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SM8250 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SM8250_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_LINEAR_WR	1
+#define MASTER_CAMNOC_IFE_RDI_WR	2
+#define MASTER_CAMNOC_IFE_RDI_RD	3
+#define MASTER_CAMNOC_JPEG_WR		4
+#define MASTER_CAMNOC_JPEG_RD		5
+#define MASTER_CAMNOC_AHB		6
+#define SLAVE_CAMNOC_HF			7
+#define SLAVE_CAMNOC_SF			8
+#define SLAVE_CAMNOC_AHB		10
+
+#endif
-- 
2.25.1

