Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185335;
	b=tNrvbbsIq7GHn2kQyVm8eWELg/27xWt/ivh1mth2xi6K7jYxBsUO1gS50QCDSeYhFy9h
	 JnDP0WoD6aJaI+Hxbw6vyh6CfLJwPVkAtVgObCorYCNm81NsvHZOiF4T+RuD5MwyWJ/za
	 /OHNTfkmiq7cHxNuGoLlOUivUF/vk0/BV9coyGL47TijdOfpHHJX4jfF0V+RYqr0UUFFi
	 7u0f7T2OiFmypYN1olyEFbILrrKBlZhfQ+5HaWyPV/6paKmPFIZnbrlkhYn7gYpvTQxQT
	 ncIoFnsrDEcN4aN6QAYbsDxJkxb785klECPKBRNsM1hdcnK7qzJeMsNuk7GZwp5AhSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
	b=bURkqlOLynv+eF99XOCMR11k2LuyMKqiwlr8QPjn04TELUcWKzsJM9m8AkHpIUJqVgyP
	 PIiVSDUGllr5OdP+rcQ/ZNncdb8WjWs/4QKW/zRXUkFoSyQaOPVeKBttpWfICyIg1DkzP
	 SFHa0QsKqIfFIWxg8vPdWtrIIkYiCWIQVZQAwj8eEM8yuLhXYxEKijTwPUUjmTHjm3BmH
	 gITHnHwEouHZkvqMoLXex1OSAsTOyTotMtKBLxWROP+SVG/boBHVIQKUXuy7g6lkvV/cS
	 X0FHU9TzoaHHjXYQM39B9XtJj5qdwBoqUanc9SyTyiKOM4oFqJ69fz5dFVhBvP2VDbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmWMTiSs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Epp4fekB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15ACC606A324
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15ACC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MmWMTiSs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Epp4fekB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP40xUt2098748
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=; b=MmWMTiSsIbR0CUcx
	bqrjFMKPUcZioSI8GwwFAM4hrOGBusP3uVlAgM2NhFTMfHBjcKTIZBiutZ5RD94N
	mA+INZhZIPPtDe663Pv5rEgaHxN6d5QSAx8kV4Q2rAeHh7oHoLuG1AZjQb9oMEPH
	QW+8vA7UehY/skHe5o22LI065OoqAMYSKBKxxcULZWY2Niyj3RNv/u+aTlOWbjf/
	Qb1Lq/67mMa7EctxTrq5A8KDWEkhKLNV6B7L97KzaOcbKLEcQomORecgErqjVKb8
	d5fB528+MqqOtVU7alzn4EGaYBykEBT3MtLvT/NVLgoygJupKlbJH8yLh8ECd11D
	GdDbWw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfhh1k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:55:34 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9cf1534eso3262527eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798185334; x=1798790134; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
        b=Epp4fekBy0QmSEig2NCBYqrTsPZYS50VXuCwvs6L1NQyYWFoLClIJxHMp+HkwGw1uf
         gn5YWX/1fmKLJJLg0E4nABBknygws34V5KX4MwjdLNBzOogKdIy/GGDU58nSLYtRNXLx
         twJWN/itxIo3pgLw9mwb5R3Gpqqa2sEaRZxczqk23Ol3bjdh8LgPKJbN/oCLY/Poe89a
         RJCTyCUEyLdRprciIJL+W1Cpq1VgQzOSaqiRvm5x1CW9l2XLSSVD1LaCDa9m5LWHpvOB
         PU2haoPFkAChTy/zfe7tmeeNOQkkW+70daqneVzvStUNNvbzE//9U/4UbFq1u/I54CC/
         HhvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185334; x=1798790134;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9hCai3JXPbxC6/mF9g9erUBBf14Wm8ferQp7+Bqk9BI=;
        b=r0t/HCc5zaAsOd3i5ivKvfxgR6Lo8BZzMxr6EPq962Pu6xctzJRora8Gvdy0UqcIGB
         nmtNhgxWSkpWLBIJ7tBT8arerDeUE0U83uMa3EO5/0fMzf/9ga5qG4tYfWQTOWyxOFsC
         TxkP7kooZiLBUa2wPhuIDtoTOMeoDJTRPPc/cKTJVjFW9nyedV7sx0e3L4CLCtuRvrCY
         LIwCnrocfH7T3CF+zaPrtXSXYQdL7OHa0xd2x/xXHmh2J2QFFxIdixp8Bb3Mf64H1isD
         CvuN2pjpYviFPX8Izq4A2VcJmAbtVYBQfHm0OLyc/eFlryDUTHOvxu4gM5myVv9nYxMl
         TTPQ==
