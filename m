Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099970;
	b=RDwG4wXTzRVnwvcMRMkBKEhB53gi37g0w+K0sigGtMjQDtpEQ3N5ckLgvEgPWvHb0OX6
	 yOUtnuWDuUMO7Mds2cwNTDfvsgKI7aDOzftxxyaqpz/BIsx7GLx/NbPE6hQNdL52Uv+U5
	 G58E0aDl2AlvKbBesLeSqK0TAqBOfJT4owf8r2ZcQgOn4zq1dSHeWYHmYu7ms6YgxGGG+
	 NX6Y+qFGv7Gg1gocKuhMwabwHfmgQYXXhTSDI9o7+rBI974hKdMO1WGH/W87TKxuzrefm
	 Ld+q0ql+yaWZzaWTHkL0SZzDraSuVQrivs2Z6mGg3UiTxbpUyOpfL4RkPyZWCzsk5TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099970;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i9DiErJn1RyeHwoufkMQ/nTIApgGbZ9QkEf4KrFPgGA=;
	b=y5wZ+BHKAJWVAhEd4PvuxkmBiDVYuNp5dSg5vE8E439ltACL3uYbnq9NMd2RJX7DPhFq
	 5QHfwYTA1zjSfSpyBTomb85ompcfkfUrpWySsKppnymkryyz170DUeygdmCabqsXawarA
	 ge6F8C4LESW2U3A8QxEKwJT8GoSbsL1PRAG8snXJEbuq17MI6pcvcHhGffIjrqkTsV0Ik
	 hMaioTOjmoekqJO8muZXQ4Lwzl1QfxJ+SiQOb6V4W1S5W/OCLyTI2n5aMidNgngbaiPw8
	 11DIMglRB5HqEJMP7YbFNIleOQYDI9SccZtHzHkgxkd7zkTAibL1bWFTjAglZPTzkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2GA7ffY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN7XVGu2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 056E1606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 056E1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c2GA7ffY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JN7XVGu2
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SWBp2278801
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:12:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i9DiErJn1RyeHwoufkMQ/nTIApgGbZ9QkEf4KrFPgGA=; b=c2GA7ffYPL1DWR2O
	5NSfdWRc4TPQ8I7kPB1mY/CdKV2GNagvf7NogC6y9Nywg8d0LmoVvRAq+ijkDK/M
	ajxMPA0mO7qxW77ooyLCibZTKTsOLXmhOOJf9vg1t0tCxNQIngod0PihR9AtOthK
	QCt5jx+sQXJEK8ccW+ZOPuZSqXN8D3HknUTDKd8Lm0yIJVs6SaZlItdg07kluU+o
	AKvQoxj67eTAXhM/mm2mTMuMcRIaxBgGL3zJrl+OBb0QnYyAlsCAVqJXhUus3W8h
	k3MGV5YbO6KMxfyBx4opDoBR0qopLmwVOKxVXgGtUpLLx/QLqLj3VoxNE1Fkryld
	aJVz2g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw71mjc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 08:12:48 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0ac2d8225so28306785ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 00:12:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798099968; x=1798704768; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i9DiErJn1RyeHwoufkMQ/nTIApgGbZ9QkEf4KrFPgGA=;
        b=JN7XVGu2anzC2/3HX6NqpEwHMgKISteQWvHeW0JQ/kfe1DkXFoijLQRCLrQdTqYk2I
         XqfLBNGFAmt8LB+P/0FQKH1m53rwQcn4eijLP1BibdzWpPDqg2lTHqLh1GrbrBYkM+6z
         kRypl25CBwE6Nf7Ua7kxN4rHbou1eoucOo8NtRxQZlMLISgrhPRl9Qea4osUdI5kwOiO
         G5Ax9dIPhfra1o5AQpiLSkG++1fTJYBYxW9QanueLlDw1HJr0s2aN6P2EfYPdFYRTyVd
         D9886VT01MRLo/hJZF1Yus381exsBafb+zCl7aJBy72dTuHrWobTXdA/cI1/F/d2ANsB
         jw0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099968; x=1798704768;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i9DiErJn1RyeHwoufkMQ/nTIApgGbZ9QkEf4KrFPgGA=;
        b=AqNzzKHmmBHfBCwOQ2a2y1GGXxLxJrkkqhuDOGf6XxP7JbTboWzvSO5Kw2rnmRZOAo
         8zmFOBhtnUbB6m9eMotN/pE7mJF7bEsoXiSXXYFtZlJmg8jq6OfnxQI/w4NWv/UvJIPX
         BGBUUE11VO1YfQgqczRUj0r83xqcI3E5/bbYoDHbxyeBYe7JfPevCRBuBiPMmmxs1C7l
         bFQLssguEivOpbA/+JfOYW4bgTiCFCYk+eXYJDpFZPLSEqWB1zy+ncPyqEF1cjmUUIZv
         w6CWOOMIipkIi2AAYw5KZNeBfCS+hslNaEhNJbTPA9QvjTIMQmIPv3wC9RGNXKIuQBnr
         V1xA==
