Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001071;
	b=5kGjuxw9Ab/WHPmUy1Pwj2HEq+Jpa050VnlyFY/prplgvmy8N5pvaozT7jox8BR4AAue
	 t86TdfU0yWLWe+T3wkXNjFbWbOtKb9NJwQcTLMApTSu2L9bc0bXQZMVVOmItSi34VpCcc
	 wxnD1bJjWw5zXWghUUWKRyq3zoWQG5i0xvqbsyoy7MSbpUbg2XN2GnOU7kcKDnAb538ht
	 hSSMpUCkRMjssQoHCFaF4MRMdw8Qx7WwbboHJdqVyzRTtBZoTxkifrtkimpFcmLWE5zJQ
	 wEKdC076zCB1eogoybBwGKwE8mEPvMuQmXxAYFs/gQ5+Y7aDEQhHM82noxqrmxsDNyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
	b=OaK+nU5Tt7tZPfzAAZErlgW7hhrvR9FJCkb7sPYIVTf0zQZVIohSGKwYEzIaZ5Mb1EDy
	 4k6hmC6tzDCgSZRMqFzVFpII+H+ZPxihO2wdXH6xSuifquyCisYFeCYomEa4KPs7Xg4d0
	 1tTVGUkaMBMClD6Cj5l4KriaRmKSTGI8hgNKURNyi8Esa5+JEn0XyIkzQ/5yo05tNe20E
	 wj0aHgogyczrMWFK90pBRa64/LYV/qVZJ3/OFydytSLt/vA/GwiP70cL9/bbUJoH60SgW
	 yvpdwZlJhUa2AZh9ueO29JftBWXHNnxe1rr9ptU98ClroOhQqYTqpfi5VeQ3At1wm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oRXbJXIZ;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5679606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:57:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5679606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=oRXbJXIZ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so553031f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:57:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797001069; x=1797605869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
        b=oRXbJXIZdmCRQ5Z3dTEixSYTBDJtFixtrnexzQ+/edmgRa6gjczQ3K155LvIIuCM+J
         69u/vNj0+I2CcDNNoAKL/+tRGCRj7buLFNAUYSjZmdUbnKzmA+y+54xQmpst8UrywTLx
         MxJwqNcq9HowdItxONKQzS2BErZvEfdE8bSpEXIkvnn1qv4Ns14EeuZtyc3fuCu0rjG3
         tM6EDXvtlsPjSANu99mZZgYP8ArcPcJPRozGIrblFE8XEdl5NiJVUi8dEcJqRZVeZkpA
         T0wf9l59mLY8xuSO5iPsqW2FI7wcYAMaGrmxYDh0Lbw85SezxC7GdKow4w1q8c11U1Ew
         QvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001069; x=1797605869;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bQHr3Bm45zgvk+erg6vhgeUYCh8vMjdW/ytMkyEGQi0=;
        b=sZu/Gk1JHe7QvjnqLsA9Isi3/WWXYSL0dqXg46TvC6fb9csL4wKGEgNJnKYjk+uoIm
         rWylZBqTHlT1OCFf2cB/LUQ+IonDbcs2EmPo1FFGYxKfjhnb4UcAMH4hATZVFBAmQWe0
         kYOZhD7g7ikRle/6eyqqscDFdPgUelxaWqn2rmE/+Rl5bjmDhvbbqnpS0/IriEE5nwEw
         5XIAhZ1z71Atv/7lojadL7OAd1oPw8+l+TvAIDDSgZevnEmYUJg9CTDDHdKtq5nx0W6P
         JXcIcAejpMMg9hK2mw96AcUv1qTNJyAlUMjkWQNhXq4ZXL15J94S7kcOjDXYVVrmWuRV
         OBAA==
X-Forwarded-Encrypted: i=1; AL+hErHVY5ScYkp+ALRYIlrWk1UBOAoEjncbrMeSEbozVdBLpZr98wKpqNKCP7rmwKbpvjfqj71gU+tJh0gG8j8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjnpjmFKrgGfJ7FW1sf1RrvNPAss1+wZfwAwHs/ze0nhAeop3T
	TTQ29we4SkP58ZjE/0tcz0W9qt886QZXu4xjSLhaarxa1DRFTJClrEIKxE5fm8hbc3Q=
