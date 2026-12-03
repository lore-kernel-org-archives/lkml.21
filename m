Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796282556;
	b=14cqgUUt6OJPYhD7aV/kMV8s8nw5YZKnVqcT6ZikseiJVQhaQtbOybmTH9ZKcompDJ8+
	 YRxTqlUXkcCp1CMAzoRbKnpInDHjKPCSKBtv+KDZFKuZrnAfDfcMarrK4xMRGAOtDesuz
	 rXI6+fzE0kxdzD1pMimTaFVkoUXzYeRmI+r0bEtfbQ7KCRZ2UnlAcbXq1cKHEOVlQQZbM
	 GfzBxAz6zRwbu7lGBP+W5KqQ7f9o4Pds6GPTkSieDCe8Jm7esI2+xNBuneBiNGaIEUnkd
	 eWcYMFZ/DYuwqqkcwYzXceOXp3GqbRqfqqg4e/hYRN3nz3j29WYFhVepIa9goNcK2Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796282556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gZ/GI2+e1BNkmB3n5fo+I3o/i/nA1ly3WLysocl7QT0=;
	b=p+66Ou+N/wSwkfuzzcbiMW6tRrGkPpJCF0QvYJ5aWddRdHVgKjHzncNLCuWug8akL2tW
	 AQDS57ayRgAxdzFx+x4cEomeys7z7eMhEdcNW2+PIHyasn9phoc1vUQyDJQ7nRihU2qrK
	 V7M0EiWBxHPzzfrv2qu4cjBMs8C1iJwYWVtw6sRCI/UNRCRwMIv8c3aqGRskJG4cBij3r
	 GUyYYYuCO7MM0P386M4W0XMzI1lwvI9IUrNE7gUG8YJukdUsP7xJop6lJVG8VMyCuu8Xc
	 zmUarkyAw4GH+/k5omoHUNDuyYCNQz6Tg4opieU9nhxdfFWUhCwS2uhftbryw+Jk0FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRglw9Pa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZsevP9Bg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F410A606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:22:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F410A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TRglw9Pa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZsevP9Bg
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36k2Fh1201641
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 07:22:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gZ/GI2+e1BNkmB3n5fo+I3o/i/nA1ly3WLysocl7QT0=; b=TRglw9PaQq19hFz1
	2SkIX9Xr5UzYNKLCb3NPfP64vTqZxB4hBXDXp4JezCNKQqthzX9ztslyWBuh6yek
	irXVAJy+ffxZvaNVEYC0ejVQ25VGwGJDW9gVhsY/yc9M/X9Figf4g+Cqn4u7QVqq
	xemVAvLGKHD1n2k51rPoo9zZorjhOfKRvnEXAfSxKLaprGqwOWobF9QVeUbxD1JA
	1ov00uCkLQmfQgxnaMJmHnlE2yUyfXd7ifImBgg2Mf/k4lIqQUykabrYKE7eHFBd
	Zo8j6Z+ewHxSXdTnvS7ncroe9VnFObxjuksCNTG32z+WWWdUOTZoLYHYTD/WSbXX
	oUnG1A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaqrtayrn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:22:34 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so11316868a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796282554; x=1796887354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gZ/GI2+e1BNkmB3n5fo+I3o/i/nA1ly3WLysocl7QT0=;
        b=ZsevP9BgbhjJOol1dWduPQw9jOtL8kUrPvU1mFqKthgtMWIS0CgO/S+rKQRlDZljkt
         1E/6ZFxucojzTajRzUnrJbw8m+AYQ5Ntqdz4FECAIllAcA8TQUlFsLI0W2w29E16OaHT
         b+rhIhoPysMDHF26qYVb1GzkxORXL9mtc/WTGuP5as3oMvT0bfWcEMbntBtTyKQJP4XW
         0CnK9IDzlIZ0jTjfkasQbNwlQerp4GIty+nFQ2+eO5yFlOGJKhLoJBiw7LM3jGRNpLk8
         m9Gr5kMw325+IbcRKUqy4R3ZQ/si7mSOEiv9f6jvV58wcGsY57rgKNejiVy5F4U//67W
         rUfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796282554; x=1796887354;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZ/GI2+e1BNkmB3n5fo+I3o/i/nA1ly3WLysocl7QT0=;
        b=1qE579uznwlUMfRrOTaKOW3Zs453fHwtilQdlniCrRPxpSV0RNrhsv4eEaeyIN4uAS
         iIZmVxgIx+z5KEEbjYar3OHFDUq4ax4O9EfRdlUul/KX68iLn9Jp3NNyLPr1+640TJYu
         c29p61EYQ3sk4KHAM5Qpbm+M/COJFEFI+eM7r1aa6LZ/dqKgUJaUAUTWMLWNeaaTlI5v
         DeYefADMFoSe+a6X/EpJ5kxvMCQu0Jbl/TQ8/qrh6fN5KSLHbvLPP4pR9E9W9bkxM0m0
         7PpXDx0+PWJnzQndUNs1V6nE6OhqL2N3kX5rUnTmn8E9ErdV3GupFAre7pBQ4XGlvXeU
         o3PA==
