Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363480;
	b=2mwSo6TlL3vx9LnrY2uHhRChBtJ16EGiwU34xR4Qt6Ccmt+lkxfXnGDbbyokh5BHSc6O
	 K/orBa7Ot0xTgiemwMcpieM9NNuCJt/xOFMRCq6t2ik0+xweqNjmPDSHQhbzrTnh20IeV
	 Z58UyBlUPuYp/Z4Ofvsfi8po+RsS21gGEp/Y87rCkrvidQ34Fk/icGYjjZtMUQAlkF+GP
	 vq+PFNGa4X/r3/CM1yT81SbQtBjXWacf86M0aLNmMch4nIZYJgSKuENX/Pp7PYcHIqC2q
	 rdy0Hnlhx5s42kihJV8yIQVo99Wi8cHLHFOF6BrxRWihXMHlu4QWb6AA4ypcVTEryMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
	b=cY1N/V3DPzAXmPr9SNUtNwXz+xpvM+hRHWPXrj95qO0VxwJtoAroLaCVqhhV75bdGa7y
	 zbZad63hueCK8K43GvnqEfFUo0zH3st0dt++srM4ZhWyCXfiiXggn9wEJWrVJFskNg+hv
	 00iBe5fNS+X1w7TrCMHlvps+2UAZYHkJpdGM6r5jMBlHvAxuhVmARSwOgbN4X7KZ6hszV
	 rarXXTiRDZTgicNJVekbdx54zc0kdP6SSIbXlxUmEIFPI3h+NI40k9lsIhYq4EdWTiyx5
	 3vsM/ZMtuTXDh8tnMp6qddarMVOv+moRPnoJ96GT/DXyQIDj623Tx24m2BQWGunfKDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knWru3vN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fj8AbFvV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A89DE606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A89DE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=knWru3vN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fj8AbFvV
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45K1Ox1546884
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 05:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=; b=knWru3vNJEMBjcmj
	RYHc127Kx3tLGH9vd8n3F0CykYLznAQLeTHrU0nF9homNnlZnj87r90PAyed4gFV
	RBBn3jgLCSBzF/DZF+TzXfrIZWeR+/r3jitow7gfi46yTouYneHWRz5shR9RXFZr
	x2KW0NxZ8meayAhZ7+bt/L/bWi5u+PmBEoU9xUJpPkSFP84RNgPYzerm/KaxmOVY
	eONhWE0XGm9OhZl++hHIV1L4HAtSKcniBKQW+8qzNAUUlR+nRcmWTA+Lq/wjWvJT
	ji9cqNy5KdDvX0shi8sFjeX8M/YWgf8ZMFz5p23ffc4/Y5s2ohBivDCqXFPKC7eN
	lLsBVw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8ng3p2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:51:18 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so829093a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363477; x=1796968277; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
        b=fj8AbFvVKbEtuIsCyZXnD8FdiQsPDsHN16DT8MQ2gSiXfaF1w1ZXCirCDDtMraFH7p
         Dp58nUgNH1IVx09q1UdomEMpwkEbg/4QowbHBCk3o2vf1i41TV3yKdKOva4Cd1hJLVTS
         4FWFin7Gt7yAwU4uOsyPpgBamFE23IlayOVZqpEW7iYRVTp4m6Yd/5XzaGeegU1fPPZS
         3cU4vVrlcoEMlAw7GQct4EGefhtic26rZsEhnqxO+FPKiXWchulR1b5VjZiOxKTJDhYE
         CH/8kGQ/woMBNTv7hQxqdqeVAyrBHoPOXYkQJv+jQIEk2pLiQmJq5PUtdyRNPs1gu4Iz
         spDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363477; x=1796968277;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=INXBz3MAuxsIB+dcDC1D5/ZjR1EdJAvwxCA+VhF1HmY=;
        b=RLlCuCOFnJD0GYuKmAonDQo913laDKMqFXxWy2DN1ZxseqRa5K0NUzxDG4g8Lx9LwU
         iHY4HrJ+rzEsIfH76Cy1Ftboy+AmmXsVC4awQed4zcx8/FX/FrhHdKIiiId6IDYssB2X
         LKvMDBTmWlLzlx5BIfuIasUdY2osqDXQH8xMPnWugjIOfrOf0NAj7ucqjIEchOtmI9B0
         4ErDEYAXRpDC8vmYX7C7Xljo89vJKN825DEQiEqtM3xlZ5Kv1pqkf8agN8iADvya3osg
         xyLZwEDLKNnnaNA/6yZw/rDIhs7Sp5SzTBqN9Fj9ABqXZFAnu8v5WdRKXga1NSnKy7U7
         fVVg==
