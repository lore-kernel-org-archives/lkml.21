Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023622;
	b=jInz5cOKQQICzWO6Bp6oRO1mrh3q9kEAbP2hS2YX/Wu8ysGgssN/6wGXEF2yFDL0cY7z
	 zVJ1bwoPrlG/Ba+I6kgyccAbUy8nMkOt3wXiHqbtBJ6Bei0/XSbjihAg8Wkordtt6aFTv
	 ez5HuIk+bP4SQ+5F1H8vPrkPTmAaG2kcrG+SGXGlDfoTw2nI69sGoWBwo/7AVDZsg+IJA
	 OvDc7iuuEeFPrDKKSpb5r8togIpSmY3d6I4mfb1Bzl1SHGURz7IVpx8vQGLtsy5lc5bfq
	 FqARAZXk1H+GDMhm9apZtG+Cr6U5cTfws1AMx2YVkV+lGnlmBLBcXNOmjb+wuVbwCMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023622;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
	b=PiUN6y4JEBvmv0LcpJ1WVlTUHeDsmrkyXODi+rpBhrgKA+MXpv6GuIk15lq+eGFt4LRU
	 bDSKbgBZLnGP61g7YqkZA6A0eoFY0hcePrjAtbtkT/dEsCd4gMlNWh3NsMxJuClvF+zsj
	 wJbWSRtVGDpVqPH89EM1y85kQzmLFlWrLrIRJ5Dh6Zooo2Qmz6QhYX8pMmab+/8dM389N
	 5rS8SCdsII4xc5vWDu0oCSe9fUtpVvgURlRXjjZYp+XLKvmhGFpzqOuGid80S2MpWgdO8
	 sgTKKomxMoebaAFlDpUgx/oP/xnKSAHjFudohreHPkmzCnFU5/1DlkDFN+mmY2gh9ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2LLwViT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C468606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C468606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UmoqIG++;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2LLwViT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNADWHl841292
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=; b=UmoqIG++NAhrF5JB
	U3HG7yfkFA6QGr+G0ZmbilgseVENGen7yV49/OIevloCjRJULtp9wfJ2o8+XjBaN
	8sWJg/uImHXaRsPPB7fuuc9zXE1zQ3UuglU/HGuRk5DgO+joOskhw16oQiOx+ezi
	qTo6BgbPsLxJskh3vmGPd7gXlzXpRlhwZv9683TezOdnRXueo0NAnXfCYXw3zBd/
	g0MHItEjMhU0i0g2FruAIBTG7vORv3vDElw2v10nYVuyOVnLBhh6L8CU7QsIYiJk
	3WpeDlkoRc+LkmW6syB25qRdal6OnaI9TAzvPL1PwKp580hDgvwU8I7Z+Ln+AShU
	2eyouA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0r4s9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 11:00:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b933ce3f96so1510305a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798023621; x=1798628421; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=N2LLwViTYWLyQpB3FdmluBfLpVVq8JvYUtNCsW6s1ZcLZaNRcRiFF3rYy31tmeA+IV
         jPz7mk3rN+X4Peu/JzOD1IFPgNjsFL08KnMEU5sqaYlDCa2ld1I0CDWORhVHKID/N2JP
         FCopqsk7sYNBKtb0RsjLRPI+3sHjtpNTN7sQzRNwKwfREobI8cE/6Hs2ngaopCSluUY9
         cCUSAimexwQxMHgmyuNQQ76GgovKmJ29f/UDJqVA86UShCcBD9Jy6Wozr9SczSLdyblc
         2b3o2VvLF9yLeG7t+QkBpVE+ZHUFcHbl+Pg+v+4jx1L2cyPNulcYFTLkF3JtrDYC81Ow
         mlig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798023621; x=1798628421;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KrdO/AM7JS9Yufi4FdRmnSyv6mgH7p71iFMkJm3iMM=;
        b=tPT501grvP76ZbBBCIJANzfp0cXloC23F5nw56ngQAg6DJrllQZPOUy6C8LnfJ7ZWv
         qbb54m2fdIVIF21hKymhta5utj3DhJWTcIlPwj+lAVSNgAylknLVZkFWoG3YrNG3ROBh
         iMISMIa47KMRy1zR/L6lX96fGtBDR/0YPrVH7S9kKJT5crdbYKRZ6nnNKX1kGykJOOQV
         qjIBG4BfBieu1EXKkFquW6yXa2MJo5PLhpmJAZ/DuJEQnP48YSXDiEXONGcxom4Hky7+
         P1iOneNPL+srUSH1X+tzF4Wnjx6dCgCwF8sFA1KtoqcwiXXnF1745Bj2RyrsiglO+s+b
         RMuQ==
X-Forwarded-Encrypted: i=1; AL+hErEgRFouGwRTa/ZXxN9s+FvlQRJrM7Xf9sf8bCiPHpqGSdTDZszt4ampFLAa4UAvjnryb0NRmIdMv+f5zZk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9r0aeluhZ5Vsu0Soe9pMV4vezJ07+pq6icUER7SVS/Oj/yXsH
	sIj3WuUkS2SQXW5u0MOwfM5f+31ySzzetIqtlXw9E3OHWCl6vk0RUaZTEc6sy9+/mSvEQzdbZwT
	oX5OKvbTD9OR5Mk80RaDQAfaJbPkSgz8twVNtdr/HIuYOsqahrI/h4t8o3QPWdm+Nd2Y=
