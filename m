Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408236;
	b=UttFKoP4f4QUseOk1PXDq6D2tjKb4yQc+yudcSe4KDYXLc0Ad00gMNXA7QUkf6CyEHqP
	 f8GRKG8b4jpgoWXlsJ6pViobhYbGUgJfrT3c01v+6cYDGwkwUYaRWwxOSCGY75r7uJWGr
	 ktM15fDtcWSHEFX01USfyz+7ezvz2vhKz52blRteZxgGUS2UZ8pKzjFKyJt5/eQB0SwAP
	 q+GUyAYhMnZQXIurw9Lhct+fQJwXeIzsOo69H+mUFZXMTTPVFk/rNd3Jw75w/yOhmmbqg
	 jvMyk4xwYOuIie2AoJZ0+RCkwEEuC7hVBOBBRDYRJAqvgjUvXocmIu7rTYdgUj9ZKow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ycRWiFXg0BAS0C/SpXRO690kem4jEEjOXNfAbVzVOlM=;
	b=nkjuk+lCf3R87S4Wh8G7NaOyT44zgzcyO+SmwJwS1cZI4+B6XugCIW8pUzGiXx0H5/5x
	 qIUR3z/m4vcxJtkWoy4l1c3g95zg4lB5J3KGXXZKTjlVNNZPwf2mX1F9OEmABMg2e6y8R
	 0gc0/ERIOgpt3BeqEJpP6HjyfD2QZL1Co7Dp8szUCu9l1sMiROyFoAl6kyXnn9w5mtgVP
	 ncVvBdPv2zmBttfdx2OzNlhJQ/UbDXLIAqCEO8BDjky/4h5Hx996wYhn7rAp4NN/NUfeL
	 AlxhG3uShm+Sh7Sg1b/mkz1xoNpKf2/PzymQoD6Sx36v/UXIPYSfsIYv6ao4wxGUi4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aMgSZjNa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OkS92YS2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 168BC606A680
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 168BC606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aMgSZjNa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OkS92YS2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7t3Kg2956258
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ycRWiFXg0BA
	S0C/SpXRO690kem4jEEjOXNfAbVzVOlM=; b=aMgSZjNabv9g1pqIe8E6ZIhjnTs
	26nhE9WfK97RPV+Kn66nchhi305v9sOUQxGyXimx5BiWNZ5Q2Wch2wQM8E1B/h2u
	BgLLN2f3MRxuNl6EvSnr2Dq5Wz9wx0z/vPllhJnktzyr9bPCLzR8lDJODGjcbYFQ
	8ZFY7812m00hIEeL7XVb+YacVbFlNbPOP8AcSnXZQsN6/4H2cMRe3DQ+BencctL6
	QSe30wiOtbWDosbOEQR/osLtKOlLrKGQt46rs/WTOECrxdazsc0bvOwbUmoFb5Oo
	doYz8cmv5I+V5dx1XbsTHur50HvpNuIlyKXlr+1KzRhISuKT41rpKQ1+Kiw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs1bsy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:55 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dbb4655b2eso310228137.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408234; x=1798013034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ycRWiFXg0BAS0C/SpXRO690kem4jEEjOXNfAbVzVOlM=;
        b=OkS92YS2XrHnK5tyMSL9KlhYHcBWt2JgcXWxEK5L9ObJnUxn3Ls2oXyN5IZcqmp9SK
         sWSsxJjsyzuKjT3tuIt3kmfsMCQVr9X0ZaUwHOJq5L4ixMh/xDq4zxtY/4bJbaGtxPPb
         ADLsf18QPdCT4XjtU+EMOFPbI6jGwc2GQtILL99m+tvgD9/ptYh+NOhCSbiNu8ZImbbD
         9r5sg3EJO9d8bBlmqwW5IHvw25uXSC3kiT5LoHOe5P6fdnDQqu6bjmS9BiD/Ibzc52/R
         G47L1bJTV4+yFIIywV+uSfn0DGq0XvctnWw6mLq3tNw/Hxf849/r1uX6hDZfFnyOWtPK
         CuOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408234; x=1798013034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ycRWiFXg0BAS0C/SpXRO690kem4jEEjOXNfAbVzVOlM=;
        b=lu+MF0PqmClybqr0A3ulYB2BWlHuRlGZLDByw6A3wXvImsJd2tJqwz+DO6WiDBzAgo
         ZQhkwKcm3sOHWQqwvKbGFsbPMd3ReVo68bxfYaUMvwFj/GYS1XJfthq+cziQEI2XRMhd
         a7CxaTBvo6Loh9qG8AkqyCixR1MW+mCEcLEZIVZZdBEo7fa1qHY/gtijbBsNNV1OJcNy
         CJYOFQaM54pmImQVy5IpexrLQZXLK+HY9zMVWSqnQhHSsmCKDjs0s8LxNpBv/7DgCg6X
         0CZdnfdGgAJIyhfby1F4bcc1OSjs1JgoDOr7PdAs97nLZxshMFbqUeOIrlW6iUcuARTK
         w07Q==