X-Forwarded-Encrypted: i=1; AL+hErHHLQhFIIyJoXL+pMMqoQGQzvY4lcvSZC7tLkh9xlORpQHl3KwkFE0T+Mhn0ejcek38CVvM7YrmWbikuQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3VxX++7SQvQ8qImsU1OUw/daqK45vKa5hBu5xF9LyMHn4I8CE
	ET0cYJxiktYY1tH097AbaZMRJ01zB677Qy6HULXDCP2EBFsJFqHpnLqBE41OiTW9wMKAzC3Ghwo
	ro8RDSJZbi74t8AoNK2isYK0dX2CM4qM1mDF2JTpSlco3i34Ac+8LQg75xG4Pwh7L0ak=
X-Gm-Gg: AZFdTZeXfLNBcchzqBjVevkp/t9kVTr29C+zlqnqWNBAvAalgJmh8t5LnNT6L+UZKNZ
	tE6zfv8PaJlWFgDvO7+A2Ytm4JpZHT3Y7/tAN3ghyqJj5J+pxUfzHfk+NAGumDueHHbLOMpEkaT
	oOTDnGMxqkJj/uSa8uu1LJ6ISzfm6/uLu3KzBaip4xQDlLgUvdOZfTu0ssvh6ValU2e3bUuUyfQ
	goqYVoKK2/TP38TsXT5Rk0xWQ2ILrXUQqL03ulQ750gZleYx89puUUNNWxlYCRPLYYyqIbji/Sd
	728NZx5N4UJNkzun5zs9+oeBgl1fEArxVZkWj0NMue4qZ0Pofm9RHZDI1vY9wIleyPQJJvBfTEU
	lQ3LA0J8CLMNLr4XbK4hwFEeQ6OsYzGuWahxif2uEdM4lWzRYHgzyw9S36Kk5tlw3vh8Eps35sJ
	nEVTdmMh2f8wJUDhgNFUJRiEDJtk5SwDYyhvw5
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr12059554c88.6.1798185333686;
        Thu, 24 Dec 2026 23:55:33 -0800 (PST)
X-Received: by 2002:a05:7022:b149:20b0:1c2:a14d:7ea6 with SMTP id a92af1059eb24-1c8b5f01f37mr12059523c88.6.1798185333185;
        Thu, 24 Dec 2026 23:55:33 -0800 (PST)
Received: from hu-fenglinw-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm56529640c88.6.2026.12.24.23.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:55:32 -0800 (PST)
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 23:55:26 -0800
Subject: [PATCH v6 1/4] leds: rgb: leds-qcom-lpg: Fix single-entry LUT leak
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
Message-Id: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-1-04ebfb794771@oss.qualcomm.com>
References: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
In-Reply-To: <20261224-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v6-0-04ebfb794771@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org, Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-17187
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798185330; l=1876;
 i=fenglin.wu@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=yep+eRbGrhC72QOhTHP5B9jJsZcmjKg04IbPtidsOMY=;
 b=AHOOWJ/9bo8xg3D2rc0CBazA46aa3XN0nawR/e4CH1Ey0vhduRnGKqe5Y1+DPRPI8e6oPg5r2
 zra3mixP473A903UMmgpj+sRTeyYmBjGvYQAM9HIRcavENptJ3IdWvg
