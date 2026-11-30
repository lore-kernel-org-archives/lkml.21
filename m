Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073824;
	b=csiXc/NGKSTSkyVyhAcw9vOIguXR1mKSD8h35RJu0ODwYmdMOw9XpK6Wx8Vm51DXMZ71
	 7iuKRCKHtYih0IiOOnBHJzFfCjdiJDhX01aUdvqBApwM/89T/cQqRkUxt5/5/wPUUJf8b
	 e7K14T+O2BSV2etBNlpOTiLIeA6KKTNMtKyHPnWZCf9NoqKgzr8lUIX2VCWvhHJ5A/shc
	 YziSRoWWEFrma6lpk6LvAr9lwc114jh8buS4L02qcALb1GhWw1xtllY1wKqIU/GbW0Iab
	 tP4xC5pqxvYwB5Jddc3VLCgczA/t2cvPYE/Hx69CLtv2ZXpTxDJNJ6QqXIWs5FuyJhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
	b=UP2lPvd8f//IUVLgxhUi2sI2SNiUPJJJGczLIPlpY4C9XQoOwTDNUk0+2oFf5mabYyJZ
	 poll0TmYez9EblzKesP3pRAQI079Wi+mlHAuu45LDkxSFD4eUv44gzS/8Wdipyu5HwOg/
	 4uouQKHW12br81V03vG8jVlw4v0JA3qmvSdKgZ7XvVGTVpdxSAiBZ6bEGw7PlgqyRLZJ6
	 QUMnrJw6vmzt30hXmmX+BoNRzbWgalhaBChZxGyUugVhn4DHlbK4xKXuPyeqkxZAxZNLJ
	 l21gaEve6K1jMOmIwV3ux5vsELMzrbmWzW99Ol45YRK49cNITXo81mHyi48irZiUbzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXrcLQfj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D07A660A2603
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D07A660A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIEmpOW7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PXrcLQfj
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQamO1193355
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=OJ/t3yJRSO/
	I8Krm7cGvb9xURXfceDUgpjT74EYPghA=; b=IIEmpOW7h2wFnAN7YzuTh74sNIK
	JNynQz0sLDR+uArbpPLWb8NyM1bP2byX/GdblwRdMPT7RyE0Bw4QKoECW+sComTH
	gjPkNWC4mgC9YVTGPWoiTtNvqk7RC3e5p4ps+mZRh4cjt40BW0EuGS42Rb7ceR9J
	RGwqXrxmybEAJoYCB6DVW16somQGhCnAv7PYP25XohNBfA8rTknHEo0XeK90Wcwi
	GAPFKFMZUn6qiJvsAY0SVxz4jNriuhsl/sQryRWkGI5M8PM09tOAk5AbNZYNKcWE
	lrtywTPhMUbLH5IZTWaO47sfXQ1lsh/qjX86AjUAxfzZVh4RNyFgGM9fg/A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphs53d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:42 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9308eafb465so2091177885a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:23:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073822; x=1796678622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
        b=PXrcLQfjcDMgFzytaABgcWPgoTIgkggZgYxlNTro+Exlqwcxa48WN/q0UyqxtW7wI3
         wTQnHujs9w//7xlY8/v03S3S3u7vYMT2/iL48fGuJvNc6kHB9w7MgQ6YFcOKXvkF2jO5
         Fm4Jyj1CfOB4J6bu8bpSS/Lpsr+3WP8ZoFqgIuwEX2allEbotGyRvXc0Jq+BmEFnc86F
         zIcmpVcG6fF8VIZZCK5IsaD6+ZAv/Zki5XSQR/tHlscTHEGkxiiH1IoifooVKzs07wCr
         3HiaXgsYyAdJvgsDnrhzQnjDejkDDXzskJ1IMfmazXnC0h4vBJ+5zCfNXDhyv1KMZqDE
         +iWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073822; x=1796678622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OJ/t3yJRSO/I8Krm7cGvb9xURXfceDUgpjT74EYPghA=;
        b=prpvAWHFazSAvrhcbpSMS9vFaarrrRD+Fua5mP5BzcaXiZeusdrH/Tuf8be2HdExSf
         FhBMLkg6x1QcvSITQPspGvzXqoHX2VNCOVMH9+nrl+/pzvEkqbR9ViICHiOK1e2Rw3BM
         xDXoaKVR7mHtaFTpbx1QvduErc8kMVCw26GUFR9BMm3TBXaq+7C5JvDY1vW1+DFW8mp7
         qviYqTeDkvCkhlHcMKheP3WPFucPAqMym27k/jdA2pHVZEF8bTkIHGysS6Ij+4UwNGHR
         65Ov+XSv3Rp7/7hC9E7gl9SkJhbWViNvzysTMtNSHXuIP2pcaxL3dXbdCGhpoiywIwVB
         HJTg==
