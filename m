Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785011;
	b=1jtjTLeaAWwjAfqYmZx2h1w56kJ3O97DsLww2vUi/AV8tGxwQvpYBEkISmEt9+EM9weU
	 f2lye8NgvalIbIQqm3l4iWyS4+z+P0i9Nc2h5r2GtyISJefujHkVDnHCg5RmC4gX6S+Et
	 sY1itQYRaWcCFHC/vvlMtwW54tHBGQGZeeXjOtuF3xi+8timyi10Y17TfyS+4RTMTuWQZ
	 ERZhvD6pDp5EhS8kMEO05nBLmptRKddySI3dvSxb5PbHkHSWGKmppoPmOOEBMdBmRO9oB
	 01KCBEC2Y7HPVzor+EqviYRCvmWdQRQ+w1xhDrCamDCuZNDB1cuETEZu9mnNXkOIOOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785011;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QJ90IMcYtyl7LxhXtg4ongdhdzSsaAHWt0vhQAND6UM=;
	b=r7CQRwSAeLPoAB8sCIpx/iTfVSGfHIANfMEN0lzD9dHwkc+CJkRb6Jgp/hcmdhRKx/sr
	 16t7AWqIN2D8nix4cbUX8jdGTtaIMMcwMH5w5jtuCESMoANZ4BXFLUNMySX8NIFy+Ok9w
	 aNWAi6bcdpDblZVECmgfGi6LtywJ9Wfam422Rdob/LhSORxbvsw7sAOlnqkOfm5ppfZ7M
	 GNvWrHnxhpXh6Wd3CtL+hpSr4GrR3mJ9vBAB5YGjHkKjNODz/NKNOHPqK2L840/xJRDGo
	 HLjpeIznhr6i04QmNuqvpwHRlNy1s4BL7SBk6spda6h2imq0psSIQ+X/pH4zX0d7scg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKpz+QIY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yg2lSJDT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84321606A320
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 02:56:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84321606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YKpz+QIY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yg2lSJDT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KjmRr025203
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 02:56:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=QJ90IMcYtyl7LxhXtg4ongdhdzSsaAHWt0v
	hQAND6UM=; b=YKpz+QIYQNUJssL8u9OAib85XJjKdZtUTL+KEWwd2mTuIIXUhKB
	2BWIbWRDp6IgH1w8OVF9H6hMT4GyqChB83cp+vhbMxu7IPzn7rHa5pC/tlE899zC
	PAaRFMl4xSalv2tdLr+c7GiimEZjNHI/pFLyIbbD5xL4ibf+b7UuOsfS48owzjOy
	iNma3EV+hVMu+NG7JbtpPk8x/maGMLUPJOjvpqvE3JE+iD0FZG9iurcw6/bWxHsN
	J399nqEYG6IJh8WklWOFQ3sNMXk35VZdpApNQAyLTUjHyDoXfUh9tULriGw6g2He
	nLHDCsmKYBMcq58l+fqKZ3pNRsRxckE1SsA==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerer9bvs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:56:49 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d6036854so1146518c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 18:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796785009; x=1797389809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QJ90IMcYtyl7LxhXtg4ongdhdzSsaAHWt0vhQAND6UM=;
        b=Yg2lSJDTvpZTG3/G+/gBUQuFdv+lf1aDsUZTKqHu0F8jNDiEU7XnetGCnpDY7ZAhXO
         majU5CbdUn4+89GWuqFqQJ77Yse4Miw+rR6sXOozucLvddcpsiTEyhQCtYMR1TbykQ9N
         LfVnuUFxmqmm4H87+hbM2MUqo27Std7qXBUoPOSwtPJwDuG/D2ua9/SIUDC+7ljMOj1A
         2PmxWFHSRL82o4/rDuMgCSDenhVNSqdXXHLcjn8yKXXqccUwlw2gWxjK2buL7jTzbOJR
         Hcz+N7W490fm/9RJQQr0c2VfpGMJYtNuq9Ku2sYx9/Zh9o0dr/bNx3/aQANeb0xcafwI
         ViHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785009; x=1797389809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QJ90IMcYtyl7LxhXtg4ongdhdzSsaAHWt0vhQAND6UM=;
        b=P4ICEQnt0M9r1P+3VhifEamYwvEkmnvkJZN9V6Woc2mk8RylsWJCApy2lXyz/PXLuZ
         5cI9b3voZsHZ5LoaK5KRcMCaQVbXNBGfh2eiCHLDmroOpxyLqIe5MgahNiS2CLHOt0V1
         B9XNng8fhcQqrQ2cw75zY9O9RD2+UN2INsQuZPSpXTavUPpPxCtTniHTjCxDVi7fxwB4
         XjY23wTDfa27wgoZWaUz21BxiIYfvG2P+6Vn8z7yGSYxjaLeMdU6d6q96tQZwfgsZrzx
         ArycmzUR7gn0jyjwOju3H3IoxbquiAHb4I8lJWrSHX6Ewfub3Nef/kJxxXvZ93IVdws+
         sivQ==
