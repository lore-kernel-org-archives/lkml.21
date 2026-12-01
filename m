Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129313;
	b=IFEIm6tdz7ldI3YoJqDcdSilT4PX9PZKWoaIHs5u//p8iE48z5aZSPvqaYr1JhgaWEde
	 GGCM/9ojTYkNnuTUZTW4PcRpTPQkqjEwCoZwWzVPnoOk0KYgd85dg9y3g3ZKfXF547/Bl
	 uZDGR6+uC1CL4gzPhzKClqgve74wAM1msPSJLyockaZLUlsTFu9A1c1ilcq3BYmA5chYc
	 TpF7HOSuqFBe1W7wcUGWDZ7vuhCm9NT3UDK0lxxh6ZXq7zQa89SCaNfh5iD6AGnX8Cywr
	 b8ZzNmdq2hJKoNEzysJtVQkGZKdTlHA+fGwO50ZxVHnXeRGT2etGy42san9Cvv6+hcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129313;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
	b=gU1sxwyAVU3eR/II4SQlnLHT/HEI6nBesdB1zuaKzns6tmj3JWaE65axrFvrhxAF4EPN
	 mleH3VKjvqxgdNSYbZpHPj/Djn9JifPxTWmLEYumB/n8nKIRI7LAH071zm5Qq7hsPlHTN
	 atlMCmtLT8kuxu+5FyA2LYxUoYs7/1xNIYlkeS2n9LjU9Y/D+PLnNS3EUgvWqTVOU+IVR
	 JQPONr9ll1tyaPGdnp9ApcsphsTAjmGfcUCZPZXkquOyAyzcGK5Jp86lx9zJExMmC2n53
	 0IGZXz9wj1na8ke9gtOFtDzVlxXMkxwyEhYMYVdW09hUQ9IbE9+uKJV/dbr0w69ItHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZCcUDfE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2440C606BBC2
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2440C606BBC2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EGJcqro5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iZCcUDfE
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQaXT1379127
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:48:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=QwUOiNs7yLe
	HGaqrTVWxGp4yINu76FhTSOHEzS1iazs=; b=EGJcqro5iFZm0LXv7sD0WNqbm8O
	omg5YRxknNSRvbqJoy3nV8pWx9UmGt8/0qYSBe/WWclkLC3SZkHxffMqJaaVHl7G
	9M7bqHfdWVbj8tfnG3nZxwS3ihi87WEgB5Wi2gsXbvKlhHe+C1DFM4cDIT7LpMhO
	ve0NkQq5v59HdQetN3hHyITI/gKF59uLtjevXjozd8hFWqMujOwsUOHQ1rmnxFoq
	AA4DhLCnyQ1nfhJuu1DHKQLOE1uHSPCtawjwNN42Fu5jqzF+0zjk2bRfXQF1Txtz
	qkHYfcX36n9DE3GN7HUiKrEJalcfTfYvKNFzqt3eX3TmjgNiQnCTKx8xFtQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbmv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:48:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d846fd50aso139356011cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129310; x=1796734110; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=iZCcUDfE6W43t5iib0EsqwH3tCYdRTRO7zYEUZYdXufVq39AK0jrRkVL6eF9Bf7ZLq
         FjTue2G/+ClU9WIpHtdYgesvweH031vWipZI48fBjHlYu+T7Nhk0EuLb8bqH3qHVMJSe
         crvVgyCEqNFFM7k6fmdnQi4JPw9dnNB148s2oUFx16Fm7c0T5R5WwSeoJuvJ3ylrqgr6
         TJXOOymUdwIt9SAcACIHs9R0OdsOhcJnYH38LhLy1kjwSNFmO5/moOvVKkfL0gbhAp/n
         OaXdhIslRe5+v4LjgpJSUm0kLTegbE7EC0bkb24etprySlHzeuUeAI8q/IrcNOZuLUMS
         tNtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129310; x=1796734110;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QwUOiNs7yLeHGaqrTVWxGp4yINu76FhTSOHEzS1iazs=;
        b=ipx5xkE1DAIW7Rv0w3U47r3bir2xZkMJeYnMheJlKxN/7nYY0KAsIskBySiG++ipjS
         TXG/rIlJKDGyy8vVzb9D5BXv4VUmbzwjNtEOF2K57XpbSreI+2a1MzhfJKOhNDhAGMyY
         74y0xWIXk+jLLqHUV0EmpjYODPkyZwAWoqemRpGDOFAVOYUUigncjcIWaPgmgWnQ/zSb
         C8+mI/cEMCpx2vnFtbigR72NQY2e+4SrjVjBuQDH4qFUQX9xuXexAWxJ6IqIRUzHntgL
         +RMCa3YyIvkxi0+EOAoE4uJ2g53T0lYkGBeBj1U1OZOftYn8Au7iTF9V7emMv0NG6mBL
         byZg==