X-Forwarded-Encrypted: i=1; AL+hErFu5EZUqc3KXUP6zsoEVdgHtN+oIH9A/PSwrJ4VUUY1AuJ+alhc95VaG0zBtcNrU1vAjOec5oczkPmsyzA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HcAGwOK897zpS2CrCP7gqKuPcSUCC9vPvgflE3oNjKHc/ZQp9
	za4tsFz+wo2KfJ50e28SC6gl423rdShbQnctrLYoQ2ny3BcXRBTUmwhAo42iLRZaYEzWlHNR9Cb
	0eXYXcAckVS/bE1lv8mOF66KiHKODDTf4tYucGDMG6H0e74B4bf59XinRUflMyTt+a10=
X-Gm-Gg: AZFdTZfPIA9drYzef9O21oPT+hwCsdkZqkSl3pSIh0xfk4l4uNKUH8qO9fOX6HEuXQ5
	Rp0iCeWBoyiTCFjfQvwQo04H0aKhZwxzZFntYRxID5k10MpkjWxVss9QXEKhrr+PA7x9rMvJmeD
	fFhKfPOAJhBIvb3zGRAymH4vKrS0Y9FYwuQWBIFMW+WHOIDTlLk3uxT37H6enV3FiguWIpbV2Zs
	JGbQ1OAlm/vA/rbUraY+YBGUkGpsSRZAtB5M2SNqXw73ec9JRBcwaI6Mc7Ps363iPAUecXKA6h6
	2b+KZ8rk+MvYaCtA3IS6KXWgyd+USvNTIoeop3BnjYnUwI/dBlM4XajnSzsqh1nwNUOYyUJytl8
	5Q4vOutOQEQc3lbFHx0vBPkz/Pse7jaFpFyQJRGPAZmXKoLew/G/2FYK7EeK5j/zQ5yocq9GW0u
	g0pws=
X-Received: by 2002:a17:90b:2f8f:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b41c98a389mr38592710a91.12.1796282553651;
        Wed, 02 Dec 2026 23:22:33 -0800 (PST)
X-Received: by 2002:a17:90b:2f8f:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b41c98a389mr38592698a91.12.1796282553147;
        Wed, 02 Dec 2026 23:22:33 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm2898438a91.6.2026.12.02.23.22.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:22:32 -0800 (PST)
Message-ID: <cc7ce37e-4d2b-4f85-87ac-40d989cedb32@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:52:28 +0530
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
Subject: Re: [PATCH 1/3] media: qcom: iris: improve probe error reporting
To: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>, linux-media@vger.kernel.org
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com,
        abhinav.kumar@linux.dev, bod@kernel.org, mchehab@kernel.org,
        p.zabel@pengutronix.de, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106153126.120858-1-dipayaan.roy@oss.qualcomm.com>
 <20261106153126.120858-2-dipayaan.roy@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261106153126.120858-2-dipayaan.roy@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2BH2jF5pb-S95Clng-EK5I0DAFOlOTa7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX/iCgFqtPM3e7
 nLXKFVgi12kxvtrmxQrozaAf5LbJBH+s7AiNAXylTY/NU2qDqKoT5fe+/gjYq9Hl2MhRYk3gwdk
 zDkW+oYkIRSZSidSIkKpifM0p2MF2F4=
