Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984751;
	b=aortlkwjpT1OLMadBgNNHeuqKwGnSryya2HF8cZ7pk56FiEDs4RLoj3lmpz0lOfGP0Iv
	 WMTgL/FrV3f92SjwIUkejbrAyUT1sOaesyZBYmRvm8t4qxOhOWXyi/A92cW2h3ciTgR0s
	 rZW8n+9gmY5jerMzLcazNtvJpWCwGT+URrE6lyxi45V29CsMa7HnV3sUJQ/m4ML95xL/k
	 Hj2YFN0g9E7lLpscYX+H1asfppqQp2TyLdaRiLag6d/gS5POxlY+Yy7pdPmfB+IAbSjyH
	 qK3/uSR8OJD1bjAX7tRQ8QVLHSUdwgejLHiV581Nygl6/0SeCpFn8W46ttu3ClgyMmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0AMnMIIfuUGAA/TdJn0Z8rMK3FCvk/rRaSjXTKdWZ2Y=;
	b=JyUopc8K4RzMSyZIhI4XAJVZqD/45tU+LGvCV/wM1sIPuJiUaP4blxRlIT7Rhkcaw4JY
	 cV4Xj4F49ezwjh8u5Rk/M7SJE2yCYQ1C4ctb8LEtyfbeiw0WlzTrZ9KVQy6a70/L0D/gb
	 biVvz3umheANa7WlwMfSt4s5/sTfytV/eBAB+Ers5npAEyQx4lwSqXriVjvp2ZF0rjul2
	 x2UZ0IGtfUcwgriex9tAL/4Ndy9BKHTDUX6f7caQLy7uG14JKbA2oCoe7kC6XEQLa9F5f
	 29rx1v391xwRpT8qi5cuKub85S/OMCRrC+VLnwCKVbO2nvOD0AaT3UZFWkmybteHW5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZNnUjWx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPyUQv0Y;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57458606A695
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57458606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RZNnUjWx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IPyUQv0Y
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pBax074126
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0AMnMIIfuUGAA/TdJn0Z8rMK3FCvk/rRaSjXTKdWZ2Y=; b=RZNnUjWxPIX68pn4
	GW0i3V/Pfg9kULz9fW6n4CfVUK2UDGO3HP/c6sJ353mP9cAYjRtu+Pg4gklzjdew
	IGy936cq+UJYE3k9aBZtOwQHqDDQ/rWolOe4w3iV2FiTfdahxdcclmC+RSSr0Rin
	/9GXwQWxOyZApDokKBfQFRX+scGO20ZSPnH/Cf6Zm+puP3vQXi/sNznv5T3TSxBf
	89YNCBPgpWd5FGNqj24eJv9F1cCPJMm2GA71LRB9o5VHfBRzNcLkUq6Updw5WGL1
	PBjJHw+8c+Hfk0ny7L6ri/xFO1Lg5eZED3IOkhnOkrTeNQo2+tBIAKsKexQyBYjP
	imoeNA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt90w0d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:25:50 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94964828890so18818585a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984750; x=1797589550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AMnMIIfuUGAA/TdJn0Z8rMK3FCvk/rRaSjXTKdWZ2Y=;
        b=IPyUQv0Yw+93XiLm29zIRNVudpBwbF8CkDQ/YdVtpJFYxZ8mk2PELmbQlKGlebFY/O
         rxKNvmWFQXAvqy/AR4J9F8v0f7ykZxyzkxQR8fX+ioFUwDC+1jMjO+84dBjOfJOhJ+cv
         eFObRd3tRhrCnUZoHSOmg/EbGYluyZkPG5CMJ+afn6SQGqXmzyUJOVteYGzWx2LbiRs5
         cWbwiQX0aRKGm17qnVMs/JyfJ1+tt75JY8Xb3Xf8OTi35TuNs0sl+/Z45/xFEjl3q9qI
         vngTVq5bH2Cjt4LtupXwAf+GaO3vJGqIqkNzLWBlCwM0+fz007m4uGu5akyzgdQqCFoB
         EZ0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984750; x=1797589550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0AMnMIIfuUGAA/TdJn0Z8rMK3FCvk/rRaSjXTKdWZ2Y=;
        b=BHmj+rGKSpmQ2KJSYwxmz+g3Eie/QQP3+BfBwzGJVxk8wVGSf6TNQN3Iv9WcG41x6h
         c7e8hA/P0ZkOCExVuwsSEAZvEEOmifSIIgzsnsxIlaG0gSzNPaKURzXSP+s3fhX9/3qI
         voAlCVH2Nkl8vls58y8Z/gOeTG3mVFE4uCDJhXwZVXogmMMe60WFwC88E9tvTZK//VvL
         cmeTqb3bBKQosybvwCBEk09fouVLymZxGORIAGnVDCRs+hPaEjk67eb8KY6r0dybASAI
         WVxQKMfK2go8w7lA+ic3S8dHabwyV2BuTaAptQ2WZL+JHbVtsSyTNO7RmACPvbNzlTlO
         4PFQ==
