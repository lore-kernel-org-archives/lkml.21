Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621813;
	b=Crk+ZrR45iQGe+nmoX6MAgkpUA+UiuBS0iLqR2+iFcRnQCmQvgYnfUSxNmc1vF722xv1
	 wrPSpY94tlwDOHQ7MDMf9/mhSMAKnb7Bx3bxe2u7fnzN1M0YJGajx6IQToKXj4+Rlu34s
	 xd3beDJ3lWKMaPGwrHQ8os8DbLePKPL6nRWdYOHjQzANb5a/t8LTrichKKbBRV2Rmodun
	 JWylA8HW3urAi/XaB8wLtYfvnTsXmSc2kx3KcJKQByhYh2bRrA/ia7rPoyo2QO3VKAwMS
	 yV3Rn7g4lRBT2rEs47OT5+ScNMJVcLg+68dYnwnKCosWutoMvvUviHZ/59XEyqbBevg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621813;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
	b=nABjc8+8hpp027f0WGD8y6TIfaJRbHNrLLtaXhEol5dY41Ajhq5hz0VBOJXl+grzCkkM
	 ueGMrH8jRO+sqNZKtXZ+RAzWj+tRrN9l9Z9QWspt752K7Bt5sNLNwCmETNS/xfrgM+eEF
	 oASRFTxS5FO5wiu5bhD+INpjsB7lyEn4SJPQAlNLqzbKTfBFeVGtFJ7pqTjlF5goehhEc
	 J9Vqab6PJv/ymhGKvVn2XHJRymfiYdmTnBZP7YHkUCJ9L2HJRKY7+B4zdyYoqM8SZ7yvD
	 6iseQB9KvswSZi72p63Sfra+uPdickqobsYI327+u82oxSuAEYDRWJuNpfubt6+Banw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kq6uk+BV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtiziitT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F5C606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F5C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kq6uk+BV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtiziitT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a6YK974958
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=; b=Kq6uk+BVQxpkN7SK
	e/uk88mFVIyTgdxaJYw3MaBs6q0tK9EOV4EQmK/7/QDW50sWOtfeWgrP+PSLhor6
	haojtGTjxxP92O4gu9ES5aXk1mcWQdOnTi50ypfjKSz+i1h0Oid5y78Zrp5j4pb1
	mCqJ9ZO7Vjp1cSTDAJkKBT/Ld/MynbIo54834RRgbr/qYj68DtUrJz6f+5Ohg2jn
	8fZCLpspoSdDakL/R0zMHs7xlPXIdgTFO6vR0pJJhdHJ5xSeibv6vDGI4niKxw+A
	sOxwYo8XUHc7wkj2AP2toHquTarBh44s9BMdrkFcEBAcu+Jg4TxTDD+VWlnSoexA
	EB75yg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayrrwr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:10:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7720c6979so11149195ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798621811; x=1799226611; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=KtiziitTXJuY6AsAKj+jPiYb4WGyCNXic/HkmykCj0q36/2JLzhRqSi4mM1Crjj9Jn
         MmRJeb4XouxxeXWwd9zSDXyVJ+lGwFU7fRy/Nqr2+zD7MRWGzeK9dKIXQfH/oirq3hux
         1dWd6uU6+shvzbBuG5YB57mwD5vVULd0tWvtyV+wJtsuXQ+MT3SWpWjpCC5xMUJDpwAP
         3GzkHxQ3XsQPYQaVljJ6QUSYC5TgagdaB34iZSRdHJvVIyCEsmRzOYDge0Lfaqz2AMmn
         giUskAktZ1WHi7rCcyN0WyauLDv7tBkcP8hsWB3ZAS2tm3XfrDD3WxgNzHCYhYiovai7
         5rLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621811; x=1799226611;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ameg2Xs7mx4PI0en2u9B1ll1yrWWdfEWjx2NM2cs0sg=;
        b=r6W4l6c+7rsQVFNGQ+VQ8t9KjIIfIdtgK9QX5eCdNGzsS2nNTJyDD3Q+FFGxU/5G8N
         Zo2S/C5pefLqnsn3sCqEtSrA9/Wu+uCvQou1PWKcAbEsZ++cJzcc9D79KgKobhP1kwLo
         diwYC2yjy4rKOIaOoM4496SR06PHc8Wgu37sc/gEpHU9xaBFhwFCUZ0juPoosWNlrP6d
         j3NoqI5+4GtGEEsDjhYqVOo1IpyDNH2KNia5BXuRuYQEe387P6bbC2+FA+MQBQqgj9na
         Zu/Pol29Bm+oHpSVIjvOQetSRyvJ5dRiIQYt4A9VKa8unaC4ldDEOkSR62B4ZwZVQRpM
         6KuA==
