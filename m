Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408258;
	b=tETPZA4GqZ8eIgbHkaHOQRAxiNjqgZBxJZH+4TexBJPiXbQG9bIwFnWwiR/CsRd+jhHK
	 5TbVMPfu477J0igHnjDaiRtW4sExjed07hByqfsFNDwpqOmEBoSpXiejHaXJg+A2VafOO
	 0GYCVB3U3eXVPz78WMG2jkWRhFLlKPjjiUaFn96fdEL1RMp9z5IEUmD7npd9KKItloiG4
	 vLrtq0GMG7uJzxAoY6rPsp7MoMBavrRIitJEIdlEggi3c6k8AOX34hfSOboCwIDI65FIJ
	 q/TjfQ9K56/oZlAFyCKaBFD/hRy+IM5EgQkQdabhY30VxrRwLyAJidb07GYLex8Bmpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kK98elWqHh3MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=;
	b=gNItoMCW3ifbtJha1EyIeg/05+H+KDQtEo3nO94pyJpfdAOe95jdNV4T21bTxYWSlhOx
	 ZPBCc4L+KeqEj70vE4pL4XV5UqI+1YmLYKl91Q8UFKp0GZCqgduVssEjAla6CbBV/t/YI
	 dFwkw0Y+fRwJo72P2PB/owZXmxDebeikf1qMQ3Aey0bpU3jMYAZvOhGMk7ndya1mxafiN
	 sXjwJMN+Fl1Fv8zsLYyE+SyCMplM0XETsTNiGcY87dL9GX9Fr22AtvHoOsq4ExrC7+gQI
	 IehdFRgP8PXrX0kwJdRV6InSbR1i+yqqAWac40DQX/yfOML3ki3sY+OsREwSvOh3M/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or4k00Xm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d+de1uSp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF1C760A6F5B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF1C760A6F5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Or4k00Xm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d+de1uSp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7af372147263
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kK98elWqHh3
	MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=; b=Or4k00XmNE7eAIBTKi8cFOMWQo9
	o+jKhef+SBHP4NRupuzOawPFJDowEdv/QgaEEcZNyDZxThOMH7gCiBSKcbhyoVx1
	Wfbi04Nwq9NMVcz7Jjp2kZBs6mb8KwH8IfawwXxKy1tt3aQ7Ikmsqy/GhrP7dqi6
	d+STyWzlvsydAO8yxRAHMvjsbTuV04U5GhPQ05QsuiRo9zJtnJRll/gnH8bMOORQ
	/g+YB6KAybZRVGVGQSP1pkVOGfsTGiwe8eJDLsheRdtxTd5u1y3GJ7gR/qD5ydzo
	2tMSig1HNeEgjUgUfIlD3CilJ/PZS2vsG2fgtXbddN72NVUZ1xAVXXNYcwA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sp5b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:16 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f017abc82eso501857e0c.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408256; x=1798013056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kK98elWqHh3MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=;
        b=d+de1uSpszWgI2EHk75muYheL8dkylTuqbUldq94cBq4WfZ6wB+nnG3PMhBCwjoxJ8
         9IRMs/2+MGe9zD5+0x8LW8cXdlD0ccCj7qNbNYmZmMwyWOa86+UzuTZrnt03vFT5p1tu
         o/TZE58ubGoEs8b5ZHjHyJ8+MlBTD32Nhu9TOSuLz3p4NQ9Emq4fTcQI/8QGNIplfRjP
         zqtpNEz+xvSp7go48rGH7IUbfB2kUdSpQHDsjQTthZBUXqFjrwnIWG143y7evCOTXeUu
         1PCbKen/oCLyKOwaWBaTBjtKyyd5MHrWoVyyzuHWc8hZ/acMaW/GvglatMBLGA9SUo5W
         juqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408256; x=1798013056;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kK98elWqHh3MiK689DXfrecs/oeOKrhwvn+cl+/wcRQ=;
        b=Y/G3HpVPy1+PkqzikSlzHpP70NwqxgGH5VGAGa2xWNT7e9my9xYix4Y9N03hp1aO4F
         cRHk9EAXtP8nAtiTDkBFoOKxPUdGnHFXlo+WOLaplVEhKflpMA5Nbtos/0yTOsLNw+8i
         kY4/UT0C8AAwTxIVqB3AI4aE5p/jDafp6SX6K+3iuNsUnHzo4ag1jPT4+4i5tBtin2VK
         fBQEDyAKT2UiHy3NS4FMHH4//c8VKLJ2NJ1qyRqr22M8jRbIQ/9j3gxgjOK/qlZgpOiP
         ZdKmrd2SRlXRLp8THSBSOSyNt+sXaEFJav5+hQvKwrPjrorCBmNIWw9ZQ14Idn/d8htC
         FYUg==
