Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408252;
	b=pmahIlaAUBR7TtK2Bcg9Ze8WCOgdfOep4vDkc9kuutCYPz+FyxRS8CTG+qnkXiODzELd
	 j9gbpqZCh333+lPI8G6sPLL6mDX05cQDTSdpt9J98xdUklY3exQVnGvMnYsE04OHf6GpT
	 P0a/xnhpz1mng/0aqB6r/MbY1jdnlV0zCE569snk+8FboXDM2PZlDB66z8w0+AXtoM9lA
	 LKLhm70vzb91dRY8tSH47TL8KBcytPKWh3v2qGkUHeOdMfulb0a2HgpRIUI/HxkrNXDUU
	 NHSPrIvqjlxWjlL9v1e2qtw/5uS/hmGoZRGMsrPgxYRAu/yHiPZ3R9YCZPpH82Kllrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408252;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
	b=Hb7DT2dUIWPC6GSKXva6Ypl1DEcG5vFHF8WF1vOe62BMIZbZYxPObSqUb2ato8u/eYyl
	 VPQ/SSBCSPrDduFUoFoUQSXjxI7ON/BcZ1Wo/AakqRmCQrEowkiO67tazxp89/u7qCM/P
	 qqvxjWcQqgbzYQVUodhwSZkeA4wQ1CNoYXpEFquOaWhRbKEu2vEDzaHtJJi8bcum0JSGk
	 Uj+/nynIzaakI9o6hAtqm6w5BQVTSPscMLYKiVCyoc4hXRWjC3StMs8Z0VHTq701ukgbu
	 Rh91P7qQxlmGppV728+3WHTRHBAEvqFQqwa0bC9nHL3mpuDzedhxSqsWhWjRHcw5Vrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="kZ/gjnj4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asLYDacS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 824E260A5BC3
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 824E260A5BC3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kZ/gjnj4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asLYDacS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rD6c105670
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=//U4gZfnHR6
	PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=; b=kZ/gjnj4O3IT7au4CeSWd8F389Z
	hPaLLGZfbGfCvuGqLKuafoHEUyJh5t94nN0c9dWC6U5wYJSQ0rWkTq+0asUNkPL1
	ON8DVVTGvXkgtrA4JuHeo5tkkbhah102RJhfZfQzaxArWHg7L4Y6wgfmRFkTlx76
	rBfcjMIZCXFSY1m+PEja7OiMFkHzlH/HMoEwEg0VDulSEqS8NNacHmH1RpG32tW+
	RZSaMxvC0qqtQLCJdPD+fZgkxwWBbXcfSiulPBgB/1C8DTk+LOKGU23ewdO6zcWl
	VM7yW/IwkSgMdNynTeDZJ2Gb5q/d+A1A3bllJA4wdVxcOlzYvK0ThW02YOw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1rgv5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:10 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a18500f038so85120241.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:04:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408250; x=1798013050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
        b=asLYDacS+/HV836bcfhWRTVomgFkjsR0DrV3ASQrpPwZs78nZuuPeTyBtewjCrOuZ1
         4HTbq84l/vbQMtdCoRIpMpEbaP3GQIyo4TXmpC8ofBGTlobg4JF2m3DkfMLFwWY9ayFW
         yH5HaBvOJxFGN50UedXS0jtj8shA56ys3Qg+PZQ1YGlgiStYGQYhLJ7PQFqHB+Yp8yXQ
         a5zzDGaqEMezFPywADrmHndOVpXeF+GJkMJZ10zLwfUXDnxCd/CUuTzMdEWlJXpgq+sn
         X/chjedfNUZUKZu6xLGRvD98cJlSuV65qLbGkkSZX9QnuP4v/XkNOyjkct1fnw0362oj
         DQuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408250; x=1798013050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=//U4gZfnHR6PtXMYZtz7ghq9/jMJ6RASaTwVao2vCpI=;
        b=EKE6hTyqTIg7ImnjhMDyoWzWnjsS8o7tDz3cGg7VPw9uH3uIiYobgtv2a8OFSOhM9z
         IZgc+MfhyZBblwSEx2YJ25Pdo7WyOnKvzRJv0qFvJ3Kqxhb9SmT2zlNkvaYHGgRSD57f
         BIX6gym07CcUGVNP+q4RHusp8RE8lMH7fUpP3SzPZxmGMHp0QGjfwpNvra3s2JMmveAc
         m/MrfddH5ddwjeBZTiYAmYCsWCAceganDBoGut5M1psoCsN/CQ4hYsBvSiivl8mb9tb3
         W2tc+lEknJi35AjvTMqVOVO0CUUoLDBxFvH0iXS3Ry1jbfsqRUaSvyZ5WZtK0KSEIb8F
         FaqQ==
