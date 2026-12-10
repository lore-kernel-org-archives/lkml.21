Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899629;
	b=I9g9QT7HSqiXC4Nd/EmIOp7mUHfU0bzolFrGYcamHGizkR0lANPyCCkkTtcvfTXyZVtk
	 xtk5uVEMl2UpawbXRlvwf8hB4gsomLAfwau6y0ctxbVxv3wqnXiQ+b3jY9v4z7w4r6dfn
	 2zm1K8eN0N8SyEwaynfmJtkqP1hT61bZwSqEbKECdJZG8wjI3YCabbxOWBHNVqHgne1v7
	 JQ9mRWGDNFcPhK8PYmIMt6Ol6vmrY7TF3QxMzyJTh4lAI2DmBoB7rbhep5t/+Q72GcjJE
	 EO8XqA8VMy3e7Az739qUY3/eDU6Viwq+VMrFA/z5wnYBx99hjOZyQukKFKG0T8J9bIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EuGyxrO326zQgj7dajXgD72lqC1nD/djKCObrHMzRKk=;
	b=xOFoowvePOV7COiEvkO+UTn/ZB04qj1Ar99W6IavpGzkVXwjHrcqabCm8V7+9i0HgmYL
	 oP6ief4dfiDd4Irx4sWbtgmZ/kwNTET01PiQS0msqSt0X9RSUHo0GP/NNjCpnKDQM0e1b
	 0Zg+eUxo3AUF34v3ok+dTPCSYYZpNg6qAL6LQsu54XTvlgM63q/PzFJnzvjBN2egQfq3o
	 YxfxoU0cm2uP07Qfnr8wL2m8RHOoPC7x6wnU8zAJkXWMdI3MzB7v4iaQ2BSyTV8vOu3RM
	 tBfkOrY559+zQuIthQS4t02HmeVuq3c66Jf583zYu+a/C6ZHLvesuXlOnpJjXG01JiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N82m9c8T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 756F2606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:47:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 756F2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=N82m9c8T
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-677bc4704cbso1931953d50.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 02:47:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899628; cv=none;
        d=google.com; s=arc-20260327;
        b=jUYOGmrLrTQKK8ZkTCQS0cXPuh5pWTeKZ0zFeWX6Fu9CUZy8Pd+UydIXAf4vwq/7xS
         t26vg7syGPZg6o0zZPaPzkrM2t14V9cM1Ra8HzddJ7qgYOg+KaqAVXXRe0bzPVyrCW++
         DQVmBMRmQD1/zJSHjGWtyc3ApQuaCgLUGp+7c4nU2QYnTTmLy90qJt8nrjwXaVs5RFfS
         /q+w/r9Sb6fSeTobM/MqjI7Z/GqHrlm0YD2YTgn0hAxVkVuvV/zcXV9f868611apUJSG
         BNXERhcidX/o9FjbR6dboHcBK3tyqmLfp5hcxkdRSgfZbZhC4crNHN1ZBQa7dqe6Ckfc
         2giA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=EuGyxrO326zQgj7dajXgD72lqC1nD/djKCObrHMzRKk=;
        fh=6dCvR2jEjshuDUXtxVNEKwHGadtrMYbZF/fMi4rS1NM=;
        b=lnnimuZ1DxkFdwaXVvIgf8G+VJxYr3FKkw+xeodoIrXcfxfReqjqbOnuma8VVDoiOX
         UN2jwaHKGj0yhV00H5VSgTpuTRXF6lOfMuMWojC/7ug0wcEnug9XmKb2hX4b+VMAs8Xs
         krfznsoz+0G5s872nS8zRWPb5hhx4Al4rseRzjcvRPXU28DOlYB2cnPx1VVbP646k03B
         GF0XKhpr15gZv2oNOdKCK16dhQD1zAMo3ziShZ6BWNH0rqCIs0Fffl+fCLyN2qYn+IIt
         R+hyiXcy6Tbg3bU4INWJvIQls5FYF2xetxXlLQkY1TFWV3oM1aULtfejTzWxOnx2Tll1
         1b2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796899628; x=1797504428; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EuGyxrO326zQgj7dajXgD72lqC1nD/djKCObrHMzRKk=;
        b=N82m9c8TyBqsG14YMdQvMMp1VXOrR2G5yx7bJnihQ0UzhO3EleaUzU4vYWnAkyDRIh
         lfDcVRuZ+qxR298H9vRY4UNSdOO4+j/YQgTl5VXvSd++RK6C469ZzATLXMXfGYskpVhV
         vokJSN8GXzm8KzzzDNrX4vpnwMWJ2R6YSG3fYEtBa9YoUFGw8WxfglChKZjZ31i6Fm7P
         MRx2ZJYyTYA1YLHgxSU8Odrk78E9SQNt3NKg3v3aIGLF3peAN6kZVWRjIHAq+JF5yCTV
         PFS/bQ/fT1STwWv1CtdforAbO5pc0Ba6rxTX5aOMA+SWVu3Ve58Oz10OqYhYiKkmFYgA
         DSMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899628; x=1797504428;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EuGyxrO326zQgj7dajXgD72lqC1nD/djKCObrHMzRKk=;
        b=HrUXuM3RAOw8fSZ5T8IERy64kRTbDJyvjzgc625hG7Wgccyzy/xEb4m5n7h8YolkZW
         j3vsur5jxw2s3e4uzCiEN7v/Y9owbFxbG7qQVTTNYjXY4E+4KvVnrMwbyN8Cr4EMgpaK
         mAkYl+uahM7S93dq51AmUzN4YJ26pMNm/N78+dGxRkZWfKxk6yatVMR5XMzpwjAJTGGo
         nR9hRVlZThlrnW5gfAQjdcFPlMGrTiDxpJ+GRMKpoU09ENm4vBB/xjfWKaxaI0nbpNih
         M4BABKFBY5+U40GPhIeuPiUM1sgFcacXJz1oMEFE6FNOeWbMaJB4MUb8q8AiHI9MFscp
         iVNA==
