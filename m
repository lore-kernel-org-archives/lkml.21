Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408255;
	b=Tkl7foBG5tbi+GPDa+BdZvZz38FLY5xZbhXA50Hvi4JkGoKRs2GeORF2epBUfRci1ouz
	 u+ZGr9ZmDo9fUcH7I/ExU2tJTBx35r9tbIZqPjNHnIuMU1Q+xKhtcl5Gtu53J+ti0576R
	 LuqjeKfPWEHpwJPwJsFgjEwHw7oIe7v8Byqg60cwapsOBoYYaJtkXZ8oPaEF739UEL/db
	 7axtCnGUP6vHFwZhTj3WfIoinr45TsZaH0IdOHmYkXKkawtYPfoz/6AMhPFvMVTj7qH5f
	 N4t/y53/3yIjhqqb6tYXzjLoa8fGGBxl7TGqoNLu/sal5iY1pOFLdsJrLVkSXFiYk7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=c85VdtAT4hcXEK3QGZohsKo9MhyKQPBukbdcwSZoYv8=;
	b=hTmAqAmWNyRz0fefdSUTHlFR4Dl0KEmGRyfHSxZmWhSkzjh2NC4loP9+IzmMjfXWgTTR
	 XZ6vJDGmqceku1hTrS0qVHZy/tPFuXGEgn4krmRReDnXt1TtegNvNUso33PN/V5zzMBCW
	 Ml5BOLyEn8Dm+bw8BAvfdU4ydK8XCXrHjRE6TTAX6KJIkIb2JEZbSwXaT99lGW57YfPQI
	 sq39VR7MjnGT8ZCAEUNlQKfH7g7BAYW+xnDGmVLryIWBWXlYEsJHR3r/Za/cosJykjezR
	 2pDkiESVFOipT3x7ZezWDCtv670Z+LMfE2IustRZUfPfZHss84L9cHFz3bOnSS5d2Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGs39b2c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a+tBSH9k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D51560A5BFC
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D51560A5BFC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oGs39b2c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a+tBSH9k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7pQKV056176
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=c85VdtAT4hc
	XEK3QGZohsKo9MhyKQPBukbdcwSZoYv8=; b=oGs39b2c9m6boK73EklsOUjt4X6
	j3Uy++6zsir9LdXCHgxfe3T3c+WdiDamlYXvxv0UHWXg6PJHKn7Q3LS7k1I9Op4Z
	ODmht2KpSVxtvuYkhwMDMu51qfuruf/ru0uEKQofynYqXqfTHyJcBwjBhAWND/iD
	t9UfI4bKFGQnD9KsZZAMk1ZAFLjIhCHliOeScTJeKTE588yVrr4DuFnZURqx+vWT
	oIL4i8pesCJYbWcPMZFmQWMalnfD0Vdp0D840/7VwHBTnm4qBtvhJHFWoaGHuhKy
	+rq8J9yNGZoxaGs3LFx6Gy31epYPJoMAWIfj14SlWf0x4SomSys53/ySoBA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5agae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:04:14 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1185423137.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408253; x=1798013053; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c85VdtAT4hcXEK3QGZohsKo9MhyKQPBukbdcwSZoYv8=;
        b=a+tBSH9kp1ttzdJ5kcfHIIoJzDG+cVUk1EAwnlDljdNBbKsA24/L4Xxub9dn4RsHhC
         HV8fdikSGoWOOf9L6LuRurNUo+l/17Dl0ztLoMLYV6amUwDI+t07dWAy8VLIZTj8YLm6
         I0URlheMT6fo1XvqOcl0/yPu9hvH+d0JzyTBFZ0iTtDf/7jgzSFaFW4pHYYpjORw6LPx
         13m6/OxK1mokX95ddUnZQnqjt8DBWiFsxJvejrtgKn3TKtcnzm8QWumPjnIp3PJla/LF
         3O2vTfwxwoaYzsYIsIllTWah1I31NZbqU0JTAiKVEY4xjFEKDMPFv/ZP+VvXpi1Ikv5n
         pLBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408253; x=1798013053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c85VdtAT4hcXEK3QGZohsKo9MhyKQPBukbdcwSZoYv8=;
        b=M2fTxA13ttBP4GSQSwu2Z7HPDW0YUbfHbE22dUnXzP8rs4Z2ZK5cFxpDDVrfPB9eA0
         XlWer0zCPTtvJWaZjwYbenV4DjGvqUMCRYEWJnV4vh1KfEH4rDmhoBXuzk+CdQfLIDCs
         dIU26s1ITwnAPzKhe3/3YWlrWDWp0iqrfgtK8E0aNNJAfxed1DD+lcWJJT8XIKvlf890
         QrebSws7pXmbGuApXrDa9JxwDoabmXgBK8YqBooRfnmxweVKacArriyV80/PufUFcHUX
         Bq97qriz28yqf1YkVlDWVPd4Pcf7XXgfkZs4v9A7eEFsgb5nGdfNPzpDU37tM8bvi3L4
         m4wA==
