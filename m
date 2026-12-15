Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345503;
	b=qOjvO560omsUtOoU1nkY+XXrFQWRMMrK2ob7AfhN5Uf/2ZZT8Ycn8u34XgDvu1d+DTsq
	 MNWqcAOnsvwQKNNYIDg9mjHDhPLpPmhOjsuxjLk04kdS6E65W06bsdbnutiJoT0knM7r4
	 flQwnwar/ay/WVdYJiO8SVWYO24dYmJZfm8cTT3U/U6wTuVb8bghq5WYIqT2zCx10UVrs
	 Ti0GED09TCZg6vn53jW8qF9VjI2R1zcDCghoDIQjOP4t5O8BhnMclfYayXIKKB1Ry6G9p
	 fhY0PqS0A9ePrT7rDXJxqJBpmjMNq1s9G1Ji6/RuV/QHbi19e6X1HRXF/0wWPTmOOsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345503;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
	b=5lz7MjFgCei9j5HMA8ZulTcU8YOZTA4NaukKrJ+ci8SQdDdgmRfZAtLz/Rf8NutAVrkr
	 FOtLKNUKe61o+hVQ4A5/VUbEkmFMj0DYH7QbwLLVz3P7uWzw5jFdGjsHu5caHgdTrSGmB
	 2C/c8+duHosm5Vo62ZkDcjjTrARV28WSFS9LlN/fdYT8genG9bl7zgNTXQoM4ste62NWv
	 YshMXXzBapbm//+ZFMey6kbHz8Cy71zCLOn/wbScCSC8zCndTown6WNMUbRXkdZG/C8c7
	 4/5VtfV7+pvNTI56AhrWcdwXpAzFhgm1KzM2rXL4JpTaIhEwV2ATMMPC/MfJn5EYsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dp1RZdCy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QR010xZY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AF5606A685
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4AF5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dp1RZdCy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QR010xZY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1dwf4090967
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=; b=Dp1RZdCymvtmAkbS
	JyZyzxskr3fc/11rbLpgSDEw343TjgR8DBGG9wFLCrUiqpw/KK0Sa97S7665m5JQ
	dt2BqfbrlnCvaHJGG/0kplLj5gCwtenoSRtVC59MB881SgkRDd9jb/y+3P8HLOK1
	BAVlMjnpi3n6AEXtS2FcqFmwHB/CGGbfOxgj0giFGXlblDRhRsUFI9SOeAZQ0oe9
	vSoTotkO2vstABQ4foejP77rg/QEFZpioWiRKRdUwc75QS5CnoBfpHR5mTT3WmIQ
	sPdVElqDBQMIyjTIjIPurRfsVqCsJMuXSI6U4F5trOpyFYY2GsSbcs1JPdTyA5x/
	5q04Hg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbus2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so862568a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:38:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345500; x=1797950300; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
        b=QR010xZY2E6OjXg36cMbtzLytjvzXOwc8deIEY3wJGaEAFc2vcvkJMBTamWBF/5dDS
         E11o/LlAIAAT3JLj5VEVgygrh1LpsZO3phzm0JugWuqYBUlM79AaKCodL97TR6CZwV8u
         MACkbpILfaoh1NroivTvfeVf1OyJpjNMwqIitQpUkSLmXoyHTx4Ml+o16EA14hhm16HG
         raidzppNNEKDiGGUVzXSJaZzaygneTjmIWOq3QvFbUOhmBbzTUYJlmUxbF8bUPs3y0KK
         bA4y9/ZOSr9M3E50pnNo0HZk7B1sxX/9PrcZofOh4NXeiAPa8WLwnDIlKtwPQAIdYUzc
         7hFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345500; x=1797950300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
        b=LHJRCSPDquQzCoR8qHjlXidR54a215jhUDzvZmWHBRcjeo/DfPmEpDxATee+FZZwJj
         lQ3eS+IMfjxgxBrFrbhlhjGQo9K/h6H+eSHzgwiI0hslC5+By8tx/lDSoTQnEkg9ksCA
         sQ+WUUPLq7DwN1jW7mMR7Ryktg9BSbH4JrF/poXY50OR8PZmdSmp5hjy4OzNSiDfF0nm
         uodcIIIp5tmtFaG7iDdQP4cdFHioNT0gm2AKUX05NoXa57f+XW6sW9+npX9/nvKpldoC
         40oHQeemcjLZl55qsv3hXa8bdQlmqnVFEWomBqpIvEfgn79djPgqBbYon5gXsLQC8s1y
         dJrw==
