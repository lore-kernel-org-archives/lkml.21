Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129294;
	b=ULxguG/6YXLTTETKmWBslontn/rwrkkVMl81G4MGe+EXVnIOF+z5DSWC4brCwdgMYMsY
	 KlD+1bxuLQfHaNozSELKscPKdFNGwLaWuKB9qnjlM4E387qoXHPpHhvnfcM4J9MOu1EHF
	 +oUsWaHNVjHS6uW1uPef0vxBJtnr7nJ33x05W+21Gc8uFg9MZzOkFHZVRqHbUhPB8zXoX
	 bABAC54jUsS770fPS5zZ4OcVR2EMkozQ1U3EdrpfrEfkUkB4N01uuEV3D8uN4nEwofpqM
	 kLB80jyrdvLstAZgir0QU3bi7MvrALXKZ8xZZSZOvJo2Xskk6HYWpqhiydB9CoKfe3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
	b=4seO2Xq21lFjpDO/QavisLtgCeSkcdnr0AtJLx+jqzDqesHB1Au9Zm7diD46X6nmdi7p
	 AGFTFnOhHFPjT9ESdngeDUNULvLuOndUAIj/sRYkCszOcV6Qib2ki0tXqXikH6lUktkzf
	 vzWDpJWDFCZ40IKFMjoGmVtFHH8JjUUO9Awy5nNKG7uvQ2sWkNTpYiCsnVgyPlWAjGrO+
	 2v+kSWN9oIWdonkwqXOC8RcWt2GIghO9WpZ9RQGpF64HlNbWmMXBAm/DsT51LsDNxgcU4
	 NOuVhYcLn5QX19n393XDoWlvAvU+LBYpccUPzoNJ2v+3jwghmKzYQ8qREoPB3M1ygXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VZ1/pRQJ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C0A606A68A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C0A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZ1/pRQJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hLsPiF3p
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQAYp455634
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:48:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=HIb9xlJIhjI
	9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=; b=VZ1/pRQJjyApxuir+vzsaAoVRBh
	dTqgUDEL855WeWwUjkT1UjP5ANWFOO0odHD+wE+u7rCJiqKBqgUBLa/Lwima7Itr
	JYryY/LSDdTh6PWF14uyTywOg/IL6doJRqE1zyGIVX53LdKEsRxpKA6wtFKxt+5i
	nzuXl/FN3+gx2hTcn3OnvudL2Ry23/M+ixC1sO6fr9ShSWTfeM380l0MTfQE3XK+
	2cqUPNdRppRy6sVzSItxoNSZbMbT9Ay8F3CqA0gsUdMzW88t5GHMADKtcbpKrC9D
	VHqVJbleSOHWMqTIaOFeoXhJbj53845jBBeGSOoFBzLOEkKHiS/q9Zm2ASw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qth1un3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:48:11 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d3232fso1561441185a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129291; x=1796734091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=hLsPiF3py3wL9cqoiP1H+SRL81IHpYA0Qr42nh9B2eMRA/Dcg2PlaVA6lQ55AO1w7G
         tc/GyCjGyv72QYFTfeAYmsVHIoKTwxwrmQWapnmPJDXJueZ93GI4rWzGJggveTA9jLOL
         Qls5YbzqdeUvZY8O6wgz0mFsgeLbB+tNqFGVs2PcKWOg7sCfvumnh2yu9Y0Enf0WCzmU
         8XgS+vGmx7GuLt4C1VW5zTfu/Jujv2PrVWjnOQDgo9NRdLFGISjDt+mpusuWq/A0/HO2
         aNpWF55s4nXgtWW3y1g7aokLM8pgg7FmAOBweVo1ScIfJB9MzFIB9QnJ7cqYfkle0xaN
         BfNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129291; x=1796734091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HIb9xlJIhjI9YDLc2oWI7XAJanJkt4/BYklOAqG9eKU=;
        b=jeegvdhbkFQIs8/xM7b1C4coKtKTbJ73+osGb6q7Gavj8gnWsUI+5Avip38EDYJPin
         Jr/sSTretSJK5C7zcoDzdG9vhqnw4PoSOGANQJREcTjpILhUbehMWGCsZmQLdgUgSGAo
         O8JgynN+8CTR7DCXqm8HqiakOvJd6ggDP6kRnZl02v3UqSMiC1LLvTDH41A9Jl4M6Jqz
         4S/UOucQpSIxA8dfZw3LRUrD1NsR8MHLo1yTP41E2qN6snBkG4lHIY+EJoYVZNf3TvQJ
         W9xBhYAbXrE5Fjm9WwN+8cSe2UXnkp+R3XWP4J2E9nVsDDitq5MgheSa87fNjRoRygEb
         RD1g==