X-Proofpoint-ORIG-GUID: 2BH2jF5pb-S95Clng-EK5I0DAFOlOTa7
X-Authority-Analysis: v=2.4 cv=B54sQ+tM c=1 sm=1 tr=0 ts=6b1118ba cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=8uMNyUy4aQJ3eW2DilUA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyOSBTYWx0ZWRfX7azUFU82Wkeg
 sD2VUYESQOkA81A9i3bBhzQEQkEtqTWQAmBVsa1jXxCqLuAvF7R8758T81Y2lnl3zhFHFtPSuam
 42WZteXfm+bdnlNQuxI6ZF+cqgnuO8vtqcIgrncm3NcERUolNs9WO90cqUDIKm+94OT+I2tZ/CG
 imScZ3lxIajzsT3vSTV7191L2aaupz6CKbsjft5IrDksY9mJc1+nYtAsqafw+YRFs/UMFk+jCwS
 mIB23fOrAXOJk3xAd2IUotToIq4IDTGZW1fWDP/AH7ttaqfkU0k8nW5S+ldx7VTYcMha80o3Rx4
 I6eNw2BB/oSum2b0VMT1ZT5NwbBrV3/lzGiBXTXEAQC/rbYK9Z38AIRCXxs0gmbYdJoEO19UdSo
 yId3UJ+rsH2710PCzN71kCrApbCCYuFcCqxum01DvqxyD6/z+Y1UO2MfhoJIM/wC/KR91Xk7ZgC
 iCWnU//YSGLI/p9V/7g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 malwarescore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030029

