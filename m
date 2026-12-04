Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383886;
	b=GlVf24gQSFNinKIajtSE+t6JoxACAPLMD+zE07soGzpVnX60cLB9BxGQageDqfHxe+0q
	 WFDwc6diEYqiYAgEYbKhOI3KazOTtqXwOCoroF946aj6rLp4wCkUy3rm+dENvaiKwWloe
	 FukJd2RuzCBK8SKUArDD3Vh4w0Dya5EMgSKfyJMm3ZAVuFcDM6MSZucta1HIYiuLBlBcP
	 MhgGChly60HVsa6Dn0TShQPCKw0SEv+Nu+AuM8R1popfC6RirAKwSDV6X+MBwsUTr2dqc
	 x7Vop2/NHYmH9lBzLdmmEzDHo2siC/e4Y9QarlJj7/qBhmNl1I2RgCzEQPi4RNrnlvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383886;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
	b=qnwASGZsr6/O7mmNyGWBZmwp8mdsmccJduatE5KxGBedxXhsqd945mJtd+6w/ouU6yr2
	 0nQlGDxGGZdR8Ba0hBL+SelHqzDPJ5nSXZH83tor9sL41h/2KLteTCp04qwCr5r2r+5So
	 //JRFiukj0kYnoikVPZs74x6LXBUt1r68GmfbKBLGEsebKDOomFIWPqyOocgffBjYHtMm
	 pBW8KlX4Pi9jSDvbVw82hctAPbWtjV8ow4KAVGaD/WVTDRm81c9q1yigeoePaKwzc8y/r
	 Ok5bZ6nP69wpDWhouA/09o7tVYKejKMMIptNLXRDoC/B3oye6OZDg5EtczqzG+w0afw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eg1wKWbg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50525606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:31:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50525606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwFv4fjf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eg1wKWbg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJ2Ds242563
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 11:31:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=BwFv4fjfVzlW+b8mmcEz5LCR0T6
	rxXzBPdeHk2AVOx/lvWj40iATTLIjAKnGBdR9Z4qXZnajG5P4CXCoAoRjs0E9WOz
	dEGREpBjGaN+pJFgnbJV+o/k5NxUGNJLzHQbZYlLEWcqL9Cnfnj2vN/DxJoyXVS5
	2k01s2cQBD4S2/J7qIbuxZFHjrRBT8cUYZXRjpL2kvHIkPhPMtt2PZRQXoBa1cjZ
	GujUo5KGJ/+BzBB2CVBey4Npr01N6ea3pnMjD0nbRbZmn/aSSYU43Zuj0JuYW42Z
	955RmagcSAlLDoXWxFWsZGogpNlWBqSmD+sdtVChDvB7orv/vDQPB750fcQ==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7w9484-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 11:31:24 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso144225137.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:31:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383884; x=1796988684; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=eg1wKWbgSC0xsK3auwbddGnszTnW2p1Y7wWtJt6i82NwQ7r9bsDjqPhC4pHUnx36ai
         NU0C6L/loVJU7DzCuP8wKp5T56/L4LyFjageSQUk17PFvdBTYnoWBUq0lPqjxvt/0edK
         rXNo5KfPz6sx0ty6+JBnLHzLzbwI/9sW/lc4/ArMxCua/Yi/dMGWq/RPDTeKp31mL9y/
         Il4JmC5zdzBtwa4U1RV3NBqHTXvx7A+nXd6a70OR01Cg+0Nt6k2KLrr1GAYYW4+TAMSE
         GGrzyDwEQEVlxwcCE+jlCpUUDKlWTAHIo3g4VFnsPsemJS7JDni42yd11sFqvTlLwcXc
         NASg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383884; x=1796988684;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=ihLm7N5ZFhQKpiLBPJvTDnyHtimYnXIBhFRl+i8lEmAl6Kdr57+jPzgqoP7+92UJXi
         fNSV7WHUhVfdO+7aHF3OfbDfybTFc0O3f3e6OmxAZek94xQwJ8j+hq3r1peadGgRBkcB
         hytd8fsXruLr4M7npzI0kEMuOf+0Ah9lb0jEZhCpaA96JGa4SMb/EsGK/clEctW49nrf
         63kGRwa7bReSO1FeVOsXQWZ5dUN5/uKEOYXHIZ1azzncF6ins2IWKdMVKPfzXqA8WDvV
         Va5iq06G76aT9PSZYOaSULscqLHsOY+Jh/oQzcOgUAW2EAZLUsdQ6HFewfEfNOKLZ0pj
         cbIw==
X-Forwarded-Encrypted: i=1; AL+hErFqwUtlxrD5njuieE125oYcBavOmqwylRzY3m5aTwCXON5/xUb/ovKV7o8DUFrwYukK22w5nueCuT5Dm1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZY+YtdAQi+sq41GDUd+Js7ODIJ654e5QWWxeXt6ApC3m9sPO1
	8SFUCF5p6KYXYPeE+E2sqE1OMesJkhFvbk/NN680+qCb6reIzpyvxlzmf1+j0E3voe9hg22eP7X
	zGNPxFiMPuPRla468n28xUF0WUIUlFD8tAwS9YD5RFXSMUY4uiW8ilkHSQrS6ARN82i4=