X-Forwarded-Encrypted: i=1; AL+hErFocVQQYT1jTrucqTsdDvCcZxZ4wZGtjL2OyXI9gF1rs5dfhlETP3wRMvg3sqdW2ZS2Ga/I0ghEUcrSiEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8iPXXc/agLrazF51aVlJdsCDVEf2Zb4rkkinKwR3fwu5Grhgu
	p4IZA+nxQ8OvbqiqtG2UrZ8JN6g08SEW9T0UXiaA7V2LbS1rHjagGTDd6sxDss6ktnGAxk7ft5v
	UugqsCrhz7UgZSvcpzm8dY7x67c0SuaALKgGiVyyyT6c+/j2uED3HgWF9Iq92+UfYXdM=
X-Gm-Gg: AZFdTZchG2FdLDLUfBIWjyO6uAznu/3irxI41s+Foki+9JvPqraD+ccLcgHily59+uN
	yEPfzDMfkEf6mycKy/sYD0SdziXkWmbDSVdufvwYcLSoKAwMN5Ui3g0PmL3MU0Rwz/UanWwRL73
	rLOS6qsN6lUzNjUR38hMTa5pJJ6gX2mnnKR0D6n7J2mN5qGDWjhEbNTARbZlJRllIdWAcD1nqLZ
	tMgwiTyZJDgxEPrd7/+oaMtccxet0fAHI0j90DuJg2tNv6Cipx1a1n/Aj0cZ2L6wq+sZdbhPCG+
	h4WNVtQmHs2AGQNrXDhMOVkD6SgO34/darMkELjYzfV1VDYtxTTlQqi4HDOAxAvP+bkZiDAtlGk
	lp0Tges/X5L9aqErxTEkhnyzzBR2L1tPNjA1+2qnU2nNroGt+ktaI4dHKn08JYWU890Avs8l+uT
	I=
X-Received: by 2002:a05:6102:510b:b0:7c3:472d:be6b with SMTP id ada2fe7eead31-7dbd04da1dbmr846970137.33.1797408255889;
        Wed, 16 Dec 2026 00:04:15 -0800 (PST)
X-Received: by 2002:a05:6102:510b:b0:7c3:472d:be6b with SMTP id ada2fe7eead31-7dbd04da1dbmr846942137.33.1797408255356;
        Wed, 16 Dec 2026 00:04:15 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:14 -0800 (PST)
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
        Shuah Khan <skhan@linuxfoundation.org>, William <william@mantly.vip>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, alsa-devel@alsa-project.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 21/25] ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE link