X-Forwarded-Encrypted: i=1; AL+hErFAZzkio5OdGGXli2u+7/9FRY6972Wiq6tdNEnJyCVwkQSgBf/wzKSUWlSLM62QPqB2jdXi6sZO+uOwiCk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcAuRwbDCmZs6OaUA8rdrTF0mSkR0QNA9d66+8VqeVuj6AunE6
	zYgAff+X2goQHTKgipkLkDU/i+4ewezMZe5Fbt6cJ2nMfY3ja8sPPKi6qgzUFpxz/TCbAja2AXw
	v3y+YrtxAAcQBNxv4s8R/NeZ2AvCiLQnkHyZjMtg8yhuLO6xBdftHanZqRPSx/IXF/gI=
X-Gm-Gg: AZFdTZcVgNwZV62I3xsi21DuxaBsNhbcZIqsUaA0cYio6DX30mgHlPqRq3yFzxs0iD6
	dGByi+7J/PHMgo1m5y63yloiumW4039dWHOWv9+paBRTIyLmFLL+yjSWL7s5MqDmVqj9SEgwl4o
	yIbUzcfGMgVWS7SUN3A9fzJYesQh115ZE5iH67UWPeTQBPt8bLZovu9TteFuA2IENL21TgwFZxb
	/7oGMRjGrJ6rtsPI1fammD4HqorUaMe4T34Rov0I4RntF4H2ATQauUZ/FomPOKAIuBR/aLgieOR
	d0vxasgupEBpewfW91BVxnW3CHWp13d3xYh6DPyeclQdA4K9Tw4l8xvdz8kCeCIAdaybev6q8v5
	cufaMI77a6BQpYnHFaCTficWQinFnX0TdBNS1lMsHRqzBhAwBLAm5diq+IHcRsBSeFdPZkPkFs5
	U=
X-Received: by 2002:a05:6102:2923:b0:7db:2f58:6641 with SMTP id ada2fe7eead31-7dbd258d247mr399362137.33.1797408234230;
        Wed, 16 Dec 2026 00:03:54 -0800 (PST)
X-Received: by 2002:a05:6102:2923:b0:7db:2f58:6641 with SMTP id ada2fe7eead31-7dbd258d247mr399347137.33.1797408233741;
        Wed, 16 Dec 2026 00:03:53 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:53 -0800 (PST)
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
Subject: [PATCH v6 07/25] ASoC: codecs: wsa884x: add VI sense capture DAI
Date: Wed, 16 Dec 2026 08:03:05 +0000
Message-ID: <20261216080323.19893-8-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b2245eb cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=mD6ITISG3cOiDhduhQgA:9 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: bNTaRnnbNxy9IcZhWItv-XHk_4ciKVUT
X-Proofpoint-GUID: bNTaRnnbNxy9IcZhWItv-XHk_4ciKVUT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX3nEMsCWofBZB
 fptjdySlK8RFbJVGInLauAR2cJBlr/m4m+aEThE22EWWE0g2tqUsOEz2O/wkY7zUcuoFDfwXav/
 exXBgOVj5/4cW2IMiQqKijm6uQVaXOQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX4Gh9pJZ4FaSs
 dsM5DFEZw5ufNjqw2D+1ZJ+BuOg8DhbmKM6XZcjpq4PEuQMwBpSCJSpu84Vhlm6enyvh3wx9Rp6
 srhpGPV/8Fw6/JR1pk9zDxnref4VtlDHKTp3pIEBQi3VVqyYowEQi2Aid+xjCcMmgjma5KHmNYK
 Kcf6z3PeiMdkP2jeAQe4w9m/biP1VnCXXkWdpN9IH+USjYc3PJzcq11ilkmjKLDKefQ0i+ILXSH
 yjIaOMQ4WqbrRqAdiqtXMMYfQs9SgujEqZkFZrQbbPLl4xMX9LLswcqPlAa9iCc2UjTI80YtyAe
 C8NEkfXJUZBqIWjQqGAoQbqFW+YyI5LDmzOwI1T4n10Y21xR91CmjaqfIttuUdm1LKyGHTOyFAk
 17wVGP63ri306BWn7XwJh4D+nNyPq7OQTw7aniks6KOZxuiq8XdrUGxIyK9Vy34CAZTUn6Pc74f
 05hmCDcye9l/Lhy41Dg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The VI sense port carries the voltage and current sense data that DSP
