Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095804;
	b=xGhl51kbcT9HbhjXci8zV0I69Rti4ujtkZs3IT+OpYw6SOUcXnEKZDaDKD/K+uktQQeS
	 +fOfMacox9nc4iHOocXQPeSo+aUfzU2Yv+WLMQrqj3eYHNIjVhIj91VVH4lsIwuV4Pc0L
	 hE/bl0vKlrs35diF32KbpPQvQ8C0onqcVz5QmGsM/AobU+uGVFJZJuRnKkaPJUKtLAT5i
	 ktsh1MLNiSzv6769uWoamLRaEuTyOqk9S5QeMAqYPbA+Q20Jar7iH0lgYGD+qOUYic7+C
	 lcdWEiV2LFr5dtAx0YlLQhIOtXRmzJCAoPdRlEc+CQngB+NWZaXAAUWvVX5COlqixQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
	b=P1QRj75PYzW6JHsROGIhzTOzyOEPDwkSz2mvBwcjm7fDLwOcWs1uS3nYTW6fFEerJLPT
	 UVqKQ318QQAVJXuBApv8KSXkSBjTNL8mnVzYtz4e0d5AibFipDFADIrGnD5V/SLIYDZiF
	 mspRxM7I8SxXuZG430s2RMmh7rm+LGVphVxwYZR3vaXSCLWLlRmkdet2dCqza7clF1FPh
	 zzLGu6pihJH8ZmZ7yIbFX2NT5W7ii1CaGycUNZ+zONMB4x59KV3KzOrovJMi5EjuqmAaM
	 iFObHbL3CxbsulKtkO1zG0bpuN6XolEQ8wzgC/MSZWboVMXEtPALyLlXMxI3QsXeLyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKKCWnvE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NrbWp/Fi";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67882606A326
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67882606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PKKCWnvE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NrbWp/Fi
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SfCV274661
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=; b=PKKCWnvEK5kTica4
	4Z+maBh060MtkIt9kAfcFgCX0Qs8jLLVdpi1MWRfA5T3fbwoxvKClqFQ3uZwmr4l
	nCYNqJvWUwQlBxz2Z1t2MLbC7tPR/T/6TADWyfuiYu3OgYdbSgsCe0DIvO2+4Qhc
	hRxdlEznDedU0Eo2maJApwzV1VP8uwu4v8BN2OVzBP/uIev9oxVAPJIIGJ+dhJa/
	gjgvlRNnYs36L6pZHQ1OMSEtp2EAe4gZi/odDZlBz1e4bEuMdQcnrT7GTa8/+DzB
	p0pgl+VspHQhoq2jHB1a7yAlvNRYQyBfHGy/krLOrkhtpgsDogYGMzzpaFGG/nWn
	JpvqZA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbaxbkk2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:03:23 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f71af31576so26712285ad.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095802; x=1798700602; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
        b=NrbWp/FiMsQlny++6HZof/zvxoi4tE7gxJ6JCKoa0F2LZFuBXdVl60Xmz1cg+SeIYy
         JoFqumnvTB/2GGP/S6C9VzPWfhtj6ymfRapAbfNuMEQpqn+6jKzndrSt4udAnmIXl1Fe
         WyX7h9671sIo+edjBlJUK3UHY3wihiXU5c4M3PozXAh4m/YNis166abN2LMtTpZ/ujMD
         JtMs1jjohaxaF8Jp+Ft8J9g09FPOzj1fE2Splo9QNzbWb70zKO/JonsCAS7WJAEHbm86
         v2hv+atMttgbpvK0p0PerlzpM05HnxjlKQazE9oPTneIRDRguXLEIDe5QbYe6CswU9u+
         Pe4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095802; x=1798700602;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeQnP/flilVx0OKpJwwnx6T2n3kQhvkl5kvgRPRIlW0=;
        b=HMGisCDZ8EOuP1UBZ0Hpe3MOH6JbgNiW6MrmFTjgth2eSn8CMfqXBx4/sJA+8nKUfm
         9Ix77IRPTt5QPtbsFOLTGgY2YLFZx5sCviPNPFyjdUiWaO94eu0NwYRSLVi3BVEGbo7X
         AlO9AbOcEc9mdNm75OcnB3iKGWydC1JyfSLU1Wkf4T7suUn3VOGDQugY5g5GNG5l7baX
         DW98wPPznDglcs2dj4wuE6a9TXeR9WMzer4nmphUQzoRdcEwHEQ5za/nXaymKA/Dwufm
         LT0ygl4hlZTCINJBbHw4rUQTJMdl+PjhPjRFAiCBR8FMD5rq8pyTpD0wKd92TpACU7KR
         qkZg==
X-Forwarded-Encrypted: i=1; AL+hErFXAFLRKa/qNaM6eo2KBIs1Q5I9ObTocJp1jycxv9EsC/WLzJzkH7oNu4ZxlHFvN6mteMGdWhxBm8mCx7E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHovGQtBDCYWD1garR9vcfGXPj0Z+8+kan4MF9NkIj0V0aVLHFU
	Tt6SYdpqCvELKefeQD+TVsC7LqwzXKuze+vGg5/CUSrEmSDDO6+I2BFSj8ZRGp+tyxjtu7ZJlSq
	NmaQeP4/bci6ab5W/9jBVVjV26nDw03I5Zt1ubOpkqdSo6fSCa4MZf4w/V3Opt+cyJ6E=
