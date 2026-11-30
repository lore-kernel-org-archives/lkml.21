Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074284;
	b=rxcgsAyk6AD2qEt/CPnGkO4l/75SjEn5f5duohaBpKiJJ5I557dVqRzs0wt6FIKJ+JAY
	 oYPn7V1T1z0Tg+GF03/UC6gESgEqoD3OYQn3UfvEHTxJRWqksdfSMBgpyCseuwkTXK5/v
	 hsxYHnOxkAiUQs1krKM92cMMq3pkqLpIEk/+/ik8+Gs5mdT6dooXPuGKM5Khr22lgwkhC
	 zCYeIE3rXy/9orfSZtLDBvcO2v2qdCugvETZKzSJaNE9IDPwxjNFR9c9UUDpT2VjJxyC8
	 kdMAHBoQOuEBtJG3Z6CuvcdUpkwNMh6W9/UT4Or4XWlVcextQbpshHPJLd9pZCb28ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074284;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
	b=u3kiJCi/TM3qAUAzT6K17GSyfQFacKDU+xvYqjIcvesehsmb82L/9lh3ThThjssaK/FB
	 S53HkooTfB0voPmFIfn23s9CTHYjj/a9M7nnPsBU72fXKvOytCd+9gsWV351qKSIzb9rJ
	 Tbyb6W8ugfwTcWjOHgycUNTcquZ8EOp/RkdBu9Ws3y4OEg5W6tatD3RHBghkMtdoXFyp6
	 VbFsyjRJMfxAcHVSlJ4Xhqp1TvKnqCVRdkbnQFvjlm7RK+r+1evBBhtp/oQ2/kS4S+zJx
	 G3g6zA7+LSPCa7AgB4po+IEWWGaKWhrIukd8UTQKhuIuGtGxwM+/LyEproNjbmV1dOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IeS9IvEe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="SVL/kkZa";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A0F606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A0F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IeS9IvEe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SVL/kkZa
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKwo133812396
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=; b=IeS9IvEe5vKRvCHO
	VAyYy19wf73oh+pOC28TRPNGzNuiZDmJgzdZ3hF/Tlj2ed3oNJhz/63CqwaA+jel
	PiKkFwyro78HufR7ym2tesTNPXlQoYgivq3aXy36We9w48nhMEmCEtvRi/A5u/9g
	2M1clsdu5QHynnFAEE2FwdtFQTPvGuwo6rv+JGHa0uKElIn+cOrekaRabNi9BpMg
	qZm0dL2Y++xtN9a8lxxQOIem5VPiop0CGSxD3wwTMWeBS7WkgF1IVbsVbFaoZIjH
	oxDPRMkZ/l7UUnpmqPQ1gr0gFoafGOBU0HG7qTASu2M658Y0+nLJgnuLbyC7QQp3
	RfJKKQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbg3ek-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:31:22 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso16387427eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074282; x=1796679082; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
        b=SVL/kkZaISKH2pz7XrXvkuE1ISQkO1tgaMElkmbtY1hTQSPTNZm9iQlXQPFEARgB/R
         eTMlXpn4Czfwb8yK91I1EPP6Zph3tvrU4/M+un/16ScarcKENZ5kaxqWeMQpiRHZqdzI
         vN2SC5vpKl/e7ItsRKsMrqcw66o0Egnfxvu83yo//MnwF/6MRpWrdp9DTmosz28jBJbi
         tP7GxG+aIvGFDX7ITqky3CYoQh8ln6tgw59hOhOqAj66VnZZrrFoGgS9N7iMEIBkVjXA
         /BKeqp8Hxzo71XbWh8bWO0p2kjYr0FE4qYNO5L+Kip8pqrq8UQ5+CLGbrUWvCcgOGxmY
         9XWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074282; x=1796679082;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=velsq08VClgH5lcCcZjCwZug1FT2eReGHTEJSy0zmSw=;
        b=XCBlgAoGNc2Uha3RxGhB4LaG6ZVtoTzABvquT/jA6HWkl9R4/bb5D0FngksWhCiXlB
         wmuTAgl3uTkbnFrbj1UBzWtuLcwLkeGaeJLuZQhqDSWn8ZliyqzQ2xgbS7mboGuheUaU
         rl1kQIXlvTlwe2ky5qJlfLTTairaI/hd0PF3srT/zusHt6HIc4fRsjDWYi0PM7qThjGR
         5L9qHPNL4/kW5fRAWZOH+3b7dKQshimvgUIRkEeD0Y8Ppm/K5GM4mfpA63HHtDGZwgz7
         b93SzyuFDxdW2SoHQGc6zGrm9AvPh70qGemAho+hqxeuY5RC6oU6THNNYEP0ypTK2X4c
         uIBA==
