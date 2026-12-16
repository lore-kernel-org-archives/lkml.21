Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408234;
	b=tn5jyVcbMab1cVsjL1puZGztI/Eb1uIpTX2TEhtt3HLdwHzLX6gm9vrULyYExjx42j+f
	 o1sZmPChB35fYW0cZ1hGAoY17UcyAZPfz8MNTwruG3ra3tNJ1PgLAYU1clOP9XD7ul6/i
	 XrktHaesROlZJP/DL0f0e2oqV2JSRUYcabZJNifoW30d1ZiD+jl2YwFiL3h2B/PQxrhW9
	 MnQEAPrKh1W2kW+aS0RSdgA6phxkt25xtrbC7fqzrry0usp4Qs8ej+4RLWAOUZE7jqckm
	 z152pjvxZG+XuO0n9d/9fwKZfBu1ANbbhMGadXyrV8uIiF1A2dn2QLLDY6Ro+0LjCdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408234;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
	b=DanZc8re34i3jjoUupdpxri6mgCghi1JIRT488YCcHaSdRspgakuiWobH5AtT8/nnJyi
	 oKSLRHeMHYWak6XQjKhmXlL/w5QJ9mGkjYwVJHTtiig36QfWZIffGAxxnfVYKSNxfvPNE
	 WeYTP0WzM4L9wpj3TqSCIoiahWKDaCMpxPxPhYJMygM67NEg2bEeF8OQZEsBJK9Ecpp3Q
	 2oRgBN1iz+J760+3yuJNoqP3cKfK8aUcPBPGr/3AyRYqGe8sCYlIn6hl1dyD9NVWzUEJX
	 qYeCLpgvT091FFt1n+Izw2JZ9F+FvGdOhcr9Ij19qlHO1V3ptOPJFNUqCOWDUwA/yTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3EF606A6B7
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A3EF606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCg+iCE3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KvvgqZ5j
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7baB92148113
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mEdyDfpSnji
	Ni75pwVvixguKB8znmyWxwcul3WuSZHo=; b=lCg+iCE3mlqHTJxxtXnIUGOhrvr
	ouJloCPzP3OAF+9YqvWNJLXGerpsVlUwfW8btcskI9QBLLRgu/eVOGT33Nxo95dK
	O9t3INDW2K0Uo+MYVPpJ0uIUvaABh9VBKIQfGM7sO5J1DdkGd+pd8ymp5L/JTbaQ
	kyqJ4SdBHZK4MRzxRP8ncSTk89+IJrXNPt1jNHztD8WwbAu55C9urzVEiVIcRd80
	0K3miDoWa2Usb2XZQs1S+DlqLwb88lVpnp9641bQAAnAcr39ks/tIH4GcVuwSqD0
	3QIAPYNqaPtPhj9kPado9Ra19XCxWlxhxp2fk8cVR77OEKxvKC1/0s/K5Qw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sp22-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:03:53 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so352193241.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797408233; x=1798013033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=KvvgqZ5jfY9Uz/+qlNoxTVzK7mHRv3KDqPSB/x8ehn/0US3EpWdKzHibgTZlhXPPrt
         UhgJiCu8c1R4MgsnhQnH4FgDlFfwN1x9wcRQ7hFaNICTNTHtFVA81ZDSa1ZBI5xBaS7J
         VoHJBEKifQfttG6ruGWD8uebnxRQO4m3wRhnCm9fOZaUVAJIUR/bA+8mNjZNNPJJJYGW
         FSEvWegXnTvsJudJxwNmrSUtwKPJMygOiVbvxoy/9jGCo2YNRMoldprsZq0Sl+ru9rJH
         IbC66MuTDzIrjoGxMoVJ9yVdzUIHqTm0zErpr3s5H2hESy8ip4oEoy3z1W7SPkW1s3E2
         llaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408233; x=1798013033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mEdyDfpSnjiNi75pwVvixguKB8znmyWxwcul3WuSZHo=;
        b=CwEnoFuSXSPR17FP7tPM+hPweRI7ZQpVZenhQSggJigZ/KX/w37OmqTPXjOCKYMKq0
         pDguA247BzS823E66oldEQCzgcGMxZFEIostHh/YbUwViAdoLBtTaakEOyD8ch2xbl7p
         AnNAR7xNZgh2DA3K/4L0nXqAoS/Tqqxvc1YN7to82kpNiwNpjPv93vp2+RyWM8tcvSzm
         531Qli80rDyGSX/45m3E+nRmqu2VMAdj+IFm5lVVTSJl5e0pDvXGIu22nddhKEQISTyL
         xmkJVcYHJnXvaQj4y2Ws1OahuIKk6rRJO4m8XApG09+WDz21wdLUftNUv1kQ0+JKhkce
         ADcg==