X-Forwarded-Encrypted: i=1; AL+hErG9Kbi55zho1WIRB7At2H+gmb+J5F+as/jhLHztGPIwWlJ5B8FiRpIvv9KDDSM6La1E1vNEcjaJ8AtPwKc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdybnDWakLJnlDMBdfxz3EfXa1qPrOijbnrh2GFdKxrAvGtYsd
	qttjZXHIVmSoUlUbFKWhcM7Pr+WagpWeulQFr8Mj+CDbLZkPbyKKDBKoq2wylU2UI5kdhIL83xp
	LtXHI3z7/aQ4gD4/XeDhPuIvLvEmzTXvb4izocC6qGCYsDC7gOZTLyppQbiskJ2FE06k=
X-Gm-Gg: AZFdTZdK7Z+cQHAW8zWUar6VRCoF3KLNpU9Io61vfVCJvxRpzge4MU4RM0u6TqMlGUr
	TXNgImexg35oPqj255jzG0VPc2QnwRea7bBUuGzCq1syNwhlTzHE4cPHcMYTjglLQZk6jIN3lPg
	tSEesDKA7QEz/cr24AWT0MadA8T80ls185q7+EaEQ3bdB5akPNSq8GxQDEju4+Co9l9jJrsgz8H
	k/Au936L2JyTEuyxEQXPBgbIVzyaCDve9o6rgKFsUS9jmQyu9Wj+NMMct3HjPLYjg9k/X/AmGLa
	XKbO+xW9behWv+GhP13ygod8FuwV3PRh3SFh+Ikg9f4bTMs41Jv90vT+XerrrlMfLjnJJHJ7KqX
	y3fLHzFOn7SSuwahlPu4zq8n6NxHSmny4BIJPj5D8Mw6P/iCIqsMgP/7Py+dxnN3A0rGCgALB7w
	Cnf8Oo4KxZAcfArQ==
X-Received: by 2002:a17:903:94b:b0:2f5:8b50:f9a with SMTP id d9443c01a7336-2f77210e267mr210160755ad.19.1798621811069;
        Wed, 30 Dec 2026 01:10:11 -0800 (PST)
X-Received: by 2002:a17:903:94b:b0:2f5:8b50:f9a with SMTP id d9443c01a7336-2f77210e267mr210160525ad.19.1798621810574;
        Wed, 30 Dec 2026 01:10:10 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm207331365ad.38.2026.12.30.01.10.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:10 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:39:44 +0530
Subject: [PATCH v11 2/8] regulator: pm8008: Add PM8010 support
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
Message-Id: <20261230-pm8010_i2c_support-v11-2-39427d57d98d@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Oleg Keri <okerixx@gmail.com>, Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798621793; l=8101;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=2tMtfvnoldG3MpXcya1mO1NaH/l5IB60r9kY9/b1RJg=;
 b=zn9zmxB7e/JcbkbXlbIeAy7El5jfKxvf+1BKPLgUxwZsY1SvpjD5Yey+hAdwrHa6dt4FCf1Ja
 VCzKlcKwtT3DuBUQBy1WAb2iFPLRQNrR6mPLOWD9rwXIClA8ZE/Lldf
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX6uIIVKTcSI9H
 V7A9K6V6Q6I7pdsJAWWKe+g7wx74ZXaoEPGVxHwXoRlan7/tpB4v9PFwXJqJbzNAWPlauKxDkk6
 Ul47ivad3tVzwm96ln+Bt2S7lrlwu+E=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34ca73 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=CF1g25cjMhU89PGl3DsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: s_jrs3fbTz6wp_DS1usLsNf1SLf0BGyA
X-Proofpoint-ORIG-GUID: s_jrs3fbTz6wp_DS1usLsNf1SLf0BGyA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfXzZMc+POtEQNt
 ownkEFlwzTT4hiW/h7FmZbJvjHPClr18AettkdRP2SDzXsdIYEfjSmL6cQ2WwC7gu3EAP4p0Y5y
 LRHmbDXN/k2AWlzfCLJrOnYo/HleV+T6ecs+gwlngZtAjr9uuUZNkBH1m+OwpZ7et1FPeZZXyJ6
 OeW949Xr6VHjXXCq+5sFP+z0jSOZRR+cn9F4YB/ocIaNDO3Hz3dgRxveKX8tu6UbMSdIeo3xFf6
 y471nh7jghTQtH1ZnPVIK9DGzO20JZ5rRtBU0ZxwgfzmnvQaC1JFa2MeU9FgGmAYOfEbzXGtV/4
 LhGugxFYaidkn/zyXio5QbqKbxDnkG7r61JME/uWWxGH4wrzDioYN0UTxXMPDKWV53Tg32+VhPa
 4bVF/t2rGzjZMkffPDViMDvxLMpoLoYGYR/2aSI15rRB31mbUf1YMaQJMBG04JrzRtemznXo+hI
 /1kDhNvkO9qExPz7FbA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is effectively the next generation of PM8008.