On 11/6/2026 9:01 PM, Dipayaan Roy wrote:
> The Iris probe path returned errors from resource initialization and
> device registration without identifying the operation that failed. This
> made failures difficult to diagnose, especially when several resources
> were acquired during probe.
> 
> Use dev_err_probe() at probe and resource initialization failure paths to
> report useful context while preserving deferred-probe handling. Also
> validate the platform match data before it is dereferenced.
> 
> Successful probe behavior and existing cleanup paths remain unchanged.
> 
> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_probe.c | 98 ++++++++++++++++++++-------
>  1 file changed, 74 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
> index 41dec90f3e2b..dd48fa750013 100644
> --- a/drivers/media/platform/qcom/iris/iris_probe.c
> +++ b/drivers/media/platform/qcom/iris/iris_probe.c
> @@ -19,6 +19,7 @@
>  static int iris_init_icc(struct iris_core *core)
>  {
>  	const struct icc_info *icc_tbl;
> +	int ret;
>  	u32 i = 0;
>  
>  	icc_tbl = core->iris_platform_data->icc_tbl;
> @@ -36,7 +37,12 @@ static int iris_init_icc(struct iris_core *core)
>  		core->icc_tbl[i].peak_bw = 0;
>  	}
>  
> -	return devm_of_icc_bulk_get(core->dev, core->icc_count, core->icc_tbl);
> +	ret = devm_of_icc_bulk_get(core->dev, core->icc_count, core->icc_tbl);
> +	if (ret)
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to acquire interconnects\n");
> +
> +	return 0;
>  }
>  
>  static int iris_init_power_domains(struct iris_core *core)
> @@ -62,7 +68,8 @@ static int iris_init_power_domains(struct iris_core *core)
>  
>  	ret = devm_pm_domain_attach_list(core->dev, &iris_pd_data, &core->pmdomain_tbl);
>  	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to attach power domains\n");
>  
>  	ret =  devm_pm_domain_attach_list(core->dev, &iris_opp_pd_data, &core->opp_pmdomain_tbl);
>  	/* backwards compatibility for incomplete ABI SM8250 */
> @@ -73,13 +80,20 @@ static int iris_init_power_domains(struct iris_core *core)
>  						 &core->opp_pmdomain_tbl);
>  	}
>  	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to attach OPP power domains\n");
>  
>  	ret = devm_pm_opp_set_config(core->dev, &iris_opp_clk_data);
>  	if (ret)
> -		return ret;
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to configure OPP clocks\n");
>  
> -	return devm_pm_opp_of_add_table(core->dev);
> +	ret = devm_pm_opp_of_add_table(core->dev);
> +	if (ret)
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to add OPP table\n");
> +
> +	return 0;
>  }
>  
>  static int iris_init_clocks(struct iris_core *core)
> @@ -88,7 +102,8 @@ static int iris_init_clocks(struct iris_core *core)
>  
>  	ret = devm_clk_bulk_get_all(core->dev, &core->clock_tbl);
>  	if (ret < 0)
> -		return ret;
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to acquire clocks\n");
>  
>  	core->clk_count = ret;
>  
> @@ -97,8 +112,10 @@ static int iris_init_clocks(struct iris_core *core)
>  
>  static int iris_init_reset_table(struct iris_core *core,
>  				 struct reset_control_bulk_data **resets,
> -				 const char * const *rst_tbl, u32 rst_tbl_size)
> +				 const char * const *rst_tbl, u32 rst_tbl_size,
> +				 const char *name)
>  {
> +	int ret;
>  	u32 i = 0;
>  
>  	*resets = devm_kzalloc(core->dev,
> @@ -110,25 +127,34 @@ static int iris_init_reset_table(struct iris_core *core,
>  	for (i = 0; i < rst_tbl_size; i++)
>  		(*resets)[i].id = rst_tbl[i];
>  
> -	return devm_reset_control_bulk_get_exclusive(core->dev, rst_tbl_size, *resets);
> +	ret = devm_reset_control_bulk_get_exclusive(core->dev, rst_tbl_size,
> +						    *resets);
> +	if (ret)
> +		return dev_err_probe(core->dev, ret,
> +				     "failed to acquire %s resets\n", name);
> +
> +	return 0;
>  }
>  
>  static int iris_init_resets(struct iris_core *core)
>  {
> +	const struct iris_platform_data *data = core->iris_platform_data;
>  	int ret;
>  
>  	ret = iris_init_reset_table(core, &core->resets,
> -				    core->iris_platform_data->clk_rst_tbl,
> -				    core->iris_platform_data->clk_rst_tbl_size);
> +				    data->clk_rst_tbl,
> +				    data->clk_rst_tbl_size,
> +				    "clock");
>  	if (ret)
>  		return ret;
>  
> -	if (!core->iris_platform_data->controller_rst_tbl_size)
> +	if (!data->controller_rst_tbl_size)
>  		return 0;
>  
>  	return iris_init_reset_table(core, &core->controller_resets,
> -				     core->iris_platform_data->controller_rst_tbl,
> -				     core->iris_platform_data->controller_rst_tbl_size);
> +				     data->controller_rst_tbl,
> +				     data->controller_rst_tbl_size,
> +				     "controller");
>  }
>  
>  static int iris_init_resources(struct iris_core *core)
> @@ -195,6 +221,8 @@ static int iris_reserve_iova_region(struct device *dev, struct dma_iova_state **
>  	return 0;
>  
>  err_free_iova:
> +	dev_err(dev, "failed to reserve IOVA range %#lx-%#lx\n",
> +		end - chunk, end - 1);

probe also prints "failed to reserve IOVA region" when this func
fails, so  same failure is reported twice. One message is enough.
The one here has the useful range information, so caller can just return.

>  	iris_unreserve_iova_region(dev, state);
>  	dev->bus_dma_limit = dma_limit;
>  
> @@ -204,8 +232,17 @@ static int iris_reserve_iova_region(struct device *dev, struct dma_iova_state **
>  static int iris_register_video_device(struct iris_core *core, enum domain_type type)
>  {
>  	struct video_device *vdev;
> +	const char *name;
>  	int ret;
>  
> +	if (type == DECODER)
> +		name = "decoder";
> +	else if (type == ENCODER)
> +		name = "encoder";
> +	else
> +		return dev_err_probe(core->dev, -EINVAL,
> +				     "invalid video device type %d\n", type);
> +
>  	vdev = video_device_alloc();
>  	if (!vdev)
>  		return -ENOMEM;
> @@ -220,18 +257,18 @@ static int iris_register_video_device(struct iris_core *core, enum domain_type t
>  		strscpy(vdev->name, "qcom-iris-decoder", sizeof(vdev->name));
>  		vdev->ioctl_ops = core->iris_v4l2_ioctl_ops_dec;
>  		core->vdev_dec = vdev;
> -	} else if (type == ENCODER) {
> +	} else {
>  		strscpy(vdev->name, "qcom-iris-encoder", sizeof(vdev->name));
>  		vdev->ioctl_ops = core->iris_v4l2_ioctl_ops_enc;
>  		core->vdev_enc = vdev;
> -	} else {
> -		ret = -EINVAL;
> -		goto err_vdev_release;
>  	}
>  
>  	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
> -	if (ret)
> +	if (ret) {
> +		dev_err_probe(core->dev, ret,
> +			      "failed to register %s video device\n", name);
>  		goto err_vdev_release;
> +	}
>  
>  	video_set_drvdata(vdev, core);
>  
> @@ -306,17 +343,22 @@ static int iris_probe(struct platform_device *pdev)
>  		return core->irq;
>  
>  	core->iris_platform_data = of_device_get_match_data(core->dev);
> +	if (!core->iris_platform_data)
> +		return dev_err_probe(dev, -ENODEV,
> +				     "missing platform match data\n");
>  
>  	core->ubwc_cfg = qcom_ubwc_config_get_data();
>  	if (IS_ERR(core->ubwc_cfg))
> -		return PTR_ERR(core->ubwc_cfg);
> +		return dev_err_probe(dev, PTR_ERR(core->ubwc_cfg),
> +				     "failed to get UBWC configuration\n");
>  
>  	ret = devm_request_threaded_irq(core->dev, core->irq, iris_hfi_isr,
>  					iris_hfi_isr_handler,
>  					IRQF_TRIGGER_HIGH | IRQF_NO_AUTOEN,
>  					"iris", core);
>  	if (ret)
> -		return ret;
> +		return dev_err_probe(dev, ret, "failed to request IRQ %d\n",
> +				     core->irq);
>  
>  	iris_init_ops(core);
>  
> @@ -327,11 +369,14 @@ static int iris_probe(struct platform_device *pdev)
>  	ret = iris_reserve_iova_region(dev, &core->iova_state, IRIS_NP_RESERVE_IOVA_START,
>  				       IRIS_NP_RESERVE_IOVA_SIZE);
>  	if (ret)
> -		return ret;
> +		return dev_err_probe(dev, ret,
> +				     "failed to reserve IOVA region\n");
>  
>  	ret = v4l2_device_register(dev, &core->v4l2_dev);
> -	if (ret)
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to register V4L2 device\n");
>  		goto err_unresv_iova_region;
> +	}
>  
>  	ret = iris_register_video_device(core, DECODER);
>  	if (ret)
> @@ -346,8 +391,11 @@ static int iris_probe(struct platform_device *pdev)
>  	dma_mask = core->iris_platform_data->dma_mask;
>  
>  	ret = dma_set_mask_and_coherent(dev, dma_mask);
> -	if (ret)
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to set DMA mask %#llx\n",
> +			      (unsigned long long)dma_mask);
>  		goto err_vdev_unreg_enc;
> +	}
>  
>  	dma_set_max_seg_size(&pdev->dev, DMA_BIT_MASK(32));
>  	dma_set_seg_boundary(&pdev->dev, DMA_BIT_MASK(32));
> @@ -355,8 +403,10 @@ static int iris_probe(struct platform_device *pdev)
>  	pm_runtime_set_autosuspend_delay(core->dev, AUTOSUSPEND_DELAY_VALUE);
>  	pm_runtime_use_autosuspend(core->dev);
>  	ret = devm_pm_runtime_enable(core->dev);
> -	if (ret)
> +	if (ret) {
> +		dev_err_probe(dev, ret, "failed to enable runtime PM\n");
>  		goto err_vdev_unreg_enc;
> +	}
>  
>  	return 0;
>  
> 

