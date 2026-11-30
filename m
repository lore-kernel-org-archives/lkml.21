Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073812;
	b=5Fz2AK3NYD9o4HDz475jwEu1el7Dz707wEMAeu+/16e6tkYMTCHHtzauACLj1kFvbYsM
	 Mq9YpJj0BAwv6W5wd0VjiJIr+P9Vpc3+uqiq7F/WKs00i2PsOi3n3GLKPzP5hwdBhqk1r
	 NlZweL15YmIJrAAuzjbg2uVw+mXeebnWLXEmI+DK0MzEsRXmPJ/lVrEFMspKQi7CTFK0K
	 tZHiYHkOu24Cf3MF1fJ1pVJuhtfOJL7lyJzn1PgQNxt8MXDAjjv2FhHglFvVed554Cuo5
	 tRNTXh0mXXnlbZTXIg+P0f0HuPtbP0ubd9LxeAozgfAYXZ8BwRfsC9Sin5rS2O5XFag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073812;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
	b=JjWu1rW1f7+CiLFNmyEX6uxV3y59Fqbxf3TF9Ii5xsguJX+om3ewUJpr4URwgWii/wuz
	 uiS5Z5wcWxarg3BRvspsOGwes19RQoBquNwAjC46J4clb8+3ay8bttg/MnAboDcK48bMX
	 k/yci5rp/QHKs9UbZV6G/G62vBWZPg3PZ2uqg9U/CYNZ5B0KZEhtyWOJ1IG6OGiCHYcya
	 I4cj0E82CbaEyzKfxSBa2k6kje2RO3AVFniimWf3LZwC3GDWGzb5KqlMBL2ELbJcn9HCV
	 hT+U6XRTZwnSpISzhsQEI9FX16JwlQF8tRJh9LLw06b1nEaF9aKfBMKljRUtek07bxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2elUVpF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C9DC606A69D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C9DC606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zc9Cl4hd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2elUVpF
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQdFL2033886
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HpadF0RTs5C
	CcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=; b=Zc9Cl4hdOtHpK0WijcAHd/J1j1f
	cQbe1tZqIM/YoFvwjLSHFG4YhdT66KcgubXX0Qlhf1GhcAmeJHrMwltt9x1+xg/t
	kY68/i7cgKn8t5VIxeiYxJ6GjAG7GOTcEo45Hcl+XSEL78mBkzaql+wCA13pKePx
	PwelHXBx8HBwBRIvQzGahIl1h1rFl66yEav4Vf1MdJAwAXTlykmO2IdoPouy8IOR
	OnsiBe4moAZZf/PhRXoDH10FceTnx1Q4xVJ2kOJcZdyTGU4YIv51MlXlNTSE0LnG
	cFNhduH9xGl3sMZpCD1OGsVcre0IBhXh/B2Hg4nrgg7hRqvDDK2OaREac/A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hk1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so2091138885a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:23:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073810; x=1796678610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=g2elUVpF4ipdjgOZ4NZkMLHOLAZyty+6YkeJI6rz6PmEE5tGZp9SojQ9iomCNNaXbn
         XseqKzsUY2WQ6e27Vvcn4f7ZsL3CRp+spqDJX9PUQ8glg6TZ9eLHEw8f6Rh7HaD2c/9i
         GgEyBwXonNCMxv7C9SempfjI4c/rzjK+A6PMieW1E4kqQiTFR6J2sCrqMPEY+whAjT4M
         TIDBHlEI+bB7TovGRkfJHCD/n6SU/G8tb4RPE5mGzyNCQfu7dVCidQjUwg2P2KfAm1Ct
         J5BEtEz0w8HGU4TakMGgeEyvwVfXoBbCBlTA0jnkD+OxEJXst9DWOjRaTQeBhrvtf4rb
         y7pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073810; x=1796678610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HpadF0RTs5CCcRjHQOYvKgJVkHImzvEQqFZH4qJMXFk=;
        b=EUU7eXG8Xnp88LHSg2PLOgMOi/TUjOMBBBVVvk/NWDva603FoVsFPj8wYdZtuhUKPp
         WzqbpySjbwTQxftN/hEUOR7DSB+JKpysC1vFHg2IbxiNMlqO1IH4pVoxQyvuVmrb4mbC
         xa/3KSIyaBw6UbH5o9jRsrC2RKjeAIgK2G3ihNa+YVjjfx9I8aocR+eXvbhb6YFUsp5v
         6bef/75IavLKcDhooa6g7+zyI36EsLrHPaeYz9zWXuNvhtwZCeyzs4qmO5ItNkCF5h1C
         Y3qazPiLzidJUJC7CYzuylKMsD/u5IPnUKyVV+4cHtfaRsZVnb8tihu4WV7Dphwf1n/z
         b+5g==
