Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724935;
	b=aRWLx+HomOsO09mB1MqjgE6Tam8plnILXfr7E3dfE5FPWQa17m+9J/lp92wvwJzlqnP8
	 xj1jNOtPnZCmaWj2x9J3rVs3ZoxMUSXFxqwXtbrLiQ8+QXhA36zeISgLYjVdxPzuall9k
	 yEArpsl9XW/DK6+Z3tCdvtOFthWvLMoNv3cNS5ZnEHE9374Id5cbfNWoi5q6AesZ6rIl2
	 4z6p/+RG+REPJll0+upuYXzRZI2w5bg1vx4FzFbQAfjxQk8/r9PqUB1tEnmy+Tbx3+eZm
	 99tvwZhKVpAm6kJGk8Xp5lAJNUOibJBUhpMjRVfAtAwP62i4NTc7QA6Vsz0N9tyJwzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dJTnyC61q2W3yLp3yB4R9pU5OOtY/4jF4kTPsp2NHA4=;
	b=GdN1zxsXuWWkft1AULkj3TAFPHy6i/vzu6ZW/Iy4dM7tPHx0gQUQnXYcpwZSfXdPDsKV
	 KafCj3R3LA4HqefQmAZt8TFzpLbbSR9RsVimeanKW7HPQg0cfB1f6PmMEfOk8y2aJ2iK0
	 1CBYf1GRe7ptuHEcRGUfIchGU1o4A/KrnTnSv7NhQCuAZEAT4kujwboTV8WxFE52dn3ys
	 GqSvZzFSYV0iKfi77P15uyRt74weyqYJj3tVS/p+Zfe2+/XUYYnCQYbWkWSpqzTzG+0qA
	 cC3MNSgjF2YOcX9IdbZq7b9mKA2BasQCboqSJrfLQROXhLAqi8c/CfgruVpiidLeWgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7hkIv5S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E1A606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E1A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7hkIv5S
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b022db5538so6612031fa.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:15:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796724933; cv=none;
        d=google.com; s=arc-20260327;
        b=e0m3GsKwK+liQBBOxe+OkX9LSJVTN61nbNrUKLoOG7toKH/s8srSp+KHWxK+diqSd2
         8qFahLJ7NftENbXNcxndq2i46eT40JN6nuKcIytNi4/w5Md2SjGvkGKRCh2MFnhhLFgc
         cb64BCgoDdZUKnTRYBqOJ0BS3ZsgRmahA1Jea9dJdZIdqjql1ktaMs4yOuWtAIH0XXof
         E88ZjBKcyS/6Fzlz9w+VJfj0MMpnVCgJeflP9W516vhw2pvfjdrFwPwRsJWfOwd68Zfa
         IHA7hrVk3jK0oxGezIMJQm0mHFQJuGtoN5WVoPQy4Q/9Q9iGQ165R1n4FanEqaGYRRzD
         28Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dJTnyC61q2W3yLp3yB4R9pU5OOtY/4jF4kTPsp2NHA4=;
        fh=0599+Vul5Tiy1Y8howP50VgCVp6M/27OtA5+WqGkgLs=;
        b=hft+kH6EMecSfpcDrl3zw5jKGSK0kshtkibr/JJyODokWgjaYX9idCNo1zG66QzjAG
         XS0U7Y18SqqRKtJC3bxojPzyDdN3yFk8hDVcErBUv3m7YVgg6zMN9xFjb85Qo5JC8Enr
         PgkpH4JEQ6XFtH8LypmAid2+EiqGMWgCndsK0+6/B3e4c8BsAUJowxkazfYSFC+X1iS6
         rJHKUECbULzOno2g4HTMaGr1I7kHtWrxlP7zkKpRbH6nmFYjNlghR9FDpuhYVYwQpZ1N
         fh+S1DiidaJ4X38Cmbht2VWQ0stX4U679Nf8hvgXWU/lM6ldtYUlnjrJvR8nS/cSlm46
         mwCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796724933; x=1797329733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dJTnyC61q2W3yLp3yB4R9pU5OOtY/4jF4kTPsp2NHA4=;
        b=a7hkIv5Sxy8fZe/ZHBi6e91MCZ5+yVjMJt3DvXV0KXdvdRNPJ5O3Qg/vIw7cN6lYS4
         6jy35gGROY506xf/HVs+R/CRZMw+1y86GWH7JhPWf7pDhdf9NhjwufbYvVYDW2RzQvxc
         BDRFsgk7ukgXKfr0yTEYdU9WjMN8lA3oifveXo1iOyelgR2OBdT1bkyKsJy93NoAE3dN
         IGnk/G2NFFBTS3xVRHft+k3lftljNPmq5UML6C0VKnnpHKYOHW9orhueVLrknEPnVeak
         y7rypRY6lENFLk53vkxEE5L05A64y12ewSnUuyloqcOs5qlJiqH/Kf9uuYSFs8fix3jH
         rDxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724933; x=1797329733;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dJTnyC61q2W3yLp3yB4R9pU5OOtY/4jF4kTPsp2NHA4=;
        b=DQPhiqALj0UrO5h98diaTu/5xzo1TD2OtvFO85g/u3sS2Ocajxqfj/OuZG+CqauTqD
         5p2ZilepPyAo/MuMXJrpQUPTrZun3CsQRMVzYpYyQklzX+z884vQzPvP2tDWgYKeTxFz
         dfRNuHf0UYme13gB7TIexUdZBI5H650MGJEivx2iAb5+IU6m6SnRNVMraqWUP+ps/5IQ
         VpC0YLPTLpy1m2Pzn1XnVi1bPonKijhFiQ2CLyij5nt7BJDkOdqW7MH9ABD/ZIITlLoL
         ekxJXUmBpQvMgRBwsmhq5B2ly5Y9QzucnyUORiQvpvo2fvfzBG0+8qGWiiPhlkwwIzij
         gJQg==
