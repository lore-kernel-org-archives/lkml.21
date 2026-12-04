Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370832;
	b=JypptRU8dun6JM59i10x1l05t5/v+6n2qpbFM0TUevxsRae7f8jtLqs2FztImGWmrDUV
	 CcRRdtJ760JVchms2pJ/D6fh/DB82IUEzH2HNPs4jNhnUdv1dCEbBXX/d8/hiV58TL05W
	 NWWPJHDmJuGOs7yDrMxAGvdrcU9H/0c3pYfMnp3lvAtALulRoXXRTbuBtuR4UR9sj0n5V
	 ozVUL4hlpi5fe1bpJPzAMcFJ3v0hiuIbp/0nFFuIsqo0vy3yPI08A6FaNEEFsB53tkhoo
	 RKMdJ30xzp6u+fbccnYgcZmW60iaRXtO4mbcB0smedmgc7h+rD4Xm0tYgSnoM69KxWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
	b=vUW9kwFI1g8RagrJuECQqT6AmzaaqXoDgP7oa58DtrOtXA3pywCx1nPbRJmiI2NmI/fO
	 loKwf2NVwDfHSvlm6fg+V36NOX+QJmWjzchX1yGa2FachT5OYs0MNX0OqfoU0mBH+yWUw
	 nT39sQaMA82cvlHuodGiq9EJsnCoXybVVKMDdpvcXhZkHtTEW+bsZXtYRT3QB5F7Tw7KU
	 EFo5jGhSXxfemG8xIPJvV/ZHwUAtakvlsml5wj8xGG8qxCN1L8KwOYSeXNXilq3thSdst
	 wonsAZL1B09HyUBje8JlnHiezcq+hNPesBA2/rGXBAGR9WKuMnuyeHFbyXExONexKfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cMb/JgPP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cMbynntO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083A2606A69E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:53:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 083A2606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cMb/JgPP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cMbynntO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GI1n1974779
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 07:53:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=628gcG1t/Vt
	eJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=; b=cMb/JgPPHcHuj4qhkfmwAW4O/Fx
	Q3ozyebzplgX6C3+QDKnX70hPhEirU94kq8DbMZuGCucGflVackKWLbBqOO+77FL
	IaWlkm4c0ZNOgEexBKhDG6soZZiIKemyTZE0zSszL/3hSeJpFkEfHmZJLT4WkSZt
	2avB8WLe1P3Slo6XxNY1z19LwqRQ8PHdxRDY0MRdVueNvFr2Zj3frKy0uT0qYvdp
	QOOkn8o1EF029BTkPW4AU7CaUGNoFYAT58GSNfNGa+cDGdWPzvRrCuiG53a95AVK
	DH+YckJWir98CTP9CzxNAgJZCZaFl48sjfKPD0CxnrFZCxmbUyj9UB9xjOw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r0efw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:53:50 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2c7a903a1so443108137.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:53:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370829; x=1796975629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
        b=cMbynntO+cxI2yBsvEdcIWU7GGkbcmKSKHaPxGWL+KZLTtMmjL3Rt0cNOIXoWPdGuM
         AwDPvLnHorE49UPCo/sGSwjyeuuFuQi7lubaoCinsqhRAj/+ouIM73IAzAFD9Bfsmj9q
         uL1l14ZJ9+rVSddvk8v9o2HUgOCi7zfnqoIfifExDq/2ph5ELxegS/gABHI6Baq4FJ3I
         XEr7yXqvpVHrrc5GnAmllvD9g51l4a0MtjrtRPwv45V1bQLNC2FE2btbaCp1zAbNDBwz
         w5ayazrhPRSIAC2pANbYBdPWatLAWNKcTERit1fxlHxMoT1Gbp6S3TR5nckY9MRgnh0p
         3ukQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370829; x=1796975629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=628gcG1t/VteJYPlb3TC6ssy/pj93jafXYhhFTZCsLM=;
        b=0XwTXWTEzBiqdiodCFR7Ox4KJQhDv7m6WmswgEI/Y7gImgBKA7vo/xZsNUDdIIjrXV
         gcnrDb60IhnCtge7kuIz6FZzCW3HaoFtWDM7iUWcqsN9JvyhCVWeTz0xqxgYK53lEqQu
         qWhw53ktQatfPimR6ERpkQzvmqoZsuhf3mQqpSUW6WWZhwJ52frrzUrFNFHTDSvWb/uY
         nllGvt1EOxT0lq+B8q7voK1jc7U+5RRjV47FXzI1WcPYtLqTL2wO0fAZxLdFyhF0RW6S
         BArOBA2GfnbU+7PWlC4j4Rf2EGZ4Na283v18bqkfG2FIvTDxU11cElrgbKbTkIU0Ud+7
         rD5g==