X-Gm-Gg: AZFdTZdn/TVGbcWrajX+CeWinCorTgh9D+WBphaM9w+Yv90DDz9iMEe3DXj5/nfEN0M
	pzzNxdy+0rFm3vxV6xs2wvIl6V9q8Oc8Rnb8JEYmz0p6oCVvvrE5EHdrubKBEOB8ZBcWeiLOCJc
	SbWapT6KHcCCnopt/+3YXSaW3iNJ8Egy5oEtU9r5Z7jOC57IRr2uhB+gPGTfm/G59bxcj7Nyrqo
	m88JoRQVxl2KmvklRnpo293mpR52ChAhv3H+SESVPa3CUbZOuAFr/0jY+uYMWakaBpkQfTBlSEv
	G1GqM3D4zoUPnTZIhcpWGa7gjRHepyFkeFd6mfLWxR5rYN7preAJGiBXljunk2gr3ZE8sGw6COU
	IAj6APsvr+9c/3A/lLlwvTShMWQfdHbqyFCGsQzeic1V+JV/n1BIz0Gfkwb3jX+rPPuIYe4oEzB
	+3/SOMMEfAczO8Z/bYdESAwN7hfBs+BAXNGQViq+FuGHrkrEidtBpIesQZP0sS0YwBDyp3jeWri
	n4nX+q0jGeJrfeNnKv2hKDxGhEGTz3V5vhyqJ1G3nflb0uMC1tv/FCtfy6CXH/VjzcBJbIgyiOu
	IOI5S6IHcI0qTvDVlnpPoeeR0EDQsVJf1w==
X-Received: by 2002:a05:6000:2b85:b0:492:b221:ac38 with SMTP id ffacd0b85a97d-4e33d26617dmr3752597f8f.26.1797001069279;
        Fri, 11 Dec 2026 06:57:49 -0800 (PST)
Received: from [192.168.1.3] ([37.18.141.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342fc23f8sm6489091f8f.51.2026.12.11.06.57.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:57:48 -0800 (PST)
Message-ID: <44d6eb01-0fee-4f42-a4d3-7d7005bd8a72@linaro.org>
Date: Fri, 11 Dec 2026 14:57:47 +0000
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
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
To: Hans Lin <tsehanlin@google.com>
Cc: Mark Rutland <mark.rutland@arm.com>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Jiri Olsa <jolsa@kernel.org>, Ian Rogers <irogers@google.com>,
 Adrian Hunter <adrian.hunter@intel.com>, linux-perf-users@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>,
 Namhyung Kim <namhyung@kernel.org>
References: <20261211035632.2181390-1-tsehanlin@google.com>
 <20261211035632.2181390-2-tsehanlin@google.com>
Content-Language: en-US
From: James Clark <james.clark@linaro.org>
In-Reply-To: <20261211035632.2181390-2-tsehanlin@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 11/12/2026 03:56, Hans Lin wrote:
> In perf_mmap_rb(), event->attr.wakeup_watermark (__u32) is passed
> unvalidated to rb_alloc(), which currently accepts a signed long
> watermark and forwards it to ring_buffer_init().
> 
> On 32-bit kernels, any wakeup_watermark >= 0x80000000 converts to a
> negative long. ring_buffer_init() then computes min(max_size, watermark)
> as a signed comparison, storing a negative value in rb->watermark
> instead of clamping it to max_size.
> 
> Change the watermark parameter of rb_alloc() and ring_buffer_init() (and
> max_size in ring_buffer_init()) to unsigned long, and clamp rb->watermark
> to LONG_MAX as well. This keeps the clamping unsigned and ensures
> rb->watermark is always non-negative (<= min(max_size, LONG_MAX)) on
> both 32-bit and 64-bit kernels.
> 
> Analysis and this changelog were prepared with assistance from an AI
> coding assistant (Google Gemini).
> 
> Fixes: d57e34fdd60b ("perf: Simplify the ring-buffer logic: make perf_buffer_alloc() do everything needed")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hans Lin <tsehanlin@google.com>
> ---
>   kernel/events/internal.h    |  2 +-
>   kernel/events/ring_buffer.c | 13 ++++++++-----
>   2 files changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/events/internal.h b/kernel/events/internal.h
> index c03c4f2eea57..e9bddd0fea11 100644
> --- a/kernel/events/internal.h
> +++ b/kernel/events/internal.h
> @@ -80,7 +80,7 @@ static inline void rb_toggle_paused(struct perf_buffer *rb, bool pause)
>   }
>   
>   extern struct perf_buffer *
> -rb_alloc(int nr_pages, long watermark, int cpu, int flags);
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
>   extern void perf_event_wakeup(struct perf_event *event);
>   extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
>   			pgoff_t pgoff, int nr_pages, long watermark, int flags);
> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd276..39448cdf758c 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -311,12 +311,13 @@ void perf_output_end(struct perf_output_handle *handle)
>   }
>   
>   static void
> -ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
> +ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int flags)
>   {
> -	long max_size = perf_data_size(rb);
> +	unsigned long max_size = perf_data_size(rb);
>   
>   	if (watermark)
> -		rb->watermark = min(max_size, watermark);
> +		rb->watermark = min3(max_size, watermark,
> +				     (unsigned long)LONG_MAX);

Isn't there the same issue for aux_watermark? Probably makes sense to 
fix both at the same time. But for this patch:

Reviewed-by: James Clark <james.clark@linaro.org>

