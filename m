Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709948;
	b=1uhHTFYemPb9vMTyHNjjwM8JaWMFIpCGY/W4hHDYR1S6sCf70xIuvDcEM7kFWfKIises
	 YzrZ0bGp/7Hnt8wPGI3J1qFv4eCyJprh6YqgKo1GUfSvx/JTuBaTqFved/rSXxL4ae974
	 byT1qpfq+FYpLLVmWi5LqaQVD2uRUOl/bRlxN2jfw+OvnNTX+Wh7z59taXpUy/WgE4shM
	 vNKjWTlYfPxvmtB8J9dbDdYxehcrukdCCHHuCfK2UTfUMtXu0JGfoRNZdCNF2TmeF1p4y
	 Ui9DviEncBX4Gvd2czjWYxrlyCjfYKKyE9VaE8a7/vwbEDFINHADqKDTyH1j6Gsd0Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
	b=e9RZ26iNT5Y3XKw0dALoTHeNMStmGm5xpklhNyDK8weEecA/47Pw9TJdRASzt4MZmfD2
	 BTnZ9xmAMc3ksgMafJbfC7AJB/EmoxuY8LL7BslmgIbXY6WjuWNlHxtp/HKoyzi8ZEBSm
	 rs/XwtsahGkb7yrTEJs9gHI13Gg//fshyPu5xG9M/LkMJkrdHqtFNyUIOXOFrQoeVa0Cw
	 0sUuDjh6Yzoi3KJS+TWgE6kjFm2cyBmZ3nivmG4NgL611bcAwjKLcJcJG3WKNqfxJ/C7V
	 YXimrCNeESx8jusT1boGvK1XLaU16H1Tl60K9q358IXtG8eu2LVjCIkp7/h+rBpaYLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQayC8dg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whx09Mu7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F55606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94F55606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KQayC8dg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Whx09Mu7
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9V0Ye3828207
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=; b=KQayC8dgttoKTq68
	8sbUycZ2goB705xkbFUgtN08tY+ohdsdDMWX/7xop4r2GSeUtAYi8Pjh97vvJQvk
	5QwIpJ/52hv94OKwNaE56PYpYLr7hLNbzBROfBngkUW8HPNlctY2J6DTeB/fNW14
	Esbci/XYpwjZ7ullTrHJbiZsx9wlY365YuTqF3pH8yGyrheWhXOeekzNr8kn7wzU
	C32AEsvirjK8PWMSjCfjrvwpqyAo0IRT4IAYt2U4JYAI/v+ZijsuRa2EX9cwzIwk
	UDtnyUD0v6JvMc1JZQcPka7SVdMUb9pWNzpE9aZ+lKSU+nUqIGCkm250EyMUUqs/
	HQ2vZA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40x3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:39:06 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so6635878a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:39:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709946; x=1799314746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
        b=Whx09Mu7MDs/T2OKGPiwoPRFtLYUDwWPRZ3kfrOTBYqRG8S7R7qFKbrz1lYvwGuFrU
         CaOjtCPJB1oOMW8W6SqAKUoNlRMxCqgg+UFv+fMv6GtV/jey42KeXewK2eH5ddkjICB8
         eZYpTQxLR4X73vRANPQtItzb/BOtINHnhewUkTEk7wATG+PJJY0qb5foeSg7JUm4DpGD
         3A9V9g2UH5+B7e2BhSF3ouTPJwXqUKf9iIq5ePV12iPZ5i/orOiSKnQT6zFbck8a1VpP
         djQ8Oaal9TG8E9zg2t4F2/IdiHIRZtVS+fiiKfUDez98rIAdJR4w8BY/YCWVTgOTscrR
         sang==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709946; x=1799314746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bs0uvoL9qxEh/yauHQp9V2eQnoUB+vidpV3xDVTsA/k=;
        b=BqSUTpfxVWaV+uYfDwPt6aY/lQ7Fx0eAKR5E4A5vfYgxq0R0yahELQlVv5NdfgHj0R
         0uyxA4x6umhQTMkTvxmfDss7LkosgsG4AhILwgTwJCeLxHeHtT3WdX0f5FHde8+TvpI8
         4AjmTlqGhQdX3w1B1O+tJhH7TlffbMR6wJ3pOzsscnH3xzh7Rs/OUGVBACOKZNKsOWLH
         9dHDvCkYNMXy6lSxJLVh4YXYeBxhouy8zSsTMPOMlVp6TmyW4V37fJoRiGMpqW7+z9bo
         V43trS84qm+/RwrMu4tXrrqMhSqUJ9+g40PQYmPwWZ1ZBOBOkvdvlUgnqZhEm3/9PSqw
         xd5g==
