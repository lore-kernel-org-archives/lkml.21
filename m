Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479794;
	b=YeaGmLeKE/jbFnp37GnhQOs4imhppYwUPbtfHDs8xqHe0im4gNxacMNa/820jPKqfLYT
	 bw89wSDHNTlms0pGfa4ZkNkzibi4PLjYIpxR32Wm6tBZY6lUQcDvOh+WoO01Z2DV1THhG
	 +FQlgujMBj62tIptl1morRDV2Kjp2EezHE4rmzKcDSi23yi9Hzot6FXeoME0rcvusmIV6
	 BOcQczGPrlVv6ikrFus2u3K5k+2pk/JmrSjiUR1fpF2+2eUOTybnCRHaTquGAbK5iAWCb
	 uk6xebdRTGgz3oWIwg36216qMH6okDU+0bQaV47IENUlTXUOgcU3tKy2/TMjwT7QB6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
	b=jnuG5n3XtLScozyHp6hIt017tXbsdYmosumgAOgi4kAPbsB4mpmB9BBZvXpioGZiianu
	 yl73ConvbMx0fUpOOJDqHi6aC2E5+APR75+rvsXnWbuz8164wSp8ziVvEY18Z4KPH0fPM
	 q+IQjlwc4a3BZPGw/omJ0zSuATecVo0d8LdSXqabHqd5hYAY89HPqyDpwA3Nj759iDDd1
	 81GE17IIygNb3Rl6gmilh87Tj4ywLJzRolBmwGk8bIsOelQhw0SbWKJ4vz79gtHRVCboJ
	 agEgCNi65NFKcvD7UF1D8Q12vr1traM4X8woi6kCBbK1IEMDBzSrM4ubrDJ+KdQOCTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORrHk2xc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Buu9nNVl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7620B606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7620B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ORrHk2xc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Buu9nNVl
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bgQL3585372
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=; b=ORrHk2xcXx/o9Ak3
	rvCUUiRkXQs2dUbOI6ibCeJFEdSt3nVvMjaYa5CusZyRQ5BtvsvqzMJ2bq6Ye8V1
	zzQURlGcAc636ECyobV/yqJCdxDLvUqbfGJN8h7rBGFJdyxg/thqZkbloHqi/0PO
	86RdhSW2XJYRKj9WYCoIXT4K0Y29k33ly7HwQqAzNdJM/xLbdJwjRGBP499IokZE
	4OJ2FE8vR0fqT7XIdkHIqsPsLSwBUlxK7vS1KHy3uHpg0SN9W9HFJM4PWw/S2l6n
	aYkSA/L7d0YTjHhJPs3phjb9j6cGQzCBj7GisG0TWPkDrv7DycN6WJFIAiG3x+Zs
	cDCf7A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse73sa7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:56:33 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b958aea9f9so322052a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479792; x=1798084592; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
        b=Buu9nNVl3G6a7+NgxtFrzkLuYRJADVMXhiH5j3ockqHL5kx1/cxYMKe+Huka0bOfU0
         o6vgkuoa9uMztLRpsKF7SVXiINz8Ae+6QresFbg/whqu1Iq1+a1zVlbMINW7mYFfyO1e
         y782Ha3IE1F0kTPOxnkjyfoD38uiXtlofy+4N56NLrf/SSRaZCD9yzSKO9IJq6dYyDhg
         f0xv7dm5XOn+aY/JpcJuIFojGS78IgPKYXfskjVdyOOBjnOxutQLFjqQUwt155045ZIk
         US6c9cHbuc0PSKSQ/iNHkT6bsmAomLNoPRXRgok26am/oC7HerH6dlPmQ3b3vzulhOBl
         8vXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479792; x=1798084592;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwjZBXr6lvjOq+6cMbXE84IEDstE09PE7/Makg5crzk=;
        b=mkYfLFdUWGi3jltOUtT4tsws1OZtnen3FcnvDbY2MEwSIJYi+oaFPqeLxFlJJVXJtT
         2viaa4iWdYPmMNl56Si+b5nPnN57T5OJij3eWVAv1YuXpacQbZMOMox4ur/UcJkOf7on
         D+oyz4Ymqcrn+Rl3BmXYXY3u287DU5gESh3IEsIyxQ2I4cHnpQ8+rjiyFO/GjQJzt0bO
         YTUPk1sdp8jke798VDQahlaZ6tXb2gpz7Vhldl2nv6VvZJ2lyyhuYVPmM7LeN6hjGRuB
         XmSTINN+loanyy3yjW9o1/oVz662rI9hosktCPXSgGPePIIQEGZrCKUlN6Rxe2ptn9/b
         /CPQ==
X-Forwarded-Encrypted: i=1; AL+hErGgeUCJpplhXPbdnc6ccw62FpNeA58//b1qSTi0RsLkrMZoai5HlezFcMQ0sghRovYgsckDxCbxRLBSXRI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjtcTtCGLgKLwMOfEw5smvtJ9FPSdJ/Azz7rv6OBmOlGzCA3gI
	d1F49lZPMs8OKkY4+7y5crowdP2FfLDtGR0dVq3gSLTOnMul6XUgetKUNxM9WOAzLFgZoWvGNLr
	QCOUhlbtY5EsFb2OCJwEZ1m2xUW0f1Y2bAv8ESV9RNUJJpCtfWXnZOeQtRLrMB/Kbqms=
