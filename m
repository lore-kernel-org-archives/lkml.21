Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343961;
	b=MtevZdRpWopEOe5zw82h5ITCLHm0pEpxAE5vXh7kIO74oRHwc7N/eEqDo46ttKXvxnwI
	 nTZJ1cgAR3QpfAp9SlDCbm0xiWQ3Kp+HtVI/gMblaCxk4KQpEhDaIwuwP6z/94dHBuovA
	 27zvp9T/C3k5fo3Zgv1PNAdXzmUFZx6+ZiyArHQAOxSV25frIlpNLUgtkDuPCvdgYTQRT
	 acs/V5DdOvqgC7yfYVp8cjtisymEnSvPMf9JSOCQxMxhXGnHsKJLhcaVRWAH7R+pbgi6c
	 /bjwn0Mm9Lm5EEk+gqtQISwxyRbexF5pdzRLH49RCaQOZFIlzMOptU9ATTh3dk9e/qw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
	b=pUsI0briDhbwue2m61GQKuzfuLSRlpaBdFsVEa8Gk5Dc9xZGxukqqfrTF9lqfXIuT41Z
	 XNAjxA/C5KriKhaUAZMU4Y+n1lUqJIqr8fo3ZvuF7MEOjnQqOX9FMcNMRUAPLz21mlMqP
	 xSC+FFKpxcYtXfWFOyPb7hOCg9FjVOmELPR58wBH4bAyL6oGtnUjXZrUVMPzOLIfi+Un3
	 1ygu34yMswcSFi72rcXMrYaopErcAPyxj1SDd05h/BgynroJcgAAlvAlbW5/zuG3pLrL/
	 HNF9Wdg0nWba4N0/5qbAwnVL1ix21lBNW+tGhyF8LOVlwM4ASXRU0dhnmdGkOQ579aQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r32bzrUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD67606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD67606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r32bzrUO
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so227562a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:12:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343961; cv=none;
        d=google.com; s=arc-20260327;
        b=EcVmONfs08z/zlMDIqRJuZFkGNmzol0NdqqJLO/JwzY3LNlFAC2NNMZrSLHN/7EuQr
         jdQRK40C8DoAERlEXT7+eUYlKFwElFNobgHxkm8x2tc+bqyULCbsTtZREHSLYw64lyhW
         5yo9lOyptThYUEV9ujT9WZM9vMrNL78xonUbHrsT3RaOrFjEurKGu9cdPFF8oRPAscrS
         L6VixE2aiWb9dfPDGkmZRxAn7gOhoK1BW8Ck+ckuCP0APU0DwE4cCkuwhtjW4wHjrJke
         qCB8weVFEcmWuTilcUzO4LI1CUF9Fb9RZoCsvw+pfAqh54TluAgAFwOesUjQclIF/Bzf
         IDjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        fh=tZjttNT/4rvZwe8xwO3YHBixvZbl4ZGOkzaaEV3JYHE=;
        b=O8UylvU6nEO4OjVBx2SSv54ahPjvaUTVImH/RQvjfQkkQX/3IgMkraflb9nch2NDK/
         Hk+J0HUdeScBEDXUJl0XfyQTOZZiJlStRsgOehjkbBnz1mac73RqtmOOfdrmnZWf5uuu
         e4O7hV6x4aLapiR7GCtybSCcqwHITPUJXb/juCHMN8RIFclhsSwQQPtWRqE7OWCc01lH
         IDZJdl0Qn6w+qjPJSzfhucSHXbNfg10lRUU7wf6SQv2lowtr7xSxvei/Bezta71GgVTg
         tkx4bXyIueEjmXd6nZ/dL9QhBvK1ut+btQpSN1f74pDSAB1kkgj6tu9UVHoXIY5xb4+W
         SXiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343961; x=1797948761; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        b=r32bzrUOlArMzXNM97bOZ7lJb9S//BfLURKqmcuupMc0sIb4Tvu2A7xr1pKA4zZxO0
         4zcrzTSjHGf2k0pGAPKi4NvYhxf4rnIeZpV6aoBnTMMiTrxukOnBKG14qffzqpJ8YwZa
         rHlPZOkAYGKJXlUqVnY9yh4uz5GGcUvtsEgR3Vzjpw5J7iKc/2QjLKtKD+yJyJ7U6CYQ
         ZFNo0GR6JlSuK5N5tO5c++VU2wDCXVa8/170N2k5wsmOWOM+g2t1L6KDp84P4yuRaJIm
         qKzMwlBw+p9bRpgwOst0eRh7w6lZWBOtVVZbU6jP7AnBhl6GhruPLehPd4oGsdu1+yJ3
         r3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343961; x=1797948761;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        b=Rj+2sUNIAZ4GtEUVZ3CmxoQ7USB45Rrto4a4fJeoHO7EVxPLup6t8XCTaU8C8ocGKw
         sPTwv9zKyeMU4s9uDKgYZuzJX7YpABU72QxtCXn8/hjFVU46Iz0Ajv7rJn5aoUqaklWw
         MkTT0eD+mYtnW4Siju76Z3e89cx8XqL1LrIdMK2+b3QDtSK3TEzVwbwjKTCSsIHCVb/f
         cPPWssAduuFaQRh4BxkvVe8hN3Y/Pi132EZ8+SEpjYCtV6zZku3prJa3ljl6+05de9j3
         8rpTCYVeHb+y1Z7yuP7zWFNp86ZyFusABRbhCleR7vLWP3cYuVPwvU6IDFfhW06b+8r+
         oAGQ==