X-Forwarded-Encrypted: i=1; AL+hErEtBZrdvlmE9ph51QbxT72wY8IalICwM9ns+lN2ZXMoz6ZliWCfFs/iywzb5Zk3vPkxnhk2Znwzl5/gjJM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/thKzzWWEuXkwH7q9b6RQDTb+bp3YrJ+qymDQXkOOP976k4+9e
	yul8srcX3+ipdQeG7UIJzTMGfW5n41tCb8KBa4lGk4djIa35eRhtI9WWPwJLZCBtLHaA8ADGOYd
	tIaY8TvRg2nRHO/BXL1/aHJMj4wNDo00sBSsmJRsYFyY31tJuRksHq8pnS8uzb1coIbE=
X-Gm-Gg: AZFdTZd+l5HFJNBSOx6XbgbcoWgrbmtKCVM9UdOZ6T78cgnwNZpLmwm7FJ1G9kvolfj
	GGjlkvF/g1OEYfKZSUSAgJz8WwehmP1RiK3NCKMq3KN4PwCOyopcHdmQNQFoiyfPuW6tjs66BNb
	vLKhL0o+BR/1xctVb1TVvq8mPPKWMNeEJ0EJJJLwqWBlkEfZf3dOms0bzeC0a0/jNYJcaMZrEcM
	tSVDtyP/Uyk9r0PzYCnyeWAAODsdWB1/Kl6/DajKtNKhVAftPt8V6uP1qO/IxGSY9Hf4mgV0Ndi
	YrOTs+yIDKMsunPk91Wg1M4fK8nIYxMW+ymftCoV5XASfJ0axaFCsdWk61PNibyWBP/OaBkS5Kx
	etVFWvg354wOIOELSFOg0sD0XbGOms9M2X/gmKZmD3YBqtIlZEA68r1GLNrAmV4Yt
X-Received: by 2002:a05:620a:4453:b0:93e:c12c:fbba with SMTP id af79cd13be357-949bab47df4mr6359672685a.71.1796073822052;
        Mon, 30 Nov 2026 13:23:42 -0800 (PST)
X-Received: by 2002:a05:620a:4453:b0:93e:c12c:fbba with SMTP id af79cd13be357-949bab47df4mr6359663885a.71.1796073821479;
        Mon, 30 Nov 2026 13:23:41 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:39 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 17/24] ASoC: qcom: audioreach: pin SPEAKER_PROTECTION_VI media format
Date: Mon, 30 Nov 2026 21:22:51 +0000
Message-ID: <20261130212258.7376-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0de95e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=2Irll14qWxTS2nb0BqIA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: sQdMkIkuSiLx4LZC2oNJ6k6Qnb_Fq6p6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXy/fv00YLp6We
 Mc1zQ23Zc2pYhEJeSpP8AsX6QBjJnUvT2A44QdOIzBnqsR7SXrQfS8FeOeGk2r9aoIcVul+L9ha
 OxBpdcruEbKPzCHfRH9NgMkPNb5dRog=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX1509QgzO91jq
 M5lV/Su4pC9j8sdn5zgVh4M51FTaByEqY97D749AtEo1qXxUD+qvsAT0Nxbzkg9URqUtq8GpJLt
 YQzDzSMmgy8e0ujI3k0i8sklNlyHoBLN281q8M97t0yG7GH0YNtYdSdDQLGlCMnHfyPcYyPXIX4
 tEyY7xDNizlVC+1hrf3/JWd7l3eGgFPjwpiTxQeCEuhooFh6BUUa49udJohl4FlEp21RBErqz7g
 xG/atwrgGN3airNauYBD8skNjqUavrq+X709xM9IiY7e9CDy0H7aYzebvvXkTiflcFXUwiabz5g
 HxmjUbjqiKqZTwaQPGhHMQRGAiJpWaiKfUWJwuk8wr7pyzqD0p1pemAK2Hob33JKj7ZmoJWnSoz
 AR0UzpNI+5BD84YPXB2NidbNJzUVbZ9gJt5NmodIr+mnAV+2wYXraKttz5bE/Bj8w+wWITFpxQL
 8wJSiNL8pLcbOGljsVA==
X-Proofpoint-ORIG-GUID: sQdMkIkuSiLx4LZC2oNJ6k6Qnb_Fq6p6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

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
index 436d33ea568e..97d8585a287b 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2084,12 +2084,41 @@ static int audioreach_speaker_protection_vi_static_cfg(struct q6apm_graph *graph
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

