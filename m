Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797534733;
	b=lB4ZIoeCeJVlNSygEgAoWHSrumoTHV3EXWO7AUm3X6GKA9EEyy61Lb2Nnf3FOlcxb2Ox
	 98/LpSkoJI3xR+rXgIKntmH2JbSB+lxV6QPKLrJ2ug0BOAR+OmcNZyX3IoSCRrA2Vn+pf
	 2hZbXZO9vI6AcH8vqUoxcEtoX3u+psxUJiKtAjVL9p9JYWByLVkXYe8k8UVm7zsy8FZY3
	 PCshpqwKMqqGbMEvYlTkwWuPbNb3cTOy5wawJ2iwEKGSJ7TJjY1W7VqAVVlGajSvGBetM
	 U4gHPXbbJDP+9HBYgsMbmWOyyFLoMWIRuXVZw1AyBqbk/04ubgs9Nz2dJfAHhMmkZdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
	b=FxLlWE/OkGUo+UbNM/x9lQd6S+/mx/QIxQDFd3pK92eOklmDo5UjRRfNdDp3B28VGq8o
	 u0+U5ZtIsjtY7P0pI5M8+9QMwjfTZI9abYvtftb7xx148iEQhQhqiaTgtNNscM0T0O7Kd
	 2nEQOkK8fOOvqZWsgy/+N214RST+m2F8kAhQRAHa0MfIdDe5Mue7Xz01ZorQNptJ8v/bC
	 ThtgQgsK0G7I/uNax9d0aU5YGOV+SsrVThRt/I16DKodKhW0lXYlr8kD7efYKPXH7zjN5
	 vLQXghUHwRDhM0FXNAQJCcbMChk5ZgChjRnxtIzvCrXSuId0D8YzNYcjmAekimAbQKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZenqBwC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E90606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E90606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mZenqBwC
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1413791a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:12:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797534731; cv=none;
        d=google.com; s=arc-20260327;
        b=jXP1zNV3D+/I1GHmegIGdPZoR1YK9guyblYfpHaurN3qYxyNwZ6GkjCDWgNpvj/4/c
         3tQYTtWe8CLJuzitHkLY+2stRFoUTg6nmUcnOzwc3/PaA3vbed2uls3l7TzGgZaqvI2g
         YqJD4a3nb4y6fU70R/Je2FWcn/+ZR8vNA17D1HkU0yI8xwd9ZhmiAk1Vo0ub4jzYKtid
         0B+xrIUY07D7LriJICoqQin5JGxfnjcl4rCKxjI3VQhhF3lT1KndoF1g2P2BGwyFqlKM
         geHX+smgj9hChQPxb8kijE7ZmmCGJH404XLjiUjwemsdIlJz8ihadiCbqG0MlE72Mtnn
         /T8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        fh=/8G1ApdTjXYLipm2O/6ERx55GGafBMd3mdxBrbAblK8=;
        b=Pkd7n01hdN+0XrWXbvYiYTVbzjh6BcNkyDUrvD04xtOoj0FZhOQGqJHBvGQg6Vv1kk
         HTEAGHEzzvsD/5hXh63JbLDuo0cwBHXG+PIW+ViiFXFvG1MKJbYGhM0fA6ZkW1sonuOe
         R46i4ye/laQz12iBmD8aCeVSpQbdw40sthpvwB2279+gqN8ofvUta0wI9XVAjza6IGhG
         hXNHESdSiavdi4Z8sEAsCO/tPfSsVImFmAKowX5kkR+EoCT9MOL+1I/I3PLFGnRYhphV
         kseD5fTLvtH8EbKyF4LKobSMbSzQj7FpxMnA6n/YT+cAoNPmKYHaaM2NafzIjCAIrUEk
         wOog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534731; x=1798139531; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        b=mZenqBwC745PtbD4fhTXSRoqXtA6Jqu1L1i0bJ6z7TfgZpz4+RZNPgajzh8YzDyRbL
         fTuz2ChuBY2gOEaKkAwClH6Sd4CnPrWcgwjeC940aYoQKWDK9MGF1eAaSiiS2epiChxr
         FIJ/PbMQzaGTH6kifnGBwu5RtULYPqHFvThQR7BA9tvV/mTn0HmntbIJjnpM9+vZ5fVL
         KVVPHwRBeKSLo2oRH6Kw8G27ehROlYY2SOm4yZPaEirz71gO/NgrdAzjAFET0OCs4hGs
         X2SvHNxptooDUqh6jAUnz4eHuy6TSc2EKXuXg59qIGxqfJJ5ELDTBwSdkEo4yFdSFM0y
         BenA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534731; x=1798139531;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+7hrE1w4viAN4tyzJHQZKHx/iyZWYDnYjfLaACvIFck=;
        b=OsGPN9MTfBnh5RP018EccNt5xRSaPjYB/gysxG8fqQXYaTwAL6EUs1vmzg2a/8N0HT
         vmxC7/yw+8D/KWHsbk9L7eisAzXZUie0Fb3fd9BwiDlo5svkg5Dco0M0U23oPoGjaA4D
         wksWTeqSDLdPpXcnEv7BXNQHhm0AnJraDqPlPtQzHSiLQ0erVaKigECLnJxaYfdY4TI+
         JJttXGT7+OGDnov6eIMzlsgDk4Qt5jNeLhEKSPQunMfXSnxGKogGoudLc6pHM8p/zwra
         EiFvTj1PP8vMGH44S1C4RdZ3352L/cUXRh4FIFYlwB5evlgbel/PdNX0VqAV3W2dZWg/
         1Gzw==
