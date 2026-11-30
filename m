Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073831;
	b=ZLGNuAYV8ynAwQHEqpDX0X189TE2BZTU5yB+XTQc7BqOjj3x0BI7LPks6RFnJTYZRK37
	 ugupfkKCI8WNlE78xKAUvwsAp/WHUECwTWesQo/B2VQ84d+W/rWkcMAHGphcC9yGhnNoO
	 FzbsN/0YuTvit+cGGFxOCha+fbfNJcs43ANoJ0sGIuqb+aBBs5JidWv2bI62numSSN7AT
	 v+31tIj8UM7R7XvIzTgh5lhfl34VOPfKYqeorSoAWAvcn7FUdFWRSXAniqZHDwQ+pxLwo
	 QCyqc6se7lAGEj56aiMkXtXo1utmDbsi9CUtWUcThA2kxSE8e2VzIbsaFflgsBcfG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
	b=ldVjRwb+HOy9YyNNX9hDcA0qFNoL0j7ZsSwzSlQQ9u6lGyG20idf8B+uu+mR5B9yuEnM
	 3NQtiJbrDWUw/nXEHCafkuw0mCS+6LZ6F7OGapM705P21FPwMjbztKHRCM3uI880cKp/P
	 PugU98DWzOmpKL0jcKAPyX4iHI/FOGnUPE4O10rUCYpqZl6CvXQkJ421BGVC9La59+Fl9
	 ASF5ddSP4o1T3r9pbnhjQU2o7VM/CwVKQr9knh/HrZc/oww7aC1jAEJDYPuKm2wkaZyb8
	 cWqDdNSMCJDq2RKVhbBtcm/JGTH8nk7w7wyMgEvbRhWoh9APn2boegA82NqEsUtn/sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IL9KtU/e";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erE+OyKp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4853A60A262B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4853A60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IL9KtU/e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=erE+OyKp
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQaGc1193370
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=BPVuQqCEwTK
	kNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=; b=IL9KtU/eAJsDlYLND2xaTFKswxE
	rZx0iZZkMeL6icJ8ppWIvaE8Bpqyzl33eX7OnXKp6JQ2ITOBfRkmilX4Vo7TN5PG
	+IxL6zj2gddWaOrK+ZKHGv5wbwRQcHs8dYwpvM5W3Cl0/lr3NfLN4xK74HrQhqag
	A9SX9olehQvY36qpjP292Lm9uh3vitP3NyxWPFJfUJzIwn2PRQqugI+krXcuguti
	subTToBVb/PtPmg7Cq9cBgmomVQhhjTp7kjrs1bTyHEzoZtudryaADQSsQ5rXVCy
	ydSEvS0GrGLELl0fvjR9WUoCyi5QuSG1Ocr6o/IBdBGMVUweuKHl6zOhwUg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphs54d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:23:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so1064899785a.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796073830; x=1796678630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=erE+OyKpPpS8Gpmf8HW3d32GK02aGL+ho4AXTOjMWja7QtUj0a+GvwvsWXT+K3F7Zz
         +2APoMRg+l3mG5akByA4jbSaDTJg54TAhjkHaJluusqNUU25glkp1zHvgk3PEWTLCzFu
         dBNL/aJDWefD64iFoqZ2EkOWL1/Eb4VGiAuEvEMtJsQTqRh/3yGfJh8GTewzH0i4eTJf
         NVhVvnISwKWa6XgV45/RhqieL4+1vdoBmn7TJfy8w1jC+wjjGfdZ+BeeWUbPytA+Hc5l
         tf6nxXWwp6tMeRswiAh1ncUtuKF9nK4Xsq/93GnhtCR9A11nB7Sew1wQE/qzTWdT5kBt
         AXpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073830; x=1796678630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BPVuQqCEwTKkNJNAl43Lvy3eNFj0EHr8eH3bGMa1eiA=;
        b=qqYj8jqNTEun1E+B6U/1zEz77ZfJGZuyNoQQCax8noSZ95YsC8Jsptvfaj1SBQE5rp
         xEXSHAqTPdGKX2RV0sOAjGQi6/XXPUMpQpUGKMcazR0SyWi/qHP52DteLxpNq5MRoaDH
         mia2PApBC0W9PrSvEjhqJDpjPJUdhedb3Nu6weS7o1VKMFfXnCz1p18aLhPqmt4hJhBJ
         j1O/L/D5kWI7Xiy0v1nbTWDAysD1yeN0mSg8Az6b+MYwq7pIM30xdcOJ4SULUO0jbKRV
         vK+nZR59c/Dn4o9fkZDWRqc7l992Q/7tE9xKm3AJgJfysLsQrdIHqA+lMlHJZWucPOB+
         IlcQ==
X-Forwarded-Encrypted: i=1; AL+hErFf5EOYA9lQEBam7WbTjIlTbVJJgMlIb9f4VGiVaTVt6sLbfxZSNhcI02htabsztlk/lo60kPS5RM6lDDo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CAkR4m7itWCB9u+eOwhOPUqELCgIaKL5/1Mck5PAiylr+6fzI
	m0/Lb7dfAzBZfaXE5NqGFGSZE0hDtwC/+ZoKQa8oOuNK/YMPvdzi3O8Sh15+bDgqwjpxsv78AWs
	2vDSrCG/0kJE4M8FrSHVV7QNMbzHrU6DJYxYLD2o92mNl3+b6zrHlmTs1x/VY7qdlMyA=
