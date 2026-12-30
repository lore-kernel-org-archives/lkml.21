Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621845;
	b=NqswQ4QVWMjSHStaxXKiEiU5dZy0ljrXSMIwIpJYGgYS/z1RIQg8F7KMPsOIRZ264xGm
	 QQHBAWV7knYtBHnW1yNRQMqV1QAm/9OrM0u65QxonMGKBgQAvGC4qZ2f3KHBKm2ZWMzIJ
	 fMFsfAudDYplTkrcHHqMDLB4teSnDgSVt4GX+lf8wcZpq+LjUQUNSI9WxMs5JuVI6FL71
	 +3zg2SBmHZ8g6VLw2UERR0KpOcGilaqvvCMf25iha5nZXSaOOEtHhbbKrsY1nmXYOow16
	 Q/v2yI0mYyUvFdTGI0R7Ewzwg4TBwg+fbp+ckBa3lz/1RSkZcYZcuhjuc9f6ErfyubQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621845;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
	b=yEatm41dyO7BONwJKWZLhN2OuPYosAZdWPVFSYeHTzM0mcqpXAPZBhq71zHGGWnSHIFs
	 2xP7rvBwRvhPyJZpTwIgWZGX8Nyex+Wd+IMPTndNsk8RBaBdT1JZ9Factb2Its3oh5OKO
	 q7dRXZp3FsLn9JNRDpk+qUkEHz2RxJZ3nQHuAC7arL/YdIiu7t8gFU0Rm1yU9BTfMlMzt
	 ZJgENvHA5yOQQLIDn2NqbmFhFySbs4ayhQUhqWxsWszRFP8LW0huWZTjp5wSbS8BhZSIv
	 3/aslJ7i/p31hEZmTPhQPnSoVxtQpS3jI8ckRpUrdQZQxLBPyHQMlr/gQV+BwwxvXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHHiaveA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fh7xEKey;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4245606A687
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4245606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DHHiaveA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fh7xEKey
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aCVa1325349
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=; b=DHHiaveAJrlvxf4D
	vv96ZOQbr1+76HTO/9HEx4OGDL8BvuRSiZag1bqGIVCIl5MC7xM9k5AnCWI838lv
	BN4tHEQVENQ8PYMSOjJgN8Ilp3hPYvZjpgFa2x7wiRylDib7uvlcT9QsoaVdtmxP
	A5BiILf2JAe71C7UmyQ1L6xQJFPgvas60QFL7wNVmCHJZdQk8yQHjrgWupI3z16h
	Rxpi0SiZgUvgdMypTXghnnX99SLCecRstZVcXmzbBHzuIUGhWnPMch5XKl3172jc
	TuA2vLg19xtDEFPkNrnWuSAy8RZcRpZepJjgybPeDT+61TUCabY3rjZDzDZ7BcT8
	/BkWSg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm26dj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:43 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f77b3446ebso91264175ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621842; x=1799226642; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
        b=Fh7xEKeytSgIkAq/4Gx/uMTLs72tSXJ8prPn1atNz51HWIbJiElAQgPRtMoTggqY7C
         nUAZuKyA4Vtl1Z3Eo0EfoTrNGyduABe5xLTqHhUUnczosruA7Xvx/h04gs39nZkodTS8
         NHy9KYlAY9OS+5doct8iuxWKVphJfh/eexHltt3EGmexVOuR/7Bm5DfxUIgzG32438uc
         k/IJ4SKyAO/sYYMURE5GZbF9Eqp9CyDOnkwf46CVamdTBwAy8xVqJF6Yb46xFAHaL4Tr
         Z5Iazu3er+qJbmDbuYzIJwlnuqoVHBOOm4MEjCkrFfOGaIvs3YJE+zpvwnXAfjveKCvr
         DQgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621842; x=1799226642;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dyni1926esE57Db88SUL+g1ysFotVBnIc9EYnTG2t68=;
        b=ZBUtbJeS1XoMOht/+s//4hWH1/8pvN7zH5opR+UXhn39H51FRCiL6+Qvjivj94Ddr9
         n6l2CB2/JEicl+7M/dMmho5P4/+H5lrf/IeIK8o9KGaixJzxFtJXUqjk6BosFDper7Pn
         0W6PAgJeQe/p8RxUpXWTRFe5w48WSOIthWIiYFKStkMELL+L45WyVoNi71syF3q0K3CY
         gBdB214cdjcsiSJrsz9DyFNfRgDs7FJmSwOGP9h1jlnUq13Io3ycL0JUmJUGeAoRcPDN
         4I3WJRxzHqoaq7e8c0YQdKx4jXZ+BlkiAkKcxV+7hbV+mRBAbYBLpGicZSJNZNIFlWQK
         4KKg==