X-Forwarded-Encrypted: i=1; AL+hErFEoiMu1Ae6LhK9VOuKnbZwrrNSp8cVoGGUlxHvCzAlNDXcqPgwOnDzGXUJc0uj3Cfc46OPTdA0NznClwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdkKvPxhxjs5sKRhFVF6BhK90BhkTXsuCHnbxJ5jJWFFKvYigZ
	qtAYXMx28ONqK9LPb4YL9xSW5Vh/XqL8Eh/vhyr2387mhxrnyH+4xT31jPhERXxnsw829VSCTLU
	XhBRhjM7MjEMTs7V8cf05LM6Dw41K/bLBmN6AnGDbO+3hCmr1t0k+3DkL/TuHxOC1c/k=
X-Gm-Gg: AZFdTZeLchKkbQhRgNr6yMLeHdq1ot0YBwYgDQwpOX1z3SoBYSSqWB3V7Vm0ZgqAEud
	Ferl/C5YwggEE11I82PVxDnOhHEWX9FOiPcYkk9VVbxE9gWNlVArZag49ubo5u4lQZAklqI/uF4
	FO+v4RqOd1X3qYwd9hD1BbvKnCWJdC2do/V+eUnQMgO36wGJbJ1Q/wPwRNagYYnJ9nvM+78A3De
	bOsHGCq6ewziAHjF6Pp4Uw3xVaU69XvZhxDJ8cOroOjUIMH+GmBpoKv/zw5Obsek6i0K1Y3kCWJ
	oepgsMJyUqqoZBEV+Q1ipu0wp0osh4XTm7SWrf1B0DknVDiehcuiQaJNVxwlUw6XtSW14nynzGw
	Eswun2DfB+ObquosaZGf6FRXvACzUQr3BCodNUnZ/esi0nYWJcvoAKRJeg7RyEEfopTVCSTK/jh
	0=
X-Received: by 2002:a05:6102:580a:b0:7db:b79a:47e6 with SMTP id ada2fe7eead31-7dbd027d209mr1059714137.11.1797408252926;
        Wed, 16 Dec 2026 00:04:12 -0800 (PST)
X-Received: by 2002:a05:6102:580a:b0:7db:b79a:47e6 with SMTP id ada2fe7eead31-7dbd027d209mr1059710137.11.1797408252530;
        Wed, 16 Dec 2026 00:04:12 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:04:11 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        kernel test robot <lkp@intel.com>
Subject: [PATCH v6 19/25] ASoC: qcom: audioreach: add live speaker temperature (T0) readback
Date: Wed, 16 Dec 2026 08:03:17 +0000
Message-ID: <20261216080323.19893-20-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX6UkY29vD05aL
 8zsNAHuBFG89rVAV/j5s6IzeKQbcMmRiNpCRo62DoH8GQHcXAn85UANq8bV474oQdhQxRhVwZSz
 UsOHPDrm+upBijLkDtBCp23bM8mkDr4=
