Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129296;
	b=BqggCylL/6Q4U3H6VbtvbfrEsmldb2Q/ia/WcR6hlnUABCh7/t3XkDESugNb6n6N/Yok
	 7s6MjU7BDW/4eoj8n/CQTu5s6z5TcUj68dyx7wMaKb/w/Mq5uB2sbWNqoGvUtgIcR1k+t
	 l4JiwLx0jUc6eLDytrjETg7wgdTW8QpX1DkEQWQ3UC9RwpkBR9rhO6wuji5X5V7+yc/4b
	 k5K1BJ6jedTykJxZchj9LBTv7s+Mfwb86/2f4aYLh/uVJsw9dyTIKU2UGRdeKIMXQ0t5T
	 P/iGhepoxFWQzeHjXJM8KDBS/jW/M2ZBOB928j/VVlaZc4mcjBkb/DjmhP3JNoawTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=WOZKlGMJHcfE9aS0AKYoI14o8Rs0SMYe4wa0TMqUBhygrwv2MDcDtNAaNoBiH36sDSS8
	 F2NFWNF8I9IM5o4/HrtwsyTH4ljGeuk8z8i3RYVJMCIyoL1h7D1m/ECGA/XQ7XdVAxsSn
	 gSokMqvBiCU7O/q7jWofnLt/tZlryYdKBEjdPW+/k6g0Dvs9m/ziL1UC5K/lj12zRZtxW
	 vc3NVLkQ0bJJR4gJUCmEpwB08r5BD4n0UP4Y8r1j39EyW5AzTAuIqYZIsfErTOJMEeDSW
	 5WG9uEQ54YHpAPoT3yU4foTfGUM3nHrBVipLTsJgHZgWyVN0w2Z6aRjmba3dHQzXNCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K//I/jmt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVNxh3JO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C6160A2607
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C6160A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K//I/jmt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVNxh3JO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7Rj3856881
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=K//I/jmt3jMYAw18dARgdB/xaXB
	Nxc1Q1Gq9AyM1yFaIQS9lZH4HRKuqTP22iDI/ORiMTxN+forwlubGv3nwQAtsJc/
	DxC/AiGoUyERJJsAVjYrIM46E9CRLrJ19InAzATPWl/1lJlH8UviB1+r+0b+pcKc
	4FQJfkTbuu3m6sqDMSBEd/+OwxAnwfTWZVbH6yJwXMr/plpGA2s52XwqKmSg7FwA
	vBcDa3pf7F8Ju10fBaSvWSgnH+UzLbLIrqrII3kGC5Vt3ag6AhhTzk9e1V/g2MKb
	hEmXMp9LIjKkni7XVmNWgHAuLA5NmvKT8PrXe+9J5PPlDbkQ0IUEiT6zgMg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14h5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so1140923885a.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129293; x=1796734093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=UVNxh3JO2Wy2O2fzytr3yo4YW2+H1qhicWje/iKdchTVK65MqvOv5YAJl/DEi2RvEA
         fM6yK98wMByi4q5UxtTd9moyvy3rBAxCnXmxb/tRpvIum0NnzzWcQKiaczNJeo3NkPo2
         HbaQAgJn5Djr0T962kSXPjsN9oq1RV2BMLp+cCT1o6i2bgSUiiqPnoRfgiJ0wbwTOwC8
         vLusnH6XMozRcqt946MBTOy1ahzM/j9ut/wwTdsJ6KwAGhTbrmFsuRoBZmcvwXoTBY12
         m/NEeWhIIjsUrXnY6oDmDsTN6SXWAKC71auyqnFN5z8ZmgKGwiqYfrLXdGTR31tPkG+p
         5PQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129293; x=1796734093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=KnAbdHkm0hSJ1EnqKym/O+XO7dQCSmOoK+uuB/6W6+ynisuFhoD7kiuswKcVF4CwKj
         hB6Rpxz8Puw/XIgnHn3otte8dr2BJ7/ptcbc/AnaJmsenDaEivfuTu+ekBYHHbUru1gr
         bgk1cByNtaLekPixGymw4yomT/pmOxK3ZKcpGhJqgtWjKNjlueqmrFcyInPcihEz7ADK
         FOfGaqkbD31DRwp004TmtB48J7hW7c+PCbF8dx83aPf5eAC0a+Z/l3GUsl4rfP86ugid
         M8KZqLibGl5OwW2HXPKVLZrfv/uJc+X1CMWRrt1M1asHtdHzW2chzFAHUpbgcwMgyq8M
         5dLA==
