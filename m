Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729744;
	b=0Q4HgGb839MiTUFc21RVQrnOu8/ezhqO+TUsI/EiJLu0TvmkY4l4RKJyvtE7Y4tebxrK
	 bDS3jYXBz9/0V3Zz8HO482deVVPnXLbW98budJ3GCBi2wnQeJcSlfjITlYapWheyjY+x3
	 TUXU078BMvsVweXoIFBOzrvdzyVvOUcS2uEKsxEH2x6lC6ChDhHMiAY4YUZiqmE4ZwwBM
	 ZEO4EOeBfSczNGwj/njBlEyhbYsSiW6uTxCaTUgMZHFv+keKSz3xLL+/UEfOzN3KG9rdH
	 UILzdRVi7BTysx8qSGlwfSRPSYezaZoNe+1F8PvDIFpX5xNqijG/8VBw55VV+jMII+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=yZffwxfZLWeDdLwvTB8TW87cnQLbM1XEeQ1p5oXgr8M=;
	b=iXal6xkDji4b3FycdTTsz0DpQccqaXcezzPkdAqp4f1pD8bPOvGlvFgUThFFtS6frBTE
	 BWIx4brs+CwmrvvsxxeXiZ3OaVIpYBRHaoapBn63yThE/s47kPXyUa2Y64L5rVFJ8F55d
	 XGP2PvRbC4ModRfbllcZXmNzi1LDw5jqhjzdUh8Yj8dpGokHq4fQQQyqN3SzyXFy6/oh4
	 0qLbahJejOLJQSUpFGI2pH9NNcA+FHxkdBO4kOe4suVpvLDhGNtbH8SYWjHaYyVPEEm0T
	 D5M7dFy340G3SzvKtgPbm0ZBIo4nRfAurYp3GRyurD5Awrj8T80IKSrM+eW9q/Tfh4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DjgeuBti;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FF3606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 15:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1FF3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DjgeuBti
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so5048439f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798729742; x=1799334542; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZffwxfZLWeDdLwvTB8TW87cnQLbM1XEeQ1p5oXgr8M=;
        b=DjgeuBtiLAxCCCi8Pa5cqATjqc0DRBc+2IMEHKM/NQEaGgSjlczLnkSfOIxJ/GF6pF
         usJBQFGviie86IbRDkmgWAQam199NKdhA59Vt5DtBXProkkcmOY3/n94BhSizzGpxDh6
         8YqKr+Ykpo0h3SdfZ6em1ChBlDjg+ig/j78Nvzr1Mxppqli+rofqbh524tg6ZRWvo1b3
         GNezFgzWTGQY03Jl4VFCXeq9qN0mcYkqFH2CWV7N6aurxn86l9Ro6D2B6Xn/prpQv2Rz
         O2+NtwAMa00N60JpXl0pZVSQ1YgCCcIM6UwN/npNV3wqchZt/x/pk8Gzoi5Dt/fdSw7J
         uZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729742; x=1799334542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZffwxfZLWeDdLwvTB8TW87cnQLbM1XEeQ1p5oXgr8M=;
        b=CLiSIDRgoX2QiQPnAY9gikeUxop3TeohWEA4CYZqcUgpQ5Hi9jmLEzrS36KERuL3+T
         Y5w4Cg6JUrZULXO7wt/E8pCczNAWGqpaEzCwVHW6HM1eScpP2KOfisjrM2UipdwlQ3FO
         F5UNd0U9dpv0aCHz3k6sKwdl84d1fTkvk/eYKxwSi+Xd4b2LOo0sbDFpxnCc4BYhBNl8
         OFuP+Uo8MBputn58fIW2fxOLnrtVIpFVjfJK0dw2QI0peupY7Tuc1kcN7RpF3qD6X4+U
         EygIsqbH1DohBIaaMM6bRfbkfqnTftccmLOkccwgVwO8GLZ3tVtVUWQVjPv1ShbNwVnE
         b79A==