X-Forwarded-Encrypted: i=1; AL+hErHB5co9379NZd//WKO4YZhUOkGxfdRPey9vyboTrpUnU5SZzCLbrwqVRmvaGOeyxzNC5KuiDRZC6L+V4tc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQwONRXtsfDENuuxP4O3FGCfsReWS3XkqjicvljbLmeMV2Uo96
	pWVRYuyLuCWTfunRFGy121z4EvqbB7Oo5c7+4epEQnvTRKRr9H7EKwwmHMbkdMSFX5ySv3ghZGT
	AjSeEqLy9R9TEbXHRqlC1lxY8wFi0y8VIDRdvpvY2DElD0oJ79hQHfcqi+qhgmwqjR1I=
X-Gm-Gg: AZFdTZfH1D05qzPgaTkOcHIxz6UozKEEk3Avyr2BRCyqguM7TQMeI3wrbdzOw6WstTq
	oJVxZ2y3YinEpcX/+kAb8BSBA0roElpHPcZsOCV2lWB/IPfmMeGsPnv0H1ePl98thAUik9JxA3g
	Wyy6+p6ajE5VfM+XvsM+ZJTx92zVBK8LOENapFAFxUecnaN8Oe+3rPW5hxbjY7naIaWQcIQ4O54
	CAjCNvjN22qgJ0N6GkP1EvbjF+0JSR1S07vw4ogRynKLr9uEROq6tplam+SkzTpQCcQaerXIjYk
	46Z/RdAfhxHF40n59N7ItRSeH/AGzMHUnQlk+GwdBAZcO9hREodE8WJoSaBZXHyVDZIs2eFVgKY
	Udy/Xyrkb83O54hMy+lsjFuAcfRIwmBMtcbFOrUJ7kSlklnSYtLxYjv84FOVWAqpj4xA49Q8udm
	86haPZ1Ig=
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr42601836d6.2.1796984749411;
        Fri, 11 Dec 2026 02:25:49 -0800 (PST)
X-Received: by 2002:a05:6214:1943:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923e4a1bc1amr42601146d6.2.1796984748791;
        Fri, 11 Dec 2026 02:25:48 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:21bf:2c0c:798d:29ab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm4641578f8f.25.2026.12.11.02.25.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:25:48 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:25:41 +0100
Subject: [PATCH 2/2] regulator: qcom-rpmh: Add PM6450 support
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
Message-Id: <20261211-topic-pm6450-v1-2-ae42ffce37d0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796984743; l=3859;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=b/3W9k3Vn1NbuCYBgzovX30Z2ohqC9zvvU/ZD8G283M=;
 b=E4NcE4YIf6e0uCcTbeaOrV5E0IOfRAzHXIAfs2sKfbosBqk//Pl5V0z9eLFh3EOFmjUnHg+u8
 MtAp1bBEezkC01E2i5Ga/380+p5K1ncSpvdS4CDJUtpy6Z4oX3j6Cdv
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX44x90oKvmkys
 wWNeKkqnU2bREavSHN+Z1Jy70mU6oZF8PbDeDm+6fEHyrLwXsW9d5I5Pmw8MzlqAxLFwV6JyoNC
 kc6Pngk4DdDQoOL3/ox/pVYFtwnQMKY=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bcfae cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=0NzjfuT9cp0SsBxZG6cA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: iR1XRpscx2VMECTcGRY_NfcP626TMrqk
