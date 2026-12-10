Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896835;
	b=tye6CUiiwDC+OxTVG3aSn2H1nNItHwPbTzVttrsJPem4t0V5aNuCI+tkJsQZlK6G8HJr
	 axTMzOwiqp2XX+E8/+R/FO5a8kVBykWIFnfAl6BmzqzRP2NBKHZgQrorAYGjQQK0VdJYg
	 Gki/DRIiuxQbl7CAlbN7uH76j6eaTIjc8onz0KxzTDIA9ab1IlZ2qzS2xhclr8hMJk2/O
	 SjoWhohPWBL+6YpK4lIcEP30Qtmtdi79JrxkESmOe6RpniFD7cFCRS7F10diWYVa9+BZT
	 hx6lZtkfI3z9I/681H+sNA5E7/eD395vsaD3FbJyaNt19LYwKNtdg3vPz5T9sd954nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=;
	b=0nK5rz4cB1oJW3Nvtv59+vk6opWCXNJ46R2dnRwFOQ2ubOAt1FPFNlHjPdvgKwR8pHVi
	 /RQ3fzoa4uSxVJPKzXQSXY3esD2eUYe8Nu43mHR3nldqK1qeYksaNxFmYcr3H9NTaZ1qf
	 c7yno/+6yR03nxyLIGu0UlYxWXxwI2FmnfBKEt42+RRbRSmG5tKWdlLfCeovc311vmeUs
	 res58PvydzRhFLmV+monGpi5G3Zj7/4QYGOlRWh8P/VGyEhp+6000p14pVD5Dm+gQ9z71
	 60McFXHVjgyHiQmGG/daAiR5FZGhaJm4r56SQqVDNNflQK3G7wRI/Y+8jdsJ7qehzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CQ6lg+nO;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82A1606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CQ6lg+nO
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so298992866b.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796896833; x=1797501633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=;
        b=CQ6lg+nO9t1eW6eIVqQSK2aipJxi36e0HK3r0+d1UtfQFk1TEVjeDlWjdsT/BSGs2H
         kLWXjg5LRuka60G4J/0zVtCDa/Q641POLx8tYpuF86qudiXSNxHn/3DLlVz8q1KvmDxk
         PJ5vb3NmmmiXVOYFT1JysonoxDsuq5fisR3Ysg5eg4MvpvGpdx7gxFvMluQuQ9ncejnO
         cZZUGzEjUjYmG2oMwSB+RSwTzV1ZdsminE07iCRAJb12+fBoqBNRy7wF07C7TkYCFlbf
         XxilaOhQ3VEkQTzAoI6xAyPqSjDmPT9ppNmxZTrmklbgll94tMv6x7C/lmWEhEsbKlsH
         zyog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896833; x=1797501633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDFWLWSAhPzlL4kheCXCpxG1iEltQx3cwsC+RCRXK8A=;
        b=VTj/CVQ6EMNrL0okwoEL1jW+wqRG71AktkCMHn632GSCL2La82+yTSy9ZxrE68esWu
         iCkd9UZ5AZcyKslxnge49/ii5VOA4jHW+YqCfnnkr5NNoBTKzHP6wvwwGb4SIfnfT+lM
         Tb1MjiAaT8kvRIFHfjCNp1WKpvsjo7kMcjZPPU3hGzZSh+jaaaS9WQJ9dutmzfreXiz5
         ifNgs1zMrsOfm85U8wFEddRAOaLMcFzy9COrwKWniU+2lcQLTN4jl+Bno60alqjHby8H
         3DqUJq9XbQ6e0bQWJTAyXNP689Moa/QAfqXRHeMa6H3NZNgysnljdl7laB6qfspwQ5qB
         giIg==
X-Forwarded-Encrypted: i=1; AL+hErEkB4RFQ+R8L1NguGrU42Kz43WD9bLqP1z8Z6wtU0QZwejhuJ5/2xntNoLULAHNVlBY4HTmt9KpD2uFuUo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCx1OMSsmikpcEIykie8IHfKXFljn4tu74d3O4wdCPB7EUMkPi
	8QQK2BPub9Tl9gDW0XS79IO12hZjtXxrdRc2DceexspmZAuy+KKHXsAI7p9L+veYinU=
