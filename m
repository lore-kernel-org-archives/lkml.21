Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383916;
	b=tcACwnMWdsoKdpQmRUuLuVHNMU6+cokix+2qI+1ynPra4IEYQyNpguuOzjCVwhKwCNCs
	 2ScCiXoW4gkNxmos0XD3KyEaBwDxMj5UbUFX79FaFoqO6Y2hKClLuArhrEO+M+evrs5Wd
	 3tMQjkvynO1aaHBl+n9i/CPtFh4HzVhDu4i+DzPPgrujMlhqAKEwD7/It1uccL9SrLifB
	 IgZf031iSaE8zmokP26RG9psWcVOg0AbM85s5RIbZ5kYcWwa6Ja96J2A0b7sSMiRRjsJL
	 fildIEVCa6aSm2c6g/d0//ildvQ1hssc2QBV3IQMkSr1VHjiGB8f3QLjIqweThhHFvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383916;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
	b=y3TtEoUvgO/BQWX55UpThy0XJUP5sybLmgNMT8Bi8zshh1+EQmrhSLuqjm5yXq5WOmer
	 fTM4+H3TOx8lQLBKLqIbLImziw4m0WFSwX0DOSFX32vcmToqH6FG84DhxT8eC+/2eb/FL
	 /x+QIK+a/3aSxB5WztEtzCRNrwpHrSkxQoc8R8XbqriiPdpevEe9Gt34F8hduf/5BjQpx
	 wo9Ub2kGpnRP55vytz/z04Qb3RyvrHHX2Ya6qt0xIU2OM6URIxSBCjDZ5jWiQ55NzNldB
	 NURJDdPJx8pjq8UTnoj/zd1hSLGU8FJv4siQJVs1mYcvyMDsYwjwq2bjCebaQy/f+Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hIVv/0XP";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz7uc2wH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47998606C5BB
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47998606C5BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hIVv/0XP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Oz7uc2wH
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ8YG2472508
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=itZTiAPfNQT
	kSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=; b=hIVv/0XP+cCculzcSqdCrtKvRrN
	DYVyPXDQZd63TG38RYVkglAupa9RLgkUxry71bg4IqiBEiX+dH+NIMnud0ONY04p
	l4mABoAKUCDUPmA+iGq5N888KRoBrrHOpPso8+9exVpqFHLY9rzwx9d9OTgI2liY
	aBZKTedQDFzHJGgN3Bb669Vm16mcFccZCUAf9Q4eMrVtp8SA2vwjC+94AgCOuLu8
	CyhXoOvl4lNdLl9TqVV0o7OZOOVeX7+jPfquJrfbdMLvLxeuJnF3RiEqlLOCg4nG
	zN7BO4fAB93WFVSwFX4vqDQox6sZ0NC6vaCs9xVeuFcUZvLohoAxf7OeBzA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xs495-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:55 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2ec691518so1611155137.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383915; x=1796988715; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=Oz7uc2wHqV2R+FSryINnxON6UZZh54Kln0uWA8epjZ17hMC51Jjg5HjH91QhdXLL2W
         6wv57HE663WFXrwx4doh7tDleggtMgCzObEryjhff4jiTX7wG68pvET0tg4beG4ezsCo
         hq8vEN0v0nYnoIydpjxAiOFkP/TJt65DvFKH7YBurSIfVE6EXMSYkHAsABl6QcRL20wp
         nkaORU8syAwALS8AgMLPTzRrKmeN5aSt6v08KWbZNx88+2RJFtw6UmDdQlYBG6pzn4B8
         KCH8ycr/ncytDCKefBY1BHatwSAsTvnIVuqqcITfpO9ShnbG+SlOjOK2C00lHrO50ms2
         KjNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383915; x=1796988715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=itZTiAPfNQTkSPt/1RyR7QS/NDn9F+sEqZ3vIEoscDw=;
        b=zsX+elbK8lZSJ/LxEE/ZD21iZ72Kf6+sPeBWVbKvMJxvOeaK9t6HAQivUL+g/rqDhD
         bIQcq52/+/+XFV+p9J0B7ji/jzbLpwal5qxyX+H0m05TqD9+Ikh0YW/bDZx1WI6KCYX2
         Q89XyeqpQx0ymuNsTBH6jAd1ILLJFpRfgJfzpr+ixv4DCWpTn/A9+d8rCs4Ul3pENuX1
         wOA2wZ7ltb91gJNw8izS8qsYcrdF/MqMeiuiRbPDgQD9qW/NQ+2l3YE5ElkTpAIg0fXE
         KFPCVAKxmdDtqQ2/2KLqMxz2OECXlIKCDIXwkz+INBq9x9jJRrerCVQCkh0wb4IOa0jT
         2J9g==
