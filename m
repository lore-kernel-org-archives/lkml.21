Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274379;
	b=dVfOLy8LFbuD3swHFx+OLuEjU596wV3hvakyt2HBAkApevcUxuNy4WA+xXKV8xdQg83l
	 Csd4Dr1mc4fdnFG+Ykw0In239zuThVLK90TK0BsB/YsJ9F97QK+N+c9ykuBaIeIzEKfCs
	 oJsTeG8PfwYeRNAGJiS0gnf8JY7wjF7JlcTVus77No4RfBUjnqYwXin8Qmnc9+XJkdaIg
	 oxG4Umgem+fy4ZDjeDPA44vgoSKsvhLDMCQEdNcoPUlB/VejRjRHKYaH4lkLjIYRXttjV
	 /W5STH0Bb71ptFkhMF0DrOkmlS/PtzWFeHtHO5hIIyIb2PiqpsQpsUVz3p7zCgLQcWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
	b=ccWOf8Jtv4ZdHEEUlahXK6p3Ntg+TB4gcKna2WFVLOD/X13G6gA7hktYZjECkclGiCdU
	 2lAw5iONl8Dqujo7qy6uMbyGxHmJ0qcsFSapoucgrzL02HtWWHie+l5LEAmU5KfNpUw8X
	 WJX8viQU+vyAywJ3c6iG8AcWgZWQcBb2u+PbhUqNgQZA0MMtZeK73+75oS87lbx3rjokc
	 dDNJGuI+y+6q3H2QibV5p+/J1G76GXErG3pjlWQuVS6X+0OgksXeh4gsoPqHLM6tHivef
	 6XgZ2mJagK3xlaYDfkbN1YhKL19zcxPSvop9XOHzeseosaM25XcsoPfbJq2LCI1CUkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OA5RUaTC;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A716606A324
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:52:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A716606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=OA5RUaTC
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c559930c761so517391366b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:52:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797274377; x=1797879177; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=OA5RUaTC6+CMmFA1mucdxkqdgvSQCdBginqybFlts4KQzuGvpwLtpJU0chp12famM9
         ti1N5XXNfvnsDrwddilOmB7CXRxUDvn9ZpIK/sQMQu8qj8CJY3OPHbXpm9NUYWb9m/T7
         e+n9NVn8ATV79Uyz8Tdt6GBQo+cz2sqRMxv3c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274377; x=1797879177;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wgbGu5oLbk7ijOiXn0oZFE7R5q/ZEiWC2ywU9tz5CE=;
        b=MQAwhuALYEozwJ+CloYra+3O9aedz+TZ6gtbVs1Gu1RVwDydnhmFvT16bNhb+tRIfo
         w2tA1INkXW2Q5SkN0dOlt6SCIyiqoIyQOiD8LTHrDzPP0bBIYjhPpLEw904jp0vUZI+F
         CDVbi/puvNUnCu2WPBV3i0cE7Ds5dfK3QbW2QUZliPl6+Ab7lNbla2BYiT1wHQTHIlAX
         NJdZe3Di+CIjPnyBygfYT8pC9IpNAV9EK0FUcHe+Tkpxm2Km4O2XjG87ifqHh/dmLovq
         oIO5SeJI6bUIAyaFgHHFdg2uyqHEjAFyTpt1l7BanazE6B2c/ODCm9HcXa+U0lK1bFIV
         rtLA==
X-Forwarded-Encrypted: i=1; AL+hErG5af+QVh/CkZuHCinl3jzSHgN5Q1P2CRNnianSfWT/c+/bsxt1lBgh6GDnVgiZUx0UmDDG3lBdLtNTOFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3wyyLxeXNfzWPfJ33aVLfdGqJ1r0Ewk92zxmLHQOXbsRhyFxE
	cT1YNKXKV7h0zzVNlTZNL05PCpjecIkMdAwF1zC+ILCnNwM3S1okSnLx4+qWWwwlWueVmbfA8e0
	5qb0MvIo=
