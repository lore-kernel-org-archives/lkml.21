Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383915;
	b=BGkWCQ/Hm180hBa64u+GsO4cJx1YswlfyCEl1Dq1jAD2YVw36gcnZU7TmYgFy0bWiPPX
	 /71uHTlhF1lvaD+UR2FD7/AtzYFCCS4xxPs0V0tqUCIkgwNlUYCFQWGxJVrJ+dRp/4on6
	 RdZmROny3J1MUXJyWXeLt70cj6vtablXS5WdmXLi5231NkHrolml6N5rb79yFwKtd7Oni
	 hWxs0KVTRXZp9k8GyZgCLz0EOT6u8s9vc656nN5UmVZ0pE4TKm58PZVcT0fTopROSqZCC
	 N/Zty5Tr9EmROJ7EqtUuqJy44R13KWcfb1SQV3YluLwPNgl5vb1jeJ0xGvtv50csM1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383915;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5Gf011Aith6DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=;
	b=FTilDqTzsRRqpEWrFAIZZhxDzMRbtCubxTKuBLCyS6outawyV9/jbilVspjodJTYnBCl
	 SeFMk71p9asdQhWA/hpFR4vwc9CqwAZ0aZyLmXsxpd/kpSRtdrVCYVPhqPnne8cZsigTk
	 XwfntBFb4rV//xoxZAv3rk2D/tSDOvgu2vtuiqVMcdz9p4Ei2fhzYSRj9NYu9M94wwJqt
	 xwUSkc6sQQV1bwxZD9C5z/S8ssrgAywclDBxlh/rdadfHcql+GQ+x98hp15frSmXQjELy
	 E8ugl7vuFD+JO8cLBDkNj7jyUV0foA6i8kFA//1L9KEsqJ6rtGcY7WDdb/Lz4BLwWJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XcyOcroJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAmLvyVH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6159D606C5AB
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6159D606C5AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XcyOcroJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAmLvyVH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BINk32223446
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=5Gf011Aith6
	DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=; b=XcyOcroJVpPli6QtrO0HX782v21
	HWP1KF1c30A1F9AH1n6I8rF6pr8Mt6O4bDMg47YNL5lFXG2swxuvWWIRdlcAkYGp
	bCgmNy43LSk+Tv5A++gyXOGQNh6W2SCnB4mrd3EiUygIVI4WlK7AE17XDZHH1bjt
	GXVsYTuPKA0rJ3xIjiTjJkFm8wREyG6VdkWvoalTZpFa7U9xUj+0/zEs8xJl3qgt
	GfpD42kx/6k7NcYM36yTJYhkqmCJND4Xn/x6Ay71LSWaIJGE0nb/IYgUIMF2RJSr
	8dsnL/DPQsp0FDjpcH/KXFv+OeKi7eYTQsN9PG2V5bSNB1gCILUBxRwFDmg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rh347-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:54 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-98a9c848bf0so136895241.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383913; x=1796988713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Gf011Aith6DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=;
        b=NAmLvyVH7Pn3tL55W0l8LNt/KlwUDbF8ROLk2RjzF7VYeeSMHHGUzDX+7cRVGn3AfB
         J1zKqprEPWS93jrOQ59CniyEah2tFeF/SmGQHydI51LEjU/zIg6tl7p7XzaPoiSl+l89
         Gx7r2blQFPNCO+7HienWuk6nw6FGhoVp6Z0sDy9Bl4zaog4csmQKcyeGPFXGxV+82f1p
         ZA6Kn4+Xx8QNU4noSoboEflbdLoqK8/Re7JHiNeNbg+jbI81GmUfSDhm1r9C8A0NmjhM
         Bdy6xvQy5xEUTrCtUo5P37UeUnOqvwHg2nVci2jywN9V53sCmo9YZEJcwzgUCYCrrhcu
         VuVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383913; x=1796988713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Gf011Aith6DX+B1XglLqwWHfLVKijNPZXguC9oOkUg=;
        b=ZPqYuj8V/EPRs8LILSFCdmj7i7jsTgklnwLBF5d7iDbiYNlZ8eO33LAuSfGUMjTBXH
         /L4zKvM9Nb8MLq6kAfn3ffjwKIFd4LqSzCkDRM01NZFf03dgVMe80U2ciYBkWqVWgsRr
         Ftgf0ykoiQF7xujIrYrey47W5YYQhdOhOXmUV9Xl1R4tcbXbuN0gCwe10WInZ4d+jNUu
         Fw86w4jo6Z3vu4u/oPbOUPcVD2Ds9gHkx+KoHYuyV0DttQvX3dzRRZZti8qyHIo0152B
         hHmwJhWAn6cGKS2cH0I4k6yPPURbbZOgNg0oHA0+rT3qOWx/PlKbSSLuSIXkN2N1sziE
         3W2g==
