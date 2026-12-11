Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984750;
	b=CG8kGXHK3XaxOxIvHJD2/cwZBQUP6FHQdQis8Nk27RcDLcXXz6kM+mHRDMa0/R0V2DuI
	 t57hVldzaUsHgJRh+2d5eTfYywBlx8g7udYd13ZLvEQpELXPf0+UU/Rrek3h6zC4SMP4I
	 DRSLkFzGGavKRmwX+idtJVJR4puURBVfx5Die5LaD/b7TFMjcgDeOP3xlmg5dBhRPxOWi
	 jrrBFex3Hn66E9VJOP+Cc9zmk2xcrmrbNTHe+e5NxYzIIqe+3zQqCWjXfUIc/RMVhxFaF
	 63JjVfIswTrDOsBFyvGtfwFj+gRcuHu2t5LU3S7XDxbRvyxNW3jckoE5zJ7Xc7fvc7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984750;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2RYBj/Q36tSJeR0ViBGXUv4A7DUcurM7KZGakjm04JE=;
	b=a+RQmV6XkbjQR2nK7bvysSRRVcunpZVZgWD8z4rm9Hbzq1HNhEnw8D89ne2dKJ4QZNtp
	 c/z9IhxbOk+2pe7VRjp410pP1QXbwf+uWUHP96NXDev8orA6YT2GBkNL/0KPzluZVieo2
	 knnD5xNs/LAY1jclQnWIaHie5552juaf3PeaYhNScNrzJRq1G2FcEURYNMJYZwfze0mbY
	 VUjUR1e+7U9ScKG6vBludMtK8jTNzy7XIMvj/njJA1ulaXvxHPi/2G9qrlOOojiL4eDBd
	 /sU7seZ+dYXYWvbZZdXXQ81TC09p9f46gP3lMDsjW0dHBEBIedtD9cm+MgjIupPsJFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+QQ2zEk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSz5vzBv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F2C606A33A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F2C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+QQ2zEk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSz5vzBv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pZqU2019775
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2RYBj/Q36tSJeR0ViBGXUv4A7DUcurM7KZGakjm04JE=; b=V+QQ2zEkR/xQKAQQ
	1lkD5ehEDvqRRdKCet+kzCDom4Q4hYrRSPQXET/tn/lrNoCHC+ud/ZfAqotnozUM
	TEE+9/ydEJT1mUSVY2KEwpgNFrvyrEqEY0wxJM3LIgKi7MI3MwGFGsO3F5mTjSqP
	INx5L31MwzELkiXQljwYWmHMJNjuM+4VPZHLW6w1jcbc5DxWu+fGYhduMw44DBgj
	CLVLOCA7mFhJAdfdsOB0a8Ejgt89D3o/Jcm2rLbduyIuUtyVMj6jRz9F0hi58uSy
	DZ+dFG+9MvhsXgI21CgQyHagPRmHKw56dCRM25Dx0wiT8WHFIJnWzgj5AlFobFsx
	b2Qq6g==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1twbv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:48 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921df409d6cso426386d6.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984747; x=1797589547; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2RYBj/Q36tSJeR0ViBGXUv4A7DUcurM7KZGakjm04JE=;
        b=fSz5vzBvY0K9Jimszr2ZI6xLWcxMjFILleI3bgmtNw8z0fW4FZbGBDHC1QPBcI6hJv
         wIaa7yRR1l17TvxSyYpppOgpJ7uX3gRGqg0Amwuk7hEy4jiDnqxj1oOwPqx9DKK+D+D3
         A/gcpFfLs7QMpKnTDe2GpzZveyhdF1V4v+3Ke2/qExrnyY221+WkU4GFz627Qz1P8iPY
         eCy+aSNJdPt85PAR8yzjQL5g2esChYSlBnxXf6yu1iS9wthbHslgDNhK7+hkSgr83BGF
         g08k2ZzZIsbsej8Sv2PI5o8EOx7tecAL5mmIU8BzKqwKdTJEQ5hZVaVgeVq4j1ASrcJr
         nQJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984747; x=1797589547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2RYBj/Q36tSJeR0ViBGXUv4A7DUcurM7KZGakjm04JE=;
        b=mjQQsfUs+GlDyNUVw1LU4l8f+/9G/Rtq40lZZbwC6ZgoLQILqvQZ2rKzZK6gSzCqL7
         WJDH9rr7nVxa0peRCzF80qp7flVVwAcWXPvUSF+xxj8F4uv4H80AWgyFRjk7ZwHzOOnb
         J3HZDaYnSmuRjHE8qSZ5tSlv84unCHruXWmc+r7+x8FQnz6ReZReTtrPLDKvJRcKGpvZ
         8Md90vcaeC4LuwyWZsg5ePTG+DwejLjfsjnjggWI3VEQFqpfcCUoJRES2eK7H5OgeW8L
         NpAxlOL26PYS3+neGcdz2t4yBNa1aSCpV8un9Aow4l8VaeCGiAfdu99HI8eutTc1xCDj
         oUIQ==
