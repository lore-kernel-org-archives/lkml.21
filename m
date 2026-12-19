Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655141;
	b=XGP2vwGOahnD4ESF13a3wmcHjSA3CPKfvPFGnqS15s1rWfB5EmtxeIkuIsqRu/LvXE99
	 iZ3S3CqdjY2eH6xSaXYwevGGGluJNpItjlHVbA0mpFXQ/ln750+hai7hcvJJX01gURLwR
	 7Md4TpuTOtoo3ucv6lnwbIwqTwESyIE4S8uCvtOZxkf/rt0GjJCtwLV2iy/FR2iaI0kEr
	 fcX8RzCERMwi6vFgDqaVkraEA8j81wKiRJiRqeC0Fyi/v2C6HHFoTgXiAMyxPVeSZpjJj
	 8ocoiSdBOQtChjKrnHoqzRr/Njs3C/b43aMY3nPgMM8mrORibeYzrRURvhY+EphsOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655141;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
	b=oq75tJxN8wChGGH9i+A/Jub8HmPklEeDWrwIffjp4biIBmMjtPyI1TniMhlIQTGfGciU
	 yrE02eiyv0IPhLM8l8TDWGFXXQsyiRI0pvwLgLkSOsaOR9QE67driz8VQ4DGwjKfrUTKV
	 oi9668N/4y48bRJf52xRD7lSZtpoydgQVy+eJQIr9ibWI/Qc8KN/EqX046Tj1dGhanKl/
	 I1bHRfrwtWNj4Kml1tp3oIkg/AKHXGWbr2/SNWG26PmAJ4oDNkEDDYbQe4R1twlvSgc2x
	 ptJ342vlSLODAsznrkE4qLIquKnAjqebbRGOna47R6/+ncKFcLKtUu0RzEkSerrtckA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHnLwYTL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DbDUTgKT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37326606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37326606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KHnLwYTL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DbDUTgKT
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3jh5h3228378
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=; b=KHnLwYTLFfVdCz8Q
	eak9OhXWRjynYpGs+/YwChkEZ7MOenYaIhVZmC89TnT9cbxX3mDNps05i4OP3SMi
	ZvsGlCwBuxEwYsMoqAV7E/AyIVc8ArPXq0X1bbzYsRILbMnoeiTQX23Tk5nCd83f
	s74IQ/6EBgii3VXiG5j0VYFmUA4qWYEZePdMnNqgLvACwltZBmGjUsZJAhFRk9cS
	ysLV/uSq4zlcRkFZoEF2tFoDtK1SUk2RVL5hRCg+yF9GQNnTGnWkTnhsW9Zzm7ht
	HKszeNWJkt/PkYUyAM/ahegdTisDvr2Lq/acV88Hmct37x/O4UFmxm1FGyBD0DkT
	njF9jQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnja8g31p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:39:00 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38355b03cb8so2800415eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655139; x=1798259939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
        b=DbDUTgKTQ1mtrZauv01Y3A/eVR4nVlAQE/PPgiuHor2ctPsZRuLvIKUb72N2iiOU3k
         HsUc8IuKLzdutBe/g/gW+P6UsqQO1mzB6skHGUJ3eZy2u19qS4UAcv3vCXebu08jbOBT
         0uMUDiSx6fMQgJMrL5WTkpv+Ok8raq7151IsCLaGUQ3ECplkjjE8ymu7oA2zVpUaL36i
         M67Wzk9TwyybKCxiei17R9cSDqOXy6ETlwJ5daXzPTdQyoHx0d15GaVHRUa0cWRO9GyX
         FsaASzS4O/klkE436dLH5YzP/qutp1Ud79nczAWnLm3m+SaR36y+rFmtLwwvEoJIUBnj
         fGrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655139; x=1798259939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VajxJScI9PwEl6giA3tNsos0VsrpnJnqSvq9jhf+7Vk=;
        b=tQdtyyQ7NA3iRoluYMcF64rgY4YcmzQKX3TrIVHTEMqrtq0weXZRYBw7p2rz6iTbOj
         y71u0m4ZZUnEf6r8s/nvZ5dMDJd7ms2EUFfL1D82SovfWOY7edtj4Z4Rf+HTiyAsz/Ju
         j/2tRdXpKFhdMH/ZW+UbyDcWylckXVZEbIkNqyyW1p4Tq9nhSGmKc0Fftzoly4K5W+v/
         vbyvQoX+XdmCbg9hwmW3by5IINcHIuFvJrGEWuqzj5jKZeo+R96o4FTIrgCMEX9ZfNrH
         q1JuEm/G7eTtH/0UJ+YLCBReRsPH3atDHRzg3BXDuw96jgKuKCGGrnt5GzU4YyhsvX2F
         ogLw==
X-Forwarded-Encrypted: i=1; AL+hErHiSI9k818hzWMQJmxvIzwsNy8K6KvFBqpmRywo4oC9KkN81yZZWvcZSu4V0wGnDUISvtwfWOmCt5fTftI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlq9nRK7OmviiOODFb4eTXOYTLDCpc+83b+OGbmar+bMJh6D8a
	LxADHmJuTlXm9k4Hr/iJ7kl20Z9SJKzK9KeM4aDOiJrseBVe7laYR+T5okxtCI6A/nQC/9PO0Em
	LOwhzT2fSMeb1HyL4S0YOH7qUrPWGZvVWcZOcv8j8ORh4LSrKsE95D90YCoKXroaPApA=