X-Proofpoint-GUID: sH9fHD7XzXC1LioyuOq5MjvT9uh6-yf4
X-Proofpoint-ORIG-GUID: sH9fHD7XzXC1LioyuOq5MjvT9uh6-yf4
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b2245fe cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=jt9GbcDmORiCJNAdx5sA:9
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX5QZ6WKps4elj
 J/Lzoq8xx8Ll7q6yg2SCMrMssLtx2AHXaVH35cQGxE3W3ZFQXKig1bLBsqQm1f/e7MIVaKQzp/3
 wxnCl8xSsPFBuVolWiCMh1tvaw1sHmwxPslHILGxHxIJzsbHcliGonOdIAa4GrfU51ddLo1rEuC
 ++7KVcQc+mGoyM0HFLUrV1ckPpxw+huiRtFM42lcCLxKIV2vNC7WK8Edq2h+eZGzcRm1p71Pqur
 4n+yPAD7VKWKHZ0aGbGO1NXHLKexlWkHfjAd2NeG/JT9ThV0+/fEiB2/EMhW9QryOq28UCdKe/F
 5ykOMKDUxm9S9/v/+f9DDIGrfZb/s0ZrhB29WCUUwfva+uPjZCrVDQV4nUdhq6EdhVo2mfwzBiO
 Cl3PMsmb2OVswi3kQQrf0wewx46bM4Hy8QnwJNSEEFrjipIAWxc4AubxIlWo3ksT0pSTt3xq9Z2
 8fB8fLEv0gjv70Ji3WA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

A calibration needs each speaker's die temperature when R0 is measured,
so that the R0/T0 pair given back to the DSP is consistent.

Let the machine driver register the speakers' thermal zones in VI
channel order with audioreach_sp_register_speaker_map(), and expose
their temperatures in Q6 format as a read-only "Speaker Protection T0"
control. Record T0 with R0 when a calibration completes. A slot that
cannot be read reports 0.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611231947.lq10qE2P-lkp@intel.com/
---
 sound/soc/qcom/qdsp6/audioreach.c | 68 ++++++++++++++++++++++++++++++-
 sound/soc/qcom/qdsp6/audioreach.h |  5 +++
 sound/soc/qcom/qdsp6/q6apm-dai.c  |  7 ++++
 sound/soc/qcom/qdsp6/topology.c   | 41 +++++++++++++++++++
 4 files changed, 119 insertions(+), 2 deletions(-)

diff --git a/sound/soc/qcom/qdsp6/audioreach.c b/sound/soc/qcom/qdsp6/audioreach.c
index ce6e807079af..cd572406f63e 100644
--- a/sound/soc/qcom/qdsp6/audioreach.c
+++ b/sound/soc/qcom/qdsp6/audioreach.c
@@ -2,9 +2,11 @@
 // Copyright (c) 2020, Linaro Limited
 
 #include <linux/kernel.h>
+#include <linux/math64.h>
 #include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/soc/qcom/apr.h>
+#include <linux/thermal.h>
 #include <linux/workqueue.h>
 #include <sound/soc.h>
 #include <sound/soc-dai.h>
