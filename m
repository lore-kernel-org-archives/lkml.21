Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725503;
	b=juvwUejEPOjJTdQp0p6xOas6driJZpEr2Rt+Dunuu+m5xU6zFrJolxj6+T91F1SSXG/j
	 dZYwHjsFtum8T09eR/TWcSaGcQv72sEMgUTpIwA/dSFIUIxu/e+akq5mpru0rHUFS9mPL
	 bqd1HdUpYXQcG18nl/v8xyKvJqe2NmzrvozlBU/lWMit395BQV343xl8B0tLTKSI8WZBq
	 j5HtBwlPvtEFeavw2I+p6fMOAk6fVgqdTV4oO5YLy4zSsgS2IDpmHPOJdCSUd3f1WDWkM
	 qVE7embmP4N4sV1yYdhsSlF0YS7I5kVWUEAKgQFti1wIVIz5GRatGY2PdFBOz0GPUbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725503;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
	b=wP6VYFofZWx23HXTnNc6Rd/pHLm5QZxgyUH9hIJaWcEzMmMb5L4cjCYgef18W9lyoaMl
	 jNy4hM8yKnpmmNVgaSU+T/vIbhUj/5TuuTih4SmM8pE2GtUfJPZ889OsgAY3YweFohGGH
	 TdSt7gIYG8f8UTleTb2Zx7/gYp8EVaE0Ur0e8L0vueIbKIBLl53udUSqH7hG37y/yo5Bi
	 GuVnw/i6xwnipCzwGUsHMUEcirL4jC/7IeFUm5dQgXcGXMENNl/xmIIsFMioI9b2w9qPb
	 60MU86MpDpM0vj7k/qbMB0OhYa0E/arF3VY9D1qgGepJlo1q0tamfXT5klUspGcxJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bVqZPpuN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fftO4rv+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2003606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2003606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bVqZPpuN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fftO4rv+
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8A8BV91190049
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 10:25:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=; b=bVqZPpuNOMBZbFDl
	YJeB/c8A6ON/CbD43aC2nztOn5WQ/ERJ4skrdtEGXILOBYygyP7LyUrBBcTe9QPp
	MaJRZNhXvQcRDPCk+UggBtcJmau6Dqp8EEReBlNMxRMnEFQQuSf0Onqi6aM8cLcm
	+m00wKQWU2fdxhUnkIPiDsK3xYgPSWFAA1T6ZnxnKeQ1rcOlH5Y78cJbiGIPTdTr
	OHlRVNt3lslqkr0adtbu9TWrTS2IhU0Pg+Wk32TXBscgfcjQFEfmSamWF6ZTO/Cb
	UKV5WPjQ6Zy2SGoC2zIEfD9gliDPp9FXsNljWJxnmc64j8mdH8jRENDQ1wDumLAJ
	C+YrEA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebea95mm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:25:01 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921de759a01so105922616d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725501; x=1797330301; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
        b=fftO4rv+QApGBG2gtxPBW7muyyVd+WBlLX/ZCOMZ9PhJ411plx5tw0UIUmbjVY0mUr
         Rcie8BQ5ziqp5GONhSFJUUAhLJnXxIXvAU1xv+TFM3dvwxZTzuCAp/hk8nouYPdiwATW
         lK9Dr7LhVTDxizDUka1oPQJlQhL8z1x3HkX8vfs8yEEoXpWoCE0Vo3UkG+pbWEajcV2F
         wt1LfITDv56iem0/25ty0MHN+g65r8Ndcl1OEYYCsoL8Es4ut/5GUkDcoQFjVXTD++kl
         nqaGO9EFLrU0EsFaiKYl41e4hcffnycE0Ukvzla1gi1hj5vPx12oxPadV5pOTzeP6FlI
         Pm1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725501; x=1797330301;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/GEAbSduUY3odgY755evF3HlT/d+rSuAb5xC0z9IKQ=;
        b=q70jrSVneoDXv8Y/43PI6KdvsLlupxWATtPv5miml17UseJPPRxOAIYG+XOuTIpCvv
         Gb7QDApNmGFOS1yPhQFLMk1DatvpF3fkft+PD+2XohvcKbTZAQ1Pfs7tNDtUaO2VnZGk
         JvHBx4wdSXiLOnKGxtFMuBIhSzKWirjKc3PDzeApoR7BMzCRt5ZmVRUlKX7isHzUeEz+
         9QztDfa10jlv7unBWvL/+eJnoxlskO5Sm+mVzKnhx2crfzFn9Pgecic5tjPYm+hNR8ch
         PvoMsAtSGAV4cn0M93S2thrE2IvJlbk6qwP+1/9Gpu81JM8EbK+t1NOphK3Ox5YSgPBW
         ujIw==
X-Forwarded-Encrypted: i=1; AL+hErFJmN7Iyn3Auo3j/v8DUBV6Z+h0/zI/pwrSQhRY4xbthy6hagoUII7A6i6CSHW8Vnfk7N86GafJd3RZK6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzx12XaiDOMA/jv1TX0dch4PK+pYLvsameSVF4xl9ypKSKSvtF
	/U+iXTweaf5vkKFvVRBsTPNmrOaZFV94fnqymhJhPFLOeIDOizbOZZPZBK90RDKX88prdSgivYG
	n3n3MKPCKJc4njJOG6NFXd64oRtTtnD2ujTGdPx2QE/07FwRXF8PNGvCIw61++5jMDFU=
