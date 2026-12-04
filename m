Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383910;
	b=yLQxpDnDj+O/c4xsqmHUAWc6lP+RwDpbMmDN8NG/yiRqRgKIIbsGCv3aulS4rij3xMcI
	 Kg67cIyy8IpzUtAQG8T2+kSWRhdbU2Ik6VNfWcvR0pGeDcV5Mi2nnurKgzwpBXgQWB49v
	 Ug0t1/3WBDe1nLKK4MOQnpU3xQSx++q7NnEwNlU3WcmFTd319kn0fk49SCTRpL8Q4jZKc
	 oLjFzbW+ueeISCI8YiHKKIXlYzRMz+UGkYoRxZ1zSavddYWyJLEIuYVAn2VQt8gy1H1wV
	 Kq712VftcPCwrmsjOo791ofoQ3GtCJvIR/nkErchwzbkla2MhdD9ANoBKFx73SpB6Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
	b=Y8jZCzI1EGeifWNjyssNRwo0x5oatNMNGjdPrYU+XkatR4OXt5yW5Ao7yzBY7Tnzlf53
	 NuTQhIeg9LmaDJyfqmWmf64zbW78ZjFdKuzFXyfjMpRbhivtJUxEzu6eJaPCEvX1WOR9j
	 KU5leFjg0Y1BdVrf0kRPVbgWIMQ6TusGGMaB1Sl1B9dTPcfsZe8cd0Lha36rH9PlnL4x/
	 anuwEwS+0SVDxe/a1BaVRdF1nXsEYZSxK2H/Xy6qtQVqlK2311phEly95U4UoogOmKSfw
	 SkZPPdJMDFskrl+fji6hJ10wkXOTdk68A8X0wmUnSYhZoOTl75xxjnHyMn0zCSk6shg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="LyiSYpv/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GbFrhkqq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4361F60A6F65
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4361F60A6F65
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LyiSYpv/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GbFrhkqq
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIVTT2224023
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Y40gGs9NnNb
	34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=; b=LyiSYpv/fZevDIo88div6VcOfCW
	CwnxNBbNSayMxthZ1IIBzXv6TmleYT3LIuyN8v3DkvwnDIVptS78KjPYiMi1o+i6
	VDlJ/xt57AzRx3LV5cKco/dieK0NNyJizH0FWtDRet7j7w9hqm+787iCBlSpamyv
	v7FrVuO6XTOwaLRh+dV78EXZUUu1tB9o674ZZa2O3tM+So2DQHrcjvuSDXmFYcCN
	buYzwOKGYXWk0Pz5JNjTlRT0R2qTIfpjItfm0UCoxXCCcYQPCWoDbfCS5YlZJeD0
	z0Tih4uaH0voTj51ANyJ2i0cuifubYOoEsDg3MWiFu9pTyJ2yKjoVzTSI4A==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7rh33r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:49 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e13604fb3so502485241.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383909; x=1796988709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=GbFrhkqqbs2v4hcCMv1qoIS9b0Ze9KgeIiWfs3f8QsmbHgiE/Xvo7JPKEvKxwq9c+M
         ap2OuF4bhXrzMT8uGp6UCChY7MNef7nkkR39C8Ctj+uQAt59hj4hC1G7fN6MZz8Fe4fJ
         vh7Rz1g6Da0qnW969hCsjUSv5UymE6mMqmv9pF6rBs69bUwQJiwk4MD3hivNyI75wS7E
         WcbtQrI9lVqNIoWHAuO0HhWDuh1WWzUVEAkgp/KvDBMiUiC36P648WT2esOl3cqxcdAK
         4ITkawU0qGzgIufecpfHU9kmvwp0GoTOCe3RE24tIfFdJJQoRnnWueh2SvKvnNnO1Kee
         4ISg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383909; x=1796988709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y40gGs9NnNb34RlNPhfUqkLfGJOoZkYw4MxaimSHgR0=;
        b=BlAg4Jk94B4DSg7SanbzeajKOjH4uui71JKYtHXhywx2EfhEg3ZzGgMXJYnJtMgc8r
         z6QVHddcRJZdbeLbYaxpoeAGRgT9apeCXI8cjxVsB5lcYNOIquy6LwvKgUK2rqghS27U
         48hiUKvVIuNZnCwSBRpxCb4lRNm/KjtYlCOEPWASJ/HIyhA0Q3lpNh1jaNpRb1BhaRGn
         K+Hqx+0Hcc+Wr9DL/iAn0BQIHlyEvnfL6/f7lD97YZg5NSzkg5BcVhtrQJZSF4uhRV6e
         gMNi4eum9eh5jWDiEXIag0cyGwwvkTLdcDfCbo0Daf7/868lJSopYyp0HFdrRh01+F2e
         l8Ow==
X-Forwarded-Encrypted: i=1; AL+hErHF8ySQJlY6aLEBckpgxm1SiFkkvpPYnAgclPryluof4gxWjYhUQpQMM89VnxiPFFJ+JRwMknnTyuWiBMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9kvFW5jS9cd3J5ENjvjuznOhlMcem6q60xbTJ2cnATBtFSbzsY
	8kxIqC6CeWbjf9di2A3/9SUAT0otGQbNsBaLVHMykNEtytEgD5DMjpS9hesgfE/l9MieoSrCVDW
	XPn4keurPaZZnQOI4w5JRjsFXj/t5t4nI3H0RWHpyZ0OdKqMeC9bUxk3QvDsH6/UIvEs=
