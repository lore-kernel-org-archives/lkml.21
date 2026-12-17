Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514890;
	b=b/rM2EKQ5SGkv0tA+Buh2wK2jgUERcZnxwCXNLXKQdbx3QoUPLupOSvuiqHR+kAeNX9J
	 4GO9DlNBCTfPFZ7ba3dUGGJWbo/q4rQlgVO5Hs8+qj8kEQfLKC9rYUHw/KjE1bf0MfHfp
	 +Hs+5+sjx+9aUQuggkAUKPyM63WnsQAvPvIQcost4VKguHvLhz6ABksWYdcWXTJwVRD/6
	 aKjybX4Qsx70I75eVp/4295eJGMxbKPqmNlg6ofuT1F7nWth7yOc+mWwNyfalRA2pCSal
	 YUZZTANDhOrIBYULoujgxW892TDEwNawtQMW1+aRiTbwu9/JI1l2SR4Cq56KBqCbgrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=;
	b=ekTCGemy9vrfya4JtKKK39MNyKBroqGu70EIVOC2QnFyZMl+xtnFP0xoqDWn4h8FhgYZ
	 4j9pVgF4yWqaHkJrwqxeueY3vwiMx/TAZVlEhFHJa3Jl6BI+0Un5F51+MjGcDktwXbwU9
	 8EMYhDrAZGtL/SNJXlkeyS7jZGOQdp5TOL5JIPpGL2jBNsdowkM5I9jBR7w4MmMQCCgHJ
	 QcOjOVhFSrfMm6xwrkAy0aBiHXFP39DIQ+JiiVWF6Egf11lT8gJ1vZK6csO5+5mUm/TOO
	 oH1VCmMDaeZol2wau4U3J+rOYW024fiJ8iwoyvZHyl8ztVkI1c7xqdkVjNwHAAoFWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d5CgcIen;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8BE606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:41:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF8BE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=d5CgcIen
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so458168f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797514888; x=1798119688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=;
        b=d5CgcIenZVGe0OeiSTsMN/lFk6JmGjatnkaiW/2GKo7X3dAZyuHAD7Ht/rni4a9fJo
         dMHQbEgmwpgt4b6/aIvbAIdBL5CEnVvRrdNAxU9SuJgrsWcNLeCzndI7sTgDVF6LafO6
         ALnivc/4Wo+VYJwBhSBvwriKH3rvz5/XnSA6iPxg9rKnw9yuEYwN5oA8SBo+I603iL5E
         KwDO3RP53t1YBW4I7vrv7yHNKeYPEduOQ2gonNpof5fDPW2qSUS5W/DxcIkL72qwAyFM
         dabk+eRsZj74C3kwP/P/aQmAkRYOqaSjp9oH9jF9igSAmumpHJxr3wUyLlVvpzVvWou8
         l+1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514888; x=1798119688;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vYs9O/37ZNHQysp4d8XHraSPCJS0f2sLAQvUWU6tmoQ=;
        b=eoIvcrUxMSyjigIK5UYgHuqYVX/FTmioklsC+Ppd6tZup3mytqkv8nAO580v4WTNuo
         kJnQRMyC/Z1gz4xEwVMJV//z06L65GTScYzw4RzI2fXSrwuajA45iJL0pMQ2eebK3B81
         T6G16pAdRAC0DciK6pALn/cPJhMmGlbhHaAQl7cgnrMl7MUP8MIGLLAOjoIpebwGpCf5
         R0w3NPfFnuSmkJjMJ4P/jdKFPQ5lKVl6VUXnKCdvyhcDyl9AEne8C1UzaWrF1mJlKuNX
         mjqFwU1V4Dk4DbabqWDgcH4MHuvpclVBW+utkzoFLmPtluPfgO7889KoneMvAFS2Pl1V
         RTcw==
X-Forwarded-Encrypted: i=1; AL+hErFybUjvqD7Q1bvweAJxN7rA4yEdmaDxCm1Vvvf0qXawg0uhv9Gr8CNT+wJmYcfnHTbks3/v/+1lHDy5qR4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq/uDbu8D4oHv3D2CWO7AYdB9es0TGquFIA9e0hy8mIT7C5dVg
	w5M4h3nc/pF6y/YmX/DNMj6cvqNdu6cbJgJmWqjHX4Mtr13QQWfUfJ0sM/LeW/cYYG4=