X-Forwarded-Encrypted: i=1; AL+hErGfnPpmqg7LpQG8OKZBX3wrw/KlU6hQiCmMKoy9X6/wQU6DArnNYLXw3j0VNMUZ0FR4yS1J3xURpuy+/NE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFTjAnAfkav+rMB/lZ5SWZqTD5FYvNfUePUoowszkoTjkXXCI0
	bWazwB+gi1W9s1nufu02cF8Xa8P81/m0sS8mW1H8bIer0LiDk6cqeGENtyx9TIOgKztW/YTUYTf
	vw85szhf3UlAurfHkUjFgqCvqB1JyvytYQk0RqU22b3/d7dF97E7wtVtklY5giwUpFA4=
X-Gm-Gg: AZFdTZfElg60TJ4RuHWCCcomSQtFEEhxMo6OG+U1vcnyknDP6nD0lefyWEB8Ly/CGdR
	tXmfcDnJXKbpkZaR6LBEkgK/httup42QVG5/jSNTZqPtIZxqiLHNSVo269hJEjk20amBQ32/LsE
	AI3nh2jTtKgPKNlZlNgJfRS1gaaimz56C7xR9kJ39+n9iKExghnjwMA87UBMmkVg0bwHTDsOVuE
	2xn7eZCKjziBGlV6UWMVgMKeBNvYGZIomn0GUDbl/0Ptwg8IT8V0QydqFa1mMgGLCEZZRspR2P/
	cICqtaQjkU6VGpwBWwdhDDTPAMFrFFHuknjdxDYggJOY+WjIJBFeEcqwN1vnd6NGkN49qGYop9s
	C92+Xb6vY0suhVCMl6jTvopop7tbx13/zZmtvIH+lG9BaZsHEJ4a6fPLCBPWLIeG05K1pRHwS4M
	okM1l+eaHFHl0S
X-Received: by 2002:a17:903:948:b0:2f7:6f9b:7522 with SMTP id d9443c01a7336-2f772300486mr65711825ad.52.1798099967736;
        Thu, 24 Dec 2026 00:12:47 -0800 (PST)
X-Received: by 2002:a17:903:948:b0:2f7:6f9b:7522 with SMTP id d9443c01a7336-2f772300486mr65711645ad.52.1798099967264;
        Thu, 24 Dec 2026 00:12:47 -0800 (PST)
