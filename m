Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129305;
	b=JxB2r0TzcKumBzGBz9wHc/Kl/1OOgjPIN/VPg++OT4tP3bIKoKJJVKa49R7efsRy/VZP
	 lqA+tKFAM5dyuitSEnFSXZxDfSZLqRsqU1tf1r9MJMx1+XpPaISidxiLLNY3FbwKGKWlH
	 V3Xy9tcVB7TcT6qugkn3ML2jaFLLZ/lsq6VYgVOz8A7tcMGocZaoNQRLED74Qp80vnfBw
	 +KZnb7XsFMZBbFzDV0XpdveOVksAk/opLflxY+EgVvJzkarU5H6yAB0WCEdxSqgcwJgNT
	 GcyXiet9gL1DoM7fX46oUNR2jdHYPgn5gYPz0vghxqyO73bLbu26E6c3iHXpeU+Ktlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129305;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=YtfR7LHfAxWUI10U44ZUverNFdcdBM2QMjGlBI+Fbd2FBFBPkWjJX2YYM12B4TG9T9Du
	 Tu+vk4RGoSXfVKv0fwleDYW9r05L85t04tXM3daYhGUUPQ+Spo3unIC+IQEfDYXU5Q9sF
	 LgXDwVqHPw7S6pxQWQ8naNlWkcpgMtQ8+5l96Sn3J0ZOiPUZB0j6QimJzXu3nMlc0TcEg
	 nxnYz2AO9L1zyqJRO2PAn5k/cZiGkOGOs5vwXEVTp1jO57oz4wrTswsO78kXQwJwfW2j6
	 JAce9bo7QWdTKSO2+1W/U/V8vSx0kGA+bfWfyjsHDHDDuE0MFLh5yOaaycEq8dtwjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8645960A3825
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8645960A3825
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f48Gyphl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hzP07qmE
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQFbh3857103
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:48:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=f48GyphlVleb4YDhUgijwaWYIiG
	fHzEZAcFoqzaARIwoNyVW/vOKl1K74LYrdAeQQyPW4ajXoSx1F1I2B5PCV5rfdrJ
	7RWFxq50wD0yzmX4kxo8KhKRXz8vKbszmRvgn7CMC0DHU49Nt9LbjzJ7igWkEWth
	tniLdiIYKJYpz+pwkULR4233nmImH2rj0+D2eYDSwM1rZlPjSVq5DiMmNxPotjpC
	tYktYkZQnWT9Dq1xZZrwSvYrp3JCOtAhTEUJELLnxvP7rolMS93R9ZII9g9wdy1y
	aNY9mPwC0GBmrIauEmIenwIFTc+d/pqswnEedbrbX4e2iQlpOdurHvrx3uw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14jc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:48:23 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9496ff065bcso252136485a.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129303; x=1796734103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=hzP07qmEA4hSJ5cKBmHYdanvyBYzjU+7qlGO/Zn8QJtB2JZ/2idumaSfiS7NTUUqQ0
         k2GPCaNPCYHu7yHtl2D3RE8JBjetrJ493LYYuV6ysNsSLcfmjH7k9NcMbvQisPh6CDre
         mqU4/KnBoB42N8MgcNOV5rHJr8nJgI5o9SO7SODgSoDm4jnWA26U7TopxvTeZCfGBA9m
         IEMgAxv+nSpgfWgIsCmQVW/TzQ335qlXFXHsn7MjEpToND29QcP4Uvk/Nh9qkh+/JveM
         m/BWZr+HoWNUXhIDcdRpQGgqDsGCcTjoIzvFOPDNkKoKOAmV2DeM32/0qBkrvWY/PMeW
         jZLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129303; x=1796734103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=htGM1Q3+YLn9CHIJQsGLWJLWs+/qlb61DRebJSPQLYEPl004tGHgLJ2fgZD42habwv
         x4ajYSMKk5Mw1RdTkwlHvRBqkkE0BlEkCSDJQ4E0weAYPgiJgHJh7pwJQP/uwRz8CZjN
         /270v5NevvNo8SRSGuMMM1Gu+TSUQOXGR7riiv9DBnbkSWxTBsh1eN51+buj8duWkxow
         6pAUAHrj+EaSBGODfosk9koAELF56Q7ZhCLHcTJOWrrUt/F2BBrPPTm+qiJK3rEvyQyk
         FsZgB9b2hA1a2jtSDcmG4ZtVcabY/bGgdjWgi7WiRpkZJRt7ucBGvdQem8Y7djAD+uO0
         XmUA==