X-Forwarded-Encrypted: i=1; AL+hErG0JayOOl1HbvY7WpyeFAwoIBvI3F9s6yUCcOBEImQGVR+s12f8hICZ36WX/2rkeZmckFRCabGnc7mNQ2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaeNNPaI9QAlx/FestTxnreszhoMyRyACdWjxnjYH07+jhI4tY
	V9Z6BJfEoflbZ9wMpNjf1NluSBwPQfGRAvjFMOpn1JGP+C+S5IX3KD/yDOSuc4MrTBZVoFvez9F
	nMO3v8M61MJ2prYIToSBQvzjNC7uErfPk0lhaAwKqqgdONHJYk16OXjzynJVFyPoNGY8=
X-Gm-Gg: AZFdTZf9KjmuxkaGrhP1XTXvGBzp3fimHuqdFzlpKs9B3NZvipYjer/iVZKUP3KStK0
	VTYyG/2FpTEbyms4sZPXEdkvNkrGPuFB137SnkBGwk7uBdPXHH/Ul8eGDGH20osrgaXs3cKPhKW
	bUKzY3fsFdRqxO3wUO3Sq11U5YiH/GLOG6F3qosAGLdIIykdFkV8EQzLM/pks35pRVMjascq2N2
	vQvTp8jYwfhKNFjlJ3ySWkwm4Y6+BG95XwSPNREYkKnNegEFSsuCVdlJY95BOB9GPAqOBfDfaNl
	VvAEgT8ZKJrECzuMBQnKMjpZXXDZlUOlDdwDYNZ/EJyP/t9//ecR7O422fVEXxSv65pCVeX7rmv
	euDBjsl6z+VsT7viPYEfT32pkSLyTMe4AeUE9yDNyRThPB2Arexyqi0Cm0Px+AE6azkkwAv0eDm
	CIEhFkmcQP/I9HEw==
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id 98e67ed59e1d1-3b8ea012902mr7901240a91.58.1797345499478;
        Tue, 15 Dec 2026 06:38:19 -0800 (PST)
X-Received: by 2002:a17:90b:3f4c:b0:3a7:b260:9ced with SMTP id 98e67ed59e1d1-3b8ea012902mr7901215a91.58.1797345498967;
        Tue, 15 Dec 2026 06:38:18 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:18 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:51 +0530
Subject: [PATCH v8 3/7] dt-bindings: mfd: pm8008: Add mode constants for
 PM8010 regulators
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
Message-Id: <20261215-pm8010_i2c_support-v8-3-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=4011;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=BZZnulonnw1k5/rwt3ooYoprh2qPW2l/RTAB6g/GYqE=;
 b=htbD6dt6LhXlETFbm72NtR7mrKGOrm0Y+0tl0oGNC6La2kTekHrvoKRUM7MLZyVp3v/73XryG
 9UBbKFMiq7oCIAYkaa9pHBmPJN8/xV+XQapigcaWbb8rcgMuuiXnokx
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX8FsPYSjiNzlT
 0azkdt+Ab+Gl3zL4dCKIT3oa/B+47Ki7RZ6sgGJcYi4Zc6u9R0JrC0uRBDTUBe8cPkAmqbxf1AF
 eTHaHn+eOsbWJZPo0DTbCJu5jvVtzKk=
X-Proofpoint-ORIG-GUID: QqvCovY2-D2KBs7ClHcRKidJGxKjWS-A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX4e0yPJ82weNB
 fsWUO+XhMV1bg6a0RSrgWqhd5H7nCjn0qex0KbagjdFXgafcrHbXG/rYAjmHZ0QBG1LqFdX+JRt
 4f4GcHMEqwu39YRaH7NH4oFGgjPWWGEaPlwUTkWltlaNpabS2iXtBzxcBnOTWmmQi2w2c3qWIux
 NeitZzrgcHkL2q+K4Bx0F4eKSDubP3pRU9B7IiKo1ny0u5sA9PFkG2fby4qeBLzY+OSqArVhkSd
 eFwO5tstjB7LNQL3GD4mbxa50YpgDiIDUihsvinn8nImQMBui+0xOhG9b5hUAQYje546hYhJbc9
 Bk+vr0lCelZe6zvH/y2u5g+BQiOgDICGYIVK7nv1iWUu+70rfNWA/2u3lkJAg1Z6UqDXPYWoZRn
 KHjWHRAccsFlsEnuHu6/NiBxRXH8kw==
