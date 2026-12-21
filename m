Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876283;
	b=BNQqqB1GX/8Mwpl6/3mxJD0KE9w3M4LAalGFqXGFWunD9hvsRJvKWfh4ZEXvDNGCpGL9
	 fV0GHatiGyTsPyXAtD77XaAtI5V8knh4wGDKXn9uInae7tUPea0zVCR37n8CDiDE3af9j
	 s3FbH7y+PH4NVai53cS8HEMglpsUbCwZCGq9mmshB5mLZRKqH4K73dLEwv47hvv5N/gT/
	 j8ffcIPSIqXwZCiskIfpdMaUYzuAW9vnKyH9B9ouXeWBoGhuoQ5YvjVaGRa8llzZeFPns
	 zQBTNCtkW0n188lAbMgQFs/Aad2tvTAzTA998GmrWI1HOQhIUAuO1RiPb5lq70fvO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
	b=G+NsDvKXmD/KDJ79AsfqKT2L7FTbq32A9PUAtL2/YzKwVpO2StQ9NE+xPZUDNjR/hG6f
	 uQHI19rr8O4Star/bU93gwmtb569Dw0HF1qVSuBnSj8u0MKOQKsRdon5I56g+HNilfr52
	 Wv7nSBo9PI7DRrr6/dnPBJU4AExhK4vfu/AUzCAbURhXgJfkRF3GRsYYwHy3ULkyIwFaZ
	 +Qcb4whe3oQQzQ6ZIMWaT9kBPcYCWcoFnp9lgyRulz8/2u0NJKXpNEGdIJGnrkaXJ9IjY
	 8osOJQiOWebUlxfW01lWOkFNTwapzcjcOnfClkeFmvR6kuZdfz0ZMQIgTDt5d4jO92g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eKOVMFLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atjT40AV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 988F7607963A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 988F7607963A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eKOVMFLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=atjT40AV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFQq2l3996891
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=; b=eKOVMFLs70QD/hnu
	90KTd39rkQbwpQp7wi1mxOmL3xflHAx9wNx2N0o4SmF9MfWQS+C1XPpTKbQDuGks
	jo8u+jV0FCUdXZkLjLRpwn3fqW/b6+B6OOFnSUdp8f3n0FCh2DGjaVVBaEM6UVMz
	NrZSDl2Wxhmigez/TKlb6IbxNt4SxyoLNZakVoPu8TFgIkS1OI//MlELlhRsd7Ae
	Z83OM+zcXl9AII4L9hEK7dwVWe5Ng66Fiz0gQEW78yHAQSMqq4EPk+hOoG5Sa4Lz
	r42ZLZl4HEMV9G/H9pG/ZkZfDEN0q4glzTVsznClWY0QzWnc3w/RtuHrKJA21kx2
	r5FEsw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2wyhevd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:04:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so616515ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797876280; x=1798481080; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
        b=atjT40AV8/8aWSJymr5o4+1+ICVov4zq5S930jXPnk1X2HlvOjhWdIrZO7cFmkSH7q
         gjplOseFlaztTbz64/CQvvr5+N9ycKXdwyK1/u7y1W+IhsUGrMOIDVfdhWOAKviZZ900
         EYYcT63kMmRalKBhNoozpyoWPam73SFAartMnBaNL99Mb4tciij+4CQvLfWq0Riz+hqu
         9qMWUuJoLEtcdaqLN2SRbVA/mOkV65QcMRCwMdWz/XZyU5grnUAWuP5Adqf04vgLvR6X
         cXB51XZoVjQ7cCiMXkJwp/0PJ/wWpxcAfiB2N28PVxkRqDMrbn538kgZXS9VMsHK6teN
         ZFcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876280; x=1798481080;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ndu60VZxuhVOUqqN6t5R+yYJeaZz1tzibq5RA4MiLWs=;
        b=FskbjGfJ0174DDu4jFdmdNjVZzmnNl59vQrhtxnmqlZx+mJjmn+RBQJticmwszwV1x
         eXqLC+I+CEsoOJiZ54ZUzrYwuH+O+hKok2O2sGKeHiwNS8hV1f+9iI3gN9/v5bzTpS4i
         KCAvJ3i5PckqlAyBKBNxqXk9qBl0USbubGfk65gMBzEpnu2NRyxrY8Eb8W2GXMYbwagv
         D/KH10+GJSLzQzBSq3IGsWpHLBaf7jZyiKVuHhfOrYI6j4tuKQcPxOM8keG9RunW+jxO
         25ZUUVzY3ayy8qp/VuEQalSvL73xqtJqJEiOVSoAwcJmMw42LEpKdMxbXqVz2zixt54l
         kxWA==
