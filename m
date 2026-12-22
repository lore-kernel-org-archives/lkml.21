Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954509;
	b=gsWGddcp/+tCDJlbdbD4eQF3EO18d6CGCbrgMxT4h/rt6iofqYDvvvovzC4S7gR2SNUj
	 c7oAbCBORtw/gxHd40FhNl4Al3+04TvbfVm8pr1FzQDkVIWHmV5M35silfbrz9GKI+wRx
	 T7Hkuf+DRmqwHIdefcvjRH2KfNckOx2bwome8LJcI7k5QW2U3JQmfZsDfb9CMhZZY+l9w
	 f9YqVjXGrKiHbhXB9NIGnFi1vy0S69LWViJfWEpEKSGOSGOoqtyXQKWNtnrRdEtZviOAe
	 PZ7KM8zlrpzo759/eTS/iPl/aVayh0DFR5uNhXxd1vIdYcMEGUW+kTsXrc5UrSobthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
	b=qDKDK6WiAFIwL4UrTBTguh+LjM/yLfIGmJ4ngOhNgmluFYuwVKFAMaQlMVKOHf2yzUTq
	 Tw/Asue/NuTe+kspwF3XDKbHZ25mailVkxbAYwEHJnZQvdmMJ9OfqMpKNU+C0RDJa7Rw7
	 8ljCm2+Zx605aPp0uSYwhbR1TwcASuNvEBNOGaPyxa43c+pHOMN1HdFh9/veP7yMH+0qF
	 I0wgLkKsgUDuE0DzsvfqL0dBr79ZK5WZ65plX/Fs+/286mN3DM2ZXkPelxeFOP7qQFnoy
	 56ErulxfWl32egrd/QlLjY+ld10N6zlPqP5b8vAXkfmkxzMHsZ2w7EG3os4DaOZ20Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l34IYHHk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZTFEeEK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD5C606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD5C606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l34IYHHk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bZTFEeEK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6Qvj3584610
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=; b=l34IYHHkIl97bplr
	8BX6UREywj3bnS2w1lymomMJHqI5vKp2sZ1E6ZKHtDr6HQJhB2ZbPeq+/fEeXagR
	CB4TowFI3Gd8HIfRjJwNf+/bMNGo/HUXDZSlhx+atdYv3RpJtc2lSXHQYD6e/gE0
	oiCXtg1Yx11OL0sdsfTF7s1Jx3piOLg2XEH63r8oJbzXUssjaxcW/rT5nCmWPKxM
	mYYndGk0Kr8L9EnJHwukD4GJvAe8wZDpwxNxJ7zSZmW3SIwBnWEJ+MN1GM9CDBPL
	b72Nun9OANeFEmpdL2lG4yqX65KpAJ2nOP8hnSwlKFkakPrd7GK1LanRSkZlYGfK
	DuyQtw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb053p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 15:48:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95275a70b81so228768785a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 07:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954507; x=1798559307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
        b=bZTFEeEKDzcwOyiuanyqqKqZkXYpCMbyNEggEuH1Bj2Xo1k0pY4oVSimMkR13l95Wn
         qVi98JXx9z6ZmAcYgB4WZETavN8Ga82+Jo1nO+rjmdkKK1Q7aXm0o9TecEj7UVuiB8Ic
         HEcT2A8F8uLB+oYwhSa4YYg/z4lww9mR4VZsmpMgY6JWlsSX9FE1deq8ol35nbySSVqk
         D/EQT6bZ3KYrFDct/9RaHJKJO5ady6jSyhv9xDEg9C/wFVNdClRmPREV+k/pYsoN1sPw
         ayMp2OMHpewXCCZGpVjPyoIGqmv2FhW2x4g1wHIb0r99zm0HEY5lDUU9zI1J92h6bOFW
         uWaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954507; x=1798559307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W4p6bEHJV/mHl0j87vd70m8rrHfdqfW+BAa2MrjxpFE=;
        b=2VuLVz1UxoT1DVRg75dYe733BAn8kJJaAw8M/yZ+pnK6yRSFPpBn4GbPxSwNYilv1O
         4i8myAam9Q+RUU5R9Pi+ZbmOPfZWV/CFnekRkdwPpvMGva+KCTzfiSpiV8PwKYUdXs9/
         AP2GpA9jLgYeRZmzTCqNu8FheO5q5uwMphjGPdfspNHWXwhvVHVp0wAfWc7R1c/K9A8O
         YswBmxghsEuHKU7b4u2bl9G8VlVuayhgwmB2ovIvCiVp6oZZYf7AwHi5VwQ5+JCPalRY
         OXiB6zlMcszOV/Sc2LvhWunGPkX7JHLBJG2+5b5pw2coo2gEVmBzuygkMiFMst9HTJZU
         Pllg==