X-Forwarded-Encrypted: i=1; AL+hErHt7N2d105mIR+USMnlLMQyb996bNn5pugJNKkvv4Vb6kEpaigzbLs0+k8F67P2uz58CaKl2L99lqoWh3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9dWzhX7jXZp8yF7WYWROCXbuMgY8iMd5CAp4e2Rvr71sY7LZyx
	ieHO1Q6JLMfXt3+NCQDDYFGjDyKL2D/xUVRovYBbhzyC6+CQmbn7CDNGvB+4iH71/JwOuKZOSfC
	0xISdjfiFXwOBlwgEJWF4voCiTr8tVkiTEaWd3kUF
X-Gm-Gg: AZFdTZfYEEA/QE0h5Qb6hvVarKvsLox1Semjxg2nxh8jKtA94vrTJcMKMXOvW1lhCu2
	OjSQ4d8uzXEwHiHnBqNkupaAD5V2fhJqnQB2wFHi64Y0E74dYxrfRLSiLlB/T8TaRdkpQdBbddk
	fp4g4oSKKpBOgBC9bu0RLynU3oEJXm2Do2attyp9zcjN2EkCXGioY15TJwFGS+djMJZNeGNMY9r
	3l4WlqHHn3E5ZVtlW23miSCC+U7kTZx99D4bG4tq5tJv1Vknm6+Kxd/xWvGu4emIV1iC/5NcztB
	zQGeW8UDKFF7ojppN7nlpeILdDatECur3AGz/UeLMrp42Jt0wJ9jzDDy+f6mW5/HFT1XPvRrWIE
	gsqn/UJHLs/M4FTaf56Ik/JydHAN+xBFxzRdpENVz+iNO1i0WvA4/nEfF65g8XEZW++m2J6x9Oy
	MfRxBHy+pOA2rh
