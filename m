Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336586;
	b=hbD4jgnU2L8TV0FybMckfU1fYYEKLjGtTEZdpRdOs3EkkzpIbG+5nEboB+O0ZFf/pHv1
	 QDVuDhhdfE5TViaobeAiP+TpxF3QSSSag2bHsBjPQLvr9n59XcO2YuYLhFcvjJJkoUceI
	 NQVWAhbGOqQUNngr4S4AL69O2ch8v+7yn4q0PkAE0vdTtJfGtDERLTrWMF6EvZxtBKIlY
	 rbaR1bSJ6Bh++Gn1sBXCQGQG4+1n7zvkBHg6qFQr/T931qtwfL/ZzNaHRy89WDUBytFF9
	 BTcRntcy+VTsrDFVjMsUDa/PF+n7JEKlNdgOfBDNPMSND/WYwXcUWs/OYTLKjkPIJFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
	b=BKitpxmszfgk0M+DdgOklLB+MBqR4TGbrB4wjXtlJW40QikUdi9ZCva/QCzlrMtSnQeT
	 sbTQQA9HOqoLaKdS48OcRMumj/JywIfvNcGXOAIlVeKGXlBrJ8lnhZaqbthx4ZOYVvauz
	 tzAjtt4mPW8+H61gKDuvSlNgHvIflemOllYM1lwtYP+2OvKuqA4is1qBXwQOr2T3zqUVZ
	 nCQSRlYFbCwEXmgv6Eu0EENvnVL4kU/Q1UQB9iChvzUjt2WsTdUEgIXN8JDJ1rzxLoPkt
	 rC4U8d1A3Y/TQpVJ2Zb0MVD8onOY5wo2t8CZ52q/KiX4PzUaZYbGVspRqf7kSndI1ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZcZJOW4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VhQdVOid;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B6FA606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B6FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YZcZJOW4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VhQdVOid
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9FPll2763117
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=; b=YZcZJOW4QzySUC6A
	tXwNGzBZgV+TFQkuLV7B/tBJ9JulaPHG43QR9lLBXyegWgs1qkD/eAJnRp2dufPF
	UERNPNdvjuau+04cPWSlLtsiVIKEQiekNSGumE/B8uNpSzPqG+nwg2niY6MNkoFQ
	tKWQX0Qa2wmHlOC1tllCeFYSDJ6uP/DcMOX04mmFLxd5uvTMTUm4zjgnrI3a7uO+
	r7E/k2x20DELDNEgzt3UImZ+0/GsSU61nMvAPYAZ9cqCmGwQvAyB3GpvU2onp4Us
	EJLJigvVdLg1Nyq0LFYTIltzwEx4IUDRHSQiHqP758gu14fSDRH14NMvhUI/2y2z
	DQGp9g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sb9dp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:09:45 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b45655b428so1027201a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336584; x=1797941384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
        b=VhQdVOid719Ae8Gl1xd0G05FnMjgK8lyPJ/haNJc/Lvd4CSkzZER4YKoMA8H/I2VyD
         OjwNcc8MpwyKmdEIDWu7U9ndSu51FTKxEYDIc3zBkZCIbJOzC0udpDfJZ7dP5dJTpjsd
         6pEqs+Tgh8UOTQnPBRkwAB3hkkqhg6z1a3m2x4ATS674Y/+wcGT2dfaVJ+7NLUcSdzEK
         yV2DHvWvlaeJsoR6T1uWqpDINkuFFS5+5PqpTU41O8oe+ZMzi2uCR59XE6rYBU5S7v3i
         z2iQh3u9xyn+8+EVLLszr/01Ka8HuNd7jxdYTJzU3u6NS5Yj6+c09wpmkO194W58Byiq
         GDzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336584; x=1797941384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIFzpr5UKQxq8Innj4O9uTZL5FKX3FeeSKkIBHzXZAQ=;
        b=XJ8xdaooAItntt5zLFtDGk+Pu+MNUNqBf3Orxl5PYz4DEoea+SyCrAD5lMi/xPVhzV
         xEVzn5hVd56AHUsekyr/2ZEUSCS5vRFAd8Tkk0X3WhCDial3T6ZXD7bRNa4ANwTcUCZG
         tj6oHXvAX57O//4gDVohB5Rzo8wf0d3YtcoS9Y+1FPBsSSXAxNRmLNAgrzReJFsOwkFN
         RjRqnVzMSMZn7mYD4VsuaafEyoW0YXORpM3f/+OzSLnMRTCnBTinIuJ5ST1Wbcl7Uve2
         sRyslSTraUafFkCndScyB0tqLDveQOIhVKI70BHkXFrKJxLsRBTyT8+S/pq3Q03a6WDo
         U/KQ==
X-Forwarded-Encrypted: i=1; AL+hErE1ME0V5MeBkSJq1tjfIpAfvrTfA9xbSTNueDJMdmGYO546OUi9UNNQ4zyBrTPN5yTyq8qVKyEAoZLF8z0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOVDM7+p3Fp8cFEfBadL2Og4kG/YzynMHMJBzT3JbAT8Kw/Lsx
	KiL+f/IPs3GA/G8pAfJhdKCHAaZAfXDTd6+VnrhyWqohtw06gO0pFGEzIzxQi9bWupbAryMxplk
	K0+eCiNYqlINN2wWyUKeSr2XpnGeY23TCUbiVuAjdIcuwErcCU57V8GWWczpzm/knaGE=
