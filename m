Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420372;
	b=Qk+ie7TOcXt0XHjwtc/EJCbMxv+OyOi6zKEQNJrUlnwia8z/gcndeZS/QUuQirsCxdEJ
	 KwAYjSFQ/DQ/GYgjDnrLgc0EJhOaVWFwKnAoku5NY9LL5e6JY3OoACblwHuPjSCoBKxLU
	 vzQvJVhyunUDg+ZSE1DkY2csErYFGExAFq8Ms32zIic8ZcoF04/M+MXEmNj9S8be7YpW/
	 pzT6d5LSZwUPv3wxit4NweAW01DIQ1r5EyW5WFMXoZ3JTzmym+mMOxbyShykSB5W2984g
	 oiYtGuM/85h/TxeYwJDecbhqvNk1ZHocXqzaHpueLPFx3GI+E0HOwPHPv0Y/jGiPSvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=RguhhcqAJG951oZ0tO8dVhNkETpFsgvTXE9on6Cpzhc=;
	b=C3arLzQAzBXkv3Le9X8Id0CpUrZ5blx6y6J7FzZB6PsAZVLJXc4XH3q8TA/RpFqfqI2M
	 s3pogLuta3KrwRl6BpghJfW5p0IyUhUf9WProfXPlcokmR+ueo96V/a3cuBXG3dGd6hFe
	 m1K0p2ZgfA8uT5kCgQuXYxYrG7PyjgAlGB1ciwaBSdixqdmlHe+5WMjsnOYjRfiLQBiQL
	 hPk260pPwhjtbvGcYsUE0wUdNXdxNc12DPQhWHGiFBOtsmLXbbLge8fGzdw6RP3gEwG4U
	 CTPTSdTE2O+8jFhF6+bLplFJfSL4AfVQ+VfD4lmCfEjZZ8pqbVyHc/aHKACfd+zC4Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OTF3YbSr;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50ABE606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:26:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50ABE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OTF3YbSr
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so11118965e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797420371; x=1798025171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RguhhcqAJG951oZ0tO8dVhNkETpFsgvTXE9on6Cpzhc=;
        b=OTF3YbSrRyklI0gQKoWk9yvEq5ItPuVM0JTBpGQxchUqIQYKnhYZz/qNxGfRCQibN3
         Cei4CyrWMDukbnrFrFBwexRF82F+dujUyF5CigjYDvCuIYG+PL+A1NmiVYdIsIYkpIvU
         ePeTcCPaKqxB0TVoUHeyDez7HZytsX3bSkN/iNY/Niy44ai2igtAy6UMKbFcPZAocuvS
         Mljzz+jI4AP7k3meyglFgrz+Kr4S9mv93phpxTG8AXUxlUi+ev0igNlHRpHCpC2tKaB2
         Ib0yuNbjjtYWZFURbPAkJJwT+2R9GdQSZXBi53S+2CE+1ZGmWEWk6LaEhDaaAMbSPGsJ
         zTLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420371; x=1798025171;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RguhhcqAJG951oZ0tO8dVhNkETpFsgvTXE9on6Cpzhc=;
        b=IqYIO9rJ4tXfFqeFzosylGdVVXyeFIsbFA/RdL3no+jFAKfkm4WJLgCpMKbm2Ctr8u
         4u4ptHxbbeWpiYeKjls9jxtKV0l5XWSMHPEqx29n8SdboIQftTwTVZANYzA4pOFvS0GS
         yyYk030Pac66MNqGBmLCpBpsNfvI2m972tyIahQFrBwK6c4T+fsJLpz+5AHt+brJJlYk
         CyCweYEZwfx36qdyuJslDqEVdKxXPCznp/N/VZG0wRTw4er8G4p9ecJVPN9KZK6gDjId
         uiCmSfPSNVuo/ZvI8T5tgedojc913UFXTa+Xu5s92wyuiPt2IK+tx6bjsZDdYces295d
         rbcQ==
