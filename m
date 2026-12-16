Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439510;
	b=dP6ERKGpxPqS66qNnYqs7Xd0opr08XEIrIJQ09evYfummpTrLaM1xqWNC2Jw9MCkAYPc
	 XAfAYQIsMKfY+2/+aA/bFbTyWbjoX8OrIRCKZP5N4aEFQV46Z4Y/DwNBrSU/sffmvwLPu
	 MqhI8+l8v30404sZhfXw7EZ53hZXoTDnzGS4LjmC42dYtXI930KXPaP00QlKa0IclBIXN
	 ypWMUOAyYvVnGtEniDRgq8zodPqsPHC4zwCn8jqwg7BOHFevmBKL4dlu2i9fl3ym99NRz
	 Mok2DnUvWbwmvAm/JM2/mA/cOTGrKVr5XskDIHu3Go0NSCc33QRiybC2iGhH1W7Vy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439510;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=5he5HdJ3l8r4vfFve7ncP+Yh6GRz4tU8jKq0aN2MuRs=;
	b=oey+n3JhsW6I5657knhLl9YMaAjk+0KIK3ywA5hv5pCtJMQup/hhKcrV4J6KV5/3FDw2
	 eGJ2Tm4BzS6yaXcJY77hFfaME0V1fx0T9qk9BIuyJgztI3koCatLq7BEoLiO9Jm5xDsc+
	 GlftG8OQG7Xj2nDf+6eFafZZnVDoSAN8mLjmxA9ezc1Mfn5txkmSQmfP/+4w6GOKnB/Qp
	 cWXzUv87lVzkYKCJgu17SolOT5KRG23iks1ryUvEpyFXLSuQQN+j4l8HKKrjdPqE0HVO0
	 0Q5adgG0g3YwCW3P52LY/MA/EF11cgFiO0FmVqG4RseCfDpkJiyxwdJycIuBzNNL95Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0OytHE9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B936606A326
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0OytHE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 296A71F0156B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:45:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797439510;
	bh=5he5HdJ3l8r4vfFve7ncP+Yh6GRz4tU8jKq0aN2MuRs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=R0OytHE9XMBIjSmtB9ys+ffb7w2r5DlyaS1sSnYO4A1ZgrAFac19v0Kz+m5uWo4io
	 mqQuLcZNwqW09Y+xsDpMZlulmFYD5JURB6DRU5xSXBE3NEiw7ppdyRsj9+lCYNQGEL
	 SecI82Kx3BVTUPJuhIzEw5DDAvY2Wopj6eZ+hfjft2fnjAUFWMMWwYJMR0pFUPMKMa
	 bpqlN4nZ+cznpgdVcHuYIt77UipwrDtuFIXKiSV1dLguLNYvzlbDggKA/t6wyHRwQm
	 raqN5wBDNjo19sc6i91VAhZFkICtcfxhqQQRkAKUBtt+rtacOPX9D4YLs6NC1l+au7
	 cmHMvsUgK4EtQ==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c521de65d01so201916066b.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:45:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGoOSORAlknLBSpBJyKyS2wJUbg9nby4O2MqZzxJmhHLgq0l94U24JaBavcFJb0UPPgQaZaJ+DJ44178CE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtnefcnjocElb67MhYANcmixSLz7ZGduFn/RcMB+1LCu8Ub3TM
	g0xMDjre4Gpz/ybyPnw6i8lPpcWBOt3ZsDaM5nWdqeGQlaFthpw/TK2LFiCjbgY4pgsjMJulxpq
	Tbk5NzNvZrKfhbqBltSfI4bkmT5+ZjBQ=
X-Received: by 2002:a17:907:9620:b0:c46:7645:861 with SMTP id
 a640c23a62f3a-c566e264edbmr308122566b.7.1797439509065; Wed, 16 Dec 2026
 08:45:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <ayIjmOQFqxfKdU8x@google.com>
In-Reply-To: <ayIjmOQFqxfKdU8x@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 08:44:56 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
X-Gm-Features: Aa3M54o9jFQJIhISb2hkbaM-MbzVmDfNy35Wd_3_fTELRFjXtiXqCXNoru-MdcU
Message-ID: <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Folks, I'm traveling next few weeks so don't expect much from me
> in 2026.

No worries, I expect people to be busy around this time.

> [..]
> > On an uncontended single process with 16 interleaved size classes,
> > sorting adds +8.5% overhead, trading part of the single-process batched
> > zspage freeing gain for the multi-process contention wins above.
>
> That's painful :)

The previous patch adds a 25-29% improvement for the single-process
case, and this one takes away 8.5% of that to improve the
multi-process case further. I don't think it's a big deal. Anyway,
Hongfeng is trying to collect more data about this.