X-Forwarded-Encrypted: i=1; AL+hErFnINtE1e/96OEUHpnZiid5+GkI1Hfgn4mY0T5bygAL1o/T87FCNPtg7DSkwhOGuSpI90UTOs2UaPWgy8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkp65vfv+2OFvg/bT+O+0e/y55y8ONCNQxsTzyNGwh1CeVCX6T
	p31eu9Ikhn9Ck31egSuUa3EU4HiSHDJ3n0jWMO24EGsys/aDTEjKeeZYZqsLWGeUdAIOGG4HkvY
	jaBicfdv/7TwII75UreTqYo6HusE73VZ4j2G8hsqo6tLZsOKGLy9VGvFlTyYtFFJGR8s=
X-Gm-Gg: AZFdTZd1XjN98dUWQDKkduKjsqDqtGP3hwpBk+0oIHn47w9C2JP7uRPBPfNbMLgHKLD
	GuxxlFK/SYpvUFHrU7wR37SJrDiAkrl6DwDqY9lJRptGf1XEnHAbriZSvfzMeW9TA12oh+BPLcl
	+PLSXMVWV+nNeL+BodU+6yJTdroZFr80jx1bKWJ6wm/x5ap21HPe4K0GAhGTYo8VpYSCbW8eaTd
	GMCL+z9J7NV20U+l2iU6OtBovCfv8jHULJMgwKQreZV890lROdsaHmdbI8/xe0UTdD0LPUdI5NO
	dVCQ8uxA0tHVnK1wj5VYgfH9tVpFv4VH6TxkRp1MEdy2WYkbU7zVoWkfqq1aRf9nExtU0viFMwZ
	x2WtPEFKfbxqHpyCZxQmTFvbscmgIWQ3jMGriUQ5t4FHilqWSOpx685JviLcxVS0zwPn2Syrvtg
	k=
X-Received: by 2002:a67:e7c8:0:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7dbd0222e05mr1008217137.22.1797408249531;
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
X-Received: by 2002:a67:e7c8:0:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7dbd0222e05mr1008209137.22.1797408249124;
        Wed, 16 Dec 2026 00:04:09 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:08 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 17/25] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Wed, 16 Dec 2026 08:03:15 +0000
Message-ID: <20261216080323.19893-18-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXygCWyo6b3MBA
 jgK6X1AtxHegsRnE/7yTm7e10De6HYTMmjza4v6rYs+tSeDe+BzHIsFYJ20UDJaurgBFEg6EBdH
 aIQTfhoGKk3UZbqcm8RHS6I3tGiNeMlvakoTeYE/+zAM1DnVyJjIX7f5qOUwgPJgQesT0chwQie
 omjQ9SURTxKeSeyvDj4lnDAILt6oZM9M5oBaH3UbIp+MLdcL/f9rA0ttJeKY3JbQO4Nq79WANzk
 a46wNmSPn8l6Rf/1r8eRUP8eqq+Z5uymM7SZIXCHPG3cMjKWpIgfEOP0sWPzjdr3DnFbZgtDZ20
 xGc9wzEwUTemzBx4K2uQlz+EsMjaCFhtMLQYz1UKxQWj9T4rg5Q4sXjq+y3vlchhMg2q/xBCIbS
 sukkQFtEx6t8TnHe7/NtkT92qRSs6xeIFljq5kumBga2n2eDLQEgl2tObGRJ1HuEQ88SQwFSbbc
 CvhXwWFB5qJG6ZLVp+g==
X-Proofpoint-ORIG-GUID: gos2guy2v3mek8yC0DC04_9ZsniDpiNn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXye8bA2Nh2wA+
 i2FgpZ3U+xwYGRfd2n0CdwVPNyUsKOg7toS+pR6HGuePID2wqjJzYvUQEmYyhRFRNQdHqibFePV
 E46kTVDzzK/ZXa7PL/d4IiKwD05u070=
