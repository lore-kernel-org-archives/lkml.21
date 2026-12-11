Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008628;
	b=yBV3Lgm7AQ3LsbjmGgQu8oUMiXDicinScHN4UNh07Jk0y0c92jmEGCWjPWROfEAUETrk
	 4QdJEWA1g/QkDnIYLpnlevm7ZPpK7XcL414b+hqQb+KwFrLx62FpYy5xMUzNM5jE2c9vx
	 SCwmNrhczKqYZ9Q75pKhmmFXkMvARr8qo6UTisvUpXnHj2hRDfv0+73iooqpeLyu4L7or
	 KYcdGQnRQcxO/dNshhoZhqjSIl2P57JfclkTEdybzgSphartJi5fRRXFnyyvSvz4dBn0L
	 2GR5lyhrMqp8tlrVuJi5KHWZx+K8m1eb4634LkwGo7lkDTqiEBYWj5zagpdEIjLt34A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008628;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c0NPdsy2qh4ozCvA4DYMACBmlwmxzqZEt4SoQfDLxvM=;
	b=VhPkLEQUA2pdN88QMcDTfinyYdb4NBd4hMYovN6DlSFSUqvaaLsQKfldBa9rTWwYOzYF
	 idf1Q8OWB2KRpBBtTOd5e5KXwNYoQOHO2Kc4Cnaqo1TbQ/nFV/iIh3QgkAeRlvmYjvYiB
	 370arvoY4sAhmPvG0mgCIKpFIFFFp5nhqdwGoOQRpf9+Jsd4hVilb8TtcclxV5mcgh5zd
	 jm9rtXCsjBIgWPtUu1A8IaMk4AKwroSV5Z9t+63U9/eGjsRkrEK20UgvYBLgXNLhwJRlj
	 ipV0X6fKDetFTCURC91X66SfILAWUgfqjbuz0m4jJzhZtVnlM846OTwdWoY6FUz/R8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGlctCSJ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2A6460A5BE8
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 17:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2A6460A5BE8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cGlctCSJ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so10271985e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797008626; x=1797613426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c0NPdsy2qh4ozCvA4DYMACBmlwmxzqZEt4SoQfDLxvM=;
        b=cGlctCSJe8R/Fbb9LJPr54N6ApHTGT9IDHiTPQjrD2lbcAZ+RuvfQVdxrdGbele/Um
         u/QpezutrTx9L3uloadt8RZWDoDFhVJX6mWQho0f88ow/k1MCAmZK5CcLkrkOMYsnZ7a
         lcTbyNQ+mrsV4BWf6pfJm/rr8iuZpVNGQPJrg1XW9m3BFNUlzDAjdKjE9QsRXbdYBEXB
         4HiRV7qa0PDTf1g1L7cVybbpLDVUfCae2onPAH+7fL8+F9BmAcuaNxhwuyw4ceNVX5S5
         LROexU6gqGe/SZ/Gzw7yyiJDA6HuWlGBvyvY1lndK/9sfV7a71HXjqIzaqs8vQ+7ltJt
         gAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008626; x=1797613426;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c0NPdsy2qh4ozCvA4DYMACBmlwmxzqZEt4SoQfDLxvM=;
        b=YwajfdRwYFK7YDr35xJbzQGCUy8LnOlOs4yS1khrtrAhtxBrMQ61TyIfQ7aagRqyP/
         WbVO91getjeiTm34Hx+NP+5isH8d4VDAQwrInGqUr8pPFIQ+N06fRB247FpbryFaEbFh
         ZOTRyZQRk+sgJjqfDFU/uepNKlUNyUPCgbXcqxvCAG3bftQkN4gAn+oT5qJ4aDiT1obn
         SaXWXRkFfo2Tnq0J48L23cw5yvsqGoLfpDcyX5OA3ELVtFL2rZNydw8p60b1sADiQ2Dt
         up0+OEtsrd4zZejrofR9ZfF+u1TChJ8l7hhD6KEL9aM86FqsWF1vsJFTK0Z2sV4Hwvl2
         /EiA==
X-Forwarded-Encrypted: i=1; AL+hErG7Gd9pMiR7qScpThlIRjvwQQL24UedIZN7eqt5tyn7ZB8MxcHc5kbFMRMhU6QvGmW3VZ4NrX0Xls8MylA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+O313SaV5hxlEprK2E4w5Fv+Y9KzNthBCqYrikjroDT6ZFvLcG
	z7P5E7iFaU+fBS0QASbwT6fmz9LzFKm7AxIUkExLfq1zE3F3L3ysKNCU
