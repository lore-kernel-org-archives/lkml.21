Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502084;
	b=ejqkHrn2ZXdfYFdKL+eQZugyZxfG1cB/WY07WAsJcwQKwjGLc0rfSUU9RPDKAzOMCY7h
	 AI8daB1q7kDEZM7NxDijSXvzBqx1amEeTk7rgorcQdWNPGqlcTGq989s6Dw3mYO/F9Zvf
	 DJVnPQcyFk8N00UpLVCiJo0H+sASgiIvU7MXHq8jW18Oc0lbqaLuiku/7yC3X+YITltQc
	 FgBg9AJ1FPrakW8Pp6tVUQdEZ8/sQzr5/Z3Jji1IpGAMRt1agBeF3M89SWj7ysC1X03Ba
	 4PcVVPmqXO3uys255L3monyIQyIWPAqw3nfQJTNbTXs3FaaydtH4PqjSzeBzm3BxGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502084;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L9vAWcUO9OMqw8twyGFn0AkUZ4vmL8eVNKvi4rBFunY=;
	b=HN9HhqwbB9RQdfmHWhyof8V1Dm9JCTYOlcO1CXbl1A7a8h5ySH5q9C2uocH1P6jV8GqN
	 xfzkXQ56SXJ6XtU2kEW5vW3yBw4umnjoDLVwlYlVhVNGTiNNVPO6MJs/U1BPIedz+MsC2
	 FI/sOdYHWrV/iidXhC8K7vWmSMAXmoSPJ+q+xUzetj3iltF1Uov6UWzUBFahp5tYJF/dw
	 AWdt3Ol9k/gCW8dugjiX+RxQg7F/soGCoA8wK20jJL4LeOkCJBD8zzB2fzRxio5zZD+Zy
	 Dy61woLHZjrmXRlkMhxeYbZQqcsQoP+4w259L1ja9P212w4qe9cuhNwo7jzqMl986tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqdIs1Fa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73304606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:54:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqdIs1Fa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12B641F000DB
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502084;
	bh=L9vAWcUO9OMqw8twyGFn0AkUZ4vmL8eVNKvi4rBFunY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fqdIs1FaU28DwWgE3OVHZ/hsmNyReIA4evQql36di8DCQT/J0eb1Q2v/MrJY+ZIW6
	 t7h3snsXl+XD5LKfD9daYKDTma+QkgiwxvUhPBoitNhO9haVJAPoEpm6cVFLrHB4/b
	 Vz4UzTbN2NUD+0X4zYYa6tKud/Fwim4yDAkEl0S7uBk5cP+GZC4K2m6nWIfumMtAAR
	 5VwSbY2mTQfnempbPkIK3beXURTVmW6TUf+3ZPo0AGDvwf+EGISg6H1vmhfMIuHtXn
	 0KoM8xtrDj7ZBo+Mf1pabw0THoXCUtUMo/kb6VJcATfqNk4lzCfw0akO6OPGbASCEa
	 jDE00uphQupDQ==
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-953020da262so864642885a.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 15:54:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHM9In2+TTheZTs02+8Nr2L08tx+kHOv8cQ2WeGlq2xqOY+DETZEHwl01OL+wDRI6QM/POkVZIeoRwdNOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvbzH3uBUmtcHezogufMI7ujHHIbAOuDy68hF+2MVN5XTmcHTW
	ix7Sg1kKyejfltjjU7M0uYsY0JDJmUpXXVLE6HmIz7rt6Hc0d6MLlofIYThfKBAuXNgJzy9SAKI
	94LrJ0uzur1sxIC/ptVON1Kf2OvEPlzc=
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id
 af79cd13be357-9562c0043f2mr4030335585a.81.1798502083354; Mon, 28 Dec 2026
 15:54:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
 <20261227122107.169580-2-matthias.goergens@gmail.com> <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
In-Reply-To: <CAGsJ_4x4C3fZjPFKfecu+MRwJkJ2S4X3k8TLu3Qqgdq7Dj2f8Q@mail.gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Tue, 29 Dec 2026 07:54:32 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
X-Gm-Features: Aa3M54p18rLdFV3qgTgPTx_PKr8ywIOh2aPrGWR-nn_bkizHiziLwvxwpX9qk68
Message-ID: <CAGsJ_4zezi+HyztTteNKD=AarNYVTPe+wdUwmy+1Gohzu=GNPg@mail.gmail.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
To: Matthias Goergens <matthias.goergens@gmail.com>
Cc: akpm@linux-foundation.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Lance Yang <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Axel Rasmussen <axelrasmussen@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Minchan Kim <minchan@kernel.org>, 
	Oleksandr Natalenko <oleksandr@natalenko.name>, Brian Geffon <bgeffon@google.com>, 
	Steven Barrett <steven@liquorix.net>, Suleiman Souhlal <suleiman@google.com>, Yu Zhao <yuzhao@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 6:23=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:
[...]
>
> Could you provide more details about the kernel version you tested,
> whether you used CLRU or MGLRU, and whether almost all reclaimable
> folios were subject to rmap lock contention?

Sorry, I missed your cover letter. This is exactly the extreme case
I was referring to, which seems very unlikely in real-world workloads.

Nevertheless, it is indeed a problem from a correctness perspective,
and I suspect it would be even more problematic with CLRU?

However, the fix might introduce a regression in workloads where rmap
lock contention is rare and we would rather skip contended folios
and quickly reclaim other folios. On the other hand, adding a counter
to detect whether reclaim is stalled due to rmap lock contention
seems like overengineering.

Could we wait for the rmap lock only at sc->priority =3D=3D 0?
This would address two concerns, at least to some extent:

1. Unnecessarily blocking on the rmap lock at priorities 2 and 1.
2. The potential impact on kswapd, as pointed out by Sashiko.

Would priority 0 alone be sufficient to fix the issue you reproduced?

Thanks,
Barry