Received: from [192.168.0.6] ([183.82.187.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a212744sm110868885ad.22.2026.12.24.00.12.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 00:12:46 -0800 (PST)
Message-ID: <053bf508-9791-4e22-a5d4-2a556cb29866@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 13:42:40 +0530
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
Subject: Re: [PATCH v4 2/3] media: iris: Skip redundant HFI_PROP_TIER updates
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>,
        Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>, stable@vger.kernel.org,
        Shigeaki Asai <asai.6265@gmail.com>
References: <20261218-fix_dec_seek-v4-0-e05542fc5440@oss.qualcomm.com>
 <20261218-fix_dec_seek-v4-2-e05542fc5440@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261218-fix_dec_seek-v4-2-e05542fc5440@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mpyBhmi_NmvWSsJ_RCgYqHkcp9lgyRXz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfXwI0DtB6NetCy
 iTiYOMrE6vlVxKtEICHY+ejhEQ7hTUzCbhIYp9b2dJKL9BpjQ+3ttkxsDmIsXOIxDvUYVpdXIa0
 L59X9iWVpwUvXvYl/f4b9LzX1QyLXVnCtTsVI+o1SbH1zKglcSZOSNXaDhe6ZQ/aLwNxPbGT+uV
 RyWzP8kApeawO6+c+qHCwzVyErJKT/nBMD5e9+w9CQc3Yx0RxEN/f/msGbL1LOO6laYU2SzHKty
 nzcrbx5iBjxs5s7ZhBn4H1fU0u5bNob277j8Oe+BnjtZjUy229EyF7hmivzTr3uU7sZuxfXOnlw
 wat/HofRZK5k56ZgZ6TRaQKQybVX/R8HKlHqvxWelD5WggXbbCBHZvBWcpz/jlSp8G3W+dh+cQ1
 HiWbohSPlJURNHDHyaoa173QIUHjwRnKe2x2lRpZzI7xRY/zAOo9yi2QTtGnTRenGBeC9rP/9NX
 bX8lAHuUj/7t6bq2uGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX7YLK7z8dgvzb
 d2DLyWBl5PVvLmrV6vyXrw5O4i9vqBwy1WwukPXQzGzBDq4DLNSTdoknS5ZpGO421ULoNdQzE5y
 gQPMhyBEJ2lGH6pjq5I7ABqZiCZa+NY=
X-Proofpoint-ORIG-GUID: mpyBhmi_NmvWSsJ_RCgYqHkcp9lgyRXz
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2cd400 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Kw8OHdQ2vmpEK0yXMDyT3g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=TdMb-4CGHAFORaJU8_IA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

On 12/18/2026 3:27 PM, Vishnu Reddy wrote:
> V4L2_CID_MPEG_VIDEO_HEVC_TIER is stored in fw_caps[TIER].value. The
> TIER cap has hfi_id HFI_PROP_TIER, so the tier reaches the firmware as
> HFI_PROP_TIER. The TIER_AV1 cap also has hfi_id HFI_PROP_TIER.
> 
> For HEVC decode, HFI_PROP_TIER is sent three times during session
> setup:
> 
> - iris_hfi_gen2_set_tier() sends fw_caps[TIER].value on
>   HFI_PORT_BITSTREAM.
> - iris_set_properties() then calls .set of every cap in cap id order.
>   TIER_AV1 comes before TIER, so TIER_AV1.set sends its default of 0
>   on HFI_PORT_BITSTREAM, which overwrites the value set by
>   iris_hfi_gen2_set_tier().
> - TIER.set then sends fw_caps[TIER].value on HFI_PORT_RAW.
> 
> The firmware is left with tier 0 on HFI_PORT_BITSTREAM.
> 
> AV1 has no tier. Drop the TIER_AV1 cap, read the tier from TIER in
> iris_hfi_gen2_set_tier(), and remove HFI_PROP_TIER from the AV1 input
> config params.
> 
> Fixes: 2af481a459a4 ("media: iris: Define AV1-specific platform capabilities and properties")
> Cc: stable@vger.kernel.org
> Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Reviewed-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> Tested-by: Shigeaki Asai <asai.6265@gmail.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen2.c         | 11 -----------
>  drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c |  3 +--
>  drivers/media/platform/qcom/iris/iris_platform_common.h  |  1 -
>  3 files changed, 1 insertion(+), 14 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> index 79bbd06ef8d2..3990e6562617 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
> @@ -999,16 +999,6 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8550_dec[] = {
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_u32_enum,
>  	},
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
>  	{
>  		.cap_id = DRAP,
>  		.min = 0,
> @@ -1856,7 +1846,6 @@ static const u32 sm8550_vdec_input_config_param_av1[] = {
>  	HFI_PROP_BUFFER_FW_MIN_OUTPUT_COUNT,
>  	HFI_PROP_PROFILE,
>  	HFI_PROP_LEVEL,
> -	HFI_PROP_TIER,
>  	HFI_PROP_AV1_FILM_GRAIN_PRESENT,
>  	HFI_PROP_AV1_SUPER_BLOCK_ENABLED,
>  	HFI_PROP_SIGNAL_COLOR_INFO,
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> index 638324f5fc8a..90d198764d75 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_command.c
> @@ -603,8 +603,7 @@ static int iris_hfi_gen2_set_tier(struct iris_inst *inst, u32 plane)
>  {
>  	u32 port = iris_hfi_gen2_get_port(inst, V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE);
>  	struct iris_inst_hfi_gen2 *inst_hfi_gen2 = to_iris_inst_hfi_gen2(inst);
> -	u32 tier_cap = (inst->codec == V4L2_PIX_FMT_AV1) ? TIER_AV1 : TIER;
> -	u32 tier = inst->fw_caps[tier_cap].value;
> +	u32 tier = inst->fw_caps[TIER].value;
>  
>  	inst_hfi_gen2->src_subcr_params.tier = tier;
>  
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..973a6f91a49b 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -135,7 +135,6 @@ enum platform_inst_fw_cap_type {
>  	LEVEL_VP9,
>  	PROFILE_AV1,
>  	LEVEL_AV1,
> -	TIER_AV1,
>  	DRAP,
>  	FILM_GRAIN,
>  	SUPER_BLOCK,
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