X-Forwarded-Encrypted: i=1; AL+hErH/y4R51gqVKhP1nT8VgGh1dgiGZsHBir9dwu6TCX0hYhCsDjD8mua9Yy60ZFPC2YmtXfVheuT4sIUkVGQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK3ST6XxJYOSyCIpCu/oDb1t+W/O4v3FaTewLS82lfGkwulFtn
	Utm1kMXrZOPoaVrM/2g4o+K9MdqI2nMimixncun5amN7gVXO9PVR7duhCt0yEHFRnvy09u8Ku09
	PPEpXfpWMd1NOx+5Z4u/IrIonOdQeUXUNFDLnPQ1MAmZPyuZ06eiS1KNMsekQZNKPyfo=
X-Gm-Gg: AZFdTZcvQuFNg2eKAn2vDlTDNR8Ua3Hxm1jNIrUNJeRGNq1QgDhG/j1kF9zFx8QdTlS
	zow5Hz9x4WCAGLBCBpS5AWaFKuFG5b0V1iqHiVoBgv9K2cTSw7k2KMOFnw1A9gGeIfpAiHkKVcr
	gswmlJq2CRdIhPsJYsn24kc+G8SiuQzXYL9oy6tKHzk5b+lWLZKhH6I+YqTvH2oUkTrJFtkEwYv
	GB7Elgndf5x6Xxxbm9FaxW2hb8u0MU6dOSnH+qpaLvABq1dKQDraqppMuVYQPSzCFtrjfrIbFGm
	xSV7xa4OFgvdn/aX4B2nPe6UMs58HPyfgBX23OhLUxhPQ589+jh8ZajRRvXorJ42hWETzXQa5PA
	ZqhsnI3W8uEQ8yFOTxf8V0eWKPwi5TDVrXWDdz8a/JhAZP7mzmo5PDwTYwg4gNhoRJ4/5vJvA6H
	2uas+xuLo=
X-Received: by 2002:a05:6214:27c9:b0:921:223a:fb7c with SMTP id 6a1803df08f44-923e44d2c71mr38774326d6.0.1796984747464;
        Fri, 11 Dec 2026 02:25:47 -0800 (PST)
X-Received: by 2002:a05:6214:27c9:b0:921:223a:fb7c with SMTP id 6a1803df08f44-923e44d2c71mr38773876d6.0.1796984746959;
        Fri, 11 Dec 2026 02:25:46 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:21bf:2c0c:798d:29ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm4641578f8f.25.2026.12.11.02.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:25:46 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:25:40 +0100