X-Forwarded-Encrypted: i=1; AL+hErGisJ26/F1GBDdQQZdfbIizHFdQ6k4F371d+tPEniR0NtyJ5PeEqDQscanxyVofsZoWUvAXfYnT6R2BkpU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbhFVVFAtB9bbsXdyysA89wpF/8N2Tkyv2MiKs5KnaGUYxpSOA
	1Ai/+48GDFVJ4mQaaqoy2vmrWzmdGiqSiEiJ1dvfdpL6maLTZ4oTQZoj/SGNZ8SbX+tZiwQ5Cat
	J3InHxCzN39CDw19RFeg9gi/srvxn+w5ac6yzg32O8y+IEaAPkJSvLyxgv1vWMWpAMQI=
X-Gm-Gg: AZFdTZclSkiWP2JrP2nY3Gx7JW09vUneWDtc6xCfhsuil3W6hzEwjRFnbk+LQw6hbiY
	gI3F0mt4QQxvct/3lb6AKvrWsWlhZaKB8FK9Jb9M7Vh3yby1aO7wElNC6L/nMpOJWdxQM0VRUCG
	/YPaneB21LC/vpjgvXwwrXA3/JHmR03mdDym5s4Wd/S1eDAk0a19/ez720gU7kLY0RJn8GSv7Dj
	+Lstj+GR8uDeWli5gSR4oN+g+nAAv/cC4VEX1839rKpR+M/tRTJUCXu49DgFwA7hcAJ2hrW94yy
	yPusKGdPtyXjJT6jbQARE191eq3JNASTrcm9fqpqA/yIlDPTj4CcVMfmG738or8gmAOj626z1Nd
	UyM8CuBQk3g6iAmduGZvTIBdPxbr37qnLXq9mjM8yQ9EQsTc+suYF6gOhRUvbygmRbwT0Y6jK03
	gw7hCE+2LLzUNgnCAKx9BNU9Nal5lxtZADQOlXzUyNcJ5GuOfAehhEeDN74NG6ftVGoLA1/32vB
	eNUTIqz3SJ+PQ==
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr706216385a.24.1797954507181;
        Tue, 22 Dec 2026 07:48:27 -0800 (PST)
X-Received: by 2002:a05:620a:3707:b0:954:9c09:1c56 with SMTP id af79cd13be357-955a225819amr706208185a.24.1797954506534;
        Tue, 22 Dec 2026 07:48:26 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:25 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:21 +0100
Subject: [PATCH v15 1/8] dt-bindings: media: qcom: Add CAMSS Offline
 Processing Engine (OPE)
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
Message-Id: <20261222-camss-isp-ope-v15-1-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: UujyVJz2FXQJvQJ1kKyL6TWeFCBXlv4u
X-Proofpoint-ORIG-GUID: UujyVJz2FXQJvQJ1kKyL6TWeFCBXlv4u
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX4XYFWNf2JUUW
 SsMPmgJVUAqZNbLqjZUOFE7WLj/xf4Obw5MJBk/GcWKlTgFX8Y0IoHRtSnmdmR2jObSSQerN66T
 TTU/I7xfWV6p4IiqDRP6n9dKpQRAwoQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX5EZXxX60Gmwl
 1kBL5HGgwNLrucnxqKQnCcFbUcH6CS45wPPZK13rnCKlCYKdTRCrra6TQ7tnq/LQuCgGopvs45C
 PioWfU2aFjvu7SH8458oBkeEp8U4UV3N9brI34zj6+lTBaHac3OD0H4DLEDx9ImYXlxgICUMOzZ
 6/GwbWesvQq9ODrg4WSYCWu0UFskvZhlRNNm3odP/W95eAxIs89g657qXIVBA/bfrA3Op0e8o28
 6g4/fbBn9PESnhjloxmj4nzOVzE5DSDUqcZOaeIvlF5TtdHfzshzU0HuRAfyEczi+IFzJSwE+CD
 Eqga6/AIyqm51vzoguF9jHAk/m7wak3jSNnnLTh4ojj7ntzIVGprsYpTAhaGSTzSwDChBWB0KBG
 DayjAdHFll1PeQFUP0Dfg4kMjlIzHZm10TAfaoLbzcqbEMzdktC/f9A1DwZReUw8TSIb+ufx0CU
 admdZmuiASAfvLHx1aA==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a9bcb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=l64rWm3OqFMOLA4dSg0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220046

