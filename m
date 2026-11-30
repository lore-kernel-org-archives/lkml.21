Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035805;
	b=Q+A6w036/zzXJM54SCwqUwZg9fw19g2aAPogRNNnegSookyEonfOz4qDlelFvbyZnEDi
	 N4HZxW8KWtcWHDIslBnpC0gRwwrlWhjAuZyiZlOeB8nEMxGHvcGqpqf7jJwAA0WERDVut
	 XVma547tMDYOhmcKIGTSvTea9X+ImQI4gA3MLIKgn38FNw/kwkzRwmmD+YsxOPXJky4I0
	 a9vJmQaUBvme8lZ2hDeO7ZDx9nsDGxYoFQ1eVdHRqgo3WL7P0EsLuSExyzT63nX9m0EdF
	 zQvvNWvxz8xuUc400HdcI41Rq6Otxj8GDanx0gSmSA0EVLw3bkXANkfcK5riC29ke3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035805;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
	b=BbSNRZNiNIFjSCUHIT2/oWOP3R5svApZYe5W70DKeNUzEhE1jQw1yZFYfV97waXv0uQO
	 HB9AtBUJMAivBG9MI7RVl83EXRqoIC6sF2Y62FHSG0fMMB/Ao8o9NxE0nnIM4gEOe1gKT
	 cXhDwXQkulBmUj3GzWc9J4Go01KeVaoVaIaDnefFyidO3TmPjIQaoCjdGctLr2ZVBdWTC
	 ZU2vCmVxotohfuVagDKNNJAKBdeKqVw62Fld/mOta1Pm+53vWwqhP79cVKnhsRmf/odNs
	 9pfqEt89kdtvHpjuB+VJaCbizDatoBBB9a4FTFKowW2XMVNk2k6iF/ixNiFE+iQCZdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="RHZzg8Y/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF1B606A680
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF1B606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ylk3ckFP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RHZzg8Y/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfSR3935069
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=FvB7ezT+Tnv
	Ugf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=; b=Ylk3ckFP7+EhvEO6yGmIEAeFkyL
	nxeY5R81B0dDPPpn0JppknHX6pU0uKP7/o/xxHX4CDvVg05Za05CbBrAbTFUTGy8
	srnKKxLYAiRjRvZqSD4T3ns+6WFH4i0JAMoB/xVgmtiww4ZfSE3B9Q6Ih4aazK11
	rz7Ytb5pXJm76ZlNtn1rrLsPOBugYjdK7UJoc4zpGm+19jJMtHz1JSjPIYn2E715
	3619OkefkKh7RdMLTPOvWjKgB7ECia+IsI4ODSn91b7/jelDCgxf3lbApYvBau6y
	trapD1h/ruY4+lgI0x0LWgNB194ZAw6oLA3OoVqgYATCA8ly+25XTuiTVTQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjdfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:50:03 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d53d0bd3dso166746691cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035803; x=1796640603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=RHZzg8Y/+/9vcOPqH9MYBEaHccYVU6pKzbCNI92umB+swHSSWT6WCI7Ac5YceQdJhk
         t2UgvDsop8VTcF+gY2id5meIBk3TTcrIc/W4/5wklaF5TdvwZ/UTibhE9X0aY7p0mqQc
         3ANDAg/CKNYnRxSUBXahyYxOKPhDeBDV81/X2Xkz4oCxInZltdeQR+VpR+12s9vbg4jm
         F6+DmRwgvruzjZkq1ZyT5MSgw52UpLfD+nGY8h0dc9iRXJYfGwWeaguVrfsqsF3McMRk
         W68AHyIdjwxrR80NF/5k6f9XWRu02Eb/NEnwMEyKEptkLliRD5pIJkeE+zd3rzrPmCtY
         ajNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035803; x=1796640603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FvB7ezT+TnvUgf5LBdCzbQGt7UPQq73zm7TpXe7YgR0=;
        b=slsqMdBVCSevgERU1y+xodBBfopaCvcWiFxTSC0ruRbFH51tV4WC0+enZccjj1QLv1
         5l90ovmvzrg8byDR2XMLhD0Yp6iefSoQ+Wz17m20eWG2zuJ+f2P/eHsW8Y1FNKYkjGjI
         JBWAFluyMfPLv0sYdaD3Sy6M/uPIKymqpwHEWmGzmAPYHoIw0/z+3T+3KlrlWlLYEkL2
         I492ZANzf+qJpw5TsSaLYeZi5H+FFVZxdHP3bJNraIIA7e73ofsFFwkNO+RI7thhbO/1
         U+ajPqNnIplcZ/7o9QLsPoyxTGxU4EMBxtpJR5nd2umognagiHy0KXE45y2Tq5e/7WmB
         r2pQ==