X-Forwarded-Encrypted: i=1; AL+hErEhu6GwtCd1toAdVr9vm4Dw/+FmNDAyVGIzt8VMD8Z7HiClkcyYZXorSiyIOrWA9Fn0DXBpE4FltkhEQ5Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X0AYiCxzQPmpxJi52y8uPSBXpA7/E+txcah4ZET+0b4khxOBf
	KJYqdNgi2YEDyUpYv1kcPzO/QjSBqhfpoP+F/BaVOH318XQ1tF8+Ickm52K/mtrPorAXtcZ9dQ0
	TBckKFhLT67sPMxgn6lP411mKyC+7JlUYyJ/fA4IoKoIS2cfPcV/EDMEoMreFBs5RT/8=
X-Gm-Gg: AZFdTZdcrXkhM1jpgZ9KFLPTCoH9Jl47agITgt0q1/cMWuhWU1POnYpev31btrR0IC+
	7n/C1VzMPmcRw2PLFZMoFdyQujPAZXw+31+gz+fnLrNifR2XXHGrHyfqIYES0PXV1+0QjGnvgny
	EKSxv3eaco8MnBsmGVgxNyB+Cs2OIN3C3IUdHxVzv6k242ExIHkyE8ihRbXAq+QZEucM6ddCaBL
	A+MfTAwY78r+f2WyF/qFCV88I7Gt5nEYm23hVKPM+IBu48m0TbGWGsNPMHVWoPn4Q0OALLWrwSz
	Ee1UganR7PkqsJlzciTuISIp78lyxGrHbDBvLuxiI7sbSQ5Xd1mUs66TG6MjF1BuPJL6gCljRuK
	xhHl0IIVu1zFr2rnzvvab1DZB+MxJevTm2ssJLgytXKzIEDIq2zQCppZ76h0bjNvy
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id ada2fe7eead31-7dad698cd13mr3467736137.7.1796383914602;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
X-Received: by 2002:a67:e709:0:b0:7b1:3ecd:3d8d with SMTP id ada2fe7eead31-7dad698cd13mr3467688137.7.1796383914050;
        Fri, 04 Dec 2026 03:31:54 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:53 -0800 (PST)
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
Subject: [PATCH v5 21/24] ASoC: qcom: x1e80100: register WSA speaker thermal zones for speaker protection
Date: Fri,  4 Dec 2026 11:30:57 +0000
Message-ID: <20261204113101.1141644-22-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b12a4ab cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=BeOsmZ0ll0ga6f6xTaIA:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-ORIG-GUID: 0_R538SRvP8fZFBq-shAQI3F4Gtqf_S3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX6/TlyDYTYbOV
 BqG+KuUJC2CvF0ptLdFL0ipKL6d+TvIcfO9l2/j0jE4eBCB6Qnrh76GTq8mEnB9GZoenTUZkqhM
 VlbfXr9smD4WNp5tGtCfBettKPRcD7FdXoGUMGWmey3DuoTokgq5H9vzN1/opaUKvGu8ZvT3SsC
 cqGyIA1x9y0New/aNyevaPrkSjx8MfHGPaAlkyujWu5LirTrgWspsTZ7g0iKbccfPrRHKQm6wCh
 0YotAIraM1mqFNj4UpaUvQ33llgw2zuWDH0npb3d/RXvVbEPu28UZbxUzS9+MuGpVq3Y4fjDu2H
 tU32opMgqgtDdAxwMy4QdDJpu0x9q8gsDauisG4cv5XhuwsFp8T6om+Z10jNHwElh6rwUyyWbgP
 VYCxyiVJzV5hveAlg3ZxhbG8ZT6I3Ahb2tIx0nRGfD1NnIoGLfHL1GD5S+8Llj34cPyFKC4sm/R
 PlooZk7GBD2qtVAR9Nw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXxs0mW989xFuo
 lD+2Cz2QEl//aymNA5fkmPw2K7EZwT81kCEZ5m7PapZ73hxhYNrqzc3bRyB2aRshVszER8vMH8u
 YtHBs/8wLN9CJDb1XpCSV3hZi7Vn3i4=
