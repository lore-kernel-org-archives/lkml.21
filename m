Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408710;
	b=3LCtyVyHY6RTo4XSM11VloUQcK2ZOBFqU3p1oNTBmwOM7vurspEumfavDv9SwglZHasR
	 Wp3ZPGnlyWna5Y5QXILp0SlmsDnDlA8aMjcXohaLIlDCs/5a7MP3JAj/KyLzwUZE3i12A
	 4jdiaX/1mbcu0EaC8Q130pBQKiIuGJqW1HKmk8BciJa2oF6aM1TZMjBCRuJJoBHde5Yfm
	 JFxxKlew0nCW+VeuOdLhbm0B2SIef/npdtdQBaZ53FX8loRnTPe8vVwiqqEdJ3kee+zRi
	 UzxP5dJadWRxpu6FQh5mNVPelqE7YVO0zDiCDqY2bWNetQoIrZ1F3rk4VhKaKktO81w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LF4mktxv2J6JElY9+ByVL+nRMoh+cx40N6ihgDNfNvM=;
	b=U8kv+bRimHwjyS1btpSJZZIJ2zY92GjRWLx39+Oym0Gv/pp5+XuRRHdiiJUEzQPzEthU
	 c+omzeTo3RLtgNbUz1Slram9YW/VXsulINmoann9zdMgnpFaRpoZvmDOZSp/CJFkvxMDX
	 oy5yUO2o6ICEXw2Ws07jEZo13i56gWq9SaGmTrDU5eO9aX5RJw4Uu5kWGn0TOK4qmqsjR
	 cMTrt6PXbrHsAZ8x2HZuAD3E55HzivqRf4Eqicux1gohyFy2yKtUyVg+vqyA05KgJSIQv
	 5gpbJccVmfdqFljvbgHnWZB519HhVqd1iLaBmprcJaF1h/BCLEpS77HuhpeSPNE+tYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="D/SxeU88";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrW1feUJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915F3606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D/SxeU88;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IrW1feUJ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6jcT3740770
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 18:25:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LF4mktxv2J6JElY9+ByVL+nRMoh+cx40N6ihgDNfNvM=; b=D/SxeU88knwx3TaU
	xXKcoDuji9bXPJ8tj5B4b06yobeM9aeEJduiN9pesDOc4hgCnBn3FEYCcVaAjt8J
	+VBxiKbep7Oq6bwczD5Gzs5lpkfwylrCtut7t3Hb1EPX83ZuH5Wcj+wUh+LLLUti
	H/v5EhXnZ7ZRKDKo7TRBe+VYMp5LPzAseYG7bQPTcl8Cgz6YodHNJRe1vPhwdyUK
	MHM0qMMTh///xOWfo4gHM8HRedJHVOCyB4P6v8ruugyso9xN2AWqxiuFrk/grGi8
	kmzqjMe+rznbkgEtTLK/D8tEmO7CY1s2Lh8atl1Bm1zzBWGM1qhoVft+/XALbAb5
	fOBjAQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7qjfw6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 18:25:08 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949dc497896so136091485a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408708; x=1797013508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LF4mktxv2J6JElY9+ByVL+nRMoh+cx40N6ihgDNfNvM=;
        b=IrW1feUJpQkVyJ+Wu50pL96Cfd/L7Rj4/qF2iFKo85DvXAr4ZP5OR3yBz5710UudiH
         0ZyhoTug9v/K4Kx3iXwbJrEQcLORqNebusjVloRfVKZ/yoxPD5maaPD6YbkKzlkBicNX
         8cu0+NDz/v7qVaW0kZGLSEPaun6HIU8w8WUAz4ULaZA90DJi8n9aC3Exn2BPERoBxNYB
         pTnXjpZPDX8YxRkMNFqDOc7h8w9+mMYtN4/ua6B9L22tlX2G5wZI4VykA3NP023hOxzh
         HyaCKVbgFTLTnKj8p+EcZudNnI1B7i1QqXPuC7Y7MSyH1D0ilYlXeHzVzB0wxCRxWryV
         Gl0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408708; x=1797013508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LF4mktxv2J6JElY9+ByVL+nRMoh+cx40N6ihgDNfNvM=;
        b=2JYtAWwRIIYLHcEOfzlOkpNhGFvmHH9p0/SmG1K3YWAoUbhK93/XpqxAjSxNznnyZj
         4GMzhI6Rg3vnUIveFAFPSTNr+0QvymIFFht5CMviP+Qc5rTAB/IJouVJEtEwrqnNdxj6
         EERWDbVk1CPFvSqF9v70pa1ODvMK30QFU2PZ+hpmB2nrLGygt+lNzveHrK50EvdGIdA2
         i+4c+Qr6CFHToNHkf8Y+yAGdq1Y7Lajcj+MZfIT0wtgUUCWntC1FUYCjuq+Pbuo0KggR
         O7tgIBP/++JKqyiGTnq33CHNkiWDqQxLalrOZWFpPFXrd5E6ub8goSTZngfyFufVv7ma
         qR+Q==
