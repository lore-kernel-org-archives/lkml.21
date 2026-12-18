Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602020;
	b=Pe+xMwKtYW7mzcW7dyCaQeddwuZ9nQleC3MoSDIhbfJXqRYCx+w9LNQG/Ht0cD4kGViq
	 Wad435SzBy2jUdaTL0q2/HtNe0SZJjMwFxAd1zfujwb0zRXWfLYMofKJKfajCViiC+Xld
	 iFphuuhlf2WuKqCZo4GvmDFRIoQqyUGtUibF2YPXrl3oqZy3hw0WHq6gSbhaBZG9l8LqG
	 Gspbf6WiekOTCpOOkmWNkIo59xBM73nukChxJspTbsXXcSH4d7j5u0n+hvHaXFyD4kqoZ
	 TvoFDnWMR+kb+y10nIaQBtLlpeomfVsZ8DSJKp9Aq3vX2Kldl6oGmb25st9ClJohT3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=;
	b=De0C/G5uRGI/HtiivoJ9LZbWV7K1NXWElkWJwfNmJ0NZ7kuATyQE6pDovUBliHxBTDpA
	 ap9MjH6gmQOvQnfVhTkH2bK0fGPojBuUvLhHhP4FdBWMtxr0pJpge2Fw5ZRaGWWnDcMP2
	 tTBTKDWkMBc8usXn2BZAeSTi6aapJo65uuD3Hap8QUyfAD7u43XiIiF5weCFT1aYZ6kxs
	 +GtbS36jo7cXn38uejfGquyeSqH7XpUQbtZ3PxK+cYXJ8iMCYOxZub3YbCiE9sBc4UXiU
	 a0Tzr0ySKZhUDM8+Tepv4N8bLqelR8Z/3Vo963vDiadVe8NCzXqUDNjpcHfxrMC5wuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qh6lWN+U;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4427B606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4427B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qh6lWN+U
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so14406235e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:53:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797602018; x=1798206818; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=;
        b=Qh6lWN+UH6a1401I5yx4XERZJxur4OiuKZmbDxwygdbNEqyOmlnMBYf7kaGcOVrGUk
         vVOG3siEtGr1jGpRU1siYWCp+bWFJrDhT08AQmlHgSpOW0vAheMLrBQr7JaRjYtreJsO
         F7nULS3uB+Aki6xtm8lsTdvrhYZGvvu8eXdJnTBmA8uLNq1TqVqoTTzGDfIX2aUFQZ+r
         6TtVSmWs8YxsU8L6ggZdl/GMprVAlICHsdM2ucAKz1YnaFwR/X+HYvKavAe0vyAIGu0a
         JEDC6ujjVIWsIaGeKPtfoXW8JO75M+JRny4oMGqpK3NlFUvxCuNDDVDUKPBI5w+kmkBs
         oq3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602018; x=1798206818;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YmeIExV5RCvDSjUZEON9jLBPfLTXlmzHE52AjXBZaGM=;
        b=Iz5DzR3gJbYSjU2+D2mcPjXp9BxcgbLENZbHyzyDIS1F3YteXhRS6+YuQyropat19g
         Q9AUq6OnsCwXw8aKKCsEXpXeFOLag8FBtxGfe0WQWGbd1vbWLugc77kagSxQcWI3j2vM
         btAHbOYw5oFWlLLM6W6JXQsqMr5g7toT5+fPuU3s0+v8owZwo1LkHDn/qW8D17cs3VCG
         9oIxIjNxa4tO+7ImyQkd7jetR+zzVH4AYHGbFLGN2yGuBqmcfKRoL2SLaRTQa9YT4UPT
         fQzN8uISbjCpOFDtR0nAqRXzvk6nfCeHA4r2PYxeT4LHahF0kAyy0p0YRMByIKorazgT
         DNeA==
X-Forwarded-Encrypted: i=1; AL+hErHwfi5SP4sfOKSw/bY6D2qSAQbYNLfR4UI99fr6sf1gxAKgemMRWLDexHtdPIUFWJGXVwHhnLPZlhELDd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK2movJvFohAwh+XEq07JndAJeBhWlCN5ykFkwsI/lFcJIi1/H
	uLkxlBruV5y147VGiouqK3tItUImm+lb3xPO/MsrazApGedKHj2zWzUpyVqBT05G4p4=
