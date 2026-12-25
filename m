Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216123;
	b=zIgxBQNbuLS1tEsrI+v3C01TDIMycI5J1eG6pzFTax9PxleVfn1cYdXjVdslOnL+OEpV
	 p6eIRLmEIU202xVICv0F4lFFdfndSVbNPXZ4Bqvp1ay77Q82csWMBlnHO4CnJoE5L/eo5
	 +oAuaQX8AfRDbLSwyCMBzZOEpanbAnQTK+XecXCu9QpPvbCu7iX31wdaSY360XlZpOLvQ
	 ia/w1Npftvg5TyK1Cm7xWdBEVWQWyMSTu4jBOJDFjWKxXukLtpx76OF8r00By/Zmk9Ztr
	 mGFg57Z9L6rZMtIu8VZN6j6GgcEzgTKYM1FmcSKo0VOtKcD7+b4oMpJYCB8grThpoOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
	b=W0QNx9Q+VleGi23CbwChuj5Bk2mRFouBTdAT52R4rEjc4YT4QoB9bEoD3gNjERx9GV2r
	 pLViMv+DCUm7Km8KcNAHW+Es0gI0uKIasHmIlCzc0c8Iuc8vburW/1xw4TofVtJnD1fXF
	 v9Lmf+YSutXAmMrHAolCNc6Ini7blJLn1aUOtkFDnvuRqM4QY7ifc8TOuNQeqD5kiWTQV
	 +I/vPWU2lpqIVIbHYWlqLRRXRQv7uIBTbSNpTZ4UXXR9UsWRSumTr5qQcTafQbZslBqbJ
	 4VXGiqX2YbZlPhS81nI4SFZixvOxrBLqWmq6uk4EyQqaQNa70sat9VTvkKgx6buTuCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XC5Nidjn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icmIo4n7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF33606A326
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF33606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XC5Nidjn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icmIo4n7
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1DqF3903357
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=; b=XC5NidjnQM0JF2zn
	fjqDWabPGRN15xv6PkUEheZVC0yb2uwNP4lQzAu2ePyj8h9EisEdopaSZrC7mcLe
	mRY7YRHiycvFtpgpcgWVTLwdZw43V1OnT8HDxmDLaPl7+qr50tJu8p5cLqgLXXZz
	ZuZk7OYw0Ko/jec/VFp4xx4rru47m9lwlikVYwIsgeNcwFAWm9NiWtkEsE+Hov7d
	tNQ2P7KsISfYSY29f5+zTqT9y+1Po47djSXBMlYJ6tC/Z4VFZH6HR8hkfKc1enrP
	4j6a6Xby/WgTJ6mqzmHLorIsLtPPzZa43SnqJ6EoX6t3aQXq1MWIlwZPndAmsGnb
	bQbw+A==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46s3vc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 16:28:42 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1c04a487203so7030455c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 08:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216122; x=1798820922; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
        b=icmIo4n7m9YHzySniAibqKRYUIQRf1tdmGcAgifPVs8lNOJyzrrFAEXE/YXGJ+nWMF
         +3RW5g2PhMKGS5JhnbxXULq1OxQlYgGifoV/g6NlUMzExnlkLxKTvxM91lV9Rafaqg3T
         F3DAbnhPN0Tc1U1ahCrqnSa3ySyo/Y7ydKGSwJm5wmH9TxCTljWVzSdWx9ekgOEsuNKY
         FgP/fKCRBAggGqRxVD/cU5YVFmIga6wQmjpnx5R05gzi16QhqWPzk9WqabWMQGbFwKBR
         VJdV/4/jfFlp+Sm+TMVDAfK4a/WBZpFxnQdVB9FCagooXRfcA+eu3C5Kop52RnyH7j2d
         KFWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216122; x=1798820922;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2IgsxokSKAr/E2roZY4rtpyTKL8DFyN/9PWosMvLlE=;
        b=Jp68Koj8OJ2+TbmbbzxTqwJWocMD87YhkI1ytCAXKFWWsrfgYZcFFKgfhPImbiYFAl
         tZMimmsCSpVlDyByysY476/i9LEFXdeHxtyOkfxhRuUHvBMey9UlUNrLDODClMGnVgDy
         OpRAVvSbPRyaFlmfIZZrVuJyqCwX0pjOwqtTlmpdSNbIgsJ6FgxyWoXecn4oOUcouxci
         zeuyDSuFdekQDqix75MeOpf3FqXExT0TBCpn/Cb5liS1zYwkZTllIn0G3YIayzuK7AqU
         eiuA1tX/utEk9qnTcilWwzd7JDGwFAUsPvyS63eHJsO2J5IX7dB8COGKN2705lFiB/hs
         lK3w==
X-Forwarded-Encrypted: i=1; AL+hErEKQHiKdBl9nl2KIw8wMgHFUcRtC2PZAhBKTe8sCxzLsklqA+gyiwvX9t8OyCR6iobOyq6eeh9MA6toiiQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgyyOivB43lEir5EShpWn9nriR9P1lThW2qGbNRMosEKWzf4c6
	hDMcctaFsGJxeIAM8NC+CNoFsdRhkfM5+8WUZPlt2yi6smTLFUIMkb5hvU27GyFZRHzrcDaXkpS
	GSavPt0PaH8oPnwjB66FAkfrIYkJtr0tRvSCn1xu9+m+FFoSpEmwTjBf0XnV9Bu8wOHI=