X-Forwarded-Encrypted: i=1; AL+hErGoN7SFATjKGHMGGYBkIpMwMJgpP+YnO9p8R1CAgxfiPZ58o/GAs4tXdZ7wM8tYpMvgMr2sca8Wn0ekifU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3yfuGg+TzNsNrfhM24/2j9vxwUf/FbBu1+HUAxl6H7wSZV2Vn
	+1NLS0fBZeYXYQ/PgdGgogBUQU5XHvmIvRGrTQOIbAA0tb4J1QDDpbZKB3qqGyKpiSkn8clCQpf
	volzC0ccVmh7TZXzQWQw/TuKVzhTcBP0=
X-Gm-Gg: AZFdTZdk1d7CVzhi+8/XIQbAxpJ8qEOJQmJnlEfUaAsjSn34/lD4UfAtpCwgdsu4jeB
	CfywqNIfLPf44DMwMmz4/kVoKRVwy0ePxifnSIqsp9jnE46V3Xl9cyW/qtvIEmQHfQxcy0i/99y
	uPTJVByUVvtaN26tAKfzHOvgc2BmQMd6EsTGQthZFvTCwRZk3yY4F9xqkh99mj5Fq865A/kJ8FU
	tOnxHYXn/SETl7T9gdurifMQeSG4nFeeY+i+SsFtkKI8sAdUwfIWfx1/NQr0JiNXJkW41tg0okg
	JlK17+CaE/rS3j2ltA1kfWTwdi6Opig2yCU+QLXDyGTae+ly614WltSEb2rKtbBh3BGneOV+a4p
	9ozpUPLb1iUa06Vl+i3+RyDpHY2JEmUfz1EmbcowLHeeIvcZgelOl37ih
X-Received: by 2002:a05:6402:1d4d:b0:6bb:3374:42c1 with SMTP id
 4fb4d7f45d1cf-6cb345d6987mr1850926a12.19.1797534731278; Thu, 17 Dec 2026
 11:12:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216165236.49641-1-technoboy85@gmail.com> <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
In-Reply-To: <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
From: Matteo Croce <technoboy85@gmail.com>
Date: Thu, 17 Dec 2026 20:11:34 +0100
X-Gm-Features: Aa3M54rs_b4Sc8DL4z86g4qJahXIYjxbKJr57TZBtnRfYW0C6FGyemWd16_HjWk
Message-ID: <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jens Axboe <axboe@kernel.dk>
Cc: Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno gio 17 dic 2026 alle ore 17:55 Jens Axboe <axboe@kernel.dk>
ha scritto:
>
> On 12/17/26 9:49 AM, Jan Kara wrote:
> > On Wed 16-12-26 17:52:36, Matteo Croce wrote:
> >> rw_verify_area() fails with -EINVAL any read or write where
> >> pos + count would exceed LLONG_MAX, even when pos itself is valid.
> >> Such a request should not fail: a read should return the bytes that
> >> are there up to the maximum offset, or 0 at end of file, and a write
> >> should write what fits and return a short count.
> >>
> >> This breaks ordinary programs that read a file up to an end at or near
> >> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
> >> the last block, where it should get a short read, and cat fails where
> >> it should get end of file:
> >>
> >>   $ truncate -s $((2**63 - 1)) hugefile
> >>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
> >>   dd: error reading 'hugefile': Invalid argument
> >>   1+0 records in
> >>   1+0 records out
> >>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
> >>
> >>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
> >>   cat: -: Invalid argument
> >
> > Err, guys, is there a *real* usecase for this? It's hard to imagine some
> > application just for fun accesses a file close to 2^64 boundary, has larger
> > length and expects things to work... I understand that theoretically things
> > should be working like what you write but IMHO it complicates the code for
> > no practical benefit and only opens avenue for bugs where the shortening
> > will surprise some other code in the kernel.
>
> Agree, I feel the same way. If we could fold it in with existing checks
> it'd be a lot better too, if it needs to happen. Also not convinced
> that's the case.
>
> --
> Jens Axboe

Hi Jan, Jens,

Fair question. The 2^63 file is only the simplest reproducer, the real
problem is with large counts, and it shows up with ordinary file sizes.

I hit this while experimenting with splice() in cat [1]. Like the
existing copy_file_range() code in cat, it passes a count of SSIZE_MAX
rounded down to 1 GiB (0x7FFFFFFFC0000000) and loops until splice()
returns 0. With off_in == NULL, splice() fails with EINVAL as soon as
the file position reaches 1 GiB, because pos + count then exceeds
LLONG_MAX:

  lseek(fd, 1 << 30, SEEK_SET);
  splice(fd, NULL, pipefd[1], NULL, 0x7FFFFFFFC0000000, 0) = -1 EINVAL

So piping any file bigger than 1 GiB fails, no huge file needed.

copy_file_range() with the very same count works, because
generic_copy_file_checks() already shortens the range. And short
counts are nothing new for callers: the VFS already shortens every
read and write to MAX_RW_COUNT.

That said, I agree v3 touches too much. For v4 I'd keep only the paths
where userspace actually hits this, read/readv, splice and sendfile,
and leave aio, io_uring, the write side and FOP_UNSIGNED_OFFSET out.
Jens, I can also try to fold the clamp into rw_verify_area() itself
so the callers don't grow extra checks. Would that be acceptable?

[1] https://github.com/teknoraver/coreutils/commit/2f424e60d29df6ba0e654bf0354e238ee5ec90d6

Thanks,
Matteo

-- 
per aspera ad upstream
