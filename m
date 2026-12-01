Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129289;
	b=VX/pW722SivdTR9baXX7tJmKGTml2+GaknovKz0ts96D0Tjczjgb135iIgsegGSsTGEh
	 y3N9cTxDb8NbTljpJ7mKGSlRyq0XlsssLXvQ1ttozD5NLvt53bSV2AFthR5Fa6yww59T1
	 upc93SeqKbq4HeBNhEXu5UhlMoJTs9nQTpuEkgBAxDh3rlqPm5GmDsIG4yN1L6DMGLhYS
	 Hg5exN9nC2pgkm/ed8+rRAM5EgojVSlC+JYrg3+77rTBPUPgPrDXWbrd3u77mYqbcQ+sp
	 HUZWEhIfAPvCpwWgWnptwIr14LxGXAKhW6seYXALnxFneS+VEktVztsjW7x3hqJL5Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
	b=Ol+pAf8n4ldfssZMT5C/XKn8wkI3UN/Bjxel2asScjSh8vWscM08rtAxYyKvlLNtw0r/
	 gp/mpGKO4uKCcoT1Nc4CQBcbcfEJnFMbYmXTWcywZ2GqAd8qDkFX6NYYWbrxA1d/FwFDA
	 dgj6YUWKUpbT0JD68l0p5UdIe9Z1djwWjDXsnpHSQ12NO818ZQNZX95huAdYfCGfBIntS
	 yJaQrEVhW3LUWHR7MSGyZ9K5ni8vNBJb5HHaKuMn1JXa2HV5z++Ld5nm+J26KYGpwh3tk
	 GX0K2Lk34WNScbO4QA2oc4902Oy8d/tX7AAIf48WSqiMVVFwIEUwFmDTXWMEg2kT0Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OF56KjWt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F79606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F79606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GOLgXQRU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OF56KjWt
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQaOD1379128
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:48:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=dq0MT/nhP9k
	yrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=; b=GOLgXQRU3jZYEFjC9cei1dkPzFy
	JMlSg4o1GU3/DsJYpjIWcrPxiIEsOEwvcpYkcwGyAADpcylbiJgb0h9Ljx7mCclG
	DV50vbEnOj8IBQUoF1L0jVf7BAD+qhJpCTsxA3YmDYQV+Ij3fsTIF+2EQrpCJcKt
	63lKeChGdW4OnF6mXOqGer+hFH7RqTrUZY2NaBkvSuqD71aEnJpXGid15CawAMBJ
	aH1D9Yxhqjf8Eif2xOYHmZYON2Jpx4vmtbnFsY6DkvTSUFOI0nX6Nm+5+aQmjdv+
	0St8qr1gR2p8mGHFttA88Ej4AwO10/+kBbXrwvA7h1gOz4HyuNBJfGWChjQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbkbgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:48:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so2244651885a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129288; x=1796734088; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=OF56KjWtpYabHCzHUM6ewc/0RLtABlVvohGSXyRmImUFX5MsHXx0JII9e9hWKffjkX
         8yLUzLW39U3fYocuBoyALhwtmRxbFbKVJzNjtKr9DZrfqQUIP4LYv4Zc0mwX9oH1h5/O
         aL/mtTIoFd2D8yZW46Qcgj3q9amAnO+C6bFfdxySy3gfOLvOFtxL9iQJ9oUSV8HWIxKz
         H4SrD1oAn5QibUh9WUAiEZ+A7ANcoZnFkGlEov0WIV/a8YAdc9jWphIPW3ABz4I04++R
         rzPCWn+xUOyAqHs5hmTYOSsEzy10fZLVdRRR3ts/xzSi5xvR2UMO0eYwKYGqHfCeeSN4
         IkZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129288; x=1796734088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dq0MT/nhP9kyrpQOEAtSEFac9QlsD7LbiwWw+vwZE+w=;
        b=ywKGmY5yLiLDD/RrvUmCN0JcrRcsaWzSlEg8C08vlMcAgjaqVK/YLIjEkSedJNW7Us
         +oKveMX8aKh2DS+ThB3KK9Y/ADrrpsj1nmVQMPP8S0HQ5BIVQtMnBYs4+eEHYoVD0waA
         ktXn3wB6sRPpPqoxBugKCpJXY8USwBI9mYXCIszbfQh0hdUu2VhS9qLvtVHGnTAh7pi+
         uaGUCBmgE35AYTknQ3fwCdwWzL6r0aizwvH/oVw2/Q9EgDli6yMpRwzfI7+B6g8bPqjb
         lUwytdeYDqNKisTpU9jilgWqucWVa1jAPdruUitZoshEQzmj2hr+VFLbQ5R0sQGWjlfC
         IOgg==