X-Gm-Gg: AZFdTZfi2xIXDkQQhN+XaoBH9+Ho7W/utwl0N43/LPnqJHlRKX/c7dnQUIPQQZCvY45
	Ky2EHakkd0xGUynF1tntsA1elYsn5J6AcYnRlocPjUWHdeFq7RbYoV2ztJyYVa7lMFlawe91NFs
	1o0+DqJ5znvw4WXGbM/glNyoMUDE6MBzjmLWlOpWSn9a4Toj30BGgJpoiv6+BOAt2dXb8eoikGh
	oV+fJYmULW0T6wh8FhlYFV93y/yQ0HNZv87zxt7gkPn6/tRYFxhEL4J87arunkn/JVpkofeeBM3
	CNB432OWV563CgXWau2RRNXC0+xUdZjDBmiM0AG++tpM1cUca60VOoxBk9bWCUy+rTQVW22X9tj
	ipZJKWaddzf4zdQMbtJJ+zA7bZ6p1Qv5QTlolcxAEkV5i5uga4zCWgP7pjM0p8HCedQxZFDgbhc
	TDthn7DaJ+Y2aOGi0=
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr11491784c88.30.1798216121630;
        Fri, 25 Dec 2026 08:28:41 -0800 (PST)
X-Received: by 2002:a05:7022:b15b:10b0:1ba:87f8:1975 with SMTP id a92af1059eb24-1c9b893e25emr11491752c88.30.1798216121076;
        Fri, 25 Dec 2026 08:28:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.28.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:28:40 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:42 +0530
Subject: [PATCH v2 06/11] clk: qcom: clk-alpha-pll: Add support to skip PLL
 configuration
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-6-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXwq/+glo3Y/F3
 2eKq549ruMYdxV0Bs8wtY3XPBCoMnC0UM1AsrMbpkAKzJvhx/1tWfcnNcb+m+4XCI8rmVApf/c+
 0uDuBDbDUZvTq0K1JoM3ijh3frxjsAM=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e99ba cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=0acwFryUwAlR3FHL9NYA:9 a=0bXxn9q0MV6snEgNplNhOjQmxlI=:19
 a=QEXdDO2ut3YA:10 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-GUID: aTX1KVDTO-mDxFO49XT70sxTVHK3VG7U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX7vrhGMP+mY8L
 8ILiJm2smU6kX9t8c4fDo2ybkmRs5svdzP6N/M43kbPm+wKjcp61v037w3o4evLBcelan3xK6NU
 pryY+5Mty537BtS6qJfrgwsndBu1tAdJBSIjlQGRJ9YidBYJaWh35ruagX/bqsWDrBRG4a+mJjU
 xd6YIidgfDoOUypuycsVlBCblOeurY/I3rkJPQoXTM00xJchB5cN7rAlPJdRuLR+/iQJDG8Kwok
 HlGUbGSxFmM697wapQPRTamZ4veoLG5zQg81y60qP9Uf9Cf3YkIEAeehJ2ya8J+ERJbc+plsUCI
 frwoYib4CdAXZ7jJAaIIwDvMx9FBvCH0ZKBSBygbSjH+GH9g+Q3ejHpACA5SmqNKQtI9Y06g7ty
 TacCWUcfy+T3fFFqd4z0Sl3D/bsXZYM/enhiSk8FJvyB6rkgNVWyhoDGdYjOMjUPiO9SenaAZV5
 uocPa7/TRCHLrsbE/Pw==
X-Proofpoint-ORIG-GUID: aTX1KVDTO-mDxFO49XT70sxTVHK3VG7U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250065

Some PLLs are already configured as part of CRM(CESTA Resource
manager) initialization. Add support to skip PLL reconfiguration
for such PLLs that are already configured.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/clk-alpha-pll.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/qcom/clk-alpha-pll.c b/drivers/clk/qcom/clk-alpha-pll.c
index 4843855ca66d7c34b6fa3e7cba8cfc5ee3597cfb..0c6896884cdeebd0395a2ffdbe4ea4181dff5b01 100644
--- a/drivers/clk/qcom/clk-alpha-pll.c
+++ b/drivers/clk/qcom/clk-alpha-pll.c
@@ -2348,7 +2348,7 @@ EXPORT_SYMBOL_GPL(clk_alpha_pll_zonda_ops);
 void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regmap *regmap,
 				 const struct alpha_pll_config *config)
 {
-	u32 lval = config->l;
+	u32 lval = config->l, regval;
 
 	/*
 	 * If the bootloader left the PLL enabled it's likely that there are
@@ -2359,6 +2359,12 @@ void clk_lucid_evo_pll_configure(struct clk_alpha_pll *pll, struct regmap *regma
 		return;
 	}
 
+	/* Return early if PLL is already configured */
+	regmap_read(regmap, PLL_L_VAL(pll), &regval);
+	regval &= LUCID_EVO_PLL_L_VAL_MASK;
+	if (regval)
+		return;
+
 	if (config->cal_l)
 		lval |= config->cal_l << LUCID_EVO_PLL_CAL_L_VAL_SHIFT;
 	else

-- 
2.56.1