X-Forwarded-Encrypted: i=1; AL+hErEwlld6pDAWTDCmQg5sQFClkPk10l/TYG3Gx3fUcyutIVOGoIyWSsxKbdtYqINoyxckvjnoB/9EgclGFI4=@vger.kernel.org
X-Gm-Message-State: APuU4Z99swBnjqrYesJMcb/buNjLZnlkNQw/cdMZqc2cCpHRA8poe+vQ
	OHWyD6/NiYdfdCLt6x5G+rJo913R+bh375KtDbyl4253bQ0fLBQ6yNSwCpmoprAUQSR2TvbWxZP
	QgdXzN6QCZ8ZNRaSyjEjAyZVsjv1Cbr5Q8dULa/5cJaQ3XqYGiP0BETn/ZWKsiEwQsDA=
X-Gm-Gg: AZFdTZdNv1OUdozcUPEGen+7Ifh6Do3oL+nKN5oJ8ODjFVB6ApYfGcxBJXlVKGqEfp9
	UHmnkvfe/nnGr/CBmQFhihr6zv5H7mLjQhQFgDKpNDdaIVj16F9AFWlXpQgESoZ0uA/vT1UO2fX
	w7f0CgEMxyWu5DoJU+JzF2NlGhaP2wU9QqtDCeqQNPh5iYRFsmhBbQckFgYoZrT0pf96upgsAJF
	Z+tpOT6HLXN9JMN0pOlx8+hsVOkFHtTS9fX74ayDu3EtePI19YrNIlRr90+1Bq3+llJ5uNhWY8l
	rvUWGoFxLZOK8tuocQLzUg9Ak/XF7MwlXfdyAkVXgY8mlBogD3ChuOQ3xhol5ktFUHHzZweEXRk
	LRPxts9hHgyaToSaiOmyO8SUqloghsrvGVUbcSSTWjdXwkHpNs0sNj0OarWXmcXnY
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id af79cd13be357-949bac8557bmr6092027485a.79.1796129310342;
        Tue, 01 Dec 2026 04:48:30 -0800 (PST)
X-Received: by 2002:a05:620a:649a:b0:949:752d:31e6 with SMTP id af79cd13be357-949bac8557bmr6092021385a.79.1796129309826;
        Tue, 01 Dec 2026 04:48:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:29 -0800 (PST)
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
Subject: [PATCH v4 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Date: Tue,  1 Dec 2026 12:47:45 +0000
Message-ID: <20261201124753.196748-17-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec21f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=z7hZsS5TAAAA:8 a=U_FWf4IRJOzsE_kR7ycA:9 a=dawVfQjAaf238kedN5IG:22
 a=Qe1wxHrAD-1Q-kOd8w1m:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXyLeb81UoSz39
 vvc8pF2A84w7j92jD6uXXnxTQzb1XIPWrKoWLgprh5m+c7RuMTix07shQ0W6RBvc2lKu4DXvjSk
 /E2nK9m9/G/pOVi+3BNH0W3bYub0yJ4=
X-Proofpoint-GUID: JuGOONha-UYYAjuzgbD1p1vUi8voTM7w
X-Proofpoint-ORIG-GUID: JuGOONha-UYYAjuzgbD1p1vUi8voTM7w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX73bmrNM2JYek
 eluzP0b+f+37IRPR65bYTqa0je2hY+T16hld2g3Nm3ONLoOz4+6JEIUK3upRdXyh/Jn11PovZIn
 4rhTPC9vpQn+0DBRTtnVPyq6QTr2ln3BnSimZYphPTtD1ymVWo5WkZIwQoIKaO9Rd+HXil8S2Pf
 49k5opqOf5yJ/ux5JlDwwi3skoyfjjUIUFrnQDcrhTr8wAxHDO8znp4bbSWj3eMbHRgMJmtXZRM
 a7QEIS6ctpEAC8ORnevkyDbfpYlEgkOqB9znqU7pHXHDxVqMnGmSBJWFzqwxGiO7/MmngQzmAIQ
 RzsUJ1zCW25+qcgvcfZUuQynMZ4gXYcHyHkP7aN2bVRR6kXehhJBbRTVIBbseEzh+lMPDLNS8sT
 sOn2mwmfxxLspXyghfAjAmK1QEeTOeN9aWxKHTAetGLZimq5r0qDR2VuBzm6oN+gXmm1iVND5b8
 MzqU9AKlob1+fx4twlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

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

