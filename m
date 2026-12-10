Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899203;
	b=vQjhAn9fzahixH7HTmEwN9YUmQUYJ+1fngjhhDz7vgl5Ir+VYLH9fHu6OFk+7Ngtb5IN
	 5KnXVfFS6kifFJMnwHuRgHgR+6yMH2fyJs7ucZng/n2zN/iM17SzewGcyGksuwyXZT79L
	 T8K7meo5LOwbWwNBCcqSkTBXiIC0pQRxrq+WCJQa4cQgP71E7mQT2u4ZGdgXunJ82xkaw
	 tfmHax1JwYpZCZtEjb9Ce7RGcqTgKLMj7BmV/A+SNQ4Oxvb3VZ7ZvxMcgVLAkcersdJxA
	 TcU01U++YfwJFN9mcAevEiZwTKEhRFTP+Mbtni2qOtqywgRpPX+kDzwqPpK3kFaIdVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SsAcCsL04oL6RujUZnX2jrt8qOkInMWEXS9016PByEM=;
	b=2L/D+cHrUKhuFMCZr+evK/on2ZEYD9lfLdDH1SSmMrX7eFUzalCYi0b+B5crhOfYPCFr
	 yJmTxEqBn5j1EqBXiY3PdrotO3SHsNua4Nae7rNyR1X/6ssJauP5gIpNgKSzwsrPtbPvm
	 +QdMUfD1fHpHavHInkpQH50/40A2UBvvHBh6kXnEw6til4j4TQUNCDPFJrsgHiFbNw2PA
	 SbtzVzrfWmxudl8SqG+VGPVwb/xIB1zNQyImnlwVbkqaTayRSsPOaqSkCz7EPbePIC1+y
	 1kRAgyBxwapsxQHSm1bv8O1aK5tyfW9CAQhA3RrSZJGG19cOSjmvLS0gjFcyf7awUVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Gg/9yxyx";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1847606A323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1847606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Gg/9yxyx
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so2240957c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:40:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899202; cv=none;
        d=google.com; s=arc-20260327;
        b=gHpueHJqi6dTSGzqEfc80MyGFbqnWPL2wSZy4qqjlSNBQsO7eivoF8aD8w/SdiJrkF
         rSzOHVGhqv2kRtMJuuI1Har4bwZzyv7khp3lLWu/cBmiB4C3WyzOYTlf1tRlh7dKDvlj
         /eMC4TrpQw0jzEmAF6I2hZa067VvahuG6ehoeNtH2mjOoF1p9KCmsOBFX3qJ0GbYnAiq
         ul4SlmCJDak0A9pwGmM7Z1XnloGPVqMkViHv0QB+8KENyyllnfHpDqMLX8yqulMPiAFt
         F5GQKljSMzNDyJO7n5EIf68jgb2kUEpCBFZ33KUxeQMjMpBo1po7uXrhRdL4kGeOleoA
         wuyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SsAcCsL04oL6RujUZnX2jrt8qOkInMWEXS9016PByEM=;
        fh=hUV+ZQxzFRFYhT0Ed8k514wD9vjRZCwXnMqN09Cb4zU=;
        b=ZfvK88Rw2b1qQeOKqpRWgvTicybd22E3WbuYhqvCKccK1P+vCUr2iPnznyJcKxOHqk
         V8+1B0q0nNYjpQh2wDadp+3ecEGRK7rF/K/ctbtYauzFgOCpD6ep7ytdg4/2Si4K0p8R
         XePbHlsg1KM/hxesObw1kvgfm/TKXGlz5FSQF2P0CD8lB+ab3PGs83lsWDBbXWn1hJ2f
         MIGAdJWI2ACfXAM86K617Y0F+talfw7h91SaLOgB5R1qJpgO2XkbuoXBbBK+/kj5r2zZ
         1oN2Dd3yG1As1GX8StSE3I5xili8meF93kqbU5qPODAHVEsDq3q/A5tUEi1uzmrwQiUR
         6Isg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796899202; x=1797504002; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SsAcCsL04oL6RujUZnX2jrt8qOkInMWEXS9016PByEM=;
        b=Gg/9yxyxe9Md14AHyep3G6+FZ+GAfsMiP4kUM1uA3BCfcB0l1mr72gdFgIqUk5rqwP
         7+0YRYbi1UjCg52Qs+sUh+sooT6ss5Rh0AUjbLK1j+jqn/u9SwchJXNP7iLJ3kJiWcby
         geVHvACfSl7nlwM3y0YDxOk5EEk40xxluVpBxDwWkwyISDIXIlNwsR8gDT/cC8WBr+dZ
         7d5fmWsSZifvVXgeYl7WUsE1UWO5KPZqeI1z6hfX0CbOFb8aPhH/lTtg1yees3EmyCnq
         HgtkJAdlrgF+IcX0O5E8Is5i1eM91Ylvn4UCM7nMPfubndpgcljhrvqw5rzfaJOEQEBx
         ce0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899202; x=1797504002;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SsAcCsL04oL6RujUZnX2jrt8qOkInMWEXS9016PByEM=;
        b=BHtaO8u44oFOBZcexa3rt364jj6TE7ZV6IKUO+1KTYkluWpqta9rDZhnW+bBBhklSH
         CQAaoyR3kz8j5AupvuziTn3CWArv+Fcv2xAvnd6kxaGyC7DTh14UoPmiJWUq0gAusZTZ
         +aNUca2NxZ6VJGkigCdw1tdq4hOdOBp73K1c1Mvm6LnZX+X5gfxWRXZZlCWHn80Swss2
         8XW2N8TJ4CoGY+KvJNB34NW+X6zw4q81RDRzSAELLLmeNY3xrGVYtD2vz2QkcQLkVO5e
         Ru5BrEBzfiPngob/LnotHIecVWUYdi1NK1Ui56+fB2qZNz/aHftNiXnJ4SgjzU3Hb6BM
         hIjw==
