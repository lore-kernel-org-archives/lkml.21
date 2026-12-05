Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430136;
	b=xrZlRFAFWfJBx00AjXoqUdOs8sJFGIJ61jyzCfLEtV0lE+O5pDNrsvrpOHwAvx4uN8zC
	 8Plr+SwGCVZyt8e348S+NOV8LwiLzJu622PurHdc0RHoZ/GAT73AuxBAufXvTO5SH30bA
	 SbuxkZuIwvMLx22JXR7ZexFHzIAq6StGSxtPXMpSFplP/RHZF/5v1qKC6NxHn+MmMYCOw
	 BIueYMb5oCH/AeSlE4b5I/Z4OwNTHBZ8v8hV8Q0wgCrpGS9gRy3m0G3KZCvWw0SqX7mq3
	 E7/Q1kjWCA7XgD1mIOytteKnVe5+HqIr+pJnCpAnAF0Xf1sSHk9cvLiKvKK1SBtsbOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
	b=xOtAu3be5EsxxB+wKmcRQzz67OcqNBT+SKz8m8ilRzw8jDoFklnDxkibf7XAEurp3Z/0
	 +OAlEXl8NuxvSPf5X3UsMVe7sc147HXfT6WpmP8oBjzmEzlZw4ySyTwj5T5EpXzAs1xsR
	 mFKIcjKW56HgFag+Y6qlcFX1S1Bmger/fcXvIAU2rsDJZw7OtcM/GKEfvXNGl5byDtNcl
	 WJqPBGia2OTvn3wCJxF9+H6FZcfvjNoKvGg2UnXFMegVQLp5QhGM7bxmW2HLex5Yd3sPc
	 Ze0HIG+2MHiml4u5pIrlhGvF7a0wctxorZpi/C4zw1pFCaN/kVu6cST3kaKQzS1e5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnFl6E9u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU0isupp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0CC606A335
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 00:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0CC606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnFl6E9u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WU0isupp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4LcqAZ3799983
	for <linux-kernel@vger.kernel.org>; Sat, 5 Dec 2026 00:22:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=h4AC99SLdPi
	DQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=; b=nnFl6E9uUwXytbK0cmLZcRApxxB
	USfOYOcPRoyHxgh7zEtEAHlnqCMA+YZ2gPJfUAC80mAnN3XJ1QEM2UgDvcygsm9s
	K9D6/Xvzaf65oLg61CzSRwFrLdTPsGhZHoZZbigaVuWJ08DitP42AXnrNs0Q+qKf
	iRfjPbDVA+BrGUXXAk+KwksZmocfDtQfXNRPJrvStrvjCVVk9huznELJsyQUMtAe
	dSuVNOY1GO+vExwgdz96SMQ5qBba+SeTK3zDQ7PKMXOAYDKbGgJjvSI0oEHj6/Dm
	IhfKsc/SVwFf4FSq8DlkV+niYaG8Zu0IlQ2GF9ldNJoSSUTQ43htIDWqhag==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jc3u3gqvx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:22:15 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a65fca25so2928121eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 16:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796430134; x=1797034934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
        b=WU0isuppVGrGoEKSNc+dm2CXWUjBATKx6TkKIBCs9Xwb/G/eGhlcwLlBUDW732mZWi
         Pk4MwhFLRqUntpb02W+mbMxPZkGY1VDxGuRbRj/WwMEIwOp6qfLN8NzDYMEAdNH28wip
         hAUYpcTZ1hY8+UDe4tsyVCCt0Pk2VrtXF0epJ30osyTyCrS/9Zie1UVs36sig1E5sliu
         4PLgNkvuLZBiyIDctM052LnV0n/eB1pa6diLfmD6u/q5L+OLYBHFUzU5DoPO/HWEb2k/
         FS8rs+cQ+nM62cUacQPEIj796sdC5iyxL1EpQV/Bi2Kfj5UbWy0JjkUYlQ4q6FoNje1H
         NZrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430134; x=1797034934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4AC99SLdPiDQMppdoQqhfmn5if1Ps0mceW2NFmb4B4=;
        b=1bQiwTPlxZt9yzfgkaUTXT61bSGjd6Vt9TtxkcAP8Uz5XOF3Yic27nUAPDRjjn7VIQ
         HswVh61kNU7vHeNphd+zrGExNu4JcugUM3Awkd9Wkfm2uCckT7HwLkke2iST9QiwJt6L
         Rn2Hy/4OOaionaiLyr41l5j7mLinaaFNuewmMpxf8NKCMqcxidSSkhDQ7kTlDCdd1DR1
         5FHSzce/ZEj9uidZWTOqArS7zBd+xw5Xw8/4RyEMiq5vj0w/KmPSaFcafIBVATEVAj2s
         mBrV9DU48sM+9/5ORnEqsokFdrBl/Hvnwt5rACiqPGhijp/ToRvQSNpFSu4rbLeAYr2v
         zdww==
