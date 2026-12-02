Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182396;
	b=fwhpEv6Q0yyqmjgdp1zbjg2TIYj40oeoAzHwo0oYW3dpaHhIjq0IqYuNn2U47htjwSsZ
	 6GazO8/FIo8OiCyUGK5tCDevyRE083cMS4RXWzowXd/K6iskrpxF48ymVXandiS55S+vk
	 fmv3jlCGJJfgm7l+85nQKIYjVjPJ1E9FXZJNpFor4xiLibHxp3hXXdk9rMKyvNbOGWXtj
	 o1w8E4ZhZ+++9WJBLCZDUF7zO8/Njfb5kOyNUAjcdwSz6w9jcXA5RZLWk5Nj0Xc6jcZmP
	 ReQZKX+Wf/rmAB06pEFQ3enjArshutgMjrUq31pil1Jfn+5AV4AjlVpXNmkTJv0PtkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ns9ZvO+q2Zb0/noFB0eHGT3WTei+UyEJ0PT1Nvi3hxU=;
	b=hj0Z0p4mRpyT0806nt3PIXeo+2IfkLVs6jPtyunYYGklvjhGDK7unO+o5NiHkmJ3AmJy
	 65LWDuEarGciuCDKWkn3vN5oT8VLNI3zoA/fNkpItX2w60JQLCK31TU/9Rdf25Qwubhpp
	 SWOI5Eq/Z7QEF7rlT7XsjSXKX5mRAoTBMk1I0sHNsOr4nCIQGg3k5VnRSgXP/wcK4LEgB
	 cMXM19wclrkSKAq9mtZWgT52PsLL/yzCMcmlL4WSzl45450a2pgVUHbj4OE5JYtQtyFwb
	 BDYQ4CUsHTw7GxsQAgOwr6wEAhAV3qkBwCxt4eGNRKSDEcH2R2toQnrDL43o4NTzBWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npp5UyMH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45060606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 03:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45060606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=npp5UyMH
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so100718645e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 19:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182395; cv=none;
        d=google.com; s=arc-20260327;
        b=ddh0yKy6cSRO0wIRKT+3fTnAmee63YxpgeKnNWrQmJQVQW6+baSPP7qeek7WuYf6wT
         ax88lgeKQfGDb//L46/sT7PNKTJ1qSHrb7C5f3NmcWPgKjm9bZwnnoLMGIul8w7vT88H
         Shgj4KOkpc1OoQ4FBKAp9/d3EhB1Qn7Zr1pYjoYaB/wdk+pRYJGzrDfntBq1gWI84Zfb
         GfiDGLnSUv2WtxG+RqQA7Wj9TUT1XVr8bfSh4O3tLzpVphcBiYRJ1hO7u3So8TX8hlT/
         EhY7oVpAQ+kgNlQr9zzPVRORAeP8PEQNC5zG6ODyijFeBDIk55wT/vxqnR9tW1foRPS6
         WqVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ns9ZvO+q2Zb0/noFB0eHGT3WTei+UyEJ0PT1Nvi3hxU=;
        fh=awDwtnLgSJtsLij+Supa5LV7P1yd/Nx7KPd0v6Ccpw0=;
        b=LKQVoXLbFoOLs2q5rH0MhZR1qSxlqMrLbAl2OHVQdGVouhRhVlZqpfNDUImjX2cX9J
         Wy+4fuJIEBT33nq27GQ/LbEGRZXMfkVfvKayBqlsr/x5TfXmfU0uqshVtC3pI3UAc+ep
         h2vIdxjcT43tw8kVArm9Z7Y7eGP+T87reWkB5HAAtRvTx4mMP4ZoLwqvkzVs9Ep/0eVj
         1riFjNskpaxSQEIXIb+zvz9ThcEO+EI+q1/KgKgNvrYr+99TfQXyapseMmALStival0Y
         3fVysE/kMD8RF9YIXX9CibXBkLZ7KWUmDONrwpbYXHHBACGnY2J3jfh1RjJ0VmcjtXM3
         LChQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796182395; x=1796787195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ns9ZvO+q2Zb0/noFB0eHGT3WTei+UyEJ0PT1Nvi3hxU=;
        b=npp5UyMHn85zopMr99XDxQdXOu8bq0tyFRfQ7Zit0KA1l9Pd3ruQgtO716RN9TZjKx
         YLgYEH4BzVaaT3StULohbDtCLVh1Vx/lwBhOl9QsAeHcYvlsEYBHHJlcTKLQBsMTsAmq
         ZNHLV/PhDUwqx3D/9c5pnKSqBbLPrFyyDkWpl0TLcIs4JRnPsvpWv9MpKRqHzG3bIaiD
         SloBmJCJVXybB8fZ1etELFY5HyKjowiA8F1UPzca/aiuAxuVBalGs6NBubdDmnbsMf21
         XzUtBLHYSHmSgkg7J9tUC40kQoTEFaawf5LICzZwhZZilrrFOJkBZSwJj45S3NxWRHkn
         ktNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182395; x=1796787195;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ns9ZvO+q2Zb0/noFB0eHGT3WTei+UyEJ0PT1Nvi3hxU=;
        b=ccfr0Lfz6JbLFMXi6JsjkT3fR5YXHCl74IJrhOhneXWXpBhMeNJ18Rl8+zEASNEvDw
         9s0rGNR8t9Rupk6G9p1cAC8i3qCVDDAf7LsRd0hEjgZgnFK8ZaoGXo4SqGKXQ/hMu7YN
         6pNoD5W/6dkgrWP4DlwsIUFV6Sik2sqpRvSWmYKTQTKo4T+Pu6OLeiq46IYpC5jb1UBW
         kcPGUDzNhbFxGy9jQQc/5wK8AjvAuyCaaKHKU3173bb0R75qLDogXflutMerbLe6dthQ
         Uod+fDiV0TqybSSoGxRD+gEUVsmcXZSlvePcd2lOp1m9p5p8tY913U1yv6upRcUuiogj
         OEhg==
