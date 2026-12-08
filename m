Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737558;
	b=z1faUbks1328pyUgm0DwbcNbwQmHGOdfBduWDTxMq1pAJYzOFUzXRTvpTA2+t6fl29SW
	 Uv5YIOyfILIl9xNyP++25OvcTj1i48+iduICy23uvzVrrAoqS0xavtbFnE1eQNaivAKz1
	 SUprL8qzRC1v8+Bi5Wk7qv4t0o+qMhf5e6AH7SlvSY9V4iEIVUbaZq6hUABIIxwHPNZvb
	 B/upAada/7+4t7/r5bsVWfRzKHzZDnDgaatXrmsLutOqfVPRCjEQM8kPaut41n+/I30x2
	 ZXfQsKcpxrzteF2sg0pUqkjgieAzgKu+2wNMsJ0CC/cwPQuZSZXEuA4aPnubX/Y980w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737558;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=12GevGeO+uzFxj4ySEyZqq9SXoPOxThF408poVwifvs=;
	b=QlwdS0OLxNyIAHg/vurzZu9PVaUN219oEtCKrF/OV8c02i8/YHC0gLGFOGGK+UvgJebA
	 5jbK8IfsVuig1dqoWExmw/cYirSKoE6hh7RXHfx0eHOGBee4mBJob82wKrXZFMuCwvGYV
	 TpDkI+DVuQ4e4Dufn0iayOWnKGnwFnZE1+0LtQ4dOsOtKIkfHnokOVIvCNTLymHacK+Aa
	 s6tDWzF4iip3roVVSFb1dbosYe+iw93TfYE+2ylTBAk5h89Zchk81E5JMxuXIWkT/mG4Q
	 OVunOLk2CwiC24o7frGIexycKriH7bRCwx6/VyI9+eLydiJpUyyEGhAGl3usn+WdyOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxNKEIeV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zcz6Chzm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C73606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:45:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91C73606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jxNKEIeV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zcz6Chzm
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBmQ3228903
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 13:45:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=12GevGeO+uz
	Fxj4ySEyZqq9SXoPOxThF408poVwifvs=; b=jxNKEIeVLZawGUcMh1l7PfsdsSL
	Z93oa7FvnMncB/KtNArR2O3SeTDyJj9o9x+3RCmcMPuIsHYmaL8gIDqRZZXLWJmu
	n+zd6ihF3sB9mJk33MOxHwggwFR3ZDeur+VYOPKADxCZ+WiwVS0tsPcOJeDzXuAx
	tGx3xnygDvlaCg5w7wNQbCJblCU4Rfo8l+5PexwUDtNYAH53aMBwwM0ko97JiDS6
	7YNbRYotlmBid+qMHAXk/PaZwdZ+FJ3LHIIk/PPY75YjXdeEUt6YxPHx+Gd4dlBI
	2xasQHBUJYMhxUfF/n4wljJf5IFDdWDEWO9KQI9jFbruMeC/PIKP9JvdIzA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3btuw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:45:56 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f5844e383so759222285a.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737556; x=1797342356; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12GevGeO+uzFxj4ySEyZqq9SXoPOxThF408poVwifvs=;
        b=Zcz6Chzm9y6/gt+rPh3hCMaKJv/yNFKVlDKjO+YDSS8KX/5C89SwGG4S+D5+tWFERp
         jjLQEWCTDMEbHOMLvfoKBuO6tYEcKltMShB35Ldtn9VhtN2T0TPCqP25+7ive9FkLS08
         L0BWISNl099moobYxM3qc219NKl7CdYlrYk3gyTBB+UKFIRm7jJgIYhR0BhbKUv7kgXM
         9pQbCFUd1dv4f2Ogo0vG17Yfjjp4c/MkEpmaDMrzJOqZttmO6XLEC53fess+tc1zVHnG
         gZROh4KJOXHYyvw/lg3mutLJZ7gifUUj/yjoSXle9hSTYDsDC4Z9+OEujBxvQPupHT4w
         QZ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737556; x=1797342356;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12GevGeO+uzFxj4ySEyZqq9SXoPOxThF408poVwifvs=;
        b=aWXbbSJZbrSChrt91vhzSM7M8zo1BMjofdTmLzRZ9eYxAyCV5pkHvmLtvK2BgzPGfX
         oFb/dwXzoQ40i5ej+5BWgxTMiVSLkj/CvCcCgIYjGlL/o7lpifdDWWCdx9GNkFYkdcc9
         tjL3BAl2QvtzVEHxBe76JGM6QmJ2MOR6Vc36vz7cGI2TdaIHrDQ90OT7jZQ1Le8qq+yL
         6THNBRBNZaExb8CXn9Nv3KMSmeU8DiFulg8gd9D/ioEKQf6x0vujHsFfvVMDlJLTVqGA
         KlmApRPI20xaobOMUDUEUGqCIU+dDdbxCBR3wHqkhLJDcm+QohHBb5HvE2XCWQhVUOjD
         plmA==