X-Forwarded-Encrypted: i=1; AL+hErHMINbAB9C9sT3YGYXKVSU7YT13jkK5GnLomy0wJ4ymQ4NsabLj/3TRoSB4wVjR/yMyRo4M20Ctmbcj8uw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIgnaJxc79Xk73LkNz0FYlfAUZr7parYuJ76gkzgzTh+5dko9f
	zAPbM8K7IEAomTfSWGbr7PhJhIUEVlT9gg77nEAQ8Y9XSa2XuekAiP+JUeOuyP0xdLw=
X-Gm-Gg: AZFdTZdK2/LDb3tkTfVimzJLSnhp5yhlW7XNRXZ6ND8n6DKhDUVvUrYM+zlqnrkgCDs
	HyhHxeW6P2q6RrjUXHO1/IvhvO1Or3DzRWqoSrHcG98mB7laSheYjCK7Ph694DXf7sGb71hyoUF
	Q2eO6G8522w9GMXMtJeaFEwsB0Ww7FGut8EgUCAVbe6UyExBD4NoZiRPh8CTpnmE2feaijnVbQU
	QulM+vkK95AzREYvmpgirDDFdw4g2hiZo672amBPRBF5OAtlmcCoxdF1iQ1E7gmu72pStGizhSM
	LYkvmIcgAepPonykc42L0CVk4lWJ4WhclOFqhbdGC1/ptK0dnB1w0Ndtxhgy35kaMxOA3E3XW83
	CCB8PtfCUJ1U8tqygRjY51bDecuhNgSaBX9mTo3JgNP46ATQo2OJQXFpWES222ibjKPykHZLua5
	2oEnqNZ/jDAKEqjMbW4W9dKRaMmRayvgvvJG9FUzfRq6P4rllRbQ1a9cbPcs23Y/N93HlgSBI/p
	3YY95OV86mnYMTV1FmTqMhc4uu6sedFL8nL5RK/q/hm82sa8GHUIimYAsPqdSOlVhOUM3w2yqh9
	qnKRRv+1s9RUGIGxT5u0fFpOSBBl67WzM2lnwnC83H6VUsGIFhVJgYI=
X-Received: by 2002:a05:600c:8b11:b0:4bc:d9d:530b with SMTP id 5b1f17b1804b1-4bd936b2593mr39756865e9.23.1797420368667;
        Wed, 16 Dec 2026 03:26:08 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm4995740f8f.33.2026.12.16.03.26.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:08 -0800 (PST)
Message-ID: <1abe0e70-e690-4d63-862c-dfeccaa4d009@linaro.org>
Date: Wed, 16 Dec 2026 11:26:07 +0000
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
Subject: Re: [PATCH v3 28/36] perf cs-etm: Require OpenCSD 1.9.0
From: James Clark <james.clark@linaro.org>
To: Namhyung Kim <namhyung@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
 Leo Yan <leo.yan@arm.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
 Ian Rogers <irogers@google.com>, Adrian Hunter <adrian.hunter@intel.com>,
 Amir Ayupov <aaupov@fb.com>, Suyash Mahar <smahar@meta.com>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 coresight@lists.linaro.org
References: <20261214-james-coresight-jit-v3-0-ded477841da5@linaro.org>
 <20261214-james-coresight-jit-v3-28-ded477841da5@linaro.org>
 <ayHHX0tHyEpvAlb7@google.com>
 <77da8cfa-a121-4486-8675-78aa95be013c@linaro.org>
 <10ed8317-98b2-49d9-990c-df7d0a67769f@linaro.org>
