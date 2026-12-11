Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974485;
	b=USSl4WrgChbJ6wRtAxRfE91/F+9JEwzqm5ilIKLevjmHlnHnYcxAznXUbsK8/wXg9mbL
	 6z4Daz/Ka6431lmUH3Xw6V0AfqJ90GXWyb0Mp5asr+6LRlQzuFzP0ON/DEmTHwmj+IwmN
	 RahstruqAK/cYumJR0nzh67wcWlbDjsfgEPASE68t/U0PUkS28KCaok3Vq85J0Ey/UYmz
	 IVInkgelUXYTNqOQJeI6LCdJaNm5YJ5meTDzizkfHmnqPozpFxahOKuJv6MeC69uzdm9H
	 j2fhOSGkWavKgSO4tKi6w3y2fIKQwrGuzYPTXfSXmKnGbnDrHkxhbZHy24+2MONV8Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qoVKFQGRtlMzPYFWqV8kNvdPLQWTpC2q8TNxohL6sLY=;
	b=IF1/gxSSzClO7xzvVzeaWMPTTMwakcbuuCGrtpuY6lHUvx9sV52n2FM2QOI2vAq7Xnaf
	 AgCm/Qum5rnQLSfpCM9sTsbrsFfxEVvepsKj1p9hB9jLy0tUfTcRiO01DG4U4EkrYxgWG
	 8ZeX2Z+6FNsQi5uHWvxCOAnqcEcFF1AI4DU7TSvJ5XFWxpc4Vx/Yt1vxVwSjxMmiEAlxV
	 lQ9ow2Ngs6Zku3mauNEi3/Tj3XBsK9SmKbOtKCsYyOHu/VVu29BOohqTt1r1qyGqT8n2T
	 Qpm+auUXwJc9353jyfuJsmVYgsDAEex/BpUYoWrhNTYK6jsaocNppHUc+vjDWYsjJOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GdRi9LKy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9ikWBTH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CE6606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1CE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GdRi9LKy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E9ikWBTH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6IaNS3532949
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:34:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qoVKFQGRtlMzPYFWqV8kNvdPLQWTpC2q8TNxohL6sLY=; b=GdRi9LKy2z1DqesB
	dK8lRMm1PKbdk+BfHkRJQftIbjbBj3hRpe2wv23Nyoa+sMVxSlQluaQ2QEb0zDxM
	EP+gyFt4vEyFLNrxk8o8zREa9jqc7OP5cg1Uo6d77zAWUB/2HlfblBCgGSrIsxWO
	/4CQV2rj/ZMRJKh3AFMlhGw/0LQTm5ZUdxY+KVl+T5rcVUlMZy0tpoN1l6DXjbRU
	TNKJwDjRIwh8MTYh+6rbWuWcgKpyCe2rMHZvXlIMXw5EFJPVsBlf/b5kOUltthmX
	xZEgxS3f2BEop9DXhP+nTjosMSBtBrD1xdY7kE4/W+IsOIbEsgRgbb54sEhGrrSE
	FnPeVg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv08us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:34:43 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so547762a91.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796974483; x=1797579283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qoVKFQGRtlMzPYFWqV8kNvdPLQWTpC2q8TNxohL6sLY=;
        b=E9ikWBTHTSgc7DRdVwPMd81JQ8sfc678ptzEenxdm1/jV+m6algpWvPsYZexRROZhf
         aDYCjf9ntGyLjQLvYZKJAgBkk30waElyaLjcOLAaXxBI31ibMHE4iDlZ6f+bUsi5uVXZ
         /7A+tFXQXMJpWrxPB+HaaqS5fsEOp2NqzQPzUccogZ/EebmstP3YaNMruh2xDVh0Csih
         S6kfvraDLYXFDid5peOrhgpmeP/iJZUNXypsZDh30iXqJHnYnM0U+V+Iikt/TbJikvos
         /HO9IBRJ1I1f6v90fPdzHSjyHzijbJm4K8eAOkQyxZ8VIlhiDorC+6qP0cIu2zXNHH28
         wHZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796974483; x=1797579283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qoVKFQGRtlMzPYFWqV8kNvdPLQWTpC2q8TNxohL6sLY=;
        b=zWFmcQyGG+JKp7gPmz/o8j1/atzfetu96GzOTg4hrABJSswWySyyXWmevnU+hjURnb
         QCH8ydWIxo1H2lAxtDr/G7qiYz8//mT+XWj/LKd8ZYTsz77bpN2qHRVM0XXKStzgREkU
         qiDQo5l6NsaKOP4MogwcATNw+GiOVNUV9vMrtPdKIfZRVDu5/nDX3OtQW8w9OrtELPfY
         /s2axxdSOjEODvA7ynGU47EzR4v0vsqRF9moPMIOHbtFrFrh5HjpYfNKva/e4tt6JWoh
         svhrFoBnt8sfzRyYkRAMp3nuglpcJg59jQId51dMPeOTZu4fSyCjIx+Muvd44Ndzfavz
         2vGA==
