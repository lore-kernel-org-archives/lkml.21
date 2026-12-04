Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383910;
	b=1q2gu3N6rtwbAWLrO07QrA4yUrHIGfFv7yKotabmmZ4qtHKD/lB8IMgxbk3rjEv+p5EA
	 n1pnbrKzUpHzJSnQH7kkRvt7QhyD9XThGCq5EQ1twR8Rwd3WI3iqtBf6Iaqir8reoNVA0
	 WwVyJgnoXLlSQLItMm5WpKWLD6uClICDzQcpOMY4B9HyzBwcV4TRScP/P1w6R02bWB5ok
	 YuJt1KD+5AL6w9jVmL9TgBhAZKDYcXP/7/ASetk+NrF+1O/6Ixa46okWBQRZHc/RLlpG2
	 TKc+e6K2hswtdnfGn6MpU7rmdc300fxAAA0zEcg+GH4WAuIep/wo80e97pmhHubeh3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
	b=zQqD4rDgZzQ9CwHdK0DwvfQs1Gos/qrjE9f8vjgl72wyEaW6/dzfNwTwxsrJG177s3VA
	 U3yMZJcaWG2V1Q3JvWvX3Mu7E+O1h2dAp63U5NJc2CLFABfoJ9YxsDtaSELipO4kLtOpS
	 5cuPPwmnK3nmaa1zMMxwkZnpx5wXecKH9dXlUTjoMTW66PyJ9gNWa/np0pSYTkVmSgO/7
	 qlEhoCi+j4UodcLrvy2j+POlxIhzQ9PiHR9Uiks722fry0U1qdSvpXUcHDv36O7SmDGNL
	 WoJPjkleBNzcwKJV4ouWqo14XVYzybgpnfK5XypkgXs1XGYdTp4Cclu5DjXx8hc0tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ObCJGB++;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D9260A5BD4
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1D9260A5BD4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XPSOKtVd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ObCJGB++
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIkGB840460
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QwUOiNs7yLe
	HGaqrTVWxGp4yINu76FhTSOHEzS1iazs=; b=XPSOKtVdWCwW4yHNYTO4F9w0Ule
	8YS7uNPlSqUWqBJ+3CnNCKouIDp0SYFwFlA/8jwlBLU0/NKNfnZRAsWQmfRGH41s
	zqXq1q0b04+c+2Sf65vL65GR8BBfkjkQ8EjZ6GDMI6jQdr5g8gsgnulYAlvGPG/N
	w2x77/uaFdAe2vpdxFkS4aejvBpQvtUGgP91lMhWqqKzE0pu9NxXKhonFS+icxX3
	9qSkuV4MyIlzKRzPGPo8bHenPhOUW6GfRqIrZn8kTRz7ECy1A7DJoyXUh630X9o5
	1z2kCes3QplXqg4hZLn0BB1iIt9Wmg2uhSv02CanTspq2TW3OTDakTGPGFw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7ps4bn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:47 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9905fc56b60so595141241.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383907; x=1796988707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=ObCJGB++dcwJpYSHFqu2wgL7esBsmJc9U23PBP99p7FHeNEpCRgA6f1xrnKb49JB7C
         j/gmNVVHixdrrUYubb1wo4SpPWy8zf1TO0pogZBBCCbiS+739NQsploG0vT4t8foIYbQ
         mflvtC66+c2Dza3D6BSdA0B3kDteFm/GpVIrP96k8mBVnxSg925Y2SIhR2xll5BopffV
         d9Qe7ck8YwiID5DuMj5PGBXn0I/tGYM89TT7iTBq74RDrlexpLiPe5FJ+rxFQ+gWi8i7
         jalvl1KMgHOPH4I2GB0NonHtdV8lSTW6jxFyWjuaKQABedUJyoSxEA/A6hkrYAJ4+Dw/
         jm1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383907; x=1796988707;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=j9nPctDxMdT5EFqqwTzEM9SJQIABhbOhaUFSaeX9GTUfE8Ds3JzgZk64aJjTibQzcI
         jvgBMWG0VXTKzgHzt0pVFDF20WpJtqfmVCcg6iOvQWTM2JZz0rfeY1SsN4FEmneWes1U
         R1nTMmkq5skWT0wRd0rul+t03fftzZAoepIH90IDX/6zTgYmuVpP8MhkIfOfHkhLpOXy
         eUElMl1gb7gFx3DKJZm3+TVIYGYC73TpKIS48BP2dI7E/wQSJON6tPu6EHjQSJTXmDzJ
         QMILHyTEBUd8sLUPEhsE3/ZYACMWT6oSOazj1VM12xFu/KQn3dPFgVfP7lNXmbX1RjJZ
         QBDA==
