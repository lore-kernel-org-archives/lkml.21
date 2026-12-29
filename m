Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528078;
	b=nHw8qZjkKwJdUMgGrqfocfEGqYj7I4aKB9OLuoG0+WNjkNJJHPE1uNxQlmtes1rPlQuG
	 MdGW6/HV12B0JrjmnmfjSAWStrohNRqHVEwKnjtTyv6AJJaTPxeus7JQaZSXhN6h1GE3E
	 n5AsJKdsUgUz5361GpFCXwSDk/XxtTJzvYlI0sLu5LHYCJXAg2KHgw66L0ZhUWiq7pDxK
	 nsYhh0iZRXLs/n3Yo7ye1PMjwBr4hLfUfW7sHvwzBrc0Wq6AAj9FxNTwtxmVmtSkueY94
	 Zd5QF6pGtXoniT6n+Mwa/J/1u2hM7gbKPuuO4pCDTrHJojjnZhzrMXqz62nl/uEy0OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528078;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=924SAd4FKtA9JQeJ1+3a6Y5ikkCedTLY66tLq3vvWdw=;
	b=J8J++8NDFx6Dp+bWZg+iw6te2rsaREEbNE4Hh3KqwMEYllemRCtBcnzB3dp09KAPi/VF
	 fx/mblvJfhPFoFYlQXEK4ptAWGftn5RNZkTJEBiwJoAefj81pjmgqWQUG9A71SMp9cxlP
	 xbO30Vkh2dIoC/6O8PuAW07Qc0VUeeAtDkVRJjFbhgwh7hp5uITG3y0gw5DLJTm8EVpGs
	 du8Vf/N9rcOpyS7ve9ANSlF3rBfLOlEMQwk0ogj3Dtb/6jX0IX/d78rynYWvEVEpaiB/i
	 fsS8dRkVVpAg0kHNLOSpoyo8SbvZl/sbUC5bLLFNpc2HWrwBthBT/UhIfgAZnK7Jb9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXmcYoG8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOOU1kmN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384B5606A684
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 384B5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KXmcYoG8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GOOU1kmN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3neIi2974334
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:07:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	924SAd4FKtA9JQeJ1+3a6Y5ikkCedTLY66tLq3vvWdw=; b=KXmcYoG8r8nUBoLL
	lEVsUTvY++JP4YRa6Iy8H0F5MNGY6bwrtnAXY47Kmt+j54w1b6bulIOqeRap+ITy
	Z/gGpaTC2wpv3lESfMHjGIkpW2yf0VnPIRoUPCth0hQhocipVvKm0LsU0f87/uMa
	e4TSDUeqEiwJHszHtfPUQPdOxy+1wFI3hVCvWeY4EQIec7UM1vwFW2F3v6KVA5Qt
	GB/OqBWOh+XOydtNIX0hjS7L/ulGgKPtUa61aQq1HgY0j5421pAyMR3e0oRvwcIm
	AoBMhvOjbB6ArWizAFwUBOaxen9rAk7Iz0O9s/W16ZRVtfVU26S+7qgHb4LHWv8M
	xPQiAQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justraee2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:07:56 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e3b16ae735so4425312b3a.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528075; x=1799132875; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=924SAd4FKtA9JQeJ1+3a6Y5ikkCedTLY66tLq3vvWdw=;
        b=GOOU1kmNoI2+6C9pHQvoQShYV1Tay82ZELg3WVkZGUtP5i6wyKY+57w+P8fWE+hhRG
         QSULeUYAX0dIn7BVknP3892SJBKKO2H9ubjurTy2TNYWlBEokSbawUTpoqRM84kYWDrx
         xr47wAxDk3pgDkU1wbWfGj5MwnbONuHErk78GCoK5FVxkglIUdzTWpyWxqXlOV7JzFw1
         IEQGdmvDVz6yavzmp9Eu1AW8b8l0RiOFsoe634Fzyy4LD5weKYa8036MGqHEb5Nsz4R5
         JpZS1hYmsz4EGCGNlcfza0YR0vdfUqJfHFjnlCeMaNK6kaiJ3V6wrRrCiIbjdjJYm1AH
         qnaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528075; x=1799132875;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=924SAd4FKtA9JQeJ1+3a6Y5ikkCedTLY66tLq3vvWdw=;
        b=IL+McNhMlB0BSXe2UVGGNOmY4Nd61gv+SjsqEU4lNmMd5aMltNEP7XkqaPDSd8Hwos
         SCOJ2s0sa9bbn+HSUVSx0cgAqz48gYn/82Q82G8MDeTuawq6LN9IN9yaADTVYKi9T5RP
         fBeAIRHPXvLiL8HuTkxmb9aWm4eiNGz9ogzJB5jzUTQMzqcwwb3aGFDrF4JuvnHXjgCG
         /2B3E/7B4Y9g1cBLLnKM8oS+L5PhaZhCuQ7rQwD+gB+HyRUdEsMmqSXil6HmR55DmkpP
         IIG6VM48YnZVTqXEMD66pFT9NkAhygBq4NK7enfiGGBh4qa9uNF/UVmBF2WgSxwzKSsV
         /OWg==
