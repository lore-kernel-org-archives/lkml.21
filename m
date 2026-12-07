Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666538;
	b=sR+huU4BZS/xpCF1JfPEzBDijD964Yl8f5BJb2DzfBqmZoB/sJSurrg0/8+uroGKyPqe
	 O9nVXDSda2pOicZ6zWB3qJF4OP1poFRQzkwRubpMbZv1xpw0muHe4lNruMe/lJM/OH1FI
	 BqU8uVYcVJ5vDPq6UURlqti8tPoSzhytqAKEj82AX73x8BDk3uaDN9+7p91Sj65y89hlL
	 HnUglp+fVMhrcKXWUb0nH8YzTTfco6EwzOEgARQ8Ewu0IqbYDqbjAMVpmuAvjFN3LDsfF
	 h3NaI4CBPRgN/DeL4SAy3VkFL5rRQGdJFVnPhUw/mdLh9aku7kSAuq7fyBj48WboXzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
	b=bXyzEpk+1Mfa7LgqtMV/GF857bksrQmtKXTCukbwPhfToeuFDLnptmI2H7XCDxBrEmhP
	 3x7+vhjzRq/SWlyUXFRbs21y3C+OCaKl7IntH0ZEOSUP5yCktz+ki72W9yyTkQP2PKw7m
	 6aovlGPgC0uT+mrRl0X05y+/W0I+J/gRZDhy+HQ0hoGJ0Yv3kIshrd98vjwzjZ4H1WoFc
	 mSsTAp6V9v0zNm9nfMovZDuH7Dd7VyuiFxmmldry74m9zJ6BG65eblUjGlviLBeBCAqW7
	 0RuNU6kiBi5J18NgrtpaLotCv3yId4TMjeQxn/3dEvMUDeE7vw8q72raTU+u5B8yceA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3Bxw1LZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BclQLD5d;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DEB606A33B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DEB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j3Bxw1LZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BclQLD5d
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV6ZF4165661
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 18:02:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=; b=j3Bxw1LZUHCKpDl1
	2iXFwCiGgWNM9to71BDqLCkKMcOkVlmh5lX0b5L64RF0Rit7E+nJTOHUyhKxlGbL
	lm7jyHOSxfSG2Rv9lRe25j9TV9UJyIZ0GPKe+e9zqxCbEmTqJG9Z4Ad04yXX0Pz+
	rklxIcVvPpRj7MTXWfXFLunIJPHNpGubrt9oFJm7xH5a0n365cbl9lMq6IwhQ8G+
	sWaRKdZ4TTA/692HXaM0NLZRXgp9uAMgk2TJ+Um20wKQlaJ4QN3simCyuntxRn8u
	UI7B9yT9JjFKFJvtZB0N8o4dcXIUjt+UHhDkQPjDv7CDAFGFcgX7UW5lJCg80CjQ
	unBqFA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e9eu6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 18:02:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso3206128a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666536; x=1797271336; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
        b=BclQLD5d8SRALMJfFmsYT45U5DW0Sh1arvmcQHVHzD4EvApFehLua277H8T8h0MiOX
         yXSwEWCAlGXWf5l2uRDZv/iw7XrOOj3AHOx5GmTMl7mMz7YRme4J9ZSW5z0yIT4rL0oD
         k7TR5SWEXJsxYnOHKR+WRJ4nUg6Uzq+Jf5NoWgTA1KK1hL8RxUcdOffM9Pu4TrHsiQNz
         6Rydhkz7s3aY4qTBXrNtGHNgPycoaI6dSu9PuYbRmzTeTpKRsKkS9QINSiLqPI73l/ta
         fiA4T7ETyKVslA2B0fFs9JX8YvKCqUyvr+nteZgWJ6oirypsGrVauBp0/HRz5LLot3Im
         TIiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666536; x=1797271336;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZSRy8e9K16aKWG1O52js63rmYXdAw814vrcbkdd4ld4=;
        b=q3Xiy3NQ0ybRBSag0Q90hA7ly5SzGaXVyV0jGYj56sSfzaV2NWQF4fNjsr6l7j3SSA
         sPVt1CEOLAE4THUu545pjdMuk5k9sO6C640zZzKDVuaZKHg8Lw0UudaEAqhDDbG1Zz2w
         9MtDphwHFkFDqBhdhDeM1z+GTwU3yNVaiO/3rg72a7GhjOtwh7mhMzCY5wkHGlWsqh7Y
         /HmQ1ygzY1dwMXSjypoTzxcrurk1V8AoY3p9RWrtx4IZ8mEQ0qUL67KvsIIJxanQuEiv
         y4DVc/yo6lQYGm6Zp8HwbtC5dWe1Yxx7ev/8JAFkngce0NwTPkUqdrzCBrtq8zKir71C
         fW/Q==
X-Forwarded-Encrypted: i=1; AL+hErGzD4r79P+0mxeJUK7FFwHpCBOj5A0veb6Qcjp4UVvw+zgaSCyWoG18c06iXKy8OjlYzGZx4q4iX6mxbm8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7XLm1k0yycnP+jShSxyZzLimBTBc+hDKZBB8EGU3jqTVhsdU+
	uVr/McytfddBNfWf8/5tZUDdwsO2KdODQ4UzwO3lmuRqT6QrxYb3mRv3/AkWsU5wE/GwGq4Sbo/
	oud2toqmkyK3oEYk/GTQzeiZ7VaUtCVnmWkIxn6L39uzoeM7pNBA2B3DR62xhtjWE4d4=
