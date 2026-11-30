Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074295;
	b=laIJjdi4KO8Hlpt2/QQBps3ZsIxCaiL5hUFss8/b+d0BgtZeIxnL318D5HQtd/+j/hBN
	 4PtWGV2pCAIIKVolcf2Qn55iFLuscVYgUD/gf/VO4IISkn/ow65XagkHPsL3q/6xrx/Tg
	 VXjL0YYaVeAWBy/XMpEgQESFvWVvT9R5a7M/W9atjAg1sNdqoxpmIZeHRdCzFAegmMdQr
	 x6SKcrmFZr56MCFmAKA/JDk4Ym6uk0hxgVagfOq1AOUki3gUD4puVDirjWLaNmreavsVK
	 sumiM+qI9Syr3tIUq8MIaetrkzUsU2rKT+KEaKqC0PkLQwkJ6sS6xSRpVh38Fc4c97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5mfo2Jn5vWpiHCO2vndNNNv+2EjJARg/31aoe3S3CsA=;
	b=WcCOie3hjap4Mu3mevSpVwSjCbOOl6ZpHRAU3x0+osSXSPdGmAY5oI2WWj45DRclcDlq
	 VVh+VnY5BG1JOel8l6rjxTisxPSkSLKV7026rfZ0VR/fwb7XLaHxyp/qyx//wmUHkhOY9
	 r8zG0Yxlt69QY4Xw5z/0FmyHzIUvjJGUoKF2QT0BrWpTfZvU5+i9MGSI//zCL0ebLXejP
	 cvGAN1SjRWV0aQNE/HWVKRyNBeeGGihsjm89l8YeCPWy2OZ4cfyFzWnBEF2y/dGG9NMwJ
	 O5uqs06pZX+5/I7GkTMx/wYw22CyqN3jDb4ixwequVwOOO8yqpNrRNR0faoxpZlVsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3o7xwE+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSUXceX7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22980606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22980606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T3o7xwE+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TSUXceX7
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQDR42820214
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5mfo2Jn5vWpiHCO2vndNNNv+2EjJARg/31aoe3S3CsA=; b=T3o7xwE+3Ja8qck9
	hIIG9aFovYctNI5oxnFT2nMDh8S/u7ySt2Cewwk1DFR0nGcATyLr7eKG4bmIelAE
	tTOdl8TarIuaQFOXlu8oZy7JFQ5PqEIBwV+35kjU/Qa5V3Vs77BrbTohPYI6uLef
	Y1CqmSCIChIUUKbuFDWycVavDqHc1K9/6372QcBCRLRVzVh4nhMjd5crLBeHLf62
	q4eHp5zzanMtRXxxoh3a0pqxa+5ki39XmcR8heSHsTjVvdw5cGPSoknpkzkXr2ej
	X4JkTeuraq++is7OhDVknvgoenJ47riHHKTJMkKtGPk4XOXS7rN3GrHzCY1vhQ6g
	v4ckRg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dtqd2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so5175412eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074293; x=1796679093; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5mfo2Jn5vWpiHCO2vndNNNv+2EjJARg/31aoe3S3CsA=;
        b=TSUXceX7zXwcXB+z+XWdYxtVTjfEFICtrWf49nB3d+j45rWMmzLAjkeCvQjOQ1VZk1
         Wuu3EPsxzT0VpMdzPTJQ9d48L1mVVcxyKJHvIFxRes42k9mO6bs/m7ONEpOhuwBrKBui
         UG+VgWd/aiVRYKMX3dXxG9xvrgOvRc0qaEA1CO4egIEKijzuHoi4jTpMZno2zJ57HZXN
         7OWV0AN4/+iGHyRiS7Kuz5KKjc/D5pZkQOyQFN/IDE37kp682V5qoUnij2wtAUHSHiZf
         7SMxbMQ5r7bTRum2fuFeSynhK2KvrlecnzLvb9T2XyktGAxwB4onGPaR600Nuxf7uvm8
         RLpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074293; x=1796679093;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5mfo2Jn5vWpiHCO2vndNNNv+2EjJARg/31aoe3S3CsA=;
        b=wR9Im+48LHWQNTTtLHdhpEtA7oAfK8MrqB5xIR6HsK/h0Kiubp9OBXSHZuZ9Wr72Mo
         KTLbvpPwWy4EPPnY+8ABWIAsrkHbOucac9fxRqT+VhRnKZcRjuUwQ+Y3Oy/nVZi+ULrG
         6yYYitZzl6HmbtESyN7UcrosS0Qfw7T0D74SxmnfiGplW3JDRfFezxkrWeDAZm2EeUH9
         OaNoFfV+TJlXgbngwjKzSOxn4LPe7ReHlNx84wY4X93vFbHw+dXuqOrZ3jW1cSDGD52V
         lcANyD116j3WNSqrqddB+t0C0OS3hn8jRV2OKlKUwGj5R/6QdLNLNvhiJ1mbmDDCOXbH
         FUaA==