Subject: [PATCH 1/2] regulator: dt-bindings: qcom,rpmh: Add PM6450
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
Message-Id: <20261211-topic-pm6450-v1-1-ae42ffce37d0@oss.qualcomm.com>
References: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
In-Reply-To: <20261211-topic-pm6450-v1-0-ae42ffce37d0@oss.qualcomm.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: SignKirigami <prcups@krgm.moe>, Krzysztof Kozlowski <krzk@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984743; l=2185;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=dH+9lJRQUU6d4/oUzVUxjtGRJV/j4s50ZDXiWjqhvo0=;
 b=zmDMwbJ/Td/PDPUYCmSDAb8uNdBnY33ayWeBRvB/DRld7bYAPZAy37C4RXmrmc9Kg6k2tsoXo
 KJdm3H4yS+ZAG5/QXzXwjCt8aT6UGHFZsynizNnQ/TyRqjP/AJOFHto
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX0ZKI1Qm8fMMD
 1Bc4UniY/zu8fRgei7nStNUfff7yDAdZQQXo+h5k8P8qhIMrGaIUmR2zC1evtedC9RUuKBvoKhs
 B2Eph6k/htIdsnRiYJWqI29q6kDh3ls02SpeEqDLqD41QVQRzrpeiwhcnnWTl5hL0PZxGvXdN8N
 Btb9Ca0AsZQQTko3wKKFCTjtrdRhQMJzx/zYn8GnGgO658g4wxm4ww27Tw7ESvsiX+kqKwRskgU
 YLl7h63mL/1kvjkE2T7QIJWWXIJIMjouqlyj3B3di09ZpR0wXZCNx4LeqNKF+51GdS4HwVHQAjy
 /vFP5vhLYHHeersmaMw5H8+CFq8Nv287+2ihDmyp+5/cpO8hFvU+97fKotZlpBY52Fb5QkrJUCF
 YuEqso1Pntz4OUKMHJklAi3lSbHo3befFfNq8pcFtFeH/aRr1/XBAgnDyjMfnDQPjYnk8/99y3n
 D4qUAd8wNswQOKMoybQ==
X-Proofpoint-GUID: 2sGkPhgvnFjUO2bFZUpHPqjrZXNakQc1
X-Proofpoint-ORIG-GUID: 2sGkPhgvnFjUO2bFZUpHPqjrZXNakQc1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX9yEi7xZbdfUL
 dqxr0gzuHP2C7ztBqLH6VzW1lTOV8VdSnjp28X8WY6V0js/krWQAGPbCq4Sus7PHmq25RQd+GKu
 OsMt3aHhqgO7Acb35oCkfDV0kbrTfbo=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bcfac cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=U-XiZE_VuMsb_NAU4BQA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

Document the regulators found on the PM6450.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 .../bindings/regulator/qcom,rpmh-regulator.yaml    | 25 ++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/qcom,rpmh-regulator.yaml b/Documentation/devicetree/bindings/regulator/qcom,rpmh-regulator.yaml
index 9115885e7985b01fc04977168397888eae1485b1..100524b2bf5d7c5e8719def765cc9d681935299b 100644
--- a/Documentation/devicetree/bindings/regulator/qcom,rpmh-regulator.yaml
+++ b/Documentation/devicetree/bindings/regulator/qcom,rpmh-regulator.yaml
@@ -37,6 +37,7 @@ description: |
       For PM6150, smps1 - smps5, ldo1 - ldo19
       For PM6150L, smps1 - smps8, ldo1 - ldo11, bob
       For PM6350, smps1 - smps5, ldo1 - ldo22
+      For PM6450, smps1 - smps9, ldo1 - ldo28
       For PM660, smps1 - smps6, ldo1 - ldo3, ldo5 - ldo19
       For PM660L, smps1 - smps3, smps5, ldo1 - ldo8, bob
       For PM7325, smps1 - smps8, ldo1 - ldo19
@@ -72,6 +73,7 @@ properties:
       - qcom,pm6150-rpmh-regulators
       - qcom,pm6150l-rpmh-regulators
       - qcom,pm6350-rpmh-regulators
+      - qcom,pm6450-rpmh-regulators
       - qcom,pm660-rpmh-regulators
       - qcom,pm660l-rpmh-regulators
       - qcom,pm7325-rpmh-regulators
@@ -203,6 +205,29 @@ allOf:
         "^vdd-l([14]|1[1367])-supply$": true
         "^vdd-s[1-6]-supply$": true
 
+  - if:
+      properties:
+        compatible:
+          enum:
+            - qcom,pm6450-rpmh-regulators
+    then:
+      properties:
+        vdd-l1-l2-supply: true
+        vdd-l3-supply: true
+        vdd-l4-l6-l10-supply: true
+        vdd-l5-l7-l9-l11-supply: true
+        vdd-l8-supply: true
+        vdd-l12-supply: true
+        vdd-l13-supply: true
+        vdd-l14-l15-l17-supply: true
+        vdd-l16-supply: true
+        vdd-l18-l22-supply: true
+        vdd-l19-l23-supply: true
+        vdd-l20-l21-supply: true
+        vdd-l24-l25-l26-l27-l28-supply: true
+      patternProperties:
+        "^vdd-s[1-9]-supply$": true
+
   - if:
       properties:
         compatible:

-- 
2.55.0