X-Gm-Gg: AZFdTZf242TS/aN8t569xRYHjLKv7rq2zKHFsLda/xl4/7Vf5nd0wKe2WC0oN8fs+B2
	u1XuEPVMK2IXwdm0pMUPWbWvdaqIZXTdkTB3c6FuR4PN2STRSSXr59bxHPgC9qS93TQYq83CqDa
	br59PjBGFuETYe2+38P43iDReNJEyuG2rwDwhs7cu5peHSs17ztG3VV6WZ0q2rtEDydFXiwEMlz
	hKXZi5SOA9dB4woiVk3lGAXHZgVcs/6yWQHFiChgEC3vmDIfmzM3a6wvVRRzPAw5Top7C/WTv7T
	Yd5S+ehYwG6YrB+a9FtnCiUM9YgcFP4ixSAxtIUcKVQo5GIJiw9WORbb/KMN5BAXptLr1V4yhhY
	tQWniDc7nuuo8SAN97XbePAh+mhNBwZvy0rNz/swQ8biO+Ybr9QC6m0rYiBGhznNqeFadyXPEA6
	O77XosEzdzPA==
X-Received: by 2002:a17:90b:280e:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b7e57fe582mr5106796a91.25.1796666536292;
        Mon, 07 Dec 2026 10:02:16 -0800 (PST)
X-Received: by 2002:a17:90b:280e:b0:3b7:e57f:da78 with SMTP id 98e67ed59e1d1-3b7e57fe582mr5106743a91.25.1796666535721;
        Mon, 07 Dec 2026 10:02:15 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:15 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:39 +0530
Subject: [PATCH v9 1/9] ASoC: dt-bindings: qcom: Add Shikra RX and VA macro
 codecs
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
Message-Id: <20261207-add_shikra_support-v9-1-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=2916;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=5utJkE2BiInX6PC06lJ4ZNS8ZlY2+uuBIKMGo/UOymY=;
 b=kQdS9yTwHfFkEzB/lwBK2Mq/Cxm5QoWqiBfgZH3uyg2kY32gJreZ9A8mPrIglfWorxQgXsN+X
 6ZiePJLauc/Ct/Q2XlDkKczpu/dYEOc6r2xgnRC67XR+cZIPQdzGdsX
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: emwpVd3_t0gnzgaI8_eCzWhqS1cyb8Ho
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16f4a9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=enWoqSm7ZukIuFDY9bkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfX3dnnBzjD564N
 r5CCe4msl/Bt455SwxS5Hkh2NB7y0/uUwEPcOuFY7LQfOuBsdsXDUkpaumcRjTmODaFvQYkTntX
 5RvC9OUbdmzdtc+Whw3Eum3EjzQBzSt/Bj8pTJEPt/98QLm/2sK851+jqaSp+1VzfBoEOTU42rT
 g0Z6iw6e5DG1rw0/gsWEEptUTX0ze2px6Umc5kLKVu4dfdwggm7rzGedrEX1W+BBag2NhUHmaaN
 8X5g4MSYIsgT6hM6A08rMsLMbmaoJu9jTWxwJkQx6VxIgBr1vgfwb1lnzp8VHckL7UCbpHSOn6I
 282+IqUik4w2Bj12U5ea5Fi7zx9krQEIIQHSQqm/0Q/Pi75HlPji9Sbq4BBaHAqsuULWj74oD2W
 Qs/B976b6G7bHh5j8NDrzjR0QFN4tmYafCyvmEYvCrkQx7hRGehHPqSJG9FpJcsUUIl5tSAtJy5
 XMKLSrjWiQFFLbXx+Jg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXzu8xTxUiddp7
 iu4sE5waAGpAAPE7ZYK+P2Lms/GTY3DQh03N4qu1PTH3liPA8jS/FnAmtSBysTsanb17qQJhrhg
 POZCDBCORGY0ihOBQrIFeTqUzJBO7RM=
X-Proofpoint-GUID: emwpVd3_t0gnzgaI8_eCzWhqS1cyb8Ho
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070061

Document compatibles for Qualcomm shikra rx and va macro codecs.
This SoC does not provide macro and dcodec clock so reflect that in
the bindings.

Shikra integrates LPASS codec version 4.0, which is not backwards
compatible with the already described compatibles.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 .../devicetree/bindings/sound/qcom,lpass-rx-macro.yaml  | 16 ++++++++++++++++
 .../devicetree/bindings/sound/qcom,lpass-va-macro.yaml  | 17 +++++++++++++++++
 2 files changed, 33 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index fc00ce1e739f..2c4792aa337c 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-rx-macro
+          - qcom,shikra-lpass-rx-macro
           - qcom,sm6115-lpass-rx-macro
           - qcom,sm8250-lpass-rx-macro
           - qcom,sm8450-lpass-rx-macro
@@ -148,6 +149,21 @@ allOf:
                 - const: macro
                 - const: fsgen
 
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,shikra-lpass-rx-macro
+    then:
+      properties:
+        clocks:
+          maxItems: 3
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+            - const: fsgen
+
 unevaluatedProperties: false
 
 examples:
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index 3f8d0b4cbde2..e11bd006557d 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -14,6 +14,7 @@ properties:
     oneOf:
       - enum:
           - qcom,sc7280-lpass-va-macro
+          - qcom,shikra-lpass-va-macro
           - qcom,sm6115-lpass-va-macro
           - qcom,sm8250-lpass-va-macro
           - qcom,sm8450-lpass-va-macro
@@ -174,6 +175,22 @@ allOf:
             - items:   # for ADSP bypass based platforms
                 - const: mclk
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,shikra-lpass-va-macro
+    then:
+      properties:
+        clocks:
+          minItems: 2
+          maxItems: 2
+        clock-names:
+          items:
+            - const: mclk
+            - const: npl
+
 unevaluatedProperties: false
 
 examples:

-- 
2.34.1

