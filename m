Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035372;
	b=lxMW3k64ZcHYHIGjOCIqK4cPgdP4cq9wreYFezrPYcmmUZseUlVfvMSj5o5bADdedrtU
	 W9MBRgMCEqnIBItoDcGmuD/eliAtx+VdVjGcKM4dX5SuY8rqrqGP6RIHA5lb5QqCy09ru
	 tw3C73tBme/EKcxG/iMpsvY20JW686omuR/AxcVb01TAsyCSTsoIcLNvL2lJZu6n8U3s2
	 C5oEPvZXsZHEA+p/4VyE62ZOlnXWAByzhYpb6GJw7xcxuXQr5UXgqP16ltTrH82RCf2Xf
	 WAs+VAz8AQhlAu6FtyIIJmhT4PoV9sxIShcxC7K6nIQ3G2DxbvctunOyq6caypd7BxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=;
	b=DdF68t2/t51Znzh3zeo2yp2Ypl21CX1z1HBgu97YHeEhgoa6xKmfAud/3ZzMdj4nH9gW
	 XQmpU5zxdTfpiKL4e44T6tx39x/b2E0idtiSi7ElqWjG0W70LZjckF+AgL0L6Js0Nr4HJ
	 ek/2yn512wBNOyTZEdiAlFcYGOw1D1Q04qz23V8t1IrYuajRCrp/qscrzxCob10o+4Ke2
	 tSyWDoi6Y94XvnzxQ4F9frv5g9CcIBjHCP9gFIVW+znXxMpPxS5jeQNDZo8mGsTpZS6ar
	 iElq+GDwGY437c4eU1vw4B2SiFBTROxNJ0YFO6pJXCKHLzqQ/pzgvicECqzNRp3Tgvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hgPfQICM;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F08F0606A334
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F08F0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hgPfQICM
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4720184f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796035370; x=1796640170; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=;
        b=hgPfQICMR1ZPHfVMIeIJ6ZAb0FjRmeeQCgAUk19MgRzh+hj3opQhRgWcmQtdqxgXMo
         EjZdj4aTPBUf+km/tRy4+IOSAw8fsU5tOfXGAfSpnG2QahUaeKx8l9OmBjk6mV8L9SM8
         XZ+iKz/ylodq73xFFsd2He1CkzFDCJ8UheEBg+cFHI/NeBGU3sam4CmL7xkMYaBjhyjn
         wejifLOqn+mjZAMGsLu5qZ8ZJkkSPjhjGgdf1qd9UC0xA6ktv/vXdhmQc+Qz/YWD5JIK
         7xXelyyXqKo0EI5ADEAuw9x+aTgN7DxoQ8/IdtgwNwt9gDGL52N7n9fMq+pP0yj9U/oz
         tsfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035370; x=1796640170;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nri9SJQ4KYKqugozf0mDSD2zXcmyiYzCvEcOIXd2SyY=;
        b=eBnFyazQa71ig0BgYq19ken5Wy39Q4WrAosMnoLlNeVysBJXGN6KhiAOaJyqFHVk8H
         wAC2MzJy43p1gBu1tGZPWMw9z5QWaaSj8hyCOCjGc/yNvUisbSygfB+rfy05A9DLVs2N
         Ib3EDp/bBj9SZD9K6xw4hboBeiFTXWAcB/bKf5d+VhqXz4w56hSDT1WUgKiyWrqq3NhN
         fzWNbzyUvQ7wLuy5Eg2EOvCY4ebR1HKkCQdgAX9Zc3FUkR36/iCyAMUN1Oe80OvhJtik
         eDVpaVLWmflGebk35vKDtpsz/eiM2+uBhhz+w9k05H8AQ1A5L89aW73Uje4esWSdvt0X
         wkFQ==
X-Forwarded-Encrypted: i=1; AL+hErHNdDUPejuIIHWWI9ZgNMlhF4ws8nOHiU9CkgTxdDRVmvjII2ODq5bjvm4nX9IeE1XG5zUANOj0231Hpi4=@vger.kernel.org
X-Gm-Message-State: APuU4Z89g/5Q4JQq8bnoO8921Lsk88PnR+LmepqURmquKpopgYrjKJZm
	6NPrBx0KgigFYwoM8y08QSlUhKWO7QiBzhNKeFGlqRaIEh2QQKJUpMjjLVQW4UZOh0zVZqbbbxJ
	1FkHU
X-Gm-Gg: AZFdTZfcy/z6tnpQkvmKArmTMmrZjuKuNohznb6YYwh7gWwvMmdYaPzFk5Mcv5SpkTC
	oW4cTA/D1oVJ1ImP6FafxHU1H5UX/0m3BhyycCy+wWxcvEJp8tyqoOmRG/CuOQlIp8I6xvDT64m
	8XTlzKBopN8LlSStNabKM5RKq5462SjPIMa87HLELwiskARxA3KHBm4IBxf36Tsku1WIf7/sPsf
	gCT0TywEcuUEhZ9uTnw/dxUJYPpuFQohMDEGBOUeliTV37WzXL4vK1771x2FG1+jtgVPttV44C3
	2RhQtBygmMmPI3iMKOQAqWiQyMH+bifyAp9wDa8ICxy0/2Jmm1/3dj0nmshN/4Nm4ZN1/+Dse7k
	fnZKdlT7VD0HGvExygjVx6TRO6q2D7sJDNf/A6RWXNOD2vny0+XtsMqudl/QVkdLp4iCt0ArZaP
	X8zYVVXwdos1p8dTtTCearJ4xDlfY9lq7LE9C1/6Cm5hFx0INg7OnHzK49ZAsC2l0AFLM+c27y9
	GtvrnvkSbWRR5EPIHFIh0fRGreRqNqGlu18U4ZV0ZtbmdGdDa7sE0v9cMXEyT1Er139UxDlU63B
	9GwsD1uP0Z64PGHXpnn4c0ulEqK8OmopJg==