X-Forwarded-Encrypted: i=1; AL+hErHIgUbIywgB1NydK6EZkxPzdpDomb5mOnt1Bwf7luZWKBCz9tSNxWNJSYT96rCgJQKiw5EoxvEwrSy1++0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8r5Bf54FMemM2bvYTgmCz4DA7XH0q6D7KkHd6208wXSiG6ETTX
	deabCvbPDvwghBB3NLbLfgzUWQcMsPtqMuDDH2VhiXC3jVE10HIy5V3cKGkUU+H+kYssFA40Mjp
	7Pwwp8rwyVh8Tp85U7+nk3XSKB160zCE0HOGBo05R28xD/EWHokPTlZdx5DzQGZZL9B4=
X-Gm-Gg: AZFdTZfIK/6kBO0AdxgK7WAVSQl+3ctS04AgL+aP79NZyPFILfzgeIA+eHqlgzRWGcH
	/0HNtWVyMz0JC4LNys+auTb60kmppsGPNEs3WdmSFdwWpHQtP6F/B7R7UnsYjWsz56faPtdkfzO
	Ix0qtrEo1PE0s+JJtRZhB3LlF6NzS+/Dv+dbY4GGbt3c+G2gyjwWjFyLe7yk0zHO5LzpHu6pWFD
	dfKlNX8cBruSpbSpqITnkQ5HTrc9J63VRi6GVjG4oqvREuvYaTrs/byTNnfTLw5IvA9L3SsjWCE
	BicK2+ilqhb3PFvz/X/BD9lJjylgySYxPHumHmoa5ZYca//THUY3xNeue72VXRZ/dRL8S1AO5Kk
	ID5W/fqliv1EOJyQOQ8v1xe+i+MnruiWDky6Ak0WGg/7B2P5Y7sWf+q9JYHA73fuf
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578144585a.76.1796129290580;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
X-Received: by 2002:a05:620a:7118:b0:93e:c12c:43ff with SMTP id af79cd13be357-949bac8120fmr6578141385a.76.1796129290153;
        Tue, 01 Dec 2026 04:48:10 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:09 -0800 (PST)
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
Subject: [PATCH v4 03/24] ASoC: soc-dai: export snd_soc_dai_stream_valid
Date: Tue,  1 Dec 2026 12:47:32 +0000
Message-ID: <20261201124753.196748-4-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: _fwR6_HyafDpAPF0TefWo6VMzuBtbziL
X-Proofpoint-GUID: _fwR6_HyafDpAPF0TefWo6VMzuBtbziL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8VDE+io0DNtr
 SREKp4OjLejsT5l3sfyi2aHVnVz4qEcI/nPtZzCbmXLyhSUfBL202z4sJP8nYdAN2d4JP+K+gNS
 c0IN3nV/2WDxvyJddnOy9kPL/uLTx0s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX8ES7/Uwb8maP
 xoEz07KbrmWw97X+83b5EkoRs7A2ZA6pWlQsgGOg2EMDf9mj8Ws9bG0kvth+XL0zxqCTabITTMX
 8RyKQprR8LmQ5Bpmn6LiRjaYwvXefBYPAJCWKkho+51deqAoEUh8SO5GMfFn0phpip0SqBT4q69
 thm1X2Zzy/mSW9GX2tDJJ4TuX5pHG2k/Rt6J/3gxcrEk30GJdpAutB6qt91JcLGsuZVkSMOuFKx
 UdRD54hh+ctO4iy8Bu73K7j0fgD2elAfiCNOUVV8QL3W0ttiokCbD9UmGktxaZU8/ek7idarHiv
 Om7eQPcGqSrH9FrrscD7TDELUYScfl7VbfrqFSrkpP/Oo7stple+zWlxxQTtN7Ba0253Z74+1EY
 WHtcesvkLsFvVs8MCp/8uJBT3SpKtdyrpD3TdR46jhk7P1nWnQ1rXKMFwtb97HTQRHB6AzJHadU
 1Fvkvan4842hqYtje8Q==
X-Authority-Analysis: v=2.4 cv=MLn1C8Zl c=1 sm=1 tr=0 ts=6b0ec20b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=cE0UM4t--Vybx2cbpv4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 suspectscore=0 clxscore=1015 malwarescore=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

Modular users outside soc-core need this helper to filter DAIs by
direction (e.g. the qcom SoundWire machine driver, which iterates
codec DAIs on a multi_direction_codecs BE link to handle each
direction's stream runtime). Export it.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 sound/soc/soc-dai.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/soc/soc-dai.c b/sound/soc/soc-dai.c
index 73aea7291fa7..8224f12d0fb1 100644
--- a/sound/soc/soc-dai.c
+++ b/sound/soc/soc-dai.c
@@ -706,6 +706,7 @@ bool snd_soc_dai_stream_valid(const struct snd_soc_dai *dai, int dir)
 	/* If the codec specifies any channels at all, it supports the stream */
 	return stream->channels_min;
 }
+EXPORT_SYMBOL_GPL(snd_soc_dai_stream_valid);
 
 void snd_soc_dai_active_update(struct snd_soc_dai *dai, int stream, int action)
 {
-- 
2.53.0