X-Forwarded-Encrypted: i=1; AL+hErHU+PXZOSLusdeCvY1BJXW/B1NIHvfcaHMdjCuM5a2LnwLJsADgDtaN2r5EhhXrtblvY2XWspuiIhw2is4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8nKl0dUm4+qtHZ3Ffp7MN2vFYNvI055d7b89H1qSMdJaXNwcf0
	GshlipAoj2Qgh3txrT2yrpwHNcHTNnEqd/hSM+tf5hwaOt/2z5IfOdTD3Tq/XIPWVme9w6Zj8k2
	TBIAlsEQUpcderZ9AflZcbnEeYZxlivSgPrXGRMPnav85KE+MRaoavfl6HNHNZLK/fwGedb4Yjc
	c=
X-Gm-Gg: AZFdTZeQYCjRnCGREHkO7soUQJZ5dzoOxe19fZQ2o5hSohaIMgd4XxgAivU2YmqPJLO
	XNEVPIaeFCdwEdSuju56tG71EHg9yIKnB/611QgogxZo19m7xj6IkVtyqJcTPV82TNTDmzXR7lg
	miasYEnqsp/27MtHoxjUxYedyZNIl4u5hrnZrCuL8eXZsZuLrTxFdetwo4jJ0lK0VwvCF64364I
	DDbWwGb64qgEOtGeqGsQZBuXRcL3nN4n5Adb8efMdZUbFoUfbo5ZG8GM5uJK8Vu+2lnjWo2Y0j1
	OMfxKhBriXSC8XviPw1HZQJcyE5SNbJ87XM630bzKFxVUdH/WsycCHl/NQf8vK4Odx0XafvTVsr
	DkIZbqG2Jrg2lE4lW9kq5pLIZ7bl63lSDnYO5Ko8t5r/hN9iBl8tISPnWXdLelhp8
X-Received: by 2002:a05:620a:4386:b0:93e:5dcb:eb9b with SMTP id af79cd13be357-94a827e31dcmr1903977185a.42.1796737555253;
        Tue, 08 Dec 2026 05:45:55 -0800 (PST)
X-Received: by 2002:a05:620a:4386:b0:93e:5dcb:eb9b with SMTP id af79cd13be357-94a827e31dcmr1903972985a.42.1796737554733;
        Tue, 08 Dec 2026 05:45:54 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm75134285e9.14.2026.12.08.05.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:45:54 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Vinod Koul <vkoul@kernel.org>
Cc: Bard Liao <yung-chuan.liao@linux.intel.com>,
        Jaroslav Kysela <perex@perex.cz>, Liam Girdwood <lgirdwood@gmail.com>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Sanyog Kale <sanyog.r.kale@intel.com>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v2 1/2] ASoC: SDCA: add sdca_asoc_dai_is_pdm() helper
