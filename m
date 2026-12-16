Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797400649;
	b=qN7VaxfoV9YeYmmZKRK5R+vq/cEEQdkh7VmTYeH+/FFnGt2zMF4HmQ1da9XuRLTEU0h5
	 JcAdq9LGx32gILIiUAPREmz00TXnJlSEZvAhcDf0zbaD/6v/KpQhIX4GzZzLr7gvFCBB8
	 I+1YRKVolUYKBJ0Olyw7+Pdn4rlCOt/oY03aN49Nm2mnZ0qLOYaQVcdJy39/gIHwgHHfx
	 ep176P5Nob9803d1ZT6suvE4QPf2W1shNJVrlaqwXh8XsDnL5IhN+sJ9+prKyLTZrsP2Z
	 ysZsYynGw5Hs+MBfAWEtbfC6mSQcaxU6PaU64jqwstWGfW3rUT7sjIJJXqzkBy8XCCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rUDGzQUduRBfkc4eob/86P/6/ebqiUNCHluVhvkpbNI=;
	b=aVUyk6ibjOJgqbau1OVUsv72DiPrDy2Ymb7pHXnyBgRqv6p7klmnw+eLBBr8IofcyYk9
	 TK84a3MYs9Vo6eHx61kGVfIK4FumCP1rjOvT93ZfcQxSHrFVA24tcAehXgAQAIlV85Cfv
	 1gugSBgXSA6j64RgOxChP8aCT/vVoi9tKmGBjBjCHb+cEVHG1lMxshkDrCQiTp/OBw/sl
	 3KkYK0IMHLIi7hofC9tNJOXAemfxot8d5gcm+TZmzxEUSFd7VhPaHGC2whO/uQFq4TK7f
	 hsWbtB6ovh81yqmPBq4AXx0Zcf45a1VnKeQL0UDSnmyjuql2iAFaODgFHwxiTx/HIiQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bBHg3loi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7994A606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:57:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7994A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bBHg3loi
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-54492d8a988so124661cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:57:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797400648; cv=none;
        d=google.com; s=arc-20260327;
        b=fcm/Ip6V+NIgWBh1tSiVsHqzZSMyJSgYEgs4iAsLW2bBA7jr7XdqEJcP9jGfimuGH1
         1W5rLKAiHH55WBWwQUzcbFfxDSoZIty91UnImHE8wo0zRB0B2a7o+2Rrj++9RLHfjcZo
         FHNQQo9eQjaV1G2wrPn4ts/U4r+xk2HmTFD67Ah8Klbg9p+zIAyprQylMJjOHRbtVN+T
         WpHecjS9MM3vKXLHieUrnjF4zWbP8PDM1IwrYBUWAjaiCTOcsz9FCNBDC6MJVipqH3hb
         xAe2Tfg2bPsK6e6ZVi0K4L1vUlRC3be8cuiCdyxSk5XK/NvEYznIb6Km0tVAcrTkqdjp
         jT+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rUDGzQUduRBfkc4eob/86P/6/ebqiUNCHluVhvkpbNI=;
        fh=p/1lopnIdwzIvxH9WavEwdkDqlTlDojtgYuKb5gUEmo=;
        b=YjIB+5FCisQ8ywaSd6hZ7NH2FBPSQHY7luiMN3nm2G4My58nOcFex/omBcqfTLN+q6
         Nd2y/R+PE/NNkJ/x+LV/2+Y6ZjtBFVghiZAFGSK+psCAefcXhdA7pTQxLoRV+Es74TwC
         c2wFke8fGUmcIBxFBxgAi3KVy6r777GHSeYVJ6IQoaTlMfHbhknMQ3nS6W7oH6idb3Vx
         FjXy4yT+9Uf30wtInaEzJ9TfCZxV3UEAHYhKoD5YbNZbw4vrfx9s8JWULNgBL+BXcESX
         RyR5z2eGAhbpSm5RB6vH2LOSJHhjLGgSQJzEjw3E/ZL5SRAYdf01Ze2gsmff5lBfQAfv
         v/kQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797400648; x=1798005448; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rUDGzQUduRBfkc4eob/86P/6/ebqiUNCHluVhvkpbNI=;
        b=bBHg3loi3KTUq44hgc9FN1z55ch2AUMojya2mHL/LMGfiHtFQl0gXP00spi1HhQqDx
         PMQENlPR93X0b4e9ugx0v2p2VyvcI2UuBbxhugLAisg+BoQseDmF+LWeD3LaxNPXyNse
         VKBkvhCEJaK+yIpbf4EP4huqLO411oCiuuBWic3cU48MTYFK1NU5td/n61ckXV4TCK9V
         RfEP6NDtiny5gH3+InyWmbw0DLrOFS57zmMGD/rKLIG9KnLiQVn8qVdn4NFzcahPoDBr
         FCgCnkO9w8WwS82BHOctie1CXURCqXYOQOsS6NrvZYGAbKiMbP3M274ksSiFdJaoCPpc
         dSDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400648; x=1798005448;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUDGzQUduRBfkc4eob/86P/6/ebqiUNCHluVhvkpbNI=;
        b=0ZgdwMWkJbtLvSosYj1i3rCiz8GoioZ/ZUz1jSciXg359AI5mFRKpDPtVQ6ShEZHuP
         J07tH7YY7RM2/2AjQHHns8D9Psdgk8I9lDkwDJGHLrwHOlMdlxbMEk0TdtWuwpKwITJo
         F71c5vB7/Af45Dy4tukMOj0yqzm48MzCPZZrIkaQHxzlYnThG29z5YwCTQ1WNUT5/m/e
         WlqFQ2eWNkzPS01ClXq9H+ZWtOyH1aL6Utx6tclzTUOBdJCKGKxPZ8LGEGbY3SC2dSJP
         XrFTPp316posqynYtNUiXh8XvPbhcaCS/JdWGg7OBqG9NIcYFzLFuBgCBhuHCqfC0VfK
         6fzQ==
