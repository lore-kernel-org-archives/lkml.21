Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423957;
	b=wMFHI/r02sTWrrPf6ulAJdxXl68/4lCrxVIROFL+cBP2TraU8PDdDoekrGXDtHGXsbCy
	 jMeKc75xD55n6QDfrSPLtc2TtGsNq0Vv5esWJyM+TEQTAze61n3yAD+r5JXLPVMfFVZu2
	 px2VNeqRL6kZoZZL1lQTEqeRdDem8TFisgSJpVLazxmiY7ketlCrlYi+M1vsvWhyVn+M7
	 CI/fzT61pjTGMUAagd4ar15SuRKwOtbibxOB36TB6shYlCekZ7lXiQtW1IaOxzx9bKP2F
	 0NjM6M0K2wyHBfcihOuIz26TNNOrUFt2eVklMfxsDNvdhzsXd4bL4RHrmXGna3ehYHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423957;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
	b=OUxGPlMcpRJPMvl9jyeKFX4IsmL6gwazWOJEKurLTds4jJrv1dxDMR9rPqIfMafdecY1
	 148yGQxDsFlLmIz1ENXqJ6o0Q30CuLH7LFv/nhH1K7U/nFclwZ3lSLaFgX4uEU/lBZjEt
	 DiHQjJ3IAuI11xc7j7SwwFCwYVS+VwHactOxntzKqIjZkx18Cvjw9rNo4igXV6lspJUtc
	 FK9a7p2ti1bWsN5VpzZRNNwUPIvV6n69aR0tF0TP/xZJKMTz8CwpZk1lKq7CnK54ZQxm3
	 ZeAmlTGkFzpN0/8NwgKdBMLLIf3ptsnNk+8izfZbrk0K8VAde7oh8pxrbhrfCjL6eXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLEYjK3A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll1dgr7n;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 545B8606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 545B8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DLEYjK3A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ll1dgr7n
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbgc4900176
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:25:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=; b=DLEYjK3ALCZzWrRZ
	CoiqnMVVLd94NkmS/4nJnQkfKzD9tz3ee2PLHvtxXdMy7R8qYh9gmy2IZw21Vd8B
	+gxWLxJo4WN6qikV76v0x/ZtOg3FefvyLmMW1k2xJ2V4ORA3eD01YuOwl64TEmsX
	T9mEdzgnpfAP+CUzeMtvmtQ9FLNviQM2fDJmSJePgMaPw7AIr/JTIs1lYiaWAgtP
	WT/088/IagXsE1XpeRrCRRH5GuAXabTuN33J0aMY2kkmGYDkK4iiyNarh//r2g/x
	VvEDFyC0FzTsTLt4VAceRHdK52KwIK6l7tsM3/pL4/j+FWio7Lln0rCM6eXGXzR+
	pfst+w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1sskx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 12:25:55 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so2605075a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 04:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423954; x=1798028754; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
        b=Ll1dgr7n4gqDA6LRQ0kL4AZIMWQ1zmPILnaSXRXYETTdIkCmLQOp9TqLjWBrIxfO5Q
         9CcbhZLCQcZVJ2/HJRjtJrp61CO62GtNt939NyIcEFDRqr11etJlYL6M7zhep4jAu7mR
         mpUt7iwIx9cCCjVhTSm0HCaxeU57lzZWnfhM6Zxsqm3cBPa+EYVLVc2LsYe8pocIdu5q
         V5GfR1CmLHtaHhFPCin9+b8X/x/lqUHAxd8G07P81AFXTDvxyPnkqMaB+iiTQDB4FkpA
         Ajdg2k/xSdLeyw7qG5mBMJZeVpSWgVjBXnGUbDOfb6/cwsZIid0QIije3ShxMS51N+A7
         wS5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423954; x=1798028754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S9lw1fSh+r0g9mQdOlKlVujQoeNoMi9yL8Ckzn/DoVk=;
        b=D2KxtxMErxYDASayJZECz1u+y73GTk0sEv3lsNoBQjHCp7FxBm4ClxEQ2ZN2Xe8Ols
         ka/tBXX7b8tH6f5nDLkJEA0Zol/GEx7r9Uj8khlf15pFF8uDSAPXJCCaJo9pQRne2eVE
         ZDXhfVj7vDOA3ObsXH9A0LifR6fWpZG22dcUKaJq+1K8waQXpyuqN0ACFZ70IJUOdFjY
         YOWvgqY/RoRnbfiH8OPfIt4yEnDt/mDyfuDAeZITSmZ6nsD3Cw8JOFZIEPFWFU93dqe5
         sc+KNqbvvth06FlSmvjlT9PRr9TLodu8zFKmtAmKHosGeRHnWBN/r4Q9G9QUTxtigChy
         xscg==
