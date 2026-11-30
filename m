Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073800;
	b=npHCLbOxmtHD4Q1H29EAPGnRbOe/jwyPKckp68VJu3JuK/gakkSJyKjYmeOKOHyKf9fz
	 D9ojCkySK2yK3I6/10VQJ2K7SsoyAnf5T3fJRpk46ZRYMe3giBToUbesnHmqXVPK4FVg6
	 9MG51kgH/lrRM9QjnXZFd4y4jAlIgtKn6/DpOX5//Ay4rxqGUN6DYf9svhPJsrfHeAEPq
	 emib5+NL84wDFFUPdin9gh1il3GeAbMCxZXqwiBu4D3ljG1x+dhKUkzrnewUdqs1tf9Xy
	 PEblDdsQEM+wd7ALQjvxtDyFnpFPSp/ZZtW/U2S3FlUw9Tm2j//4OM+b37M8emcklBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073800;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=kXiMIdPjeX4sfsSz4XrcnmLF9xF+q7IqA3WukerZn/YXQfeQogJ+br+UbPp8RYL+0Q5w
	 mMpTD1+cbxYOBhEj6S49dB00Et4HTLxvYsNgjhXCfxFbS36zms/aa/rhVCPYLkHlQ7bcB
	 cnwe3//Jst5BK0qizEwcD/kGArOq9Z6350onAOc7bZneS6Sn722Z0Yi2NN/5kCEQwdqw+
	 XsI30xmHNU6Gp7DPKTEFuWxi4QgKv2sCOkGtSCDun9OG3WGrGvNFZ0wkelefCXUK+H1+z
	 3WEf8I8GmQx/qRh7hi6OeArSgYZDQEaPUjRbEEtEIoErepou/k/600553kme81XOosQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUvuA5OY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A047606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A047606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZ5IcVPi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TUvuA5OY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQNVB3186545
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=EZ5IcVPimevlvxqcwt6YwtGNH/k
	92kFHYmThNOc1+xZet1CQ0+ZOlMDOs1y6kGmqKX4SUzwesGDrBsRInmLPdP5pAx5
	q4sYhhbY4YD9Qv8uibATmPKcREh4n6xFT0/N58mOsP8kOI1Nc5f+xS2d4C67yNhd
	SVGc0bEQbY5FJ4WOm95eop5UTaLQuoSNnkSpz7CFYb7zxT+AUfK5ynrURCe1gX4J
	EgwlX2FYiFnPw5bhyPVtjZaOvCEvjkOEoVP11juLsLYKF4fuLuif952PX+ZPrsla
	w2Zi7+DM7FcLR8q3UeJKXhAoi0zrWFt2Zjyncf/zWKF2yjVgGcenvUVfarw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu9td-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:19 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495c71055bso1088899685a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073799; x=1796678599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=TUvuA5OYU3KEAo6nq4g5UoS66YzIsLXPWElEBFMSYyTQPK1BRDceSi0rstH0BS+Vc7
         ZKv1Mslt2qznPyEWdJxyadz1es0D5Vs5Xxj1L/ZS6JpNKJIoZGyFhg9NNagEbtRlY3zz
         +YvpHv+adqCczdPix62vxmjhMi4qc9nLGhoGs2nePFGeD1CV60YH8MuYiq0D1hqlPSDV
         NhEQquoVe0eLpyzCAxNYPtMor3A08ZON9u7cszlf4+V1nNsOZo/RrLxthYVhVB0EGCEH
         G0qdg/q/f5XNnhGbm5c4t1vyYDDyH1URgHVDQ4AvVYlIAKMST79Ajh5qYwHDgghXqxRR
         H8rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073799; x=1796678599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=d7S4KpH6R1i36UVpwybmduC1ZRKkTmrivSiR5Bq26AHKwM3pGq1tE2QExwaJprm8bm
         h6av1Gdp4pfhPi+S+2oOw/L11///zVFu5xhFlLdWESg7BA81CJap9RcHUHACOIDBisFk
         LyuvjeudR/VRAwljgCs4qA0wjILYmxmPK7ryDq2MLjBTH9TuErmNeo6QqTPoDEeBSnWb
         TiA1rWjOOP2i+UvliTB423vC25afX3yTRzAsANTfMXsuhBQ5I+3kVsNa2FdzoJ2o0pG9
         M0a63sqir4ok92tmJcYk7a93D2ZsCwo3SGvUDxF2UwddBzlWvt0i6wl9vvJZdsjtpmhK
         /eFg==