X-Gm-Gg: AZFdTZfmf7UxNxIvQujhqLA3y4BR9zXJgVeVJUBd57f30ghO1rDbtd+9yWdrPysdLNm
	6pLmQUWbiL76j5fngpA4DlbHjNqHic6L5ZTp4p3diEJTnFzU9sty8RAS2Pxpr9EmhZFBK9lQz8X
	UEU81O5NrEdkCPoXOO0B6l5bQlRVTaQdEu7Y2FfclL+a4VjtqvA50UeTqPRsxk8B8tGD1RAx5hb
	XSt0K7p3sR8tMHoZwkH3N9rrbGwK74CBeu5tuETiRbyZRaH7L/Y1C/DgYlOx2d78hU/ofMhTpCw
	wfp6rEtG6zHEh3JU7/hniuiH5tVlZcNrhKXUB7PVWO/5WK7gOzuoJ4kDCqcdjXIzMjAeNk1y9ZM
	HCH2STpbpWqUCT9l89jajmRtEQvjGYwax1vZsyVgIk76B/3esIYFT3B7uNJbw6gkie7c2iv4eQP
	3XLjWHl4ceZx17P+88lUMg8Tg2Hn2pMM2VZ01VoRvUK8IbTcY2IlRZnlunciB2dDxUQY0ZVC+Ce
	zjEjtUJ9iTDaj1ifo1P349Dao2j1BBXQEVobLwtsaS3AwcYH1m6tr6GdR8Dz9T40VRES0Coli3f
	NjLfMl4H2cYzb7pX0GZ7qjnP39sNhLzxphBHPRPh0nJJY+FEuYCCfTsY14MVbRP19K6tzaGHf4Y
	Hj3Q=
X-Received: by 2002:a17:907:7d1b:b0:c55:b557:5c33 with SMTP id a640c23a62f3a-c55f39ad1eamr500794866b.48.1797274376920;
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com. [209.85.218.51])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3d36sm209461966b.34.2026.12.14.10.52.56
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:52:56 -0800 (PST)
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c559930c761so517387766b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:52:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG6M/wyisVECLUFZuINWMwaQLLisHeCez1aFof7+roCrvFpUN8rx1jyvU49vaCb9fPxoyyZSm3M03GHj/Y=@vger.kernel.org
X-Received: by 2002:a17:907:c490:b0:c51:ab6:1c73 with SMTP id
 a640c23a62f3a-c55f384cea9mr466715266b.23.1797274376076; Mon, 14 Dec 2026
 10:52:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
In-Reply-To: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 14 Dec 2026 10:52:39 -0800
X-Gmail-Original-Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
X-Gm-Features: Aa3M54rod09SwOamxAWp4bzvJZxeybNbDfk6rOZy_4JsSLVgURuXPOSHPsjFtSA
Message-ID: <CAHk-=wiQFc7A=Eyzr0Ua82mPoDkdvh=j_PwbXp1dy+45NpUixg@mail.gmail.com>
Subject: Re: [PATCH RFC 00/10] lockdep: don't allow page faults under marked locks
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Josef Bacik <josef@toxicpanda.com>, Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, 
	linux-rt-devel@lists.linux.dev, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 at 10:39, Christian Brauner <brauner@kernel.org> wrote:
>
> I'm not attached to how we solve this. This was the most obvious
> approach to me but I'm not a lockdep expert. So guidance welcome.

Honestly, I'd prefer something that works on a source code level
rather than with lockdep.

Don't get me wrong - lockdep has been an integral part to getting our
lock ordering working at all, but at the same time the whole "test at
runtime" has always been a source of serious holes in the coverage
because it only gets those common paths that actually get test
coverage.

So it would be really nice to have some *static* checks that don't
depend on particular hardware or configurations.

The whole "lockdep didn't know about X" is just one random example of
that kind of lack of coverage.

I wonder if we could have our automated friend simply build a full map
of "this functions XYZZY calls functions A, B and C while holdsing
locks X, Y and Z", and then just generate a complete lock map across
all architectures (and all drivers).

And then statically see "look, function Q  does a user access, and it
was called from P -> R, and P took lock X which you should *not* be
holding over a user access".

It wouldn't have to cover all locks - you wanted to mark the
particular locks you wanted checked anyway.

Hmm? Wouldn't it be nice to also catch those random ioctl calls that
nobody actually tests because they are special cases that are only
used for some odd thing that isn't run on the test servers?

              Linus