X-Gm-Gg: AZFdTZeErnPnTDVZeUJiyey56DGSs0q7FRWkX8S/gq0rg0q+0WRnqRf37varVd+dHxB
	oqQFYVtiTn2DXPcMA000LNv9ZkS3DMkB0tCVYl1XvL3f12iEs/PzRy3lokrauGjz07bqr6bCiAU
	O+wBOvE4zm/oldgiJcjPwRt8ncwAw7jEpnnX7GqNRuwiAVOjqjD0nZtftyinApEKpeQwXeblS7o
	UNocGH06Pr1hNMRIgwrmeB6RkKmREMxSIZsNzaPFE1Scnb4KUc+oxn8ns+cTip14qKwIvvq7lyC
	dpHQ61oi49eDg+f10dXH9kM2s3dQI2yLg9ssFooM2VoPM2Q4egamcD36PrzORno8hipYbhpWC3R
	VX6kCDUsQv5A3DISN88ydEDykyqNGxXyXtR2Z1xQ4fNVByQuA3+Qhn2x/2IYKjbIo
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5972245485a.24.1796073829641;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
X-Received: by 2002:a05:620a:2b99:b0:93f:dea:3b7e with SMTP id af79cd13be357-949ba9b7e59mr5972238985a.24.1796073829137;
        Mon, 30 Nov 2026 13:23:49 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm792580515e9.0.2026.11.30.13.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:23:48 -0800 (PST)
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
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v3 22/24] arm64: dts: qcom: glymur-crd: add WSA speaker protection VI feedback
Date: Mon, 30 Nov 2026 21:22:56 +0000
Message-ID: <20261130212258.7376-23-srinivas.kandagatla@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0de966 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=Iq1yyRatR_DTk_j4oukA:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: zdptULMbDDCOe1I1FKfJwqal3PF9VJOC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX3S2qP7n2Q1NJ
 bN5zYdla2r7gX/MB5qnC4fRwxUBJYoBaGJFK3E+h/ckgkb0hwsaqIoT387MBL9PvQzTRhbl5k2l
 Sn5Doenu2n08C9cktpsE1/A7fu89dVQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX/iwj/g+9k8r8
 zAE1Zi/PTZEaAZKxvTL1CSCic1r4oj4u2q8wAn7ziO0v6gcpmBwYffjhcF0a4k/M4d70f9z2a5p
 EaTfdGORVh4SQRKRxUwFDNdxwrWncqXaVCCZeMlY/Ds1YkCasxAQ2cFT4/qo8flSWpMyhK8aboY
 iQtOgSdVNOThz/27umSWF7Ptj0PL7LMszoyNlbqoR/kCURAc58NMTsvjcOoIt1Vu29XzrspTbo0
 zBetg04XYI6pJ84+Mbbv4F9s3vSGEakVS5lo/q/tW/uj5m+nznhUA+EgKjqD/pm2Se/c5PVmU6K
 TaXtDMZg/1+GBzXAP5jU0rXNJ/s3t2z1FPOc2mn6feJIHoYStF9vcezTeZkg80Y26/trRkGBE6w
 uK44i23FYevv7Unw2+WRjAHMjLQSoay0BDVFpHB7B/zFWxtdHfjtG+36PWCi/yIr2+sy/G8nmFN
 qgRso62yB/kZz5+0OBw==
X-Proofpoint-ORIG-GUID: zdptULMbDDCOe1I1FKfJwqal3PF9VJOC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

Add the V/I sense DAIs of the four WSA8845 speakers, the SoundWire VI
ports and the WSA macro VI capture DAIs to the WSA Playback link, for
speaker protection. The speakers now expose two DAIs, so give them a
'#sound-dai-cells' of 1 and address the playback DAI explicitly.

The playback-side WSA SPKR codec DAIs sit next to the speaker-
protection VI capture-side DAIs on both WSA (left) and WSA2 (right)
buses on the same WSA Playback link. One MM1 playback open brings up
both chains via the machine driver's multi_direction_codecs flag; the
SP<->SP_VI control link in the topology handles the DSP-side pairing.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
index cdc24b273877..8da2d51127c8 100644
--- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
+++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
@@ -255,10 +255,16 @@ cpu {
 			};
 
 			codec {
-				sound-dai = <&left_woofer>, <&left_tweeter>,
+				sound-dai = <&left_woofer 0>, <&left_tweeter 0>,
 					    <&swr0 0>, <&lpass_wsamacro 0>,
-					    <&right_woofer>, <&right_tweeter>,
-					    <&swr3 0>, <&lpass_wsa2macro 0>;
+					    <&left_woofer 1>, <&left_tweeter 1>,
+					    <&swr0 12>, <&swr0 13>,
+					    <&lpass_wsamacro 2>,
+					    <&right_woofer 0>, <&right_tweeter 0>,
+					    <&swr3 0>, <&lpass_wsa2macro 0>,
+					    <&right_woofer 1>, <&right_tweeter 1>,
+					    <&swr3 12>, <&swr3 13>,
+					    <&lpass_wsa2macro 2>;
 			};
 
 			platform {
@@ -810,7 +816,7 @@ left_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -822,7 +828,7 @@ left_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 12 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterLeft";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -838,7 +844,7 @@ right_woofer: speaker@0,0 {
 		compatible = "sdw20217020400";
 		reg = <0 0>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "WooferRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
@@ -850,7 +856,7 @@ right_tweeter: speaker@0,1 {
 		compatible = "sdw20217020400";
 		reg = <0 1>;
 		reset-gpios = <&lpass_tlmm 13 GPIO_ACTIVE_LOW>;
-		#sound-dai-cells = <0>;
+		#sound-dai-cells = <1>;
 		sound-name-prefix = "TweeterRight";
 		vdd-1p8-supply = <&vreg_l15b0>;
 		vdd-io-supply = <&vreg_l18b0>;
-- 
2.53.0

