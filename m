Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343165;
	b=uUsmMmhdORRioJ/VQ43dvjbi2dn9gHPCiAuaovlopzJiB/ZWVRg0cmqrmsCScgZW38bq
	 BbqAF9OIK+gI+EugnifeWyPk3T2kIju+oxYm00NEYPPbmbzpSzPI6RLxA7b9Hvyu8gS5N
	 tSQXXa8m+9Xtd+7ghRHGRSHUqCkf+e3zQWZGtxlJEobrt4serkQIyb7xdsex5FMNtAJRv
	 Qfn2b1a6l0yDZm+edD6I+8Etv/3Ku6piA7hQVZ7Rz2G7Ob9jr9lhxZk02LeD5hlxPpJgP
	 aYYFR2NUy4viCJi5T9ui5I82hJrmuHW1hFpC8xV17ngi3ThjcCoZzqIlng7e/1rPbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343165;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
	b=Jd83rmiBOPBssSV8H97i6Q7wEzZv04807ZTeVkT//CHLzk3nYNScltDTfVKaZhzTaaUz
	 tnKv+7pEHJQopZ6TwDj0PCPhgHrSDIy/D3tPoXb2Ae0lOGi4GLEi4G9v4EKjeaCukb40c
	 1qKUbyGqGqjhIU3i3unYLXjcYHkxBNpjA9GnuRQhZHJ8vXHP8CvBcFDnt0OsWIDffIlYi
	 nBe6KUUWCD9uXgF3NdlLhfIp4TbhbWTr1dyFfkVJlTLs6ExFyvr66qu8gegwAnbijFRyG
	 SHkKS58nx2KXJtSwmvFW9qHzjI/Rufffe8sWnGF+u5YZNVv1jqQW9INLy1PLhmXs5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WBPT0cjw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZhaeLg+i;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C445606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C445606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WBPT0cjw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZhaeLg+i
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1WQY866882
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=; b=WBPT0cjwvxNMRgbT
	editdw+Na9a68T82v7CufOpKWSv03eG52h6NKQoVXMVeiwTTK/G3zSJ9jjgS0FkC
	atNFiZNeKwTHfC89DnYXHVUY0kQbcmZOWo+OHsixL3MDrifS7nBR0UJE+AX8JAxy
	/XfAF8BNOxSji8I0CUjpQWIkuPEiYnfgGFIo4haIRyAeQMZJJqB1+5oRPVdGQL0m
	4O68+FIIt6RiB9BwYI1midYgvWIt18I0SYKlDhNqib9DjNDwAhcxm3md7JoRm+yU
	cqJes2Pp1BMo0c14omTQfSOlsw2m5YFd74rmvidfZdgA/24B20uviz2zIIfJBoDx
	SPJECg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a60m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:24 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso775064a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343164; x=1797947964; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
        b=ZhaeLg+io2fMVtBeX+RJiJoV25UaYDcd/F5uJm7NCxXQ0HMqe0r9/tejvh3KwG19e4
         u8mIjMxbvW1+tishv0/yS4VuOL6e0ueTsS+fSf8KsAdRsYK4JUTZR+QOc5n5TGitpzKv
         b4zSAmXjyjB6mWXAvkjuLWFRcvNP1CLMGdHwSSamo/az/Hng/7ryEKze5Jwtd4ps3M+F
         Ovzdnmyu5C9OjZptRVqgi2Ob1VPEhEhBz6pxr9tfVgwfz+Aeoxb8gtaCEbDo3kyUUUAs
         20kyQ0oWeHztjDPZu+cwyNtr88yebY3RwDS/dKdoV3Ko0f9bVaT/0uhXSIK17OuBOgpY
         MqzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343164; x=1797947964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hFJbfHHVK0dGHk1TxeggrkrzbqyVZf88uYuPN3FrQtI=;
        b=BNoWHzvvpaOyU4PshEHulqO84p45sz5EZ1Xjay5SVzxFRqrbprTNOkqnALe/fVctkk
         +ml9R2bUQwLu+dqdxWIR8CbhW0cCevJzU9Om0PI2dAgmnJg/dEDXdZUvhxRWw4Zuculn
         zcraNeUI27h7LGIixLZnLvKKbO6U/H2XQrYG74w314Hxoq+vlUPNZdqrZcsuCTUb/fXx
         BXAEXrmBmAIzH2gCsraheB2QKZww3nztIh/3GFeitxkTeBd8PDV7eGDAKl2cD/YNTees
         SkBUvrLSC8Rkvmk1qG0RjUHuB+7YCzcDgCkJ4St9t/w/MwQq53UUUZA6PGtbnunK7k1S
         E11A==
