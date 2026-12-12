Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070439;
	b=kqv+2Lk0yiPzZpCgwzd4JCP6tY437DRxJvR4FfzyynRPIxP+AaKEaCgIy/xQEYxj6DZv
	 uWpy/J7z0ttu8lxwcfcioGWKKGFcguS3i9Odssod133oTSOKkxYApOxwisunz5dAinXkS
	 kMIDUHpm2hxr2lU4cXXKKVDl8FC4sxI9H7RaPQVZ5UaLbThenpAlwOINt+zAg5Z7MnJAO
	 H6tTnpMHLf9pTY6ctXn4pBUpVXt50ZG5tmqQDQLegCvU1jh5yjcDkDbfzYOQ5BmyXj1P6
	 janWCjLdMJby5ZvfbehUyiZAyKY8piT0bhkzNy3DHhyIhUH9PbGPaMtDZr5fkS04FTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070439;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
	b=X59ZfX9KhBPh2UsnA4Iv0385F6MI/nXC2oZDPbIHge8iRWq10O+/GcXgzg8+UxlT2DKP
	 Y5D8BPVcezx5A6alj/5DkfWD97YmGnGS1uTPwk6xnkRjfZXdq3x96WeThFuB2XEN8n4GY
	 TNloRG+eCtxnJ634G8y8QJbJaxGAFXqz5pMDfVoaHVKIoVQbfRaDAC4we2pYHZKgPmufm
	 wyKUZ5cBa+gjC2WgQDzZ7GbLfQudmbz1ttkY10cXyzB3wHqdUEHpIWb4LE9OMOADlBAaB
	 hhWJkY6I+mT4mN76WiEjLN3peiRBPTAANVgB8p9l/mNFwDCVFpKxf/cetFIaCw/R+DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="e9Mw/o2+";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wr/ZWUKm";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C380B606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C380B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e9Mw/o2+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wr/ZWUKm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC59WDO738055
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=; b=e9Mw/o2+Tfro2JxC
	/aUKbzRJbKqrvMNGTilkK+70SqQe2wyQX8/9JUbLD26ukT3DLc7KjLYgWq0pOlql
	I6HQ5/F9UX1dxxhfbPmOexFbL7xHKWG4IiP9kKX479n/q9d6OliJ+5uTTt/jl98+
	Ad8XxrHSWq6hef3/LW0bIGZkNxd0rYTZs/rPpNvmtrj6APIaySt6olwdnufPOOO1
	n8rT4gbfCTiUC7+lJjkbYLWdrfeRHXBhM2xIqW42QfG/Zn6LkJDog+zB1dPLVh6/
	IZeuH1bSbwV7VxmL5hq7NNAz5h6EefjeJGU8qEWzH0G4LH2ZRFCVK0x9TiNXFoTj
	xl1hpw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqrgg5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:13:57 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b7f8421792so552239a91.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 02:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797070437; x=1797675237; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
        b=Wr/ZWUKmlJJYdf+0v4P1e+CM16gXUoNfSogLFu/So5UOwuXG2TVaF+nOFUhw5lDvmC
         WsxN9kK1MV2joiQz5ducQCKKr4PGaT/np8fdmBDW/Lvt8NUAxkPNzi5ePXQHT9VNJ8yV
         RDMQvnI4wHYQniS3boygCKUx//mYJ/+nuI8+L1Z63dY5V2Wn5q4gBzCvcpqbxCv0oejU
         f+nRvQYrKH4RRByNNwQyMZe6BIcaWSOJyI/gc0gyVmumtUw5i+wU18LVLcpm1flqOpHb
         sDux3fsN4EXXD4UGqpJn5Z9XlhfZvhi+2Q2N7nsLbL1tlIGZLehrADWN18nwG2K/UtHy
         nWBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070437; x=1797675237;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f7MYyp2qfTJBPf5gycbDFrTZJrrGFH5DX2o12CIKHM4=;
        b=Rvm7Nk1vKDZcUEPP76t7vQUS6LlO/YxZv1w/ot2KCHqxBNS7D1GhCNTz2iUhTSW1rF
         JQSZrZ8nVHHkmLVrlhdp8yHn1VPLl7WNSNBWs+T44BeICreNd9QOEJfzxZSEkR3V4hud
         MTiPnzQCee4iz95NvQ0B8eG0lsaqLn104prNMWM3h3P5dJE5w9bUvjRFOT3PsxiUOHj+
         kesOFEnhMOtzyQ1OBUyIMecUDdNmtXXrLq4tyYRkQ7JhPnAD7df5lIlh37aknFX4UF3I
         EZ0wYRxNDxtZo/aj9DK+YM7asLfxJ/zeu551cQWVE6r8o0hDvoKK7OR2ZsomqgYqDFpH
         AXdA==
X-Forwarded-Encrypted: i=1; AL+hErHumPMcxv3ukrZ8cJvbVmJlBhb5y8bTevpHz7FlzgoGhY6SyMscqT3VzCrz6KjP8iawOpUEcwBaMTkobQo=@vger.kernel.org
X-Gm-Message-State: AB4q+uElueYjn+b59YKZSPpkaPsr3CgdCIEYtXCIbFUImrCIH0kT9t7o
	S+HrH4CsTC0ilImgL8mDCap30fYu5ePhXM055DKeGLm0OBatCoofTdsM1ZESmOh1+IjEhO8HSzY
	6miaLGdtZCzvtHgwqkIW+IWt4pZKy8ScoshsQKSsF/iVUXkrhQokHz9XkPx0+/ezigA4=
