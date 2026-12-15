Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362683;
	b=nfqdIPd2v1gbqS4zYYIhjoLRhfWGD29NDo32UfYN3YmIMK/w4Re5bnzUDv9B0crbx+2W
	 KaN47YJgRkyoupUZ9BM3klhCEqgh54cgUegLRA2D4lz1T/5GxUgnjaWczidRpCcetBdvH
	 Wrax+NSn9GXWiInBKuDeQHRw8i1zaQXmEOlQNH8ixAjJ1kKSDi3oKPO3DvKSEDQj+vxJ/
	 d0K47sPAqxajIFWcdglSArqGMZIuzq40owj138MKMB35uZ/jrPZ5ykMtQT+KHTsrb961h
	 30J4aUJXCbHhDBq3b7aYDw775Yz+aMXyDkCoEkFAzsSTLic+BT3kNZ5I6BAL2Zrh9gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362683;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+Ii1ohZ3jh6dFCpuxyEs39HIpJN7ndr+mhfsywEoOlg=;
	b=Gb1W1RBYMVEwGIrq1b/HL6mCuCcuasNAJYvQayatQbPD4KS86XE5ieo/SY7ORlZze7jg
	 Rpz4xaiqM9HM8KfmCvPih+S7XVKFwbE0OaL/CBxo9wUu6SnZrMdL3lMYSEWphYA/P6UbS
	 ELrtilBIEqn5tdoMx+hwoKF/UnEBbj+7FKdHqWaqfsfg2nNLXdyi1Xu8LPmgrgit2K+cA
	 yzM1NIx+ci3hVIns8e3ECgXymawWaWWtLzkccw9hc+FxgaW7H3ubUExD5/a5feoB7nNVI
	 J5ac055gqV1kwNQBt1t4tkfO8E+bjbq2OmWfWUGZV0Q9kfdi63uLVvsLhM1agtffcvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLi52uIs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D13606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WLi52uIs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6777F1F01569
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:24:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362683;
	bh=+Ii1ohZ3jh6dFCpuxyEs39HIpJN7ndr+mhfsywEoOlg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WLi52uIstU9XWL6SPIyE8x3MaYyyyOiMbMECLrS5JJAO2l07azla9Zp3+BX5aoiLP
	 g9BZyVhqotXr1Dyp5plZ2aD2TgcC2+mdy4JtxWjrUWnhtO/8l2bdv4MXd5shk9BMT7
	 DIqmwUJlVzVbCsAxCfY28rsxFXEY1jK01exdDGif80mqB10oPSWyzd6C5YgGhCg09U
	 EK8bEXdqfiCZ6dQfVhsqZZVuSBiILarr1EC/SXyruqt5GxftvF9kzWm88NFoy1zAKR
	 kP5OdFRjjezg9+zxI3DK0236+MXIJcWPOsBvPxvRYNax+BdI9mOkAphx9lbJS0lfl+
	 XnU2Xn8x5Rc1Q==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5235be7be9so183752466b.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:24:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFiVBgNvih9IMAd0sZcsXtorHwzGd2R5GihaSoyhQS231lLTxngZ//tmLIJA7g9xsrQHRoqhrk52Lr6NVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMPsiNtag1BaAQSXqy8v7vtPAxHNHoDG4Zh4zFY2F9I9yeTHgr
	Fl2UUFNWy44HM+z6WnIc9xtTyB5Sott5ZaB5Qpq/OrAStO+YKNfv+X7MHtyTGpPb6++XDscuVA5
	lKZZbf5maEIMiqhRlLvvglVhiZezh4MA=
X-Received: by 2002:a17:907:c641:10b0:c55:c939:6ddf with SMTP id
 a640c23a62f3a-c566e7588c5mr40865166b.40.1797362682387; Tue, 15 Dec 2026
 11:24:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120041906.5785-1-kanchanapsridhar2026@gmail.com>
 <CAKEwX=MLrDn55wmVKKba5=PcU+qFpkEbMmN2SjGTfTBiFKX8cw@mail.gmail.com>
 <awXr6iHBR54wBB05@google.com> <179732683649.64448.17440753114125554794@gmail.com>
In-Reply-To: <179732683649.64448.17440753114125554794@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 15 Dec 2026 11:24:29 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
X-Gm-Features: Aa3M54oYZDo9CSl4BD5azqCThsc1l-RqQFaznKOjr5Gji1Zbg51UqPzGYAiIvrg
Message-ID: <CAO9r8zPz8oWBusGcEoKLNRDjYYxUV3RetrxgFXWtaTp1__i94w@mail.gmail.com>
Subject: Re: [PATCH v4 0/8] Batched zswap_store() framework with compression batching
To: Lian Wang <lianux.mm@gmail.com>
Cc: Nhat Pham <nphamcs@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 1:28=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi Yosry,
>
> On Tue, Nov 24, 2026 at 08:29:33PM +0000, Yosry Ahmed wrote:
> > [...] I confirmed this by a hacky patch to shard the class lock
> > into 32 locks, which caused the same usemem improvements [...]
>
> I saw a similar bottleneck in zsmalloc with a single zram device.
> What stood out was how much the page contents mattered. Depending on
> the workload, many workers could end up contending for the same
> class->lock during reclaim or when faulting pages back in.
>
> In one controlled test with zstd and 32 memcgs, most objects landed
> in the 288-byte class. Splitting that class four ways roughly doubled
> refault throughput. Splitting the 32-byte class instead had little
> effect. With a mix of object sizes, the gains were much less
> consistent.
>
> Sandboxes running similar workloads on a shared zram device might
> also put most of the pressure on one class lock. I haven't verified
> that in production yet.

It would be interesting to see how real data from production workloads
is disturbed across classes.

FWIW, I have an RFC series that batches zsmalloc class->lock on the
freeing path, it won't help refaults but it is attacking the
class->lock from a different angle.

>
> I've also been working on the swap queue series with guidance from
> Kairui Song and Chris Li. In my tests with the series, spreading
> swap writes across four zram devices reduced lock contention and
> improved reclaim throughput. Within each pool, though, a single hot
> class can still become a bottleneck.

I am honestly not a fan of alleviating kernel lock contention in
userspace. Userspace cannot control things like fragmentation among
the different devices here for example. I think lock contention should
be addressed in the kernel.

> For the single-device case, I'm exploring selective sharding. The
> idea is to measure contention per size class, leave lightly contended
> classes alone, and choose the number of shards for each hot class
> based on how much contention we see. That could improve throughput
> while keeping metadata overhead down and limiting the number of
> partially filled zspages.

Do you mean collect the data statically, or dynamically shard classes
at runtime? I assume the latter and that sounds interesting, and
eliminate the need to batch class->lock critical sections as I have
done in the RFC. However, sharding classes like that will often come
with fragmentation so we need to take that into consideration. Could
be the case that it's not a concern in practice.

> I'm still working on an RFC and would appreciate feedback on whether
> this seems like a reasonable trade-off.

Sergey would provide better feedback for sure, but I think generally
there is a theme of class->lock contention in zsmalloc and I think we
need to find an approach to address it in the kernel. I would honestly
start by looking into the current locking schemes and if they can be
changed or optimized to get similar results without sharding. But it
could very well be the case that sharding is the way to go here.