X-Proofpoint-GUID: 0_R538SRvP8fZFBq-shAQI3F4Gtqf_S3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040044

Look up the thermal zone of each WSA884x VI DAI on the WSA Playback
link, in DT order, and register them with
audioreach_sp_register_speaker_map() for the "Speaker Protection T0"
control. A missing zone is logged and leaves its slot reading 0. The
map is cleared when the link is torn down.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/qcom/qdsp6/audioreach.c | 13 +++----
 sound/soc/qcom/x1e80100.c         | 62 ++++++++++++++++++++++++++++++-
 2 files changed, 67 insertions(+), 8 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index 166ce59347f8..cf30c18fa25f 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -1731,7 +1731,6 @@ void audioreach_vi_calibration_event(struct device *dev,
 		sp_vi_r0.state = SP_VI_CALI_RUNNING;
 		sp_vi_r0.num_ch = 0;
 		memset(sp_vi_r0.r0_cali_q24, 0, sizeof(sp_vi_r0.r0_cali_q24));
-		memset(sp_vi_r0.last_state, 0, sizeof(sp_vi_r0.last_state));
 	}
 
 	for (i = 0; i < num_ch; i++) {
@@ -1806,9 +1805,6 @@ void audioreach_vi_calibration_abort(struct device *dev)
 {
 	unsigned int i;
 
-	/* Back to Normal before anything else, so a racing trigger is clean */
-	audioreach_sp_finish_calibration();
-
 	guard(mutex)(&sp_vi_r0_lock);
 
 	if (!sp_vi_r0.armed)
@@ -1838,14 +1834,17 @@ void audioreach_vi_calibration_abort(struct device *dev)
 	}
 
 	dev_info(dev, "VI calibration aborted: graph stopped before the DSP finished\n");
+
+	/* Edge-triggered: the mode auto-returns to Normal on abort too. */
+	audioreach_sp_finish_calibration();
 }
 EXPORT_SYMBOL_GPL(audioreach_vi_calibration_abort);
 
 static int audioreach_speaker_protection(struct q6apm_graph *graph,
-					 const struct audioreach_module *module,
-					 u32 mode)
+					 const struct audioreach_module *module)
 {
-	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE, mode);
+	return audioreach_send_u32_param(graph, module, PARAM_ID_SP_OP_MODE,
+					 READ_ONCE(sp_operation_mode));
 }
 
 static int audioreach_register_events(struct q6apm_graph *graph,
diff --git a/sound/soc/qcom/x1e80100.c b/sound/soc/qcom/x1e80100.c
index 745975574658..938d444f0e4b 100644
--- a/sound/soc/qcom/x1e80100.c
+++ b/sound/soc/qcom/x1e80100.c
@@ -6,6 +6,7 @@
 #include <linux/platform_device.h>
 #include <linux/soundwire/sdw.h>
 #include <linux/spinlock.h>
+#include <linux/thermal.h>
 #include <sound/pcm.h>
 #include <sound/pcm_params.h>
 #include <sound/jack.h>
@@ -13,6 +14,7 @@
 #include <sound/soc-dapm.h>
 
 #include "common.h"
+#include "qdsp6/audioreach.h"
 #include "qdsp6/q6afe.h"
 #include "qdsp6/q6dsp-common.h"
 #include "sdw.h"
@@ -162,16 +164,63 @@ static int x1e80100_add_wsa_chmap_ctls(struct snd_soc_pcm_runtime *rtd,
 	return 0;
 }
 
+/*
+ * Register the thermal zones of the link's wsa884x VI DAIs, in DT order,
+ * which is the VI channel order.
+ */
+static void x1e80100_register_sp_speakers(struct snd_soc_pcm_runtime *rtd)
+{
+	struct thermal_zone_device *tzs[MAX_SP_VI_SPEAKERS];
+	struct snd_soc_dai *codec_dai;
+	unsigned int num = 0;
+	int i;
+
+	for_each_rtd_codec_dais(rtd, i, codec_dai) {
+		struct snd_soc_component *component = codec_dai->component;
+		struct thermal_zone_device *tz;
+		struct sdw_slave *slave;
+		char tz_name[THERMAL_NAME_LENGTH];
+
+		if (strcmp(codec_dai->name, "VI"))
+			continue;
+		if (!component || !component->dev)
+			continue;
+		if (num >= ARRAY_SIZE(tzs))
+			break;
+
+		/* The name wsa884x registers its thermal zone under */
+		slave = dev_to_sdw_dev(component->dev);
+		scnprintf(tz_name, sizeof(tz_name), "wsa-%d-%u",
+			  slave->bus->id, slave->id.unique_id);
+		tz = thermal_zone_get_zone_by_name(tz_name);
+		if (IS_ERR(tz)) {
+			dev_warn(rtd->dev,
+				 "no thermal zone '%s' for %s (%ld); SP T0 kcontrol will read 0 for this slot\n",
+				 tz_name, dev_name(component->dev),
+				 PTR_ERR(tz));
+			tz = NULL;
+		}
+		tzs[num++] = tz;
+	}
+
+	/* Also drops the zones of a previous bind when none are found */
+	audioreach_sp_register_speaker_map(tzs, num);
+}
+
 static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 {
 	struct x1e80100_snd_data *data = snd_soc_card_get_drvdata(rtd->card);
 	struct snd_soc_dai *cpu_dai = snd_soc_rtd_to_cpu(rtd, 0);
 	struct snd_soc_card *card = rtd->card;
 	struct snd_soc_jack *dp_jack = NULL;
+	bool register_sp = false;
 	int dp_pcm_id = 0;
+	int ret;
 
 	switch (cpu_dai->id) {
 	case WSA_CODEC_DMA_RX_0:
+		register_sp = true;
+		fallthrough;
 	case WSA_CODEC_DMA_RX_1:
 		/*
 		 * Set limit of -3 dB on Digital Volume and 0 dB on PA Volume
@@ -204,7 +253,15 @@ static int x1e80100_snd_init(struct snd_soc_pcm_runtime *rtd)
 	if (dp_jack)
 		return qcom_snd_dp_jack_setup(rtd, dp_jack, dp_pcm_id);
 
-	return qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	ret = qcom_snd_wcd_jack_setup(rtd, &data->jack, &data->jack_setup);
+	if (ret)
+		return ret;
+
+	/* Only register once init cannot fail further, so snd_exit runs */
+	if (register_sp)
+		x1e80100_register_sp_speakers(rtd);
+
+	return 0;
 }
 
 static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
@@ -220,6 +277,9 @@ static void x1e80100_snd_exit(struct snd_soc_pcm_runtime *rtd)
 		break;
 	}
 
+	if (cpu_dai->id == WSA_CODEC_DMA_RX_0)
+		audioreach_sp_register_speaker_map(NULL, 0);
+
 	qcom_snd_headset_jack_cleanup(rtd);
 	data->jack_setup = false;
 }
-- 
2.53.0