X-Forwarded-Encrypted: i=1; AL+hErEmvOhNToqUMIBIM6bWeR7jrHkxval1Y5fvlpmta84Kja1EkZsKM0PDE27so4AqpJyVDh5nMONazW0mZUM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/iCJolZqKLBvHjAYvE1FQ9XTTCC2rLDJmaV7hYmFhBgh1GRrQn
	2bvXyEIoBFyanJwh1dovaWTUG5iEhifOZgj+q1QV4PYn21t88OCXgX4fYkq4oxkP/3XBBAPKIxZ
	uXvC9i1V3C5uBbENND2ExBWROWzqr5DYXkSoIVcZNnwFPfU11pz3kw4RS2/VrdjKeo/o=
X-Gm-Gg: AZFdTZeAyw2aWuVyXvAOnlYmQ6iYxJ/rBtr0NKH3qSzE91OuAfz+YaLUUSOCnLMpXoq
	0vvxROi/Uj8vXZYSTd6nJ/TdFUkDMJe4xbK1I04eB8wT8aT4gUy+IIe9hbBFzJDzvdht5T6ArCH
	22H3BHjTJFAV1B/veFTdVybRWE4Nk9M/BqxLpVTkiQHwf4S2Ao3u0Jd1aayIJ91GtfUEeEU20Sk
	6JrBlFvICXXHs6CUAHyxdXzuZm28M8+ylshhfg9ngwcUkj46RtTovr9ZOLOcNpl11wh1+Jc4pfo
	Hf0dSYONgSDilrhi79EoaldcSxCbdgeEdBiwOXotpCmEzZku4FPjG44TOSAw2JQlwqD18fZZAM0
	JnAcF8gL0EmsGyY0joI9NjTAVsnXdjj8WVc6Ak4tn1wmVuD0arrMyMBTDgOaj/lJPyikPP0DL
X-Received: by 2002:a05:6102:5802:b0:7c3:2168:d603 with SMTP id ada2fe7eead31-7daec30d9eemr1177620137.0.1796370829366;
        Thu, 03 Dec 2026 23:53:49 -0800 (PST)
X-Received: by 2002:a05:6102:5802:b0:7c3:2168:d603 with SMTP id ada2fe7eead31-7daec30d9eemr1177612137.0.1796370828893;
        Thu, 03 Dec 2026 23:53:48 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm3994328f8f.41.2026.12.03.23.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 23:53:47 -0800 (PST)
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
Subject: [PATCH v2 03/10] dt-bindings: interconnect: add the Qualcomm SA8775P Titan camera NoC
Date: Fri,  4 Dec 2026 09:53:32 +0200
Message-Id: <20261204075339.4077387-4-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX8GyXuMEGXP/X
 qRaOUfO2nQIR+GFySmBYhuf1xb53JiMjSPKQYU3fTz/gL/NM6NORFbV3ANDeh5Z0hPb8g2AV3NS
 Q1dp6qzWNPqWHqjjzypOjXipvthAyaJG/1yt5jkZ2btql9lBn+Qi+VXh+WzhkzmGBYt2wbWMdMG
 qR2mre2wOg+23lWDsQnyrQ/voELVNDDl1W0eVapvD0mcmVGp6yMFYHYdPbjDKGhzVWqm9LTleF/
 +oH2F291kGUhF+RvtTbTXkX4FWWAQDf1EMJCyHkfL2UOtDJGMAVMqFWz/XUxCNixIuILXnPLbF1
 CC7ZkkNxmQ4oKoeWtoVnI2T1EMxpzqSRDCortVC0dUDZJy8OvnjkzUBrA3F7t90ChxTwXutHy8U
 8FBOkfbqI8HfXtSwkOeh84updGyjaqrz6tDeZkloJTnaZK6iON5zEdQOPrDh7S5doljavw15c3x
 tokdN84KF8hFjogf3tQ==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12718e cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=EYUX_RUoUpGXgYuSLRsA:9 a=-aSRE8QhW-JAV6biHavz:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: 1QmJZhv5CZNjRlSQMTCavPf6bTOjDfVi