X-Forwarded-Encrypted: i=1; AL+hErFteia8lYmnlBzwVphB9Lg0jsQp/XlRBzuXx0rde+AYAdA6P3QIpMj7+JKqUTk24PH547FIGaDd8nuKB+U=@vger.kernel.org
X-Gm-Message-State: APuU4Z9piDMRdQezzc5B/b8rqhsUA9ICKXcxnYPGo6uJPkN0EIc1wiBX
	ZNJteXxXTVjSwz+N4KRMg0oXF13ViHSQTa1AFQnzWCbuP+ulTG1udQBtpHpzjIxn6xCA7f6atAg
	xUVwehxIpb7prBjlsP0cf6Q9dSDu75QwJlGPi97fYHF19YqWDBLtRkVlG5gmi0fxgvhw=
X-Gm-Gg: AZFdTZd6W5cXjHilu8aSR1gCW4ipktrHEuC0JhP6EOcmYVnhaE9+gBZg/3iflViA9Ly
	kKz+YZmtlapwPxwPAbFunlggkExLMGPkE9+tZLmZhg5vz8SrRzscDO7JYUxoI93f2ThqXaJXLU3
	ZtjtG1j38ABQ9ggQxU29bUUsYUj9rd414yXzN4tN4VkyVTBqhoe0L/pV+iX7y4JBciMo/8deUaF
	gOyxg7pSVKRkO/C8GYrf32kSk/ZvDxTG5SVbg8WnDjheSGh2Jm0g1GgmUEfzXMiXfvbeug6n9pG
	IcUmakrMOHIwZ6LoLxZsDX7d0jpjxIz9tqDOcohF/8k9y7Ep1iZ6NdMbcFnP9Sy9abeRcutW+Q1
	Lpe98yiW4QpLJ5hA8cUFrZmv87YhPsQAA8ZBVUFdAdOLUJhFmi2xzYTdUuA1m19/k
X-Received: by 2002:a05:6102:6892:b0:7d2:d570:4742 with SMTP id ada2fe7eead31-7dad6acbbf0mr3722452137.32.1796383907137;
        Fri, 04 Dec 2026 03:31:47 -0800 (PST)