X-Gm-Gg: AZFdTZc3Zs3itaVhJmU08e84sVwUTPb81I0YM7N5JMeyYSTK0XNHlP4gAg4kYHw0zFu
	0b5P7dCymDA5RBpeIy3Ks5L16IkX5Yg8JkYWRsRT9VfgFHsfBnoLBbwtVYjbQ8aAZO+QxJBCAds
	MepbvPgrCILIjBvXq8+siWeZqiqjQ/KkxZwdvn5Xh/DBZcX27DfMhEAGyjCuGcpsuc5k6crZiAE
	v6neU/VS2IR9ax5yz+1q9Ay5jyXBjbFRWI0aFoiLLtrpRFaGoWwMATvW057M3hkaSPWV6yb/5ZF
	pJPEYMwxqDJu29T9avilcxBPGBddixtWIWbJxSqHCiqBaOSxhIZjyYdEoWFDML1IX4Z1FDAmlqu
	CahSUhOM6eM+Civ4yqAgMYbqHtDdjKi/P/Ftjv7auHgSFgJKSXJMZXr9zevM21hRfIdglLYcTwz
	MC6yQb/HtW
X-Received: by 2002:a17:90b:33c2:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b95e5aa541mr1559679a91.30.1797479792506;
        Wed, 16 Dec 2026 19:56:32 -0800 (PST)
X-Received: by 2002:a17:90b:33c2:b0:3b1:2d77:daf with SMTP id 98e67ed59e1d1-3b95e5aa541mr1559653a91.30.1797479791957;
        Wed, 16 Dec 2026 19:56:31 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:31 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:04 +0530
Subject: [PATCH 02/12] clk: qcom: dprxcc: Add support for Seca DPRX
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
Message-Id: <20261217-seca_clocks-v1-2-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX3N0CkkeeXyLD
 U7XSHgZACfHAYxE9y3v08hzwAyF8ZHCFzNZ+/3sVKELOQNGtxQvDcrI31kuJ1x8ohBd0r0yotyG
 HFEUc1zNXQv9eUJrImJYyo6In1bXRFE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX0BYtagNvLMgE
 GZBrhYufcqv+WwvbAd0sKdtuHVWtoT5tu+ctBZz95IRzw0F1GW9t3sf0ja/ThyeyFHsZfOHJshC
 jTR856/i3MBQ9PzqjXSlw0p3dijncALl8oGO2caKHNCOfyW4v1uTgnob3IdOzpd74SKY7Y+78k1
 kSuhNbZbHf3wwTWP7ZpVqTFLKXFUrKAy+8mmvDqw+ZHAC9TIxmqs/rWFA8dlvFpHK+4L+GYWbTn
 xUEMr3xeUCBLgL7Y4XS85CHpZOIiyyfMa6TOLrVrLSp5s4v8VWNzuR73V5NjV09uezZR7g/Icbj
 iS+GKwuV88BX/bEQ+ayQe2qOY52iEqTnQOsOlgWdyi70znuM/W9Bjdxm9RuKBQjaKR4AR83ybvm
 GGHMbZzyeviQo1vdpUg+LZ265o0fG/20z+ODf6ptG8TUscVngxPvivvRLkrBw/cPpT7/ORyuDiU
 MNJ6H1joIrUAIWNYNzA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b235d71 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=3WfFsWv6bJVX0_G1rO8A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: rxWPF9NTn7hSXlb-W34YSBucWGMNhR52
X-Proofpoint-GUID: rxWPF9NTn7hSXlb-W34YSBucWGMNhR52
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170015

The Display Port Receiver (DPRX) clock controller on the Qualcomm Seca
SoC is the same IP block as the Qualcomm Nord DPRX, sharing the same
register layout, clocks, resets and power domain.

Rather than add a standalone driver that duplicates all of the identical
clock structures, extend the Nord DPRX driver to also drive the
"qcom,seca-dprxcc0" compatible by adding it to the match table.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 drivers/clk/qcom/Kconfig        | 5 +++--
 drivers/clk/qcom/dprxcc0-nord.c | 1 +
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/qcom/Kconfig b/drivers/clk/qcom/Kconfig
index d076d28c10a5b8ec410cbacda984ce2fc88371b0..8f1b4cd79530852e40f68d9b787efa88ad1ef055 100644
--- a/drivers/clk/qcom/Kconfig
+++ b/drivers/clk/qcom/Kconfig
@@ -282,11 +282,12 @@ config CLK_NORD_DPRXCC
 	tristate "Nord DPRX Clock Controller"
 	depends on ARM64 || COMPILE_TEST
 	select CLK_NORD_GCC
+	select CLK_SECA_GCC
 	default m if ARCH_QCOM
 	help
 	  Support for the Display Port Receiver (DPRX) clock controller on
-	  Nord devices. The DPRX clock controller provides clocks for the
-	  DPRX core, audio, AHB and video memory paths.
+	  Nord and Seca devices. The DPRX clock controller provides clocks
+	  for the DPRX core, audio, AHB and video memory paths.
 	  Say Y if you want to support DPRX functionality.
 
 config CLK_NORD_GCC
diff --git a/drivers/clk/qcom/dprxcc0-nord.c b/drivers/clk/qcom/dprxcc0-nord.c
index 456666834a4f41eb9b6eaa99f57023b9a3567549..da2c5029bdfce42ebc4bb79b81be0c7bcd140d77 100644
--- a/drivers/clk/qcom/dprxcc0-nord.c
+++ b/drivers/clk/qcom/dprxcc0-nord.c
@@ -418,6 +418,7 @@ static const struct qcom_cc_desc dprx_cc_0_nord_desc = {
 
 static const struct of_device_id dprx_cc_0_nord_match_table[] = {
 	{ .compatible = "qcom,nord-dprxcc0" },
+	{ .compatible = "qcom,seca-dprxcc0" },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, dprx_cc_0_nord_match_table);

-- 
2.34.1