X-Proofpoint-ORIG-GUID: iR1XRpscx2VMECTcGRY_NfcP626TMrqk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX7YpE/1Poeq7D
 CUjjFx3t5TBvlDLS1hv0AX8sQzXBYbO0PZxPjR+2wgxweUlckf0EpQ4Xv9p+iHS4NH/ilvdZhEH
 8a5o5flJ2hGVjp9gHPkAMojaOPNB/biOCe0wLGQbRmYkQS6gN0dGfkszo0uENFXAtFUpy1Cn0vO
 fBxr7eMmkowIY1y0Uz+jWf0M5ydWVgZ+5SgjJbjd6nSs0Ra7pKQLsy3eopkzyi6GQP//4gWRGQp
 +Q/btFV70MsTlIks8F8cKWkPp8yUjSQhUCTBZAsdFGhgt8bIwOb/Kqylme9b/CxL3I26ctIMcI0
 F9A3TtffKjZ0ypwuxV+XF2YSa3HJOE5uMJjOkB9bEvq3wpotYsZBpp7IHmzalTAKsY9ZY5eqr0i
 9f1rX1yHBAE1BWTHC5cElooA0f9Wj4GYu5BxsMJ2uVkEc9iJk5XwA58rVPDjW3RhBsoaFwGNYwr
 sJB0/2RHQprGfuTdkyg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

PM6450 has 9 SMPS and 28 LDO rails. Describe them all.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/regulator/qcom-rpmh-regulator.c | 45 +++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/regulator/qcom-rpmh-regulator.c b/drivers/regulator/qcom-rpmh-regulator.c
index da4764ffa632572d6ba8afbdf04ec2ce43793c12..61507d75612149aa321bf05732453b91e05b1c87 100644
--- a/drivers/regulator/qcom-rpmh-regulator.c
+++ b/drivers/regulator/qcom-rpmh-regulator.c
@@ -1619,6 +1619,47 @@ static const struct rpmh_vreg_init_data pm6350_vreg_data[] = {
 	RPMH_VREG("ldo22",  LDO,  22, &pmic5_nldo,      "vdd-l15-l19-l22"),
 };
 