X-Gm-Gg: AZFdTZdUHON0lJu6HAEEmLPeiOFvgpsG5fErP1kVBp8vLE6JjpdK96//1burR5645lP
	VZvOUVu6WJHhqpNcOUMhESnhDgUcu++RsVVm9FaJqP+y6zZ18Sa5YbjXXIOa1wwPUwgjiK+umFJ
	SAiL8fItw8MlheuOqPWbpNyMqiZWrGNp4miGTyjqRS3Wdy+ZSkpiRQl5IHIHDMfyPVsi7D+Upyz
	PIzNuLwnp4rD1SK27ZI/3xVjKH4MI4VGuevyOyNyTKUK3oiRO4xQZn5gzWhkj0EsI667/kvju+t
	RO29HluL5YNLa7DI2dXQyKg3B6GRvIKECEOvBUTF3lgH4qZk7ClALb3AaxpBmQh+7Oy2Vul/rv6
	zSrhSm1ZnQVCgXA1wcE7cK+RTzHNEeV++SUgsqUFeONdbUYHueVuj7OKCKR2qKSHtXqhoUIoXao
	PJT93nJePT+zlxH0sDdC38rFtLpF0ipUBdkRz+KB2IK2pHm+q6wmcPZjw0ZsaVzTAPv7aa/bzHI
	6cnCXG7v10JzD0lhE3Gpx4CFl/eL5LbIMKjlKpCW8hDLCRP8fijC6WlYUck61zhA//vLKpjO2YW
	adnUUnUqKvHFj6nATT0sH8+O6+AJwu+xmsPfpqjcvA1QTFPHzoOBSFk=
X-Received: by 2002:a05:600c:474a:b0:4bd:8c55:bca6 with SMTP id 5b1f17b1804b1-4bd9df4b05fmr96205005e9.3.1797602018559;
        Fri, 18 Dec 2026 05:53:38 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd92e49c51sm204713105e9.6.2026.12.18.05.53.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:53:38 -0800 (PST)
Message-ID: <0d194756-8d9c-4e1c-9f3c-34c505431ec5@linaro.org>
Date: Fri, 18 Dec 2026 13:53:37 +0000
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
Subject: Re: [PATCH] perf: arm_brbe: Freeze on PMU overflow only when kernel
 branches are recorded
To: Leo Yan <leo.yan@arm.com>
Cc: Puranjay Mohan <puranjay12@gmail.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Rob Herring <robh@kernel.org>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Kunal Pathak <kupathak@meta.com>, Andrii Nakryiko <andrii@kernel.org>,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
 <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
 <CANk7y0jf4LsnJuiUMDD8A8P_vyen+Dr4TUq8xZp0PahMHqHh0Q@mail.gmail.com>
 <20261215184917.GJ7232@e132581.arm.com>
 <22c51e28-9ed4-4465-9afb-09f1918148e7@linaro.org>
 <20261218104648.GM7232@e132581.arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261218104648.GM7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 18/12/2026 10:46, Leo Yan wrote:
> On Wed, Dec 16, 2026 at 10:26:38AM +0000, James Clark wrote:
> 
> [...]
> 
>>>> For v2 I can add an opt-in format bit that leaves FZP clear. Asking for
>>>> it together with kernel branches would fail at event init, since the
>>>> handler's own branches would then be recorded. An event with the bit
>>>> would not be scheduled together with branch events without it, the same
>>>> way as differing LBR filters on Intel, and a group mixing the two
>>>> would be rejected at open. Without the bit nothing changes. Does that
>>>> sound right?
>>>
>>> My take is this patch effectively reduces the rejected samples for user
>>
>> Only for this specific use case though.
>>
>>> only recording. When both user and kernel branches are recorded on the
>>> same CPU, this patch keeps FZP set as it is today. Would it be a
>>> reasonable trade-off to avoid adding a new ABI?
>>>
>>> Another reason is that CPUs with FEAT_EBEP could mitigate skid on CPUs
>>> that support it, potentially reducing the mismatch cases.
>>>
>>
>> It's hard to tell. I'm 50/50 whether it makes sense to make this change or
>> add a new flag.
> 
> The PMU driver leaves PMCR_EL0.FZO clear, so counting can continue

Yep clearing FZP makes BRBE consistent with the PMU counters, so I'm 
also leaning towards V1 of the patch now.

> after overflow. When BRBE records only userspace branches on a CPU,
> the kernel is a prohibited region for BRBE. With both FZO and FZP
> clear, user-only counting and branch recording can continue up to
> IRQ entry from EL0, consistent with the sampled IP and FP callchain.
> 
> I'd also consider whether llvm-profgen could safely recover rejected
> samples by checking callers. We'd need similar support for kernel
> profiling anyway, and it might help us avoid adding a new ABI.
> 
> I lean to this patch, but I'll leave the call to the maintainers.
> 
> Thanks,
> Leo

