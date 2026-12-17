Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525226;
	b=Gp0FvAKRlGNdFn5WHr0pbTpLvdyY3GoTqP965xu8tLV+IBVrZUVorW3Y54W5ZxqBPFBb
	 sGkjtStgsNVxO1UcJQtsMoydocbmJzPtarmnHD/IGQNrFhBAP8cPnctMCIMDweNHagcxZ
	 NtNsFco9UIeN36Vf2/TtXYReir7YNsSt+ns1b8tL6OW3R340SNU874SE3Q42K9kFlBHnk
	 tMLuzh4NN7kNu45QhFMaXq6KIe+n1VeLRXlM5QodsYbgjPp9R8JtMvApynt8vLtBsWIE+
	 NDzWxRsfwATJATOckMStwEn357CnTdqSiLVc5qqnyYEDDWVVojfN1tB4jqcidtMqlYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
	b=I/syqMuDsH+HtXe9+6G4Nt897JkTEBgtZdYkHS1WEcTN2s0xJFHiRcIXuvKmvv2QllTi
	 1wnE0JOHtfjihzMjeVZnY8JMRqYQ1wwFW5TB8Ua89bu5aLx/miASqQEW1Rfwj5ZNUZy5p
	 AAVBrRv/RUH3iTGiw4qEO6TbYsDOnIimj9lgE95vnIY+Fpt47RFc4R+jNokoMGu5PjBpY
	 JEccFqWoak74azX26NpFVd3/Ky6ZiBRWQqi0gx8ZcGDH1F1aEsT5vWS7TwqGf3Z1MowWN
	 osZoMe1TscTocUfQCi0vLnWQOOzIiZSRikF1TG+lKzb/3Jb9TaO14q48b71OaxnEjeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOIdKui9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zg7ck8T8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15070606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15070606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VOIdKui9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zg7ck8T8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcdNL1891577
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=; b=VOIdKui9vDmZ1kbJ
	xhOaedu8Fa6b8cTF1I6j86AkMCqno7hUO9xGro6szfo8k1vfSLgxVxUouzpALe84
	mNeqU8xsZjEaFFh7HD8s+3ZaPmuhMP/N98MxBO9SgweMQA2/YKLr+1bVei7UYhMx
	2aL9925BTo3bFqhPehusYKkvQtcscEez8bn55pvScbHV4+fcFr2pVUlR0Tkh85FB
	7QddhU8zQjqlOZw0LSC0NCJjjzib9QF/e6h0NGGsJ5jcW3CdWTF7KFXZsQ/PMGH6
	gywnuCwy3P+oY/6YwuqNQVkClGvTotKR3F/vgaNm3Qr4Y298u8DI/sPUag4gWFMs
	O/kEkg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvehq5h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:33:45 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso858197a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797525225; x=1798130025; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
        b=Zg7ck8T8peWDyEFxCm+kM5gczFDgV0SiNFICTUTueblzFcJEUptRFGECZNxoH8SKpu
         j5xFWI+HotouUuhBgEEV2r6EqvgY1zzYO6ez9xWHDDjAXGsl8iy4ODtHt+NNDl3L8wia
         Af5fmRD3xByTPFRDQYeU6xzSLXtZs0tbRrzkDT4fy5kXeoKR7If31WnaE1bnPqBis1mN
         Nw6k9dbezHukueJVP+V0qMP/wRZ4eJ7a5xyfhyl1ZS6FGk9q77Ck9UVDynS2F0GiDJIm
         oAAVS195nmlIyWtVzrMpNhsg9CT/3cB5p4+ug3NxkWvISGk1T5LjZ6FAVx+oOhHEhgfq
         rsIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525225; x=1798130025;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pSFhBVzvoU5+5LzW2WHSC8aljjUJ0Q5uAspCoZZkP6o=;
        b=2DDCXfR/LvvuYi7pba66wT9TqyyK6Xn1nxYZM/ULa4BC9N4ac/cHm6OG2HEua57xZ+
         YPzAn2pwccvhub20R2ked/IBYv9iVWRa04RFTf1feLOKqkzQM2PtOrolVOwwXLjRvoA3
         dQmRT8DlFkFoyghzLCOF7Ab5yvkUGOXUqgnlP/ge0vj91J2PDih8pvoz4r8i+r0ZGCU5
         xq3rRoqbtnmcL4aGzjJIK8JDXk4SICmM61ssrf8t382uca6IDXVomhC1rD0WKn3Y7Mj2
         1646a/6Q3aVTfmkAEb7PTDMpFOiG3XI7jn0IVfic3eToADXYT1sfMc6FfO8zg1bh+Bn5
         YsfA==