X-Forwarded-Encrypted: i=1; AL+hErHA7W8meRTmu8CVAJ52wb+IUAp9COqxlB2+BSbtVG7GB4YqzbERIXwInp+6JUJKIgoCE/MtgIhhPjD0UY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/tTgrU7ePTa0asXmb03+LrxgmbWBHqCH594Omr00a8y7PFvBqB
	7hDsSrgDdGqkHN7go8W+c41CGMFxQOzYd4c+4c5WJL7IOVD3wswoaSXVakwqPNIHla3TDy5GeUg
	rdSIbFMBKxphXM7l/qSnlcDFOtbAXGAi0xATRlczUMjcOZue8Qb9IQ/WZ44d51BqSxWI=
X-Gm-Gg: AZFdTZexD0hL0xH8dUtJ/Ek4fnirdubA2MCHIVSauHs/9ed/QO2fn8XANRJaPj7fEC9
	hvDXMQhNH4MxApStGQcFB3EsxEEmh4Zzn5SU5nsEWeyYFBgQkHlLURO7weojYyoFSHxoV+YwDTn
	P3lLGWy/J/Lbl4qlkqIq+aY8aVPQJJVRPCVqbl/8nQ4JW6x5An6xdxs6IKxtFvBhC8taLWDqrRt
	JI+Zaxk30oJPOPkRmlHJgoTbnfgDQxn/6b30GND2cnywnDSXCDpaCGNG9emhUkVM2HthR1oD76H
	pl32iGjA/nUb9Wfe/tRmlG+1a+hm7RET66P17MqkPt/o5cKiJJn0kTvD2YtKcLcn3ksx+JsaIIO
	mj+gezSu7hfMmK4kC2xFSQheI0SsLkh5ad2uFy+FmmGizQx+I2G4oTxKzo8h4QE2nZr+hwOtbxA
	R5s7NBG/qI
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr31422002eec.37.1796074281946;
        Mon, 30 Nov 2026 13:31:21 -0800 (PST)
X-Received: by 2002:a05:7300:f68e:b0:36d:4560:dd38 with SMTP id 5a478bee46e88-38571807cecmr31421968eec.37.1796074281287;
        Mon, 30 Nov 2026 13:31:21 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:20 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:36 +0530
Subject: [PATCH v4 3/5] ASoC: qcom: sc8280xp: Add shikra-cqm-evk compatible
 support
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
Message-Id: <20261201-shikra-machine-v4-3-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=2016;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=uSR2qkDmf6vhsyeTagBIjumBgJ79tseTRDNMn6yC9ko=;
 b=6pjcKSeTL9/hLWsADU6V/tAZgang+8MBM2Pp//pvF97U1uG52YHBmNGjLnlJ8XzQqdJKkyBCR
 MnBE+X1GyPnD2coRJHyzJNB95cuYyjaawWqGPMtNksAJjbo92RcKswt
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0deb2a cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=UZlGdQy-z1Bkd79u56wA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX9LVM/hxUqhsJ
 rqKrjkns1OkVIjKoV7lYFZLkM0hDcq2NDxQv8960kr4mgjuQekXPA3sZ9gTWKPyQHOlAegdBry4
 WrrvbptEM7PbSboCW8QGYqKs2MDQym4=