X-Received: by 2002:a05:6000:188b:b0:4af:e519:ccd7 with SMTP id ffacd0b85a97d-4afe519cf33mr56103819f8f.3.1796035370279;
        Mon, 30 Nov 2026 02:42:50 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf685asm65837916f8f.20.2026.11.30.02.42.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 02:42:49 -0800 (PST)
Message-ID: <da259d87-6b50-4598-9c7b-8f2aa978d8a1@linaro.org>
Date: Mon, 30 Nov 2026 10:42:48 +0000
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
Subject: Re: [PATCH v2 1/2] perf: arm_spe: Validate the inverse event filter
 against PMSNEVFR_EL1
To: Ping Li <leeonion.muyu@gmail.com>, Leo Yan <leo.yan@arm.com>
Cc: robh@kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 will@kernel.org, mark.rutland@arm.com
References: <20261130061331.90095-1-leeonion.muyu@gmail.com>
 <20261130061331.90095-2-leeonion.muyu@gmail.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261130061331.90095-2-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30/11/2026 06:13, Ping Li wrote:
> config3 is validated against the mask probed from PMSEVFR_EL1, even
> though it is written verbatim to PMSNEVFR_EL1. Implementations are
> expected to use the same bit positions for the two registers, but the
> borrowed mask also lets an invalid config pass the early check when
> FEAT_INV_FILT_EVT is absent, deferring the error to the later
> PMSFCR_EL1.FnE feature check.
> 
> Probe the supported filter bits of PMSNEVFR_EL1 separately and
> validate config3 against its own mask. Keep a full mask when the
> feature is not implemented so that any attempt to use the inverse
> event filter is rejected at the earliest opportunity.
> 
> Fixes: 8d9190f00a975 ("perf: arm_spe: Add support for SPEv1.2 inverted event filtering")

I don't think this actually fixes anything or is required. The ARM 
states that the availability of filters are based on the existence of 
the same events and features for both inverted and non inverted filters. 
The pseudo code also uses a single mask variable to define both filters.

Unless you can show some specific exception?

> Signed-off-by: Ping Li <leeonion.muyu@gmail.com>
> ---
>   drivers/perf/arm_spe_pmu.c | 10 +++++++++-
>   1 file changed, 9 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/perf/arm_spe_pmu.c b/drivers/perf/arm_spe_pmu.c
> index 707778c67dab..0b1a088bb7c7 100644
> --- a/drivers/perf/arm_spe_pmu.c
> +++ b/drivers/perf/arm_spe_pmu.c
> @@ -92,6 +92,7 @@ struct arm_spe_pmu {
>   	u64					features;
>   
>   	u64					pmsevfr_res0;
> +	u64					pmsnevfr_res0;
>   	u16					max_record_sz;
>   	u16					align;
>   	struct perf_output_handle __percpu	*handle;
> @@ -818,7 +819,7 @@ static int arm_spe_pmu_event_init(struct perf_event *event)
>   	if (arm_spe_event_to_pmsevfr(event) & spe_pmu->pmsevfr_res0)
>   		return -EOPNOTSUPP;
>   
> -	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsevfr_res0)
> +	if (arm_spe_event_to_pmsnevfr(event) & spe_pmu->pmsnevfr_res0)
>   		return -EOPNOTSUPP;
>   
>   	if (arm_spe_event_to_pmsdsfr(event) != U64_MAX &&
> @@ -1228,6 +1229,13 @@ static void __arm_spe_pmu_dev_probe(void *info)
>   	write_sysreg_s(U64_MAX, SYS_PMSEVFR_EL1);
>   	spe_pmu->pmsevfr_res0 = ~read_sysreg_s(SYS_PMSEVFR_EL1);
>   
> +	if (spe_pmu->features & SPE_PMU_FEAT_INV_FILT_EVT) {
> +		write_sysreg_s(U64_MAX, SYS_PMSNEVFR_EL1);
> +		spe_pmu->pmsnevfr_res0 = ~read_sysreg_s(SYS_PMSNEVFR_EL1);
> +	} else {
> +		spe_pmu->pmsnevfr_res0 = U64_MAX;
> +	}
> +
>   	dev_info(dev,
>   		 "probed SPEv1.%d for CPUs %*pbl [max_record_sz %u, align %u, features 0x%llx]\n",
>   		 spe_pmu->pmsver - 1, cpumask_pr_args(&spe_pmu->supported_cpus),