X-Forwarded-Encrypted: i=1; AL+hErEblcUJ/QChAPWVn2WahUhWcO6eA7DG2ft9h1D08KUU0vK/MkDZ0OxkUrE/zbR/SLyym0DC+cN4m8u0p+M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8z7mSn5d1b26tjXfIfCfX3xs64UW6VX4TjtBxiLsyQIC9wBTjm
	KN/zxcazq1kEb5doDMWMC7lW2l3z0VeVApdWbVPfAdHaZqM3DrDZDYT5+G0iW19jgE1e7Z+xM7E
	h1D+crtPZoZvThLHotI8hOxAU0eykP0Y/NOJC//cX
X-Gm-Gg: AZFdTZfHy8i+le20t3dXtLzfXamclOD8S1/3BOsYWbwtud2zBV3Bw7uXsgct7/hKRuA
	HYjVtT+KMCPBw5Oi+KqffMoVIOdF4UE/QWm8Qw9uh6wed1YWf1QhfSU0ktwJ3zmDZlYwGnsvx0V
	JUPBHKcR5A+bAD9eetJwYvKw0l3FoWAGjw/0uMw6ODyZZ2psSXFv2yY31/+wFVSX9ORKzmel5Ze
	br24Ue7Bq9qTQ9+PlSZij2Lpc3zcF8D09MopKPL4PPpbpWUCEeiM/nvIx7hyyDlMqwD01cy5+A0
	7NyQAnVp5aw0b0xK6TP9e+Q1yaf+QEiCQksJi2bxzBeNGjVfy1e2W5bFUYZV5KnsO2fjTnF5klu
	6VsR83ZUUWxyAI4m5uilabfFagYLm6LDEkqwPtw4DMXmS20k8wqPIYXJB1L33y0sCIutKaBtXri
	UIuHKX/y3hMrXuGg==
X-Received: by 2002:a05:7022:2601:b0:1a3:9936:d11e with SMTP id
 a92af1059eb24-1b5fe8d84e9mr5268382c88.41.1796899201132; Thu, 10 Dec 2026
 02:40:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796421357.git.bvanassche@acm.org> <bab365b09cb3f7da69aae4e92f20e4129c647533.1796421357.git.bvanassche@acm.org>