X-Proofpoint-GUID: nXK4iTI_G-pqNqYHGRP_DNxQ3S2cEAzP
X-Proofpoint-ORIG-GUID: nXK4iTI_G-pqNqYHGRP_DNxQ3S2cEAzP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX++RocdVJURL/
 ixSk1L39Xs5kAu8u7yeVTpK5mzEi/77XRjwBsQLihv3tnZpz2Ays2Z571KjAqhITqXwP27L02ML
 qYaHj5bHKX2urYCoJiB5ojcYIKTmRMVpjEWkgzybG23Zfdvkc4WR2YIx9Wy+NvtZSggKgSbiRz2
 PDCjdTrKavyElcTxmyKF1bX3WJ59sDhHl/ucvp06zHLsXfdUtrKZ1kseM75YlBOXQGP5dSrdzyR
 YC1h4i1o+C4ImFVaPaRiO+u8VZI81Z0kT+EO7R4jV+bOVLoqeypG00YHDX33PU0mwj0d3zPxXwk
 XMYtq0V+PDWuBRmJQZrY/ZaDpnJ5YEqtp95m6k0qA3t4el3jSuioYjivD6TeSpiIDoP6kief2ZD
 xqNQT+v37zuu3PCraZibjV9bF2ATjDnCgwZx+ERL5rofpWszZduXlWH39HBtNPrddw0Gg3LPmZU
 2DbLVjWZsTJCgjel5/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add machine driver support for the Qualcomm Shikra CQM EVK board. The
Shikra CQM platform uses an I2S-based audio path with WSA885x
amplifiers and PM4125/Rouleur codec components.

Configure the CQM QAIF TDM speaker backend with DSP_A framing using
per-DAI board data.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 sound/soc/qcom/sc8280xp.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/soc/qcom/sc8280xp.c b/sound/soc/qcom/sc8280xp.c
index 889543daadf3..4beab1b0e6e8 100644
--- a/sound/soc/qcom/sc8280xp.c
+++ b/sound/soc/qcom/sc8280xp.c
@@ -734,6 +734,20 @@ static const struct qcom_snd_soc_common sc8280xp_priv_data = {
 	.wcd_jack = true,
 };
 
+static const struct qcom_snd_soc_common shikra_cqm_priv_data = {
+	.driver_name = "shikra",
+	.dapm_widgets = sc8280xp_dapm_widgets,
+	.num_dapm_widgets = ARRAY_SIZE(sc8280xp_dapm_widgets),
+	.wcd_jack = true,
+	SC8280XP_DAI_DATA({
+			.id = AIF_TDM_RX_2,
+			.cpu_dai_fmt = SND_SOC_DAIFMT_DSP_A | SND_SOC_DAIFMT_BP_FP,
+			.codec_sysclk_set = true,
+			.mi2s_bclk_enable = true,
+		}
+	),
+};
+
 static const struct qcom_snd_soc_common sm8450_priv_data = {
 	.driver_name = "sm8450",
 	.dapm_widgets = sc8280xp_dapm_widgets,
@@ -803,6 +817,7 @@ static const struct of_device_id snd_sc8280xp_dt_match[] = {
 	{ .compatible = "qcom,qcs9075-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,qcs9100-sndcard", .data = &qcs9100_priv_data },
 	{ .compatible = "qcom,sc8280xp-sndcard", .data = &sc8280xp_priv_data },
+	{ .compatible = "qcom,shikra-cqm-sndcard", .data = &shikra_cqm_priv_data },
 	{ .compatible = "qcom,sm8450-sndcard", .data = &sm8450_priv_data },
 	{ .compatible = "qcom,sm8475-sndcard", .data = &sm8475_priv_data },
 	{ .compatible = "qcom,sm8550-sndcard", .data = &sm8550_priv_data },

-- 
2.34.1