X-Gm-Gg: AZFdTZdxgOGlzz5eldHmiMvOqpFhPTAMpZ4vDN6rfHH6ndWb072py8FNEIwTiz7cuNo
	DAy/CF49+wsOm8V3bTIlQun8DZShtrhcmKS8PDAEgGzyKP6d/tSX+u4r/pwtIiSjdy6B8l8faUP
	Hf7yZr7qz2iB+iZa0ti23g68CEX47qsuLPZMZIsFUMLEI++lu2C2U4b6BbX3vbEhKmcuR/26VQm
	XkWDjbT/ze7XjG1YWJQl5RXqBycyJUiYmcQCVhmJqK5oYuo1s4ac8S37nUL7m33YutfDAVKAEeH
	ZKMlRIQL/OHGfimdEgzMYy6TG1Urj2fvOBz38+Bo35V/aTRqOr9J4xwphPOWJFasNOO93rBmuwi
	r7GddUwa6J/Zb5VPuGJeYyEj0wPcaLCxabzbEnIzNw5b3fAq1VZf1rq32Fy2DWTsU0zke4Cdaqb
	0zJpPoRGgzm9zjgb/nIK81txTSGkG9MhSwRArdi9ssgg==
X-Received: by 2002:a05:6214:2586:b0:921:3766:8315 with SMTP id 6a1803df08f44-921e26b71e3mr201054856d6.35.1796725501267;
        Tue, 08 Dec 2026 02:25:01 -0800 (PST)
X-Received: by 2002:a05:6214:2586:b0:921:3766:8315 with SMTP id 6a1803df08f44-921e26b71e3mr201054646d6.35.1796725500665;
        Tue, 08 Dec 2026 02:25:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:25:00 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:24:00 +0800
Subject: [PATCH v4 10/10] arm64: defconfig: Enable OmniVision OG0VE1B
 camera sensor driver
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
Message-Id: <20261208-hamoa_evk-v4-10-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=743;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=TFm0eZmYUrb6P6UAvIUds3c8J3ELHcV+5EudZSZIvdQ=;
 b=TR6HM36SfEPawIj7oDQk1OOXumRT334lWY7/5DJe2zPzqd9gBA5zx4OnI/cC5+Bu/3MBWAqGh
 ibPbGNTNbaGAK7tzGdtXujg7APLPhbXun3Boa6EH/w7+SUFAySNJPcV
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX4HbFuCG+S9Z7
 LvQThzTD+CNgt/ESx9fET6MI2CYtIvmJFGOs3g3zBpLdA27+gIzFi69oOK5Y1kbRSlmSqXFxXkc
 fHBr4tNN6tNCpiUwgTRQ+XGVk31UjrQ2yzvKlXw3Ll/1oq7WfdOgxfIqfkzuulvZ62U7hxKjEQg
 D6yrQXdSZA0d6wuncTUmmXLj50kL/D4abUFpSAugTJxDfXcg30TYUVI9wEGAxlquWInbt6EfnCS
 EybU3cPYGhYDWgsy7RL0AFI2JGCh5Ioh/QP68gE/QTo/mi+GDdeXsHc5Rrq6H260WcepRAONgL1
 PtNRTQqknDP1r9qZy8WxeVZl1FljjWk8vvwvc1odM8O42orzwsO0bgbwjxqTfQMlV/E6ByItiIQ
 aTPk16Sn4yGk03aTgV7CS6lY60FNlOQhJ/i5dM8eDMdlNPFqPJ/F4/q6uZsBIpMYFKzauYpldsK
 APtbGInMJ/rxqGdWaSA==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b17dafd cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=OzB86G_ISBgOLOuMWUoA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfXypgm7TXTOWsd
 GUO9x4SGe1zTu+JV302HAfmE3jEeD0AVIWcRBvkdHcLNcQF0mWDNI8JGmjPX2ILtqaA3/XovgMT
 6RC+9t6rJqozxr0nurqJ5iySxPNV9bc=
X-Proofpoint-ORIG-GUID: zofDxk4IhXJddoBVx3_9t_NhC392eLJB
X-Proofpoint-GUID: zofDxk4IhXJddoBVx3_9t_NhC392eLJB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080034

Enable the OmniVision OG0VE1B driver, which also supports the OG0VA1B
monochrome sensor used on the Qualcomm Purwa IoT EVK.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7fe4d9ebb380ba4273deb13519f61..75e22e0a9836b42e1ebc5b3753ec12f9e489a65b 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -970,6 +970,7 @@ CONFIG_VIDEO_TI_J721E_CSI2RX=m
 CONFIG_VIDEO_HANTRO=m
 CONFIG_VIDEO_IMX219=m
 CONFIG_VIDEO_IMX412=m
+CONFIG_VIDEO_OG0VE1B=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m

-- 
2.34.1