X-Forwarded-Encrypted: i=1; AL+hErHnwdijGftNGxIvh2yrC9VtBK4boQgTWOvw75PVS4U/IxZ0E2ihaaDYnxoWumBsBOvGwodKIBuWkRxFy+o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx9RoN3iYPo2o5194vwuTgiJV3gx7/4de/ellGueN75J6RH+Me
	+V+0uzPlOTf7RoUUqkDES2d1xx6H8o7if2zRL7p641jBwGcFgxpebOrEpw+zBoA4Zu8=
X-Gm-Gg: AZFdTZcN2oy3t4Sqh/v5M2crE/q4FW6PiN7xYr3DbPuzFS/IhCuYKlF8umLyq+z0P0N
	lCBkeNqVqKyd03HB06IxSlnTJCwX4mDp2jHs1KRLxrNRn70eHXfLzuOWsRJtwCQunqZ7gjCCKwx
	fSmqK0HG+WQ/1rHtONv001P5RaiWutaSTp+4lTre8uhMUCUaHRdZ5iMopoJdhaRNDCsnzcA/ukT
	DHmyuc2A2FBrpz2yfB3x3bwQRd1Js0Agjr9ukW7IKu02Ov4S6VN2cm2+BTkwZgm52/RW0wyZ8yk
	9wsfci2lte63/T7vB7J2inyuzHOyb6q0H/jqTeSesy5VVacx1UUqNkZkEUD4pA0juIQ1Erekxdw
	0iOgddfdZqIpIJRmpEQXKDs7jATc8wzAPH6Dhosfsxr3ZtN9oFyLbqs2wod4mg1e6+WLNwpazPF
	j5iZ2TbN7IpuD97tVZk3hzJ7uVfqvaGOf9xdk+B2CFLiir8JUPSFKemMmG+ZmOONIwdygISgjfq
	NgtIOP+05fesBL+TUF6GwZW23n32sI9b/3pSTCLdJCOPDou6jHejqCjXUl1tpW0tbrxDsx5yNdb
	0Y53hRSTDyOi3r+9VSzaVeA/umoDOQUG4wZyf+wCgMYPlecx8+dP0do=
X-Received: by 2002:a05:6000:1869:b0:4f1:5a9b:3ffa with SMTP id ffacd0b85a97d-4f15a9b42f0mr38709684f8f.34.1798729742003;
        Thu, 31 Dec 2026 07:09:02 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm69613926f8f.24.2026.12.31.07.09.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 07:09:01 -0800 (PST)
Message-ID: <16015f28-dd7b-48d7-bdc3-f763268d5322@linaro.org>
Date: Thu, 31 Dec 2026 15:09:00 +0000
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
Subject: Re: [PATCH] perf/core: Fix NULL dereference in perf_pmu_free()
To: Dan Carpenter <dan@pereq.eu>
Cc: Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>
References: <azYho99WFobc5-CJ@stanley.mountain>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <azYho99WFobc5-CJ@stanley.mountain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 31/12/2026 09:34, Dan Carpenter wrote:
> The cpc pointer can be NULL when perf_pmu_register() fails part way
> through allocating the per-CPU contexts.  The hrtimer_cancel() is done
> before the NULL check.  Move it after the check.
> 
> Fixes: 35fbc5a85891 ("perf/core: Cancel hrtimer on perf_pmu_unregister()")
> Signed-off-by: Dan Carpenter <dan@pereq.eu>
> ---
>   kernel/events/core.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/events/core.c b/kernel/events/core.c
> index d9fad65f4c4..29e4fa9d71c 100644
> --- a/kernel/events/core.c
> +++ b/kernel/events/core.c
> @@ -13088,9 +13088,9 @@ static void perf_pmu_free(struct pmu *pmu)
>   			struct perf_cpu_pmu_context *cpc;
>   
>   			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
> -			hrtimer_cancel(&cpc->hrtimer);
>   			if (!cpc)
>   				continue;
> +			hrtimer_cancel(&cpc->hrtimer);
>   			if (cpc->epc.embedded) {
>   				/* refcount managed */
>   				put_pmu_ctx(&cpc->epc);

Reviewed-by: James Clark <james.clark@linaro.org>