X-Forwarded-Encrypted: i=1; AL+hErGSa60eNBXuh8UzSmETNJawgcoZjgK0YPqgqJ90FZW1HFjF88f3a6dOlXABnl93R0929WaZjThA+rudrGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7W52Z7USomdmIZ2DMvIlCgaw6EaNq/Jf1yhY0FI1IrBIYURLi
	fjnGSErcvtuogAsTiCoL7s0xYgCH/UMI+dkY3iq/3CVawZlz0tZZ5PfVvz2rtbNA3Bd8bY4p0Wp
	zFF/VZ9zqjbHxCwP8HezKRcpFydZ5BUmZp+aQ3h814TtdKXUV0C5cJSVEjsEW44dK2Co=
X-Gm-Gg: AZFdTZcG+3Qg3/vicK94WbhJsF6HHDUGkTYBD/DhGNAN/DIw/Ed+D4XA6ldnEQI4FAz
	2COj/eBmw7V1Rz8a6Iw3wlmXDvqhUF5MyHxSlBHMQhrfuGbiAYLsZu7pH0YozwkYNBM6JnRqiy5
	Mmm6qg/9eYPnA8/UNQa7w23rHPtdMRDjaln36sovW8MOm8gZcKLhvEw9jJoM91+tryY48syXG4x
	38ohbgsbW6vRs4qB4NesXG+K+oFsOSzHWFunJSkRqqVFuapEGmAh49VmSvx88GZbD1ginDj2ozW
	lw0+IwqLy6handn8b2YKx38svyDNaMfBOn16ulk0yphteCDk8J81WCBS9sJLrx8p1VArdFxRc8f
	YgxMxMgEwqSUXcm0yaah3EbJsKDuiGrxNr6cpCHCYpTPHRmoI4H0B9CLN0K03bRclaPifN9G9lN
	GY0IogruXULtM0KfjpHzKcCRMHty7HG+wyarISV3QgUeasWA==
X-Received: by 2002:a17:90b:4acc:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b8ba8b3b9dmr1449090a91.58.1796974483046;
        Thu, 10 Dec 2026 23:34:43 -0800 (PST)
X-Received: by 2002:a17:90b:4acc:b0:3a6:f1d2:57f3 with SMTP id 98e67ed59e1d1-3b8ba8b3b9dmr1449069a91.58.1796974482568;
        Thu, 10 Dec 2026 23:34:42 -0800 (PST)
Received: from [10.133.33.127] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc43a4b3sm1344817a91.4.2026.12.10.23.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:34:42 -0800 (PST)
Message-ID: <def3cb80-7bfc-4011-96ac-ea1bf2239582@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:38 +0800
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
Subject: Re: [PATCH v2 1/3] opp: Use the first clock for multi-clock frequency
 lookup
To: chuan.liu@amlogic.com, Viresh Kumar <vireshk@kernel.org>,
        Nishanth Menon <nm@ti.com>, Stephen Boyd <sboyd@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
References: <20261210-opp_core-v2-0-ee08f482ac24@amlogic.com>
 <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
Content-Language: en-US
From: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
In-Reply-To: <20261210-opp_core-v2-1-ee08f482ac24@amlogic.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: eJQI0mjwn3CRT6gqGcoI87AS1y4zpQcf
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1ba793 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=BY5PBP3jAAAA:8 a=qNEj7ALWaH75HV-GOZ8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfXyOrakeg9MJjW
 s0jG06bsEOFFj0V5h0xTZ62AfaJJikZZUO4TYGRgGILCVduHkNUnjHIkjrs/250SZ8xayxLQ668
 txTbHaBD/FbKnMK2E1Wo16sQHT9pL1AgMbbDjrTkyHdAVjzI7Ogwr5b8WCpyYWCpcHfRgvl5WlY
 RC28hQ4d4IL7I9fkuV1jUA3vjl/oQ+SeCwPXaSDKs7WmXzRQBbv79wraXsSRXMKYloDoVZtVvev
 eM2zpMLUm6Mb7q/dl+aDQZ9aqLLPpTuaUnHaNhUKW+t/onPdilWz5sP0PmlcvLT+x6PL0wHWERD
 o/5zxf8aA70nih97hgxKweEo1LK4wpCRzgjKl/RmyXnAoiT/QkiZcLnrgKRzx5GewHUSEaONgBC
 310Y/W7jaJ4EbU2TTfUlIPOtv86tvIjmeWZH7Zm0VvMRvCoaZqfF0BCfVQ5MMD9ax47DVYN3IrW
 /7s5bx7pzwTPZejVcKA==
X-Proofpoint-ORIG-GUID: eJQI0mjwn3CRT6gqGcoI87AS1y4zpQcf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyOSBTYWx0ZWRfXyLG9zdpoucj5
 2nIZPb81OOoEpQpGJ91+tVtAjGBHtksJwD+24J7IIWIYKtsOhCQDvqatHwc+iuDsE9aT0zs+A7J
 1hVqu6JnP1jU/n7F4EtzPOA6NXYqpdM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110029

Hi Chuan,

