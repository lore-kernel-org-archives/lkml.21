Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363469;
	b=bzfrVii39EbU1Pi44Uabh5EeC5sYL6ErWOTN0gDm8N+ksN9t+q19T8S4eRJz1zXYOy3H
	 fdDnjlMS5P4HIav8Yd2vm7/TucLqpeNxZYpHfjXa9JZiX7BCtn2WOcdw3bY76EzxWApxY
	 VrpO6Ea0EfzmalTe5ebPtLJ38GN5fIM0jKVvIjF1N8g8kk9Eu/OnhFtoO24SKouQ2VTRO
	 YVRzEEodYGFsRqfJ1tTy4+sJYqN+wG7HEaUTIKoo/LIf9dBI8sjylW8LlyB/1RNQ39Gbc
	 KvhwsMCcAzmAgtmS+n9u/Oa2fGPfhscoxz8hvX7T0Cy7bGtVrXRdPdgZV8iTmthWu7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363469;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
	b=Son0tnt7Hbs3Fj9mJqu6fYUnIEC0ydmxafHoqlE1c0C5JLJ/uyVX7EjwoqcpqQhLMe4L
	 fbFWVrP7SQg3as38injVjDoFRYg20/3ngVEZ2M1nXD6OOFmGn1d93G5eVbY38i1WqcSP1
	 09BTAoSgiF9TD04DZ3s2qgrc1ZOMslIxGRF9N60fM/5Qa8LseU2FtrL5fj9e6Um8QHE62
	 XbodFmbAVzOYUDf+ScpJ5OfKSJCGycySjLsG+aq17HLSsCEEGa3EgLpsUkXc3FMkI0GDj
	 WjygNqn/L8yP7RJnNGH4VSoCu7eZl3+tOYruBuZ7vmN9D7+cXf4nFQrShuUie+zCJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQLdLkCI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y01VRN/L";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD296606A335
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 05:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD296606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EQLdLkCI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y01VRN/L
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Ibsh2079575
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 05:51:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=; b=EQLdLkCIrWmOFarF
	xVUiuVunfo6xLs6fRMhyfh+6xDWbqxeUPR7jTIUcDJD0JFSMO5S6Z6L7xBmbTOl0
	DULKl7eM+6pUYexuTPrJmifkSJjGkcfVmbIXFZZChwgC7Qn4F+5trWvpOMZ5tN/T
	Y5IJ7hOzh/Qeaw/Bga1pHG0DNKq2rC2v9ZJ1AOHI6W/5iTEKnyeBIibiioDXJASD
	V0R++s6R6xk5TJDSTbKlgcPieqX32sAksh9xQtQabVG48V/vg9AUCRbXlFXQgmoY
	oAJT6vF0DCkW1qPJwa2W4Oov5o34aEgI2FJ+4+a5/KuZnslgUCvsOt1AwHpXiYV0
	ACVksg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qg458-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 05:51:07 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8a0688a43d3so430833b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796363467; x=1796968267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
        b=Y01VRN/Ll6YQUl6UmFVa3KvOOaSn1RVQPNG0IOYeFtJ6hqhhVBOBwVcNs4hOf4/zZ6
         kEdG08GHwrVnRpM5WsX1A91Za4kmg9J4BNCYLPNj3osL3y9LPg9MB2YAiWprFYTx7f26
         Vd/OMQdP0fEopGpQUYxD/n/+9HJs1fmF0l7jvnCKiHUzTQP0sWpUE+pzR0nPeE1ffMi5
         lRPtn+Eh51RrCVegGSnt0gIaBQCQ6fvCH7mjUnycNkq3R4nhEH8JOljdnRFe0H4n0vF1
         u0vw9Ur8cdI24Bw1oqnlJBRaRN10UvalcPKJKd8ohDyxwQB+NRcIo2hBJCX6X++gD3pN
         qz5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363467; x=1796968267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JmoLdnDTGPMiuV7ApfFGBrW90ra/dy0u++XQZSCrlrM=;
        b=NVOb0J8v1pJpXMZCsYjBOGaBZtlxpqekrEoTOQcoMpbakuJvjfSuKmyhKxdlxorBAl
         G9RCuvwgtJNgqWYScdE/REEYNME5F1hIIlQp0fjNRQ3zs8IF9dA4GUTKfuioi3ZaGGp5
         cE/r1ERjZ6fZxfM2gH/z8++XW7OzZd0PIjxW+/38YOWnG9hsM+5vYlWA3gA1h4F4D5Yb
         40QyceiF6/mtMcZ7JJD1PWME6o5TryaF6as4vcW63qvJ5Fs9oZpDMRHsvWgOrF8zuqtq
         f9Fn3KJ/6T9FWKRBjdDe15BGHSOXCXryCzO8qriKdWwCyRFIXEKakoHhQhs9Nfb3e1Cb
         QoHA==