X-Forwarded-Encrypted: i=1; AL+hErHlfSJc4KlE9QDEjOcXIL7FOdEDVTWinnS90r/S2B5dKOQf2Q70158ItofTOAuXKBE0zJ2yk+O+pIw4/B0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqXdlUqZrug3b14J1Wf+srTOJu7e2wV9L1SkN9FWWiYRdLvY8+
	6M0KRrWTS6U048IGRTgkpYkX5Dd2TUk+HWUCj5nco8UeASod+6JO7niVd2jHIy92MujOIm8MfzE
	Y6YDRhUfdBMP/9SF8l8rG63qVi/Kl25hv4WAqrWp9++IK7F7aRWkMtolUIbgh6FClTUc=
X-Gm-Gg: AZFdTZdDnw2+Sdgz3hQ2d1A2mU48SADj6damEnCxESrQDzP3Nv6zTWj645RsHLe+bos
	Q3R0WS/vyjx/jqI+P03C/dIvJY9W5JfqFeFPO27WvkPWdK80GMNvVyINYiEZwZgb8YBurTEaUQ6
	byRGbShRO93+PPlD2pxt0uHRWV/dKJYqPITa5QWFcHAiWrb9HoIc2r8zsggFFBqEgz6sN0kFvd0
	28EfceBn9pMX97PNoTS3lrgdWyWN2kRfrzpHIb54XrEYsnWtHII5hucb70gap4DZR4UBNVnImLw
	0iZ5l6+nlQhPJVpr0+/J0Ky0YhD48t/30bJw6GxFblIJOzNcJhKRT80gdor/PuTOcDNjNI9MlYX
	ERqdrxEuogHbZrScIb55adPLi1tLNubEDOB/D1MsrWZ0fOB/J3XZR2rzq263I0rHsqtwa0vIp7M
	Vubk04hAWsNpRnE7I=
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b9460723b1mr2542767a91.39.1797423954089;
        Wed, 16 Dec 2026 04:25:54 -0800 (PST)
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id 98e67ed59e1d1-3b9460723b1mr2542730a91.39.1797423953579;
        Wed, 16 Dec 2026 04:25:53 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:53 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:36 +0530
Subject: [PATCH v3 01/10] dt-bindings: ptp: Document the TSCSS on Qualcomm
 SA8775P and QCS8300 SoCs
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-tscss-v3-1-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX4k4+Si/v9E9n
 GnErRD9Ps+LiRfsnIdqVoG06tB3l4SgKttJ+MJQKBn6WL896r78LuKKeXDTgZ+CIMvjeeCFA+uN
 Jsc/PLXQtVLHr2uyuLd3YqrGkNEKMhdXYXXqlRntPIdfaoaxmXmYSfgR2q5O+aABnZ/vwn6aq+X
 RK26oHlkXW/ndLaL7KzHhme8vPYmL4QyfphTgLzBw+V9HjfmL3YiKUoQbuaVXRapiGLdaE4J3En
 ooSOagOiEZiJw+IdtF6TZLyCotJa/H0T/I3JFMJf26ytpYELNXhnoO2yR5+yAEvFwTa7VCA5nJz
 AKnt8ORNY/YqHCOzN2Dak3+yLGfdFc4wiOPIx2kiX299S94zQWKOaUvB/kCZpkDZ8By3ZiNBOsq
 frSPH6iWtPlHGRTIfxqmXQXH3L1qlCEtKdFDqVRnmlQoqES+h/7KvHlH2Upp8mgDKLyIMlsy2+S
 nMVAEyEF+mcfq18y28Q==
X-Proofpoint-ORIG-GUID: FL7JCUmlGJkp7l7i9NrP7MMfFDE77lN4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXxqgCE35+iNgj
 Ju6LrkDd6B55QZWmsHMVwtgaTU2NJIFci4oHNBQf/i3Zlgs2qRFu38crwqIMXJzm5ZV/uwxmyoW
 Hhjw4UlJiy5VbAWoT8YhebT6byVswoQ=
X-Proofpoint-GUID: FL7JCUmlGJkp7l7i9NrP7MMfFDE77lN4
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b228353 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=mcFP9djfoIsIUEB4waUA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
on Qualcomm SA8775P and QCS8300 SoCs.

TSCSS is a time synchronization subsystem composed of two main blocks:
Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
provides a continuously running counter used for timekeeping, while the
ETU captures timestamps for external hardware event triggers.

Introduce qcom,tscss.yaml to hold the properties and constraints common
to all Qualcomm TSCSS bindings, referenced from the per-SoC schemas via
$ref, so that later SoC additions do not need to duplicate them.

Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 .../bindings/ptp/qcom,sa8775p-tscss.yaml           | 97 ++++++++++++++++++++++
 .../devicetree/bindings/ptp/qcom,tscss.yaml        | 78 +++++++++++++++++
 2 files changed, 175 insertions(+)