X-Forwarded-Encrypted: i=1; AL+hErFmTgFV7PtiitYg1SpSUNcpF8L+rcDakSyWaF/iY6CE/vxwTu9nI2dnBstwpDWo6yICLQrf073PNFLvH24=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wtuOvdNgaavpMozm/2Pr7c0K0ncFTOrPl/O24dY/uIAu1S9FB
	SIaUGygWTbyscj1uzump0+RyB64Ej8aq8nuODjniLbtr9BnLW4JQa+55kPyKrq4cm7X1Rdun69T
	QwyIfaB1jNaYZACx5e+XWiCIeat4GUnwLiuP5cks/xwxwKUWiiIYYzvIhmEpF312gOkI=
X-Gm-Gg: AZFdTZdtU1eMOC+nlOn0MzARi2bY1BOnnPsC7SlKXAvIsIswxxfARnYUm1+8cbcq3Vg
	t9jX+lY2rHpeDsZJ3srlrXH1nkuV97YcxRG0ri2e1ZUlY1iZBbnaT4Q5iDjjzf9hWiJAl9oZTbB
	3nYeKrnp/AGpXwpzyD4YRNhaSADBeCYs5359OUi0X4lR02KwBTMT8uWoLc8QH2zjuiMQbUCgb4a
	p6Infv1dfozdFwLNgfO2XKCX0nx1I9k6Bfz2K+MXb0U0N7zBFcbwJRy0gDl2w44+JfyGHUT4AzV
	YQcbid4biGUqBgXGzegrSOckbZJBpR1FVJcIm5iceOlx8NyKyDTzyfmjMfZW0bWTZtkTBRBv1+t
	yp2pZ8LN5+BxYFYGNx8Pirvinm/ttVFabrksTJZd90DbNkGWQw/UAFx+A057qdWnF
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129437885a.15.1796129293569;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129432285a.15.1796129293097;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:12 -0800 (PST)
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
Subject: [PATCH v4 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Tue,  1 Dec 2026 12:47:34 +0000
Message-ID: <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: bZQyjp7Vc1ITiXRuqR2RWVb1L-4Ztix5
X-Proofpoint-GUID: bZQyjp7Vc1ITiXRuqR2RWVb1L-4Ztix5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1P6P+G9IXnGM
 AxGxfOCdQSoXp5Sstu6enfimW89vBJVNmvzsgvhM4m3gi3OdsZ1uau91uyfjXSSjvYwXrMeToYg
 e5kmqdYfAutGNo3fWSPQ3TETSxdF9OUzf5Vr0Ot92WQwh4Ip/axwGjp1lsEdS5lqpQe6z5qu9QD
 PMSDLWR17ttms9seo+Ib9y2sgDGh2J7ueQRITxM+cLLMauvNyhuXz58AGfW4CZB0h3Eon6X6zxh
 o4Pyp/ENIpG8yGro3UN9G2TvXGws/mlfwvvxAxsHFyGZZmOQZ1he7349hovY58I9oK6no2UVTyw
 ogA8F122sR06O+6XI0pQ9055tpraTeyRabx1sCxQMsQb576Tw/WOfQZryjVuyzin5VubORCYENW
 05Wg2Fzsk7Yr8vXRCum4gWdi2LENH8lH7j6XBwSvQxGBGCn0p9BG/9LU8cQQbCPhgPrp8nyspEl
 AIKLr5Hrs/tp66ZppPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX4XhgCO/WGtk7
 oz3prMGrokGOVZYIQYfBaUe9iqbiLEdBxFSROSOYKMQvfCHgQhwlr700gfE+autjKTLZgV93N8S
 He42MzfYcZRD0clykl25sR0nAv9+4D0=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec20e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