X-Forwarded-Encrypted: i=1; AL+hErGoAHLTXldvGUYDR5c7EJuVdIz6/LFZAS25btwcxqimUOmGRFEP4oRrbe1owAKezoEHcNS1NA2cnpXdeqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXsYxPr7I0bAbyh0vZo0iFkOQ4RVm2Uk/3l6CZ0+qCogIwtz0o
	ThIpBfr1tz+0myzJ0gQGMpuYqkkhCJ0qfMxyXAI2iijGy5lHqoFsz5bGDHx1ex+JbCyA/7uq0+K
	wyag1pxalCowGACY1+W0twy2C+g5y2ofTa3qEumDKZrNOrXS/Av2vMVrc/WTJPhqDuyUJPp/bma
	Q=
X-Gm-Gg: AZFdTZcYtRZDQC1L9evuuEVQDTG6RHYJ8NOKq3cAQNWPq67Tc3IUo7g0Xw1AP6Hyti7
	0mxtkht5/89LHwtmivduv2GVSrtTDaBXJjfSP8cJxxy/faok34vt0JBYZ8rMW0wkrQLmmuJidMp
	7ThEyk9l29qn9zgf2unt9zL9NmiJTY/By1NR0Y3mSOmtNhoSRoxx9aUNcLl5kpHKuKzPrJ8OBP9
	R8PRvJB5aBO9cchTNRI2JYMXxn1ErZtnbrPWkMDCI6j+Q5kdH0hqWZfM4Y/xPGI5a20jKhtXQRY
	rQ1UcwCmSESzamyXM1h1kWBRTuX+uKtdPHQ7ZfrgV8tycR56YyF1b8zDJ+LSr0grDBwH7l5CpTU
	WWT/m2O9OIhdjxYHLYNY/Rhu0tfd+H0/2Toe8sPTruxNF70BkDemovYaCJivoIhDxlRitAIx3Mw
	f6Cv0mIVYIIBAdBK9z
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr14045863a91.20.1798528075175;
        Mon, 28 Dec 2026 23:07:55 -0800 (PST)
X-Received: by 2002:a17:90b:3c83:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3bbbb42112dmr14045851a91.20.1798528074650;
        Mon, 28 Dec 2026 23:07:54 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:07:54 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:19 +0530
Subject: [PATCH RFC v2 1/6] dt-bindings: firmware: qcom: Document TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-1-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX4KRrPuN21Dj+
 HoTW+EQLqTSheJ/DobARu+1y5hEmm4X1YP5nUMyu1JljmOGiYCSCOreFl3Oip0F+OM8Tdvl+l5y
 Mlsh5/X9UnhtQJBcXbxheEhX+sS0hD0=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b335c4c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=gEfo2CItAAAA:8 a=EUspDBNiAAAA:8 a=ll6eEwBeLtD6ROshoHEA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: DnYgoE_UfSJ7NTq2LCHxPUN8YebFWCBH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfXw2ZfndOoH89x
 NZoELVH5khlg97Y8wRZDvHljyZ/DzHUvhy/Cb0/7csfcwQmruPnoEKlnQImtd2h55H5Ae7ETlAp
 OnKB+rp3cpwZ2atwxOZKESjWErb5Xp0SagkxAZdUEveakOuHumxQ9I0x9gep1QWjq4yACv0dMDX
 ZAgw4Pau9+PCasfrS8FRNXOMVYw0jn/QxlLfe2KeC44gZjc+/8if/BBHNtka5IPKcOftCH9Djcc
 0AddIZBHDdLEalvsBN58KzGpMbUPt6TRrwbDF49Knl4OskcHbSvztHpxw0ZkWmntK2z3KEQtnUO
 dW/HVFzY+vbw7lR3jAVshsO9qS1mQmAZKKQcOX4WCoowvBWpjiaurCBSSNpCkW65AZT3s5I8Jg3
 6zDJytPqZHKUVy79K/G1HvLRnnGPzn2no/03BWkKJrt2vABjroT+uSC/fI6zsZQSRWDU/DiI0mB
 U2eFJ4Z0wKhhSDkIynA==