X-Proofpoint-GUID: gos2guy2v3mek8yC0DC04_9ZsniDpiNn
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2245fa cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=tGMcDJELFufbX9-zSLsA:9 a=o1xkdb1NAhiiM49bd1HK:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add topology mixer controls for the operation mode and the per-speaker
R0/T0 pairs, so userspace can run a calibration and restore its result.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/uapi/sound/snd_ar_tokens.h |  2 +
 sound/soc/qcom/qdsp6/topology.c    | 85 ++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)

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
index 3b5485d0f53a..38f1bfd751a0 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1474,6 +1474,56 @@ static int audioreach_put_vol_ctrl_audio_mixer(struct snd_kcontrol *kcontrol,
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
@@ -1514,6 +1564,7 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 {
 	struct snd_ar_control *scontrol;
 	struct soc_mixer_control *sm;
+	struct soc_enum *se;
 	struct snd_soc_dobj *dobj;
 	int ret = 0;
 
@@ -1525,14 +1576,38 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 
 	switch (le32_to_cpu(hdr->ops.get)) {
 	case SND_SOC_AR_TPLG_FE_BE_GRAPH_CTL_MIX:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		ret = audioreach_control_load_mix(scomp, scontrol, kc, hdr);
 		break;
 	case SND_SOC_AR_TPLG_VOL_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
+		sm = (struct soc_mixer_control *)kc->private_value;
+		dobj = &sm->dobj;
+		break;
+	case SND_SOC_AR_TPLG_SP_R0T0_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_MIXER)
+			goto type_mismatch;
 		sm = (struct soc_mixer_control *)kc->private_value;
 		dobj = &sm->dobj;
 		break;
+	case SND_SOC_AR_TPLG_SP_OP_MODE_CTL:
+		if (le32_to_cpu(hdr->type) != SND_SOC_TPLG_TYPE_ENUM)
+			goto type_mismatch;
+		se = (struct soc_enum *)kc->private_value;
+		dobj = &se->dobj;
+		/*
+		 * Read-only status: enter Calibration via the
+		 * "Speaker Protection Calibrate" trigger instead, so a stale
+		 * alsactl state file cannot flip the DSP into Calibration.
+		 */
+		kc->access = SNDRV_CTL_ELEM_ACCESS_READ |
+			     SNDRV_CTL_ELEM_ACCESS_VOLATILE;
+		kc->put = NULL;
+		break;
 	default:
 		dev_warn(scomp->dev, "control type not supported %d:%d:%d\n",
 			 hdr->ops.get, hdr->ops.put, hdr->ops.info);
@@ -1542,6 +1617,12 @@ static int audioreach_control_load(struct snd_soc_component *scomp, int index,
 
 	dobj->private = scontrol;
 	return ret;
+
+type_mismatch:
+	dev_warn(scomp->dev, "control ops id %d does not match tplg type %d\n",
+		 le32_to_cpu(hdr->ops.get), le32_to_cpu(hdr->type));
+	kfree(scontrol);
+	return -EINVAL;
 }
 
 static int audioreach_control_unload(struct snd_soc_component *scomp,
@@ -1559,6 +1640,10 @@ static const struct snd_soc_tplg_kcontrol_ops audioreach_io_ops[] = {
 		audioreach_put_audio_mixer, snd_soc_info_volsw},
 	{SND_SOC_AR_TPLG_VOL_CTL, audioreach_get_vol_ctrl_audio_mixer,
 		audioreach_put_vol_ctrl_audio_mixer, snd_soc_info_volsw},
+	{SND_SOC_AR_TPLG_SP_OP_MODE_CTL, audioreach_get_sp_op_mode,
+		NULL, snd_soc_info_enum_double},
+	{SND_SOC_AR_TPLG_SP_R0T0_CTL, audioreach_get_sp_r0t0,
+		audioreach_put_sp_r0t0, audioreach_info_sp_r0t0},
 };
 
 static const struct snd_soc_tplg_ops audioreach_tplg_ops = {
-- 
2.53.0