X-Forwarded-Encrypted: i=1; AL+hErFGeRj2yEyBkZSC78iRBqK/T9Iti5wDM9K+ByM8rLgcu57Ggb0d3LcPv7gxHR2PMYUutkPo4K1UI5d2600=@vger.kernel.org
X-Gm-Message-State: APuU4Z//XFqEmM8QrA7dI7FDLcmPi6f12cjnhh5Z8Pjr1g1M+GYEhL3+
	iYRnwz5wSVW60WavX/zPiX6gb11vbRRaaTSbCCbbBXdbaTziOL3K0X6IyUivRjzFOwF753bN1v/
	1MnARAWSCBfn0AZ6zl3QZJjCJp+Nqd/P+Ktr7usiPkuPKuLO/S26u99lNbt367uPlfXg=
X-Gm-Gg: AZFdTZemtwdxfhRN/I5gFQsRFB2dQXQmjK65fcSE4VT/YOLrx4DkQononPtVIWFS1/y
	dSApPI27t9micVO/JOBTAC8CPolDf2BvfQwETOdmPtbpOAFXRYetYKK+tnzt+rRCzULmwM5My5D
	vX1yWQQtQDrC+j34Qg4fBEkvhO2eSy6JqI16uxERqyCmRJ2paHlmp+qUYFcOLL1Gt4DYtjP7UHq
	GF1UO5yzVwQt6wgrQLB9ZmaBfxTgOsM1p808iZdd2ytDlFWTC1QVF9u94aacvhgxitgpRCuYDux
	RPWIVFFrWX9LXkS/9xcan3ZnjuMRJktE6sY8kTFeJYa4YduNvcEMS0RFBrtuTQG0qY95z2YkspH
	y5MnTs4J9DtHkElh5SZrmA4DKjKOE7y17caCPEopEpDAWv6AHlBjDqjsRYD2c+Gmk
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674978485a.60.1796129302743;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
X-Received: by 2002:a05:620a:1713:b0:948:e2fc:177a with SMTP id af79cd13be357-949baa0d7a2mr6674974285a.60.1796129302318;
        Tue, 01 Dec 2026 04:48:22 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:21 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Tue,  1 Dec 2026 12:47:40 +0000
Message-ID: <20261201124753.196748-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 7S4D3YxtlXTrCPHHjUP7uJgLbPjJQ10s
X-Proofpoint-GUID: 7S4D3YxtlXTrCPHHjUP7uJgLbPjJQ10s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX43ckkVUQQJ4w
 euTfXr0UYbznHRy2rXE//1STQncEYGOc1PTjYqQkJYEkErTqqqdGkA++4BhG/uZ5eR6gloEUv/a
 UPDOUNv7BodNOjGkTuQCcQy/7mhwDgZUyVQ+7Hf9TltgTs458kJNd1lv/dO9KEDFS5CtjEOnQaz
 B4SLZ61/n2ZT8zz0BCxC/GB7J+ZFQaEpBP2Lpt51KZadgI7Ve8PPpkHg6WtcOTxg+QpFBX9XUJx
 DjMs7JeQBUbv+uTKtWp6783Glrk2gTaVvKdzQztEnbqX7+7/gKNfAhwZ/UH/Enze2x8FtlVMHt7
 qtaKk1PpT5z5RtM+yXNsHFNQNy9HWpohaNgeLwEeLnK7kCLg7tNrZYCrNHfos91QfEx5tiq4eP1
 I6398fg1dy0sM5/XgBKGBBqhF9rjzG02VHIafx2tFFFhoyEHyaj1U0YuiX1GQTLXap6ly0npHnu
 DzRcRytf7HVlQp5mzPQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX2I1upyweOsTZ
 HKFOLgcC7mGC7N19Qs2dFE0FC/38zpXXx/ryFgTpDUvGSaN3oE7vJqHM8ZJg6K7PEZkYvafug7z
 kj10ac+LYqYQYWiHGX00RhcHZYf/me4=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec217 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7c612e..f7ac0b455b2d 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -205,7 +205,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -225,7 +226,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -784,6 +786,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
 	case SNDRV_PCM_FORMAT_S24_LE:
 		prtd->bits_per_sample = 24;
 		break;
+	case SNDRV_PCM_FORMAT_S32_LE:
+		prtd->bits_per_sample = 32;
+		break;
 	default:
 		return -EINVAL;
 	}
-- 
2.53.0