X-Forwarded-Encrypted: i=1; AL+hErFKEIu5XsUPpaK5VVlPOLnhZVOdE4zEJb42J6EWCqd99/MTmFohVBbW/eOzpt581IUZ2I7Y/6yNo7gL/OY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuwG8Pnz9J+NLSHP3eBIhgaLfMZsoVNlKRhH8vFO5Iy5ryp79l
	BND8rOZV1cHXleEopPpppGuQOMDCMy6tiNnU2Yu2Z0mB8xqJRAwK5323LT3YkapiC1yLhChW6BR
	T3OktYYNT5Q36jGZI5C/oHTXig7Rx9Y4=
X-Gm-Gg: AZFdTZciVdHKmd1YymkeLd8dBGb522PTbejxmfVaos9mWU03i7UJiMpDBlCYueozmTy
	WYp26IWYh9VCp6fokwdwnFcnaaeGZ/83txAwyIYwfzoQ2jcoSFQtLaQRGqHN5YSJ51npJ7zNBFv
	9dYejGzOcC3bPQOe65BkLLU9Ipi6eLtwxtG4Aisd33okG7kpORYN6AKF8BCj9ePZAMEEMhj6z3q
	xFAoJI7HVJcLuEkSX2sE7HVIKIlCltERWZWrP0H8I4AaLybT7C+Lp7b+AWcxtuTGEzVaxIEo6S5
	7WZXWFnCDUHFCdO24VyGL81dUqK5906qH9jIMyNDx4z0PgkIlqAEc/bhUcK8J9XPaxEUyUvdmP0
	55Q9wZJteerA/+P1hRmd/N11dXWnE+UZF6gY4EOi8PN3xUh5mQoRLU+6py0BE049KJkIE/OjGFw
	6isHBLqfysbiTzE04knRnx6a2Xf1+CeMiRh9q/u9McKb7iPiKPmUdZXw==
X-Received: by 2002:a05:651c:a1a2:b0:3ac:efb1:6def with SMTP id
 38308e7fff4ca-3b0043fb988mr30544041fa.12.1796724932739; Tue, 08 Dec 2026
 02:15:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAMgjq7AicLjfOe5RVtkPCmzqNQSf+An+OzfwevkVUwxqyAT=Zw@mail.gmail.com>
 <CAEmasaWiGW5rQdFjs8Oq7N8XNjmwz_ts9o6=K1RFo24hSJdvMQ@mail.gmail.com> <CAMgjq7B+izNFqHHYdEg47HU1QBx6z0tTLCzHidQPB4eR+MCppQ@mail.gmail.com>