X-Received: by 2002:a05:6102:6892:b0:7d2:d570:4742 with SMTP id ada2fe7eead31-7dad6acbbf0mr3722427137.32.1796383906652;
        Fri, 04 Dec 2026 03:31:46 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:45 -0800 (PST)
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
Subject: [PATCH v5 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Fri,  4 Dec 2026 11:30:52 +0000
Message-ID: <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX96we4s5qpd7x
 IKU9YAsO0EqCpvemvizigSd2xLVY3WJUD7VMws4B6dpIFVGbPbvyevURiKzDBH7IjYy8WsewIHA
 lhang8OBxi7hjQj3cnZ+HpPWUuoYdHaufPe9RR5+N0rQO0qMW2IYlioNt/egkxThVPf2vUE4NzO
 XApRPFg+nNGioycaqnEvLMosTAZts50BtYJZ3qL+Ag3ObHALlUL3o8qAqOZyJv5fO1UF35PRB0H
 g7ou94YgP6QM+P0AQRz9sDatgCwBCMPl5OidMu4JxrBJJcH1RTQMbS3WSu4ptabT1IBaxCFD60V
 7mSkmja9bHLuPcl/McDUKwptMlfAgLSfeaX/oGZT2nWMGTYQhR24P5ZbfOMN7lmJtwpWy7mEsRZ
 i/vPo42Rur947a3q6I4GqLMP7pyfYlt95RjDOUnTL+JuL58JdtbbUg7lgojAy9J2Abmbp+/t1o7
 sF03n2K/U3svfZZp0FA==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b12a4a3 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=1WsBpfsz9X-RYQiigVTh:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+Kt31fvJ02SM
 FvFMnj1ixTIk1mK2inv2+VeAdZrcixInAbS+I+jyZXSb+i5GnzeSuxx/ZstYqOBXJbgn9Bjy3zH
 YXfaB/r+x0m6fI/8JwINZfKdZlC5xYY=
X-Proofpoint-ORIG-GUID: fBiQRZjc5uLN4LnatGjDRw00J2kWne4l
X-Proofpoint-GUID: fBiQRZjc5uLN4LnatGjDRw00J2kWne4l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 75 ++++++++++++++++++++++++++++++
 2 files changed, 77 insertions(+)

diff --git a/include/uapi/sound/snd_ar_tokens.h b/include/uapi/sound/snd_ar_tokens.h
index 7ab8e11ca5c2..db62dc7f9c8a 100644
--- a/include/uapi/sound/snd_ar_tokens.h
+++ b/include/uapi/sound/snd_ar_tokens.h
@@ -57,6 +57,8 @@ enum ar_event_types {
  */
 #define SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX	256
 #define SND_SOC_AR_TPLG_VOL_CTL			257
+#define SND_SOC_AR_TPLG_SP_OP_MODE_CTL		258
+#define SND_SOC_AR_TPLG_SP_R0T0_CTL		259
 
 /*
  * %AR_TKN_U32_SUB_GRAPH_INSTANCE_ID:		Sub Graph Instance Id
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 5dd7f2c51d5c..f9a3e9cf4119 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1465,6 +1465,68 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+static int audioreach_get_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	ucontrol->value.enumerated.item[0] = audioreach_get_sp_operation_mode();
+
+	return 0;
+}
+
+/*
+ * "Speaker Protection Operation Mode" is read-only status. Enter
+ * Calibration via the "Speaker Protection Calibrate" trigger instead,
+ * so a stale alsactl state file cannot flip the DSP into Calibration
+ * and nothing can leave the system stuck there.
+ */
+static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
+				     struct snd_ctl_elem_value *ucontrol)
+{
+	return -EACCES;
+}
+
+/* One R0/T0 pair per speaker, written as a whole set */
+#define AR_SP_R0T0_CTL_COUNT	(MAX_SP_VI_SPEAKERS * 2)
+
+static int audioreach_info_sp_r0t0(struct snd_kcontrol *kcontrol,
+				   struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = AR_SP_R0T0_CTL_COUNT;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
+				  AR_SP_R0T0_CTL_COUNT);
+
+	return 0;
+}
+
+static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
+				  struct snd_ctl_elem_value *ucontrol)
+{
+	struct snd_soc_component *scomp = snd_kcontrol_chip(kcontrol);
+	long cur[AR_SP_R0T0_CTL_COUNT];
+	int ret;
+
+	audioreach_get_sp_vi_r0t0(cur, AR_SP_R0T0_CTL_COUNT);
+	if (!memcmp(cur, ucontrol->value.integer.value, sizeof(cur)))
+		return 0;
+
+	ret = audioreach_set_sp_vi_r0t0(scomp->dev, ucontrol->value.integer.value,
+					AR_SP_R0T0_CTL_COUNT);
+	if (ret < 0)
+		return ret;
+
+	return 1;
+}
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
@@ -1505,6 +1567,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1524,6 +1587,14 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1550,6 +1621,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		audioreach_put_sp_op_mode, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

