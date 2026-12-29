Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548141;
	b=Q+YDZbBwYC92HRQs2kDpuScDn8T07jPcQO9J7sUhh0DvCDn253lOR+9EgJyaK43FoXol
	 VGrTOr4QZKi9P8l34lHZZzB97tVbGJAAVSvaFiFP/wxSRkYFPgYExmtmRFoGLVYI+538b
	 sK3jwa0IrOxGvL0g9X3qyIKXcUpiSWUFrhm0y7pT6/rA3QEG7Omby+V7VmBkhBKs+RYD5
	 zAIyKwfvPQs60oBRRRIbZScd6H/eVYAzGiwmRUDTEaVbKPEejhIb9WfoO6h7WQw5Ahs5B
	 kefJ/MKzTo4ig53z5CfRZjEhL/QP50Q7NU+zo4r6kwG7d5n6tqT1MjbNKM/+pahmq9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
	b=C/JmJhpxv8Ou1HHMKwNsKJmPugVSUS9qNhcQgBS2r6d0HvFY60IxUjclZu9B0k4jc4rb
	 eyrQnpto797O/GDkoYqca3YgZeWX9z7wRXewH5LzkorC6hRB/0PnNPfmJiYfpcLPqGIOl
	 HiLiZDDgs8m6T7/fCS0wR3cnRD9eXM1kkeXPzNAwNog05i7sv93bjvPPdaeXNmgEIcEgL
	 e0ddD3WqbIQuYttplZC6uwMi9B12NMEWoIAmwAqgj3idLEQIgsu0yBfE2kjjomK/1SaIG
	 +npncWJf3pg1Kcr0xLoU7xjBnqbZQUjE13CIyQdYY2TPfkDl4LX9zY5jJjvFgYqXmXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S57TOqsq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeQSzbLC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CB1606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CB1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S57TOqsq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YeQSzbLC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBlIK4835897
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=; b=S57TOqsqz4ZitrQi
	sZt4rCb6xC7EB2fU7fAgnrxCuKih2v3NQ/GWqEXiBt4wWJ9NQotGTe5sDAfEEtDn
	mdWOmldNYHQ8UYt9BgyVS6rwmfatz7MoczXIi/B0w6duhHz0gZg92z+v8YNzUNac
	RsXZ3qy2C1UIrbAi1iqCoUQN+LuVSaM8Bnkn0LDNBCgEYbhi7boRRnRqWNBDR7P9
	ymKWUapmcNxbohMJga1Z51wbzQ7/4rjVgzJP3NX+V14sKomywc3SkUAQct8pqTDt
	TbU8Mgnb54xSvJXIKIsROhStU5J/NuXXRrEC25C4P+2WaRbMGG6rXHqepq8G21Po
	V+jdKw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs2xg7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:20 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc6cd56a05so2878210a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548140; x=1799152940; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
        b=YeQSzbLCpY/tNMe0wH4r7+aQVTvUyXqe+Cg8MVPMdh0/O+tXjtGXejjuvNh2JBbZBb
         4w+k3lW2GTUPnqohveRvWMxlumFjUvUsDba6bhDgBuwfyjQ79HV+dyVJWtc9o7nNxhQO
         47PnqxmVcco34J9t0dLifpL0ffCAUpHzT5HG2+wDA5Sv2oaXxb2QewKZcNa2fdm4Gk0I
         r8QrAvIPaB+D2g9d6kkhxBSDwkoQEmyjUKu/vjQv43lRHWSbBwV61wCE80ryIWNIMT0i
         wCRyniYcYNFqkY+oNrsEccKGscBGavcqWAkxeGjlKOUaG2o8g/PvNlF4DvjTgsydGepg
         qZBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548140; x=1799152940;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PXcKmdqXXDo/IYpz8BZ/4hEC/ihnkzrFWPEVTrUbP2c=;
        b=t1F1bLJd6fSnNmGn5rwG01Ywd+V206BfdRp8vNH0NDOMO+dMPD8FjdWTqa7uFfMigD
         stVEEkhlk7+AYOAijMoQOybWNI9yyk+1oOtWAIUPYlOe0NHswbosLXinSaTt4DDxhtrO
         k+q7FmULWPXSw7Vx3RcjocoGBg+pEbRWqiUa9H+JBjH5LI9GPFSSMbtpuMi1E0JTQL3q
         Cy5CUlZOuzHang0ictct0mQkx6bMeDa7viW8fxOQq6HoB5WHzsR8EvxWuqPwddlVSaSk
         f1oA6UQj1f56PdZy84Qi9T5zsxntFnz/wA2a9ORgKsAVzD/TE5vxRiEIr7oEPrtL9y9S
         5VAw==
X-Forwarded-Encrypted: i=1; AL+hErGpOR6I7Jo5Fc9hOOflTDbMwk4VzsjiK+er3f1sb7QowQDug4OREX9WPe7dI/CW20JRYZ7Ow0fvJ000PBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/dbCYDEl1HByYiNI5//5M9yuo3J9txI/sDHYropQcBizjoUqE
	tOUDcpqARMYdRMjEMHOMR3++MiV9N8Int54dN+M4J6C1wabGm/r4xas5AWfDQ8IVy8a5mdHnL9D
	ub+RYJ3mLnKHq75rA0qmk+PUUGKi0kQXqYRatHv54fKDcf3tmjuZy8zAxs5I5yf5j9QgJxgjXXI
	Q=