In-Reply-To: <bab365b09cb3f7da69aae4e92f20e4129c647533.1796421357.git.bvanassche@acm.org>
From: Marco Elver <elver@google.com>
Date: Thu, 10 Dec 2026 11:39:23 +0100
X-Gm-Features: Aa3M54pP8P2Yq7itX1tuKiW6BpLtcHK36s--OEJ-_mDgv3jeGx6Zla_134rklzE
Message-ID: <CANpmjNMZbJ2B+EF52cFOkU_A6mhFUAuwEmt+w+mHn-hWqoGYeg@mail.gmail.com>
Subject: Re: [PATCH 1/2] locking/rwlock: Pass rwlock to __acquire*() and __release*()
To: Bart Van Assche <bvanassche@acm.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>, 
	linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
	Luca Barbieri <luca@luca-barbieri.com>, Thomas Gleixner <tglx@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 22:58, Bart Van Assche <bvanassche@acm.org> wrote:
>
> The !CONFIG_DEBUG_SPINLOCK definitions of do_raw_read_lock(),
> do_raw_read_unlock(), do_raw_write_lock(), and do_raw_write_unlock() in
> include/linux/rwlock.h pass the hardcoded identifier lock instead of the
> macro parameter rwlock to __acquire*() and __release*(). This compiles
> only by coincidence when callers name their local rwlock_t pointer lock.
> Pass the macro parameter rwlock instead.
>
> Fixes: b97c4bc16734 ("locking: Make sparse work with inline spinlocks and rwlocks")
> Fixes: f16a802d402d ("locking/rwlock, spinlock: Support Clang's context analysis")
> Signed-off-by: Bart Van Assche <bvanassche@acm.org>

Reviewed-by: Marco Elver <elver@google.com>

> ---
>  include/linux/rwlock.h | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/include/linux/rwlock.h b/include/linux/rwlock.h
> index 4e67cd934d8f..396eb022bbd1 100644
> --- a/include/linux/rwlock.h
> +++ b/include/linux/rwlock.h
> @@ -36,22 +36,22 @@ do {                                                                \
>  extern int do_raw_write_trylock(rwlock_t *lock) __cond_acquires(true, lock);
>   extern void do_raw_write_unlock(rwlock_t *lock) __releases(lock);
>  #else
> -# define do_raw_read_lock(rwlock)      do {__acquire_shared(lock); arch_read_lock(&(rwlock)->raw_lock); } while (0)
> +# define do_raw_read_lock(rwlock)      do {__acquire_shared(rwlock); arch_read_lock(&(rwlock)->raw_lock); } while (0)
>  static inline int do_raw_read_trylock(rwlock_t *rwlock)
>         __cond_acquires_shared(true, rwlock)
>         __no_context_analysis
>  {
>         return arch_read_trylock(&(rwlock)->raw_lock);
>  }
> -# define do_raw_read_unlock(rwlock)    do {arch_read_unlock(&(rwlock)->raw_lock); __release_shared(lock); } while (0)
> -# define do_raw_write_lock(rwlock)     do {__acquire(lock); arch_write_lock(&(rwlock)->raw_lock); } while (0)
> +# define do_raw_read_unlock(rwlock)    do {arch_read_unlock(&(rwlock)->raw_lock); __release_shared(rwlock); } while (0)
> +# define do_raw_write_lock(rwlock)     do {__acquire(rwlock); arch_write_lock(&(rwlock)->raw_lock); } while (0)
>  static inline int do_raw_write_trylock(rwlock_t *rwlock)
>         __cond_acquires(true, rwlock)
>         __no_context_analysis
>  {
>         return arch_write_trylock(&(rwlock)->raw_lock);
>  }
> -# define do_raw_write_unlock(rwlock)   do {arch_write_unlock(&(rwlock)->raw_lock); __release(lock); } while (0)
> +# define do_raw_write_unlock(rwlock)   do {arch_write_unlock(&(rwlock)->raw_lock); __release(rwlock); } while (0)
>  #endif
>
>  /*
