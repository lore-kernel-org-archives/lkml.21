Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399657;
	b=1qWYUFAGBl2SkeCTAHXa4vZEtmWBeHy3QO7huyDvYEbKovntBaGjsWKiAZKsScTwOYDi
	 pyHoneWMIPS7FDgyrxk/01tlnSCZdA0HXLI+ssFY5O87XdIaIrJka70V43Rz4JT0M8p7U
	 fRcLyl65QoeXjH4GIaiNiowDL7Zr1Q2MOs6po90X4GDABHlvgbv6Cvw7/M0fWSymSBJY4
	 tUOwvGvga0TIr4Krry5Viczt1lWv+jXdEXFpnAIwCSvw/4VB4ZbZcxCHIpFg9LUzl4RWJ
	 eLcbn54gCckaX749nT2ygWDWlAQmnjCifL5h/04638D+lSurW6hs6X7e5RTtIH/B/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399657;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ycKNSSrszf29b6i5UB3VrCwQilohi2qNf8Z9U6zQMxQ=;
	b=flLnSWikFWBl/K9UuwFmRheqrEFF+ItcMblCbqGAqDHQ1GOocBCykWHOYeuDz5jr0WQB
	 gw3B4yg3k95kLHD0etoEVSuz86jeJwfOK52KNFBZJNllHYGlzUr/Gt4G6EnAWByuAmV/D
	 QTuTJGKdW7tZfi+QoaGFqlH+ynGqoLIb0pjwjP0OD9qdFxuB8ttYX56AtWzWWikizbvvD
	 oMheav/Tyti2owDC09bAHeYlvEnN0NfpksIQWAMKFfOge6LWN5pzhQGPaiZE3p6Vl0xJ6
	 Nih8kI9+f3a6EJf+YbgHpEO8ze605ZRhniF5OHNr75qjp0Mz91ein5YUce2bI+3x1tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hjG97rlt;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E1E1606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:40:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E1E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=hjG97rlt
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2dca7d39so2572851eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:40:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797399656; x=1798004456; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ycKNSSrszf29b6i5UB3VrCwQilohi2qNf8Z9U6zQMxQ=;
        b=hjG97rltB1lwS8gIA7oMr6SeBB/Lbaeg63bU4mX70xb+BkBElposyoLjDgJL29LWF4
         lKzEtMwYl6bbW0/30rSb/Ot+D4pUgrV/Rnm99KsyFO3pTdwG+FSl++YHF3ON+KALye9c
         5xtwR9Md4Bczk+7D2ApTyFAeS5Oxn5hTIXyEE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399656; x=1798004456;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycKNSSrszf29b6i5UB3VrCwQilohi2qNf8Z9U6zQMxQ=;
        b=25tF/4b1f+8suyl+XIjT9o70DmkmPYggZjMqLeie+Z9JEj1kq6D8bMQfRXiHRGbLKr
         FB3sMavPJ78dDr+0S5Zh2TDt1Uq6qAJ4xm1qQ5PvRcWsrX91nvv/V/fuNYrEHb7d97Nv
         doseaQSTRo93nn1+X4PKO2VdOhPdjyORn3KLkwjRWhN56y6DFevZj9eCmb4DalobG0Dq
         UdCHWzxlBpfqll7/g82cKGoJhjzNKaBJQnRLONLTjvPMw1+jRP2/1/2tSwPP8dCVyetG
         ARvH5ekqJJIxZuNLangpSB4AVGmCGxseMFcNccaTds/9JlQQFzb23RprwOhsrYkwfzr7
         Vsvw==
X-Forwarded-Encrypted: i=1; AL+hErHdSKhkkAgLId8NSctOqUFIJhAVhk45HI1Rpt5j9sWGf3dd7FE4+Awj2ZshJrE6qXxp0laeBDEWnYZVLEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqUb4+mNM4gqA++Y0Jwgqt0xCTNWw7wJIhADWARJGDgIK9rPxm
	sEVkXSpvMWoNYMupDvivxCxkFVVyOghxv9hXftoecO9LR/Omx6Y/JqjAK4S+eLxXLQ==