X-Gm-Gg: AZFdTZcZhXA2nJZK/iuiF+4XxrSDVNIWzEb4gco7TeHyv2vxHszeETGnGm88wCm1MCw
	108SOmObNODezHGzPadjTRh4hB+HLz7NUTWG6tu05BB1wCEpsFd8nNY9vDXXqJYoU31URyCogdH
	H4iXmYyLu743Fa78QQNYAQhkUYVjlOrGLKTyaauVS4kqVZ0FJ1t1BKye0a0xhoTlUnnhngwZg3h
	9+Rn5c7Ie6NMfKkAwoEhRsZXEn5wGVJlGHjrcTjlrPsbWhUIx96laW8kdQ/64QkdUr5ymcPPQQV
	GgQns14xQ3QOKL6MdH3qmRbqWYXgmSxWGbxu+wlIYvaQF6k9bJxE9j8ax6QpKOuSBmn7jL3+JXJ
	11/7vm/7pbDz3akkwd4Cs19+O0fKjyKYJwejmnPl++LOAIwcjXmEq9DMHY1zp5RRCo19bNLMZAv
	ZT9mLm6U6qjBKS0BgytMAnB8KPm4rHXawsAZGhmsa6KhySYn+wDVx8Q/Vb7YO4aEH+yV/N/seq/
	yeqBH9/awUrO5Q1t8A0/nbDdhyQDKen5fICN3bHrbRmSKTxOuHaoP4tKjjlh6L+PTSNvUY9JEJJ
	KBZMo0Hrb0A+pHyOia1bfQfT3jz1b0n/SWNVR1uGfuWOWHG4b9mZL2Y=
X-Received: by 2002:a17:907:3da3:b0:c55:901b:3c00 with SMTP id a640c23a62f3a-c55965e158cmr426586366b.36.1796896833036;
        Thu, 10 Dec 2026 02:00:33 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798321bsm173614866b.2.2026.12.10.02.00.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 02:00:32 -0800 (PST)
Message-ID: <82f4ebb0-5d75-499d-b251-219a6f04e980@linaro.org>
Date: Thu, 10 Dec 2026 10:00:30 +0000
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
Subject: Re: [PATCH] perf vendor events arm64: Fix Tegra410 load average
 latency
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>, tshah@linux.ibm.com,
 Besar Wicaksono <bwicaksono@nvidia.com>
Cc: acme@kernel.org, namhyung@kernel.org, will@kernel.org,
 john.garry@linux.dev, mike.leach@arm.com, leo.yan@linux.dev,
 peterz@infradead.org, mingo@redhat.com, mark.rutland@arm.com,
 alexander.shishkin@linux.intel.com, jolsa@kernel.org, irogers@google.com,
 adrian.hunter@intel.com, sauravsc@amazon.com,
 linux-arm-kernel@lists.infradead.org, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <86ae7229-cf9f-4aa3-baca-4bf7b1f48be4@linux.ibm.com>
 <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261210093911.1253232-1-jiangtianfeng@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 10/12/2026 09:39, Jiangtian Feng wrote:
> On Thu, 10 Dec 2026 13:31:01 +0530, Tanushree Shah wrote:
>> The change looks correct to me. MEM_ACCESS_RD_PERCYC counts only
>> outstanding loads, while MEM_ACCESS also includes stores, so
>> MEM_ACCESS_RD is the matching denominator.
>>
>> It would be nice if you could share the load_average_latency results
>> before and after the fix, if you have them. They would be a helpful
>> addition to the commit message.
> 
> Thanks for the review. I ran a before/after comparison on real Vera A1Z
> hardware (NVIDIA MGX VERA CX, dual-socket, 352 logical CPUs), using a small
> load generator that produces pure-load and pure-store memory traffic.
> 
> Measurement conditions:
>    Kernel: 6.6.102-cbp.git.7dad66dcf.an23.aarch64
>    perf:   6.6.102-cbp.git.7dad66dcf (with the Tegra410 vendor events)
>    Events: mem_access_rd, mem_access_wr, mem_access_rd_percyc
>    Load:   64 MiB buffer, load-only or store-only loops
>    Runs:   10s and 60s; both durations agree, so this is not sampling noise
> 
> Average load latency in CPU cycles, computed with both formulas:
> 
>    Workload    old (RD_PERCYC/(RD+WR))   fixed (RD_PERCYC/RD)
>    pure load   2.7204 / 2.6743           2.7412 / 2.6923   (10s / 60s)
>    pure store  2.5791 / 2.5482           2.7600 / 2.7246
> 
> The old formula under-reports load latency by about 6.5% on store-dominated
> traffic, while the two are essentially identical on read-only traffic. This
> matches the intent of the change, so the fix is doing what it claims on Vera.
> 
> If it helps, feel free to include this comparison in the commit message.
> 
> Tested-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>

Reviewed-by: James Clark <james.clark@linaro.org>