Like PM8008, PM8010 also has 7 LDOs under it which are used to power
camera sensors. The PM8010 LDO are of different types from the PM8008
ones and have different voltage dropout values. PM8010 LDOs do not have
a voltage step rate configuration register.

Add the necessary changes to support PM8010 LDOs.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Oleg Keri <okerixx@gmail.com> # Lenovo Yoga Slim 7x Gen 11 (Glymur)
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/regulator/qcom-pm8008-regulator.c | 109 +++++++++++++++++++++++-------
 1 file changed, 85 insertions(+), 24 deletions(-)

diff --git a/drivers/regulator/qcom-pm8008-regulator.c b/drivers/regulator/qcom-pm8008-regulator.c
index c1ebe5a0b500..0ea4ac016dc2 100644
--- a/drivers/regulator/qcom-pm8008-regulator.c
+++ b/drivers/regulator/qcom-pm8008-regulator.c
@@ -39,24 +39,59 @@ struct pm8008_regulator_data {
 	unsigned int			base;
 	int				min_dropout_uV;
 	const struct linear_range	*voltage_range;
+	int				n_linear_ranges;
 };
 
-static const struct linear_range nldo_ranges[] = {
+struct pm8008_match_data {
+	const bool has_stepper_ctl_reg;
+	const struct pm8008_regulator_data *regulator_data;
+	const int num_regulators;
+};
+
+static const struct linear_range pm8008_nldo_ranges[] = {
 	REGULATOR_LINEAR_RANGE(528000, 0, 122, 8000),
 };
 
-static const struct linear_range pldo_ranges[] = {
+static const struct linear_range pm8008_pldo_ranges[] = {
 	REGULATOR_LINEAR_RANGE(1504000, 0, 237, 8000),
 };
 
+static const struct linear_range pm8010_nldo_ranges[] = {
+	REGULATOR_LINEAR_RANGE(528000, 0, 127, 8000),
+};
+
+static const struct linear_range pm8010_pldo_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1504000, 0, 255, 8000),
+};
+
+static const struct linear_range pm8010_pldo_lv_ranges[] = {
+	REGULATOR_LINEAR_RANGE(1800000, 0,  2,  200000),
+	REGULATOR_LINEAR_RANGE(2608000, 3,  28, 16000),
+	REGULATOR_LINEAR_RANGE(3104000, 29, 30, 96000),
+	REGULATOR_LINEAR_RANGE(3312000, 31, 31, 0),
+};
+
+#define PM8008_REGULATOR(_name, _supply, _base, _dropout, _range)	\
+	{ _name, _supply, _base, _dropout, _range, ARRAY_SIZE(_range) }
+
 static const struct pm8008_regulator_data pm8008_reg_data[] = {
-	{ "ldo1", "vdd-l1-l2", 0x4000, 225000, nldo_ranges, },
-	{ "ldo2", "vdd-l1-l2", 0x4100, 225000, nldo_ranges, },
-	{ "ldo3", "vdd-l3-l4", 0x4200, 300000, pldo_ranges, },
-	{ "ldo4", "vdd-l3-l4", 0x4300, 300000, pldo_ranges, },
-	{ "ldo5", "vdd-l5",    0x4400, 200000, pldo_ranges, },
-	{ "ldo6", "vdd-l6",    0x4500, 200000, pldo_ranges, },
-	{ "ldo7", "vdd-l7",    0x4600, 200000, pldo_ranges, },
+	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 225000, pm8008_nldo_ranges),
+	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 225000, pm8008_nldo_ranges),
+	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 300000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 300000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 200000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo6", "vdd-l6",    0x4500, 200000, pm8008_pldo_ranges),
+	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 200000, pm8008_pldo_ranges),
+};
+
+static const struct pm8008_regulator_data pm8010_reg_data[] = {
+	PM8008_REGULATOR("ldo1", "vdd-l1-l2", 0x4000, 172000, pm8010_nldo_ranges),
+	PM8008_REGULATOR("ldo2", "vdd-l1-l2", 0x4100, 172000, pm8010_nldo_ranges),
+	PM8008_REGULATOR("ldo3", "vdd-l3-l4", 0x4200, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo4", "vdd-l3-l4", 0x4300, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo5", "vdd-l5",    0x4400, 296000, pm8010_pldo_ranges),
+	PM8008_REGULATOR("ldo6", "vdd-l6",    0x4500, 80000, pm8010_pldo_lv_ranges),
+	PM8008_REGULATOR("ldo7", "vdd-l7",    0x4600, 296000, pm8010_pldo_ranges),
 };
 
 static int pm8008_regulator_set_voltage_sel(struct regulator_dev *rdev, unsigned int sel)