X-Forwarded-Encrypted: i=1; AL+hErGtAhFlAHS351QOJV6pQNqM+BLfH8rLhHJmlDtdBAHQ6P72f+vGbWv6HAxVUMHh0cO1NixBM9traw+mH3A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqR4Xvve04EbY1ViYi7db21aQP1nHi0vRhxyY5N+8z3pIvUHwy
	R5UBk5wI1y0nW/DXntE6KZRk9KTNdxTpXlsOfLG0s7iZVPXTe5vYJ79QjQewtD7RVybP4sUOp2z
	ayNBOD/QFdU4CwuujeUfanY1axQhdK9fni8rFTGCq14rnpo/quVo4jfasxLDcDzIhU2I=
X-Gm-Gg: AZFdTZfgnbH6LRPDndqQD8oIk7MISEYzobzijKYuS2+0ylEZQmLwK9i7wzgt/17qt3/
	KxlaIi8Lq8+Zhn1tA5X+dLs866abER8w1tY/OZC5eVDsqzZEfI7dzMclgejSwqbnHhtde0DdrkO
	DhYdQn7f3ASIzltI0hVDELFB3hdpNd8uGruK3/JgYSqZOSpFdEyqetfDm6OM2EZAjKvj9LS7W4x
	JMhvls6/P5b/mFOLKK6T30ptXP6UkL0ww8ExD0062cLng8+bbJEE2DJXNMXomMuLghP28Gbq70C
	l/UGPSfiQSs4ltw6VH1StB8r6oPi0J3mVtjX6+leJYMypFf86TBQw3Uh1S1tglzBP+lWM4FCGhI
	HBFpRoAonGm79ripNeGM/VVk92uadGT3CIsLRrcrWjPPx8s50L+RW9X2SXe5a9z6HO0OWUQxkQn
	8E7iQGfiEMbX/cw/lOGPjt
X-Received: by 2002:a17:90b:3d8a:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9701a4dc7mr1814529a91.46.1797525224896;
        Thu, 17 Dec 2026 08:33:44 -0800 (PST)
X-Received: by 2002:a17:90b:3d8a:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b9701a4dc7mr1814510a91.46.1797525224375;
        Thu, 17 Dec 2026 08:33:44 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2f7dsm8976692b3a.29.2026.12.17.08.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:33:43 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 22:02:56 +0530
Subject: [PATCH v6 5/5] arm64: defconfig: Enable Qualcomm QAIF driver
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
Message-Id: <20261217-shikra_audio_dts-v6-5-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
In-Reply-To: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797525201; l=731;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=HHDEheIKK1ZOUsOvI3R7ftYH9jNDwC/afl0yLI5vmsw=;
 b=D6jn1PNaqYSdFGJw/baNL5qZiwTTiTX0frL/LaDZ/0etGCypA3b3IeCgtLbDwzzzDzuQOkeQE
 /ynXY7uETcVDyHadZoUtirg2GoxCol7zbbz6n7wkWVMSt0+1TIEjZ8m
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX/4FnTEXLT6yW
 9oPLrSWPmqnLgbfSZKFXcuqclDp7X3xKyVbHs9/7ZJUTbEqpu1CRcW5nbuqiQZuIVbfRESR8bmx
 FxOqLUNcOc6TfE2ZA/cvH0zjqhwftWY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX8YSX8HieiiyB
 iQGG8bXCd+g5v/BnLTg0GsPZFCZXbsg+CuTeBAr1pi2CC8rvlJO2bi1FvpaE4cv5EUNj/i5bZ5y
 x+tDR1LyAvetDeW9iHdsSO9vHSyfN8TswJn41T+zK+lCVxNsbxUAg62z2hHSDUNvb0aBSnEXueZ
 g9peuf7G5QIW8PZYgHYPbIM+RAR6HIC0FkLAH3/gHbKHqRnswUkRf1zOJymjgd2AMzkbAyy3iDh
 bcIUK3M6NsjBRE9PX7KZt4pms8FCTicxNMlKIjMKFQWF74qLQ5+Igg3uzPzfOZXSok4X6lmoheP
 WLWgn5lTlbG6qN9R46c+FI/ot3AXXTo4IAgehzX8yf6XJrbKO9ofaP/GYANflWofWH1swavedJe
 kT4Xb15pTtJAjjIjlgHxUtz2YNMVBYUrmT17HTGGGU+kjq7Q+NX0pC/rriu19GsrDV70JPoB5r6
 itXdGqsCRyMfNcG2PmA==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b240ee9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Y3po26Zntl-QirP-WZ4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: QdC4PgXm9pzhm7hNlGjRbisIiZUEI-vb
X-Proofpoint-ORIG-GUID: QdC4PgXm9pzhm7hNlGjRbisIiZUEI-vb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065

Qualcomm Shikra CQM EVK boards use the QAIF driver for Audio
usecase. Enable driver as modules in arm64_defconfig.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..f440d42815e3 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1131,6 +1131,7 @@ CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
 CONFIG_SND_SOC_APQ8016_SBC=m
+CONFIG_SND_SOC_QCOM_QAIF=m
 CONFIG_SND_SOC_QDSP6_USB=m
 CONFIG_SND_SOC_MSM8996=m
 CONFIG_SND_SOC_SDM845=m

-- 
2.34.1

