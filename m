Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548105;
	b=Rm7d+lRrfPAZd2xz1KgVDZ4EiPwZyjQ7V7IWCZ1Mm236vKwCB4fuWVfvppEBZAbP8ehk
	 Laux0zZL5QnAQQZ1R0bqvYX8CLWHoBXUfbAwOENWKzj3Z4lM4g/kcbCkbW5rqafMAJ4QP
	 ekVGaBcj+m8UBx9AzbtygQxiJxOlVmM0cKJjcxxW35Ds+PU6o6K/InKbdSqI6PGGzBU9F
	 huEjwk8d2vYLS0DQHTpLlW/hqGur4ImUUUhbJK9uxsdRkgHeGDVvo3EHr+nes8z8p/8zl
	 CcnxCUNUVGYOveB7TT4cvrpkJwhzLpsA4y9pmoE0R2d1m7hWThga8MKlm5cqzoURbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548105;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=Wqxj3bENWWc/bp9e2fRqxZOXEdGSutcgtR6d38cpKDDS01KtlaHPDCENuZ33bBrg6EII
	 zi1suZfUOsYNf4rtn+N8b5vAitYp7sFG4q68pOuCZrdFbGdZ4JtGCL1FjKIqwdDxkWts/
	 NJ9lVEsz/EVqgIU7FFTlAIuyshDCQv9yZdOcBXN6+CN5g5TXgLdRniOApckCRWZWjShwq
	 6IbMZt4YBMFqQw61amQLbHXQZG+Fy2ZBWsStZKpWvUiELiPOc/9Ez8CMuCx4Tv9duxrwt
	 cMy0p04OxDFOl0iCQbCBLULFySsnNvJP2AMMV3o46BnlTsaW3JX91CXPZQgpX8l9Ecw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfzfNchD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz5XJByv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4855606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4855606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfzfNchD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz5XJByv
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkWeP3195861
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=BfzfNchDEyPqqnrb
	X78LZ4PVTJVzKfakNZcWYkrwAuQmFFxUKC5Wa6R7FqLS32rcZHmiV5dbXlIX+Vwz
	yBZ6mG0UtdPYeYFH9OFjJ09y4S1fdA74JDI3g3jI+Mz2cIK1CnEyyWj1JoDP+rrC
	lW1gH1KDCpOaMAEwCo32MR2rc7kdi9m+aGa6QuUv1GWNgcs0oDqrGVgJgZ8BR4sN
	DqLlZ/Ksf3BiurPAOy3QUJ61ETGz8y0bfNaKN9wwj89aeNUTvxt76atw0cIfwpnk
	WF/SdCaxzInaDTENfMkgBumcDLsW8Pi45Z7Ox9DCEyOwMFOud56TtY057bTaEEQK
	HnphIw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuu7juh0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:41:43 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so8688242a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548102; x=1799152902; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=Iz5XJByvOLPl7WsPqkQ362wVxfxug8Tx9dVAkDd8VAKnJWVhvL7Ym46dp51dtf7xVB
         UmlwiXltjgJTfagL0VqRbcAA+mXDQOAa9u0LuiVD73AA2+pLbDQpxS3Qt3LT7i1lRs0q
         ZnvAiA+3Md3Q1sJMZDFba//s8QUBQwWudKQRFTBkNQs11KNCsvOw4/lONiM6Ub16XALR
         gPVsKXY/tTgrJ5N5TYnCP2nZfsIm/4U9Xmw2qBv0yU8OphjxG79E+U0odIqsfvTAMbIJ
         yiT+5Uges2TpQ4Cg3DlZ36EXTnwxcv4HJhbPs3wVgOgYytyRHPu2h+6Rfkoqwb6i9utg
         dHYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548102; x=1799152902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=cAlUlOyBlRnKrO3xL2FLKgNb2++vK9zvxW1dPraoZ9DIsAZTAJ1HM7aUfHGzdr6qiA
         FqDNKjJi+zSPJ7+XWsyw1X8UhPfgTJfQ/JK6hdlPtjbRr9noGWB5pK2YUttA+JRDO8Nd
         QcgIWUOnqaWhPaDcD/gwoO+cK+SngmFBLt8Js9RVvtMHo47clVMEvgh2gcJZsGh8Xb//
         7zkpp/z+7Wag5Mtcjb2Q2RMonfGcBSjqiNTlTVflphel+JJOb2oevmKd8wdL3pN/oyIS
         f+XnadSWyI9KcWuc22+WnZIJZ/WDPoRhPB4JpWu+roAGpjAZ8zBbDlw+J990QXwDZzTk
         128w==