X-Forwarded-Encrypted: i=1; AL+hErF7ysInunGQs2oE8YQNI52WqEqdNmAMHIgTPS42L2QkeGOyMC474Kgdd+zpPXIwSwmttw3EQwSmjvH2zuE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFus+ePEprkjXijTZf1o1cuHOkppuUkaCf8rD87MXi6l/rmKsdR
	DthBVjGIULLc3kCwCNmD8Xk4i6P9rWHeifVtMf36XtHZwCZQtFrpMRLBkr3CAXx9/C56EIclgAe
	r3oq1Kayt7y+hgOmM1aBDwpJYcuE+zM8SPfuIDikhDgrKT/eqNvFFOozXOIg8lz5CQwI=
X-Gm-Gg: AZFdTZcR5sKzjDk+uP4FY8MqtUvHN1LrBYxJq4FueWsJfi5h332FFsAeT8jA+uTlkMg
	+Mwe0B5yuScggXwQLGfvxProvfwaTIqs/kHTDpiI5iHLno/F0w1NgI8P9jkxxtgHRbCcccu2U75
	lWRSpqh9bdkwcVTdbHJx5USKRkCADOozmsTJYOAXdmM39WK2zVim+xaiCWfAEDj8lQifM1V38Id
	frldrSdh4F655e31NhDmclpZThLNApn6715bxF+uzp8MoH5LIxG27PzEu2z1gYOfHsTFBKB5VcJ
	LWQVEdH5mROTcQDb3ka02UXUWkVFFzUqCY2NPkbyGA+EmPNmjbsvB39M/x5hDeUQu3b7SBORQjW
	epMs+EWnOGfaKYRtHx1YVOlZ/2i5u4zBIb5D+yh8gDeT+P1HmS65vd+iV41icuuku4D1xLHWH8q
	Sb
X-Received: by 2002:a05:693c:65d5:b0:387:44b0:947c with SMTP id 5a478bee46e88-387521d138amr3587341eec.42.1796430133650;
        Fri, 04 Dec 2026 16:22:13 -0800 (PST)
X-Received: by 2002:a05:693c:65d5:b0:387:44b0:947c with SMTP id 5a478bee46e88-387521d138amr3587309eec.42.1796430133002;
        Fri, 04 Dec 2026 16:22:13 -0800 (PST)
Received: from hu-ahari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm16370025eec.10.2026.12.04.16.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:22:12 -0800 (PST)
From: Anjana Hari <anjana.hari@oss.qualcomm.com>
To: ulfh@kernel.org, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        adrian.hunter@intel.com, anjana.hari@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-mmc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        shazad.hussain@oss.qualcomm.com,
        manivannan.sadhasivam@oss.qualcomm.com, nitin.rawat@oss.qualcomm.com,
        ram.gupta@oss.qualcomm.com