On 12/10/2026 11:00 PM, Chuan Liu via B4 Relay wrote:
> From: Chuan Liu <chuan.liu@amlogic.com>
> 
> The OPP core supports configuring multiple clocks through the
> config_clks callback. However, frequency-based OPP lookup and
> initial current OPP detection still assume a single clock in
> some paths.
> 
> For multi-clock OPP tables, use the first clock as the primary
> clock for frequency-based OPP lookup. Keep the single-clock-specific
> helpers unchanged, and use indexed lookup for initial current OPP
> detection.
> 
> Also allow dev_pm_opp_find_freq_ceil() to use clock index 0.
> This is needed by users such as CPUFreq table initialization
> and Energy Model registration, which use this API without an
> explicit clock index.
> 
> The primary clock is used only to identify the target OPP.
> The OPP configuration callback remains responsible for applying
> all clocks associated with the selected OPP.
> 
> Signed-off-by: Chuan Liu <chuan.liu@amlogic.com>
> ---
>   drivers/opp/core.c | 18 +++++++++++++++---
>   drivers/opp/opp.h  |  3 ++-
>   2 files changed, 17 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/opp/core.c b/drivers/opp/core.c
> index 4ccce7b6afcb..69a872522da4 100644
> --- a/drivers/opp/core.c
> +++ b/drivers/opp/core.c
> @@ -769,13 +769,22 @@ static noinline struct dev_pm_opp *_find_freq_ceil(struct opp_table *opp_table,
>   					assert_single_clk);
>   }
>   
> +static noinline struct dev_pm_opp *
> +_find_freq_ceil_indexed(struct opp_table *opp_table, unsigned long *freq,
> +			u32 index)
> +{
> +	return _opp_table_find_key_ceil(opp_table, freq, index, true, _read_freq,
> +					assert_clk_index);
> +}
> +
>   /**
>    * dev_pm_opp_find_freq_ceil() - Search for an rounded ceil freq
>    * @dev:	device for which we do this operation
>    * @freq:	Start frequency
>    *
>    * Search for the matching ceil *available* OPP from a starting freq
> - * for a device.
> + * for a device. For multi-clock OPP tables, the primary clock is used
> + * for frequency-based lookup.
>    *
>    * Return: matching *opp and refreshes *freq accordingly, else returns
>    * ERR_PTR in case of error and should be handled using IS_ERR. Error return
> @@ -790,7 +799,7 @@ static noinline struct dev_pm_opp *_find_freq_ceil(struct opp_table *opp_table,
>   struct dev_pm_opp *dev_pm_opp_find_freq_ceil(struct device *dev,
>   					     unsigned long *freq)
>   {
> -	return _find_key_ceil(dev, freq, 0, true, _read_freq, assert_single_clk);
> +	return _find_key_ceil(dev, freq, 0, true, _read_freq, assert_clk_index);

With only this patch applied, a platform that sets up a multi-clock CPU
table via dev_pm_opp_set_config() now gets past cpufreq-dt probe, but
set_target() still calls dev_pm_opp_set_rate(), which passes ERR_PTR(
ENODEV) to clk_round_rate() and then oops, until patch 3/3 switches
set_target() to dev_pm_opp_set_opp() for such tables.

Documentation/process/submitting-patches.rst asks that "the kernel
builds and runs properly after each patch in the series".


>   }
>   EXPORT_SYMBOL_GPL(dev_pm_opp_find_freq_ceil);
>   
> @@ -1242,7 +1251,10 @@ static void _find_current_opp(struct device *dev, struct opp_table *opp_table)
>   	struct dev_pm_opp *opp = ERR_PTR(-ENODEV);
>   	unsigned long freq;
>   
> -	if (!IS_ERR(opp_table->clk)) {
> +	if (opp_table->clk_count > 1) {
> +		freq = clk_get_rate(opp_table->clks[0]);
> +		opp = _find_freq_ceil_indexed(opp_table, &freq, 0);
> +	} else if (!IS_ERR(opp_table->clk)) {
>   		freq = clk_get_rate(opp_table->clk);
>   		opp = _find_freq_ceil(opp_table, &freq);
>   	}
> diff --git a/drivers/opp/opp.h b/drivers/opp/opp.h
> index 9eba63e01a9e..59f6df40e2de 100644
> --- a/drivers/opp/opp.h
> +++ b/drivers/opp/opp.h
> @@ -182,7 +182,8 @@ enum opp_table_access {
>    * @supported_hw_count: Number of elements in supported_hw array.
>    * @prop_name: A name to postfix to many DT properties, while parsing them.
>    * @config_clks: Platform specific config_clks() callback.
> - * @clks: Device's clock handles, for multiple clocks.
> + * @clks: Device's clock handles, for multiple clocks. The first clock is
> + *        used as the primary clock for frequency-based OPP lookup
>    * @clk: Device's clock handle, for single clock.
>    * @clk_count: Number of clocks.
>    * @config_regulators: Platform specific config_regulators() callback.
> 


-- 
Thx and BRs,
Zhongqiu Han
