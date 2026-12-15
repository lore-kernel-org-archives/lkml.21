Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351182;
	b=Hd7ROFauEG0LgifyyEjDNUXeS6QEbtUTRukzvmufwjW9dNDkKzTJnXyZK3vHY7Gxc3Ob
	 Lqkfv2z7TY2TanyyKAtZJaT21Ay1PC2D1lP7KSP2UB55RuSNbzS4BrH1G1JDP4ivR2zP8
	 lKTEDh/83SCnMWYBZRb1KuqSssV6sRAXxmepEBwhx+c+H5+RYJJIygTqOCILqjFNl6VyJ
	 jnbEmjiIMaty2A95XWKujnUHg1++wvt0vBWrXsYnnHVXDPAQ/6KjNwfkFcg3skHgEhSQ4
	 XrcqxduTzR0zDk2sfBYAbWwM/VYK4S05B3smPIBiKTpLIeUXMRiGKzmcPSyTxyVYTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=;
	b=Xwm+34njcDxCSPWIzfcDmp8dRwcki0UME5Z6PCKeetp8Jfj+Lcewk4dELpDqGeI8LV0+
	 sZ9cYvaMgbkuTD73eHLwo1oGknPVA+iQkxqwEX6dZS5wygrQPxeJJr8Y0dsZnDZKrEzuU
	 FoUlpX3Cqx8AVcUKnWtTWmw15H+IGl+RZGnaA9DdCEZ0ztjV6JFHVhA9U8sF4jDrS/eiU
	 dTFDrOfKNRLTDVhE9ssIqOO1dqu6tXSy6D9stFgWsts+NDT+nuJdcnfbrA0KhXJn2mfLY
	 OwA+ddfj/w1RZHNjBgO92rGorhuzg5rApSU7nQrU1z3JZ90MFwK181T7Iv0ru+aFgnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l3nkDN09;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 826AB606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 826AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l3nkDN09
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so6853015e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797351180; x=1797955980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=;
        b=l3nkDN09ZJqMLseXMF9YGSu3a7bgabC5+45VZC8wSaLOfnNDF/jWumvG56565wBWKK
         mLHe0yKvjnn5W+0YTojG8ezLBxTFQSjY1qvxET6UdaiHkGMOxp+kbyJ9kxIfy8vnNDUd
         qO/He/5r+3duTCpj2JTaOLAZkquCwJBzlTrZVraVE97/G50a+OdU44TbvO3ps6ifRh/7
         qR+DhI3peZnasibRNbnafEGe9UZB/pp0x7bXK0ybeQZVH8+22A+Q3W1CF3b28bgE9fWk
         blqBq4HSE3bPOHdqO42lGjjhIr4q9C/bLqkfbvLJ+UHf2h+cHjHIoMjSCLZRw35A4kZi
         241g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351180; x=1797955980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbe3/y6c8LFFHnZrQWXdQEuYXPrSq0FpIysmBoK4vy4=;
        b=LxpRNdT4lWcUVc39+gXl5hTgTbfeTMshFA8eC6JY4hc1T9PBHF+lUSkkcjFY6dN/u1
         D0MLj6n1CSi76YdtQbyrknq7Vj4FJVbDMp7W0vO594kj58m3EpxsqvQ0Q2h/stBxySND
         Fm9mMqMsVfwz5GgRXn0MhH9S/HrM/WH0X4i+YQ8N/Kli687sRgYaMvv3gGi/a3O8KVVF
         tP66pyavUHiII6Pl6js5nTWUvnjoLATFH9+h3t5+nMxu7qHl6mrFW7tVY3eo3SFWt/pc
         MrmmeJtH4HXudY+lPJ0ye06yp1ydW7k5xbDCEEXcyUhb33URa6UKEMz5c3stT/xraMV5
         FVUg==
X-Forwarded-Encrypted: i=1; AL+hErEYO9brlHCZY0TfPkG1mvKw1JS2vLL8AO1+RAz22jpD8QUPuNOyPKPZSD+/6hRRSofjo8xo7uj+F5lP3Ew=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2GNwEigATAkIpf7HI7MM5+BHFU//U723PDj6qR6u3ZZcAlqrX
	RCo1/j6BZ2RbJFO8a/DRPb2gfDZazIruswyrRxQferb0+jcYZUdzbtu+RWsfUrk8OFw=
X-Gm-Gg: AZFdTZeA2SLrcS4zcwkBaW74N4qvDncSMDhjHW4LCTkDZT4EdupCnP3XAbNNmjoUHF1
	/9RO/zPkMnKVxAMn4S0Y4/ZiZ3lvhm0e4EJDZlJiamzn+opoKso7g/2RyBLi1X8PJZsIpw/cpW9
	CPRjjKJR+wxtgTKtx0fKzecrTgUIQyeNX9SV8cjVBGJkARBWVBayx+0IApNus+iKfrSONgfd326
	7boNUuItgdSTcfaZdCdssOPp+TeUzhN1A7mbIiLSjwwSjEngZaMPth4n9dQSbrAvxd6oEPeXUaW
	aXFSS5sQ3lTMjSvhzH8rDRUAYXF2G2WXh7ljOp19AFNrgY/3Vy0mlaW1hfSbKr7hYGJUJGILdhR
	CGS6/Iky6o0Osf2iVk/cdrbnjNrZpbBe6R1zzQNeGhwMgDjQR5B745w08v1fyCaWGlSKq/19RfZ
	eLDjptukVYxYORuIiA5+q56iA7jUdgRAWbbeA5nIoWf3bJVJaCUTj0pVlmYF7JQAKGjz6vBfH68
	sSEnbGLj69kMePV94y2EGyXM4Wh1OvRXeGIQXotDeM4J9Z1UCjakxNvzJvxEbDjJGwdydVA9tWI
	W3B9JAgYWByvmRhWCUreimYsgXkeRMI1P2c=