X-Forwarded-Encrypted: i=1; AL+hErGdRD43/e6ybMrnohpCuHYFUoR0LX0FSrHo/nd9nFT0wqCG7Hwk0nKqR1apAG1luLZ/MbEu+foCpZr2BkQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GDS341t1HlbnnAcFmFFBL0RYaU2IvDeqikiQQcl5bK4M9nhVK
	QFRDYQY7p7dKa9usVMZlcfeocTzQV5Dkqlp6EmQksYHomPRL4t/vs0e7PNzepbA9P6P9U8RwNDh
	tuJqmNDZAUEuSPObr4U0/aC6YJIublQRip/Vl5Q0Aui6NfvHzUqT8BV9DhFnAu3KJ2yE=
X-Gm-Gg: AZFdTZeTyX6IvX1uhG/sTYhXuvrntv6k+2fpEvEnvWEu4yVeuyLCvVuRKMIyvqLEUH3
	UjHr3Vr6uHtdtDkJK6D/aEsylDc+fKk+Q7vFPYWsWHuhr8X4JZ3hPGQPTquT0AZkzE1sF2D7I6F
	pxasMNEtAXxfOmynvetmnkr4thjaNiRLAmMYwYy0obK4mukb7EinXWvTNZBHyAJc9cfx0k8ayqY
	bxmk0MTl52mk9JMoYt2Meavpo+v/Aw8FXgdflsCrhbI9AuzsI7CaKmwuQO/diH3NfEXJwzlVDkn
	UZz95YbRw3HefVoZdb1isYPoim0Dc28VY57FJutsZ+aTE/bTzbudUraIavc/CTfSaTYUVX3QjbO
	5NTXuw56oErhG++9bVF0v0WzHmXPYZRMRYE3t10okw/zuEL7FGmHAxSxQS98PMipz7RdhVR4ZrZ
	maRUf3VQVbbYwR0N4xZP/dGoS9yTccVI0n
X-Received: by 2002:a05:701a:c9cd:10b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5fe809d5emr948573c88.10.1796785008862;
        Tue, 08 Dec 2026 18:56:48 -0800 (PST)
X-Received: by 2002:a05:701a:c9cd:10b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5fe809d5emr948555c88.10.1796785008345;
        Tue, 08 Dec 2026 18:56:48 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe66a2d8sm3383311c88.7.2026.12.08.18.56.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:56:48 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] arm64: defconfig: Enable PCM1681 and ADAU1977-I2C drivers
Date: Wed,  9 Dec 2026 10:56:42 +0800
Message-ID: <20261209025642.233148-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfX3/7Dpv3imzti
 mUQSdPbWkm/bNpdVsAaca0h7p5JKdFF7uOu5F/zZ6+xEXNZmn8lQyilt8/7Fn/LMLn3VfBn9eSc
 0S0REKBGn/5/7ShN0D9q3ELYSueWrFvM6GMHQjX/T45BqCMIHxQWhbse7Y33btIirltTGK6p4RG
 iNYbH8jEda5hLjssVa/iyPRw2JedLDvOpLSwq65q2UAirm3rWlCGGhBFH2if/qArH/xkQsxq+Up
 +jZo/jgEZlVb0viUf84lj74Q9FkIN6IhbAknlg3qOUozLZax/pi96Yc6COgbCTjLOaCGhoI9KjP
 rcao9Rl+2sBgZ04+wNtJye5ldWaT/Cv67Zb3DhmmBeyQPRr/YFAVwqD/xUI/1NZJ99HFnyetvPk
 kQEa5yvipbEpO3qtLtC9ixaCExBcw2uc3FWW15bF738c0pnjoDWo1Jg+Rqx+SdLoLpkSwTw1YUm
 03xf7RmUr4LmQjwE/wA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwOCBTYWx0ZWRfX0fXLdipja1Ao
 KB6u68AmVzuvj/YC6xellAIHrhIIl6jKoNAwcOe5I6blT7mkSxpfizaEBOHBurI4ogFuQ6df458
 kMdVskpyab447h+SenE+Eb1ZO7I12+s=
X-Proofpoint-ORIG-GUID: owtyQCSREkOrkcOsPDqnlN0dxc7xgEAC
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b18c371 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Y4Inp1xfyx_JXr0qu3kA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: owtyQCSREkOrkcOsPDqnlN0dxc7xgEAC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090008

From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

Qualcomm Nord RIDE and RRD boards use the PCM1681 audio codec for
playback and the ADAU1977 codec for Capture. Enable both drivers
as modules in arm64_defconfig.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 815d609dcab7..2b815cdf0b63 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1102,6 +1102,7 @@ CONFIG_SND_USB_AUDIO=m
 CONFIG_SND_USB_AUDIO_QMI=m
 CONFIG_SND_SOC=m
 CONFIG_SND_SOC_USB=m
+CONFIG_SND_SOC_ADAU1977_I2C=m
 CONFIG_SND_SOC_APPLE_MCA=m
 CONFIG_SND_BCM2835_SOC_I2S=m
 CONFIG_SND_SOC_FSL_ASRC=m
@@ -1122,6 +1123,7 @@ CONFIG_SND_SOC_MT8195=m
 CONFIG_SND_SOC_MT8195_MT6359=m
 CONFIG_SND_SOC_MT8365=m
 CONFIG_SND_SOC_MT8365_MT6357=m
+CONFIG_SND_SOC_PCM1681=m
 CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
-- 
2.43.0

