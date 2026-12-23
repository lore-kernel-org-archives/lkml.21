Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011430;
	b=gus4Xew6XVJTswV+3d0Zn0K3ZJE5MSYeIBP8JH8m77isb9IrGHYClrQMVVpaEhEtX+wk
	 wtlGTSaCdHqLxW3b60VViG99LhIkexpd1w8xIhEd+LWA5htwtHxMnLhBifpMHdCe3c8c3
	 pqk+M4UAyBZPIqvDdPlXA/xHHdXzE0L79sBelBpqDxWfdtjXXWw08MraNz6BW51gG1aLD
	 9KvY3eeUFoHqxp3wul3j5NzeSDSxhv/7B5kcPC5wfP/adXENTirjlJgsZuBy0d7fnf6+7
	 4k9V5yUaQ3wIwF4gdoZftFc2LTj9sBCTxv+zDRlDUCo11GievNh8fRpKWxBu3O5Jmsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
	b=DiGaIJjgddEZl1Y+YgE/Ts6fvJjh6xzO7deGtlmnembSyfUXtkS3dJpMkg4t7fu+rLXj
	 RqcmXyEVDSgUw2Ni0PSXQuhfaRMxDrP5F00Za0PJUVPtSB/fxhLVk+1+YW7hEZ+ZjsEH3
	 kOVBPNQWqxyyulu+5coV6zn9k1sn3rbdKhi4N0ln/3Gf5JoUbD/p0VGY7JM1Mx++yXxec
	 WWTLSt4aMyw+65ZElJelai3/YmPz4Weh7tqG3oYJuWj3jp5U65FdtwIjzQLErdy5S0nKD
	 4DlyQk+HkD4PM5gCZnY0nZULAHrVKnRh738kJ92pUams7+s/8o7YrWZp/sdq5ZCSW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b678aEXJ;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 415F4606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 415F4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b678aEXJ
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so1999353c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:37:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798011429; x=1798616229; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
        b=b678aEXJBnMuBYM1n12+pfF63jjgdkDIuZmaeQdsT9y2leg0dR6goPeqLbqMBS4x9g
         JjwXI5aSup7CNXLlzTOcdfgrOCPyGaZTwVmB8NVJad/evyEeCY0MS94uxiaYeKchOzJc
         5OhI9LlytWxkFSgq13qNdcI5CuDPXyEa4Rn97e77NtgEtTdLBaBVTM2bDyqxGXuvrOw0
         omKOd8pxaZgfULP4u8vmNU0lAlkrpc4F+rJxVoFJ7BuM5bn/QpgtDzBgnZU1vlqeQ+lS
         aUmiqqF7puPzANSmScKfioBThQjFIpn2IBFk5NAFmQ7RPaQHzMLaxvd4pBsRSwQOi1px
         A2ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011429; x=1798616229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
        b=JikItNVYVpO+G8wILVjIv98KsyoWDtGwwu7KY1dKjn38xil+rUPp/XVKxP/NS6oGOI
         B18XMJIGwf7ue5yHYwGCmXN58qy5MqK3d3Jd0Re/o99lkHHNimoF8F/iVQHn1lUZvXVk
         ZLxyUyQaqO8zqYSZjeoUa9l6r3Il5CmBsU4AlItH3WGy40qsh+jSKIGEt2XvJ7wWppyq
         ugpQxTEpBn9+0GZxqUzD4n5nCSpGC/AFUPpKK4l/5e2Jn6L1Of/wRjeAzmS2kA+oo1qS
         VcKee3iHYoqhLdoeLBWNGl6dVcgb0WJfQaf7U6rjtT84FWB0C5OfoMHMdLVjbfJp5a/i
         VxuQ==
X-Forwarded-Encrypted: i=1; AL+hErFK7w9Tnpa3G36n0gd1waVgIGU3/RZp91uquM2k10ha5GiwYhHy5FCDbTmEiC4aegYZywGEKu4J4mVjI8I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdwsqPLY0JouyoeDJnFtoARfBARwbI7f3XZZkzzc/59M6WNGyI
	bqZAJV+DQa8J0FueQDHsxVTPozR77OF1grG2nObKlUaXFRIkG9v6hlSAgHT3VW/Xttk=
X-Gm-Gg: AZFdTZdDAE0tV7SR1HIV6VgBvS8sRFw7/dmoDKKf4C2wwBBNhUslTX9nNrdKODcar4+
	e8m7sauxeZ3lltKTNyX+i+S8hyNvdWaNsgmhOw7xFL2EH578YY9XP4b9pnUk9qDMzB6iDo4ZabS
	P9slbuT3i5cdOxbQz1NLDanAIlfUYVIUlIRyhPr4mhMX2StDnRcTwjJMzuHgBjbLYgcEbA433bA
	dTHB0678efbanHbo6KaXnyZHm+tl6IQgjs+kp+i9UzHWrFYiYDjbFlKMx1KbGUW+N5QcMRNdatu
	pVyAhQ8TEOytPi1syLD3jvgSuxDVNd3gJ4CtrOGRemHJ6BVW+eRz2vIgCzNmpo4I4jJVO3glabO
	e9k5K6JwNynBteLt1Wj5StBLiNw9orUUmg2+rnM/sOesaVDGlCL9unMvvqfjdGdjSCPFkk9cvpi
	kmNpEYsbCx1Tu0P3cF66bcCJJaa0yqCmPdhjDr+eHm4G0L/aX8ygq4Kui9Qsz5xCSCBbDBEMGSY
	LA8XxKphUKDzGTxOrdMsDflpsjUbgmkDQ4MCVXqCtIm3XAVDoM89rwVnkzcOWtr//U+UOB7v/BG
	wEYEIiIvd5IcG8ZRnLXBgeRRl+WGbwoGYAh9ApcqHvH0kTvCieb6
X-Received: by 2002:a05:701a:cc5d:20b0:1b7:8a24:edc5 with SMTP id a92af1059eb24-1c9b7db193fmr4352520c88.23.1798011429005;
        Tue, 22 Dec 2026 23:37:09 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm42225304c88.10.2026.12.22.23.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:37:08 -0800 (PST)
Date: Wed, 23 Dec 2026 13:07:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Robert Marko <robimarko@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
	ilia.lin@kernel.org, rafael@kernel.org,
	zhongqiu.han@oss.qualcomm.com, ulfh@kernel.org, lgirdwood@gmail.com,
	broonie@kernel.org, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Message-ID: <ayt6ITnkqgUsJtr0@vireshk-B250M-D3H>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-4-robimarko@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222191825.1086039-4-robimarko@gmail.com>

On 22-12-26, 20:17, Robert Marko wrote:
> Attach the CPR power domain while setting up the IPQ8074 CPU OPP
> configuration. The existing SoC ID filter keeps AC and HK frequencies
> separate while both speed grades receive CPR voltage control.
> 
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> index 3f933a434526..74abb3f47081 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> @@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
>  
>  static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
>  	.get_version = qcom_cpufreq_ipq8074_name_version,
> +	.pd_names = (const char *[]) { "cpr" },
> +	.num_pd_names = 1,
>  };
>  
>  static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
