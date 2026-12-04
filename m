Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383902;
	b=ygSbG8oJVlILxqzFmZ6Vw5WRxD4t5WbqoEZKjkNCriJu6eS1PiCAM2DKtRxg6XrA/0dk
	 C3KOhutV9oJptWKfJV450/QltA5c2P5KVJ4n55Ke8KHyKPPGT8FXMENPPnKwmKUnqxHLp
	 Edl/r+iHhTDyeuoAf2V7swqdKxjlyBRf278j2xjs09VyzAs6YVahog0b90xJDUSMuPSd5
	 nTfn+B6u9ezJegyp2JYlhgg1SiaNmW06x2R1pXIfu+i7ZWvrDJ4zSvskAj2xU3hNVfktg
	 UqDEG7HNnOLGZ51E3rc/dxKHTg1Z8kdn6yXqKLm8EPF4cdAfwxiHtgQhk7kyRCZ1kmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
	b=QRSZfuPFCml/mKBXsAuqOrwEAsQ0cJsyL/1fSHm3vSiy+lq7VqUwGKvXVHTYDw/t+gD1
	 8KQ+pHQuBuGEHN0W1Rh5GQYafM3z/y5fkVo69tuSjMiSKQfsBGHTUoXpz+fi9oR/MzY3G
	 SkKhTF6kA+h7Ql0pCAm4ve7qLMt8rIgMI4VuEBmT2o7ZhZi8Sps6jAHd3NvpBPzByv4Mv
	 QFXduj/xYMBoWKgQBBVU0InUX7BJaBRWOrQe/nnBNzkBoPLzy4MCC8/Q9xtP3uUfCp9gq
	 NC8XN8UiYlcbGUmn1Fj2J6Vy97zV/Y2BeRwMgbug3N0fynqt8VVUBviK6XnlcQJHY8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xi7JZSlV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A00606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16A00606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nu0GKkrG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xi7JZSlV
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIcuJ241179
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=1jczA2gdxIl
	RxOZA64AsqdOa6OkN4wEosPPHptQyeyg=; b=Nu0GKkrGg1l7NzbI2RjRJ1HPhUn
	E875yHzOzkBuwyb9smTKUZ4P75yJkAxoH7kMpPWdgnQuIMyYeOsyaifzKE383bG2
	Jhq9E/4OdQRrewwbg4tBf+EXxr0595IVFMN9eZiVupBj/ZFMhFagldDAMctdDjTn
	s3xjBLjxf+J+0SsV/2w6PRwhY1jVnRyYD2D23b4rhT47ESphlm82Lt8LSo++zKts
	LszysNVCBwrCgHteD64gcb5FEwfiyN/erP/OoQXu221Kkz/hytG8Jy9/9GSg5aun
	onelrMx6qMj+/bUxdfKqwPnpasLDSdvpDDZre5wvmVfqEweLuahfJ33mI3g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w949y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:40 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so137152385a.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383899; x=1796988699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=Xi7JZSlVHsVp2cZvTlqKD11+J0hliePxYT9BHBWyHNLvKUvbAl0fs6MOIUN2R/AETW
         M2vHbhaToA+3dQt0RLnwxy5KADbzZxhCLfEnLaq2ODsoKBgKbSaSJmaKgX4YPgLZCt/A
         8VDm8zPZo7W4pmzk5/8sv7emit2sRCfgDsNZMmAeCh8oUIS3atKRwQEv6M5D4bMbKBq8
         P9H31QSQ2H/daP6MXHS5kI0ZgGnlvjxjOO1EBg0OLFhg6NKXB2DEPK5M2k6Q/c0B0rQC
         xo3/eWuPAaiXmgObdeW1dfS7o8WDehCy/fqJdQZeT5cvDAszVIRlpuWH4j2acI/s26eA
         Zjiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383899; x=1796988699;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1jczA2gdxIlRxOZA64AsqdOa6OkN4wEosPPHptQyeyg=;
        b=E68KHI/DJBkfqW9atxCoRy5DJkVgRRGQKB28odbbs3qs5hiTxoYsiC1qLzPA1Pe/Aa
         rgGylrg4TkllB4naMZmLdDUOy78ILyDeEYsTXZy9OAwA6yE0YTvxLhcTOef4HLOCZINS
         4TsdLK8KZpcQGUKjjq1d22jPpDuPKIuwEhqRziEtEvi8gVCIsdnhhTA2pAQqhNKTYBJX
         NoH+Hih1uYa6oGRadwduwWDJuqRdgmhnyeaT8dPVucK8m8MkkQA4f6XX/DjHI7zvnoQd
         kMusfsCohHiShtI+joqv3nsoEBDIq9TWzSxdYqL4gP/+w0VoTJ/jrDTVQTqErIi5q/2M
         T8Zw==