Date: Wed, 16 Dec 2026 08:03:19 +0000
Message-ID: <20261216080323.19893-22-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261216080323.19893-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX3gFCWGAMGVZI
 F2V63TvYvhcVYW0L69Pfv7BJ5eMh/puLF3pSWdzpxq+ZA10mXma/NKl0oQ53kZ1irokTIHc3JSq
 hSkFqvKt7a8QJFu2PpacTxHiqDilLdwdabLeal7SwHLW65cxs0YbpSoCzm01koEIkCCdtUmPF/W
 bvQKD6mtEdy9XQ8RIgipYz1ix0ftZPmcUpat2MZp2Gi3SPmLGB1ivV0qoZ/kwUJE6E2AbUBgocL
 hSYo05joPokQEUVp/se4T/+wQ/NUyGop2Cu21Ul0KhJd4ajx2+I2gtlo0XhyCHbXHi6gdyP2Jwe
 h2xlrdSg0RGeIWvWgUKrR83Aog1cye2+fQSA5TueqMCVkBcOOOoXK6mKUFiHerCWwgDEOC1KMPZ
 I15awx8TQYrYjvBzPZw6cTl+eyYuKoJ+o1GYX2r87EZRhSDv6ZmS4JuSZa9NOaxsE2WGXfdkrBl
 Fc6MEl8Gqf9ovRfuA7Q==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b224600 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6Xcs3tyyQJ24
 zZOepHmaQuJascXDg0TVqzDfaA1+OTAaHpdHK1PxpWUXO3cZoCljwNT4YWyOY1I53gHniuICwXk
 TgVVp6Xm5Ea/UZHR8jmtmWsc6JkJI5Y=
X-Proofpoint-ORIG-GUID: QInXGbAE3ogujiyCEls6oVKWwWjNoj1C
X-Proofpoint-GUID: QInXGbAE3ogujiyCEls6oVKWwWjNoj1C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Speaker protection needs the WSA V/I sense capture running whenever the
speakers play.

Set multi_direction_codecs on the WSA Playback link so it can carry the
VI codec DAIs, with a params fixup for their 8 kHz, 32-bit format. The
core's capture stream events for such links power the VI widgets.
Nothing changes until the DT adds the VI DAIs to the link.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/x1e80100.c | 50 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 4fe86ec062c4..582136b39fef 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -7,6 +7,7 @@
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
 #include <sound/pcm.h>
+#include <sound/pcm_params.h>
 #include <sound/jack.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
@@ -223,6 +224,28 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 	data->jack_setup = false;
 }
 
+/* VI codec DAIs on the WSA playback link run at 8 kHz, 2 ch, S32_LE */
+static int x1e80100_wsa_vi_params_fixup(struct snd_soc_pcm_runtime *rtd,
+					struct snd_pcm_hw_params *params,
+					int stream)
+{
+	struct snd_interval *rate =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_RATE);
+	struct snd_interval *channels =
+		hw_param_interval(params, SNDRV_PCM_HW_PARAM_CHANNELS);
+	struct snd_mask *fmt =
+		hw_param_mask(params, SNDRV_PCM_HW_PARAM_FORMAT);
+
+	if (stream != SNDRV_PCM_STREAM_CAPTURE)
+		return 0;
+
+	rate->min = rate->max = 8000;
+	channels->min = channels->max = 2;
+	snd_mask_none(fmt);
+	snd_mask_set_format(fmt, SNDRV_PCM_FORMAT_S32_LE);
+	return 0;
+}
+
 static int x1e80100_be_hw_params_fixup(struct snd_soc_pcm_runtime *rtd,
 				     struct snd_pcm_hw_params *params)
 {
@@ -374,6 +397,20 @@ static int x1e80100_late_probe(struct snd_soc_card *card)
 	return 0;
 }
 
+/* True if any codec DAI on this link has a capture stream (i.e. VI feedback). */
+static bool x1e80100_link_has_vi_codec(struct snd_soc_dai_link *link)
+{
+	int i;
+
+	for (i = 0; i < link->num_codecs; i++) {
+		const char *name = link->codecs[i].dai_name;
+
+		if (name && !strcmp(name, "VI"))
+			return true;
+	}
+	return false;
+}
+
 static void x1e80100_add_be_ops(struct snd_soc_card *card)
 {
 	struct snd_soc_dai_link *link;
@@ -386,6 +423,19 @@ static void x1e80100_add_be_ops(struct snd_soc_card *card)
 			link->be_hw_params_fixup = x1e80100_be_hw_params_fixup;
 			link->ops = &x1e80100_be_ops;
 		}
+
+		/*
+		 * WSA and WSA2 playback links also carry the VI codec DAIs
+		 * when DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if ((link->id == WSA_CODEC_DMA_RX_0 || link->id == WSA_CODEC_DMA_RX_1) &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