X-Forwarded-Encrypted: i=1; AL+hErGiIegvHaO+ygq/UCQmYrrkxxnAvTku64opPRG75/nwu5SAOCs+rW6DcR9ZbTbKb4njqOxqMs7+Igt9EVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl+O/Ll3XJClzT9836pNA3ugWTCR4FpxYcrXubUkcFpo8usAtj
	DhnrzOOapKLLFeb2pKgvcp41SVxQlQ+9Bywp+u2/7uUy8QDvT5Yvn0Wb/hW8s59rh5SsX7ErsUV
	J3gPtlmmY5kxJiA5zd3NxhxrnYDmOK3Lft+35luYOZ/5a5aCstmOW1edLb7qD4ee+j2Q=
X-Gm-Gg: AZFdTZfBPmptnA1xgrnA6wGtNdwWeJawnEsk4Wz+ibiXVFgfGv+FkDpk1uAQ1QiA4xg
	016BaynT54ttH9DWZ5Hv+j8ya8u6/9kRkRvZIpLhD8ZIh/M93VnXVUoKEuoJZpBdcG2/PmIxlCB
	oxTi+GR6K4bUcy26165/QRuUFESerlUef/2I1mSMBLX1lLpRVrd+S4B040h6GjwpLZV5sajBd4X
	Uj2b0HZxfUCHSluypli5lLYPyKjScuhItxA2SKuFmFDHJdqF2yY4N70NCan4NTkcAGkcGM9Pwrg
	CG7KTIZT8/e+K1Bt8nwfrkRaTGZ2rivzTrjCecT9hYT9I/uweAmdSq3psSK85z7aeMj6AHtSm9p
	GAzqPFH/p6Z6RorRUBvK+pu2WjZ4kul80KSQ5jTnpZUkM20ESN0DHS41c/RZFSIop3gMm6Q6h74
	gP1pzlmh3d
X-Received: by 2002:a17:902:cec8:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f590b3326bmr69101385ad.11.1797876280439;
        Mon, 21 Dec 2026 10:04:40 -0800 (PST)
X-Received: by 2002:a17:902:cec8:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f590b3326bmr69101135ad.11.1797876279976;
        Mon, 21 Dec 2026 10:04:39 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm50245655ad.21.2026.12.21.10.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:04:39 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 23:34:14 +0530
Subject: [PATCH v2 4/4] arm64: defconfig: Enable the Qualcomm PWM driver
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
Message-Id: <20261221-pwm_qcom_shikra-v2-4-128cf98b2ad6@oss.qualcomm.com>
References: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
In-Reply-To: <20261221-pwm_qcom_shikra-v2-0-128cf98b2ad6@oss.qualcomm.com>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pwm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfXy1N4TWlH1tJv
 gLbBqtlK5uDQ3MeckYsUUAUOMfw6M0fJ+AC0ErJICj+Gj+Et+/j1BzIKo3PzMjH3ComfKHAdFKp
 IeYQWOH18a1Vu6IbVNaler6bwOjJ6jY=
X-Proofpoint-GUID: OVv8BnNlLS39WLbrJLO7BZczYQuK1jxH
X-Authority-Analysis: v=2.4 cv=Wre+otfv c=1 sm=1 tr=0 ts=6b296a39 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=sEiqxstMgsWj4NH4F_YA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MSBTYWx0ZWRfX9JC+0eKWXUUt
 EL7a3mq/Xttrl+Wqg4AZiFjd7lmuhvALXW1EggGlDu2sozFknGHNs/L2HejdqugMClTBCVR19ph
 xzUKmxfHY+7N7hHGgDuHNBlKgNZSN/lGigo+hQohM3VdQkmdHoVcv7FQPVeRdFFAKyU9HazelDN
 /hI4m9N863GSA8DMjrExafvn0hbHZt4VrDVYiDxCeVYg8IqXtNZSTj4V5g1RKlEiAcmJG6Kjwsp
 Eia/zSGdJMjYDX6PoPc0m0nnq727+Rl6JL6CuG+SvM3U0Qqa1BBLWN4+XsRXQeW/IoSkxXxJh+L
 kTb290B/kFl8JSvf4PMgZoLC3K6YnMLE/6Z5O1OD5eRkTEkMffLQPy8h4jazDDzFIRjoSaBOgWz
 XUQWs53BvoFoX1adtt7d4lY9dpAl30If4iAE3bxlMSqkUoV1Oz8pantW4mgansxPNY4cKrZ9DQa
 YHCGICpRAqm+w9fHhTw==
X-Proofpoint-ORIG-GUID: OVv8BnNlLS39WLbrJLO7BZczYQuK1jxH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 spamscore=0
 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210041

Enable the Qualcomm PWM driver as a module so Shikra boards can use
the PWM controller when enabled in their device trees.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e837e7be16212b8193dc84a025ce297..427934902067411e218decde97fc5467ce7780fe 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1627,6 +1627,7 @@ CONFIG_PWM_IMX27=m
 CONFIG_PWM_MEDIATEK=m
 CONFIG_PWM_MESON=m
 CONFIG_PWM_MTK_DISP=m
+CONFIG_PWM_QCOM=m
 CONFIG_PWM_RENESAS_RCAR=m
 CONFIG_PWM_RENESAS_RZG2L_GPT=m
 CONFIG_PWM_RENESAS_RZ_MTU3=m

-- 
2.34.1