X-Forwarded-Encrypted: i=1; AL+hErHNwkl0IMCKsPZ78JrVD2AHtjaT7a2onWPPt2hdSWemN3bt6o2kJesuPZEHGEZksXUPgeomGyNmt/9JFiU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l3mAEszQ+j5RB7wCPNNB5HtG0NTPGC5wvrcH8hxnW6hmIFtG1
	xM70PYdgdmXiKHh8J+MCPEPeQma4a9aZ09ot4kkU3cnneaRdR3xUriFritiSIrqtwYWdKAyzFBw
	lG2KW2d7BI8FeX061UTg6Ba5c7KgqbAyhjQQAXbOBQQPvkV8v0L6oVIFr26ACcJROvOo=
X-Gm-Gg: AZFdTZfPdmJumNVQgNyAnBpvquPj6c94nlja5TJBoWdDz7gQfctFdzWKItk0O84J0TE
	LdrxqI+W44UK4flnsI7lzScp8an8s0ff9z7n/rnaGcbNTsJiNixwdhGxklPT3lUKWUD/c0xxBcI
	S2IacBpaExwVaOknABR+RueQMGH9UrGijhvOkuq0EKKXTFa3UvWBuTRQSj5G/SzoH97n9G28l24
	V8gGBAyQ9xFAq9CEhmaEXK65omj2lMp/CJXIX+6xXFVmbcvsN/0gUT/e9B1H/NQJJSqcgW6//n/
	1vn5D68pt53kfBcpmDxf382O2fYoVW/JDFTPKqCSj81fzZdst1Xdg1bOFkPbK9iHn5Ci0h9ceXi
	VXVX+XCScyDaaxArEs+0RIsIFJOcIcNGLf9/2Dq45RyTkC4LTVTfsb3OKejfOaFo0
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr224975585a.69.1796383899503;
        Fri, 04 Dec 2026 03:31:39 -0800 (PST)
X-Received: by 2002:a05:620a:454a:b0:949:710e:2cdb with SMTP id af79cd13be357-94a82e05a38mr224969385a.69.1796383898986;
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:38 -0800 (PST)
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
Subject: [PATCH v5 11/24] ASoC: qcom: q6apm-dai: add S32_LE format support
Date: Fri,  4 Dec 2026 11:30:47 +0000
Message-ID: <20261204113101.1141644-12-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8KZTtOzL56Pi
 eGeWMqUyd+1neuNF50Mgo5VmZ3l2RZRt8qbR0OeAW0Fvy0XXYZguOfrZ04MpcifsOBmM8iF8PRc
 leEIABF/am618svwkHxrshCuX8Ieho3hEiRalpsLn5Tko+/p9zIHEVEr9WbuJBZApX3Ahmh1fmj
 +Opaxaryhy95UZvqMvINVvXCCHYcHJ8ZM7WQFRNBZ0XIielMHW/lYQwmesq+LHf6rXgkeM3q7mC
 CJayoMfQnUIyAPdehsGBAb1DkNULqGoLtLAUC+pdydwj2NlsAngiNTzBbcJ4WHMmFdvR8F0KGm+
 HPcx/Ja9h10PIDX2HISIR8AFTh3w5QDV+NcIs0HYUjVGVEZeN7DoFvAnNGAf15oXzLnKBToq1La
 53MdbkjP0fUk58CemAjrqzxsr52vpbzSPe/JswspnlH3Kdd+2sEjsH0HxP59VAsyWAisHns7J3U
 HNET64SfQNyzjMbvkug==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a49c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=0GeEMZVGUYcv1euD6hYA:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX4g0vUd4s753L
 FD6ohPBFrLpHoGxUhNUvTAJPsO05Xvzkv2ibItwf6SDQzEWNgunEFTeoxWSQQszNv7jnUo97BGc
 eNJy7zHWPWoFikVfi1Ljo0dKCcZip7o=
X-Proofpoint-GUID: RESrJrHycjem2MYdY86i5xQ9Cpj10brU
X-Proofpoint-ORIG-GUID: RESrJrHycjem2MYdY86i5xQ9Cpj10brU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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