X-Received: by 2002:a05:600c:83c3:b0:4bd:811d:582a with SMTP id 5b1f17b1804b1-4bd811d5c36mr134279655e9.25.1797351179593;
        Tue, 15 Dec 2026 08:12:59 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e9f09adc8esm1720830f8f.21.2026.12.15.08.12.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:12:59 -0800 (PST)
Message-ID: <d1dcd1d6-bb27-411b-b451-724f545d5cde@linaro.org>
Date: Tue, 15 Dec 2026 16:12:58 +0000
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
To: Leo Yan <leo.yan@arm.com>, Puranjay Mohan <puranjay@kernel.org>
Cc: Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
 Rob Herring <robh@kernel.org>, Anshuman Khandual
 <anshuman.khandual@arm.com>, Kunal Pathak <kupathak@meta.com>,
 Andrii Nakryiko <andrii@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214143216.238361-1-puranjay@kernel.org>
 <20261215160228.GI7232@e132581.arm.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261215160228.GI7232@e132581.arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 15/12/2026 16:02, Leo Yan wrote:
> On Mon, Dec 14, 2026 at 06:32:14AM -0800, Puranjay Mohan wrote:
>> BRBCR_ELx.FZP is set for every branch stack event, so the branch records
>> stop at the counter overflow, while the sampled IP and callchain are
>> taken when the interrupt is taken. Branches in between make the newest
>> branch record disagree with the callchain leaf.
> 
>> The freeze keeps the overflow handler's branches out of the records,
>> which only matters when EL1/EL2 branches are recorded. With only EL0
>> recording enabled, neither the handler's branches nor the exception into
>> it and the return from it are recorded, since exception and exception
>> return records are only enabled together with kernel branches.
>>
>> Set FZP only when the merged BRBCR value, which is shared by all events
>> on the CPU, enables EL1/EL2 recording.
> 
> I agree this improves user-only profiling. The kernel is a prohibited
> region for BRBE, and the PMUv3 driver already leaves PMCR_EL0.FZO clear,
> so counting can continue after overflow. Leaving FZP clear as well lets
> BRBE record branches up to IRQ entry from EL0, consistent with the
> sampled IP and the FP callchain.
> 

Aren't there use cases where you do want it to stop exactly when the 
overflow happens though? I thought the whole point of FZP was that there 
was less skid, unlike taking the IP from the interrupt handler.

I'm not sure if we can remove this unconditionally. It also makes the 
results inconsistent because sometimes its set if someone else is 
running a kernel event, and sometimes not, but with no transparency 
about which version you are getting.

Should we not have some kind of opt in option, which then causes other 
incompatible events to be rejected?

>> With FZP clear, BRBE is no longer
>> already paused when the interrupt handler calls brbe_disable(), but the
>> ISB in the PMCR write that follows it still orders the pause before the
>> records are read, so only the comment needs updating.
>>
>> On a Neoverse V3AE system, with system-wide perf record -e br_retired:u
>> -j any,u --call-graph fp, llvm-profgen rejects 76% of the samples as
>> bogus traces with the freeze, and none without it.
> 
> A side topic, could llvm-profgen also check the callers if the leaf
> doesn't match? This might help with kernel profiling, where FZP
> stays set.
> 
>> Suggested-by: Kunal Pathak <kupathak@meta.com>
>> Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
> 
> Seems it is good to add a Fixed tag, as Sashiko suggested.
> 
>> @@ -511,6 +511,10 @@ void brbe_enable(const struct arm_pmu *arm_pmu)
>>   		}
>>   	}
>>   
>> +	/* Freeze only if the overflow handler's branches can be recorded */
>> +	if (brbcr & BRBCR_ELx_ExBRE)
>> +		brbcr |= BRBCR_ELx_FZP;
> 
> Could we spell out why leave FZP clear for EL0-only recording?
> 
>          /*
>           * Set FZP when recording kernel branches to keep the overflow
>           * handler's branches out of the buffer.
>           *
>           * For userspace only recording, leave FZP clear. The kernel is
>           * a prohibited region for BRBE, so recording stops on IRQ entry
>           * from EL0. This keeps the branch history consistent with the
>           * sampled IP.

I think this doesn't get to the end conclusion:

"... consistent with the sampled IP, which is taken later when the 
interrupt is handled, not when the overflow happened".

>           */
> 
> Thanks,
> Leo

