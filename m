Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343413;
	b=Sv1fcn+netgOnTMn/2x+a9H+QCGfYFftMAcK/nzEmTQFSwH6hzE3GKILRel+Y9ezrKRs
	 cZdqXxBdwcMGtwOFJE/5Ey8N+reNcvginbkRdMMV+qo2/nb5ye5BZIGscARKAN3WGwoO/
	 ERQFufWYApWO0g+5wfIb7rprYLdNxSh11UIkumD+BbR9LEWmN/sLdSGRDBHGO1Fd5ii8m
	 IvKelCJhZK+R4RkOOaUVKol9A93mWhdTyGaNPbCNTBBohPHPAAYv7wEhpRNiRdPpSyGDJ
	 3HTUR6mG+hDHQ/kVXjmEF86q2m1fEXEJMOzYhpJgKNZduy84hofzIKNJ4iNAk5tx1zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343413;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
	b=Ev9BwpvflJlI26SMGZVd9immTd6O9UR3/v7dEbe7cM6yEmszLe+mwXUqY/uCPXqrHjyS
	 E6gtILFiELEMgQZ/6HzKZekjeIxuW8AF938vuQ00ZyvxDFQyPe9IgKvCYxI1lQ4wFnIR0
	 wFXB8cVFqmH5a5GlEd5qgBmm9pJXIr63iKynP5jBs+lqnglAqWwSt/3y2MVe4+2/KZP3r
	 tqy57TA+RABsnQgJDLCvhyDyTgZnRuk3X7MyRHL3VniBS4Syjp5B2Jq1ghnzeTj/zUzch
	 GFBnXdHBa9CRJ5EHdk8pw+Jf1eFhSPvy9Eq/5WHhLqbWA8cFyUl4C8OK3aCXl3uiLLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gyBrPL/i";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hj2OHlm9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEE9606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:16:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEE9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gyBrPL/i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hj2OHlm9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6GR2356750
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 00:16:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=; b=gyBrPL/iDEQjd4eG
	J8ywhP9pjLMlfXf2bwgbMMKgWx2gjGsxa54o7MC61wvOAiMji5h2clFOYacugtMj
	J12lzkZaRnLs04HYqQBDLoU679I9Val86RMIW3jJp54NMsrea/GguPDULeOjC5QL
	BeSoKFgWbeON93XtpZ1n3tRDQFmYLNs4fKUJMu+4UZUsW7YFMIAEun6HUcz7VV/a
	nlsyNoGsDXzEGfL2ZHKFo39TfbbyUPVyNQMPJxmmwmyK4LtXWhEh7BVR+ajRqjfi
	GeggkNoNR9GMbx1WgN8m0lleqNW6Xojc1Vtr09acHjtbtfWo4FPfMdo580SieTet
	b7KktQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg200rcs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 00:16:52 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3838b531addso41341eec.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:16:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796343412; x=1796948212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
        b=Hj2OHlm9lTEhKSbXX1Gg3PzYIryb4U6lbEE7ImYqBacDg8qHyI1uGuHFtFpJLj12BP
         bADr/U/IOrxz7mGj2wgMaNDc7B0RVac5BWsJblVMHtIegcU/Nl5yhGIs8/1hV8mLrf/1
         b+7HTD73mQ7QZYYEGrsGl7H8VaXKnEc2+y7YeokTOLZkbuA/mQZ/ja9URtOM7j9ZitOU
         dymv3oM+cMAGckU8n4I6RwXOg31pA/VUOB1F3nsD58KMe4nci9SNkgQNkcwbkRdkYXHH
         Fy0s0nP8J8oI6WOazGRRLKruKtiU64S+w+5RbXMgtydanwuseKpQb3mKeQzjZhsHrUdu
         w1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343412; x=1796948212;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9d5EOYou3Q0sWJcU0m/mKRVTwWYHWxUJ5bPBSJbe00=;
        b=2o51Nw6feUMBEqA8zT4snw4MH4KikIzQKTwjLc/3M2RpD91HtSJExp5P0sF7WrOMBx
         Ve9ce1Sn3ZbcmW+3wKNY7S9NBerESeOVc4tIG05V0lnYcEcnM6CWyWbLcU2NqECaMaHu
         8Ht1FZO4OimDwUNAdk2YCPT5FMWRMUc1Db/um7T0aBXSXatUon9CEraNCVBc4rbMojvf
         gMhzsyTlFjuSGxgdJaAA/44DRyd5EtpzJA5uwMxqZKPGBaU3XliaYusHWe+s6mEuNO33
         T2F2uQ5mYpXE9FCjsvs0+L4iudh2oH8Pk9BCk9YyH9Vmvjd5XOSJc++VIGaDr4mfjzqw
         aI4Q==