X-Forwarded-Encrypted: i=1; AL+hErH+cT3oA/9p65Emd2Ui/y4c278QrG0gJEyl4bcs6zFIxGxnrJrOCkjPVsLLZwvmGh6bU5bXh16K0dcIAfs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nz+p5uAHY5sPbYxquNAmuNOBhcXwUbo1lHdxwOAOfoGtgY2z3
	sYzCumoznuvXrgJvSFJNoUHJFgLAoVSm42doPtvXxuuEldY+cJotiGVwaGEBU8PGG5R3RJzyOqw
	7w6n2+pxjg7+kI3lAo9gIk68dZG9nllmWnlk43sKhjYZ8W7GB83Z23mLuvc4iVM6M7GI=
X-Gm-Gg: AZFdTZfWewzHL+mC7e882ylcMRj+TpBDV3sXERVDwLB3gz8mJifBdbpvktgbm34h6o1
	fUyQXuwLlUwvq98sTTt5WGC35JurmEth5a1b5MHIVSD2zJ+RIS+IZ2rnvnfMADc1a3c0sWy/Tgi
	0U2voYVPa+v7iNL6ylfvNoCZLUIZ/3m1v4sKfHbDUekwjB5HF3M3JCj1o59poeiIrpFC24PLysW
	2q5P9P93BBrN/R6U5SmQeSNlfvfX5dQyDVXsg7503WLT5rl8YN0V707gqTX+nkFvQ9PW1IU9dT0
	ch+BYj6aoH9wDm8d4n2ImAVmbcZkk/WPW199Guaw/sxhLWg10cwerp61loyEa5LRooYaMErN+C+
	Lg90tqP4Vje0SfoSJrw5GiZF8lz2ZABee/FxFF+cNiV1NHelp8tJcJ992izbiWWF7keISe5WUeY
	hb0RjBiZ+wklJ79VKcfJS/qDmzGykFzPKIntxtNbqeKTxjR5KxyNWV2UfYS7nAhA==
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id af79cd13be357-94a82e1811bmr437887085a.81.1796408707564;
        Fri, 04 Dec 2026 10:25:07 -0800 (PST)
X-Received: by 2002:a05:620a:3944:b0:949:7427:5e7c with SMTP id af79cd13be357-94a82e1811bmr437881885a.81.1796408706948;
        Fri, 04 Dec 2026 10:25:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:44 +0200
