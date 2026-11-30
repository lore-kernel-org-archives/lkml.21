Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073794;
	b=Ap4YU1IeKQXsmv4Bkse8BbkbH6vCCNC5/i13/qtWVQbXifjt12nu8BNgQmcEmQTnpckt
	 sSTMs7Nmn/RsuC63J10BW7VHo6SJ4E0hJfILlqdR1V7ri3YANm/w2bW0P4u0AL0c/mUwZ
	 TOTcZH4ic3ZMxpmRmRVbq0kb8Ki9U9UTOJlSzm5P5QrzEKxJBFKDRzD6qj2qoRIxoF9IR
	 hj96DvDddRg8WkIBNtiDXtID5lWzekE/Jfh7NrXrZIXu7Z0Fw3f6wETS8ih89U9Rqh0sE
	 8BoE7GRt1tAiRQ5dujKo6/sVj3/PtZkcy/QfrvIggDdkCYcec1TvXPZIdHMfKH7CNxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073794;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
	b=f88eXqwSh8gglCfn12sORlBtFqQeGL+5FSINIjxtZ82Vpki99kDC0VtVTu0PkhoJJm4j
	 nDZV4gQmlWQEwcm0X8vPgUWJGmdfJSDw372DLZ9zBHvB6+Jtm9dtL+qa2vof2Wi9kMEKN
	 IK6L/wYF08JS/IKY+PmOvgxhZbFuqLTXAwurFqpDLc/f8s2oz4QoR1YgfA8V8wvDP56m9
	 ai4AsY2GzSd4smE9KNew7LJ3U01ezatfDPMmUxtOj8NlYW5uaFW3z/wh/zARpnaVJM+Rq
	 ihrRdqibgu/DBUNllhp/BdDfJemDft56QeWnewoNUqmdoG555uW42nE1ic3GtF+uVUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxTdrHSA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7D8606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7D8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UvJyZd+r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QxTdrHSA
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQCa92032717
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Nz8BjQY90Zj
	DAbLji0BuoKMCvbz8SQXNDy64wIluF3E=; b=UvJyZd+rBDt/wKXtqWf7QJmoaTd
	eae08j9NuIaqR2fx+zuayk2RcflOn5NSuFo7kvdidEKm3RW7aDiR/NJSwDnIyU1E
	Ii50QZSAKrm1U1z0FvTB7FCqT07H+irsxuc3qoqkUEqNeUTG9m8EqXaojHJqcjjd
	HFo6XL/3W44w1+bXPrm9uVL1vuBQrC5kMKObrdivf11Prs0sz6AoResb6/+a3wXO
	EkerV9/Z+jwnxZy3EhpnkIwSJ9EEwC18Eynans5MSKO5BydUwtAe32Cf4XDfIp6J
	1zrL/7Jfm37ucCQu6FeytiUkvd1u7nsDGYIHX6Hb6y1PyRX5VEqEGQYfmEQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9enx0hgb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:13 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210bbc04abso205858636d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:23:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073792; x=1796678592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=QxTdrHSAF+kRyM9BFjYzkDCCj7P4quYmmeuDVJ1XGXD9ACp0Q72GxDjdu4kDlwdQuE
         +87m4UNjnz3qGyVS4pZSOPLL/cbIQl5K7+xpile6sHYYl5LY4Dy7rh3tAGT+Hy1KLbZA
         qnpmdMwp7Yu9fY9b7OaEZ97A3MPP8uCFnOADoOOeG8894YZlbxd6NqEMKbitcU8OscWS
         2VOsjof4XnFSdM4GJ0BKPaWiZ9O+nwlk/NHek/qsdePzC23/8AQ89IOngeYhWy5rr4Aa
         vH+pd+iTmHCyuWp22Y0AD7eiuhMWiU6VJODS9UgQe/2keCSyXp46NikpepQqiFYJC7+r
         Qt9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073792; x=1796678592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nz8BjQY90ZjDAbLji0BuoKMCvbz8SQXNDy64wIluF3E=;
        b=gS8wIiClz6lnl/2ZlKg9wu9s3U/qFhaTfIzX6YrB2WTEABU/REvrhyPY4ACpGuxeOR
         UbK5wWTn5xCeF0bLSJJHoy7ELBJaTeawrFWb21oHYtKQbYrZmATHW95P5D0KLkOO+3rK
         9hsMnVsOgM+jG5Wmyd2p9WgfrQnNw661jF08tjKQMjnFCYB7QBbQKHJvC0uenoynqwka
         xc511/iO4CQbzI3BsiXCrJtcYNxzzDWVHYRvG9T+RQt86VYzxgNTCZVAsqabATBiXYer
         uGQJUo6VlU7+SpyMUr8ruBTOEURTme8w5oLNloEUA6Uw0Sh0UBfVKMnW852l3lrsKHfK
         6G5w==