speaker protection needs, but it is described as a sink port next to
the playback ports and has no DAI, so nothing can capture from it.

Make it a source port with its own capture DAI, ops and stream runtime,
and leave it out of the playback port list. sdw_get_slave_dpn_prop()
searches the sink port properties by count, so pack that array densely
now that VI sense is no longer in it.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/codecs/wsa884x.c | 95 ++++++++++++++++++++++++++++++++------
 1 file changed, 80 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/wsa884x.c b/sound/soc/codecs/wsa884x.c
index f58ce92c46d4..0409e7c5357f 100644
--- a/sound/soc/codecs/wsa884x.c
+++ b/sound/soc/codecs/wsa884x.c
@@ -732,8 +732,11 @@ struct wsa884x_priv {
 	struct regulator_bulk_data supplies[WSA884X_SUPPLIES_NUM];
 	struct sdw_slave *slave;
 	struct sdw_stream_config sconfig;
+	struct sdw_stream_config vi_sconfig;
 	struct sdw_stream_runtime *sruntime;
+	struct sdw_stream_runtime *vi_sruntime;
 	struct sdw_port_config port_config[WSA884X_MAX_SWR_PORTS];
+	struct sdw_port_config vi_port_config;
 	struct gpio_desc *sd_n;
 	struct reset_control *sd_reset;
 	bool port_prepared[WSA884X_MAX_SWR_PORTS];
@@ -822,8 +825,8 @@ enum wsa884x_mode {
 static const struct soc_enum wsa884x_dev_mode_enum =
 	SOC_ENUM_SINGLE_EXT(ARRAY_SIZE(wsa884x_dev_mode_text), wsa884x_dev_mode_text);
 
-static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
-	[WSA884X_PORT_DAC] = {
+static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS - 1] = {
+	{
 		.num = WSA884X_PORT_DAC + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -831,7 +834,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_COMP] = {
+	{
 		.num = WSA884X_PORT_COMP + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -839,7 +842,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_BOOST] = {
+	{
 		.num = WSA884X_PORT_BOOST + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -847,7 +850,7 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_PBR] = {
+	{
 		.num = WSA884X_PORT_PBR + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
@@ -855,22 +858,25 @@ static struct sdw_dpn_prop wsa884x_sink_dpn_prop[WSA884X_MAX_SWR_PORTS] = {
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
 	},
-	[WSA884X_PORT_VISENSE] = {
-		.num = WSA884X_PORT_VISENSE + 1,
+	{
+		.num = WSA884X_PORT_CPS + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 2,
+		.max_ch = 1,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	},
-	[WSA884X_PORT_CPS] = {
-		.num = WSA884X_PORT_CPS + 1,
+	}
+};
+
+static struct sdw_dpn_prop wsa884x_src_dpn_prop[] = {
+	{
+		.num = WSA884X_PORT_VISENSE + 1,
 		.type = SDW_DPN_SIMPLE,
 		.min_ch = 1,
-		.max_ch = 1,
+		.max_ch = 2,
 		.simple_ch_prep_sm = true,
 		.read_only_wordlength = true,
-	}
+	},
 };
 
 static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
@@ -892,6 +898,7 @@ static const struct sdw_port_config wsa884x_pconfig[WSA884X_MAX_SWR_PORTS] = {
 	},
 	[WSA884X_PORT_VISENSE] = {
 		.num = WSA884X_PORT_VISENSE + 1,
+		/* V and I sense pair */
 		.ch_mask = 0x3,
 	},
 	[WSA884X_PORT_CPS] = {
@@ -1767,6 +1774,27 @@ static const struct snd_soc_component_driver wsa884x_component_drv = {
 	.num_dapm_routes = ARRAY_SIZE(wsa884x_audio_map),
 };
 
+static int wsa884x_vi_hw_params(struct snd_pcm_substream *substream,
+				struct snd_pcm_hw_params *params,
+				struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	if (!wsa884x->port_enable[WSA884X_PORT_VISENSE])
+		return 0;
+
+	wsa884x->vi_port_config = wsa884x_pconfig[WSA884X_PORT_VISENSE];
+	wsa884x->vi_sconfig.frame_rate = params_rate(params);
+	wsa884x->vi_sconfig.ch_count = 2;
+	wsa884x->vi_sconfig.bps = 1;
+	wsa884x->vi_sconfig.type = SDW_STREAM_PDM;
+	wsa884x->vi_sconfig.direction = SDW_DATA_DIR_TX;
+
+	return sdw_stream_add_slave(wsa884x->slave, &wsa884x->vi_sconfig,
+				    &wsa884x->vi_port_config, 1,
+				    wsa884x->vi_sruntime);
+}
+
 static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 			     struct snd_pcm_hw_params *params,
 			     struct snd_soc_dai *dai)
@@ -1776,6 +1804,9 @@ static int wsa884x_hw_params(struct snd_pcm_substream *substream,
 
 	wsa884x->active_ports = 0;
 	for (i = 0; i < WSA884X_MAX_SWR_PORTS; i++) {
+		/* VISENSE is driven by the separate VI capture DAI */
+		if (i == WSA884X_PORT_VISENSE)
+			continue;
 		if (!wsa884x->port_enable[i])
 			continue;
 
@@ -1800,6 +1831,16 @@ static int wsa884x_hw_free(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int wsa884x_vi_hw_free(struct snd_pcm_substream *substream,
+			      struct snd_soc_dai *dai)
+{
+	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
+
+	sdw_stream_remove_slave(wsa884x->slave, wsa884x->vi_sruntime);
+
+	return 0;
+}
+
 static int wsa884x_mute_stream(struct snd_soc_dai *dai, int mute, int stream)
 {
 	struct snd_soc_component *component = dai->component;
@@ -1829,11 +1870,20 @@ static int wsa884x_set_stream(struct snd_soc_dai *dai,
 {
 	struct wsa884x_priv *wsa884x = dev_get_drvdata(dai->dev);
 
-	wsa884x->sruntime = stream;
+	if (direction == SNDRV_PCM_STREAM_CAPTURE)
+		wsa884x->vi_sruntime = stream;
+	else
+		wsa884x->sruntime = stream;
 
 	return 0;
 }
 
+static const struct snd_soc_dai_ops wsa884x_vi_dai_ops = {
+	.hw_params = wsa884x_vi_hw_params,
+	.hw_free = wsa884x_vi_hw_free,
+	.set_stream = wsa884x_set_stream,
+};
+
 static const struct snd_soc_dai_ops wsa884x_dai_ops = {
 	.hw_params = wsa884x_hw_params,
 	.hw_free = wsa884x_hw_free,
@@ -1856,6 +1906,19 @@ static struct snd_soc_dai_driver wsa884x_dais[] = {
 		},
 		.ops = &wsa884x_dai_ops,
 	},
+	{
+		.name = "VI",
+		.capture = {
+			.stream_name = "VI Capture",
+			.rates = WSA884X_RATES | WSA884X_FRAC_RATES,
+			.formats = WSA884X_FORMATS,
+			.rate_min = 8000,
+			.rate_max = 384000,
+			.channels_min = 2,
+			.channels_max = 2,
+		},
+		.ops = &wsa884x_vi_dai_ops,
+	},
 };
 
 static int wsa884x_get_temp(struct wsa884x_priv *wsa884x, long *temp)
@@ -2091,9 +2154,11 @@ static int wsa884x_probe(struct sdw_slave *pdev,
 					WSA884X_MAX_SWR_PORTS))
 		dev_dbg(dev, "Static Port mapping not specified\n");
 
-	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0);
+	pdev->prop.sink_ports = GENMASK(WSA884X_MAX_SWR_PORTS - 1, 0) & ~BIT(WSA884X_PORT_VISENSE);
+	pdev->prop.source_ports = BIT(WSA884X_PORT_VISENSE);
 	pdev->prop.simple_clk_stop_capable = true;
 	pdev->prop.sink_dpn_prop = wsa884x_sink_dpn_prop;
+	pdev->prop.src_dpn_prop = wsa884x_src_dpn_prop;
 	pdev->prop.scp_int1_mask = SDW_SCP_INT1_BUS_CLASH | SDW_SCP_INT1_PARITY;
 
 	wsa884x_reset_deassert(wsa884x);
-- 
2.53.0