X-Received: by 2002:a05:690e:c88:b0:67d:aba0:65be with SMTP id
 956f58d0204a3-6802db0e4a2mr2065765d50.39.1796899627919; Thu, 10 Dec 2026
 02:47:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1796421357.git.bvanassche@acm.org> <191260628fd9444b1e3ed202cdd1ef52eefe4ec5.1796421357.git.bvanassche@acm.org>
In-Reply-To: <191260628fd9444b1e3ed202cdd1ef52eefe4ec5.1796421357.git.bvanassche@acm.org>
From: Marco Elver <elver@google.com>
Date: Thu, 10 Dec 2026 11:46:29 +0100
X-Gm-Features: Aa3M54pV_ucPPf6ONh_QQJjKd6gTdpok27s9EHSXO7DwH2AAw8ds-FH-4okHxjc
Message-ID: <CANpmjNPEiQrANcfb5Tjjnj8Rv2hCUKQ1XzRi3EO490WRofxKMg@mail.gmail.com>
Subject: Re: [PATCH 2/2] locking/rwlock: Report lock acquisition in non-debug do_raw_*_trylock()
To: Bart Van Assche <bvanassche@acm.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>, Waiman Long <longman@redhat.com>, 
	linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>
Content-Type: text/plain; charset="UTF-8"

On Fri, 4 Dec 2026 at 22:58, Bart Van Assche <bvanassche@acm.org> wrote:
>
> Report lock acquisition explicitly in the !CONFIG_DEBUG_SPINLOCK

"Report"? What I see below is a no-op acquire. I'd say s/Report lock
acquisition/Fake acquire/ or such.

> definitions of do_raw_{read,write}_trylock() instead of using
> __no_context_analysis. This allows the compiler to verify that the
> function bodies match their __cond_acquires*() annotations and matches
> do_raw_spin_trylock() in include/linux/spinlock.h.

It doesn't buy all that much, given __acquire* is not saying anything
about the runtime state; it's slightly better than
__no_context_analysis, and consistent with the other stuff.

> Signed-off-by: Bart Van Assche <bvanassche@acm.org>

Anyway, it's a little cleaner, so:

Reviewed-by: Marco Elver <elver@google.com>

> ---
>  include/linux/rwlock.h | 16 ++++++++++++----
>  1 file changed, 12 insertions(+), 4 deletions(-)
>
> diff --git a/include/linux/rwlock.h b/include/linux/rwlock.h
> index 396eb022bbd1..beae43c4655c 100644
> --- a/include/linux/rwlock.h
> +++ b/include/linux/rwlock.h
> @@ -39,17 +39,25 @@ extern int do_raw_write_trylock(rwlock_t *lock) __cond_acquires(true, lock);
>  # define do_raw_read_lock(rwlock)      do {__acquire_shared(rwlock); arch_read_lock(&(rwlock)->raw_lock); } while (0)
>  static inline int do_raw_read_trylock(rwlock_t *rwlock)
>         __cond_acquires_shared(true, rwlock)
> -       __no_context_analysis
>  {
> -       return arch_read_trylock(&(rwlock)->raw_lock);
> +       int ret = arch_read_trylock(&(rwlock)->raw_lock);
> +
> +       if (ret)
> +               __acquire_shared(rwlock);
> +
> +       return ret;
>  }
>  # define do_raw_read_unlock(rwlock)    do {arch_read_unlock(&(rwlock)->raw_lock); __release_shared(rwlock); } while (0)
>  # define do_raw_write_lock(rwlock)     do {__acquire(rwlock); arch_write_lock(&(rwlock)->raw_lock); } while (0)
>  static inline int do_raw_write_trylock(rwlock_t *rwlock)
>         __cond_acquires(true, rwlock)
> -       __no_context_analysis
>  {
> -       return arch_write_trylock(&(rwlock)->raw_lock);
> +       int ret = arch_write_trylock(&(rwlock)->raw_lock);
> +
> +       if (ret)
> +               __acquire(rwlock);
> +
> +       return ret;
>  }
>  # define do_raw_write_unlock(rwlock)   do {arch_write_unlock(&(rwlock)->raw_lock); __release(rwlock); } while (0)
>  #endif