X-Gm-Gg: AZFdTZc7lW678iAg37EQdj9oTfQRXo3TGw/q/ZuVrvr1t1h2E1YRJ3b0wXnjfS1LKSB
	ccmbAxs3b9mgGBWzbGuIx/sxyidlH5E54zvfFPJ3RvAw5M+FNruvBfsWGSFyyAUZ/id5vB3YC/0
	DWlPjpSOQmaJxPZGRQ1NG/7mnBF5SrmEXCvmx5vFD6YXtP46nEVevnybzyK5o2XJA7FuQiFprkd
	loLl2mFxB+Qig6hO8jMEzlBND5/cv5sfNr/W2udxIQoryck29uiR5kNIcIgzTLthCH/XyjwKixk
	xy9aGuPG/Py2HWUnenI8GbyQjuzud+Eh+kVpvUMfPY6fr5YxKvueoaInhb2Kk09JdO3cWUWaU6H
	CZNQMtzCKppWpsidMuTtRxu67PFawrwV+Q5qxwvbK5t79GR3itMI7g19nrEiw4qaNYCuwIINOgs
	0TRxMCg8XZ8e+lvl8xSOEd0dRdFK2Mx7tg3Gjw/nDbnlKi8DEKu71TUJl5WhJiyGj7CPiIXEMd+
	sFVwKfBOYB2857a5Y8lNXRHSPsOR98SiQ5NCw9R3zqC/efQnbJpo4oh4TlTvFO8yywseNSQcvQa
	LSHgL/rgft8yBdTK1C14J6P5lp9N/0Rvez7DcA4BBJqTbURTMQDa+XuRHZwTrGl5t1caJ3kFKOe
	KePB/eHehduJdsA==
X-Received: by 2002:a05:7300:30c8:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38a5744ff0fmr1441192eec.4.1797399656016;
        Tue, 15 Dec 2026 21:40:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:ae99:68d9:847:1034])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm10189184eec.10.2026.12.15.21.40.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:40:55 -0800 (PST)
Date: Wed, 16 Dec 2026 14:40:51 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Hongfeng Chen <chenhongfeng0212@gmail.com>, Barry Song <baohua@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when
 freeing
Message-ID: <ayIjmOQFqxfKdU8x@google.com>
References: <20261211163954.2782889-1-yosry@kernel.org>
 <20261211163954.2782889-10-yosry@kernel.org>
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
In-Reply-To: <20261211163954.2782889-10-yosry@kernel.org>

On (26/12/11 16:39), Yosry Ahmed wrote:
> Currently, zs_free() acquires and releases class->lock for every handle
> in the batch, even when multiple handles belong to the same size class.
> 
> Group handles by size class in zs_free() so handles sharing a class are
> freed under a single class->lock acquisition:
> 
> 1. Resolve each allocated handle's class index into a local array under
>    a single zs_class_lookup_lock() / zs_class_lookup_unlock() scope.
> 2. Sort the array by class index unless it is already non-decreasing.
> 3. Walk contiguous runs of the same class index, acquiring class->lock
>    once per run and freeing each handle via zs_free_obj_locked().
> 
> When freeing a single handle, call __zs_free() directly with a single
> item. Otherwise, process chunks of ZS_FREE_BATCH_MAX (32) via a new
> helper, __zs_free_many(). Mark __zs_free_many() noinline so the 128-byte
> batch buffer is kept off the single-handle stack frame, avoiding
> unnecessary stack usage and regressions from zero-initializing the
> buffer (e.g. under CONFIG_INIT_STACK_ALL_ZERO), and is popped before
> __free_zspage_lockless() calls into the page allocator.
> 
> Measured with batched zswap freeing enabled on a 48-vCPU Sapphire Rapids
> VM (2 MiB THP, zstd), comparing against batched zs_free() without
> size-class lock batching:
> 
> - 16-class munmap microbenchmark [1] (256 MiB/proc), plus a modified
>   variant placing each process in a separate memcg:
>   - shared memcg:
>     - 1 proc wall time: +8.5% (13.39 -> 14.53 ms)
>     - 16 procs wall time: -10.0% (109.23 -> 98.28 ms)
>     - 16 procs sys time: -15.6% (1441.6 -> 1216.8 ms)
>     - 32 procs wall time: -8.4% (207.34 -> 189.92 ms)
>     - 32 procs sys time: -10.8% (5921.0 -> 5282.3 ms)
>     - 48 procs wall time: -3.8% (301.45 -> 290.00 ms)
>     - 48 procs sys time: -4.2% (13422.4 -> 12859.5 ms)
>   - per-process memcgs:
>     - 1 proc wall time: +8.5% (14.77 -> 16.03 ms)
>     - 16 procs wall time: -19.6% (80.41 -> 64.66 ms)
>     - 16 procs sys time: -31.4% (1116.7 -> 766.0 ms)
>     - 32 procs wall time: -34.9% (152.81 -> 99.51 ms)
>     - 32 procs sys time: -44.9% (4511.9 -> 2487.5 ms)
>     - 48 procs wall time: -37.8% (226.28 -> 140.84 ms)
>     - 48 procs sys time: -44.9% (10178.5 -> 5610.1 ms)

Folks, I'm traveling next few weeks so don't expect much from me
in 2026.

[..]
> On an uncontended single process with 16 interleaved size classes,
> sorting adds +8.5% overhead, trading part of the single-process batched
> zspage freeing gain for the multi-process contention wins above.

That's painful :)