X-Gm-Gg: AZFdTZcQHdl56aTY0oll0eESSgzh0xE0LCaVGmSJ9u+f8hTQ0eIjkZdgkUTS2SQKQqz
	gSzVpQvPCZf4jJB6oBrNS/ARQQgKWhgAbTx2XnQPFtM7cQeRlBOKSnjt4+wSDfZm2v6yDy0JhUc
	gAjpK0CFof7eTdwCQJKUgMR9Ic8zdEeKshL1pTLFQ9GU6iHaZoYm7ccqWn6/fpgGGLqKac52IvV
	1LqaCInROrq6XqhhqXQgTye5Q9ZzSPWYg15fvqVgDIs/5nMOB3i7wQWa2CLnF1sM7REgw6LfSaF
	GaDfc6UXpzlTIJaHIsRz1arsRbbCvXc/mM+scwJlvuoPPHjSCMzgMHr4LbYdWdAOYBOEsNHQ/Mw
	NP4RHfka0yrIJKFdAgunAlBFVPUVAlL+H+aCHULGBJl02wNR8+dC1eheodG0ue3Ylz67awSiy5u
	KDKCQ=
X-Received: by 2002:a17:90b:1b10:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b8ea01cf3dmr7351589a91.47.1797336584525;
        Tue, 15 Dec 2026 04:09:44 -0800 (PST)
X-Received: by 2002:a17:90b:1b10:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b8ea01cf3dmr7351570a91.47.1797336584078;
        Tue, 15 Dec 2026 04:09:44 -0800 (PST)
Received: from hu-nihalkum-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm3716665a91.7.2026.12.15.04.09.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:09:43 -0800 (PST)
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:38:56 +0530
Subject: [PATCH 9/9] arm64: defconfig: Enable S5KJN5 camera sensor for
 Qualcomm boards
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
Message-Id: <20261215-hawi-maili-camss-dts-v1-9-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797336538; l=734;
 i=nihal.gupta@oss.qualcomm.com; s=20260608; h=from:subject:message-id;
 bh=ZPzxFAA0+Bnq/CstMHgNVonwKAxbh3ayohvO85t/dKw=;
 b=vpAogemSK6hDnRPwCauRYZLylTjGIfSj32Kp/zwcuuOTTuQ2k6DRXe7NVNGtDFj73geEW1HIc
 akM2NefhBZRBzGViEebCaahRObL3zkdafuK+9HEEjRTF2Rcbs05GRis
X-Developer-Key: i=nihal.gupta@oss.qualcomm.com; a=ed25519;
 pk=DIbyFMNwqU/iMvU/0pCQp2wmRVgtHFBT3PcSu+A+Ncw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX0cfB2iHGJ8pZ
 7lpzrk/nyu9Azue/zk92SKW53KxxTZQ+vAPGnPkI1JqY5PN+W9ioFM2eqj7afbQfTn291bTxLlR
 Imf7z64IwXuXmxmEw5LiriMgPqQh2Fk=
X-Proofpoint-GUID: GBqYudL-j9LtgmS9oqVnSmpfOHUzeI_6
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b212e09 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=xpjZ0Ymiy3z0-qgt9i4A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: GBqYudL-j9LtgmS9oqVnSmpfOHUzeI_6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OCBTYWx0ZWRfX/nUNf/ZtJ9Z0
 jTlAacj3HXBJgD9BCS3hq2icO3LF+HsfTNSEROLQ6y7tLzgaV8FvDLnyD6S7AWMhPa3Hh6zWr3V
 AYwNyhJFUgsLqMOiAdKUbog5G7pZ0+8z3M9+X8UHQRzZ0tPwP4JEtHobfez1d+4d58jLFRH0Ip2
 /p5aNoxkaH42XpfcEY1UTIGHseVUBRV6d9kxRraCaif0OxpmL+OjA72VbclIWfA074ZMZ7ttqV6
 redlitNtHQO1n8jG1sKvlgORik6cGoGvkduzZT8LhsMCgEiO6xZeC+S1WWsPW+dWPS/PK4UhU+0
 dK66JkrzhbYZ81mK5gm8zncYXJCQxT972wH1GYqtRJn4LHCD4mJSOlJ0JIiGe75nrrkcmw9TwWx
 Kw276eS1eSP4uvtRWVhjNXHaxHHnxOJ2570Au0lTQvycKv1l0JjPGTrp8FzKe5PEQSSBvP0afWS
 cqnIA2aaWlPRWFTqtWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150048

Enable the S5KJN5 driver which is used for the camera sensor on the
Qualcomm Kaanapali, Hawi and Maili MTP boards.

Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff10117e31d1b2a2043c0b10f9b0e3..168632e3b0f7fc8832c127e32382f969863fca23 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -976,6 +976,7 @@ CONFIG_VIDEO_IMX412=m
 CONFIG_VIDEO_OV5640=m
 CONFIG_VIDEO_OV5645=m
 CONFIG_VIDEO_S5KJN1=m
+CONFIG_VIDEO_S5KJN5=m
 CONFIG_VIDEO_DS90UB953=m
 CONFIG_VIDEO_DS90UB960=m
 CONFIG_AUXDISPLAY=y

-- 
2.34.1