X-Forwarded-Encrypted: i=1; AL+hErF82boklcJE1ATIDEfb/TCXcgXXUw4Ihm1d0BoUUvUsnbKD7oLfi4FFfXmOVcFAm4B5QY6CziLvJ/FFdiA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Xq4H9yfIBbJB3RuokS4l2o1I9nr/+wLPJSAkprhxWKRIn4nlv
	ziDv3Vh9bWgDjBeRNOwu2eycWkZOyCM3epGtHU//lPNIcTDx8CqOQTgDvDPxfXkauGOfvwYblw7
	mEJOq7lN7udVRl4+R3jIryJdqZLFxnn25Uw7175Ef/FGCWoLTEJbrse0xAiJj5+NghPE=
X-Gm-Gg: AZFdTZeUHcmeEaGsXHnoea3i2GZazTgblZyFaSpuRKOIpPQJTys2yOngOppznheOXiv
	fN7rm1O0Mifgl6VYfw6xeZeaEXS2PxanZtxMYVs75/1h/pCGo7RvQzfLTzBC4/pq9z7+n2OwFpX
	KcQYlKLmHuAyBFZ03Xe4CLMsehDLFSFa9LAs4OmObQG+/Fn47LRj7ZQmaGSDqfgXRVCX3ss6rJ+
	BXwOi4Q361gHlWLpbelXHTVc7YyqAG6B1Gw6NUbLXveCb2eAtEtlKZ7lZ6gB/kBD4Qj2eoheKiR
	RfEFyx5rTzhXE3hd6ZHlE8H4+52Dk0u/P5XzeSS+7rtVaQgnOndFOp/+VIt00N3rZ/U3n/rKR+F
	Y9DB8HxRtQrTOkDjKGyh99/azEC/z0Gftju91FtFn4WSQWuBTNzCOM793mXaf1KWp
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id af79cd13be357-949bab4d986mr6351105985a.73.1796073810224;
        Mon, 30 Nov 2026 13:23:30 -0800 (PST)
X-Received: by 2002:a05:620a:44c5:b0:949:a9b4:bd11 with SMTP id af79cd13be357-949bab4d986mr6351097685a.73.1796073809313;
        Mon, 30 Nov 2026 13:23:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:28 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Mon, 30 Nov 2026 21:22:45 +0000
Message-ID: <20261130212258.7376-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de953 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: lVvVxmMUU26zHbxPKxmg78vlYEigX6LV
X-Proofpoint-GUID: lVvVxmMUU26zHbxPKxmg78vlYEigX6LV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX4qKcWHaUN0cI
 F02NSOAtsbHKLEAlU+yXmicuVpqmukb2cMQAvEEL1OwKAq6EKB8GD6JzPrtG4V39buAN6x6t9vx
 ZB2sUUYQD4FTeOvPABTTXhmAnMwnbx0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8A+tmu2zsnEX
 +P31F4J1zs8FSCKiz9XBn3eczMDlwDRYufFJWSd6zKYOVu0mwzZvJJMBOHZHpCr2PCayL29DdWY
 qh7ZsY3WI4AMsKGPH9VsD3uM3zFP25fDbtVXiBFQalvf4eKkb/3w5nJqiMHZWX9dE7mTn0xzez9
 6/+4HuUL6USQxn7MwFCoJpVsj1/ELV9yflan/jbXzCMKWY9a7g4EPSMu6aDAMb5Rxl2D5GRHt5Z
 0OSv/GkDw82AK/99bvnWZ3zzFSUeUKSdILZ5ubIfMJD5bZ7TP2xZzIYJQMTkn4g5QEgsT4HMwXT
 KK1MntW/vkap1lGhkrUS7QPSziBweugzvOYkYWuEoICVDPbQpAV3S9P/sENurA6Nn7CAVY4hXCB
 GrrGfGo8jRqIyirRfgPHqXwYogN37/8knjgTm/Gbrt5u0oCgBEKtEacociT77wVc3nbT2OsKvJJ
 Z7wxT9vqmS4qipz5iag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The speaker protection VI capture carries one 32-bit V/I word per
speaker. Add S32_LE to the q6apm-dai formats so it is not converted.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 362f30679020..09d10b005e64 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -204,7 +204,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_capture = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_48000,
 	.rate_min =             8000,
 	.rate_max =             48000,
@@ -224,7 +225,8 @@ static const struct snd_pcm_hardware q6apm_dai_hardware_playback = {
 				 SNDRV_PCM_INFO_PAUSE | SNDRV_PCM_INFO_RESUME |
 				 SNDRV_PCM_INFO_NO_REWINDS | SNDRV_PCM_INFO_SYNC_APPLPTR |
 				 SNDRV_PCM_INFO_BATCH),
-	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE),
+	.formats =              (SNDRV_PCM_FMTBIT_S16_LE | SNDRV_PCM_FMTBIT_S24_LE |
+				 SNDRV_PCM_FMTBIT_S32_LE),
 	.rates =                SNDRV_PCM_RATE_8000_192000,
 	.rate_min =             8000,
 	.rate_max =             192000,
@@ -780,6 +782,9 @@ static int q6apm_dai_hw_params(struct snd_soc_component *component,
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