Date: Tue,  8 Dec 2026 13:45:42 +0000
Message-ID: <20261208134543.76920-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261208134543.76920-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX2t1igtTYH//O
 m/jblakHZYSNZ9sChkcHBhr3WiR8zUNFprK26T9dMsChPPNAda1B+TmbSeTUj11sGDrKn3QN/Aj
 SoaWwc2HZ3+MG2ClaP5FDlEnvNotobpAqMQT6tBfn0TAPefgTkYEdaK/OeodoZ1O8e1/2MAl7nC
 94iDOff9lREc+sw3kQ0yJfGZsuOkzeAIlI1I7wseI8ctvtnBqtnvK9PG8K49DnuLTrh4WQrnjWk
 3mAuwfF9CZeAAjqe7BzFmendVF7aSUraM8PbUY01mGJoQ8A5HRWoF6227C7VtG3g34s2KDzD+Ii
 8fCxmKcEgKliZZX9HfLpKFfAoqr6OtAyjZz/kNOOolwb1aIIxnkANXQnnFczNJ17OcTmhhGt/6D
 IS4WDpMX0gotIY6Jr1B4vcKg8Tr21XL17e9yeeGryzzM6rU1P9Cx7NxRlxcMNrGKDRpc0MzzVCr
 +utRXhFZm4O8MoE+XtA==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b180a14 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=w1d2syhTAAAA:8
 a=EUspDBNiAAAA:8 a=U8yacqSfgN2bcAnmjRgA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: AgEuONIzjTlrS76pNdUpEn43WNbx8ATV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX5u/erOdi1/iM
 OBIlXAd7C6ztuDbrn7FyjBAP8Or89xl3POYQbQsaGNGMda04riwgfFVUe6soGQnurzUINgdZ7O/
 DA/eVlc9CL37xHWIJcqyFlE/176YTlo=
X-Proofpoint-GUID: AgEuONIzjTlrS76pNdUpEn43WNbx8ATV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

Resolve the SDCA terminal type for a DAI and return true for the
spec-defined PDM terminals (SDCA_TERM_TYPE_RAW_PDM_MIC and
SDCA_TERM_TYPE_PDM_RENDER_STREAM).

Used by sdca_class_function to tag PDM streams; expose it so other
SDCA codec drivers can share the check.

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 include/sound/sdca_asoc.h  |  2 ++
 sound/soc/sdca/sdca_asoc.c | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)

diff --git a/include/sound/sdca_asoc.h b/include/sound/sdca_asoc.h
index 26740f69f2be..76f713e29426 100644
--- a/include/sound/sdca_asoc.h
+++ b/include/sound/sdca_asoc.h
@@ -115,4 +115,6 @@ int sdca_asoc_pde_poll_actual_ps(struct regmap *regmap,
 				 int from_ps, int to_ps,
 				 const struct sdca_pde_delay *pde_delays,
 				 int num_delays);
+bool sdca_asoc_dai_is_pdm(struct sdca_function_data *function,
+			  struct snd_soc_dai *dai);
 #endif // __SDCA_ASOC_H__
diff --git a/sound/soc/sdca/sdca_asoc.c b/sound/soc/sdca/sdca_asoc.c
index bf447d0f34a1..1e69156ed13e 100644
--- a/sound/soc/sdca/sdca_asoc.c
+++ b/sound/soc/sdca/sdca_asoc.c
@@ -1917,3 +1917,26 @@ int sdca_asoc_hw_params(struct device *dev, struct regmap *regmap,
 	return 0;
 }
 EXPORT_SYMBOL_NS(sdca_asoc_hw_params, "SND_SOC_SDCA");
+
+/**
+ * sdca_asoc_dai_is_pdm - True if the DAI is routed to a PDM data-port terminal
+ * @function: Pointer to the Function information.
+ * @dai: Pointer to the ASoC DAI.
+ *
+ * Return: true for SDCA_TERM_TYPE_RAW_PDM_MIC and
+ * SDCA_TERM_TYPE_PDM_RENDER_STREAM, false otherwise.
+ */
+bool sdca_asoc_dai_is_pdm(struct sdca_function_data *function,
+			  struct snd_soc_dai *dai)
+{
+	struct sdca_entity *entity = &function->entities[dai->id];
+
+	switch (entity->iot.type) {
+	case SDCA_TERM_TYPE_RAW_PDM_MIC:
+	case SDCA_TERM_TYPE_PDM_RENDER_STREAM:
+		return true;
+	default:
+		return false;
+	}
+}
+EXPORT_SYMBOL_NS(sdca_asoc_dai_is_pdm, "SND_SOC_SDCA");
-- 
2.53.0