X-Forwarded-Encrypted: i=1; AL+hErFkk2K7wzIV2lwFKxCI9dBRHN4Jy4ZdSTB0sW5v+rWO8rgb1yNEQkj6HVtQgLPNQ3xUx/ccixV8ecYOjjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EV1rmshQ8z0tYEb3C3KnzJJzpYTtssER17UrXHvGzvj85qwzm
	uQQSLWm4/APce9m/zn8odBQdb7w9unAfsNviEL1Qmp+NC0TuCNaUH4YjYFEDR9L4fArFiqlLqt2
	Ol7vbJDoSfkaKON4DfJC2UJsEX8HX/66xfTmHnYN729s0R3vy66yG1PB5VWrEYH4V53Q=
X-Gm-Gg: AZFdTZfLr+w0PIy/RuFlyFz/wr30afnBj/mndJnG7pR9Xu5hRyL+31QKvg+kOFd6spN
	VcS/Ta/xQbfIK4BD/HQU4WFoQ2ekgTo2VbyNucbPBTA1aCnVZFKbZU41oGpNTvePFP5kfj4obcP
	IjQLy3uazFX3piOVRCheWTvf1YWro4iKTtf95Uu1PhebqR7dl84BPu1ModuYyWdHLWgRdFbHkbh
	xeLGCoUNL9S0o1+v3PYvcMwFUgy/uTJ7UmeFqCirJlI5SSZ3WBJiy5IcgY4bsIeHCJ10M1y5WnS
	yuFuNuuRsFfRXNMp7nF4ESiezjaR1HTXkYsPaT6GBYIhK3K+7nvhIWnYGz4zjZIpF1XR0zluwlU
	+FuoCcGxEj3apnJ3Zmrqg+HYwfxBRHPVOkCcGUKp59/8QJbSKQbOvAb/e/mesJDVVnqgzWnBG14
	gTNLAo8q7v
X-Received: by 2002:a05:7300:8815:b0:387:2030:3894 with SMTP id 5a478bee46e88-3872030390cmr22524eec.35.1796074292582;
        Mon, 30 Nov 2026 13:31:32 -0800 (PST)
X-Received: by 2002:a05:7300:8815:b0:387:2030:3894 with SMTP id 5a478bee46e88-3872030390cmr22481eec.35.1796074291878;
        Mon, 30 Nov 2026 13:31:31 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:31 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:38 +0530
Subject: [PATCH v4 5/5] ASoC: qcom: sc8280xp: Add shikra-iqs-evk compatible
 support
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
Message-Id: <20261201-shikra-machine-v4-5-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=3030;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=ZmlJwS9ilDQnfDrSaxPImRXHQatuV73H0H34aW3b8Kw=;
 b=5jrjCnl5Czm3ZnWZMtqJtWB0bkaabhdd4Ch7Ut56k+daamKb1F5fF/PKFYYUKN1TzsLUHpRzY
 1XzAS9KCmAaCYMgAzJFMjHPwU1MhPw7pcV214MO8cvp4x1fVwBGDynt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-ORIG-GUID: ZDuWvYqd-f6iZymyz-bZCGepza7qRe6F