X-Forwarded-Encrypted: i=1; AL+hErHS4c28QaO4Yixoc2HNDWWh6vXzifuIbJhPfKuFFPwf7U4l77Ihp1q2b95n2U15UjpfJIqZ/T4GfVmZXcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHAYS1A8lCNjMEln6dcyQoITu0klYHlexMW7Q65LpMiuR31Dmmw
	tZWq8IxwgXItT3FrxiS58Tk+V+oftlrXPyNJT4IDYnJRKsGoKNXo5V5vGevh27SVU+oBt/Tmya0
	/s+6T0tI+8rqG8wOC8WtmED4Fu2Zr3ZuDvp1BtjJ71Vl5kDuYdeGo6K8B/El0Sl8LxIg=
X-Gm-Gg: AZFdTZdLffB9p0N9CRmNh8X34yoHNa92Vir6D0TKGUTvL1ctpR5Au/MBV5H6atmBtyp
	4QHITD33OzHHTx/SgIu0UWsiK9nxVg5G/byPXueZnEtc4Ze8cE02MyeZDZaQqsznxi3tR2a8BEF
	NlLSZPdUR0mjn3e23+fx3aEospUymKKltCgFlgFj5clN/ssRl34xun86lWZiCCm60gly3/ZJXqO
	rNX+G88kdQ8+b9Eb+Afyc/t27uDupa+/A6RTqeW6UI+I8wdTKoW7RX0L/EIy5xZoxZ08B45uA/F
	i2JhnjEmHYqvVM/+UbsvKNXRifQBenqWztPeUtLxqx8qw7WtC9jELTWFLFeD/aZG8+RxLaQdBNS
	xn6dEd9p2hnzlXtvkK9uP5mSdSNfFw81glAJeIVS2Rn9FGxoGmJNFayUOuEtIHUP7VR7iRwH528
	vq/JUKae9Uj5B13A==
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr198983575ad.25.1798621842562;
        Wed, 30 Dec 2026 01:10:42 -0800 (PST)
X-Received: by 2002:a17:902:f651:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f77232060fmr198983375ad.25.1798621842081;
        Wed, 30 Dec 2026 01:10:42 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:50 +0530
Subject: [PATCH v11 8/8] dt-bindings: mfd: pm8008: Make vdd-l1-l2-supply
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
Message-Id: <20261230-pm8010_i2c_support-v11-8-39427d57d98d@oss.qualcomm.com>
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
        =?utf-8?q?Lo=C3=AFc_Minier?= <loic.minier@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=1773;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=a+LTtyeHxzLQcstmJb8PImPYOrNd+n2OFHLt266S8Vc=;
 b=54H3Xx5VfDvyOry9uRcVfNEl0PBv4rmwqd2rlsX6lyKM2jm9Bp5wzMq6FLDWIx6XFo7AodaFY
 tthP8Hu0FJuD46ZJkNZzjaM9uPGnUOaoTciAayS78M6wl2CsLxT15tl
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXwFdfSHDbowfe
 DDnkoZj4HHrq4tcIFcbGckKHi4bG/ITRPai1VbixvMq2fK3nb+jKfes42mQKv2gs2mXnZVDZVDc
 5sH0NXBZ51VIUCu9gWqZtUoDK/HfdHc=
X-Proofpoint-ORIG-GUID: uBptRT5Drh95ApjeJs7ehhdNeHStkE7I
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b34ca93 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Ob_ApYZQ64-Ihhx3Js4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: uBptRT5Drh95ApjeJs7ehhdNeHStkE7I
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX+TazxtfVeAm4
 n0Stb+2h+tt3eVJ2FUvR9LzqeWc8bR8ebXorB1JLguzAbvqt1W41xNlS56mH4bIbY3tsqjcKSgW
 wa/dq1P2jg7RWrleT1CWJ7oFDeSTk9zkGCEmqc5m4XJ6JcF6m91PFflFNzNvOML853MJPeRvUNx
 TxSwCKUcLh2nmELTVc0lQU0ufTDL1yY/rN/5StUp3gHcaJyakRHW3H7zUhpxx7qptTYVqzu9WMW
 EyGMn/fySFsTYtYa5MyFvnbkSpSoY2EKM0tRSsr8iu7JBDOlZYEH+onDL5Z4moqf1tK4x1sxVPI
 uI710ZnL3nfaSbAo5cugyVe9mW1BFiPBbGXHsIMDcIvgawyhaKfTtxbt7x3H5rVOFcZNGQA+ExT
 bDwSxdcSf5zxwMZdb6r8jcypFfrAfvGIPaxvi5SH6Nl/R4neWLxXK2wxCwzM6OTyaWa1HkO9k3h
 UCODKwaGiD1NOXOcoWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

Some PM8010 designs don't use LDO1/LDO2 at all and tie VIN_1_2 to
ground instead of to a real rail, so there's nothing sensible to put
in vdd-l1-l2-supply. Right now it's in the top-level required: list
unconditionally, so dtbs_check rejects a node that correctly leaves
it out.

Only require vdd-l1-l2-supply when the regulators node actually
declares ldo1 or ldo2. Boards that use neither can now omit both the
LDO nodes and the supply; boards that use either still have to supply
it, so all existing in-tree users keep passing dtbs_check unchanged.

Suggested-by: Loïc Minier <loic.minier@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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

