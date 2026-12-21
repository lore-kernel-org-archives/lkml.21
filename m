Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858638;
	b=RBl5O+YBBJpYer7FCGnOLgnfZEuUlArjQ/HmhuzZnI1SFMPIcxfZSLbNw84kEKg+k5P/
	 qWQh8vkVGKOVggleORq6bWyHzu1xT/DGnMFHiAi11WP9kyXMDC6fwNimQdslTtSLbsrkB
	 qlGDkVinTrzjdH5R1Mz3IWI2GEPaJprY9/fpIVY/aCEBdYZmU4HQHmt1zmsi8i+TtdpYZ
	 pk3wFIkuO+WtDimxp8VXnij1uLWIibfSJchTrsibhsJPfyjw3iMDo/j3J0eRLUtZVDHYj
	 are+P/mRHNyEsfqEHuZS8Y6EvDeAWcQqGDT8bgJnF/DA+Pl5625iTDzwTRvtVX9GOeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858638;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
	b=D8bhtLFMIXIkWLMDOxZXeO8VdSi6pGPZx7jq9RfEb8xD2uwJrn/tEBY8HvYc79B4x3c0
	 YHpXVQX4Oh3CwDswmqSUT/oV0JLlc8GAgJ5A0onivfVOBhe9QuvtwLBZIuDbZShQxKowB
	 YugXLbiH+iHOH35KR+D2gtcBvb5Lkvlvjss4fhQDr5hTBYkmtxcKwkLy6LZAbPzN/jk68
	 4tVeEg/G/15dLrdHlrCGCGPHFPPJIAsYKX/s9zoOGN6uICbBqRbVrAYRFZ0fP0dHLCOen
	 xwQw1fYgD9T/nFNXWDE1f2W3RaJUDbN3Lax4f1tZewVeNv+yTQ5OEUKw4nVlH5oSG3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nahoYlbl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9b+vItg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7FE606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7FE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nahoYlbl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O9b+vItg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCCq4068142
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SYepDQ3KlM9
	0v2o77BHakUqcyvPzmBnXpM0qWZasThg=; b=nahoYlblg3YtP00HNYg9jmHoktG
	NCMfQy9hq/Wrytdp5CIxPW7rfkze8ilaowvEaj3X9ffA3ZIZGIaL/8OBbUk6WZHW
	8d2lXoKELnLsHIem/batvY/QoXCnqgxr6Wl33Um+4pSeEdJbgksEZxFqvqq4O3R9
	Mv1UhgV5qgyUNklsQbu7QHVXRi0yxhrfoDoEWM3hoUDGGuzsDTmlPoNZEZX3ZH/h
	A02DzueXN7SqTAHCCTZjsZKL9TLBH1StaJ10sqxxi58WHFeBXQFjjJJTRr+rm4cY
	KmBK25v1fWgBfrp7OkyScppMMf57VWjrrqN/z+gC0tA76JrbqjJcIFeonDw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6sdg7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:10:36 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so8652663eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858636; x=1798463436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=O9b+vItgNCLNjM6ZkYRyKEcpQhRLlWMBu6zEGtJMd8IIpCseTP46RkmKkCs23QDFBL
         Usw9/IEAKyDlAeJZpIV0NUkJYQH33EebNIgPOySshGyvQyABoVDZrch1/hFkaWVfGJCE
         SIXY8Sc5FQ09UIGZR9L90qORhYwBVBBRL79V4AjhMH8TRRcWu5C68cY0RrJ3RArMwME6
         egUBUKXiYcwbOMTkpZ5TnudQNR0R11Yw26nyghFbnsV6en7P/mUVs+ychFZFF5EWjyW+
         8vJ+qCUVc1T2CO1/r1A9Ekqtz5vrtutnRaFahDk6/S9mzQTfKoeABX0wnHfHxQhP4WBI
         LVjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858636; x=1798463436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=oWKdKRyMfowy+OEeUC3cckTlOumKjyyz/zU45HEvLDTnkNbiy5IJhPNRaruzfCy0Vd
         v/JTD5t20uT6CqawFVS0CejjfhaqljtJRqmeNrN7icu1aVjLhXEBGDziOXl4ewSkNwQA
         LKWB1+eSTPrGbmZz4mAFHON5IwFZpZDlPvNy2MAhyFA75gYHjHSBl4hgPPSaz2SVdcOY
         QOOZ+baB+XKMOPv3LUbQwgTfy7Hz10BKrr40TNiENOvpqhsSW1+cB9WoHhh53G7Ptp08
         uBMEfyY3F4HxIJXHo3zRIxA+2nCqWxWQs0d8L5cmefsASo22cg2DWNW8Gbq1IcvuBCrs
         9ZVg==