X-Forwarded-Encrypted: i=1; AL+hErHuJP9EhFE5e9N0G0mquOuYEQjdAK9dYyVwfk9t+1H1GGhIQe8RVxxtbe8SyBkY7b8eCJIPrZK5jxRan9U=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuwO97yVoULHG+rNREGoVoaac71zKw0NUZy68LwwEXIrG/mXrm
	zaAbhpERyChjPONV4A1+DLBALKTKRaR/J/KFAmBOVYcFtx5+WNZaz6DgvziON7pJkUOoauhIDTx
	dBp8SbVKA4vhQdMRDjGI95G3kYvpX0hHKgzcB3YZcaXkil38vMHOqtwpQINEGgsbSqec=
X-Gm-Gg: AZFdTZf36yT39RrjFoJQ367yWv8q4Tu70ohBWNeYd4TKNaaImq3AZ9NVRvOKYiLbdbd
	BIHwBXSfY0RQt/t9h8sfYdTK/dKJbO1cJ+uiaD+VDbTJLmZcUK5GkF/tymEh7QtC1DKNgc8RKXR
	yhFLWt0OAsApnto9XQ9luvqDlnKwhXxmRHjjxHNUJwfeA5PtceWbWlOxMlaqzzVesQJR27QnpJX
	Fj9lP/w31kDMjcu1yLMhGKj12KIHrq2gjE9vChc/mBU1qbLRVd9qWV+4X5BdeFm+wikww1Jn0Ps
	yowv/1VRZJ/zI/AC4Gfwd6eC3voYFY1XXsbrPJEUkCOoP0bAcow8Hp2ig+Dwmv+PtUhih7ybfqU
	Ak/NHer3zUfZ4DWiVzQzRibcA/8N7cRYokmOly/fGfguK6bIBxN9yem90H3UqperXzMdjgC+0vt
	s=
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440437137.21.1797408232681;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
X-Received: by 2002:a05:6102:dd0:b0:7db:341e:8da8 with SMTP id ada2fe7eead31-7dbd25a25f5mr440426137.21.1797408232104;
        Wed, 16 Dec 2026 00:03:52 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm4012574f8f.40.2026.12.16.00.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:03:51 -0800 (PST)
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
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v6 06/25] ASoC: dt-bindings: qcom,wsa883x: allow one sound DAI cell
Date: Wed, 16 Dec 2026 08:03:04 +0000
Message-ID: <20261216080323.19893-7-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfXzrib2p3yyA8u
 UqyLSzjIeI6zDmfO+bU/Lxyu8Ip6qThyOWE7IbI7KW1WGH6TmuaR1Ql/V+8Z+IgPCH72r+gGSk8
 13Dw+vsR+F/pNCH8pwMs/OUNuepFiY5aHsrndadsPWw9N6LiN+qzZSCjUgcX4nslCzhD3PJhEDx
 rJk1uBSMYKG0psCpDlw5GNydCxYGYnPC73wgU+hMXG5kt7QTI8gwV8DM/DLO6E1Yv+FaQV6tPBF
 j1OVYuCxk3/jzXNyQyhHdGbmMInezdA+jQhnP/q9LK6Qh/7lq8BlMsNz7Ua09Vr/Z6yx3OJLpue
 XvMEbqQaXmQ+mjftXMrSxfvyA7V5ycq8E3pGhSuGVfy3Njg3HrQlc7cYZoreaxvmPdetK+0pv4r
 IlpuJkUmRVvyGweg9hHO78cqcbiObKSxZlXZGIvo6bmnHLvz8NMoUxodn+HPEkjTXIpBkuhdeyU
 DRWRxG0UHDqA/4UjK4w==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2245e9 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=OvKpkuo21zVkkKGiR0gA:9 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMSBTYWx0ZWRfX+n6mIGDMk0eY
 +GudRSQWdis0pQeAntF/MFyZpMfFeQ1GLHNSGftLAiLHPqUquxYpqlbYxaYvgnBZ6COrPRijciH
 W2AvJCmJtJJ0yFUd8YHrLLL2dON2xIU=
X-Proofpoint-ORIG-GUID: pJEiPdTSPbHV71JTvkeDI2_BGxFIKcQp
X-Proofpoint-GUID: pJEiPdTSPbHV71JTvkeDI2_BGxFIKcQp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160031

Mirror the wsa8840 binding: boards that wire up the VI sense capture
DAI must address playback and capture separately, so permit
#sound-dai-cells = 1.

Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
index 098f1df62c8c..c60b3fc3c023 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa883x.yaml
@@ -48,7 +48,10 @@ properties:
     const: 0
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
 required:
   - compatible
-- 
2.53.0