X-Forwarded-Encrypted: i=1; AL+hErHxB/mV+NOk5Crz/gJ/jfl2DGPkz7E42U1KozHpOVltjBjhYOiMqPsXLeLvUKEWEgORlBdCKz3yh7Yx6aM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHss5lAhouNHyhrrQl02gfEn9EQMuU308ez4DwD69opVxj4a3ii
	Zg5I7fFblmeRaUmFXUF0rPoOGwwsjYPmyLzj/cyZuXQD6r1oDlbPkx5tXLiGBGgaJv+EJ2lvd22
	1VHgfFniC2iDGvRwHv+oohU3N3aoAFDtrGhDBPhWzlQuM4WF5ocZaOxWTzyHOWHrGxoc=
X-Gm-Gg: AZFdTZepnUZ0tSB31nsF0fe0yYfU5Vwcccr+f7A7UXyo+U44DD73SJzcdpIJrwQHygC
	ULx36mDWcS2zVQ/0lKSUNAs/LFPIyBcw+R1hjLIQj12UPykFTcVyVnMycoE0MMpQyrSsRj6PBu9
	6CG329G1nQ/XmUlaYr5Mghp10QIpgNNcKFr8mBh4McMNirMBFL3orjwNCY/2cI8BWW2N9qqzEps
	+10MRjELKZ5lvTQyEWP3B96X6PR4XYx15IcCL9K39HMjLSNeZIV9Bc58N5Xyb2CEh0SmAD1yS58
	7yTKKw0xc0EHnd5KB/PqMUEXmg1r0C55gpDRtUxCD5wAr4bITfvraIxG0SlLyuPAuTkXQSExLeD
	a+1rZ3qnW4AC2wmKCppUXazoYP4WkvYwSL3xK+JacTW1k1AOlKtZl0Z9P4c8iIOsG7l0BOcKeJL
	OX8yUXJCAp7EHC
X-Received: by 2002:a17:90a:e70c:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b8ea03471amr8567542a91.53.1797343163909;
        Tue, 15 Dec 2026 05:59:23 -0800 (PST)
X-Received: by 2002:a17:90a:e70c:b0:3b5:32db:117 with SMTP id 98e67ed59e1d1-3b8ea03471amr8567528a91.53.1797343163424;
        Tue, 15 Dec 2026 05:59:23 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:23 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:44 +0530
Subject: [PATCH v7 3/7] dt-bindings: mfd: pm8008: Add mode constants for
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
Message-Id: <20261215-pm8010_i2c_support-v7-3-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=4011;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=BZZnulonnw1k5/rwt3ooYoprh2qPW2l/RTAB6g/GYqE=;
 b=xsd323g2kQxkmOs/BgwThMkg09b9AqPoKg3zOZZfp/3v/MbxLsypwXIHEg1DNISuRi0ad2CZR
 skbuTHqqK7/BDjyq2cKp3Tdj2x6v8iQX2tmLk7r4jpkyxleBiGUTsu4
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6wekKTlcaeLJ
 GptjB9tNbNNNPFn56LzKtZ5zgtniMwipdUAOMnaDxIHO3ZmFQmoSXM9zxN+jzHckp1P6wl8EGV1
 fsF4JN1sPFcUezW/bH8js0IlbpdSNATCsNtPH2Fzz+XDpKTCTh5dRjnoGktl3iJP6UvYlJ1Ddb8
 K90fY/ervNpVh+uZt76+Z9ilsojHSVv3kKKz4S2ZjL9FVW73bFpRAqQVVdW/Gt5MTclEZi7/7we
 MXsQ3iGSjHKQvGKgHt8R2oIr9aGLvMus2JHktVrqB26wn5olXnG3VcmIhKp7ntWf3TC+IafVjyu
 fuPn7JaICXKohFeV71d8Q8Hef6FVTCU3FYMTnG1LD6QP2iZFXHc9Pf48i93hxxBrNDYpIb604LY
 A+/tDONk70K2V/lCJWWoxHTZFweqeT9f2xPrsgBRVcEyb9+/w7VBes6n2+7V5qhfOIaxRJ3PamM
 GT8kvk4rA+gpwSKd99Q==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2147bc cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=bbQwfC9MyMpofslKjxAA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX9+3kGv3yM+W/
 9MU0oewdzpZfXY3pKtraFGPVbQl+IDndkMn/T3X2WsaMj4ywRaz+q+VjKWcP9idf9nmXm/kTfni
 hWn9yjiBjeQR1vQHJ+K70/cr6KEV+88=
X-Proofpoint-ORIG-GUID: oOSqwMvlWtUtM5nr2wd4uELWTAYxEdn5
X-Proofpoint-GUID: oOSqwMvlWtUtM5nr2wd4uELWTAYxEdn5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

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

