Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366665;
	b=wbtMqJVlQes5DwhHPGmnctGorDQb1ZVJCpRAHzRoLVmgkaHO5u00nTKb/tTg+q+XADAY
	 sHya4Ljp8xzM/nzziCRSNNqR2cW3LgpFn6yZHIjtFD/5wh1PhgB15WnJ7Kz6PWQny8ANj
	 u/sjOncQmy64RnrQBegaiHXJlzXx9lUvNNiCwUKv2tpZZSR90aszq9aLuRnOaawRmteDc
	 XX23NV8exj5OxvSOTO+lkzZi7BTjQScBCMhLRkz5hY4AkhiyEvCV2PCwnR6e9A+w2LrRv
	 t9eKxvrDb2NKdxv00YZSZqVpWgWfMZy6JIId6yOefWArdlXPTMmhbX/adyo+FOvUNbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366665;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mBV67Z6ehc2REtV4FCuNXMhCDzS9CeFHXaGL9ybT4GI=;
	b=BGXm2uzEPyrrZhnTlLtJezA6slgp5dbK0OF3XJw4/NDH6pnePE/8373g2zEvsc35wtx7
	 gtCjuMxE24SbDNcFRlHXHmWSr1cPGSql4GN9TgNNTXw8gbNXgKwQ7F55KoVRc8KIfn1mB
	 seumGFluX+x7jhUtb7BCkUpKybd0QY/+tIwHZz8BwVTJtfSR0EJXQhV1wIxeUF4ziBkQO
	 8BzppZValVgv6ASoDO+Ohd4mZ3cTqwSFt+Me2nQHYJ+fGvkgTwgPJkLhZzHpmpCO53jOn
	 WQPKDLzHTL+JbRmkzVRi8PODrOoVewzNo9PRSLGhe5wwh/eQwJft54ea34QEIxk5aGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoTWgzby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61D41606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:31:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoTWgzby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341BA1F01566
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 20:31:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366665;
	bh=mBV67Z6ehc2REtV4FCuNXMhCDzS9CeFHXaGL9ybT4GI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BoTWgzbyO3XpjlZ+FYzN0/n/E6SKeJJzJi4VrD+pfLkwfLHdDdf/lUIyKKc3VfwsH
	 ifbNOZqK6rWu9hNJeyEjFqjE3Vm2F1xLlks6Hc5WfQL/LD0a4iWhRrlKIq7XBJtfBc
	 Kc/SPckuQfLzjiE+QXX386E/j8m7+v2w6cb3W0PpqleMn6bkr9DQtPVIsFQI6iI29w
	 bL6SJJ2rVuN03BtnA0Dma2G8KNoEninSsepLLgG4WMWF9zHNQlY2NVVMcdHW2c0Aey
	 1b2ZABZGaxTNei63pGX0ySdu+rZoaUkxo1Bi8sD2RViflTJtdFHzvnKwb9cU70RGoM
	 sAZFSAUM4w2yQ==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55abbe80d3so41752566b.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:31:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFONM9MpyRlBDiERinZEZDJ+CzJrxZjD9+86tM51xsTUa8ojFdnwTEzhRWgB/XrFfltzlUefKEkz1X45og=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeMdlzGxHtpoPOqsudwEtL5+JUj6GsYvNoJtpZX3H7lQwzRcb7
	enu2Now3XrDle2U3DZX0tZRa3NzUgCTPh7FS0T3g1uw9cNZ8MASHSE5OG2WGl0ChwS5aTErunLn
	7VO3oP42Kp6ZcJbupsV2/EXD9tMqfTOE=
X-Received: by 2002:a17:907:72d4:b0:c52:1b7a:5e5a with SMTP id
 a640c23a62f3a-c566e264ec3mr74056066b.5.1797366664117; Tue, 15 Dec 2026
 12:31:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
 <CAO9r8zP77ff9HRTCQw=n-Va=VhVK+2HsMGA=ZZ8-MeWN-tvsFw@mail.gmail.com> <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
In-Reply-To: <CACpmpoeM0rzM4afEoJJAHdyuR6hZYzZtUASdSnVR8AvqcA3L0w@mail.gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 12:30:51 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
X-Gm-Features: Aa3M54qUeVPSGEESNe_wmma6RTZ_zCt36zxa60kr_NgBTfK1k40UPbvPbjijto4
Message-ID: <CAO9r8zPvOOobA-t3WRKTqi2oa=LAusUrShm5OuM5HUg-45cPNA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, nphamcs@gmail.com, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 12:24=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
> On Tue, Dec 15, 2026 at 11:26=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> w=
rote:
> >
> > On Tue, Dec 15, 2026 at 12:42=E2=80=AFAM Kanchana P. Sridhar
> > <kanchanapsridhar2026@gmail.com> wrote:
> > >
> > >
> > > v7: Batched zswap_store() framework with compression batching
> > > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > In case it wasn't clear, my NACK still stands, and will remain
> > standing until the feedback I have given in previous versions is
> > properly addressed. Sending a new version after a NACK without a
> > response or any attempt to actually address it is.. a choice.
>
> Hi Yosry,
>
> I have addressed all your comments, and Sashiko's. Please see the
> "Changes since v6" section of v7. I have posted incremental data on
> patches 3, 4, and 10 to clearly quantify the gains with the Silesia
> dataset, where there is no ambiguity wrt zsmalloc page locality
> because Silesia is an industry standard compression dataset.
>
> I realize you have objected to zswap_compress() batching that I have
> included in the latter half of v7. However, I urge you to take a look
> at incremental data on batch compression gains in zswap_store()
> latency posted in patch 10 and reconsider.
>
> I hope we can agree that the data should guide your decision on Ack/Nack.
>
> Thanks for providing the folio_memcg_zswap_writeback_enabled() API.
> Based on Sashiko's suggestions, some of your other feedback was either
> directly addressed, or covered/obviated by the v7 changes.
>
> Benchmarking data:
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>     usemem30 with Silesia, ZSTD, PMD folios, 100% over-commit
>                 Average across 10 iterations
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>                     mm-unstable            p3           p4
> p6          p10    Gain
>                      12-12-2026
>                   v7
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  Workload metrics:
>  -----------------
>  Sys time (sec)       3,737.9983   3,725.2198   3,731.5372
> 3,710.4901   3,698.1512   -1.07%
>  CoV Sys time              0.85%        0.85%        0.63%
> 0.69%        0.67%
>  Throughput (KB/s)        63,311       63,329       63,260
> 63,705       63,815   +0.80%
>  CoV Throughput            0.99%        0.88%        0.71%
> 0.86%        0.80%

The throughput improvement is within the noise, and the sys time
reduction is barely beyond the noise. Please drop compression batching
from the series. We can always revisit later, I really do not
understand the logic behind insisting on keeping the changes together.

Same goes for other parts of the series that I mentioned dropping
before, like the tree manipulation refactoring.