X-Gm-Gg: AZFdTZdmul5zZFYv1lSyUOf1xUgWA9z95XcIlvqmiVlHDmuare6fxTKR+CYIhfaxmbM
	rzXey+kGbwsMuua3BfZjcGRL8/e0/KBq/TIcs3IAh3P9F4fQdgk6HmK377OxGUDiPNxrxpDGN2O
	1Tu7GSI+ki05TP8F0E+/lsru+xQAS7/YYibJpIdR3e75NeOFd9LRtxbRK0HhMVcWqozi6wIYpTz
	2wgbmI03STbUPextmy+Yvobz9VzWEzXLJfrwr4Do3phaw4/g0kej79GX6flq9032xRWa4GVj/IX
	a+ocE+xyuSU4bKcra+4dWreASNi12ITG/IgQymwT5v9C1rbPq47sxfmriJIQo1XhDHLzfoXfYg/
	G8q9GGaftBik39YpIidru8uo1rWVMYcEU+dhwVcEuOTd8//6TD7Wsp3FGerakvqZXgqnIKbk5sb
	8UQVBObnZCqwmHOJLcWwTL
X-Received: by 2002:a17:90b:4d0d:b0:3b7:e56c:f3fe with SMTP id 98e67ed59e1d1-3b8ea05ed05mr269069a91.67.1797070437125;
        Sat, 12 Dec 2026 02:13:57 -0800 (PST)
X-Received: by 2002:a17:90b:4d0d:b0:3b7:e56c:f3fe with SMTP id 98e67ed59e1d1-3b8ea05ed05mr269055a91.67.1797070436677;
        Sat, 12 Dec 2026 02:13:56 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm6415564a91.2.2026.12.12.02.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:13:56 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 15:43:22 +0530
Subject: [PATCH v5 5/5] arm64: defconfig: Enable Qualcomm QAIF driver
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
Message-Id: <20261212-shikra_audio_dts-v5-5-169069ec1cd7@oss.qualcomm.com>
References: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
In-Reply-To: <20261212-shikra_audio_dts-v5-0-169069ec1cd7@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797070411; l=732;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=eQTD/pgX990viq2gPl/xVnUZArWCMYYI2vE4WLHyhAI=;
 b=62b90I3EkjKlQPhU8UR6VNK6IIWKwj/xtv3OMq62vsSm/zb0Nm7VRAKP+esa4Gci4+DUVe3al
 Epd7Y0wXHGPDnyR8G4cMkfLninIVfNpkzXGI7EDk/pILAfR9MprWO93
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-GUID: rPHXQgty5qDrYZ8176yHELfJaUa4nxsQ
X-Proofpoint-ORIG-GUID: rPHXQgty5qDrYZ8176yHELfJaUa4nxsQ
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1d1e65 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=i4l17eOepy-WKVuA_Y0A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfXwxSpW4moN4zo
 fzfMc+5316GrEFywwEp8ldp/O1PV8AHBwVxxZqYVvdYcEhP/DQcFLlxmtSFubGUFhmHODAmBZss
 Xu8jJeyVvQweA4Ltr9kDfQ6OCclpAVU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA0MCBTYWx0ZWRfX6fq2DW3V6aUE
 pVP7Y3RQZ3tz9/bDKOVoaBR7E9F8JBaO1gVP0qUJJBY9L0HPef8i9fCZUWQ+eTDrGoxoRdwxgfQ
 2TLKX1RFmkvXBxjNODd5Xn7G20OvJXVdmppkahxgm8Mp3F4yPHMZgDZyoTcwzeEtMFiV5FxJKDx
 1I0+KQk0kjhiqOB1Pc0SxOvI8Vch9ovFCFeMVYzYU7GJa9NV/PQHYD0C1T3J8Mx9jmA5MJrtKaG
 sTW1VspENxWzTFm4vugpDCUuqZLigIjgB2llCoXPpwaBNw/BMumDj3nRzD57sgNXWLjbwwxyLpx
 SSRTfMd/XULY9Y7r2ejccfHSXNMACn9n4FLJwhMsGV3vlNV0VpQTcI716l7F4O6hLSm1nmIlHR7
 VLff841zUxn2D7MVtJXT3SOBFbbxE7A4gcbgqVsFr7fd8LvHZFDQ4ym3jX4vtoXkzfe4h8JDBm5
 0mCoUODv0KNHR+ZW4Ag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120040

Qualcomm Shikra CQM EVK boards use the QAIF driver for Audio
usecase. Enable driver as modules in arm64_defconfig.

Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 2b815cdf0b63..c0669a2dc13e 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -1127,6 +1127,7 @@ CONFIG_SND_SOC_PCM1681=m
 CONFIG_SND_MESON_AXG_SOUND_CARD=m
 CONFIG_SND_MESON_GX_SOUND_CARD=m
 CONFIG_SND_SOC_QCOM=m
+CONFIG_SND_SOC_QCOM_QAIF=m
 CONFIG_SND_SOC_APQ8016_SBC=m
 CONFIG_SND_SOC_QDSP6_USB=m
 CONFIG_SND_SOC_MSM8996=m

-- 
2.34.1