X-Forwarded-Encrypted: i=1; AL+hErFE8JCv5Ws5+jwlQ1O0csIEl+2/6bYjn3quqd3bkf087ZfA/fgatVqgsP9znkMXrLf2x+zZNvGn+gYQOj8=@vger.kernel.org
X-Gm-Message-State: APuU4Z//HFjvrQAbAPrz6BDgOLE6rshz+KOHyrrACYQPSoiKnkd4awJW
	QxsuEjN3GahVU3vz3Hi8iqxBFehA3Ozh71Lox2897QDc1jFVUqvuVNsMBvDrMpSmmPFecDZATJG
	dPUoaKKzJQs0bTI0CbtX8VFDaxnP93Qw=
X-Gm-Gg: AZFdTZcCl9m/00kF1Zqoz4pDK9D0/teZg1f49S9+AReOfVt6x/6ZiUFCVx9QacS3fu0
	8BK570Ow0CzemWydiSSJF1+ypWdxqZhBYEa6YCskMnkGPGEluOcXawueTfMmDB8ukLj4OcQ62K9
	FdqQiTrhb1J6VO0IywhMqQz7C3XTXYsh8L+e3U1zoV095YH7M9QhVP/Mqv1ZfvRv/o/5RD7w+s+
	S2cWpuZZG7dw/C88zEX9GZ7wtKTyit8NocdtSM67G8kyeGnbpzmvC5ezuR3QpIpZ9YCydHneDvK
	OGFAwjXArhKpPJzJ5lut32zRAZKFH1p9lnsbrh2f3X1yaUWAX2ZjhD/dP/YRlt6q7+/3hxwwRsR
	zdR9sbvC0gc3JHKM0JI2QOMoRyIpmvRrAWhOkezULgDQtBfL8pMKxdZRL9Z4XSfXFbaHwt0W8w4
	HOyfdttn0fSMotHWCZRY3Zd1njfPQmVAkqpF/xNEDU1xs1DagS+CkS