X-Gm-Gg: AZFdTZeoNkgWUVORL9mOeXy5E3mtZNZbuGluUG38LgSSG9dWIxeq5RYGza7lX7upbCP
	Tsq0/7d3kpo/tKLHgBcIn43pVVad8LIH8NTSAZRd0y+TazR0V4PaQrwtilWauJQq2spJsy/8O1t
	RrFmsPCR2FyE0emend+v1lo0347tte5XBK3ekMy/saDMhT2ttvNRNNH4/zeohJ2tokABVbUzHsQ
	AXkgX26DiHWOUyeTAxPIT7hLk0OMST22CHi/qfQAMiYQkzyJ6RLNHhJ1g6RHa85RBs/JVJRLEuI
	ckU9qCrxaSLO45V0Jh2HJ6T6QSnMkhsZuHx5nxxWYWt+DcSYX2Jyyu2tCaGSq2l/mK4bCMqnpLk
	g2yYcFl2qNUx/002uwC9KFcqoQg1HhGt620tmz3veF012fHL5EqdP5pU9sRSOMLpVjGnqSofmql
	6paCQtv+EZoxq3jaSs0fxPp0X2WQ2B/X3o2fHTHa4tC53ruuoCNXuatQyXCv7fScf2RQaEikfF8
	R0yZepjosBZugW3
X-Received: by 2002:a05:7300:3b21:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a9ce9fe02mr667974eec.2.1797655139367;
        Fri, 18 Dec 2026 20:38:59 -0800 (PST)
X-Received: by 2002:a05:7300:3b21:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38a9ce9fe02mr667940eec.2.1797655138811;
        Fri, 18 Dec 2026 20:38:58 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:58 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:17 +0530
Subject: [PATCH v10 07/12] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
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
Message-Id: <20261219-08-dts-v10-7-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-ORIG-GUID: hdhmGBvuM3oGgPRD7GudybGay9ljvcX1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX1/ExjWl59dU/
 dBMKRvsTh6dQ87AgR6ry3JOw480I7ckBAQIxRgqTF+PP5nfEcNQN8a4E2h+lsEx5q4/7vfN40Xn
 A2ISD4XYchde+Kjg6PA+C6SV/vMG5Qs=
X-Authority-Analysis: v=2.4 cv=cu4OAF4i c=1 sm=1 tr=0 ts=6b260a64 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=oTQqOnWIMzOobJ4mAXcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: hdhmGBvuM3oGgPRD7GudybGay9ljvcX1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX9F+mTi7ioIZg
 D7wCMg1tIFhUh8f104hlUWe5t86PNJiZEiMFjxgQGbLPEg+K5n+qbvQXtpQBIVmF+k4RaziYlpU
 3kTFaP5ULBblkO7gIKBtcmZcGdTAuLjyB/KfbBhkXwAUj4LkYXBeKd9cU0COY8Y86x+GfDz9bzE
 v80zI26U07nq5mvnghxzyn/PbRfv60kZgZy9XwWi/aybOkwlXNP1LX2A0Mwar9qDtG+MjdYP6Be
 SXdrKwvCYVyZsPRMJanjZ5ujAGv54HDTp9cBnp2/8VEjfzcNHeEB3jtvc5kEjr4GqVvvCBJ7J96
 I79IEur2x3TlHPEeovNYEmYcL/nPuFL/mAtGPC9zW2feaxPj6Q+kNTeJbfa6lhZPQXBjHFK/F4o
 yigKvWwobso6jsT1i5VfHAkeVQQhJwLVTgj69XscbkUmkUvfLUMDCtMMRzYNgk40lfh7pX8vn6x
 VARwXshxh+FbefsldjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 suspectscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

Describe the SDHCI ICE register region and clock, and enable CQE support
for the IPQ5210 SDHCI controller.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 133a683144fd..1110362baedc 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -457,11 +457,35 @@ sdhc: mmc@7804000 {
 				      "core",
 				      "xo";
 			resets = <&gcc GCC_SDCC_BCR>;
+
+			qcom,ice = <&sdhc_ice>;
 			non-removable;
+			supports-cqe;
 
 			status = "disabled";
 		};
 
+		sdhc_ice: crypto@7808000 {
+			compatible = "qcom,ipq5210-inline-crypto-engine",
+				     "qcom,inline-crypto-engine";
+			reg = <0x0 0x07808000 0x0 0x2000>;
+
+			clocks = <&gcc GCC_SDCC1_ICE_CORE_CLK>,
+				 <&gcc GCC_SDCC1_AHB_CLK>;
+			clock-names = "core",
+				      "iface";
+
+			operating-points-v2 = <&sdhc_ice_opp_table>;
+
+			sdhc_ice_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+				};
+			};
+		};
+
 		qpic_bam: dma-controller@7984000 {
 			compatible = "qcom,bam-v1.7.0";
 			reg = <0x0 0x07984000 0x0 0x1c000>;

-- 
2.34.1

