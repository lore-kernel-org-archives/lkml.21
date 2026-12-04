Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383889;
	b=LHr1+6+wF7s8gpGfvQs+HDfwZ91DHrdFxhznO8FmkL4Bnj2jaXhwYFnPRc9DN+LzR0vH
	 or9h8419FKZ80BdBnK063wk/rTBeSlYf5jfjqlOp3n6gX4pE6477qZwQtPfl9wVURG2rJ
	 ERyFfw7m51X3uIfoJmRzPJu52swTNeLfDnlebDH/HdTghWyjQa58rpcJbNsRs3H73o3EN
	 Z3LUyaHlZqfaBVzWdnCuyt3v16PLmeo1PpLw6rrDGSiuijwQcrxfztlPYLLLMgToD3cmv
	 p0apWTJZV/aFAsnpxsekpcg4fL5CH5bRXW/dvPLMIWDKv0villoMe4xjUmUcrdNhX8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=BXgYBSpZHos33E+895ljEReH8QuQsy7ZN0fPhRifXhuuL9Cbz5yhcCDALD9ZoENarVqL
	 4UIFOdnD2JrAimiMwoqgNx7jLeSh8At6dvm8R6MVhCtqhW228/QH4+8LGyuCRDqDdn9RR
	 JK0bjRzOkmz+Wnm8xVRP0vbjTbgoPa3mth4WfUZe172ZPjaiEKxlz5VTmZXQlV1mnajRi
	 9BcuQCOEoWGThcgZ44R09QxeM/S+sVHS6LYVv+Xs4rzuPI1fUhRTSrAr9ylATBC964An9
	 9qFo4Rp3c54oWeH3QxJPQ7LYoYnnsX7l/SojTXN0v5R+lpKGoTjKAA3BnzMd5SfxPdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO1gL3yl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE5BF606A68E
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE5BF606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WmKtAPCV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kO1gL3yl
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIr7q2325408
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=WmKtAPCV6psb4u9Ekm0AdSVgz2+
	I0uwODxmiF/7NAnFqgdlZVMfuA053IEqJyxgxljRXkjoSMK+acZmooomUscl5uo9
	desWVVvT2dtKzy3fW6ez+6vBRrEZbUtF0DQsYeypVou0SdXCLunoHIXsH/H5E0e3
	kNxJnYcSoiE/eLNTfIwxfU/2mzI+CymsJz6w4LJSVFvNHK9LmXFHy6plputIIuEp
	5jpz6SBclQmaXjTB2pQVDte5ClBcOMBEZj/fcQAZ8HX6Xqk2LXcVGIdrB3ETbM6F
	buBwWdHAD6SoImeV84tqasozA9TvalTOXqI+qTNreY6NXpmjGodfRhbQ7tg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq8nh430-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844cb60so151826985a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383887; x=1796988687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=kO1gL3yltybdvZbFACGnPt6pCN57j+jpKFxneM7GRxZOIA+WqKPErie/atV+t9G5Yo
         a131mLcuszyiv3ObgaOJIKMVfbSnJ0atvCypJ9cWMUtBBda35xR53/nifgx/XRWm9eE9
         L7H5T5DTGX9DRck3Gxjww9aq6E8jrzZX4C9udOXpmprjl9+93AMop+k1s095mSQS7r3o
         ZZp+q3dKkBJyaMH9f8MkWuj/xw9QC5KzcAm9QkL5RmLHue1nrhMYGBy5Y9G0Bxih6w+N
         m2DGFCKOx2sRtRnqGdWIMKTnv39HP3iNy3LcLGs63AyxuzqX7hWAeqAgCsSteieW52DS
         vmng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383887; x=1796988687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=UGFB4h+4YW184uSNPXf0xNCf07dcMFDTZrfayq4EzH/KfkQZpS8Cex15ig2TgSMjCp
         q3VQu8h3nrhqOoYAHOwq0WpNa5uX6iHmuZXH4Z6wjX5h4sasztuc2TZgIRh/zUqF0/NO
         TwN8TCTerSz7oQOD4OtI3LbMqIUgyYMjDGtVY/q7Hx81l/lhiA1pNJTm/GUayQyrH2VW
         Z1k379CopJz2YnGIr+OGM9F+ipdbu6st/KFgXjU5RgewdB0Y1lPB5VXed9TROWSXCIvd
         9FB0EUssSVNaXjktk/Xg1miOmjyflji0cUDDqsVbw0k6gtswAXi0BEL0HQSE+WbxGHXW
         ffkQ==