+static const struct rpmh_vreg_init_data pm6450_vreg_data[] = {
+	RPMH_VREG("smps1",  SMPS, 1,  &pmic5_ftsmps510, "vdd-s1"),
+	RPMH_VREG("smps2",  SMPS, 2,  &pmic5_ftsmps510, "vdd-s2"),
+	RPMH_VREG("smps3",  SMPS, 3,  &pmic5_ftsmps510, "vdd-s3"),
+	RPMH_VREG("smps4",  SMPS, 4,  &pmic5_ftsmps510, "vdd-s4"),
+	RPMH_VREG("smps5",  SMPS, 5,  &pmic5_ftsmps510, "vdd-s5"),
+	RPMH_VREG("smps6",  SMPS, 6,  &pmic5_ftsmps510, "vdd-s6"),
+	RPMH_VREG("smps7",  SMPS, 7,  &pmic5_ftsmps510, "vdd-s7"),
+	RPMH_VREG("smps8",  SMPS, 8,  &pmic5_hfsmps510, "vdd-s8"),
+	RPMH_VREG("smps9",  SMPS, 9,  &pmic5_hfsmps510, "vdd-s9"),
+	RPMH_VREG("ldo1",   LDO,  1,  &pmic5_nldo,      "vdd-l1-l2"),
+	RPMH_VREG("ldo2",   LDO,  2,  &pmic5_nldo,      "vdd-l1-l2"),
+	RPMH_VREG("ldo3",   LDO,  3,  &pmic5_nldo,      "vdd-l3"),
+	RPMH_VREG("ldo4",   LDO,  4,  &pmic5_nldo,      "vdd-l4-l6-l10"),
+	RPMH_VREG("ldo5",   LDO,  5,  &pmic5_nldo,      "vdd-l5-l7-l9-l11"),
+	RPMH_VREG("ldo6",   LDO,  6,  &pmic5_nldo,      "vdd-l4-l6-l10"),
+	RPMH_VREG("ldo7",   LDO,  7,  &pmic5_nldo,      "vdd-l5-l7-l9-l11"),
+	RPMH_VREG("ldo8",   LDO,  8,  &pmic5_nldo,      "vdd-l8"),
+	RPMH_VREG("ldo9",   LDO,  9,  &pmic5_nldo,      "vdd-l5-l7-l9-l11"),
+	RPMH_VREG("ldo10",  LDO,  10, &pmic5_nldo,      "vdd-l4-l6-l10"),
+	RPMH_VREG("ldo11",  LDO,  11, &pmic5_nldo,      "vdd-l5-l7-l9-l11"),
+	RPMH_VREG("ldo12",  LDO,  12, &pmic5_nldo,      "vdd-l12"),
+	RPMH_VREG("ldo13",  LDO,  13, &pmic5_nldo,      "vdd-l13"),
+	RPMH_VREG("ldo14",  LDO,  14, &pmic5_nldo,      "vdd-l14-l15-l17"),
+	RPMH_VREG("ldo15",  LDO,  15, &pmic5_nldo,      "vdd-l14-l15-l17"),
+	RPMH_VREG("ldo16",  LDO,  16, &pmic5_nldo,      "vdd-l16"),
+	RPMH_VREG("ldo17",  LDO,  17, &pmic5_nldo,      "vdd-l14-l15-l17"),
+	RPMH_VREG("ldo18",  LDO,  18, &pmic5_pldo_lv,   "vdd-l18-l22"),
+	RPMH_VREG("ldo19",  LDO,  19, &pmic5_pldo_lv,   "vdd-l19-l23"),
+	RPMH_VREG("ldo20",  LDO,  20, &pmic5_pldo_lv,   "vdd-l20-l21"),
+	RPMH_VREG("ldo21",  LDO,  21, &pmic5_pldo_lv,   "vdd-l20-l21"),
+	RPMH_VREG("ldo22",  LDO,  22, &pmic5_pldo_lv,   "vdd-l18-l22"),
+	RPMH_VREG("ldo23",  LDO,  23, &pmic5_pldo_lv,   "vdd-l19-l23"),
+	RPMH_VREG("ldo24",  LDO,  24, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	RPMH_VREG("ldo25",  LDO,  25, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	RPMH_VREG("ldo26",  LDO,  26, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	RPMH_VREG("ldo27",  LDO,  27, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	RPMH_VREG("ldo28",  LDO,  28, &pmic5_pldo,      "vdd-l24-l25-l26-l27-l28"),
+	{}
+};
+
 static const struct rpmh_vreg_init_data pmcx0102_vreg_data[] = {
 	RPMH_VREG("smps1",   SMPS, 1,    &pmic5_ftsmps530, "vdd-s1"),
 	RPMH_VREG("smps2",   SMPS, 2,    &pmic5_ftsmps530, "vdd-s2"),
@@ -2056,6 +2097,10 @@ static const struct of_device_id __maybe_unused rpmh_regulator_match_table[] = {
 		.compatible = "qcom,pm6350-rpmh-regulators",
 		.data = pm6350_vreg_data,
 	},
+	{
+		.compatible = "qcom,pm6450-rpmh-regulators",
+		.data = pm6450_vreg_data,
+	},
 	{
 		.compatible = "qcom,pmc8180-rpmh-regulators",
 		.data = pm8150_vreg_data,

-- 
2.55.0