X-Developer-Key: i=fenglin.wu@oss.qualcomm.com; a=ed25519;
 pk=hJdt3E7o54lql+miD2GaxwF74cDyhgNwMbmFOZ46bRU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX+OroLKhXguG9
 5YbpsxXyL/c/q8gCZbePfOLzmoXCLPiQa5oxaTQQRK9APzoCeUj5l5q6k3r7DGFkVbSa86JKP7y
 lkmSFBCBJtxyci3LtDPVY30+tDpzELg=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2e2176 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=D5s9qnzRQ8v5-tUEqgcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: bbPBv5A6WqtmJkqyZ8nrDIP2Baw6TTOI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzMSBTYWx0ZWRfX50XH1wYcY6w6
 qOcCPF3rbBoiUctckB1ubrew+rdT1EoB28u5rPzhK3/SKzh1tBkwxp4DB18pSNiFZ5rMy6dHk9P
 askBYAYVjD/pXbn2QA9wPoYdFyU/9mGibSkZwcWcgAmfrmnbDK33zwmCmT32SuiXTVEwYqSkZIy
 nB6H7NG9PuiH61W10WeIlXVstU+DIMb+3uN1FoH11gsJyAo3sJtQkIJQ+Wy0wRLbuWItBb30Se4
 lNLhQOrZMY1YKnXA3QHm2kcq+I7bVchHNSeL0v5+5LBJd8O7Vd4YdvjQvM2+TQ6rgpnTA8GesB7
 J1RNkynIDzzJo8ovJ731HbKFQLpCxf/6jWcEKjwe5LvyKYlYJhUBH1TXlmE77qAJyZACBtqgG0U
 Ui41hdb9hzP9XBRS0Z2v9xEQ+T8Kseykc3wq+14yao/5Ft1HI+tcc0uk9IEX3/GFU50+E1v9DyX
 HTfInX2DcglbvpVHShA==
X-Proofpoint-ORIG-GUID: bbPBv5A6WqtmJkqyZ8nrDIP2Baw6TTOI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250031

A 2-step palindrome pattern is compressed by the "ping pong" detection
to a single LUT entry, so the high and low indices of its allocation
are identical. lpg_lut_free() treats identical indices as an
unallocated range and skips clearing the bitmap, so the LUT entry is
leaked. A single-entry LUT range is also something the hardware must
not be programmed with, which is why patterns of length 1 are
rejected up front.

Avoid ping-pong compression for 2-step patterns, so a LUT allocation
never ends up as a single entry.

Fixes: 24e2d05d1b689 ("leds: Add driver for Qualcomm LPG")
Closes: https://lore.kernel.org/linux-leds/7e474cdf-fcb2-468d-844d-f8afb5976d16@oss.qualcomm.com/
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
---
 drivers/leds/rgb/leds-qcom-lpg.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/leds/rgb/leds-qcom-lpg.c b/drivers/leds/rgb/leds-qcom-lpg.c
index 24ffe079f221..653391c6f893 100644
--- a/drivers/leds/rgb/leds-qcom-lpg.c
+++ b/drivers/leds/rgb/leds-qcom-lpg.c
@@ -1042,8 +1042,13 @@ static int lpg_pattern_set(struct lpg_led *led, struct led_pattern *led_pattern,
 	 * "low pause" and "high pause" with a dedicated SDAM LUT.
 	 */
 
-	/* Detect palindromes and use "ping pong" to reduce LUT usage */
-	if (lpg->lut_base) {
+	/*
+	 * Detect palindromes and use "ping pong" to reduce LUT usage. Skip
+	 * 2-step patterns, as compressing them would leave a single LUT entry,
+	 * which the hardware doesn't handle (see the length check above) and
+	 * which can't be told apart from an unallocated range when freeing.
+	 */
+	if (lpg->lut_base && len > 2) {
 		for (i = 0; i < len / 2; i++) {
 			brightness_a = pattern[i].brightness;
 			brightness_b = pattern[len - i - 1].brightness;

-- 
2.43.0