@@ -100,7 +135,7 @@ static int pm8008_regulator_get_voltage_sel(struct regulator_dev *rdev)
 }
 
 static const struct regulator_ops pm8008_regulator_ops = {
-	.list_voltage		= regulator_list_voltage_linear,
+	.list_voltage		= regulator_list_voltage_linear_range,
 	.set_voltage_sel	= pm8008_regulator_set_voltage_sel,
 	.get_voltage_sel	= pm8008_regulator_get_voltage_sel,
 	.enable			= regulator_enable_regmap,
@@ -110,8 +145,10 @@ static const struct regulator_ops pm8008_regulator_ops = {
 
 static int pm8008_regulator_probe(struct platform_device *pdev)
 {
+	const struct pm8008_match_data *match_data;
 	const struct pm8008_regulator_data *data;
 	struct regulator_config config = {};
+	const struct platform_device_id *id;
 	struct device *dev = &pdev->dev;
 	struct pm8008_regulator *preg;
 	struct regulator_desc *desc;
@@ -120,12 +157,20 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 	unsigned int val;
 	int ret, i;
 
+	id = platform_get_device_id(pdev);
+	if (!id)
+		return dev_err_probe(dev, -ENODEV, "Missing platform device id\n");
+
+	match_data = (const struct pm8008_match_data *)id->driver_data;
+	if (!match_data)
+		return dev_err_probe(dev, -ENODATA, "Missing driver match data\n");
+
 	regmap = dev_get_regmap(dev->parent, "secondary");
 	if (!regmap)
 		return -EINVAL;
 
-	for (i = 0; i < ARRAY_SIZE(pm8008_reg_data); i++) {
-		data = &pm8008_reg_data[i];
+	for (i = 0; i < match_data->num_regulators; i++) {
+		data = &match_data->regulator_data[i];
 
 		preg = devm_kzalloc_obj(dev, *preg);
 		if (!preg)
@@ -145,18 +190,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 		desc->owner = THIS_MODULE;
 
 		desc->linear_ranges = data->voltage_range;
-		desc->n_linear_ranges = 1;
-		desc->uV_step = desc->linear_ranges[0].step;
-		desc->min_uV = desc->linear_ranges[0].min;
-		desc->n_voltages = linear_range_values_in_range(&desc->linear_ranges[0]);
-
-		ret = regmap_read(regmap, preg->base + LDO_STEPPER_CTL_REG, &val);
-		if (ret < 0) {
-			dev_err(dev, "failed to read step rate: %d\n", ret);
-			return ret;
+		desc->n_linear_ranges = data->n_linear_ranges;
+		desc->n_voltages = linear_range_values_in_range_array(desc->linear_ranges,
+								      desc->n_linear_ranges);
+
+		if (match_data->has_stepper_ctl_reg) {
+			ret = regmap_read(regmap, preg->base + LDO_STEPPER_CTL_REG, &val);
+			if (ret < 0) {
+				dev_err(dev, "failed to read step rate: %d\n", ret);
+				return ret;
+			}
+			val &= STEP_RATE_MASK;
+			desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE >> val;
+		} else {
+			desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE;
 		}
-		val &= STEP_RATE_MASK;
-		desc->ramp_delay = DEFAULT_VOLTAGE_STEPPER_RATE >> val;
 
 		desc->min_dropout_uV = data->min_dropout_uV;
 
@@ -179,8 +227,21 @@ static int pm8008_regulator_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct pm8008_match_data pm8008_data = {
+	.has_stepper_ctl_reg = true,
+	.regulator_data = pm8008_reg_data,
+	.num_regulators = ARRAY_SIZE(pm8008_reg_data),
+};
+
+static const struct pm8008_match_data pm8010_data = {
+	.has_stepper_ctl_reg = false,
+	.regulator_data = pm8010_reg_data,
+	.num_regulators = ARRAY_SIZE(pm8010_reg_data),
+};
+
 static const struct platform_device_id pm8008_regulator_id_table[] = {
-	{ .name = "pm8008-regulator" },
+	{ .name = "pm8008-regulator", .driver_data = (kernel_ulong_t)&pm8008_data },
+	{ .name = "pm8010-regulator", .driver_data = (kernel_ulong_t)&pm8010_data },
 	{ }
 };
 MODULE_DEVICE_TABLE(platform, pm8008_regulator_id_table);

-- 
2.43.0