Content-Language: en-US
In-Reply-To: <10ed8317-98b2-49d9-990c-df7d0a67769f@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 16/12/2026 10:33, James Clark wrote:
> 
> 
> On 16/12/2026 10:18, James Clark wrote:
>>
>>
>> On 15/12/2026 23:03, Namhyung Kim wrote:
>>> On Mon, Dec 14, 2026 at 03:01:33PM +0000, James Clark wrote:
>>>> The new version has the ETM4_OPFLG_PKTDEC_CONTEXT_TS option which
>>>> re-orders timestamps to come before context packets. This is needed in
>>>> Perf because the context must be processed after the Perf events for
>>>> that process.
>>>>
>>>> There is also the new API to clear the program image cache which we 
>>>> will
>>>> use in a later commit.
>>>
>>> It seems opencsd 1.9.0 was released this month.  Isn't it a too tight
>>> requirement?  Many users may lose the support with this change.  Are you
>>> really ok with that?
>>>
>>> Thanks,
>>> Namhyung
>>>
>>
>> I think no distro is compiling with OpenCSD, people are only making 
>> their own builds of Perf, so they should be able to pull and build the 
>> new version pretty easily. If it was in distros, I agree we'd have to 
>> wait for the OpenCSD package to be updated there first. Unless there 
>> is one distro or Perf release that I'm not aware of doing it?
>>
>> We did discuss a fallback for old versions, but after the refactor it 
>> would basically be broken. The only way to fix it would be to have 
>> both refactored and old versions of the decoder in Perf at the same time.
>>
>> It might be an annoyance but this is a one off big change, and it's 
>> worth the temporary pain IMO.
>>
> 
> Sorry Debian does link with it. We might have to add a fallback.
> 

So the fallback is not as bad as I thought. With the old version of 
OpenCSD, it only mis-decodes the first few ranges before a timestamp, 
and after that it corrects. That's the same as the old behavior that 
we're fixing so it's no worse. I'll remove the version bump, put some 
#ifdefs around the new features and add a warning that a newer OpenCSD 
will give better results.

Thanks for bringing this up.

>>>>
>>>> Signed-off-by: James Clark <james.clark@linaro.org>
>>>> ---
>>>>   tools/build/feature/test-libopencsd.c | 4 ++--
>>>>   tools/perf/Makefile.config            | 2 +-
>>>>   2 files changed, 3 insertions(+), 3 deletions(-)
>>>>
>>>> diff --git a/tools/build/feature/test-libopencsd.c b/tools/build/ 
>>>> feature/test-libopencsd.c
>>>> index 4cfcef9da3e4..cf4f086960f3 100644
>>>> --- a/tools/build/feature/test-libopencsd.c
>>>> +++ b/tools/build/feature/test-libopencsd.c
>>>> @@ -4,9 +4,9 @@
>>>>   /*
>>>>    * Check OpenCSD library version is sufficient to provide required 
>>>> features
>>>>    */
>>>> -#define OCSD_MIN_VER ((1 << 16) | (2 << 8) | (1))
>>>> +#define OCSD_MIN_VER ((1 << 16) | (9 << 8) | (0))
>>>>   #if !defined(OCSD_VER_NUM) || (OCSD_VER_NUM < OCSD_MIN_VER)
>>>> -#error "OpenCSD >= 1.2.1 is required"
>>>> +#error "OpenCSD >= 1.9.0 is required"
>>>>   #endif
>>>>   int main(void)
>>>> diff --git a/tools/perf/Makefile.config b/tools/perf/Makefile.config
>>>> index 576afb8ebfb6..45f6d54197b5 100644
>>>> --- a/tools/perf/Makefile.config
>>>> +++ b/tools/perf/Makefile.config
>>>> @@ -534,7 +534,7 @@ ifdef CORESIGHT
>>>>         endif
>>>>       endif
>>>>     else
>>>> -    $(error Error: No libopencsd library found or the version is 
>>>> not up-to-date. Please install recent libopencsd to build with 
>>>> CORESIGHT=1)
>>>> +    $(error Error: No libopencsd library found or the version is 
>>>> not up-to-date. Please install libopencsd >= 1.9.0 to build with 
>>>> CORESIGHT=1)
>>>>     endif
>>>>   endif
>>>>
>>>> -- 
>>>> 2.43.0
>>>>
>>
> 