X-Forwarded-Encrypted: i=1; AL+hErHXP5yQSLOtqoQ5aPnTkuXuiXYX9pLPLe7X7dhPD2mG37xSijkMfIO3QXoYGJ2WJV720DztGrY9sxLAvV8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BKr3thbuRzQOdsY9vqoSDNwqkYeZDSgZhv2+sep/A1qx2ByFE
	nnVKVKFlk7Unx70+18R4Jg6Bbs9Gy/Rz38cwc5RBZS67OeIrC8OBNdCgZmk297Y749D429hmkzm
	+hT2P+15wGrvHk65jC5sqACD0yhuyGULJX8/G+Zv4WnOQhEwMREQdI9laP44BrIGkDkQ=
X-Gm-Gg: AZFdTZcF9wqIhdjlGjCwS6UBrikt1FsQRxuHS1z7ZMELdgC68l1Fuk+ggvvOx4o+oFb
	mKaL3aYsORduU8oN6XzfMSbg7Y6by1IpgkGhR9edO+NXzOfoC1YXAX6dakVD13H9Wb8pHQW6zPK
	Op5FtbHY/3gKORAYo4IHU7LQJoDoM4ZidanfrjtidQS1VvdTsKPnYMDlGYx3X5T5I8RnezH+wXw
	TGUjdZPY7v+xzmX6+tBSO+OTe6RaMc8OSXrl2y3hKAKdF9glHdd2iikYFRg7g4pgtuwBFe1Abwo
	V9RbCnjAJRPr24oJVZQwZU7DaqHjoIMTw/oJrB5TO7J0/Zbxp7FQT9kE6Iem9g+7lNpQEu1X6S8
	2cK69La9oRJQsrLjsT5/HAXBPJFUpkUMxIksAi+WQXIq5o6D1U/hMNOl8TCbxblHZ
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr6818084385a.29.1796073798756;
        Mon, 30 Nov 2026 13:23:18 -0800 (PST)
X-Received: by 2002:a05:620a:450e:b0:947:b201:fadb with SMTP id af79cd13be357-949ba9b7434mr6818079285a.29.1796073798275;
        Mon, 30 Nov 2026 13:23:18 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:17 -0800 (PST)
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
        alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH v3 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Mon, 30 Nov 2026 21:22:39 +0000
Message-ID: <20261130212258.7376-6-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX2vhU6xLtJIZM
 32fxF4lAWa2/S7RVqaHRwv0i4H2g4WIKs42x2nMaEDChSFXqAwWrN1skNtUG/MANEtrKq+RGcpb
 caAwPtsneWIk9Mfv/2lJgy/hVCAjbXA=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0de947 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: GWLAx3iPFxrnxpSs41X6KLTuwU0PAlnQ
X-Proofpoint-GUID: GWLAx3iPFxrnxpSs41X6KLTuwU0PAlnQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzP8oTEqwdHJX
 cQRGFby0Hho7ewfflS/nEIi1EvbWCWqQhOf5DCnPPpJDnZhX1dlOAJMLmsOa4LKeq7Y6Bo+hhO9
 X7vwEJagWb7ghT5fRNTqMr39c+K/AB6lBV/pSRJOJuGFq3tpTSvo9ma6uamX0gyhkkvY+yJgUed
 S2TbMToNQqZ43dxHxVtTOhTREpFuHZ9zQwej6y9LTLmRwMBo1UGBXphSapN7y4M1B6xlLBAQPeo
 AvubG1KFs3PwsAyAX9t6yhUfgu4A0VtUZ8SbgRyDE0PJcef+l/5iygYdpTBGyG2Wccl2Jyj6AS1
 SIbcnOFNlmS7vmMO5dymgIotV9xXOBQSCXiJSZAqdTYxrguu8/Nu5fdRfD6KKamdaoD+HYhYB7b
 8oYmkC73P1Id7NF4HjvQ+2g3kQ0/A1cHWj3Nf5uzuX8L6WLbu2Nef/pd8EqYktFvX3d+0hGx2up
 jas3k9c0voMtwwzkkXQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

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