X-Forwarded-Encrypted: i=1; AL+hErHTEqrG4dfkNMtMmpn+JIc5AKtaOJewx/NySezZTkxTEdd0Ir6HldOGjehRLgvpFRFA6oLL5kkpr5adIGA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQUMbkjIgnWsZYudvFtQL6hAz4DTAnVM+wptGiWfSBWmSF9L1T
	MZUVKS2YlcR7kALJwRtyN+xt7BHRlHj85yevdawyGZTJRpAFJvaL7TQ2+zqktq63syFG+87fQlU
	MNbilTkjwWO7zjHyu/F9tblHm6izjxQ+RdlOX82M0vBi2CbpZaqyk3wT2RCXiony2uz4=
X-Gm-Gg: AZFdTZcLYF6bYjYKXlLEd05aGppCEBhzsLs1izb8xRQmeGElOfT79C9Q1/sZzBNVfhl
	r1f/1jxHO1OLmifLvWwT+40q0vJ1BfBazge9/FpsfJH2X4JfNefemOJYVBVKKylTpf8xMVPlHPw
	7IKtDbO/1QoLQ1fD9xGEzGKTbcuz/Z8GQBksDKpgCeBhqr4J7a1rj/fx4q6o6b4apGfhcKk0JtE
	XRkCQ+196kBi48/k/DwQfxYdfeeL/jDJznUiJmsaxB76Gf2Oz7UVoyBMJSc3ZE7DnKoooWFEHJf
	mlw1J2cPeG9BS9D6PVjZTpbfhWxQwr7bEoVL83pitw4LElDUtcHPJHHQepM7q0FfSe/9AO2D7Q1
	fl1GcqvRQ8cJzQEmR+T9zl6+gDLkRm/Df4u4yJzvJCZYUae6RY4He+09HwgC0lswY3ixiLR2oCO
	5wi6jEeOlpaCBiTA==
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17981268a91.47.1798548102195;
        Tue, 29 Dec 2026 04:41:42 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17981244a91.47.1798548101689;
        Tue, 29 Dec 2026 04:41:41 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:25 +0530
Subject: [PATCH v10 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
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
Message-Id: <20261229-pm8010_i2c_support-v10-1-8aa52effc7c0@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=aqEIBxHPMzkQUaJWjJ6SpxDr+aIgOTav13bZsFWE6lxi6Y3Dp7U7DaS/ziHKHZzWW9ECGgBJh
 QQP1qC02ctvCboSDR8bKUz68rdXs6Z5FbK/1A6HsLzdbJBd9ql8ZRJz
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX3egjcwCpmBF/
 uVBgvwCaYU75ccIEAe8I41X63HTbtXrquEFR/Al4v/upxxnGfSx8gA5z7HTJ3/tmLFOdoXvtW5w
 ikljEVCFWgsLYPUJev+JZqI5V7vMfVo=
X-Authority-Analysis: v=2.4 cv=QqfLTlyd c=1 sm=1 tr=0 ts=6b33aa87 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: Yl5NzTu_h9gzMPm-4Ne4J_g8B-tlhdo1
X-Proofpoint-GUID: Yl5NzTu_h9gzMPm-4Ne4J_g8B-tlhdo1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXyYy4WNKdqCxm
 RwwhZhkejBM2/t2zG61BrPdl/+VkreiI+aV2RIwG+R5/fXwUOpoumtePnqrb3doBt/gY4C64rQH
 qT+z/cw0sq3BmGv8AA+asyeyNlTguJg8f48Pzb24K7uAQswVDUjxwxNn1JL/OVeAuwrcO/mdir7
 UvAb0VvNK+TnJwNR1Zs7ELM2Wv2JI/ERt096xVbHtfvw2++MFYDBlur/y4r0d6mCAZg5dvAcz44
 QUxpUHZvCbWc/jPD7N2DTnoMw3EZgcOsfC8iiltfCqYQelbDZaHbheG8FYnOpfF8vhzzcnGC/my
 //+OPlrsUDYjE1k7usAjgXZwI6uARKmtud8mIAiP3UziieP+/HjJHKUshGK/01i/IOcU+6xjDxn
 uKk++KvRta87GTMeEXsDbVv4AgB8NhlFMIBL886ZbEuQTsH8z+8h7DRTg/HYfyYhzY3PcXftDJ3
 EAB6Mhozcqbz6sZMcFw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 clxscore=1015 phishscore=0
 priorityscore=1501 bulkscore=0 impostorscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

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
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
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