Subject: [PATCH v2 v2 1/2] dt-bindings: mmc: sdhci-msm: Document Nord SDCC
Date: Sat,  5 Dec 2026 05:51:49 +0530
Message-Id: <20261205002150.2655647-2-anjana.hari@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
References: <20261205002150.2655647-1-anjana.hari@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: AeEvOsmVAdn5bpxVxTNniP34LlyUWrHw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX7DVqaxIGWIch
 YV3SC3XWxVOw2IkBPxO+E414w8ium+jZig8KBgZ1qKtY82Vz7jSbrSOUuAngnIQsXdrWieI4W6y
 b7ZRCPCgfNHIH+YU8o4hsEMOmreGeR8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDAwMSBTYWx0ZWRfX5zTnBH3aGKc7
 xUFPdyuJ/mZjChp0kc3Q89LkrPZFdv5DE5KY9IOO7oCc3s2M+gKTm9WPQzUsooYTJnPetFKiKp9
 Z0lIVLISkkov7aeUOhIbwl8NnZKxQXry35Oca5qISz8I7CZiaBCYR2K1VBNC1PceHsQR/isigc6
 Z232p6ttBi/p/o5fpdJ0ilUewlpqOjyNaeBR8O+Lco3lMvTNtvPxvSjdcFcDYqfe+mj122EKOQb
 t29QpUsL96Nq2rXKX+StXZ4HS7JBmVn8wvRr1KoZYY7JeR5OXHfmS25DKYNTPSl/W8bq4W6w5tp
 zm7OOzWPbKM5oQBg+hCgHpUGizUvJaHpJS6LDCoIB8lfWERASVp2ZcO7ZkAO/Z0uydtR16BFdlF
 LDI2IsaEt3aMny1biCamCro8s6VQ08huEKcFrp4Jen7kig6Hx1UZsAfrdSMsxnuyzSxn0yAeHVx
 Aa6Gh/ecorlvlc2SiDA==
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b135937 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=o3jdfBYt8dMtDUvNEAUA:9 a=PxkB5W3o20Ba91AHUih5:22
 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-GUID: AeEvOsmVAdn5bpxVxTNniP34LlyUWrHw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 clxscore=1015 spamscore=0 malwarescore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612050001

Add Device Tree binding for the Nord SDHCI variant of the Qualcomm
sdhci-msm controller, where platform resources are managed by firmware
through the SCMI power protocol rather than being directly accessible
to Linux.

Unlike existing sdhci-msm variants, this binding does not require
clock, interconnect, reset, or regulator properties. Instead, platform
resource control is abstracted behind two logical power domains:

  - "power": controls the SDCC rail power state.

  - "perf": exposes the supported clock frequencies as OPPs populated
    dynamically by the SCMI perf domain driver at probe time via the
    SCMI performance protocol.

Both domains must be listed under power-domains with their names
declared in power-domain-names.

Signed-off-by: Anjana Hari <anjana.hari@oss.qualcomm.com>
---
 .../bindings/mmc/qcom,nord-sdhci.yaml         | 89 +++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml

diff --git a/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
new file mode 100644
index 000000000000..883a607accb6
--- /dev/null
+++ b/Documentation/devicetree/bindings/mmc/qcom,nord-sdhci.yaml
@@ -0,0 +1,89 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/mmc/qcom,nord-sdhci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Nord SDHCI Controller
+
+maintainers:
+  - Anjana Hari <anjana.hari@oss.qualcomm.com>
+
+description:
+  SDHCI (SD Host Controller Interface) present on Qualcomm Nord SoC.
+  Clock and power resources are managed by firmware through an SCMI
+  server, so no clock entries are required in the device tree node.
+  This interface does not support command queuing (CQE/CQHCI).
+
+properties:
+  compatible:
+    const: qcom,nord-sdhci
+
+  reg:
+    maxItems: 1
+
+  reg-names:
+    items:
+      - const: hc
+
+  interrupts:
+    maxItems: 2
+
+  interrupt-names:
+    items:
+      - const: hc_irq
+      - const: pwr_irq
+
+  iommus:
+    maxItems: 1
+
+  dma-coherent: true
+
+  power-domains:
+    maxItems: 2
+
+  power-domain-names:
+    items:
+      - const: power
+      - const: perf
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - interrupts
+  - interrupt-names
+  - iommus
+  - dma-coherent
+  - power-domains
+  - power-domain-names
+
+allOf:
+  - $ref: sdhci-common.yaml#
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    mmc@b84000 {
+        compatible = "qcom,nord-sdhci";
+        reg = <0x000b84000 0x1000>;
+        reg-names = "hc";
+
+        interrupts = <GIC_SPI 261 IRQ_TYPE_LEVEL_HIGH>,
+                     <GIC_SPI 227 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "hc_irq", "pwr_irq";
+
+        bus-width = <4>;
+        no-sd;
+        no-mmc;
+        non-removable;
+
+        iommus = <&apps_smmu 0x1580 0x0>;
+        dma-coherent;
+
+        power-domains = <&scmi34_pd 0>, <&scmi34_dvfs 0>;
+        power-domain-names = "power", "perf";
+    };
-- 
2.34.1

