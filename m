Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707340;
	b=CXyKYQSNAfQh0xLu4Q7NI96aeTUdlfkSfNcS4oPrC1mCpHaCdrnMASH1IYIfDpJDzIrO
	 VsXLuLUcfSATnFJLvV0g9PR8wwirkX8qt4tMAVVlMQ0waVtDazLkYO9qoxQ7L+OM9+yHB
	 SvwERY7X4reWaS+ef7FZBOA/UHAmROyEDELU/Eyg/RUcAFHi679+cXjftyJFBKO7zqkSv
	 B/TvB1zVOF7ySEYcErGB6yMAzZVLTvziTUC90JZcWt62kWu/MiIv4y6Vp7n5LKq+D5KKJ
	 xx5fjvPTiuN/rcilI60WybZpuDbxoAGdheym6LU3IwSC8XK4/nvycRnHP+t4oOeO7uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vnW9lF1G+6TQwxNGiUZNG4jlKIgogNLp+36D05xVrUE=;
	b=t2oYfoG7Wih1T1k5rOEyu4zDVL24ntzpHez14mpXR763e64zEodIRhyn4pP6Yi5twFxr
	 JMjMG/dXBQdpcBjdjmaFTcDtyyzgZYdPgeWIQUjaaXzc9gB2p1Jv4fAfos/yfqdQ/ICt/
	 4ml2KJP4G9m4ZJh01s94jraU0nF1ZDDAvhkV9s018i+fpGhwKBoSgcn3kaAGF8jv+RVDW
	 D1WkX3C9zJoZL6VMtFLS2Hc0+QjNx5enfo49cZgk8kGjl8yvV70Y8+Z2MhUrYLk5nChYs
	 8R28VJKtYEr9A6wL5xR/kiCfxrUjgV/twCx5Q++o8UTbdrzuBGfIl8TaQ08QqSlGfcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OxU0UatT;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744B1606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 744B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=OxU0UatT
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4eff4679153so6746940f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798707339; x=1799312139; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vnW9lF1G+6TQwxNGiUZNG4jlKIgogNLp+36D05xVrUE=;
        b=OxU0UatT5wKxyBV5hez1kBY5dV9Gg08G3rmjEjFIUph2jE14DjbqoxTow7JfSDTOuD
         mOlHpXSrgLW0MM2hw93/ai/7taTre5tMKtbs8VZOjbrAfabLzeNXtqD//2voYPsc+2Sp
         3lmhK2u0FZjR7EnC7b+DdTgfyD2EG80a6jk8HifP/D7Sr6EJ0TMPxXsjNfBTJEjjpYK0
         bD/plutFvFJ6xMcP9rac1YZzia8nGHRQUHpT4PWvt5J4Qg+E8bmaCic0exm121PbRJbB
         wmXoDZCzgDEOtg/xkmTgw8rTN2ZMAEG0PZFnbCXnkhvGO6jl2t/+KegjNn6xtMMxMT81
         zpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707339; x=1799312139;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vnW9lF1G+6TQwxNGiUZNG4jlKIgogNLp+36D05xVrUE=;
        b=yQH1RYeZo4Xw3KUDFrmRosajDsFZK48+W5Z0kfJeyja+B4RAxu0J0bgwPOPfEbcM+K
         EqDzDpsaYn/rhlYNpXf+kGnFq0xYDmys8Roi/oNoJ7ATZDFssayy617sjC3/vsXixLH4
         TOQIm/u4dyWDONNH8UIFfXne3tiESJsQOSbNYdXP9/Ex1NfikOnnwiGqX03dFfGR/L/E
         KIsi+P1q6xm/OJiRTg33IdC72UCxQX1D/sSSRmnzuJjB/7q7EqgF+dm6FuYWuQxaIlq0
         63f+Wxk96yuOeaIq/0jJ0wH2A9aCFZeqo6Y8JqyCZb99ADh3LMjmFF4+wVnrqKJPCj2P
         i5RA==
X-Forwarded-Encrypted: i=1; AL+hErE612e8qIzUrqe9VlzRObhdp5dxJM62MFkJq7Dq9Ay2ynaWM43+Em6+HXFi/J2Ib3LGkoEgbBxASMfJJkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFCXIAOpUKYTWBlJHNNJF/m2+wsttNkLhxhB8kc65GT1AmEvrR
	j+ApYewU6LgZkvZMmaMa5WMTaVTnSpzNKq7qp1SG5puJARgfgJJNNHqJhudj5Lk7Xx0=
X-Gm-Gg: AZFdTZcokIfyZxCg560VA+4Eoq6EQe/cRuavMVTQiZEvUTL3rUAQfPjs7p9h8G+UTOQ
	orp0a5kznPyKXK1SITFb0QDAT93z/CQiXXY9wxAH8SBJQz5srUmL3krEU8SgM64vKkf1bmcuUuA
	0IDy5cEMEF+nSLtLEaa7Qkw2qmXRAWrK6GB6nIV5BfvXVf0RPb6ALv9Oue14dgAz8CuVL5QM06L
	L2YLfUTZEme4ay4Yj2yoFKuQCLC/7OgNt9mbtLV/pBBbdQMcPeB7XUzpj8BF5JJ7o88Xy8RGYQA
	isKrbZgcPM+YAz16NHo8VpF8SSLJSTKu/3Ed9i4XUYpRiD3mFMwfBXU0QE28+SXK9EsLadObV76
	r5iQOwPacdLStlx1B9pVE5XJsNo4T0njxrsGehZGwEokxtmq4zNHo2bJ6MyslPswWJXg7uQ8AdJ
	dPb4OhQZX6X31Irmxv67MD5TWEL+riP/HNBMyRPh1HY7InEM2GUweKmqu1IgpEJEXHbmqdJTNRO
	Zqw7bAKfT08bTqvFgyS9eHDzz/QRLIQ3xVQNo8JPl7dk/2e0u3nzjHYysTq6cRHhT4VteIOCDeI
	0Cgivq21x9pdfSWQehoi9ptU/o9xqPUr/SFVRJTWyJZg436IPsuI4gLYVlJ8eg==
