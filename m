Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621818;
	b=GPKAblcYRuEFecfjOKcXo+sAvTPp/UV28nM5ob/aN1Na3lhkKbAuVqinFydNjUQCz9TO
	 ftUn3voff2YMgiEeETVw33Pk1TH5Y/2A1OTSS1Rb9EG3jnxTatJHSTpWacJ2IdW3xMsjS
	 L8KDhpBZtHQERw12TrCTjwkCjcJzesa1HTpQVTqgGciQRSQxy3zpDMwc9DIDrG4BHAKab
	 FvfrPf2wc5qTiC8UKBFf+TXNCpaEYBBNJT9aRx/4PCyv0O8Djb8IC2M6p0PRs6LP2U36R
	 cQUqBWI064vztx5dZZextnSar6OQJwknJjtYYNSo4v885/QTDmaXlaE/56YywuFmvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tc+80MybJLGOt69ny0N/bQdJKYQGCpP4VNraSOl7PwI=;
	b=yoXp5ba3Isn5yEOFE0fa5tTR03t9AiE1iVhe9mj6I8T4Hkub89U55yGl/xook1Ig32mW
	 6u6KhyGNpOCTiyDhaqqNdlO2SLY2aJWfl1tiUxVVRHRtrxB+dEB8ehcn9yN8OKI7Grxqg
	 nlpg0r03ltzPNBmxcBDaLqT6B/XJGNZMIrIe4xSoPuwnMIWph1e9YlIZ796w41NROd6U+
	 XJ2d8Q0w7yUuaSXXl0fBi5TA6WfUTSQMCqhIv3YBzc4EMlULxvziCy7fmTXo54txKqOYX
	 YZzL+Vhc4T+UP0nX4MHTjLkJVS3Qg83gYJKR+lv+Y/sejj/ZukWxYRomcF65ps0C9gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjp0fFrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQukjomR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A04E606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A04E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gjp0fFrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gQukjomR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aPAK1325516
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Tc+80MybJLGOt69ny0N/bQdJKYQGCpP4VNraSOl7PwI=; b=gjp0fFrGGIa7uAoN
	4DBbITSkmNDgBmtFil69r+rffnN8Od4bWz4l8naD5hLH+f8smyH2X6Y3c7KR+4cD
	htiXv7GwOrFpOVzEan8iu1KUk9Jl5AJX23J0c12YDikvjLymc1aBfu8lsRwVGL2g
	VZsfgcadJPYd1+CFiYOhTpqIlGtRpzzr06mBlV3Cx2pR50eOMftmnb7zYqtTVu5e
	4wxHLbG7wsmHnPeIZaKF8ihy4bvUT30ufQhhWuScMq5lghzEpkpRfiKfAmSVudjV
	tpz1fWybWgwx2YyBLraA+riwkLNK5s79pPQJHcPHiIsXVlwPXr5KbCG2Ewq9PXSI
	FiDtPA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm26bb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:17 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7e7a760e0so24915335ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621816; x=1799226616; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tc+80MybJLGOt69ny0N/bQdJKYQGCpP4VNraSOl7PwI=;
        b=gQukjomRF+wm1Qmn/aVQDx5iZ9Ttd4b/KxJjdWCUvBrgcEWQkXvIiB1Q56vNT0AaID
         67IKNW4zbBJyC8m6c+zQw++QuXS1xYnpLVLHrJqFIIaqaVvRcnnDF/J5V9xrsWOgOvG5
         TghN9VqRP4LKl3TVLSVmZ3cUa2ga3QTzyMCKBx1/brjWgvSbbbohRJqNOEh38mLl7y0S
         zVgVbH/TKCnknT7uw3zuvh2NZsZZ73zTiY40Y6yyIxoRbfXvrbLA+1sYtlWzpQP7mnmx
         dsJXO54xz1zTW0FbEcRElmoksFfDVpbuLuJ36noeWwbCAAShLDOVrnH7wGKlnaKZvpQG
         sHSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621816; x=1799226616;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tc+80MybJLGOt69ny0N/bQdJKYQGCpP4VNraSOl7PwI=;
        b=fMhFVwjANOWKSGjBzkNk+ULi/kyUqqnr8TOF/OWZxpAyftsCAPXLRmJ6zC/cDDRoqC
         vtHqyVbfhxz9eq80vpjFGmUIcPmhbjVPOs6shDNIPff142dLD/9FxsZ1c/Vrr06UaW/D
         Q3YZHuNRG1CqGK5uBVd0Qpzry2prS9SOg9BpJO8nZg58IAUvD1ySD1wRDYpHRKYal8Qs
         22Izz5XIuLdX3dfauayJNCBMBzZ0coQuM/mx/6dazuc9WjXZchCr7fvwbtixDe8QX+GI
         k/bUW1B3EMHHM6UDwAZAQ/kLAFaRtEXRcbnk9Njyqyzy1JsbWltkO17Vr/2ZVCuFTjFj
         f85A==
