Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026561;
	b=mGA663Xl5SmCTt3/PinoTk9bSNBptGDDcOEWno3ExsoUoldMyGypd20V4kqRC4F9BN6x
	 4DMYOAbNDb1VdmNd4KFkVKW+s5SCbf9zJyK7rnLu4XIQ6qb5Eqbmo+7dYUV6KvD3KU0NV
	 o5aFTs/TNwsMcLzUZT+n/V4NBc9Jamtg76gv22SmDLfIOquafHmaW/TU3/NTEOPnbjgLZ
	 7XRa5gF+Lq7MIu/d88pWTDJFrk7a3pdSRg/KT7SNu2aQDpl2WobTqJRKnzLFcpyVIKwBH
	 2aKpihPOdw62EeRZAFQZeoK5Q92shqyB7a3hxoWYH8V7hMkq58ASwb1yHZrA9//gIaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026561;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FplaDjZz+heAF75qhIPNmwOBXnaLGj6p+906AHGdMsE=;
	b=r/RHt3DBtLfLpp5SId9OBAHvXie0dWVnflyA/ryNrp+wh/7oP5mAF/1jJeh22mIGl6Vt
	 gS6qxXg3NT30GAJczEHDL6EQukAvpwyTEjMWUNvf15t3f15sg7FVKluT982D7uVWR49IK
	 U+FjE7oIFpiRPDIJwfyC8pTTxhVMjk1dvE/zM2tavAT57bXfcUgqI8Z2f7MfxfqgLIp8M
	 OcgvhhmNq419nEY5hzqL2Xqb8hnhW1tmFkEPka+Ug4nds/mqOj1fui6r6etkiy3YxtSIn
	 4hXXdiHKp4y9qMm3y8YO8ITThIdn+3icbvjKszdzHGgPdveNOxRtwPoY7ogNSFxigYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pDsuqYib;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzpQFQ6j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC25F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC25F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pDsuqYib;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CzpQFQ6j
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNBSQVj1007968
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FplaDjZz+heAF75qhIPNmwOBXnaLGj6p+90
	6AHGdMsE=; b=pDsuqYibJeCiiMs1ObuMIe1voxRUq54exxsIcC1e1KSYN+K4hnS
	hjAPRg52kuEHZWSNGIId8axm70gZbQ7InhYJIIsifxOk5ZmEkUuq07i0A3W+gJ0X
	8X0blx2HVVybO0lAjRSM55B8JXf+DaxAWuTEMs7n43ECNamReB9e3l+ytlxlLFgU
	KNX5KjPh6vs6YL+liOFUQ1doIk6j6tz9JXUZFsXx1obVpQD8eZLldKaFPo6eWwU1
	x9JZXO0UC8hp3wqndTXh4bP60TnFzAtunYvhIAEawTGQNaZWoAuI6e1ewjCeZ5UA
	W8G27i14B0ppabpB9oTzxTFxasO7imwh0vg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0r9g9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:49:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9523d235933so239509485a.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798026559; x=1798631359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FplaDjZz+heAF75qhIPNmwOBXnaLGj6p+906AHGdMsE=;
        b=CzpQFQ6jTD40TseRUlqtYjSyEEDbyDWllojkvuwkaqAfhTeq1c7GGX0hcJeOoSdm09
         Crfl0E1StGgpxUALfNscj/A+Y3A69t0ON4BOPbJ2P34R2szOrQmDGPKFoOSGGyjxayMO
         ohnSDMYhTGUtY17VnMy/jRDcgRJUtyjBsZpfmjmpROSO9zlj5z6sz4nNK7No58dBdlWm
         UjH3qpAX5Y76dd3ONPcUbVPL2CaiWuh3rOSfth4qYedM3Pw6kZ1m/ReHJ9LaGfMucnij
         pdBHK5pmvCANicpTFAEAirreTa0wZjIoWQD0CrI7/+OhqkL/pYl8XoK1KoQ9z7UKDMYk
         YyHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026559; x=1798631359;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FplaDjZz+heAF75qhIPNmwOBXnaLGj6p+906AHGdMsE=;
        b=N5wc+r1Ra5A/jNOxNNrrDZXFfgKsBA4ojwWENgs1xo5SWnz+jcFEC6ua1xrBy3hycg
         oSfngmb1SdEcslXnYqU5L4Mcymo464RBBZ/uZQ+fl2ljrD78CeO8O9ldahH5eF+Fo1pM
         lRMsNav/32wCUnVTn74cIUSOkM48vZCgK9A9SAQE+lBjjU8GCcpHl1hLMGVfvFs1qMgv
         5Wyxkbmk1QLW0ChhIqfgRbmgk8WRfjzu/4Ym9aCzSMvOSgHaLEuMkDAFrqJXSAUtLYd9
         6w7cPSd0dIMv2Lx4OhDts/sSZ5Aq/KMM8uJXrgNVG5sAmBoBVpbEAyiADG47b921eCzD
         MgFQ==