X-Forwarded-Encrypted: i=1; AL+hErFOi5wF7gCc8NXgh8gHrJm+w06MXMMQA2/YGF8Uii1jqmXTb0dMCH7Y66Yhe4TiTtkrrPxeJ0RX4jBrAyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nN6HpxSjn2+MyQZp5sK3hVB1TkzP38toW72I7atCnBYCx9R0c
	ivW1T/rGru9JW+f3sjrMoHc6SYhUx6lQJPNkd9H5UQvLkvOZmwEPFGloEILPoDrWcp9Efih0Sig
	4lbqmAhoK4NYr1RWKBQF4KFDlRR0zQCDPfR/I9HxKl5eU1arQl6p3ocbc1TtFBrnmdRM=
X-Gm-Gg: AZFdTZes8KrX1Pi9wGK8BjqjLrpTMcyi+ydHs0LYNx+6xEG4iFPHy6ensH4Y2fX4BUQ
	nbhBpaWG+URQjoMmaVJ4ClBHebcUxNelMfGSCHqKUUBpbfnRG3mgCEMr7xZlTcINQgt5KDSOmTM
	STH7zjrP6DVAYVwoVPtB6CHCvFt5tzA+Hu86I+qbfvq5iUOqWhvCDr1G7n8W1vJmxP0Lh0dIm6o
	Lfgm4FvrCnjoh8s5UdD7CYDE/7cHUPegP2Wq61Hfw4iP4xIUIBbRu3FUJiRDQKoz4AhcfwzRqei
	VE8vWl8q47h2uS/kDhLzpDQU+Mifhkzc5SEIqhRK8wUYdueyGW7lZXuE5+Pnk+Yjr2ocJI0vB8w
	i5LZciy2+UJDSs+F3Evir+jpZLRuxLf8RUFbsVlAfVCBvuGqC1V1R8giT77BLZ7kz9Fy/z2f5qw
	==
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671801cf.22.1796035802681;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
X-Received: by 2002:ac8:5a0f:0:b0:531:2eb:be76 with SMTP id d75a77b69052e-55d6fcf94aamr607671421cf.22.1796035802201;
        Mon, 30 Nov 2026 02:50:02 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:01 -0800 (PST)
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
Subject: [PATCH 02/10] dt-bindings: interconnect: add the Qualcomm SC7280 Titan camera NoC
Date: Mon, 30 Nov 2026 12:49:47 +0200
Message-Id: <20261130104955.1288089-3-atanas.filipov@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXwuXbcFOQtuRt
 gcJJtKoPkVluhc2KOb8xYQ397lI2DFK63AhBW91RboGDZnNPd7tbhqdRLzcOtdpf3tNSnKkI+xB
 rLaWGhahbnQFfGcey+z92Tv0hyIS9854fnPPSFh2Zd9485d1xphfgEo/7tafkANJCRjU2mE2Fsg
 QFeYsEw2bXsuajg7F+rxkU7ZA65l+dMwwfxPN4LO3q3/u/5Hfo+NfOmB8rY5QoruKSPVsHORb3Q
 Wou7e1ETNgjCdn6G92Ra4+Wj8+UMgtrBC3PyfBaBhW1PojUs0yctOSHdPMtw0L3PPso8R4Ju1HH
 cYUNVEkXsDmnt4xrEKmgK6rpoO3suLK1jJeb4SrILVhGSEN+mJc2DA4GabTBh8VYmSh4IU0dClW
 1cEFqp0EsqsBEy1TQcBds+e7OqqKQbx8o9Y93dqFOiQ1n1ls9eo257Fr0lj3QoRuLgXK0/+t4K2
 8LJASCO9JvubNO3F2kw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfXwepny/WXbyBr
 iQltssMbmwJYKMtpSKPhg+r+Ejsmcd77b/CAQwAC0B+Ye9lLnjxPFeXu9nsIbOrR6RDTI2SyOAf
 ckUcvW3XpUVjAyg+SMKQ76GWZOh+uOY=
X-Proofpoint-ORIG-GUID: wLA2ODbWOnTHgaYL1y2n5z8GD4BMG5ko
X-Proofpoint-GUID: wLA2ODbWOnTHgaYL1y2n5z8GD4BMG5ko
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d54db cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=NPQDqd-LYjGnorX5ZkQA:9 a=a_PwQJl-kcHnX1M80qC6:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC of SC7280. It is an interconnect provider for
the camera clients, with one node per camera NoC port and one node for
the camera AHB path. Compared to SM8250, it has no GCC camera AHB clock
and no camera core AHB clock, and the camera NoC registers are at a
different address.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 .../interconnect/qcom,sc7280-cam-icc.yaml     | 160 ++++++++++++++++++
 .../interconnect/qcom,sc7280-cam-icc.h        |  21 +++
 2 files changed, 181 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
 create mode 100644 include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