X-Forwarded-Encrypted: i=1; AL+hErH4se8KIW07JkfycGy4bXHGTws7PU7oN8ibzje3q2qGGnp57bSHg5/T3U92hl20L+6t6r4Nx9MSFbCao2o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BXdQdaizvwZLGhM0P4aO0zyejPbbN3rqFuV6qMQWSZIJacFmf
	SJfDPxFGORqy89p7HMvZUMMDvnXl7U0yJgdW2BlY20F9zCWgLfQXoOY4xmlbMlCckRZEhy+Zhlm
	mot5hqxxLLY6Ayd6arD1MZHNblCnyhaRXfKtX83M7BgYnBKGh6LJaaE7laeB9lcFNfzE=
X-Gm-Gg: AZFdTZee5vJINBcjjTjetscSYzUvLHVeONsN1NB4ZD/tbSFRn3HVZMa/5Yh3J690vvu
	d280HaG7k7v/PFdBaFU+v2GREcVGmWrKIcRR4UknKLogehtUkzd2RN6oGc8J/Okk5PptnHsIdZi
	xS/cfSYHkYQknwkjE03tCSf13SFw52/TnTJ/AEQo4sf5fPNLaddhpTfdeD2nDmajAWsrcv2tog7
	YHpMI8NBBhsg1qk/mOYgmiBDUmFt0lprl+XgmjEUNJRlNKXMVRYKEdL4x4xg+MVMdoWm4b+jQ/S
	CjKPT92ojCPYWfNndkhpSwfEMIlaXSUdngT8zvYIRxZ2gm+qSB8w4TES+XTbaEFiL0gtV/B96h/
	7xruLUdcr3Q9sfESXFNFFxO58SBUno9QfPsb4sv+VYdVbuLT+wTrAlNyigfX770OgN3J/
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr811809a91.38.1796363466515;
        Thu, 03 Dec 2026 21:51:06 -0800 (PST)
X-Received: by 2002:a17:90b:5904:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b5e06bbad5mr811772a91.38.1796363465759;
        Thu, 03 Dec 2026 21:51:05 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843c25sm7584988a91.1.2026.12.03.21.51.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:51:05 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:20:06 +0530
Subject: [PATCH v6 5/8] mfd: qcom-pm8008: Drop GPIO support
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
Message-Id: <20261204-pm8010_i2c_support-v6-5-55c4146e1bd4@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796363431; l=2884;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=p45ltCTOXmm25G6aHTO3+F2gbZklXBgNcF/v7eXUuOk=;
 b=MhKwp1U5nBzloKqEGU30UFrOCNexQ3Qva+YZtgHHsXT7H+TDWDZ2rM0nkwk3iazmVPzrqw50h
 p5dVZD7XEhcDVy0pXqsMPNwm085jyDTGE4JmpeWaVc3cTWqjOtcOWhk
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b1254cb cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=-NFQ3DzUh64S9De9z5UA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfXzaxqxDxseM2j
 OVQWPG5hP3vFQK6TDggk5C3KyV9tEoQoD554JKiTnoIyhS/p1MdH6A2moefRV0+BNgkq9GGo+Rn
 CmxuA5Ega+qzPwg2MISaHv3k5HZ99aw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAyMyBTYWx0ZWRfX8n+2rCqUWObB
 FdGEzpkYuga5/f5pCBwEjavZ4JD2pVdNCC8jbw7iKlu0ENRycdqkziFV59iNVs3l2sqDKGQcF0S
 IQIxdpkG7PNTc3K+9kHudCSiODRhLKpcNhhuNYSCGhhG/d/eDOVQhY6gN/ZmxUgEboxxbHElCm+
 yzqTI9YxGlucsT79HrBrwVOr7dVaIFiisKB7XSi8kF5Q2arwa4Q66kuWcL+d4T4BsvK8DY0fQpU
 TyFdJMRGmT3SX2Yo4v2rd9OklJs+CgPWwzb2ZqL6VFfFfv+902V37GivxY3dki322TJkQymnBwD
 Q/WUYsBk4acK5ujUanrj+oS93Lx1dut7suO02mvEyeWXqK7hPEKRHeK4IkdiQAB4aknES6xNS9s
 G03nzMmWqYvODjWPxq5evFSUYu3o5TuVl6WI13VrVIyDsDJ8hSw9e5gi7mM1i7YeqgwtsYMCSBF
 vVP7ho2N2uhRYlAW6/w==