X-Gm-Message-State: AB4q+uGXvoBnvnaY+Ev3/i2OcpiDCFAN1pVkp9YeR8Pez7kMG/FbeLkV
	SfZqTRW/IlwH2eTOmf+RslRaSqzoKT9oJB5XhXBHnaWeYU2XXLiq7C/WPi19odc33K7rw41T6qE
	bdTPFkl0FiuoE33/kcSkP5OcUPbUkLKKBBC51NmfC+fV+YD2dOGWs6C0GOeqJbwBcWvs=
X-Gm-Gg: AZFdTZfI8llxiU7mdiOdQ115TvKWOv5qrlHe9KxAo3B8JCrK48pydMBw9n2+q+224B3
	GdNXDzMZe9A2Xb0Ml0cp39X6ii1Bv5afYwwfxGeIm4cA6w9Jx8jnSkjfj3nHfGiMwsBUfouuF/G
	w0AEzuslkuH/vaZXEu6ykwXJPijLLIwy3PKAfdYOWXoZmWpEX/GTiOb2OVdP6OoIJr8tZ4wgMJr
	wdh3xciX/W9rOKVKSykSNNOGQu8BnTjXG8HPsn7QY4OdVk71xZ75L4kFkb0h/M32V3NJFbAY7EF
	dyNF+xMw9xjyAcDu6IQ+ply5e1NRugdx0N/FwEJp9U+Xm0qP1FY7NWYiPN79MHGpC2/ERoGroO8
	NbavcQKDyu9HjVyiaj5yV+ZQhV+a1Q9ueQDMAzoUUFA3eH5/U1QpHT+19Yz6l2ctC0qUL6vGpJT
	4ODFhzPyLJ66Ta2gNNfmaVwtGroI6dsKkzyK0=
X-Received: by 2002:a05:620a:1a24:b0:954:834e:3d15 with SMTP id af79cd13be357-9562e6c48camr971527385a.65.1798026558997;
        Wed, 23 Dec 2026 03:49:18 -0800 (PST)
X-Received: by 2002:a05:620a:1a24:b0:954:834e:3d15 with SMTP id af79cd13be357-9562e6c48camr971522885a.65.1798026558490;
        Wed, 23 Dec 2026 03:49:18 -0800 (PST)
Received: from quoll.NAT.warszawa.vectranet.pl ([2a02:2a40:7e76:200:b584:4df8:3dd2:8fa0])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cf2c8c99c9sm3048734a12.23.2026.12.23.03.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:49:17 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: "Bryan O'Donoghue" <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Foss <rfoss@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Barnabas Czeman <barnabas.czeman@mainlining.org>,
        Del Regno <angelogioacchino.delregno@somainline.org>,
        linux-arm-msm@vger.kernel.org, linux-media@vger.kernel.org,
        devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH] media: dt-bindings: qcom,camss: Drop redundant minItems