X-Forwarded-Encrypted: i=1; AL+hErHIuuKgciCJSVvrGNe+52t3N/5VD2LgGary7OF7h4wUwqQ6/UcU5S7ZdIxSHDXCZPyPMgMSH1u+iVKwIOI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlIi2i8BsDQ7pi5eC8dTjIe7snf8ntaBDdaHTLM9VMplZEcdmD
	wmvk0i11USiSSbhgX6j8VzVWGjhHOba6K1+JgESONydbeOsudd9y2e4Ipdgf+NPI5Kc9wIHfm1q
	wC1DTjj6NSWY0oSR61Z6bDJGuOGFM2H+IEGfcukfxXNVgTpk=
X-Gm-Gg: AZFdTZeTQ7e8KQtQKUvQe5IgJ1q/l7+VACobaNA4OfFk0NJot0W4lJrA1qCSKCe6CkL
	gKH2xXuCS3AzDz35apv2qJZuYcVpFQrMgWQzfFcMODXiB8B53APkEJpbdPyP68+u7tUZ1kcW7ty
	klaXcj24n5f0j8UbWip7rvXM0RHzdx8nRxmiTTsuWVTPpNh14zM36qngnk9u+nZCF+fkeLgA8vc
	Z/giKcGV+EXnmE2/5DS316+QaRHim3haKzeFON25+VdVE61/2v18kJtkr8jBvxF+V0zNkNmJU5/
	td0Yx7L6MlP65IpsP0IcQUgIHfaoz2wzWnUoMQ+vKN3t/RLq9J0SJUa5vugGE3VMGX1pgvgXnbD
	tLcX5kaFFBiFL8pjdkqnWqJ+nw6Z7lcm0Ti68ztYzncniVmlf+ylWblP1XQcFIqvX9d8=
X-Received: by 2002:a17:90b:2750:b0:3b3:ba43:54c3 with SMTP id
 98e67ed59e1d1-3b931b15680mr1958725a91.33.1797343960709; Tue, 15 Dec 2026
 06:12:40 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
 <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
In-Reply-To: <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 15 Dec 2026 22:12:27 +0800
X-Gm-Features: Aa3M54pr4ip5sLvoaCWTb2Y69YQjU9gXxtUJX45cHCchlyVkR5q9HUN1D8j-tCw
Message-ID: <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Subject: Re: [PATCH] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 12, 2026 at 02:16:25PM -0700, Jens Axboe wrote:
> I don't like this patch very much, how about something like the below
> instead?

Yeah, your version is much cleaner -- no extra field in io_ring_ctx,
and rings that already detached BPF ops skip io_bpf_ctrl_mutex too.

Just one small ordering thing on ->bpf_ops:

> +     scoped_guard(mutex, &ctx->uring_lock)
> +             ctx->loop_step = NULL;
> +
>       ops->priv = NULL;
>       ops->link = NULL;
> -     ctx->bpf_ops = NULL;
> -     ctx->loop_step = NULL;
> +     WRITE_ONCE(ctx->bpf_ops, NULL);
...
> +     if (!READ_ONCE(ctx->bpf_ops))
> +             return;

Since mutex_unlock() is only a release, on arm64/weakly ordered archs
WRITE_ONCE(ctx->bpf_ops, NULL) can still reorder ahead of the unlock,
and READ_ONCE() won't order the rest of io_ring_ctx_free() after it.
Swapping those two to smp_store_release() / smp_load_acquire() should
make it airtight.

Happy to spin a v2 with that and re-test, or feel free to just take it
directly!

Thanks,
Pavee
