Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363446;
	b=npYbSBbs9rkYPgnLdm6rhEj0YQ1W7lQfsuPsOLMWfei86dm8KukO8ZWuzWbrXWDQn2zU
	 +Lu1eZvuePL+cRLDuVd305niA4WrvypGj1NRgK9EVMZVE8whgEBMxKnoY8bwfyT+OgvJ9
	 SGAeBUHsqvrGIfrTMjGSLB+5qZVdivtMU6BV88k7qyLA2DoJ6rJ+KUh2YKgP10ISTPbEK
	 UPXPtDoEOeLBwjbfIvItOBSHvBKyhn+FAzKvFRMjUoqbmy7waHXIsx8nFIdIh0FEgmiU8
	 Vv+xQMj3HsK8moW5NXikJ+j8bkJnA3fHu2nZ2v48W1rHILd+qwVMYPhiNqvIvTV8qTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
	b=pHVVvu/a0epBThLUEIi0hfguZOSerbpyDPunvOOKY1sw9pHSybBnsttgvGl9pfZhkfRg
	 IpIbLZusX6OZ3b1XI+GZxntTVV5+8Mr7srRJDqwDZKD5Avvhl4WN9DtfQpos25X82+sPU
	 teR1HUEezg91mGChTmGiDlm6xrAahNmgm6lQhIUiKtGK11awtZYRFVCwjaCRqwHcaW9cx
	 SDtltV+aa74nXBLAnrCEaQghsh932LwSLoFDHu+gB8bZIeBLfk4dpcZKP8hYiADJ05MMN
	 /G/sFw1qNnbO5mBoO2HS1v7TIIYjbyx59ZS8vRGbKf8dhlx7sg5O7dTtT7OSerdRLlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjRgiSPH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D1fNSSzI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED40606A33E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED40606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pjRgiSPH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D1fNSSzI
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45IV1m3650129
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 05:50:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=; b=pjRgiSPHUkvzI6+g
	cp5+h01OOyeL7x3fsbQlbWdIwTIOoYUzlsNecFdZ5izu/tTZML0omdt3YivY/rlF
	8e07EBh/q/sSQ8vebY2VICbDm8M2jnbvVwI9FirxFBBMOb2nsGMl0sswJMH9WDMJ
	kDl3epT6pp4qyP67UlBUMR9uTv4mmgb9vEOIS2lY9hiMqnyybUIcL3IMD6zfRER0
	XlVBUViljpUWmDkK0CbTA6huLzDjF+9n5Dx7cUcKiigV47gT2qca5a9DEUzfFbmN
	yEjZSAFdfw5YBF41PbGmpg7O5MJAmB7hLWTvGNuEeNYW5JOrFCRSgpcIzLOsnsSv
	g2Lw9w==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w84cn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:50:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so887829a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:50:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363443; x=1796968243; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
        b=D1fNSSzInOZyXawafuSW2grBktDwVPJIxAJ75pDtemD63B7oSaQLoU7r5rbBRDEhDk
         am14TZKE97WyA+yz34UnxN8bQ599racfiWz+s388+W9hq8b2QkxTAb7kVFrPx7N5b1QL
         roclSXmac068AAIkTNo7DDMHU6l8yPw0zmGeuHq1LjOA5pL3WProwHlDtMol05dmaG8G
         9QwQhcYC9D6Q7eOztOHy4r53rhQFpdVm2+xXKXU9zIZwVW5IxfruElsE3MdOyRPHFPSZ
         mSQ7EonEk7biS5gcMhv/rl/L8y1IG36rTlOB2GpJELZkjO4eY3Joaciv8kVp0/+jORKT
         RVtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363443; x=1796968243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SKMC9U6P5ZQXqneqw6BW3h0sTTYk8IBckDvZQT3FmZs=;
        b=jHBwUQvhbGNuJQ0VhSma8BRT2IctqGRt74PGKG531zpnQzaQhzUDkL5rKo7Bj5j9Ez
         KOw84rWlovc2E2t8CBxSEUWYTXOGLSxvhqMjhXJmJY1mmbQwuU9J4yQOwGKocHth55pR
         KHhguafw8Plhj8gpdvh0zgvtSLLXWtSI6iVHZJfHuqxFCGZWXV0qSSdkQeLhVDtbLIVi
         jX3+wiDLbla9nBtZfYSJNz4QB4ie0SwrIp6E6QT2kH5DRnnNZLFruFszJewweXG5nUfd
         cBWtuUx6VjysX3lof6W95les1dQcbAUq3EKIGBzx1KTFVULmq8+J1+FMKLT+/CVVYYI0
         Ppfg==