X-Forwarded-Encrypted: i=1; AL+hErFGa/kIxXGFcOvPFhKKCYAGsnIusXxDBDr7kyqwGlAVEgQKjK47pT616LMC05fKckiPmoedHz9yg2zHhVA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8gQRpXfav+shETpJKyca0WMK0ifnEhJa812U9MUcGtrDNbzn0j
	eJD1QHvDrxqWaa/T7JbZ5ABqDy4iXE8cgxAJnG6EBmQLKP5HtKpMSy8utd1Qbhmel9+KvP55W9s
	NJ7ST6WzoTsUZTDDk6Id9Ez5i7VOlFqBLCOaJIOAreb9XrH3IeJm/jJd7nTZ0K7ZSg1s=
X-Gm-Gg: AZFdTZdoeQEsiBs/8lpDNHjZ5tiusrmt/c+oKgFD9lsntOqPuole7zxPkD+3PGPP3yG
	NOP6k2nXz+zHjDwveEe1QQUIQP5zSAd4oewIi6lrned5QYF1NSve7AuoISJ0Fl+lrNtdwg/N7by
	6LR5nTQBxF2SMhmmRu/gIlkf4xsUGOrk4l/zyK52G8beAaH6ack6mQpFWWblP0cPfdWDoi9WHtq
	yen4GJHfLb7elH6LaqPa7Cw1//dT4r9SlWSBAxZcibkPTQomQY8qZpXM+h5eYmuxGL5r8IYZjL3
	s5rp5jE7AhJP+DcYcCAnvj6bc2hZRaHZDnNFYEYLgEiGuKwshDK4YJJwTyfiY5ClAjyr3+2xFRe
	C2hz3GRr064bFk0VOA8n0dScbfpNt3P4kPT66acqtVGHojM3s3hLth2V9sWh/zAdpzdda
X-Received: by 2002:a17:90b:2b4d:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b5e063eb61mr784422a91.12.1796363477505;
        Thu, 03 Dec 2026 21:51:17 -0800 (PST)
X-Received: by 2002:a17:90b:2b4d:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b5e063eb61mr784401a91.12.1796363477095;
        Thu, 03 Dec 2026 21:51:17 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:16 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:08 +0530
Subject: [PATCH v6 7/8] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261204-pm8010_i2c_support-v6-7-55c4146e1bd4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=1341;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=ctmBmEEISolVZCH4Je9OW6VvzJxryq5edQfZJfZlgxs=;
 b=IHtemtCECS1DibLEianMZ//3TeFoDrc5ash1Nj3BlxNMUXmlJHBSrN8SxfgKQGUxF2GioAfkd
 4CsShQD2pRnDENyiSPv5XxCM0cXNZf7BjyDT0kY1ioPdvh4QLGyjq23
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-ORIG-GUID: ou51-FgatxCiB_7rZEtRStHiLr1aSg_N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX6LjmXXDSRIxa
 X1b/8V4fPuNedxJHd5+G9OBpsOQ/d1zD/bzDaEIgRAzO5lA1xGdXUKqNtUXA4jn0WBtrdSD4lug
 Ep0oCWmdCVDmuVvk3DDDsxbyLyZzaNg=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b1254d6 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Su-V-MYFMjrvs2extU4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX6wQuui9M0dWW
 w1zZc8WrnMor7wHaAeoKQkaDuu7/cLbAWQktvNADojdkOECXXBkWSgAH6jY7dX43FKR/q9CfPF9
 dyULilaSxdNbNAp43w7GLjSm2aOF3nRLkJ4XS2iklj2ND2Z6RlCZPAuI04CwJw+m2jTAYKBqYMC
 kj7o1QObsQMr8GBnXmOaxBMPP+x9jb4F7KTRhmXpPcOy/NPMot/MUvFZrS3fJznmPcS1uL2Yc+y
 G4PR+RTdLsQdYy7s5tZEDGlb0eDDbwg6GQ8JeWn0qgCScTKT7lrdwANPWo9vsfK+XABZVZ/GnRd
 fVapJ7fDQIU4js0g69lCZYSh/9rAC+fkrGk/kuRExBRUCmPIpPR1UyfaS/QDURZoxdUPLJJ1yll
 aINJl+8Bywl0VV1Vn28m2PDuqZKfFdm/Wfyn3Wpn1sqWHYCc3qN0H97bAUtbzmz+cF7Xeo9ergO
 7glX3/5dX6AZ7IQG3LA==
X-Proofpoint-GUID: ou51-FgatxCiB_7rZEtRStHiLr1aSg_N
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 64d4e26d16fa..e6f2f1a9614a 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -121,7 +121,6 @@ allOf:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -130,10 +129,11 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
+dependencies:
+  interrupt-controller: [ interrupts, "#interrupt-cells" ]
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