X-Forwarded-Encrypted: i=1; AL+hErEEvgDT4WrKoJtl+j5N9hkBy1q5Tr4LYRbpl8uzl4MEf3/YrcPVl0ufdE5sVSvzwVxLDoab7/slUlR/u10=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zj69snem3L6zludeMiVOn3oCGNghhgXAqVWJ75s3oLQpJpSSr
	m5dTKM9MM7zOeX39h7sRQGpukSlGTqLoHRRbeZm9HwB5Rx5058rz3FYMnrcXDdELeiuPUBqt6vv
	iJnUvfm+iSdav44gNUL8bpA+nnfYa+a6dQXkQahbSrz0ug0ZdrvF0JjjBbIpm08a2FlY=
X-Gm-Gg: AZFdTZcXc6mgLAyhHFOlrqHPBGICvycD52nrMXhOTm7g4CMRW/Ka9ER+AOJTL4JcUUa
	d30rT31j4FAfZ7tevLHNKavK3t6uHJNx7RFIbNGovIrT5oafqhiWV9G+Ig0o8Vi7aMS/1+Nd7zb
	k8uOUa7FZ0SsqZXtiLncw9h7m3rBhn5b9ETIkO541XIWzwrhWKiBsxKhUdfeJuxmXpZuM/t5e/R
	kTaa4irzyRr8RV+ZlJc8KJp8Yp+4EgQYYCUgh/POMb6FP7X9ZsBpZ2GtCdvDVRk80fmMUClQ1dU
	6uCeEeYDYx4KsrKrWBPGN8lFfwmqEuv2j32HXyHlIkmJvKGsBff1N138c/1rnN9iKWwLOY8Upn/
	ttI0LXL5rAFooH7nnoiv8zQBSEDKXBLc1jRe10QjZiafJGRGSgUvkRvTwhSkkvi0nt4UBHI2O9r
	N4BY5uqngeBgt3KjVJMS6z+fjWaN632G5myw==
X-Received: by 2002:a05:7022:b19c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b5d70b8b70mr679341c88.2.1796343411703;
        Thu, 03 Dec 2026 16:16:51 -0800 (PST)
X-Received: by 2002:a05:7022:b19c:10b0:1b5:d170:5b5a with SMTP id a92af1059eb24-1b5d70b8b70mr679302c88.2.1796343410817;
        Thu, 03 Dec 2026 16:16:50 -0800 (PST)
Received: from [10.110.118.8] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm1818487c88.6.2026.12.03.16.16.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:16:50 -0800 (PST)
Message-ID: <96b13037-296c-4408-a6ab-4070c51351ea@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:16:48 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/3] media: iris: Skip redundant HFI_PROP_TIER updates
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org
References: <20261125-fix_dec_seek-v3-0-66c9889def2a@oss.qualcomm.com>
 <20261125-fix_dec_seek-v3-2-66c9889def2a@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261125-fix_dec_seek-v3-2-66c9889def2a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfXwfTRkFd2cdGt
 gjrcq9a1ReaRPnzWOmqojXuVjlYT50ocVST3MuvYeaazRgxifn6spsoPcJk7dHqGofS8cDtMidB
 DbpMyCmI1tdvYRtP2a0vzI4+n3/PKFaFMCXsKN0UDABnEy5MiE2rn1ikJzNnL+3pR9qMDhFkPex
 5lfIKBm3qxK35TrJSNVElaKNR04G+LbZh064Rv7YHmvi/r4MCGI/dvOASHdN093mMLdfVfErQ+O
 dnCk7kbXgsEEyyvcFFyUXc1MBAW6vxQwMO1HoE8hA91sJE99xB8mhioL3+C7JEdqIPOoxxmoBcM
 pudg7xBKpZdvmuSoTN/ZJvPteVOJHPYUOIWLyOlkgvSGMnoDskwFZu+fsy+VhFMy2OmGrh6VQRm
 yG0gZ3FVPoR32AOL4vON7V8Kp4zqM6j9uw2xVQSUreJutPKmL14USqpgx/OejUBiL4sUK5pkSwd
 ueRQpVxh+cBEwgsBDZw==