diff --git a/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
new file mode 100644
index 000000000000..a0e50bf43f7f
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,sa8775p-tscss.yaml
@@ -0,0 +1,97 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,sa8775p-tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Timestamp Counter Subsystem (TSCSS) on Qualcomm SA8775P and QCS8300
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+allOf:
+  - $ref: qcom,tscss.yaml#
+
+properties:
+  compatible:
+    oneOf:
+      - const: qcom,sa8775p-tscss
+      - items:
+          - const: qcom,qcs8300-tscss
+          - const: qcom,sa8775p-tscss
+
+  reg:
+    items:
+      - description: TSC register region.
+      - description: ETU register region.
+
+  reg-names:
+    items:
+      - const: tsc
+      - const: etu
+
+  interrupts:
+    items:
+      - description:
+          Summary interrupt raised based on an external event for any
+          of the ETU slices.
+
+  interrupt-names:
+    items:
+      - const: etu_summary
+
+  pinctrl-names:
+    minItems: 1
+    maxItems: 16
+
+  qcom,etu-slice:
+    minItems: 1
+    maxItems: 16
+
+  qcom,etu-event-sel:
+    minItems: 1
+    maxItems: 16
+
+required:
+  - compatible
+  - reg
+  - reg-names
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,sa8775p-gcc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    soc {
+      #address-cells = <2>;
+      #size-cells = <2>;
+
+      ptp@1c80000 {
+        compatible = "qcom,sa8775p-tscss";
+        reg = <0x0 0x01c80000 0x0 0x2000>,
+              <0x0 0x01c90000 0x0 0x10000>;
+        reg-names = "tsc", "etu";
+
+        clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+                 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+                 <&gcc GCC_TSCSS_ETU_CLK>;
+        clock-names = "ahb", "cntr", "etu";
+
+        assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+        assigned-clock-rates = <15625000>;
+
+        interrupts = <GIC_SPI 766 IRQ_TYPE_LEVEL_HIGH>;
+        interrupt-names = "etu_summary";
+
+        pinctrl-0 = <&cci_timer0>;
+        pinctrl-1 = <&cci_timer1>;
+        pinctrl-names = "slice1", "slice2";
+
+        qcom,etu-slice = <1 2>;
+        qcom,etu-event-sel = <1 2>;
+      };
+    };
+...
diff --git a/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml
new file mode 100644
index 000000000000..50b5e54f3db0
--- /dev/null
+++ b/Documentation/devicetree/bindings/ptp/qcom,tscss.yaml
@@ -0,0 +1,78 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/ptp/qcom,tscss.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Timestamp Counter Subsystem (TSCSS) Common Properties
+
+maintainers:
+  - Imran Shaik <imran.shaik@oss.qualcomm.com>
+  - Taniya Das <taniya.das@oss.qualcomm.com>
+
+description: |
+  Qualcomm TSCSS is a time synchronization hardware IP consisting of two
+  sub-blocks - the Timestamp Counter (TSC) and the Event Timestamp Unit
+  (ETU). The TSC and ETU are exposed through separate register regions.
+
+  The TSC block is a timestamp generator that maintains a running counter
+  used for system timekeeping, and is functional with just the AHB and
+  counter clocks.
+
+  The ETU block captures TSC timestamps for external hardware events. Each
+  ETU slice binds a slice number to an external event selector. Whether a
+  board wires up any ETU slice depends on the vendor; interrupts,
+  interrupt-names, pinctrl-names, qcom,etu-slice and qcom,etu-event-sel
+  only apply once a slice is connected.
+
+properties:
+  clocks:
+    items:
+      - description: TSC AHB configuration clock.
+      - description: TSC global counter clock.
+      - description: TSC ETU clock.
+
+  clock-names:
+    items:
+      - const: ahb
+      - const: cntr
+      - const: etu
+
+  pinctrl-names:
+    minItems: 1
+    maxItems: 32
+    items:
+      pattern: "^slice[0-9]+$"
+
+  qcom,etu-slice:
+    description:
+      ETU slice number for each entry in interrupts, interrupt-names,
+      pinctrl-<n>, pinctrl-names and qcom,etu-event-sel.
+    minItems: 1
+    maxItems: 32
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+
+  qcom,etu-event-sel:
+    description:
+      External event selection value for each ETU slice listed in
+      qcom,etu-slice.
+    minItems: 1
+    maxItems: 32
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+
+required:
+  - clocks
+  - clock-names
+
+allOf:
+  - if:
+      required:
+        - qcom,etu-slice
+    then:
+      required:
+        - interrupts
+        - interrupt-names
+        - qcom,etu-event-sel
+
+additionalProperties: true
+...

-- 
2.34.1