X-Proofpoint-GUID: QqvCovY2-D2KBs7ClHcRKidJGxKjWS-A
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2150dc cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=bbQwfC9MyMpofslKjxAA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0
 malwarescore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

Add macros for the raw mode values to be used by the PM8010
regulator-allowed-modes and regulator-initial-mode device tree
properties. Document the values in the binding and note that they
apply only to the I2C-connected PM8010 (qcom,pm8010-i2c), since
qcom,pm8010-rpmh-regulators uses a different set of mode constants.

Also constrain the regulator-allowed-modes and regulator-initial-mode
properties in the qcom,pm8008 binding to the values of these new macros.
Mode voting is supported in HW only for LDO1 and LDO2 of PM8010, so add
constraints to reflect this too.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 .../devicetree/bindings/mfd/qcom,pm8008.yaml       | 40 +++++++++++++++++++++-
 .../dt-bindings/regulator/qcom,pm8008-regulator.h  | 22 ++++++++++++
 2 files changed, 61 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 2701aa755f31..19db1cec4621 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -82,9 +82,32 @@ properties:
     type: object
     additionalProperties: false
     patternProperties:
-      "^ldo[1-7]$":
+      "^ldo[1-2]$":
         type: object
         $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes:
+            description:
+              Values are defined in
+              include/dt-bindings/regulator/qcom,pm8008-regulator.h. 0
+              selects PM8010_REGULATOR_MODE_LPM (low power mode) and 1
+              selects PM8010_REGULATOR_MODE_NPM (normal power mode).
+            items:
+              enum: [ 0, 1 ]
+          regulator-initial-mode:
+            description:
+              See regulator-allowed-modes above for the meaning of 0 and 1.
+            enum: [ 0, 1 ]
+        unevaluatedProperties: false
+
+      "^ldo[3-7]$":
+        type: object
+        $ref: /schemas/regulator/regulator.yaml#
+
+        properties:
+          regulator-allowed-modes: false
+          regulator-initial-mode: false
         unevaluatedProperties: false
 
 required:
@@ -103,6 +126,21 @@ required:
   - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,pm8008
+    then:
+      properties:
+        regulators:
+          patternProperties:
+            "^ldo[1-2]$":
+              properties:
+                regulator-allowed-modes: false
+                regulator-initial-mode: false
+
 additionalProperties: false
 
 examples:
diff --git a/include/dt-bindings/regulator/qcom,pm8008-regulator.h b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
new file mode 100644
index 000000000000..4b4b41c2a78a
--- /dev/null
+++ b/include/dt-bindings/regulator/qcom,pm8008-regulator.h
@@ -0,0 +1,22 @@
+/* SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause */
+/* Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries. */
+
+#ifndef __QCOM_PM8008_REGULATOR_H
+#define __QCOM_PM8008_REGULATOR_H
+
+/*
+ * These constants may be used to specify modes for the regulator-allowed-modes
+ * and regulator-initial-mode device tree properties of LDO1 and LDO2 on the
+ * I2C-connected PM8010 (compatible = "qcom,pm8010-i2c"). They do not apply to
+ * qcom,pm8010-rpmh-regulators, which uses the RPMH_REGULATOR_MODE_* constants
+ * from include/dt-bindings/regulator/qcom,rpmh-regulator.h instead.
+ *
+ * PM8010_REGULATOR_MODE_LPM: Low power mode in which a small load current
+ *				is allowed.
+ * PM8010_REGULATOR_MODE_NPM: Normal power mode in which the full rated
+ *				current of the LDO is allowed.
+ */
+#define PM8010_REGULATOR_MODE_LPM		0
+#define PM8010_REGULATOR_MODE_NPM		1
+
+#endif

-- 
2.43.0