X-Forwarded-Encrypted: i=1; AL+hErEDish9Okrt4Y0y/TYyhnu0loLkPlOCkBj6WU3J17pqNClh6JxBxi1dPyQjBtXJL0mwMIyNyv0K4mCXeQ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUwqwCHPddq5jxjp+sIXHE5vpx+4y+a2ESSC3FiRaRTnrc0uHE
	rIL4PVMYXt6zdd1ulQav60rGikctjJUJKg3nNhwp4uhZ5U+5C6szQeJMo7xUxpUG6dByYFGW162
	AgYWd/Z3Nahz517O7BLyLK8bVYwHmKUoZzvPnf86NCvrQSI9Mh6qB4bfUzdrka41alNM=
X-Gm-Gg: AZFdTZesWp1tmWD+S9Ox0aZflR6qMD6S+BLo38FjG9Us+BEPXc50rFiBk3BOqvl9oED
	jFGj8+MRhT1zy0n/6yDTw51UJomLV8OziPiv4jbjneF/YcUuyMMuzRVdSMq62d1qgsVBQ3Ki/jh
	4EKMNnnltVP6QQdBYSawxh76ermzQLkl5n1LHKLd3NJS66BdtynU5sCi3ew/UyqpgUV4MKaD563
	nwZjmiFaM2TALsWM8M3TXQjo+S4L64fzTDJE/omAccj5mFFogwWnm42AbHOZIj+yrzIM+3wDmb+
	HJCofsr4RCTi6XYtIKSaY0+VJ7hbo/Z3kiWlUjQwuqN/WQEGGrxf0P+7qJSnPaJ8kjKFKH/6OhD
	mEZBWpt3espqYA1tdYtv9XYPCuM6X0MH5f+tOFGij39xlgL93VDAEHBYUPMQ+slNQ92/HprCowH
	JWUlg=
X-Received: by 2002:a17:90b:2807:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3bbbb0e7e82mr20778456a91.14.1798709946011;
        Thu, 31 Dec 2026 01:39:06 -0800 (PST)
X-Received: by 2002:a17:90b:2807:b0:3b9:c50c:d7bf with SMTP id 98e67ed59e1d1-3bbbb0e7e82mr20778449a91.14.1798709945501;
        Thu, 31 Dec 2026 01:39:05 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:39:05 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:39 +0530
Subject: [PATCH v3 09/10] dt-bindings: iio: adc: Add support for QCOM PMIC5
 Gen4 ADC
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
Message-Id: <20261231-pmic5_gen4_adc-v3-9-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=2717;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=T2EnCyCYHKduIypc4TrVpzAgZHp4BiGeR/r1P9QK8ls=;
 b=fmfigDzbDnGc7smHPEHzMy2/CAtFQS01/ndPdFnNTGSh7xqWLjeCHXYE7sXunzsOsHmKOAcfW
 DEL3Cx9q4KbCKuCfPXFRd+TSrDFCHrDnCweAXuKlX2PFnWykTawHCeI
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX3WzCFX3kBVC8
 rydj3jC8eMFF/sMXhkdFiK7FgqT+CWFVxD9XMX1yDUs7s1PJ+C/EF+TMrsdDBwYlMxnr9Qr10aJ
 nlJy9yA2CuQuaPVqvpw4ckkoG1/YPc4=