X-Proofpoint-GUID: 1pq-F68dBrgN3v5yeJb3YAEUHKliEAKt
X-Proofpoint-ORIG-GUID: 1pq-F68dBrgN3v5yeJb3YAEUHKliEAKt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040023

GPIOs used on PM8008 and also the upcoming PM8010 have fixed
functions (reset and interrupt input functionality) so it is
not useful to expose them for general-purpose usage. Drop the
GPIO MFD cell and associated peripheral definitions.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index c1d522ecc938..8cdf4fa5423a 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -31,19 +31,13 @@
 enum {
 	PM8008_MISC,
 	PM8008_TEMP_ALARM,
-	PM8008_GPIO1,
-	PM8008_GPIO2,
 	PM8008_NUM_PERIPHS,
 };
 
 #define PM8008_PERIPH_0_BASE	0x900
 #define PM8008_PERIPH_1_BASE	0x2400
-#define PM8008_PERIPH_2_BASE	0xc000
-#define PM8008_PERIPH_3_BASE	0xc100
 
 #define PM8008_TEMP_ALARM_ADDR	PM8008_PERIPH_1_BASE
-#define PM8008_GPIO1_ADDR	PM8008_PERIPH_2_BASE
-#define PM8008_GPIO2_ADDR	PM8008_PERIPH_3_BASE
 
 /* PM8008 IRQ numbers */
 #define PM8008_IRQ_MISC_UVLO	0
@@ -52,8 +46,6 @@ enum {
 #define PM8008_IRQ_MISC_OTST3	3
 #define PM8008_IRQ_MISC_LDO_OCP	4
 #define PM8008_IRQ_TEMP_ALARM	5
-#define PM8008_IRQ_GPIO1	6
-#define PM8008_IRQ_GPIO2	7
 
 enum {
 	SET_TYPE_INDEX,
@@ -84,15 +76,11 @@ static const struct regmap_irq pm8008_irqs[] = {
 	_IRQ(PM8008_IRQ_MISC_OTST3,   PM8008_MISC,	BIT(3), IRQ_TYPE_EDGE_RISING),
 	_IRQ(PM8008_IRQ_MISC_LDO_OCP, PM8008_MISC,	BIT(4), IRQ_TYPE_EDGE_RISING),
 	_IRQ(PM8008_IRQ_TEMP_ALARM,   PM8008_TEMP_ALARM,BIT(0), IRQ_TYPE_SENSE_MASK),
-	_IRQ(PM8008_IRQ_GPIO1,	      PM8008_GPIO1,	BIT(0), IRQ_TYPE_SENSE_MASK),
-	_IRQ(PM8008_IRQ_GPIO2,	      PM8008_GPIO2,	BIT(0), IRQ_TYPE_SENSE_MASK),
 };
 
 static const unsigned int pm8008_periph_base[] = {
 	PM8008_PERIPH_0_BASE,
 	PM8008_PERIPH_1_BASE,
-	PM8008_PERIPH_2_BASE,
-	PM8008_PERIPH_3_BASE,
 };
 
 static unsigned int pm8008_get_irq_reg(struct regmap_irq_chip_data *data,
@@ -180,7 +168,6 @@ static const struct resource pm8008_temp_res[] = {
 static const struct mfd_cell pm8008_cells[] = {
 	MFD_CELL_NAME("pm8008-regulator"),
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
-	MFD_CELL_NAME("pm8008-gpio"),
 };
 
 static void devm_irq_domain_fwnode_release(void *data)
@@ -252,9 +239,6 @@ static int pm8008_probe(struct i2c_client *client)
 		return ret;
 	}
 
-	/* Needed by GPIO driver. */
-	dev_set_drvdata(dev, regmap_irq_get_domain(irq_data));
-
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, pm8008_cells,
 				ARRAY_SIZE(pm8008_cells), NULL, 0,
 				regmap_irq_get_domain(irq_data));

-- 
2.43.0