X-Gm-Gg: AZFdTZdxNUhc0/6Hm8tHyXRd5gGDOY6Il4x1YZakJXDdKcmprmbp8R1jZ1m0qcdBMbM
	F0XotEcbKwrJUi2fZfq1iojjVmn56QZ3wLhS8aWcqPjsQ8TfWaOZGk4jL8VZZ7XwLWlbQJisKgU
	1+vQKvlO9muOAkPm9eyzlAnuRBnOl/40ETFenwb3BG3NJG+Y1hyEiM7tXS4jY9PrZ//fLW9HyFM
	BxV7t+B6Xckxh/pOviNS6CWtH4rHh8R5JQSwlhyjx1ReYPQaZxbnZuKaO/o9YEuKzqAD3I2ncAG
	sqaNr3C6yGYdCwX3ftq6p5KnXxGpI7eBLmGpkcUzytKgObjsfljucpDhebN46QiImwc/ofQ2Ja9
	utrlQtu3ttROg2Bd6SkbLh+MAAGSPpsf5SYBvT9G9ZB0FUyh4GUDR0/LSJhYplBVSAQZudn24g2
	dvhCeVft0/5ctgARie3SoBwAYvNUcSnQZF5VMqJkgs4murrYyFO3U6QxKEuBK4vwvxEx3SmONee
	quC4E0X7u6EDzQbkajWziWgRjKORCO9O2NFO7D8eheWivnfmng+pk4ZBMvGJ8eQmx8dRxlprVjP
	Sumae6lERRXkDFILVaCPGl48BAB9Itb51n8j515XOi/GqTdQUlzJhlU=
X-Received: by 2002:a05:600c:698d:b0:4bd:812a:56e with SMTP id 5b1f17b1804b1-4bd9e069888mr31502605e9.4.1797514888258;
        Thu, 17 Dec 2026 05:41:28 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e7695sm13572502f8f.51.2026.12.17.05.41.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:41:27 -0800 (PST)
Message-ID: <d4936196-358c-4326-b8b5-8fcb8b49b1f7@linaro.org>
Date: Thu, 17 Dec 2026 13:41:26 +0000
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
Subject: Re: [PATCH] arm64: defconfig: enable the CoreSight ETM4x driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
References: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261217-defconfig-etm4x-v1-1-f4b32cf52fd2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 17/12/2026 12:44, Dmitry Baryshkov wrote:
> The ETE of the CPUs on Qualcomm SM8450 and SM8650 is described in their
> device trees, but defconfig doesn't build its driver, while it builds
> the rest of CoreSight.
> 
> Enable it as a module, like the other CoreSight drivers.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   arch/arm64/configs/defconfig | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index b1d57aa26cff..ddd054bae0da 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1840,6 +1840,7 @@ CONFIG_CORESIGHT_LINK_AND_SINK_TMC=m
>   CONFIG_CORESIGHT_CATU=m
>   CONFIG_CORESIGHT_SINK_TPIU=m
>   CONFIG_CORESIGHT_SINK_ETBV10=m
> +CONFIG_CORESIGHT_SOURCE_ETM4X=m

Hi Dmitry,

This selects PID_IN_CONTEXTIDR which technically has a performance 
overhead and isn't desirable in defconfig.

Now that we have ordered decoding [1], when using ETE with virtual 
timestamps, PID_IN_CONTEXTIDR shouldn't be required anymore. We planned 
to make a change to add a new config that separates ETE from ETM4 + 
PID_IN_CONTEXTIDR and put the new ETE config in defconfig. 
Coincidentally I started working on that today, so if you don't mind 
waiting for it we can drop your change.

Thanks
James

[1]: 
https://lore.kernel.org/linux-perf-users/20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org/T/#t

>   CONFIG_CORESIGHT_STM=m
>   CONFIG_CORESIGHT_CPU_DEBUG=m
>   CONFIG_CORESIGHT_CTI=m
> 
> ---
> base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
> change-id: 20261217-defconfig-etm4x-c164d7a25e55
> 
> Best regards,
> --
> With best wishes
> Dmitry
> 