Subject: [PATCH v2 03/13] media: iris: default the Gen1 encoder level to a
 usable value
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-iris-vp8-v2-3-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2814;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=R8OgvP78ohJyLWKuj3G1WNdWL64aTXeBxNN+geHPQko=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwVzw3pb4+1WQkVYha+Es2SstYUAJXoUsxLPG
 WVL+eC9MhCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFcwAKCRCLPIo+Aiko
 1UhRCACCu6Ff+OKgIBnBIa8ZYI/zv7h0SLk9i9rJE/7HLnDcJwZSdbt5reFTlEucgAYBEqnDqDh
 XdUMfMWfU2Dzby2iv/w/+tCz/qWMjnJES4Oo1B1MTrSSleHe1kamDV8spJKKJw9DSDfPLQYCZN3
 289UkLDHMp75tVJzIBJMF0z2615xt963c30tXEsVfZgnhwlf6V6xTSXHLNsJz6/81vj5UQR6kHW
 lejpLKOuk8MGoeE0akUIbld2abLQrbDO/KEKAlcyAPDw9SSMLqhmFmIMqgQ2OFdqOE9tk8V0Yuq
 p7E0zCsuoofpp3um0+fzJpLbm37KIrJQpSbiahwSBWxKXQO4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Cpsq4X4D c=1 sm=1 tr=0 ts=6b130584 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=jFFAhm7mRXDX04LRVPcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX099McP4+hiv3
 yvVXLSMIuzujTvSGKLY1nNDbB7Jwcanribwm+eGgf4dgt6YLE/30OuCko4AB4X5zoTdi83IE30X
 4mmxlM+UikMhggQSYkMiLqcNtIyF1zo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX8j2lX0EY2F9l
 sa/qXhiLkkAyrHqifc2TYSAUdm2e7xZfHfEiQPxcU2pr41wOeT/oietIcOhNCbSzfFE4B5R7aO9
 nm1dw1DyoPmD7+1OksTHl6WuTL3hiFRom1dg3+Ck9RDdxY6EiUJM2Xuuu3VZsFUCjoCG7gslSR4
 xbpweLqkruDWKRYeZIvETtxT8Rn7RqIL0sZ8kCCo2zM79Yvh6T1yZpC4xFVs3OHN+zf/uTbUfCr
 CActxJVzr0a21l37zsZtbrTz/9vFzBYbtEqk6R0Wknp0Jfy4sm718nuHRpTekIJ4juOqkG7NuSK
 jXQiwv/6uKnmUqpCX3g01yeyyOf0HNWctQWdqeHwJgOGEevLcbWYyxj8KCpyiUi5Jo54mtBAR2o
 rq/V7C2QPUSbnPe7UjaSR4GvwU1mUF9D8Ri6KK3U8/UEeX5Mqz51FhwbXAskXt+cw2iHzE1Fzwg
 Lw1G8lYos7GC8XjPgtQ==
X-Proofpoint-GUID: PrHQmhnhJcd9Ia4yHz0-mVh8hEr9m__T
X-Proofpoint-ORIG-GUID: PrHQmhnhJcd9Ia4yHz0-mVh8hEr9m__T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 spamscore=0 phishscore=0
 malwarescore=0 adultscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

The Gen1 encoder H.264 and HEVC level controls default to level 1. Now
that the level is translated to its HFI value, unless userspace sets the
level, every Gen1 stream is encoded as level 1, which only allows tiny
frames (176x144 for H.264): a 1280x720 stream claims a level it exceeds
many times over, which strict decoders may refuse.

Default the level to the highest one the core is meant for, as the
Gen2 platforms do: 5.1 for SM8250-class cores, 4.2 (H.264) and 4.1
(HEVC) for AR50_LITE.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 1f87cef986ef..c377ae1f84db 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -89,7 +89,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_1),
-		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
+		.value = V4L2_MPEG_VIDEO_H264_LEVEL_5_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -111,7 +111,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2),
-		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
+		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -512,7 +512,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
 				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
-		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
+		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,
@@ -528,7 +528,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
 				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
-		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
+		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
 		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
 		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
 		.set = iris_set_profile_level_gen1,

-- 
2.47.3