X-Forwarded-Encrypted: i=1; AL+hErFeF2glyv84ZS8e7bws4jpacpeX6qBHNt2OC6Eo8QNUduQJ8ow0UzH8kCa2scTx1UUPnozZ6zJQldi8RZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RL2CWMbA15FAJ/VcY7+eqbDQwwvqaxSWG53ms7N5YuzeOaw5n
	Y3YXtdULbKDx/o564jJX3C/DV4qOpQ/2RKdAOMfr6WUgU4nMWAQHeQTE8suJ9VcOKrSWJILz0jG
	/mwhiBGMOeLAIQ3WZG3PcgP9rW03Nj3OyEP4ry/JS33qCUrW+sPIy6HrlRtKS86UnlAI=
X-Gm-Gg: AZFdTZfASUwzCt/J/xVUtcBSKSDinv1YuKIkgNrp2RtrEcnpkpi7s91y69kDgfE2jMv
	zZlsq9jS605tU1Kcuuv9Bh976TimCph6qY2qVjG4Z9wtZO/Uy9Rh6O1cDVPo5OpQ/FNazbPSfuT
	o+IfThwKBf14FHcd+dKFUrf23meWDHsOML+4GQZDqDN4WePWeN7PYp3sHBXyJ6OsVt4aTvgilF8
	o1pcRnvoOmYXy6yEDTxNAg+44FVN1e2DkuhvucLc/oWqmzCmE23hdnitCqG39GVQloDXTGPs3qK
	Jnin0vsyNYa9Ta3OzPyjiAmZOZYIAOt9/v6ueCfi51uLONgChVHFzu6usoyIlncKWSLgRN6YCKO
	u+Q3RbG0VdhWfHzL8zUllKeybmVIJW4RTKwMG+HjYMtV6bIPHwLerWNpbHisgrW48
X-Received: by 2002:a05:6102:5811:b0:7d2:8e49:f90e with SMTP id ada2fe7eead31-7daec85e844mr1116457137.27.1796383913054;
        Fri, 04 Dec 2026 03:31:53 -0800 (PST)
X-Received: by 2002:a05:6102:5811:b0:7d2:8e49:f90e with SMTP id ada2fe7eead31-7daec85e844mr1116408137.27.1796383912448;
        Fri, 04 Dec 2026 03:31:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:51 -0800 (PST)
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
        linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 20/24] ASoC: qcom: x1e80100: carry WSA VI feedback on the WSA Playback BE link
Date: Fri,  4 Dec 2026 11:30:56 +0000
Message-ID: <20261204113101.1141644-21-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: yPFFeBCYBM0lWgBPcvoXbBog5isLL1cy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXxdi1coTrBaRA
 4NRx/6QyZX/CSGvi61HZMGfl0TYEoUDxKmI4ageG4LkA73k6U03yiobkyLSMkCHrnZ9mrseRB2A
 iwLYWmm7CtrGGBsbCRLCVNpWFiMBbFY=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12a4aa cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=XkUP1P5AsvUOVAuvPJUA:9 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: yPFFeBCYBM0lWgBPcvoXbBog5isLL1cy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX0FC6TdV3V9e2
 nrMENvbNOFjC497Iiw+pMZvv/Q2K4ATSMgNl8ESjGCqEYFKJorJMuhFlyOahn00YBrqoJij2SrF
 VCRnCELKS8r8S0LX4Cvigx5nbdqnBKdypa/1GImNyfl5gSTHO7lvKRphO9+OO0i0xlidjJQiYR3
 dxntdeRQ5mLzOdQU3D+TyNegaAEkY1n00+u0Vu8BraxNf6Qd0GyYdXADf4hOlg6ji+jHIV3Ojk9
 owXuDulpILThdtI0N8SF5os6ngNQoKSTPzL0IST0ZwMgEziaeitbSIZVVRu+84/jFu+vf3r1wv2
 1d5eFhb6QMiwBH3XMgleERbKk1vAv5yyjrVw5NLDEd4ebJrGHlVvFNUKfDt5O8TdHSDpoWEFlYr
 ch5PEkWNCeZgvHT/RxIdJ4E0B2CAwVkzniHbJ4fJW+Ge+vKXzJVQn1R5Q/zlKfqzwB1+aN1UhxB
 /iUDmHB1BlXCkVXDNwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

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
index 4fe86ec062c4..745975574658 100644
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
+		 * The WSA playback link also carries the VI codec DAIs when
+		 * the DT wires them in. Only advertise multi_direction_codecs
+		 * then, so stock setups without VI feedback do not pay the
+		 * extra TX startup/prepare path.
+		 */
+		if (link->id == WSA_CODEC_DMA_RX_0 &&
+		    x1e80100_link_has_vi_codec(link)) {
+			link->multi_direction_codecs = 1;
+			link->multi_direction_params_fixup =
+				x1e80100_wsa_vi_params_fixup;
+		}
 	}
 }
 
-- 
2.53.0