X-Gm-Gg: AZFdTZfWaBhQ9a9fVLs9/ESG7jnXJQVCffrIN+wODVhfiWKp46sxnko7+TwV+Wn6Kyp
	1R4fnL3pUOsLhQ3Wo6AXPiAcm7Y91JcZD+93aVMMx8jq/w+bI8jqmE76oa7anV5eUHl45I8gwoh
	pT5E+3q2wDL/JGjsLO9WcLkmMnEhKnKivkLEoxy7ap/4oTrBCIg2aoLUQlvq2gMVHdMS7cRGzco
	Z5icsmzaPDRczVI7TfoOaq2qzvSw4UGbpyMynWPpL9zfolmVZttC4wHv1N8kyaDtX+SXLaroY9F
	+zfCZWwwgzuWr8qW7UFqv9Q4Eh0dKKW45B8sbAbdvTq58W3jEvixns1/KW9NIsYb3QAihgonAZE
	6cERXN8fAtxltekXuEtVktjTWn8XJIJ/5xPectAgXGPoybg3cYGaeF579e94oWHCCzQ4B9siA6P
	M9VXF0sxykal2I33I1Dww=
X-Received: by 2002:a17:903:244f:b0:2f5:3650:b60b with SMTP id d9443c01a7336-2f772325ebdmr73470945ad.26.1798095802379;
        Wed, 23 Dec 2026 23:03:22 -0800 (PST)
X-Received: by 2002:a17:903:244f:b0:2f5:3650:b60b with SMTP id d9443c01a7336-2f772325ebdmr73470735ad.26.1798095801911;
        Wed, 23 Dec 2026 23:03:21 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5963a6ff9sm105701325ad.23.2026.12.23.23.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:03:21 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:33:04 +0530
Subject: [PATCH v2 1/2] arm64: defconfig: Enable Novatek NT37802 panel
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
Message-Id: <20261224-b4-jshekhar-maili-dcp-enable-v2-1-f984855a485d@oss.qualcomm.com>
References: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
In-Reply-To: <20261224-b4-jshekhar-maili-dcp-enable-v2-0-f984855a485d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798095794; l=775;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=NzjA1fmjCIrRuSbANTucoxH9WjvESyc9Eu5o83u/ZgY=;
 b=LkHMm1Gmh6HwdvQ+DmKZGEBM4T0/cB0DMPR08KsuffbNWtHXtt/GCesCW9puy8RqB1DOx1iI1
 hOxNNa/u/pJCpHro6XUSo0I9C8UZPKnR2HpxeMFqAj19iandSl0IBj7
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: uvcPnlK28LNR67EgNtN38-RrOidBZe8o
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX1DpolFmWekmW
 s6y5iJqXIUa63upP3ENq3CDzIb3yT3cp9mBt7Q8ktASVCpzFzGGV0R5F+z+ogQ0VI3Z9FA9hSo3
 DeDEC7TW3MDZloSrGHYMLKuNlJjzd24=
X-Authority-Analysis: v=2.4 cv=Q+NHcI2a c=1 sm=1 tr=0 ts=6b2cc3bb cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XSeZUAT1QIYi88P3lk0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: uvcPnlK28LNR67EgNtN38-RrOidBZe8o
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX+IScPkid6G6j
 Z7qs/t2Aye2Gw/gcjzTd75E0QQKbjLDmcrn2feGLO+ooFZRyyYOa2QSWS0IoMppR5ePmDrLbcq1
 /N1g3FGAvwIoQz3wwcVeo9vUuK4iN9txQPtRQXqLj8d0Nc1FUregRbKAqA+iJglsox9rtSj6ZXh
 utFU/NMZsi0vIjYm2zzLF8MFpI3Kfq+ORXD3KMh7mszl+EprD8lTlsyuQAojCBiSJZLiG8IzzFM
 RjYN3ny66HJDGHnJY1BVRUHi5NBfp0SpvQWV7dFsY6E/8o7QJXJMXTtOcS4vpH/nEE7xCVb6DDk
 B+RjGUrn27KopDAckIccx2voMQH6cg/LzdSvQRFOegeoGQ0/KQN5Mf2jL0/kFabPRmi4urwph3O
 egGNlvoHguKw7GEIg+tMwygRZGs8HpNiTYOkjAB6uSS1GXcZa0dkbSPXEoCUqjxeHcBOJFPQpv0
 2JeglWtxoLyNRpbHXIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240027

Enable the Novatek NT37802 panel driver as a module in arm64
defconfig for use by the Maili MTP DCP display.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 40202afc5e83..7cbacfb965a2 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1048,6 +1048,7 @@ CONFIG_DRM_PANEL_NOVATEK_NT36672A=m
 CONFIG_DRM_PANEL_NOVATEK_NT36672E=m
 CONFIG_DRM_PANEL_NOVATEK_NT37705=m
 CONFIG_DRM_PANEL_NOVATEK_NT37801=m
+CONFIG_DRM_PANEL_NOVATEK_NT37802=m
 CONFIG_DRM_PANEL_RAYDIUM_RM67191=m
 CONFIG_DRM_PANEL_RAYDIUM_RM692E5=m
 CONFIG_DRM_PANEL_RENESAS_R63419=m

-- 
2.43.0