X-Forwarded-Encrypted: i=1; AL+hErF/aeOvCzFVISc8KrUc0cU1SksKmcuKK/3IlKESnPZhukYa/ZVgpTB4NGJitft8LsjN0pIkW9COg1Fjtmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRX5+DWt/VP3ffVcuBmAQKNnctp1s0TcHeXn4pCMjtlV2/BBwr
	ZugeZDdYocMtBcbqmDvzxAqz6fBOtz70FMabuB361V8VWqWG35aholCpFAn+efzKt05Njju8w4P
	UC5T0wjyYtim26b3H9wg043F64lRZxb7ThTcpXvjNDOvB2iMX8cEYxQ37gQwf13lcjRQ=
X-Gm-Gg: AZFdTZeWl+5gXDPZ3qWwlMwOg9CYYro4mDBnGlKjva5e6BqfA9o0/mnJjKUQN6MfA5s
	n7nswlx4+YReJGZ0CPcfoDIuT9rzPDFIABIfxScPihmpXwWcABT9mUoj3GAbDQhS2Sbb/QG+S9L
	4vbBuu01DuD2dOZDwIptbdO2QrGUklRqujPYXOMNh0X97NoVK49sOWZcUEihnH7kAjVoLt6Ko/H
	DigwP+MLnL5//zMzVPk53ZUIsurvWKrs8j3sr7MPQAh5d3ZpYf1VoMPh6zWyu6jL6e94NOMyrqv
	tPj5+crXuwXYuU1USejoNoQwRShqd5aI3BDPuyZNFJj2CE0UxNI97UKBCRV1afo5HzpoLom24j3
	5Amkbog9UAaDSJXhIQIIubTiOM8cCOaOa63k82faG5OXWz8uyBUSfv9NbHzknwAoKtG4msXMVgv
	NWNEgMclc2Y5L8THNl96coWYDKn0srH8AKIxnDKCqvDkI=
X-Received: by 2002:a05:7301:6506:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a9cfe8bf8mr9240732eec.10.1797858635445;
        Mon, 21 Dec 2026 05:10:35 -0800 (PST)
X-Received: by 2002:a05:7301:6506:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a9cfe8bf8mr9240671eec.10.1797858634790;
        Mon, 21 Dec 2026 05:10:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:34 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:07 +0800
Message-ID: <20261221131007.639348-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
References: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8pFZ8flcjXy+
 WlbahXji3+3NJTqnw/6dYNYgXiEGrkSU+2477dIEVlLDPso5jTt3HoDO8L9lfxgwll01Ahk1B/u
 tm+CC98IzPXbsbqVFO52RDX7M4j9zoY=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b29254c cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=f1cM6hnKwqX_T7CTJdoA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: idgf4bTk-fpAeyEflIOZ8c-n0FH-CEHO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX97xlKCip6rYv
 GXch1qN/kv/ns6umeuMn/KVZ4Gk/304j9PekUOaqeSU68gOJYnBTXLUewQizYi1jUfh2nzvH5Uh
 AVzggZ4PvjkRbjysi3s/2ZgnXlVhdbPsHsNpAG4kZwHXTeRQRAsGoSAzV9PjF9BiP/gmhmWvb03
 QJnQveT9Hq6g+jkIY6FYY8Q4Gp8t1p4HyyhQ6fUPwBYhMniwTQperPIgX8kT463/hFHAXMWAhGb
 XkpupT9IrgeQY4KOacog49ONlKVd103nsgEtr3sW5sG6gBVMGpsExtpXmdfYImTWWYEWP+X6Lt7
 V2ieic8W+DoHx804XlTvKik02ylyV6u+vuSy8JkjsNm6Ah2qd0e8JnmobsdpVEOwD1SuMXEWrd8
 uhJv6QG7wt+F7+uAseU015W0y7+HFpf0M0XxNBg13kW52fEP2LDHhvyYzszwlthGMCXzv+vYstB
 b3KhU0qLGTlbha0VyJA==
X-Proofpoint-GUID: idgf4bTk-fpAeyEflIOZ8c-n0FH-CEHO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..602d0197fa3b 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -803,6 +803,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