X-Gm-Gg: AZFdTZdzCRnA8qf6LD8/o6rJqBUxNf/ticOU7u494OW+Qw640EGSC9avUBfk+YYwfgo
	Ptkff1/EHHAXcasbE9lzPoXzXIkUrPxbiL8UOtFOE30UULRL4Y+4soa7BX6nfONBFWqXtQKVoa4
	cdcLt5mY9o/O2U/VWYiJ5pAn6zuLf0De7LPq1BVaD03UDPOJTQrX7s4YRtAJSPXoLEbvxBwnmMo
	qGWtlNY+DiXYZry0hfRnrBSw8w4SarzuqbhzAFmrtx9vtXX2xk5bRCCdUtLkGabEZMNM3GmO5Zh
	KwnJD9jHJgQG6sOAF5uzulwvW8fQqUYa8fykoxWkn/UIcLnL/5tPBA/2dGOUoE+Trk3SGDsY+dO
	LVcVZvxNP15ErnXCMhfsspPJD6kYkRVliE7aPG07YBUb01FWrnPzsXtOnJRPhCnhBXiVeuMV4uR
	KhPScJ3fjX5yAf6T8=
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210807a91.11.1798023620455;
        Wed, 23 Dec 2026 03:00:20 -0800 (PST)
X-Received: by 2002:a17:90b:4b8b:b0:3b0:9984:18c9 with SMTP id 98e67ed59e1d1-3bbbb0e7e96mr4210718a91.11.1798023619574;
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd1ef9af6sm3296897a91.1.2026.12.23.03.00.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:00:19 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:30:03 +0530
Subject: [PATCH v2 1/3] arm64: dts: qcom: monaco-arduino-monza: Fix camera
 GPIO line name for Monza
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
Message-Id: <20261223-monza_sensor-v2-1-b1abc59269db@oss.qualcomm.com>
References: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
In-Reply-To: <20261223-monza_sensor-v2-0-b1abc59269db@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798023605; l=1667;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=GHL8H5k+hcB92I0Y0n/3KyBEo+opB21hOPZAXS0/gOk=;
 b=1gH8gMHr7MexQ5CvSWQLwRPg11P8FYkFy+SQFeO/HVI5Sc2f2P+HRGMaoH8QUwNabu8v+WHRg
 c19P3Oy9GX8Dw25yCpwrOjw+lS7E1XXwGZz3Waj01wd9lZTC+9kWB8P
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX0h+YdbO/pp9O
 hTrIHiHsgQ6PQSqEqpPkoHnCfC7EU2rnPD0FS55QP5ncxItfmEk/XL3sKhLXDClrokNQC1HYCHz
 UiXlZUYZfQ+Tyc5BrN34bXeNKh4uXw0Fh2kgi1saZYA9rSJzT7LYYNvH5GwBxq9tKBju1ImmbHX
 w24LKueGC83jx0T6KHPzmLHeEdVfCLm/e/Jx/MMO4N4LUnwNlpHnWhAIaE9k0juOXHmW2nNflnq
 XDoFd/lHyaj/voDbF/Lowjm5yaF/5wBAVMbUgtHIQuvisnTbnx/3Ez0rV8MbZlV5Ddgq9ooNWom
 nM/LIVltOyD6tfed+5UNKB4g7JwAhQm8gDmHEqK5XLcCUson0BSsXvk5afS4bs2Aptfw72enX/l
 1sCP0PU0N0ThIsq5PiBU9pl/1Hr2Yk/mm1bkitn3EfUrzSCnD4t6pMJinltznUBw5niCHE/pX5X
 U68LxgOwlDiVLNZZe6w==
X-Proofpoint-ORIG-GUID: QGai9gxyUNmoA6uO_hrcmTdo2doFB5Qa
X-Proofpoint-GUID: QGai9gxyUNmoA6uO_hrcmTdo2doFB5Qa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0MSBTYWx0ZWRfX8LyGfPgXwMCC
 XtPrAPZCvG0W5B/DPQBwuXub1DEssKe6SCiLh4bHfoJKIXTG+lJ+5S7M7Hvsql6gO7RELjsz+q5
 r+DJOORyPu+EPZ+TYSuiJwJNit+RmBQ=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2ba9c5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=BkV1-k2FpCErq2zs4woA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230041

Camera 0 reset is wired to TLMM GPIO64 on Monza, but the GPIO line
name table labels GPIO65 as FLAT0_P17_GPIO. Move the line name to
GPIO64 so the debug metadata matches the actual board wiring.

Fixes: ab10953c2678 ("arm64: dts: qcom: monaco-arduino-monza: Add GPIO line names")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-276852@kernel.org/
Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 51e536b6839fced4c0281b2d90e751f21e56e0dc..70df8f9e66129574c62ec7060742733898d26ad9 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -639,8 +639,8 @@ &tlmm {
 			  "", "", "MCU_BOOT0", "CYPD_SWCLK", "",
 			  "", "", "FORCE_USB_BOOT", "", "",
 			  "", "", "JMEDIA_SOC_CC0_SDA", "JMEDIA_SOC_CC0_SCL", "JMEDIA_SOC_CC1_SDA",
-			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "",
-			  "FLAT0_P17_GPIO", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
+			  "JMEDIA_SOC_CC1_SCL", "", "", "MCU_PG12", "FLAT0_P17_GPIO",
+			  "", "", "JMEDIA_SOC_CAM_MCLK0", "JMEDIA_SOC_CAM_MCLK1", "MCU_PG9",
 			  "MCU_PA13_SWDIO", "MCU_PA14_SWCLK", "", "JMISC_SOC_GPIO_0", "JMISC_SOC_GPIO_1",
 			  "FLAT1_P17_GPIO", "", "JHAT_P32_PWM0", "MCU_NRST", "USER_BUTTON",
 			  "JHAT_P31_GPIO", "JHAT_P33_GPIO",  "FLAT2_P17_GPIO", "JHAT_P07_GPCLK0", "JHAT_P36_UART_CTS",

-- 
2.34.1