X-Proofpoint-GUID: UbYsZESU3XRQTeowoQkULs7nOXRZ0lhc
X-Proofpoint-ORIG-GUID: UbYsZESU3XRQTeowoQkULs7nOXRZ0lhc
X-Authority-Analysis: v=2.4 cv=Ir+L47/g c=1 sm=1 tr=0 ts=6b120674 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=TdMb-4CGHAFORaJU8_IA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX6iZzshUU3Km9
 tX0REJv4AyJi+/cr4/n79fZQje7fbwsAhndcsZKp/gXWIWc1R5p0Kll2ImVhlQ7mD6RzR8EJ1wG
 nowopb8xSgkb8T0fdNgKNXVZAJ56P/U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0
 adultscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040000


On 11/24/2026 9:40 PM, Vishnu Reddy wrote:
> HFI_PROP_TIER is applicable only to HEVC decoding. For HEVC, the driver
> programs it more than once while setting up the session, and the value
> that ends up in the firmware is wrong.
>
> First, iris_hfi_gen2_set_tier(), called from session_set_config_params(),
> sends the tier selected through V4L2_CID_MPEG_VIDEO_HEVC_TIER on
> HFI_PORT_BITSTREAM. After that, iris_set_properties() walks fw_caps[] in
> cap id order. TIER_AV1 comes before TIER there, and both caps map to
> HFI_PROP_TIER and define a .set callback. TIER_AV1.set sends its default
> value of 0 on HFI_PORT_BITSTREAM and overwrites the tier sent earlier.
> TIER.set then sends the tier on HFI_PORT_RAW, which does not restore the
> value on HFI_PORT_BITSTREAM. The firmware is left with tier 0 on the
> bitstream port instead of the selected tier.
>
> AV1 does not use the tier property. Drop the TIER_AV1 cap and its enum,
> and make iris_hfi_gen2_set_tier() read the value from the TIER cap. Also
> drop HFI_PROP_TIER from the AV1 input config params.
>
> Fixes: 2af481a459a4 ("media: iris: Define AV1-specific platform capabilities and properties")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
>   drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  3 +--
>   drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
>   3 files changed, 1 insertion(+), 14 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 79bbd06ef8d2..3990e6562617 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -999,16 +999,6 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_dec[] = {
>   		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>   		.set = iris_set_u32_enum,
>   	},
> -	{
> -		.cap_id = TIER_AV1,
> -		.min = 0,
> -		.max = 1,
> -		.step_or_mask = 1,
> -		.value = 0,
> -		.hfi_id = HFI_PROP_TIER,
> -		.flags = CAP_FLAG_INPUT_PORT,
> -		.set = iris_set_u32,
> -	},
>   	{
>   		.cap_id = DRAP,
>   		.min = 0,
> @@ -1856,7 +1846,6 @@ static const u32 sm8550_vdec_input_config_param_av1[] = {
>   	HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT,
>   	HFI_PROP_PROFILE,
>   	HFI_PROP_LEVEL,
> -	HFI_PROP_TIER,
>   	HFI_PROP_AV1_FILM_GRAIN_PRESENT,
>   	HFI_PROP_AV1_SUPER_BLOCK_ENABLED,
>   	HFI_PROP_SIGNAL_COLOR_INFO,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index fac61ece177e..9464543836c0 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -603,8 +603,7 @@ static int iris_hfi_gen2_set_tier(struct iris_inst *inst, u32 plane)
>   {
>   	u32 port = iris_hfi_gen2_get_port(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
>   	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
> -	u32 tier_cap = (inst->codec == V4L2_PIX_FMT_AV1) ? TIER_AV1 : TIER;
> -	u32 tier = inst->fw_caps[tier_cap].value;
> +	u32 tier = inst->fw_caps[TIER].value;
>   
>   	inst_hfi_gen2->src_subcr_params.tier = tier;
>   
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..973a6f91a49b 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -135,7 +135,6 @@ enum platform_inst_fw_cap_type {
>   	LEVEL_VP9,
>   	PROFILE_AV1,
>   	LEVEL_AV1,
> -	TIER_AV1,
>   	DRAP,
>   	FILM_GRAIN,
>   	SUPER_BLOCK,

Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>