X-Forwarded-Encrypted: i=1; AL+hErHtrU8LAt8EjFw6uJiz4AzUtAkXf5huKWWK7qZ/sLKwZszZY/zNR+dinitwnREUd8N2Ap55QBRVdPmc42k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9awJcCzoqg2qOdQlJLGsgkxtsTg7EDUgiyqswq4pHtq8adFICV
	8ifS5UuMlApS2Oxu7Hl+Mj2Y3pdrGyhmwL0m7pgoGyCD1QaWOf8UFecM8nqHYJQAEntWVSWy4pH
	pyR1MKNJyR6IlVU5LCB2BO4akbKePsKtvnJB/scKK7ivlc8k3x7mgu8/Pkmf9Fa9m58w=
X-Gm-Gg: AZFdTZeK51TtaICd9A1IqP6HYXdvhU7NlIpVyI2eV8rP8HIhj7VCr/2vWa3zLgQSlYr
	CV+bLFdWNK9T7Dv1BmE1I3detu913GI72zUOVPQYwfUlkZXCrFJgU4dCEszLs1P+mP1S3Tnl/xS
	YrQJYNc4xokRLU0sCpv23uBnWJiKwo/zN7L6UkA/5Hj7WqP4upPLxzoS88qA3Jh8KKiDc4N5XZk
	FhmSo0eg7Gx8zb6VYAwXYw0sG+kWxpulNknkj9Vs6ywKEg06u7QfqJ+OeBbJfpy26XXEl6MwtEW
	05EomX48d6OQBXWGFgZ3FImDnXeeBglWlqxoZ+PKyYnT8tAakIx+7RvPs/7VIVrkmWswxv+sJ0X
	yrjSwFtPFGI7crGU0Cs6MGA3qxHJBs3trEhVnk4YF7gH8frCpLQSOT/TuvRvnaCjm
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id af79cd13be357-94a722d2df8mr827718685a.19.1796383887243;
        Fri, 04 Dec 2026 03:31:27 -0800 (PST)
X-Received: by 2002:a05:620a:6191:b0:949:70c5:c0ce with SMTP id af79cd13be357-94a722d2df8mr827713185a.19.1796383886681;
        Fri, 04 Dec 2026 03:31:26 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:25 -0800 (PST)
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
Subject: [PATCH v5 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Fri,  4 Dec 2026 11:30:39 +0000
Message-ID: <20261204113101.1141644-4-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: xE9F9NBVszjCfXEhFfKEkhueHLU7uzfP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6AOqcTFda4DX
 pPAAVz2Cx548wtVSiZ1RaHFI5Z7i46e3HHxlGDr2fCGvxFsKSABLIzZewn/woB0f4dQ7ZXh4zac
 SHD64pFP/iPesR6s8ycinRQrZtmHywI=
X-Authority-Analysis: v=2.4 cv=dqdOmFg4 c=1 sm=1 tr=0 ts=6b12a490 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXyzhXNyMOXmhm
 QCX3r0BlLaMYYUEzIJxV0Vm1h8UxcYalyIiuflp4cH++tvoLtWWIJJQfRNrGl4rRt9kRMzP+p4+
 K7XbONzYGrHTgQWy5s+jcVcku70sdBpdYcBD35JKjq/58d2YsIy5vpatlYklnq4KFiS7UeDx6eG
 rd0X40uujQGzBsS6O7YI8MxFRnFfqWMh+YbIWKUnRHAIuJSx0NTAd56ijh2nRw4l51GVqovA+k0
 XWCQdwZXmvR2vqhg2Qjy9PDwA9WT4hNDyuw5/Qt7ws0X5qjPVyYTpIBf4HSMAU3FJ074ifH0Yn2
 IosigBci9G1xV3E4Eg9auHkA32BiEE3oa2EPtImWpI5/Xvp/mQrvooXkBUvVNjflHEJuVK0cfzi
 72t8/cGjcve73kIKcNt3n9pLA7PGgmJBq8SacqYKNNJMcDSUpJqK1h1M363qhZEBngg9ip5laY2
 dnoj/QzWj13MmXLQ02A==
X-Proofpoint-GUID: xE9F9NBVszjCfXEhFfKEkhueHLU7uzfP
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 spamscore=0 clxscore=1015
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