X-Proofpoint-GUID: 1QmJZhv5CZNjRlSQMTCavPf6bTOjDfVi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMSBTYWx0ZWRfX7Sm4n0igfPvA
 tLPFvSeSt4PzVwSs6/7ViNQ0zCIg9KP7XA4ZEjvutasG4rIweCSpfI3M93M4x1mr6HseE92Liwz
 74YRj5omMqC7tvrjzqH1Gv2Y758kSmA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040031

Add the Titan camera NoC of SA8775P. Compared to SM8250, the camera NoC
has a CPAS fast AHB clock and needs both the MMCX and MXC rails.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sa8775p-cam-icc.yaml    | 148 ++++++++++++++++++
 .../interconnect/qcom,sa8775p-cam-icc.h       |  17 ++
 2 files changed, 165 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
new file mode 100644
index 000000000000..88fe0033074d
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sa8775p-cam-icc.yaml
@@ -0,0 +1,148 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sa8775p-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SA8775P Titan camera NoC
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
+      - qcom,sa8775p-cam-icc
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
+      - description: CPAS AHB clock
+      - description: camera core AHB clock
+      - description: CPAS fast AHB clock
+      - description: camera NoC AXI clock
+
+  clock-names:
+    items:
+      - const: iface
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: cpas_ahb
+      - const: core_ahb
+      - const: cpas_fast_ahb
+      - const: camnoc_axi
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: MMCX power domain, for the camera NoC clock rate
+      - description: MXC power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: mmcx
+      - const: mxc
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
+
+  interconnect-names:
+    items:
+      - const: cfg
+      - const: hf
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
+    #include <dt-bindings/clock/qcom,sa8775p-camcc.h>
+    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+    #include <dt-bindings/interconnect/qcom,icc.h>
+    #include <dt-bindings/interconnect/qcom,sa8775p-rpmh.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac1a000 {
+        compatible = "qcom,sa8775p-cam-icc";
+        reg = <0x0ac1a000 0x9400>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+                 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CORE_AHB_CLK>,
+                 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+        clock-names = "iface",
+                      "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "cpas_ahb",
+                      "core_ahb",
+                      "cpas_fast_ahb",
+                      "camnoc_axi";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SA8775P_MMCX>,
+                        <&rpmhpd SA8775P_MXC>;
+        power-domain-names = "top", "mmcx", "mxc";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ALWAYS
+                         &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ALWAYS>,
+                        <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+                         &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+        interconnect-names = "cfg", "hf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>,
+                                <&rpmhpd_opp_svs_l1>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
new file mode 100644
index 000000000000..4c84a4e14d92
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sa8775p-cam-icc.h
@@ -0,0 +1,17 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SA8775P camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SA8775P_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_RT_WR0	0
+#define MASTER_CAMNOC_IFE_RT_WR1	1
+#define MASTER_CAMNOC_AHB		2
+#define SLAVE_CAMNOC_HF			3
+#define SLAVE_CAMNOC_AHB		4
+
+#endif
-- 
2.34.1