X-Proofpoint-GUID: ZDuWvYqd-f6iZymyz-bZCGepza7qRe6F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX6Z/Hw2EEiii2
 sICxnQKm3rFnAdEcjvAhUaxeGJ/7vOtHNuwiUuHyWyP99eDSSV9NRg6lzMMcCi+9v4oGGp1/oSS
 6ZUmkIKmKJtQvIGbkmz37YCJfC5W0/k6ukPEKy9weDXzcR5cEGy2EHsJ0nsQ8hwUkZJ+7D4v8c1
 cS3ENDGroxs+Z/tpw/guECEXaj+3yYK5gyAyzhZDYpcVoVhSWgfp801J2AtQUaCpyAYFyzJZgcI
 EulNHmV8hPvumobLRXEf5ui4p06+fnGby4miuL+p69PeKiWu6qKHm8L51nln3xD+EbgVGXu2cVS
 QuRf+YfVKsk8VqR3PKuEo/uCC2GitESDWDmLoa/+BiJMsGFRyo/UzyevDqu86nqoV7OmsJ0cIkI
 Hc1mOd/Ggo4SjqfokNENmi0+AqO+QyI4D2akLYhr2ON4bjxad7MQzu39qQ165LisPF3E+P0bk1T
 7Ub+YVwoA3ueJ3zaC2A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzpTskjdCX+7r
 G+8Yncc7AUHJU6LC0I/xmV8A4FfQHivn5l017BYtplK4d+wZZsUWQq/JywkfbWAixTjAnd/aEkI
 rKJaZCgLLlpJ61v10E54y3GvM6pTnCA=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0deb35 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=fMRYn1g1GmHmK2_E4s8A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add machine driver support for the Qualcomm Shikra IQS EVK board. The
Shikra IQS platform uses a third-party MAX98091 codec with modem-DSP
support.

IQS requires board-level DAPM widgets and pin-switch kcontrols because
the MAX98091 codec driver does not expose its own endpoint topology,
unlike the Qualcomm WSA885x/Rouleur codecs used on the CQM/CQS
variants.

Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 43e6c3e882aa..1920033314a3 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -45,6 +45,7 @@ static struct snd_soc_dapm_widget sc8280xp_dapm_widgets[] = {
 static const struct snd_kcontrol_new max98090_controls[] = {
 	SOC_DAPM_PIN_SWITCH("Headset Mic12"),
 	SOC_DAPM_PIN_SWITCH("Headphone"),
+	SOC_DAPM_PIN_SWITCH("Headset Mic34"),
 	SOC_DAPM_PIN_SWITCH("Headset Mic56"),
 	SOC_DAPM_PIN_SWITCH("Speaker"),
 	SOC_DAPM_PIN_SWITCH("Receiver"),
@@ -56,6 +57,7 @@ static const struct snd_soc_dapm_widget max98090_dapm_widgets[] = {
 	SND_SOC_DAPM_MIC("Mic Jack", NULL),
 	SND_SOC_DAPM_HP("Headphone", NULL),
 	SND_SOC_DAPM_MIC("Headset Mic12", NULL),
+	SND_SOC_DAPM_MIC("Headset Mic34", NULL),
 	SND_SOC_DAPM_MIC("Headset Mic56", NULL),
 	SND_SOC_DAPM_MIC("Int Mic", NULL),
 	SND_SOC_DAPM_SPK("Receiver", NULL),
@@ -761,6 +763,26 @@ static const struct qcom_snd_soc_common shikra_cqs_priv_data = {
 	),
 };
 
+static const struct qcom_snd_soc_common shikra_iqs_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = max98090_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(max98090_dapm_widgets),
+	.controls = max98090_controls,
+	.num_controls = ARRAY_SIZE(max98090_controls),
+	.codec_dai_fmt = SND_SOC_DAIFMT_NB_NF | SND_SOC_DAIFMT_I2S | SND_SOC_DAIFMT_BC_FC,
+	SC8280XP_DAI_DATA({
+			.id = AIF_MI2S_RX_0,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+			.jack_setup = SC8280XP_JACK_SETUP_CODEC,
+		}, {
+			.id = AIF_MI2S_TX_0,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+		}
+	),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -832,6 +854,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
 	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,shikra-cqs-sndcard", .data = &shikra_cqs_priv_data },
+	{ .compatible = "qcom,shikra-iqs-sndcard", .data = &shikra_iqs_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },

-- 
2.34.1