X-Forwarded-Encrypted: i=1; AL+hErG+PE1bfNJwj3GZWyiP3UAFI+bYMDIm14MMj06zu4Ok0dkyw3i7Xg0Lo0f2JnMrK/6TahSXPYTB6gfOCGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcuqzj58Nxv2GTUPNA+1nv3phIybqPi5/kw+DqaJ3OQF+Kwt0b
	+bkhH21qGC13KMxuju4ox8fCesesotfxptzMptEThn6T5xuY5tj0WSq2ci2kLmiYgs8PUSYyTwL
	rCZph7RUPyhZ9Y/xdcX4h+a8F9i4E3ug07w7tv8xB
X-Gm-Gg: AZFdTZfFCNMgL0sHqLGKNgstIJzBgOq4UdwP7pL6cLpILtK/NKZQ9OQy11PGZqxt90G
	Z4VmW886mVzLtNpS1e8WX6zQb29I/kBJBKT6v5zdD9CoIHUDgij6gy0EPdz9P+jvCBtceNSL6Vr
	zBx1dUZzIFNv7loOOJnQSHu6ZQGtXiAGkUl8bdbDFrrv69hwmRjhlTo1BKlA9vz8wg/cbS7m7XX
	Lb8FHyHQKD9GYWfYHhlMVV4n27hMyhbDn4IP5AFU2elD/aO4hPf6Eh8KnWpg+EdddYpZreAbOHk
	GDBIMKdOR+X+ckp/9GfTceNrEwyAVXpKjpdahSQfOh+Sdxb65BXxqVZjHAPAzjNCkdT1QEVluF1
	y8rHTv0ZCGfXh+WuHtiPGPPDRAIntA7NHTOzxiZ4MNSMk82J4hHXznnzGLLVIVIqoRg9vjjUjWJ
	Lbv9M=
X-Received: by 2002:a05:622a:1f12:b0:55e:369e:5cdb with SMTP id
 d75a77b69052e-5603e371574mr7360991cf.16.1797400647731; Tue, 15 Dec 2026
 21:57:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214182919.602130-1-irogers@google.com> <20261214182919.602130-14-irogers@google.com>
 <CA+w=M=Qypn3dR_8CbeNpVZdDgDpBBpvxtyPuTJTL4-Sxfpx1zg@mail.gmail.com>