Add Devicetree binding documentation for the Qualcomm Camera Subsystem
Offline Processing Engine (OPE) found on platforms such as Agatti.
The OPE is a memory-to-memory image processing block which operates
on frames read from and written back to system memory.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../bindings/media/qcom,qcm2290-camss-ope.yaml     | 151 +++++++++++++++++++++
 1 file changed, 151 insertions(+)

diff --git a/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
new file mode 100644
index 000000000000..97d37c06b0a5
--- /dev/null
+++ b/Documentation/devicetree/bindings/media/qcom,qcm2290-camss-ope.yaml
@@ -0,0 +1,151 @@
+# SPDX-License-Identifier: (GPL-2.0 OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/media/qcom,qcm2290-camss-ope.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Camera Subsystem Offline Processing Engine
+
+maintainers:
+  - Loic Poulain <loic.poulain@oss.qualcomm.com>
+
+description:
+  The Qualcomm Camera Subsystem (CAMSS) Offline Processing Engine (OPE)
+  is a memory-to-memory image processing block. It supports a range of
+  pixel-processing operations such as scaling, cropping, gain adjustments,
+  white-balancing, and various format conversions. The OPE does not
+  interface directly with image sensors, instead, it processes frames
+  sourced from and written back to system memory.
+
+properties:
+  compatible:
+    const: qcom,qcm2290-camss-ope
+
+  reg:
+    maxItems: 6
+
+  reg-names:
+    items:
+      - const: cdm
+      - const: top
+      - const: qos
+      - const: pipeline
+      - const: bus_read
+      - const: bus_write
+
+  clocks:
+    maxItems: 5
+
+  clock-names:
+    items:
+      - const: axi
+      - const: core
+      - const: iface
+      - const: nrt
+      - const: top
+
+  interrupts:
+    maxItems: 1
+
+  interconnects:
+    maxItems: 2
+
+  interconnect-names:
+    items:
+      - const: config
+      - const: data
+
+  iommus:
+    minItems: 2
+    items:
+      - description: OPE read (fetch engine) port.
+      - description: OPE write (write engine) port.
+      - description: Optional OPE CDM (Configuration DMA engine) port.
+
+  operating-points-v2: true
+
+  opp-table:
+    type: object
+
+  power-domains:
+    items:
+      - description: GDSC CAMSS Block, Global Distributed Switch Controller.
+      - description: CX power domain.
+
+  power-domain-names:
+    items:
+      - const: camss
+      - const: cx
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - interrupts
+  - interconnects
+  - interconnect-names
+  - iommus
+  - power-domains
+  - power-domain-names
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-qcm2290.h>
+    #include <dt-bindings/interconnect/qcom,qcm2290.h>
+    #include <dt-bindings/interconnect/qcom,rpm-icc.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/power/qcom-rpmpd.h>
+
+    camss_ope: isp@5c42000 {
+        compatible = "qcom,qcm2290-camss-ope";
+
+        reg = <0x5c42000 0x400>,
+              <0x5c42400 0x200>,
+              <0x5c42600 0x200>,
+              <0x5c42800 0x4400>,
+              <0x5c46c00 0x190>,
+              <0x5c46d90 0xa00>;
+        reg-names = "cdm", "top", "qos", "pipeline",
+                    "bus_read", "bus_write";
+
+        clocks = <&gcc GCC_CAMSS_AXI_CLK>,
+                 <&gcc GCC_CAMSS_OPE_CLK>,
+                 <&gcc GCC_CAMSS_OPE_AHB_CLK>,
+                 <&gcc GCC_CAMSS_NRT_AXI_CLK>,
+                 <&gcc GCC_CAMSS_TOP_AHB_CLK>;
+        clock-names = "axi", "core", "iface", "nrt", "top";
+
+        interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING>;
+
+        interconnects = <&bimc MASTER_APPSS_PROC RPM_ACTIVE_TAG
+                         &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+                        <&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+                         &bimc SLAVE_EBI1 RPM_ALWAYS_TAG>;
+        interconnect-names = "config", "data";
+
+        iommus = <&apps_smmu 0x820 0x0>,
+                 <&apps_smmu 0x840 0x0>;
+
+        operating-points-v2 = <&ope_opp_table>;
+        power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+                         <&rpmpd QCM2290_VDDCX>;
+        power-domain-names = "camss", "cx";
+
+        ope_opp_table: opp-table {
+            compatible = "operating-points-v2";
+
+            opp-200000000 {
+                opp-hz = /bits/ 64 <200000000>;
+                required-opps = <&rpmpd_opp_svs>;
+            };
+
+            opp-465000000 {
+                opp-hz = /bits/ 64 <465000000>;
+                required-opps = <&rpmpd_opp_nom>;
+            };
+        };
+    };

-- 
2.53.0