X-Gm-Gg: AZFdTZcPJ04D+tata+GvAjge329RJcgMjHS27ooxD0ovvlWt8ZSFZQY+Z/BPUGJGg2o
	XpciphnbVX9XyjTwa7j6iw8LBJSedqe0M9fIa2VI3PwdWllEQu81YJAFlyMHzMJTxV6xzPSyVWW
	lv+hDIeQF3ZTZWX0p0iS50tbOP5eqD0NAFv7R3mAZX66VzXhpi94xeGONP7vxoxfbB/JcBaBCVZ
	EC29Bn9v8rEEImRFKVZ0XoBoqzm0+AWIF+6y7GoDDyDsdX8v8kPNj5RrV0//ZoYZVhTOZclnhS0
	0YX8TGfznZON+Tg1OikiULXq+nhOkhr0KVY+6tBlBpVDbDZ0ADxdE3CwxuofDsWCGGtIetBxdNd
	RN9XQTyv/vGHlE173z4QUVu2NBnjwx0QM5/v8i7PZzbmFwSJR8/k3FyDHmW+oXxDxkOMEv9HUit
	TT/wVtVZ36moZpGA==
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr11508267a91.30.1798548140002;
        Tue, 29 Dec 2026 04:42:20 -0800 (PST)
X-Received: by 2002:a17:90b:578b:b0:3bc:2859:d807 with SMTP id 98e67ed59e1d1-3bc2859db53mr11508235a91.30.1798548139265;
        Tue, 29 Dec 2026 04:42:19 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:18 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:32 +0530
Subject: [PATCH v10 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
 conditional on LDO1/LDO2 use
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261229-pm8010_i2c_support-v10-8-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=1690;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=zujWA82LHDgkrMUIUJ+m0ROglEeTr4CJ0fdz/qw5QVU=;
 b=vBdXkNOXNshsZFdbebpOXs+1xIMcYmb2V8Fl/xgryvD5w8mKFVgSKV9AB7t07e3taB1+TT+9i
 by0m0yJyDKaDB8cm1r9lGF5/O6tSNZfFqEJSEDKvLYssNijw1EASblR
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX07uprzx1dLsm
 XAyzlN4r9hUBNf/do7bX0Q2Bc1nWSAsdeGn01uJeyDHvyPT/JWdLBzo/KBe4cJQSg/+sBMy0NyO
 FketEeV/oq3Th7uZ8OS5kaeVErv7mI0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX1DJT7vamOx/w
 nyzNvSdiy3EPweiRNkUVJohbHRSPLc1iZvYO6UPvqoz9I1iSiUR54MH2uVFheW+m5eGuYvg890k
 fxwHGB59/dKvJr4S1zaf2sb5pJn8EZ9gbqQ0oiyJmhnqKA7PkgmGkJ7ZUIM9rfu5Nho3LyyPXQX
 PCo+ja5J2Iu4HuMrK4wyd2C7C8nHPm8/tDoZvMi/uYDPZnpLpARDU+KKmDHaakPmx0Z7ZATydnI
 pCLZCgYEuw18bSzz/w0ogMSX79/711E6acup6gEA3buCMGplrQEJglBnzt8qtck0HOaur+1pdhz
 g/aZRlfYStcTQ+jQtF0dwJL+wAp8XrQrczmsEkGkH3Mi/hNslYaYJmI/GQ4mWB9FeW7bneqHHWD
 xPdEuYcRKNwvAm8ft1lrPmZ5jpflBCrn4jagvsWrRlDMpHu3QiOsGlkzlj50ngAu6o1hYFBJ4UE
 /gmh7Eq17kB7K9AHfUg==
X-Proofpoint-GUID: mGBuHU8YtSg1SeOF-KDkdJLpm0NbhUk2
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33aaac cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Ob_ApYZQ64-Ihhx3Js4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: mGBuHU8YtSg1SeOF-KDkdJLpm0NbhUk2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
ground instead of to a real rail, so there's nothing sensible to put
in vdd-l1-l2-supply. Right now it's in the top-level required: list
unconditionally, so dtbs_check rejects a node that correctly leaves
it out.

Only require vdd-l1-l2-supply when the regulators node actually
declares ldo1 or ldo2. Boards that use neither can now omit both the
LDO nodes and the supply; boards that use either still have to supply
it, so all existing in-tree users keep passing dtbs_check unchanged.

Cc: Loïc Minier <loic.minier@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 4354cf8843ed..4d424784e2b3 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
   - vdd-l6-supply
@@ -149,6 +148,20 @@ allOf:
         interrupts: false
         "#interrupt-cells": false
 
+  - if:
+      properties:
+        regulators:
+          anyOf:
+            - required:
+                - ldo1
+            - required:
+                - ldo2
+      required:
+        - regulators
+    then:
+      required:
+        - vdd-l1-l2-supply
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