In-Reply-To: <CA+w=M=Qypn3dR_8CbeNpVZdDgDpBBpvxtyPuTJTL4-Sxfpx1zg@mail.gmail.com>
From: Ian Rogers <irogers@google.com>
Date: Tue, 15 Dec 2026 21:57:16 -0800
X-Gm-Features: Aa3M54pTSElndQGv5R06XCz3gUbBLa-OSNGq64j0Fz2xYGV-3jbfmLef4SuPX5E
Message-ID: <CAP-5=fUyDvJtZ4FVum-d=zPm2TwVypYb-KueSV6kiT_jWOtckw@mail.gmail.com>
Subject: Re: [PATCH v13 13/15] perf symbol: Cache and validate symtab file
 when loading lazy names
To: Alireza Haghdoost <haghdoost@uber.com>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, James Clark <james.clark@linaro.org>, 
	linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:50=E2=80=AFAM Alireza Haghdoost <haghdoost@uber.=
com> wrote:
>
> Hi Ian,
>
> On Mon, Dec 14, 2026 at 10:29 AM Ian Rogers wrote:
> > dso__load_symbol_names() previously rebuilt the path via
> > dso__get_filename() and called open(filename, O_RDONLY | O_CLOEXEC) on
> > every lazy symbol lookup without verifying that the reopened file still
> > matched the ELF binary opened by symsrc__init().
>
> Thanks for v13 and for dropping lazy-by-default. I ran the perf script
> workload on the 338 MiB binary again, since you asked about the pread64
> count. Here are base, v13, and Namhyung's v4 DSO data cache series [1],
> all with --lazy-load-symbols:
>
>                     base         v13          Namhyung v4
>   time              1.9-2.2 s    0.78 s       2.0-2.2 s
>   max RSS           182 MiB      170 MiB      182 MiB
>   openat            1,223        3,686        52
>   pread64           891,775      2,444        891,182
>
> Output is identical across all three and matches eager. Eager RSS is
> unchanged at 332 MiB.
>
> The big win is 14/15. Nearly all of those preads came from the alias
> pass. Keeping duplicate exported symbols lazy while reading the
> remaining aliases from the in-memory string tables fixes that and
> drops RSS by 12 MiB.
>
> On this workload, though, openat triples from 1,223 to 3,686. 14/15
> keeps more exported symbols lazy, so more distinct symbols trigger
> lazy lookups. 13/15 doubles the opens per lookup: an O_PATH open
> followed by a /proc/self/fd reopen.
>
> 13/15 also rewrites the same function as Namhyung's 24/26 ("perf
> symbols: Use dso data cache in dso__load_symbol_names()"). His patch
> reads through the cached data fd instead of reopening, also avoiding
> repeated DEBUGLINK re-parsing. 13/15 does not apply on top of his v4.
> 14/15 conflicts with his 24/26 too, since 24/26 changed
> read_symbol_names() to take a read callback.
>
> In my opinion, the two series complement each other: his 24 removes
> the per-lookup opens and your 14 removes the alias-pass preads. Would
> it make sense to drop 13 (perhaps keeping the is_regular_file() chroot
> fix) and rebase 14 on his series? If you still want the FIFO/symlink
> check, the data cache open might be a good place for it, since it would
> run once per open and cover the other data cache users as well.
>
> I'd also second the procfs point raised earlier: without procfs
> mounted, the /proc/self/fd reopen fails and lazy names show up as
> [unknown]. Perhaps dso__can_reopen_symtab() could return false when
> procfs__mountpoint() is NULL, so perf falls back to eager loading.

Thanks for running the benchmarks and pointing out the openat
regression and conflict with Namhyung's DSO data cache series! In v14
I've dropped v13 Patch 13's per-lookup O_PATH + /proc/self/fd symtab
reopen caching (keeping only the standalone is_regular_file() chroot
fallback fix), and moved the lazy-
loading improvements ahead of shrinking so Namhyung can take them
first and rebase his DSO data cache series cleanly on top.

Thanks,
Ian

> [1] https://lore.kernel.org/linux-perf-users/20261214000421.407395-1-namh=
yung@kernel.org/
>
> Thanks
> Alireza