new file mode 100644
index 000000000000..719b8e1ef577
--- /dev/null
+++ b/Documentation/devicetree/bindings/interconnect/qcom,sc7280-cam-icc.yaml
@@ -0,0 +1,160 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/interconnect/qcom,sc7280-cam-icc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm SC7280 Titan camera NoC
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
+      - qcom,sc7280-cam-icc
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: GCC camera HF AXI clock
+      - description: GCC camera SF AXI clock
+      - description: camera slow AHB clock source
+      - description: CPAS AHB clock
+      - description: camera NoC AXI clock
+      - description: camera NoC AXI clock source
+
+  clock-names:
+    items:
+      - const: gcc_axi_hf
+      - const: gcc_axi_sf
+      - const: slow_ahb_src
+      - const: cpas_ahb
+      - const: camnoc_axi
+      - const: camnoc_axi_src
+
+  power-domains:
+    items:
+      - description: Titan top GDSC
+      - description: CX power domain, for the camera NoC clock rate
+
+  power-domain-names:
+    items:
+      - const: top
+      - const: cx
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
+    #include <dt-bindings/clock/qcom,camcc-sc7280.h>
+    #include <dt-bindings/clock/qcom,gcc-sc7280.h>
+    #include <dt-bindings/interconnect/qcom,sc7280.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom,rpmhpd.h>
+
+    interconnect@ac9f000 {
+        compatible = "qcom,sc7280-cam-icc";
+        reg = <0x0ac9f000 0x10000>;
+
+        interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+        clocks = <&gcc GCC_CAMERA_HF_AXI_CLK>,
+                 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+                 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+                 <&camcc CAM_CC_CPAS_AHB_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK>,
+                 <&camcc CAM_CC_CAMNOC_AXI_CLK_SRC>;
+        clock-names = "gcc_axi_hf",
+                      "gcc_axi_sf",
+                      "slow_ahb_src",
+                      "cpas_ahb",
+                      "camnoc_axi",
+                      "camnoc_axi_src";
+
+        power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+                        <&rpmhpd SC7280_CX>;
+        power-domain-names = "top", "cx";
+
+        operating-points-v2 = <&camnoc_opp_table>;
+
+        interconnects = <&gem_noc MASTER_APPSS_PROC 0 &cnoc2 SLAVE_CAMERA_CFG 0>,
+                        <&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI1 0>,
+                        <&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI1 0>;
+        interconnect-names = "cfg", "hf", "sf";
+
+        #interconnect-cells = <2>;
+
+        camnoc_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-150000000 {
+                opp-hz = /bits/ 64 <150000000>;
+                required-opps = <&rpmhpd_opp_low_svs>;
+            };
+
+            opp-240000000 {
+                opp-hz = /bits/ 64 <240000000>;
+                required-opps = <&rpmhpd_opp_svs>;
+            };
+
+            opp-320000000 {
+                opp-hz = /bits/ 64 <320000000>;
+                required-opps = <&rpmhpd_opp_svs_l1>;
+            };
+
+            opp-400000000 {
+                opp-hz = /bits/ 64 <400000000>;
+                required-opps = <&rpmhpd_opp_nom>;
+            };
+
+            opp-480000000 {
+                opp-hz = /bits/ 64 <480000000>;
+                required-opps = <&rpmhpd_opp_turbo>;
+            };
+        };
+    };
diff --git a/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
new file mode 100644
index 000000000000..4c7721fa503e
--- /dev/null
+++ b/include/dt-bindings/interconnect/qcom,sc7280-cam-icc.h
@@ -0,0 +1,21 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Qualcomm SC7280 camera NoC interconnect IDs
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+#define __DT_BINDINGS_INTERCONNECT_QCOM_SC7280_CAM_ICC_H
+
+#define MASTER_CAMNOC_IFE_RDI_WR	0
+#define MASTER_CAMNOC_IFE_PIXEL_WR	1
+#define MASTER_CAMNOC_IFE2_PIXEL_WR	2
+#define MASTER_CAMNOC_JPEG_WR		3
+#define MASTER_CAMNOC_JPEG_RD		4
+#define MASTER_CAMNOC_AHB		5
+#define SLAVE_CAMNOC_HF			6
+#define SLAVE_CAMNOC_SF			7
+#define SLAVE_CAMNOC_AHB		9
+
+#endif
-- 
2.25.1