X-Forwarded-Encrypted: i=1; AL+hErGuw9MBryxvb8cXpSBaAIeh8q4QmAhvZT4cHibVPBzQnjk4nqgaSWutdXjC8LUwI6o8W1R0ttg1VV002P8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mjYtBN2lsutbVmIBEDjtXuk/8vDpvaXnOXnzs3Wye0cxBSsSq
	N99WhSai73YwhjvlRRvDfLeuOtkKhjugjVPmkVsBXHESKUakSm+AyJw/WZKzNrFomWuJ95Lu8NF
	GLvih+c71tdT5UZzMeO5zRNkGZ88FZKUHJ7yPj3LaPSCgHhegELovDltA+S4Cq6rVH6Q=
X-Gm-Gg: AZFdTZdKj4gdBDqyjoxpmq58Dl2Z0sJpzarLr6OIYPx4ugo7rcoBxlkqKQOO/i45SUr
	j129S4fUVF+7I25edO/Pd3zmwa15Tir7CiUUnBOVbgeyYZaCTCnqX5Dpi8FFl+6IVIYcJrcD/hj
	84NjYz6GzWzotIdUX4OfcRGBulRM/JKsmSRJ82NnPP+T3wu+1m8akuvIW0B+31ty81LqIFXOb61
	CgBUwSIaSR23JSAYsL3AP0Z0jLwl11ObNBaX/r4pA1Y2ZjN7FAMF1rNCChMTC5ZgV/OOSeSDeRL
	VGBK0IBHmOuEWhCoZLgi0RIzPdjM6L9cDacnnyH+20gT5QjoMSEW7HqFwoa+gvj/9ysCzS1pZTI
	eER/Zr9btkKGlOYYxLhtdNXu5ofs3Ufo8BDsXPArPvn1OeaqW3FjYh1ak/HkP//NM
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id af79cd13be357-949bab13596mr6897444685a.41.1796073791928;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
X-Received: by 2002:a05:620a:3904:b0:93f:1ff5:8908 with SMTP id af79cd13be357-949bab13596mr6897438785a.41.1796073791395;
        Mon, 30 Nov 2026 13:23:11 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:10 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Ravi Hothi <quic_rhothi@quicinc.com>, Jaroslav Kysela <perex@perex.cz>,
        Liam Girdwood <lgirdwood@gmail.com>, Takashi Iwai <tiwai@suse.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@linaro.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Mon, 30 Nov 2026 21:22:35 +0000
Message-ID: <20261130212258.7376-2-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261130212258.7376-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Lv0HWXdc c=1 sm=1 tr=0 ts=6b0de941 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=t7f8eNB_dtoVRbBvnb4A:9 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: f-JdNG7kVyzJGR2k_K9ptDY7-4PefIY4
X-Proofpoint-GUID: f-JdNG7kVyzJGR2k_K9ptDY7-4PefIY4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXyIhS5jeLCXxy
 Z1EySWvMRFzwoLQiF6c3/iHQvOzsCnE5g9YszeaeZBW9nG55/TFrQ/aWlb+SSWVQaEl9fFY3SeU
 TWqvV4CGYw4eHsbJMEW2bFpqZPHXCw4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX8Br2YsC9sMtE
 zfRupAONZpYZlVHVQBC/pHIBD4yvoX6n+B5dXyR5FiWIHFdJXu1E/ndAQlno+nXFuzxxwYdzFcf
 yCFoNwjpIurHNLykT61Qd6ANCJ9P/1Asnly0xZ41J8qkUvKv3jcPVDH/8Yhw6mA0S7hXwm4UL84
 SFWgGmeRzuA0evDloPu5/5qVe9Btj8soWFxzQ9TNvqtyjeAEI1/WD1pbUtzYLq8d3aNgxF7aoi5
 e9SU0O5lViOfFQftlPsRWqhJpulzL/EKCQvJ2QmUps9CO70vvQu2i9KX0v5e6UZ6eIg+KWM9yt+
 IdrFhwPQ4SejfA/sWHEUxkJuG78cWJCcstUbozQGiTXIDE3hrnMfLlScCmfzmQbNoubvDRJ9RIv
 JG8kRdlGZI4NNmebuoHAJPhm+mntdKi64lmzY0C3R4U3cUkS70FB1a6BHjLDqyj/UezdRdBJaEB
 EyzCmbF+5CX0X6RbH5A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

The WSA Playback BE on glymur-crd carries 4 WSA speakers plus their V/I
sense feedback for speaker protection, which works out to 18 codec DAIs
on one link (4 speakers x 2 DAIs + 8 SoundWire ports + 2 WSA-macro
DAIs). The current 12-entry default ch_maps reject the link up front.

Grow the three default tables and the cap from 12 to 18.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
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