X-Forwarded-Encrypted: i=1; AL+hErGhnPOjIh3enMxvxjLqavRZTNnN0faQIs/rWg8MV7kq1aS07gw5A+VmkVwia6LwfqXwLiVdTDPRks41ZVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8H3pl95HqPR3i6jyPHcq8SHmsEICkCub1yQXWX/Hw3/IL0LtIH
	8qw5CMjAtMvlXn10ePbS7eBrafKfSexKJgaYOqBoo98viDyqEEnNceu2Z64CBhX9ZeDyGuLsQbn
	eH6Z3x6p0XZx7zWI8TOGUGhCs9dZMXgNdPVGR7Euc+Rk3cKi3ZkQY4Zyeik1DnfylSt8=
X-Gm-Gg: AZFdTZeG8K/xsHnweYWyEk7yW6er9TkIyJnU2IqreG39CfXWrf5NZMjb21UB7bre3dn
	3ZuGalvXNpe9THHGLNcjHylCcCLt7xchDLdXFpjua+ruc0Wu3GEMz5WMxfRLEwZF9h5F28DYSz9
	rgmvaPsAV1gXsmI1Y71JeCmSTQt/jz5albf5dGrHxSeYpwjl+wKXV6qRRVdkpnXjV4Y4w3ZP8X5
	8gclASyZfKjkcavQHAy2eFWLlec/H0BYMaOCRMmU3Ag+VhycC/c2R0NHDYwvcvKJ1i/ZNcSRjW+
	sZoz3yOCeM2iLgaiXxr0yOcbo91CFFn1wJ3om6k4DGuaYCz3HsBbyPO6pwepSckl1bO14sZvl6w
	tfa/5DWncbnZTXFOGU10WCydJSenCpCXPq7J/90LWuo425GFOBOnPOfXtOlLdfVrx
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id af79cd13be357-949ba99cb1dmr6737494985a.28.1796129287714;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
X-Received: by 2002:a05:620a:2907:b0:943:f3d6:8e89 with SMTP id af79cd13be357-949ba99cb1dmr6737489485a.28.1796129287214;
        Tue, 01 Dec 2026 04:48:07 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:06 -0800 (PST)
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
Subject: [PATCH v4 01/24] ASoC: soc-core: bump MAX_DEFAULT_CH_MAP_SIZE to 18
Date: Tue,  1 Dec 2026 12:47:30 +0000
Message-ID: <20261201124753.196748-2-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ec208 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=yC-0_ovQAAAA:8 a=t7f8eNB_dtoVRbBvnb4A:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX6empyrBHnflm
 tFGenT4sGicQXKE+XxpPwU2IDj3KlvDV+1Ecij1BIg9kVzEKUnyF9YUc5lLsL3jOgaZ+fnjC2Ql
 60jy2eTePikMzlPQr7wYPExiGFFX0rA=
X-Proofpoint-GUID: U5izALqf1uogB6McBJhR4-biabSkUaQm
X-Proofpoint-ORIG-GUID: U5izALqf1uogB6McBJhR4-biabSkUaQm
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXwH9mv06XsDkV
 ZdugZCe6LeqqwXwXy5JwAACZhdp89y2vXiL/oYL0YWsZSShd0nRqwN27TqDlS6yBdyM2+oSIWYs
 N8PM7j2cxGfNxoWPsIPopjrOABNxYnaDTFTp5EetfwfmO6NUhInrOZKzlnUJ/76BfbbPJoKaUBB
 OytgTFlDVCJKffpLjMhjaxy5f4mTvLsbxn4wWAdBOqh9EKjR43o3kAILdcqQrGTYWlYfK8LSHKo
 ku8Zust9Zl8U979nB13N+HjU7O/8qy6Prm1wHO+gWRYSypbq75MiEvcaKvxFB+EMeBdScoYAG1+
 Lo0tuNCqcKfyRJuzcz7fSBwt82FyjMQAwjM4Q7x7vho8/Wjdy5JsYcB7O/Jvlvf6Lq+jkj+N2/s
 dhBC0I9jwEbVVYTB9vM42DxBcdQ0QIw4+8r6JZ43mC7/uaZoYLB5Y4tPkxyIXW4cFAlS+/kaSRQ
 /z8IxvIuxdWNGEP0ipA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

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