X-Gm-Gg: AZFdTZepIy+DKzNTV9SzzRTiliY9VUZjHIqa+6XsNmbOvrarAcm0KzLgnLpeafsP7Sz
	0qDgO9+zuQYkxqqlVXs0wjPRv/wzT/yCNeO0po+r1HEaExlHsqDCnpCxcw0ytWXYvS9j8J6JCmE
	S3u0tJq2g/4xzd912aSNxhH9AmYBd14NS/i32gxsvV3ynBzYBWJbtk0kTPK6Q7qs/e81y9AT0nq
	ap/OO2F2PVhR8kYlO8NsmjvPKQAD+dywXstvvOKJM3wn5Vtz692W1nTfAnwPix0AdkmxmKQZMzd
	bAt4Dw6hp762cGfijsJ41xY7jY/QPvtkGLv5KANmwrMycp0kB1GJfJWaM2sPX9WnSe5gXk/kk9x
	Vov3Uar/vvTfJfoWvOKHZ2knJtFhDNLf2ksDC1oajy+QCEJohjC6QkGm5F2rDgoN8
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387684137.16.1796383908543;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
X-Received: by 2002:a05:6102:2ad0:b0:7c3:9982:67d7 with SMTP id ada2fe7eead31-7daec7a551bmr1387634137.16.1796383908092;
        Fri, 04 Dec 2026 03:31:48 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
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
Subject: [PATCH v5 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Fri,  4 Dec 2026 11:30:53 +0000
Message-ID: <20261204113101.1141644-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: dWvxZi-gKtPqvxZF0ODFtohOgxZjjlv3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXzbW7adLsn6gV
 bq+Q//A7qP9yyRb5AyApcXk5PHBCTfuVLDgtnw7ddpxdDsqVNty2X4HAQNjg7Se2S7PY1bvmp8D
 rY2BA7zepNIq13x0/JAktkiYJjxYAVk=
X-Authority-Analysis: v=2.4 cv=PtEG/AM3 c=1 sm=1 tr=0 ts=6b12a4a5 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: dWvxZi-gKtPqvxZF0ODFtohOgxZjjlv3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXyrUTWmCKV78o
 LwoaJIKNMz5dyRgSG5Tfrg8BoWNeqZlsUXWUX6FSaijiji+fxsoeLoYaDhTp+D9ycC873vY6LkS
 y6bxU1mbdye3WRJSAP/dbwONVE7KHYpAnwa7lPaNfuMssvR8+laPWseSiaEoRXnsAKJhtlTDAAF
 6ibatww1+hj2655HN9K0qxiZJt0v0oJaz+4jhKxNMeYGu/ThfRR+GdzKG1OuyHRuwGiJ8guEPvh
 BAoUoV4BUzYK+iCftCy55Hu/HRCVKdHQe+ueG3/EO/R6gDp8zPOC036cHYTRNwscUmotU5apVkO
 V5ejymz4N6xU/496rosotnBbKCBwtY97l/KPDn9XAtDDGT1uqWiD1iOvEuCY+Lue4M9wTOIfyvc
 NbpZUU0kdumOrbKHChqkRjebwnTdYGjntdaV/zx8j6iS4Nn9PqQmKxuoelXEi2gcx6H9rJqcJAT
 PDpJxN18Bwx3u+fjtjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

With multi_direction_codecs the speaker protection VI subgraph is
opened with the playback stream's parameters, but the VI module and its
codec DMA source always run at 8 kHz and 32 bits.

Use those for the VI module and the codec DMA source in its subgraph,
and keep the channel count, which follows the number of speakers.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index fd803d6ceccd..d1f6cd2b6635 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2064,12 +2064,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
 	return audioreach_speaker_protection_send_static_cfg(graph, module, "VI");
 }
 
+static bool audioreach_sg_contains_sp_vi(const struct audioreach_sub_graph *sg)
+{
+	const struct audioreach_container *c;
+	const struct audioreach_module *m;
+
+	if (!sg)
+		return false;
+
+	list_for_each_entry(c, &sg->container_list, node)
+		list_for_each_entry(m, &c->modules_list, node)
+			if (m->module_id == MODULE_ID_SPEAKER_PROTECTION_VI)
+				return true;
+
+	return false;
+}
+
 int audioreach_set_media_format(struct q6apm_graph *graph,
 				const struct audioreach_module *module,
 				const struct audioreach_module_config *cfg)
 {
+	struct audioreach_module_config sp_vi_cfg;
 	int rc;
 
+	/* The VI module and its codec DMA source always run at 8 kHz, S32_LE */
+	if (module->module_id == MODULE_ID_SPEAKER_PROTECTION_VI ||
+	    (module->module_id == MODULE_ID_CODEC_DMA_SOURCE &&
+	     audioreach_sg_contains_sp_vi(module->container ?
+					  module->container->sub_graph : NULL))) {
+		sp_vi_cfg = *cfg;
+		sp_vi_cfg.sample_rate = 8000;
+		sp_vi_cfg.bit_width = 32;
+		sp_vi_cfg.bits_per_sample = 32;
+		cfg = &sp_vi_cfg;
+	}
+
 	switch (module->module_id) {
 	case MODULE_ID_DATA_LOGGING:
 		rc = audioreach_module_enable(graph, module, true);
-- 
2.53.0