In-Reply-To: <CAMgjq7B+izNFqHHYdEg47HU1QBx6z0tTLCzHidQPB4eR+MCppQ@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 8 Dec 2026 17:15:20 +0700
X-Gm-Features: Aa3M54qXLXje30rFIPM_3MqrvLH32jowDKbXqhuegib6VIrQvZQk9zHySo9ektA
Message-ID: <CAKEwX=Ob2yWLg4S2JS4r3mgJ5uQ-qA09YeOo1s6R4y7xc45d7Q@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Kairui Song <ryncsn@gmail.com>
Cc: Alexandre Ghiti <alexghiti@meta.com>, Alexandre Ghiti <alex@ghiti.fr>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:22=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Mon, Dec 7, 2026 at 7:03=E2=80=AFPM Alexandre Ghiti <alexghiti@meta.co=
m> wrote:
> >
> > Hi Kairui,
> >
> > On Thu, Dec 3, 2026 at 5:32=E2=80=AFPM Kairui Song <ryncsn@gmail.com> w=
rote:
> > >
> > > >
> > > On Wed, Dec 2, 2026 at 1:58=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr=
> wrote:
> > > >
> > > > When an anonymous folio is reclaimed, workingset_eviction() stores =
a
> > > > "shadow" (the eviction cookie) in the swap slot so that a later swa=
p-in
> > > > can be recognised as a refault and, if the refault distance is shor=
t
> > > > enough, the page can be re-activated. This is how anon workingset/r=
efault
> > > > detection has worked since commit aae466b0052e ("mm/swap: implement
> > > > workingset detection for anonymous LRU").
> > > >
> > > > zswap writeback breaks this in two independent ways:
> > > >
> > > >   - Over-count at writeback: the shrinker allocates a buffer folio =
in the
> > > >     swap cache, and the allocation path counts that folio as a refa=
ult.
> > > >
> > > >   - Lost eviction cookie at reclaim: adding the buffer to the swap =
cache
> > > >     overwrites the slot's shadow, so the original cookie is lost; w=
hen the
> > > >     buffer folio is finally reclaimed a fresh, inaccurate cookie is=
 minted
> > > >     in its place.
> > > >
> > > > This series preserves the shadow within zswap itself, without any n=
ew
> > > > swap-table or swap-slot state. At writeback, instead of erasing the=
 freed
> > > > zswap entry, the captured shadow is parked in the zswap tree in its=
 place,
> > > > so it outlives the writeback buffer folio.
> > > >
> > > > Finally, the refault evaluation is moved out of the swap-cache allo=
cator
> > > > into the swap-in callers, so allocating the writeback buffer is no =
longer
> > > > miscounted as a refault.
> > > >
> > > > Results
> > > > -------
> > > >
> > > > Measured with a sysbench OLTP (MariaDB) workload in a memory cgroup=
 sized
> > > > so the dataset and InnoDB buffer pool both overcommit it, with the =
zswap
> > > > shrinker on so entries are continuously written back to an NVMe swa=
p
> > > > device (classic LRU; MGLRU off). Anon workingset counters over each=
 run,
> > > > baseline vs this series, mean +/- stddev over 6 and 8 runs (runs wh=
ere
> > > > mysqld aborted, which happened on both kernels, are left out):
> > > >
> > > >   workingset_refault_anon   17.93M +/- 2.17M  ->  12.70M +/- 1.08M =
  -29%
> > > >   workingset_activate_anon   3.52M +/- 0.45M  ->   1.03M +/- 0.09M =
  -71%
> > > >   workingset_restore_anon     721k +/-  126k  ->    153k +/-   18k =
  -79%
> > > >
> > > > Normalised per transaction, the reduction is -34%/-73%/-80%, while =
the
> > > > swap work per transaction is unchanged (zswpwb -1%, pswpin -1%), so=
 the
> > > > reduction is not from doing less work. The run-to-run variance of t=
hese
> > > > counters drops as well.
> > > >
> > > > Throughput is unaffected: transactions/s is 806 +/- 122 -> 861 +/- =
94,
> > > > within the run-to-run variance.
> > > >
> > >
> > > Hello Alexandre,
> > >
> > > Sorry I joined the discussion late again :P. was busy with a few othe=
r
> > > things. But as I took a look, this one is really not just a zswap pro=
blem.
> > >
> > > Swap readhead also suffers similiar problem
> >
> > Oh that's interesting, indeed swap readhead folios get "refaulted"
> > during readahead even before they are actually accessed. And if not
> > accessed at all, they get a new eviction cookie when reclaimed.
> >
> > But then it's all about what the cookie means: is it the time of last
> > eviction from memory? Or last access?
>
> It's called refault distane so, refault -> reaccess, I think... And
> readahead doesn't mean the folio is really used or useful.
>
> Same for MGLRU, the refs count means accessed. And I did see
> performance gain from the design I described below at that time.
>
> > > and about 3 years ago I
> > > tried to implemeted something like hold the shadow in page->index
> > > until the folio is added back to the VMA (actual fault) and it worked
> > > internally. Because when the folio is still in swap cache and being
> > > mappingless, it's folio->index is compeletly idle. And given the fact
> > > that folio->index is suppose to mean the offset in the mapping, when
> > > the folio is in swap cache mapping, it's offset is swap entry which i=
s
> > > in folio->private already, folio->index then can be used for somethin=
g
> > > else. IIRC that's not hard to implement, but it might be a bit ugly
> > > unless we find good definitions for helpers and structs and need some
> > > smart tricks to handle a few corner cases. We moved away from that
> > > during the rebase because the gain was trivial for ZRAM, and since we
> > > mostly use ZRAM, we tried pushing that upstream, but it's very
> > > outdated. But will something like that work better? And maybe we can
> > > work on a similar approach? So we can reuse it for both ZSWAP / commo=
n
> > > SWAP readahead.
> >
> > So I implemented this solution and I have to admit that it's much
> > cleaner, requiring fewer zswap additions and less zswap-specific code
> > inside core mm.
> >
> > I can send an RFC and take the temperature if you want.
>
> Thanks! My only concern is that if people think it's a "abuse" of
> folio info, we may do some discussion and RFC on that to figure out if
> there is a cleaner way to do it I think :)

I like the folio->index idea. It's fairly generalizable to other
backend transfer mechanism in the future too.

Can we give it a shot before rearchitecting zswap :)