X-Proofpoint-GUID: bhFPdTIBuk7fEyHJ-UtdXj6n70qEVzfp
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b3622ba cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=r-B89w4kQ6UFD_XIchQA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfXygfiGOMs8dyi
 y9Ubys7cb1YmaC6NgkXAxUugIPu65+AWbx2xlSClZNeMCwv5/85Rgtb5fJc+RTQ3TSf7eTppLJS
 YkuwoPLVkwvoqtp4nveLlLlcWvYG0T4dcjr6qY4SHbZIpM6NR6lx93xYVI8VEU/IRo3SabYbdV2
 JwS6HylS9UVMbiqrmVsqc5M4DOzd5x6YNwRWk3wQKpOLOQMu4AlQL9+rO3eYcDI8/iCCRG7F032
 eUlifz0quFND4pf4pEyVTM3wjQNqxwJadTMO3uatyYuwz7yxnAOto835NzGSxEc3cM/Bpgpet77
 VgRLxS1kq+aaR4QsSnvZCcmoqCm6Itf26IJbSHjWCH93+RK63zDQUhGEjYUHDiK0oKrJTomYPNR
 vH992J7m4wwzWd0IGQmi70K2+tSIBmjUjZsqjonmk9ypiN6DciH2uHfaUFzMwWWT4c8ooNtXfBW
 miBm99A46w6wNF1t22g==
X-Proofpoint-ORIG-GUID: bhFPdTIBuk7fEyHJ-UtdXj6n70qEVzfp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310038

At present, support is present for Gen4 ADC channels under a master PMIC
with Gen3 ADC. Add a compatible string "qcom,spmi-adc5-gen4" to support a
master PMIC with Gen4 ADC. ADC channels under such a device can be
considered to be of type Gen4 ADC by default.

To support any exceptions (Gen3 ADC channels under a Gen4 master), add the
"qcom,adc5-gen3" ADC channel property, analogous to "qcom,adc5-gen4", to
indicate that a channel is of type Gen3 ADC.

Add constraints to ensure that "qcom,adc5-gen4" and "qcom,adc5-gen3"
channel properties are only valid if the top-level compatible string is
of the opposite type. A channel without either of these properties can be
assumed to be of the same type indicated by the master PMIC's compatible
string.

Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 .../bindings/iio/adc/qcom,spmi-adc5-gen3.yaml      | 39 +++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
index baa1e5d76e1f..cb161a234a54 100644
--- a/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/qcom,spmi-adc5-gen3.yaml
@@ -21,9 +21,14 @@ description: |
   All boards using a particular (SOC + master PMIC) combination will have the
   same number of ADC SDAMs supported on that PMIC.
 
+  PMIC5 Gen4 ADC is similar to Gen3 ADC, with some differences such as
+  improved ratiometric conversion resolution.
+
 properties:
   compatible:
-    const: qcom,spmi-adc5-gen3
+    enum:
+      - qcom,spmi-adc5-gen3
+      - qcom,spmi-adc5-gen4
 
   reg:
     items:
@@ -92,6 +97,38 @@ patternProperties:
           handled correctly.
         type: boolean
 
+      qcom,adc5-gen3:
+        description:
+          Indicates channel is of type ADC5 Gen3. This is needed in cases where
+          the master PMIC has a Gen4 ADC peripheral, but some of the other PMICs
+          under it have Gen3 ADC peripherals.
+        type: boolean
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,spmi-adc5-gen4
+
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            qcom,adc5-gen4: false
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,spmi-adc5-gen3
+
+    then:
+      patternProperties:
+        "^channel@[0-9a-f]+$":
+          properties:
+            qcom,adc5-gen3: false
+
 required:
   - compatible
   - reg

-- 
2.43.0