@@ -46,6 +48,13 @@ struct sp_vi_r0t0_cfg {
 static struct sp_vi_r0t0_cfg sp_vi_r0t0_cfg;
 static DEFINE_MUTEX(sp_vi_r0t0_cfg_lock);
 
+/* Speakers' thermal zones in VI channel order, set by the machine driver */
+static struct {
+	struct thermal_zone_device	*tz[MAX_SP_VI_SPEAKERS];
+	unsigned int			 num;
+} sp_speaker_map;
+static DEFINE_MUTEX(sp_speaker_map_lock);
+
 /* SubGraph Config */
 struct apm_sub_graph_data {
 	struct apm_sub_graph_cfg sub_graph_cfg;
@@ -1644,6 +1653,50 @@ void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count)
 	}
 }
 
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num)
+{
+	unsigned int i;
+
+	if (num > MAX_SP_VI_SPEAKERS)
+		return -EINVAL;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	for (i = 0; i < num; i++)
+		sp_speaker_map.tz[i] = tzs[i];
+	for (; i < MAX_SP_VI_SPEAKERS; i++)
+		sp_speaker_map.tz[i] = NULL;
+	sp_speaker_map.num = num;
+
+	return 0;
+}
+EXPORT_SYMBOL_GPL(audioreach_sp_register_speaker_map);
+
+/* Read each speaker's T0 in Q6 (degC * 64), 0 if its zone cannot be read */
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count)
+{
+	unsigned int i, n;
+
+	guard(mutex)(&sp_speaker_map_lock);
+
+	n = min(count, sp_speaker_map.num);
+	for (i = 0; i < n; i++) {
+		int mdeg;
+
+		if (sp_speaker_map.tz[i] &&
+		    !thermal_zone_get_temp(sp_speaker_map.tz[i], &mdeg))
+			vals[i] = div_s64((s64)mdeg * 64, 1000);
+		else
+			vals[i] = 0;
+	}
+	for (; i < count; i++)
+		vals[i] = 0;
+
+	return n;
+}
+EXPORT_SYMBOL_GPL(audioreach_get_sp_vi_t0);
+
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count)
 {
 	struct sp_vi_r0t0_cfg new = {};
@@ -1709,6 +1762,7 @@ void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch)
 {
+	long t0_live[MAX_SP_VI_SPEAKERS];
 	bool decisive = true;
 	bool success = true;
 	bool finish = false;
@@ -1773,12 +1827,22 @@ void audioreach_vi_calibration_event(struct device *dev,
 				 i, r0_int, r0_frac, sp_vi_r0.r0_cali_q24[i]);
 		}
 
-		/* Only a run where every speaker succeeded gives a usable R0/T0 set */
+		/*
+		 * Only a run where every speaker succeeded gives a usable R0/T0 set.
+		 * The DSP reports only R0, so pair it with the speakers' last T0
+		 * reading; slots without a registered thermal zone keep whatever
+		 * T0 userspace last wrote (or 0 on first boot).
+		 */
 		if (success) {
+			int n = audioreach_get_sp_vi_t0(t0_live, num_ch);
+
 			guard(mutex)(&sp_vi_r0t0_cfg_lock);
 			sp_vi_r0t0_cfg.num_ch = num_ch;
-			for (i = 0; i < num_ch; i++)
+			for (i = 0; i < num_ch; i++) {
 				sp_vi_r0t0_cfg.r0_cali_q24[i] = cali->cali_param[i].r0_cali_q24;
+				if (i < n)
+					sp_vi_r0t0_cfg.t0_cali_q6[i] = (s16)t0_live[i];
+			}
 		}
 
 		dev_info(dev, "VI calibration complete: %s\n", success ? "success" : "failed");
diff --git a/sound/soc/qcom/qdsp6/audioreach.h b/sound/soc/qcom/qdsp6/audioreach.h
index 3204244e8eb3..18dc90b1f4ef 100644
--- a/sound/soc/qcom/qdsp6/audioreach.h
+++ b/sound/soc/qcom/qdsp6/audioreach.h
@@ -9,6 +9,7 @@
 #include "q6dsp-common.h"
 struct q6apm;
 struct q6apm_graph;
+struct thermal_zone_device;
 
 /* Module IDs */
 #define MODULE_ID_WR_SHARED_MEM_EP	0x07001000
@@ -1138,6 +1139,10 @@ u32 audioreach_get_sp_operation_mode(void);
 int audioreach_trigger_sp_calibration(void);
 void audioreach_get_sp_vi_r0t0(long *vals, unsigned int count);
 int audioreach_set_sp_vi_r0t0(struct device *dev, const long *vals, unsigned int count);