X-Gm-Gg: AZFdTZcroYl+aJCD150rB02waaNb3lkGs8rKJ+THIaZ1//CMvZSzShClP0Tivp0M0Og
	aSFQidkZL5tLWVOTlGjIE0oXYff4KqWxVi6e/mjKednx1m6tBDPbPe80KthKePegXcaTIvZU/XA
	Amz6nbARJ+1w3KGICvD+n/qAXFBjHG9JPJ5XfnEppIjSMdJ6HxWfyVZJy2vocrv7Cei6fufSKe4
	PVr2XgZSQkm2Qjbr494tVIrH3EjemWACudM2VxnzUWFlereaLMjMM7BS7Cv3h49KPdS0GLwkH7G
	svtnUB1TQVM8sd4LhJbry3gjU/rNr7Z/2C9d1auWzX2YUkO5WQe5vfujdONAT6TZwNRRQcLfqVs
	QE9b99WQQjdezpjMyrGoTDAYZRegu/X3ZXC9zcnBwY3/ElQB3oEsaj5QD4mSHcXs1
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7daec740ad5mr1087856137.7.1796383884178;
        Fri, 04 Dec 2026 03:31:24 -0800 (PST)
X-Received: by 2002:a05:6102:644c:b0:7cc:1a41:20e7 with SMTP id ada2fe7eead31-7daec740ad5mr1087824137.7.1796383883680;
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:23 -0800 (PST)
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
Subject: [PATCH v5 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Fri,  4 Dec 2026 11:30:37 +0000
Message-ID: <20261204113101.1141644-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX+gXdTXURu8gV
 FFGSMrbXlN4J0GIKuG13liSibaxwU1TJvLsiYlNTn4oXqqBQoPlvrQPuYeGcN9a+I7bmjd/2SAA
 1akj3Scm1KygWxpLv7do25vyBjThZJIYeYZoJqX/1BbvW42y3Npy3nuuJ7UmVSgng3W+IQf3ZUw
 KBLfoQLj9vWCGQadL4bxFpEy2OCAWu+lJGu8fqT2F/Jjo7yzCrvYn2suZ1GDsLSRBmOfdrGb+oG
 SB8M+JHRAs94HMT1FtnQX7NT37P9/6FrVCwxrTIBvttTyCVPcsco1n17GCl2W1ofP3hzHxZlx2a
 COVAMDD01JFoq51hXvNvvrN3518/6xAO3BrtB5kAF1VEHLhA2a2tz0S6DgA+oNMxKGZIkCqbHK6
 N+htrRxFynouubHYZk39WkRAgX3csnwVCHtjSXFW+m9qyh0TTjkSwDD/I30HKSHgBuys69p1Egq
 +nSPW9dJAqOrT4hEb5w==
X-Authority-Analysis: v=2.4 cv=S55MU4sP c=1 sm=1 tr=0 ts=6b12a48c cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfXwD56az0h0iCe
 SKDkIXqI1bTpHZTq2ao+MaHCNvY79aIiwaLUxZznSf6stSBN1hCwgSKEqDZR8zy+LrKuPQ3Qo1J
 ly1kLxYcxQCrOx5qlKCqHP82oAKv3go=
X-Proofpoint-GUID: mz7lsUETTj9_sD9ILVqShR5Ri8i5-CLL
X-Proofpoint-ORIG-GUID: mz7lsUETTj9_sD9ILVqShR5Ri8i5-CLL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 malwarescore=0 adultscore=0 priorityscore=1501
 impostorscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Acked-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
---
 sound/soc/soc-core.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-core.c b/sound/soc/soc-core.c
index 894a81b2d983..29b1e7254f90 100644
--- a/sound/soc/soc-core.c
+++ b/sound/soc/soc-core.c
@@ -766,7 +766,7 @@ static int soc_dai_link_sanity_check(struct snd_soc_card *card,
 	return -EINVAL;
 }
 
-#define MAX_DEFAULT_CH_MAP_SIZE 12
+#define MAX_DEFAULT_CH_MAP_SIZE 18
 static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
 	{ .cpu = 1, .codec = 1 },
@@ -780,6 +780,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_sync[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 9, .codec = 9 },
 	{ .cpu = 10, .codec = 10 },
 	{ .cpu = 11, .codec = 11 },
+	{ .cpu = 12, .codec = 12 },
+	{ .cpu = 13, .codec = 13 },
+	{ .cpu = 14, .codec = 14 },
+	{ .cpu = 15, .codec = 15 },
+	{ .cpu = 16, .codec = 16 },
+	{ .cpu = 17, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -794,6 +800,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1cpu[MAX_DEFAULT_CH_MAP_SIZ
 	{ .cpu = 0, .codec = 9 },
 	{ .cpu = 0, .codec = 10 },
 	{ .cpu = 0, .codec = 11 },
+	{ .cpu = 0, .codec = 12 },
+	{ .cpu = 0, .codec = 13 },
+	{ .cpu = 0, .codec = 14 },
+	{ .cpu = 0, .codec = 15 },
+	{ .cpu = 0, .codec = 16 },
+	{ .cpu = 0, .codec = 17 },
 };
 static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_SIZE] = {
 	{ .cpu = 0, .codec = 0 },
@@ -808,6 +820,12 @@ static struct snd_soc_dai_link_ch_map default_ch_map_1codec[MAX_DEFAULT_CH_MAP_S
 	{ .cpu = 9, .codec = 0 },
 	{ .cpu = 10, .codec = 0 },
 	{ .cpu = 11, .codec = 0 },
+	{ .cpu = 12, .codec = 0 },
+	{ .cpu = 13, .codec = 0 },
+	{ .cpu = 14, .codec = 0 },
+	{ .cpu = 15, .codec = 0 },
+	{ .cpu = 16, .codec = 0 },
+	{ .cpu = 17, .codec = 0 },
 };
 static int snd_soc_compensate_channel_connection_map(struct snd_soc_card *card,
 						     struct snd_soc_dai_link *dai_link)
-- 
2.53.0