X-Received: by 2002:a05:6000:420d:b0:4f1:5e0a:4abe with SMTP id ffacd0b85a97d-4f15e0a4d33mr28522106f8f.2.1798707338840;
        Thu, 31 Dec 2026 00:55:38 -0800 (PST)
Received: from localhost (109-81-35-19.rct.o2.cz. [109.81.35.19])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm77058514f8f.44.2026.12.31.00.55.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:55:38 -0800 (PST)
Date: Thu, 31 Dec 2026 09:55:37 +0100
From: Michal Hocko <mhocko@suse.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Robert Kolchmeyer <rkolchmeyer@google.com>,
	Roman Gushchin <roman@kernel.org>
Subject: Re: [PATCH 4/4] mm/memcontrol: scale the memory.high delay cap with
 the charge size
Message-ID: <azYYiYTyPLCPGQgn@tiehlicka>
References: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
 <e0a356c2f0bc4db08483e21f4409601e.4@linux-foundation.org>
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
In-Reply-To: <e0a356c2f0bc4db08483e21f4409601e.4@linux-foundation.org>

Shakeel is working on some changes in the high limit reclaim IIRC, so I
will defer to him here.

On Wed 30-12-26 17:38:31, Andrew Morton wrote:
> On a 64K kernel a task faulting in 16MB of anonymous memory took 45
> seconds with four-page charge batches, up from eight seconds with 64-page
> batches.  The cgroup had memory.high=8M, memory.max=50M and no swap.  With
> memory.high=max both runs took about 13ms.
> 
> calculate_high_delay() scales the delay by the number of pages charged,
> but the two-second cap applies to each sleep.  Once the task is far enough
> over memory.high, it can sleep for two seconds every four pages instead of
> every 64 pages.  The task can return to userspace and be throttled after
> each fault that refills the stock.
> 
> Scale the cap in proportion to the number of pages charged, up to the
> existing two seconds for 64 pages.  Use a full stock batch as the minimum
> when the charge succeeds only after retrying with the exact page count. 
> This preserves the existing cap on 4K kernels.
> 
> This also applies to the combined memory.high and memory.swap.high delay. 
> It leaves the threshold for skipping short sleeps alone.
> 
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Tested-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Michal Hocko <mhocko@suse.com>
> Cc: Robert Kolchmeyer <rkolchmeyer@google.com>
> Cc: Roman Gushchin <roman@kernel.org>
> ---
> Testing on 72-CPU emulated arm64 with 64K pages:
> The intermediate kernel differed from the complete kernel only by
> this patch.  With memory.high=8M, memory.max=50M, swap.max=0 and
> 16 MiB of anonymous faults, elapsed time was 39,256 ms before
> this patch and 3,928 ms after it.  The longest fault fell from
> 2016 ms to 133 ms; these were single uninstrumented runs.
> With memory.high and memory.swap.high active, elapsed time fell
> from 133,448 ms to 8,863 ms.  The 9 MiB modest-overage test was
> 235 ms on both kernels.  An exact-charge fallback completed on
> both.  On 4K-page x86 controls, the high-limit run was 65,085 ms
> before the stack and 63,033 ms after it.
> 
> The minimum sleep threshold remains unchanged.  This patch does
> not repair insufficient throttling at small overages.
> 
>  mm/memcontrol.c |   14 ++++++++++----
>  1 file changed, 10 insertions(+), 4 deletions(-)
> 
> --- a/mm/memcontrol.c~mm-memcontrol-scale-the-memoryhigh-delay-cap-with-the-charge-size
> +++ a/mm/memcontrol.c
> @@ -2673,6 +2673,7 @@ static u64 calculate_high_delay(unsigned
>  void __mem_cgroup_handle_over_high(gfp_t gfp_mask)
>  {
>  	u64 penalty_jiffies;
> +	unsigned int batch;
>  	unsigned long pflags;
>  	unsigned long nr_reclaimed;
>  	unsigned int nr_pages = current->memcg_nr_pages_over_high;
> @@ -2719,11 +2720,16 @@ retry_reclaim:
>  						swap_find_max_overage(memcg));
>  
>  	/*
> -	 * Clamp the max delay per usermode return so as to still keep the
> -	 * application moving forwards and also permit diagnostics, albeit
> -	 * extremely slowly.
> +	 * A task can sleep on each stock refill.  With smaller stocks,
> +	 * charging MEMCG_CHARGE_BATCH pages can incur several sleeps.
> +	 * Scale their cap just as we scale the delay, allowing at least
> +	 * one stock refill for a charge that bypassed batching.
>  	 */
> -	penalty_jiffies = min(penalty_jiffies, MEMCG_MAX_HIGH_DELAY_JIFFIES);
> +	batch = clamp_t(unsigned int, nr_pages, MEMCG_STOCK_HIGH,
> +			MEMCG_CHARGE_BATCH);
> +	penalty_jiffies = min_t(u64, penalty_jiffies,
> +				DIV_ROUND_UP(MEMCG_MAX_HIGH_DELAY_JIFFIES * batch,
> +					     MEMCG_CHARGE_BATCH));
>  
>  	/*
>  	 * Don't sleep if the amount of jiffies this memcg owes us is so low
> _

-- 
Michal Hocko
SUSE Labs