X-Forwarded-Encrypted: i=1; AL+hErG9dBAin8kbBLQcaZmehE8of5SjnMSbYJ44URUh2A7J9l/sm03DdpS1HGmcfQZXWia4UCULl1zy31/dIyw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHa53Hz6SxELPCrPbYfeBjQ7gS7w8AfmsOcCX6IkKocgTQRs5J2
	e4tbQQxbmVwBz9gZZ4+plXbC7XfJrjtimU53g57xce1BmykjIX2UaU/UUoPj4kNwcSepKhda2Om
	9GEzffpru8kCe63E1CjI9pgi4eakW/2Uenlvx5IS4oB4kNhu67gix1BhpdWtX5Hea+IY=
X-Gm-Gg: AZFdTZdkKG+Qg/JaG7ZVfngnKyXOcbGo+Z9FQ3Z4c+PmxZ2XJ8/dj4agBh97eZCmz6s
	NDJuvdDTLWyHyui7SS32g/N5SijE5MNjz2xUULQc4bJZCzzTOi0n+DV9N7quu/Xn0pdP+AL0NGR
	DzYJ01BNfDS8LGTXvemgRMpfXeBVMNMDe8Fjr9uN/kYa+Bch7gCVBWkLVS3F2TKKN1CzkWTi/ds
	BnytUKlJYPL8mEGovvTXfYngd7zYX8ukget/xozwgDePA+HvpS+9s/vPhInuBG4inxdgxjOTyXJ
	zoWaXYCRBF4HQ4dP25ufFUkluz/TiCAq97a2v8PIdTIoN0jUX5zsD/ZtvYByyEsPRbxo70e0LAp
	UhpMFAPk3UklANleWVweLELgVMWfvsu8udHH9Bikrvf4d9WtBz8Sat/+uFX4XUmn2IVKXNqg4kQ
	PK+iJYUzhz/GiEFg==
X-Received: by 2002:a17:902:ef4e:b0:2f7:6f9a:34f3 with SMTP id d9443c01a7336-2f771d44023mr180007785ad.3.1798621815967;
        Wed, 30 Dec 2026 01:10:15 -0800 (PST)
X-Received: by 2002:a17:902:ef4e:b0:2f7:6f9a:34f3 with SMTP id d9443c01a7336-2f771d44023mr180007595ad.3.1798621815397;
        Wed, 30 Dec 2026 01:10:15 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:15 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:45 +0530
Subject: [PATCH v11 3/8] dt-bindings: mfd: pm8008: Add mode constants for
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
Message-Id: <20261230-pm8010_i2c_support-v11-3-39427d57d98d@oss.qualcomm.com>
References: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
In-Reply-To: <20261230-pm8010_i2c_support-v11-0-39427d57d98d@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=4084;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=xxy7EspLcl+W0XmW1WcA1OdRcUJbHiCpc3z3QZsWrLg=;
 b=vObN6Ahe0LGAnAXpgwV+qJykhuJ32k2VIwWcLUkgBxQBzsQ38U/PQDFmt1PHqU36FFUdEqC0l
 B0EC0Wr7yaiA19ToMevRr5lwlp+fa30laqT6ANm7Ctl+hi8ypXtm8dI
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX8jWGH9fG0jmO
 SV1c1BMRUyrNzb54ZJm1TuiCGluPfxFij4v78YpmvXwTZ99TL0OYD+abDYQh3z7C48CTUJfFkNO
 OmUxcEpl2t4fnqvM4gqUxgcZ32MgSwQ=
X-Proofpoint-ORIG-GUID: hTNEYAqHd9GcDs28MZxe-xzvtZENHTct
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34ca79 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=yNR6ONQkNle-ALBSLl0A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: hTNEYAqHd9GcDs28MZxe-xzvtZENHTct
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXwuTWipgMl/SP
 A6ygwDk7hBqPIRAUtXkxCMq4yPo5wug73nLYZgwMFqFv4ejViLdIKuTnMPNGxXHUCUoZ985ql+m
 TuN6t2rucbuZXczYSa0r7W8/OYjTgtAKv+GKbYzl5C7bXXCdttF1xEJFVXmhlkp5HhKMoqtezSR
 C2JELOUQMUt7bdfBPYDSvelmkOmX50n/41HHINqSK+dPqsJ7ZFpnS/lKAQdcY5KUkeh7q2rYVP3
 EP81o+jKliegRL5ra9icTGBqJBE+Pj2btb4WWAYe8x6nf+dDNKsBAj0c148aQPAw4aYzJsE7BaH
 4NMKJwzhamsv3p6wMl3KZyHzPBcDYDoN3IykvghnL0m2/tTfemfYkDfpjN3n0Zll5IoJybZQr6G
 g806OvjDgvjfHlaCdHbf0eRLhWwpjOg01m/tnnki4mVe5dNz2q63f8o9h4VDLBp3uKqdJKKzVLs
 MSrOg2x5ly0SUfJvlag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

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
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