+int audioreach_sp_register_speaker_map(struct thermal_zone_device * const *tzs,
+				       unsigned int num);
+int audioreach_get_sp_vi_t0(long *vals, unsigned int count);
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component);
 void audioreach_vi_calibration_event(struct device *dev,
 				     const struct event_id_vi_per_spkr_calibration *cali,
 				     u32 num_ch);
diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index f7ac0b455b2d..c9edcc8c72ad 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -20,6 +20,7 @@
 #include <sound/soc-dapm.h>
 #include <asm/div64.h>
 #include <asm/dma.h>
+#include "audioreach.h"
 #include "q6apm.h"
 #include "q6dsp-common.h"
 
@@ -1328,8 +1329,14 @@ static const struct snd_compress_ops q6apm_dai_compress_ops = {
 	.copy		= q6apm_compr_copy,
 };
 
+static int q6apm_dai_component_probe(struct snd_soc_component *component)
+{
+	return audioreach_add_sp_telemetry_controls(component);
+}
+
 static const struct snd_soc_component_driver q6apm_fe_dai_component = {
 	.name		= DRV_NAME,
+	.probe		= q6apm_dai_component_probe,
 	.open		= q6apm_dai_open,
 	.close		= q6apm_dai_close,
 	.prepare	= q6apm_dai_prepare,
diff --git a/sound/soc/qcom/qdsp6/topology.c b/sound/soc/qcom/qdsp6/topology.c
index 38f1bfd751a0..a5468d1c252f 100644
--- a/sound/soc/qcom/qdsp6/topology.c
+++ b/sound/soc/qcom/qdsp6/topology.c
@@ -1524,6 +1524,47 @@ static int audioreach_put_sp_r0t0(struct snd_kcontrol *kcontrol,
 	return 1;
 }
 
+/* Live T0 per speaker in Q6 (degC * 64), 0 if it cannot be read */
+static int audioreach_info_sp_t0(struct snd_kcontrol *kcontrol,
+				 struct snd_ctl_elem_info *uinfo)
+{
+	uinfo->type = SNDRV_CTL_ELEM_TYPE_INTEGER;
+	uinfo->count = MAX_SP_VI_SPEAKERS;
+	uinfo->value.integer.min = S32_MIN;
+	uinfo->value.integer.max = S32_MAX;
+
+	return 0;
+}
+
+static int audioreach_get_sp_t0(struct snd_kcontrol *kcontrol,
+				struct snd_ctl_elem_value *ucontrol)
+{
+	audioreach_get_sp_vi_t0(ucontrol->value.integer.value,
+				MAX_SP_VI_SPEAKERS);
+
+	return 0;
+}
+
+static const struct snd_kcontrol_new audioreach_sp_telemetry_controls[] = {
+	{
+		.iface	= SNDRV_CTL_ELEM_IFACE_MIXER,
+		.name	= "Speaker Protection T0",
+		.access	= SNDRV_CTL_ELEM_ACCESS_READ |
+			  SNDRV_CTL_ELEM_ACCESS_VOLATILE,
+		.info	= audioreach_info_sp_t0,
+		.get	= audioreach_get_sp_t0,
+	},
+};
+
+/* Kept apart from the topology SP controls, so FEs have them without it */
+int audioreach_add_sp_telemetry_controls(struct snd_soc_component *component)
+{
+	return snd_soc_add_component_controls(component,
+					      audioreach_sp_telemetry_controls,
+					      ARRAY_SIZE(audioreach_sp_telemetry_controls));
+}
+EXPORT_SYMBOL_GPL(audioreach_add_sp_telemetry_controls);
+
 static int audioreach_control_load_mix(struct snd_soc_component *scomp,
 				       struct snd_ar_control *scontrol,
 				       struct snd_kcontrol_new *kc,
-- 
2.53.0