X-Proofpoint-GUID: DnYgoE_UfSJ7NTq2LCHxPUN8YebFWCBH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Qualcomm TrustZone firmware maintains a diagnostic log buffer whose
physical address is published through IMEM. Document the IMEM location
containing the diagnostic buffer address and the size of the
firmware-owned buffer.

This allows the operating system to locate the diagnostic buffer without
allocating or registering it.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 .../devicetree/bindings/firmware/qcom,tz-log.yaml  | 62 ++++++++++++++++++++++
 .../devicetree/bindings/sram/qcom,imem.yaml        |  3 ++
 Documentation/devicetree/bindings/sram/sram.yaml   |  3 ++
 3 files changed, 68 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml b/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml
new file mode 100644
index 000000000000..3055bd548cf6
--- /dev/null
+++ b/Documentation/devicetree/bindings/firmware/qcom,tz-log.yaml
@@ -0,0 +1,62 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/firmware/qcom,tz-log.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm TrustZone diagnostic log pointer
+
+maintainers:
+  - Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
+
+description: |
+  Qualcomm secure firmware publishes the physical address of its TrustZone
+  diagnostic buffer in a 64-bit little-endian word in IMEM. The diagnostic
+  buffer is owned and populated by secure firmware.
+
+  This node is a child of the IMEM SRAM node. It describes the pointer slot
+  and the size of the firmware-owned buffer it points to.
+
+properties:
+  $nodename:
+    pattern: "^tz-log@[0-9a-f]+$"
+
+  compatible:
+    const: qcom,tz-log
+
+  reg:
+    description: IMEM pointer slot, relative to the parent SRAM.
+    items:
+      - items:
+          - description: Offset within IMEM.
+          - const: 8
+
+  qcom,tz-log-size:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Size in bytes of the firmware-owned TZ diagnostic buffer.
+    minimum: 1
+
+required:
+  - compatible
+  - reg
+  - qcom,tz-log-size
+
+additionalProperties: false
+
+examples:
+  - |
+    sram@14680000 {
+        compatible = "qcom,kaanapali-imem", "mmio-sram", "simple-mfd";
+        reg = <0x14680000 0x1000>;
+        ranges = <0 0x14680000 0x1000>;
+        no-memory-wc;
+
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        tz-log@720 {
+            compatible = "qcom,tz-log";
+            reg = <0x720 0x8>;
+            qcom,tz-log-size = <0x3000>;
+        };
+    };
diff --git a/Documentation/devicetree/bindings/sram/qcom,imem.yaml b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
index 2f120376a8f4..e12c4fdd1d48 100644
--- a/Documentation/devicetree/bindings/sram/qcom,imem.yaml
+++ b/Documentation/devicetree/bindings/sram/qcom,imem.yaml
@@ -66,6 +66,9 @@ properties:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
 
 patternProperties:
+  "^tz-log@[0-9a-f]+$":
+    $ref: /schemas/firmware/qcom,tz-log.yaml#
+
   "^minidump-sram@[0-9a-f]+$":
     type: object
     description:
diff --git a/Documentation/devicetree/bindings/sram/sram.yaml b/Documentation/devicetree/bindings/sram/sram.yaml
index b09a70b3d576..09295306427f 100644
--- a/Documentation/devicetree/bindings/sram/sram.yaml
+++ b/Documentation/devicetree/bindings/sram/sram.yaml
@@ -75,6 +75,9 @@ properties:
     type: boolean
 
 patternProperties:
+  "^tz-log@[0-9a-f]+$":
+    $ref: /schemas/firmware/qcom,tz-log.yaml#
+
   "^([a-z0-9]+-)*sram(-section)?@[a-f0-9]+$":
     type: object
     description:

-- 
2.34.1