X-Received: by 2002:a05:600c:4504:b0:4a1:9078:911 with SMTP id
 5b1f17b1804b1-4bb888284d7mr797283325e9.31.1796182394472; Tue, 01 Dec 2026
 19:33:14 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201175729.790028-1-alex@ghiti.fr> <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
In-Reply-To: <CAO9r8zNR+SGOEvLN6d6y7BHeK-MjzJxXqkSVV4UkAUwqo1ZbvQ@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 1 Dec 2026 20:33:02 -0700
X-Gm-Features: Aa3M54pbmkTEhEMTW5kl7DkpdS242Vwv8bWnjgnvROhTCHb3nffZ43WauX_y828
Message-ID: <CAKEwX=PmXNgxfaKSGD8NvpMx68pyvH5HU6cTKRKFXZh8nK6Yuw@mail.gmail.com>
Subject: Re: [PATCH v5 0/3] mm: fix workingset refaults in the zswap writeback path
To: Yosry Ahmed <yosry@kernel.org>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Joonsoo Kim <iamjoonsoo.kim@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:17=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Tue, Dec 1, 2026 at 9:57=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wr=
ote:
> >
> > When an anonymous folio is reclaimed, workingset_eviction() stores a
> > "shadow" (the eviction cookie) in the swap slot so that a later swap-in
> > can be recognised as a refault and, if the refault distance is short
> > enough, the page can be re-activated. This is how anon workingset/refau=
lt
> > detection has worked since commit aae466b0052e ("mm/swap: implement
> > workingset detection for anonymous LRU").
> >
> > zswap writeback breaks this in two independent ways:
> >
> >   - Over-count at writeback: the shrinker allocates a buffer folio in t=
he
> >     swap cache, and the allocation path counts that folio as a refault.
> >
> >   - Lost eviction cookie at reclaim: adding the buffer to the swap cach=
e
> >     overwrites the slot's shadow, so the original cookie is lost; when =
the
> >     buffer folio is finally reclaimed a fresh, inaccurate cookie is min=
ted
> >     in its place.
> >
> > This series preserves the shadow within zswap itself, without any new
> > swap-table or swap-slot state. At writeback, instead of erasing the fre=
ed
> > zswap entry, the captured shadow is parked in the zswap tree in its pla=
ce,
> > so it outlives the writeback buffer folio.
> >
> > Finally, the refault evaluation is moved out of the swap-cache allocato=
r
> > into the swap-in callers, so allocating the writeback buffer is no long=
er
> > miscounted as a refault.
>
> I admittedly did not look at the individual patches yet, but this
> seems to be too invasive. I also wonder how this would interact with
> incoming vswap and swap tiering work. Seems like it would become a
> generic problem whenever we need to move a page between swap tiers, we
> have to allocate a folio in the swap cache, but we want to keep the
> shadow intact and avoid reactivation.

Yep. We rely on swap cache as the synchronization point, so
unfortunately it will be a problem for all form of backend transfer
down the line.

>
> Seems like both problems can be fixed if we can teach the swap cache
> about a folio being added for paths other than swapin? Patch 1 reads
> like it does this, but seems like we still need patch 3 to keep the
> shadow alive inside zswap on writeback. I think patch 1 only moved the
> refault out of the swap cache but kept allocating a new shadow?
>
> I wonder if both problems can be tackled at once if we handle this
> within the swap cache, and if the implementation would be simpler.

Porting this solution to vswap kind of gives you the generic solution
that you're interested in.

In vswap world, we add a per-swap-cluster array for the backend. So
instead of moving the shadow to the zswap tree during writeback, we
will move the shadow to that array instead (and everything else in
this patch series stay the same). That is plenty generic - it will
work for all form of backend transfer mechanisms that rely on swap
cache as the synchronization point.

(I'm not sure if we'll have enough tags in 32 bit systems though -
might have to add a type field for that setup).

So basically, this is another reason that you kind of need vswap for
efficient and sound backend transfer :)