X-Gm-Gg: AZFdTZffargs/d1lUbZKCpzewNffS7qGTPz0stGpdAVieFEOu0/FQfXHC/wpDLD/3jG
	/6zI3CQP74IJJn1skY1zXCkJ68YPWLp0MzS9j9s+t5V7NzJ/VhSALn31slrrY85Z93rrc2UhoaO
	TWT38aR8lNIFLzYg2NjZW8trAdYXe46gYhv4AHSTy8UkIaT1n04srVoA1rbjH7Bxtr4a8o44x/B
	QHt0ciKKNssEbR5+pNQBKkZbA9HOSTTVhZkhA8yx53n9/p8pZN3cYkekeVUq25qiTyLvobRBGWX
	UIL1177qgSZ22LnvrelGiZCbkBGEhl7lDZ6+19sgvgAZvsJu+A11qkMQ8aJB/D74qgNtF/O1zf5
	zsvtmqkpxcIsydtDkqqdvCqC+aVZtzAp6KuOieZcgEfE82DUBRQoOQAEHoHc6HkoO1LBtAaBEYz
	m09kiGIkufx0whq0HR86qqKyaJY08pfCsManSA1bb65l5oENTQa6F2eTdP/qPqoX8Hm2RTw2CZR
	DNZuMx3u1+oCcXQ3BVS3ht4j3A7dgSrmXjA6huF881zfeYbs32ZuzVau/HKgK1rkNCCuxw8qTZ0
	jhXim8smT4DQHZrQmt596QpyNTkoQEQtqS7ocJXqZrhENbl7p3xbDxmE7QcdFnibPmXOZxZolBx
	eqBLd1bDUXkA=
X-Received: by 2002:a05:600c:870e:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bc28255814mr61925615e9.8.1797008625929;
        Fri, 11 Dec 2026 09:03:45 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243cad9sm6195431f8f.38.2026.12.11.09.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:03:45 -0800 (PST)
Date: Fri, 11 Dec 2026 17:03:44 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Hans Lin <tsehanlin@google.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim
 <namhyung@kernel.org>, Mark Rutland <mark.rutland@arm.com>, Alexander
 Shishkin <alexander.shishkin@linux.intel.com>, Jiri Olsa
 <jolsa@kernel.org>, Ian Rogers <irogers@google.com>, Adrian Hunter
 <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH 1/3] perf/core: Clamp wakeup watermark as unsigned long
Message-ID: <20261211170344.192f0297@pumpkin>
In-Reply-To: <20261211035632.2181390-2-tsehanlin@google.com>
References: <20261211035632.2181390-1-tsehanlin@google.com>
	<20261211035632.2181390-2-tsehanlin@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 03:56:30 +0000
Hans Lin <tsehanlin@google.com> wrote:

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
>  kernel/events/internal.h    |  2 +-
>  kernel/events/ring_buffer.c | 13 ++++++++-----
>  2 files changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/kernel/events/internal.h b/kernel/events/internal.h
> index c03c4f2eea57..e9bddd0fea11 100644
> --- a/kernel/events/internal.h
> +++ b/kernel/events/internal.h
> @@ -80,7 +80,7 @@ static inline void rb_toggle_paused(struct perf_buffer *rb, bool pause)
>  }
>  
>  extern struct perf_buffer *
> -rb_alloc(int nr_pages, long watermark, int cpu, int flags);
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags);
>  extern void perf_event_wakeup(struct perf_event *event);
>  extern int rb_alloc_aux(struct perf_buffer *rb, struct perf_event *event,
>  			pgoff_t pgoff, int nr_pages, long watermark, int flags);
> diff --git a/kernel/events/ring_buffer.c b/kernel/events/ring_buffer.c
> index 95f4fbdfd276..39448cdf758c 100644
> --- a/kernel/events/ring_buffer.c
> +++ b/kernel/events/ring_buffer.c
> @@ -311,12 +311,13 @@ void perf_output_end(struct perf_output_handle *handle)
>  }
>  
>  static void
> -ring_buffer_init(struct perf_buffer *rb, long watermark, int flags)
> +ring_buffer_init(struct perf_buffer *rb, unsigned long watermark, int flags)
>  {
> -	long max_size = perf_data_size(rb);
> +	unsigned long max_size = perf_data_size(rb);
>  
>  	if (watermark)
> -		rb->watermark = min(max_size, watermark);
> +		rb->watermark = min3(max_size, watermark,
> +				     (unsigned long)LONG_MAX);

I don't think you need the cast.

David

>  
>  	if (!rb->watermark)
>  		rb->watermark = max_size / 2;
> @@ -827,7 +828,8 @@ static void perf_mmap_free_page(void *addr)
>  	__free_page(page);
>  }
>  
> -struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
> +struct perf_buffer *
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
>  {
>  	struct perf_buffer *rb;
>  	unsigned long size;
> @@ -909,7 +911,8 @@ void rb_free(struct perf_buffer *rb)
>  	schedule_work(&rb->work);
>  }
>  
> -struct perf_buffer *rb_alloc(int nr_pages, long watermark, int cpu, int flags)
> +struct perf_buffer *
> +rb_alloc(int nr_pages, unsigned long watermark, int cpu, int flags)
>  {
>  	struct perf_buffer *rb;
>  	unsigned long size;

