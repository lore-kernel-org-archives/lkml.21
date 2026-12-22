Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797956796;
	b=ArD/Bk2rrPk2obJ2XzQKpQG4k3V50b/zwy9Z/IAxOBM+BYgIoQmLFAZGx4pWdBjAwbL5
	 HmyyQLk49DC02xwY3sCUe9oYPbSJgUiVFB9UolNEkqSkRaumMWZgJd+rc44LGgtU5ppXi
	 0OUUG+JCKZAo07aLKzWkrqG84tHVx6GTNGqEXAbpkXFDIoH0x2HPCa+h90bf2g59hepaD
	 t4OPbWBudEeUL99PrczyXvELw4pLQQrczn/zgZfomrEVz8EBmlL+QthR01BMaOo0vX1sW
	 S1z92bQIUxtYbjc1KZeRjHd7HBLxn5kjFGp5wKdsJjzISMEaoxkLAoRscAaFbd7Mp6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797956796;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zx7Pfwp2/GdD9VkO+Jm8xi803RfMHbKlqYcRKw3tCus=;
	b=AtW2dylpmrb+v9ceAzqcbWJqONWGFJ7OPMPIq+uV/5tLNvVNT533G94ijDMpV3oW3i4U
	 KCg9OxM7AQYCEg25gpS3L4ILRXkAbJHBXnQj/x42eZye6TVZgG9WHOfeBEGKqI078Oacj
	 k5mR5LcHmV9KmGBQM288UCvFv1SDVicmr7ggJGCRalJpaRVW3wmVCsY3m6KoBZAGV9ju6
	 9wYj2Ehw3XQqIxZ3zd93ccveM/E1r01VOmmyKPx34A0BWErV+8G6Kc6R6GVcPE7QeJWG2
	 xUzyATfCUO0UW2eyFVmX1Rc/IO4HvbKmALNzxzYmpt/gubSxKyUoZutZg3CmD8HqIIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivltPyNf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE2A606A693
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ivltPyNf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091F51F000E7
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:26:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797956796;
	bh=Zx7Pfwp2/GdD9VkO+Jm8xi803RfMHbKlqYcRKw3tCus=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ivltPyNfSby34UrppAV+uwiZSsUwbcMn80H84+VQMSRfkEcRmwzo/gybvCglzxbxz
	 HHu2W81FvRHb94cc2bwPockD65M6if+pCGQpj5NJ2HSydURIBFAJa6yye8o9Kk5mNi
	 yeaNLgRj7decofUuI8GvkEfRP2sSIxTTg0txgAFzeQ1xjDkBaLVQzqAChFrSsxEstI
	 A8xZiFBPOisWDWjqHvnon9keOuGjYf5/DpRnan+ElRjcgICdnLY/th3/y+ii5xcJzF
	 BjrTv+TnRIMztj6zFJq7AM84GM61ftQ2F/ITqkJKckBK8+fk3GSuC3uWGG1PZecZLV
	 cCK9Kow12E9mA==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5678b92ac1so149769266b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:26:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF10izxxhfq4k27SGhbNr2Sux9KCjgZQvaZqmkUeXxmeFykKPXXrg8yZKO5l7JQd7rhhFf91bX9aEeUXqY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEC0R/k4/LUOjEmQQ2p2iNT6eoNrP/CTMpxy7hiFkkx49yvpu9I
	O7EVccs8Zv1ws3qsiSF9QlDswnVvC2GyOqd2hwMEXz76NYtXaueuO8X/gWAV0GORa4Pm7L9BYl4
	LH7cNYnVqPHGxf32XOQtD5DaZyuygEgY=
X-Received: by 2002:a17:907:7294:b0:c59:97f5:bfed with SMTP id
 a640c23a62f3a-c59ea816613mr178110866b.26.1797956794921; Tue, 22 Dec 2026
 08:26:34 -0800 (PST)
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
 <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com>
 <20261219080037.83640-1-lianux.mm@gmail.com> <20261219103917.15356-1-lianux.mm@gmail.com>
 <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
 <20261222023229.57936-2-lianux.mm@gmail.com> <20261222090743.24057-2-lianux.mm@gmail.com>
In-Reply-To: <20261222090743.24057-2-lianux.mm@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 22 Dec 2026 08:26:22 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNEeFuVBisH1qzcJk-cEUomGc4HeTV-aU7MKVE8bEuxSA@mail.gmail.com>
X-Gm-Features: Aa3M54qpstsMOShrNJ_j-JEAfU7BuADAOnaD4fkcKBo0yOG5RkupIWo-HchewBc
Message-ID: <CAO9r8zNEeFuVBisH1qzcJk-cEUomGc4HeTV-aU7MKVE8bEuxSA@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Lian Wang <lianux.mm@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, Minchan Kim <minchan@kernel.org>, 
	Hongfeng Chen <hongfengchen@xiaomi.com>, Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Barry Song <baohua@kernel.org>, Chengming Zhou <chengming.zhou@linux.dev>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 1:08=E2=80=AFAM Lian Wang <lianux.mm@gmail.com> wro=
te:
>
> Hi Yosry,
>
> On Tue, Dec 22, 2026 at 10:32:12AM +0800, Lian Wang wrote:
> > I was wondering whether there is also an opportunity to batch
> > frees across non-consecutive ranges from the same pool when
> > the caller already has those entries available.
>
> One important detail I forgot to mention is that our production
> kernel is based on v5.15. Sorry for the confusion.
>
> The gaps I described were observed in swapcache_free_entries(),
> where the per-CPU slot cache can collect non-consecutive swap
> entries, and sorting by swap device can further disrupt their
> original order.
>
> Looking at current upstream, I realize that this particular
> behavior no longer applies following commits
>
>   3b644773eefd ("mm, swap: reduce contention on device lock")
>   4f79384a25d5 ("mm, swap_slots: remove slot cache for freeing path")
>
> The current freeing path already passes contiguous ranges to
> swap_range_free(). So my earlier numbers regarding batching
> across gaps are specific to the older freeing path and shouldn't
> be extrapolated to current upstream.
>
> The question of how often size classes are interleaved within
> a contiguous range is still interesting.
>
> I'll repeat the measurements on a recent upstream kernel under
> higher concurrency to get more representative numbers for
> this discussion.

The numbers you shared above make it seem like sorting is not worth it
in practice, especially that currently swap_range_free() only operates
on contiguous ranges. However, as you mentioned, this data is based
mostly on replays. The win from sorting+batching would come from
reduced contention (e.g. concurrent decompressions from faults,
concurrent unmapping/freeing, etc). So I think it wouldn't be visible
in the testing scenario you mentioned or the userspace replays.

I believe that Hongfeng is trying to collect data from production
workloads, which should give us a better signal. If you can also
collect data directly from production workloads that would be very
useful, but I understand if that's difficult.

Anyway, all that being said, I know that sorting may or may not be the
right tradeoff. I was experimenting and it seemed like a cool idea. If
it's practically useful we can pursue it, if not we can drop it.