Date: Wed, 23 Dec 2026 12:49:09 +0100
Message-ID: <20261223114908.90488-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5354; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=NNo5rlS5++96PP/HC5AQL2aUv+5AlXy0nvxS+f4ol9U=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrK7U0lkATAIXD/zgWUe54/+/N2lnEH2uO7tsC/
 AfSeiBzxluJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayu1NAAKCRDBN2bmhouD
 16faD/wKOOsokq4LpDf+oscZP/9JBOvXr1aK22iHxNazfWWUpngN3AvFpDUywgD8s8OP7mv2Ial
 7xupTW4CKBrlCT79KkKWh9jkFnaAI4G2g+zY7tChWudupTqNTHKD2YM8et9bwWLllGN1MTZfE7w
 yxV023fsJ5PT9PY/JOkZNHsMWeTeWmjrBHEFUG3k/ZxvlnLZPDuYujIdShrmpEtUctfHq36IACM
 Jfb4X4LUdI+VofWXUmcPSUid8D031pVXiG/aQtqwWxQKuIxg5BjlvQBIPPo1TGfSDj7mQX6gNnl
 PDNATe3uzlj1mU24/SxI/RBe6guXppO29aghAybaARkl4317E/FdBDykv7iMm3eNdkoKGvDkdIv
 I/onvjU37nd8SCvTtab4k4TuD+OBO1jYjCxlA9rb1+t0UiDYylH+OaEAPZ6RmAVUVYBG7moVd3Y
 62GwI2sJd3eYLtpbSGHV5ZfEFzm3fXSJShK3ECmfX8mz1wTCJjBGQBqsvbpUEuR7ZM4zc7/yJpI
 QBAeCVtzZnHQoiX3DDa4f3CrdTufuQao1nZHvPEnbFXHilfyRgi9jiVdlL19vcJt+5byIFGM1iG
 0SbEOLMYJzX66DwJTKuucqPD5otslIrwxtaK5Hk3sd4ZGHOfFNQbLdDkHPdxactjtJv2FD3ZDHP zJXAdBcAlnmYPvw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX67WPTuvnVNXA
 5VlkRNNBcH7Ne8DjegwEMtO9YvszkcmUecEWDEMbHmZHEEmm0C21FfM+9BzFwEoIotsNXNP1TLW
 LjmT+0uFI4K9lklg3rsldTsdulz97GaTxVm93PG17m+vVIZm3OSCBosZzcXsYl9eB+MzZKkleya
 RcgbdUE0L8l7NCBqzlEl4AMOASvgogBtoL27ch2f3oNspBqQL/0kmgRAeu88LwkW8BU6bJwg8Mq
 ZPmTlySKgRIFPLBcLxXyOeY9VMQx7cdDW6/f01fIGUljtPpTA8JlkGN5z8mNzSWhgAsOzjHamJo
 1pfhhff4/2laOeEZkMb0dP+PlgsuleamV6zadysuls1BL6JWX4sruZ+MFcazFV8r8kwkKNToa/S
 8ElTmk3ZNsOZKiEVR+TTp99OZDKfVmN3L31LmY0Joizl9WvGYyByKWhO+W/tL0LTDGVDJDL/Jul
 ef2J6CyDd7aZ9te8H3w==
X-Proofpoint-ORIG-GUID: fgSy98pUu9FWfl-lnc2ZSqVjr5Z0lfNp
X-Proofpoint-GUID: fgSy98pUu9FWfl-lnc2ZSqVjr5Z0lfNp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NCBTYWx0ZWRfX5lqXlfaeD65/
 uQhHDMavc11PIRDOTkcak+8j1gf1lOQhXNtbCEP07BSvgfr4Tfvtasco+VUbvCiovlfEju8JV05
 7b1fCo1U9wJAB6vdZcBFBjE9qO6R77s=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2bb540 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=adSxHmVOQQgKhekq2mIA:9
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230044

When minItems for a list is misisng, it is implied by maxItems for
schemas which do not reference any other schema.  Drop redundant
minItems with the same constraint as maxItems, to avoid copying old code
into new bindings.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../devicetree/bindings/media/qcom,msm8916-camss.yaml        | 3 ---
 .../devicetree/bindings/media/qcom,msm8953-camss.yaml        | 3 ---
 .../devicetree/bindings/media/qcom,msm8996-camss.yaml        | 3 ---
 .../devicetree/bindings/media/qcom,sdm660-camss.yaml         | 3 ---
 .../devicetree/bindings/media/qcom,sdm845-camss.yaml         | 3 ---
 .../devicetree/bindings/media/qcom,sm8250-camss.yaml         | 5 -----
 6 files changed, 20 deletions(-)

diff --git a/Documentation/devicetree/bindings/media/qcom,msm8916-camss.yaml b/Documentation/devicetree/bindings/media/qcom,msm8916-camss.yaml
index 7c8e0a905d89..00d3fb703e80 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8916-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8916-camss.yaml
@@ -18,7 +18,6 @@ properties:
     const: qcom,msm8916-camss
 
   clocks:
-    minItems: 19
     maxItems: 19
 
   clock-names:
@@ -44,7 +43,6 @@ properties:
       - const: vfe_axi
 
   interrupts:
-    minItems: 6
     maxItems: 6
 
   interrupt-names:
@@ -124,7 +122,6 @@ properties:
               - data-lanes
 
   reg:
-    minItems: 9
     maxItems: 9
 
   reg-names:
diff --git a/Documentation/devicetree/bindings/media/qcom,msm8953-camss.yaml b/Documentation/devicetree/bindings/media/qcom,msm8953-camss.yaml
index 6d776b0ca711..009c498a7026 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8953-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8953-camss.yaml
@@ -17,7 +17,6 @@ properties:
     const: qcom,msm8953-camss
 
   clocks:
-    minItems: 30
     maxItems: 30
 
   clock-names:
@@ -54,7 +53,6 @@ properties:
       - const: vfe1_axi
 
   interrupts:
-    minItems: 9
     maxItems: 9
 
   interrupt-names:
@@ -169,7 +167,6 @@ properties:
               - data-lanes
 
   reg:
-    minItems: 13
     maxItems: 13
 
   reg-names:
diff --git a/Documentation/devicetree/bindings/media/qcom,msm8996-camss.yaml b/Documentation/devicetree/bindings/media/qcom,msm8996-camss.yaml
index a2025952fe95..f5c02240ff4b 100644
--- a/Documentation/devicetree/bindings/media/qcom,msm8996-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,msm8996-camss.yaml
@@ -18,7 +18,6 @@ properties:
     const: qcom,msm8996-camss
 
   clocks:
-    minItems: 36
     maxItems: 36
 
   clock-names:
@@ -61,7 +60,6 @@ properties:
       - const: vfe_axi
 
   interrupts:
-    minItems: 10
     maxItems: 10
 
   interrupt-names:
@@ -196,7 +194,6 @@ properties:
               - data-lanes
 
   reg:
-    minItems: 14
     maxItems: 14
 
   reg-names:
diff --git a/Documentation/devicetree/bindings/media/qcom,sdm660-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sdm660-camss.yaml
index 6e6ad8390e44..765f4c954ef7 100644
--- a/Documentation/devicetree/bindings/media/qcom,sdm660-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sdm660-camss.yaml
@@ -18,7 +18,6 @@ properties:
     const: qcom,sdm660-camss
 
   clocks:
-    minItems: 42
     maxItems: 42
 
   clock-names:
@@ -67,7 +66,6 @@ properties:
       - const: vfe_axi
 
   interrupts:
-    minItems: 10
     maxItems: 10
 
   interrupt-names:
@@ -202,7 +200,6 @@ properties:
               - data-lanes
 
   reg:
-    minItems: 14
     maxItems: 14
 
   reg-names:
diff --git a/Documentation/devicetree/bindings/media/qcom,sdm845-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sdm845-camss.yaml
index be09cf3a3b3b..ee247d94dcc8 100644
--- a/Documentation/devicetree/bindings/media/qcom,sdm845-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sdm845-camss.yaml
@@ -17,7 +17,6 @@ properties:
     const: qcom,sdm845-camss
 
   clocks:
-    minItems: 36
     maxItems: 36
 
   clock-names:
@@ -60,7 +59,6 @@ properties:
       - const: vfe_lite_src
 
   interrupts:
-    minItems: 10
     maxItems: 10
 
   interrupt-names:
@@ -189,7 +187,6 @@ properties:
               - data-lanes
 
   reg:
-    minItems: 10
     maxItems: 10
 
   reg-names:
diff --git a/Documentation/devicetree/bindings/media/qcom,sm8250-camss.yaml b/Documentation/devicetree/bindings/media/qcom,sm8250-camss.yaml
index a509d4bbcb4a..96c6837a9823 100644
--- a/Documentation/devicetree/bindings/media/qcom,sm8250-camss.yaml
+++ b/Documentation/devicetree/bindings/media/qcom,sm8250-camss.yaml
@@ -17,7 +17,6 @@ properties:
     const: qcom,sm8250-camss
 
   clocks:
-    minItems: 37
     maxItems: 37
 
   clock-names:
@@ -61,7 +60,6 @@ properties:
       - const: vfe_lite_csid
 
   interrupts:
-    minItems: 14
     maxItems: 14
 
   interrupt-names:
@@ -82,11 +80,9 @@ properties:
       - const: vfe_lite1
 
   iommus:
-    minItems: 8
     maxItems: 8
 
   interconnects:
-    minItems: 4
     maxItems: 4
 
   interconnect-names:
@@ -278,7 +274,6 @@ properties:
               - data-lanes
 
   reg:
-    minItems: 10
     maxItems: 10
 
   reg-names:
-- 
2.53.0