X-Forwarded-Encrypted: i=1; AL+hErEirojhL6/ataY7rP39dNRwgErInhFNRxmbSb7rdxESQeI3pGJhmCsPGrkOOlnKtjtJpmEB2syC581PAn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z85eVVEvaVNg+s3mjf2q5BY1tjx27WKJ2jOb+B5BF6C1dLMfn85
	efc4h41iArgmeBP6QXW2xo6IXDeOJ4Of7EvuKWGkTObJesLPt3x+ehTfaOvx51Dd4cexUi2bAdq
	iSoZOUVmuLZ16slWveOT1mg8fUUdP+X8VGZyN4wSZvDF6Pk7i5xP6t1aEQxBVBZc2B8A=
X-Gm-Gg: AZFdTZdP+Vo8AT6cTzLse/o66cUMlN8Hfv18Q2RMOyi1PYQpplZm3eBrFkqdbqxslaQ
	YBCH7DjdcR9D2Zo14lDl0wOJ1C+4k8FIAwOEBY6/yQrRlu4mA+fAca417MED6Qt1bsTklgKqPwb
	ngUks1gzRe8vOux4RikhVbam7+n0vigq4tAtc56uiLT79wt8YVU8biDGLylEsTp3oe8F04tLG0v
	+iN0Idhc1rReJhFo9z2iOaIB+nnZ1qnCj5y1/CMzPdsKV0W5sEKVZgkeij6rX716hNqWkF0bcGz
	A4hPnkWGqrYmcwtLsaLxNS+z57W+OXigPj31CkO9C259dh4AiA21oYxShC9Dr6i4+jauBzdcDup
	A2Zc/I2rRUZFpG5euBEQuNqVOCxhJpu80tGsvGNknq7++1sS2b7KWfbcHXFEDV0JItIQp
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr847389a91.53.1796363443522;
        Thu, 03 Dec 2026 21:50:43 -0800 (PST)
X-Received: by 2002:a17:90b:2ccb:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b5e06a49femr847361a91.53.1796363443119;
        Thu, 03 Dec 2026 21:50:43 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.50.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:50:42 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:02 +0530
Subject: [PATCH v6 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261204-pm8010_i2c_support-v6-1-55c4146e1bd4@oss.qualcomm.com>
References: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
In-Reply-To: <20261204-pm8010_i2c_support-v6-0-55c4146e1bd4@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=1149;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=KZ9fG+H1Q7DY9ESZBQ4IQWSPZb00DXIlq+MsGsgkCzI=;
 b=+1h9NTi72WbM55TRSblLR2fKL0ADhTWpRgoMxgyq3uXMMnoYU7/fzIg0ITbPaiOAVEJxCbI2z
 jrCPJ3sZDVdCMJ+exS0pi0ZKmAqY5+C9QNdhi/rUwdzIRvfkW/1EGm5
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX8rNdSz+uUZOu
 IMcPwf1M1dP/C+5MajitKMr9XgQGyyKqBp6XtKzyr9BshHgo0CeG6rQvYPEghhN8eNBBZnxeIej
 7JfMDP+Gf9t+CEEJ37TiZ/RPatNOvOVQUtI4vFOSd/nvk1+J/qon/G0zkLhP5mIuXA+WNwfsUQY
 j3OqSpaWv3/XFjxtyb2ph5W0tsaFTujNzqcN1JaETqivdH17JKerL9fC2YwhhgCH5PBcDtRCmqm
 o36HAZMinhKTe6YXb5eeUnebrB8eVLu6Hj8b8sy66Jmfo3ALPqF/dh66Vl4QNyO9t+NVLdKPcEd
 Mg7LmDuV6aNyf/vFXX7jAZZ0ypKYuA8wXfj7HJYyjnDcHoFPavTm+8JXWdeucR8wf05W+0j/ESI
 wGC9pxZ9JN0yyNncloIZWkzS6R5qc6DaY9iy289Vo2UqZedOLo3qT7+9is1pQCB9jtfh9Ra//mM
 6Le8EcCsQjZzND08FUw==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b1254b4 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX+5lCRBIPP2tw
 m5Co7EnxBTwm2fobbwcyB1i7YlP4QwU26B2zncKPXwdGqEge/EWG6DYMyHoFV0JhG90xPbIOCD7
 zZdXu/1RpIsxxchO9vjxizXgACVfnkI=
X-Proofpoint-GUID: m8waQzAmqw1kTtdfI8yGljkxOLRiSKxb
X-Proofpoint-ORIG-GUID: m8waQzAmqw1kTtdfI8yGljkxOLRiSKxb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

