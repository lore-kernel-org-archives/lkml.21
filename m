Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041589;
	b=bqJDJl/D/Zl6PrTqGQNq8h1y/vrMhtbQkcrlwWkmc+mTL7rZCPU+ralp9bMJQh48hSsp
	 F0uqsKbF468RxqBheRPNfLqt5NK8sDpgAljtg+sCzyTGYj00O5aM1aC0hujkxw3HSjE3P
	 F1ypt4Tn0L/GTt1K7f5n+7FUKpgtDUUYKIe/8Ba7ITcUS7il3mytBO3Gy39ubCyXk5xpK
	 UbxKMe9HWVzLgQBLwkl2if4LZEjRQxbqu8JX4J4Fkqx2GMP1lCXN/MnXMM13VEbKhORxB
	 xjciT0aBzZ6DZBpG1dxQFGXZ5Enh3lEIq+0xBbWv7wG4Im4FibioN1LWa26gmDxrbVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
	b=HmGqbrey+Xa5AlZ0k/wv9bBwtqgWQT19t5B2dUO/PeE3UzBzogFkZo8aKxnPgI56UAKv
	 oq+4STmDbzdIDdqEsg8aJn1fIYuJ2EBN5RtpKc428okUhlXjM/Lna4lGB/qnqV27qzWPG
	 VgBnu33Z0GyTAiIbY14f9lAo9RSJMAsyuVnrIF3IFzq/eW4NMnOKK3k50n5B8FQLwXBNy
	 4Cb1VmGmcTVVw/XwhTCuvPtVH+oTEvSBGHPHyimfGl23o6jD/2+2AgHrUfIcwhsMAjWza
	 ae9vZ50Z3nOCkiBT8rVnKe0lhEdNzXTdw+uq5xz+xWcminqZ7StKEMpKXYQSroPPJzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEtNYthQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98C8C606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 12:26:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98C8C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jEtNYthQ
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b467581b98so97249255e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 04:26:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041587; cv=none;
        d=google.com; s=arc-20260327;
        b=Zq3Zdm9wNe8a01YVZ7aP2eXTlrbXgsgeX9Qvr2SyAxyY+TsItrn2seGlMIoh9ENNNF
         sNRyrSkQHq0u9wwrV1U0kscgsVzFiLb+NUD3c6JTvqkS6GZw9iOAKPteo7g3QqFNfFrX
         muVMg5HC9p7OXTV3G4mj4wFfe4Q0XO9xGTGFMGP8gsJi0by7rS7p4Jjg3bL2/6ocFc7a
         cvEBzem9ThzxP3ekkqElD5MBVlfKWKgHyzJe90Cb1cz+EsLSpJwJii+1Hs79o+nMPFCW
         NPXEV6jXgX4ykzUjz/SkUDcCyWNJanjmZb7WYrkGbnYsMcDCbxnIZe6FFN044tUWKqj3
         Z3Aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        fh=N8b3Jf8v3luW5475sxh91TixcoRNgBYKf0S55L7YPMM=;
        b=nqo0P36VaAEKYRKbFfMY0DdQ0w4a7ZV0hG7VP1TbC3LVwtlmiXKVXqkRmeQIhZimBh
         +lASvIN7VJrUrqU954qB29nrD2YO5+Mqx8VG59x1gboC5/XCesasRe3iDKsVhRGsg7f3
         nwG1nSQVgFaePDP2KpfDDX0TvPI/HA4JybOfH94LYbIazaX8SnHaUCx0VQUD3/Kb60gZ
         SwVMCI9Kdk5U7XVOs97EvVkJ3QtUb4MWYmUTTnw+Hq6LFKw/bv/U+CntZFDK68I6xjA7
         ZbZxLOhJxx8tEvAt9hI7x4jPJiMR7/Dw0WetZAYBiPmkhs/v35F4w/Jgw+0nquxUyPp1
         ANYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796041587; x=1796646387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        b=jEtNYthQlUFwZqqUn4825AGAwIiVP2UnCaB6L6WrwHo9zCYW+lI8h04io2IbBrfikm
         zv7SxCJ/fE044jnwL+K5UpgE/rUpT8tBTsIveEgvflkabLtkoIZv57czF5IofSbnz4ZS
         iG83XvgMZEogH8Hpf6Fpq+tS5psArKMyM6MpFJsCwH+pFGPGHlgdlxrH2RsMefcL2Qjq
         PcWSWEGHPQfFE1OlDYOCCuFhGtbMvsSKkXWZIV1ur3Zzg/cWpTxW/9L1kjGAOELoRHXx
         mDDPg274uOZ2uOs2I2GWCh61t38vM1kJVLu/+VczTYFJtrX8o4P0+GVpUJpjrIkE1Jga
         +NCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041587; x=1796646387;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XhfSs/dFL4395imBk4YwENzOA1FDVRFW4wb+onuz/s=;
        b=Y7qD/RSiZZNBEFKl+SzLkH7kktPF+XpMXVhHM4p+eCETnm0YYBVIULyqwK8I9GvkA0
         gW5SnyPNyHjPbgvaDr4LeZyBE45hePdy1n/KJE5/hMncDij2zEJmTWGfsv0bUtrUdwPS
         oBYCmjN0J9gipwqAvZlBCmnlwQqJYnurX2mujyAfBscJJZ+dGMUvwDPTDhMFFoOtKDJl
         5yKRZnfmbcdGbHnh8tzy0b+5R2+mKY3k0VBW7xu/ptW2LAC8HOG/jBpVgNbyF2eX42dE
         3ZSJK+5hJ/6thsihMb4TUSQ8TNdirsMWyDGhLrpSp2w+cXX/cz2gV0qmizWBUSszPNOT
         SrYA==
X-Forwarded-Encrypted: i=1; AL+hErHSX3E+lK2qAi1mS8QQOHNLccJ97G5by+FgWGi1nwo5+TVumg/iXGy7BAn6M9LzNibiflko9/KqL5ulqVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Th5J8GcoN9hvOA4yJVQzUUyLhOdNMZYXCX5UfXzmh9j+/HCxP
	Lh/F9F/ojNgH058GB3a5qWvOZ9xPXYPtcwC5icgMcCb6OLp4APuplklrCCuAh7z4PGmT+t+kNgs
	vZ8ERO9L8zhDdSKp/ifwG7O8nJh/z7MbfyTqPkWI=
X-Gm-Gg: AZFdTZe3IVPhtKEqSjJZ7NY0u9t9hbH1iZlFWo7wdqeSnXBN/3QibcJq8FQ/LjUp583
	8qcJh21Ory0PJHW2biGegdxOu1U6SSxsyxO+vcH2T7wQHd7uzDdq2GiEWdxD8VeVY3QLnWdUUu/
	WblBim3PU0iCe3JsgXdR3lvEBw6BFN4JYjcqTKu5XYCQx+EYs4YZ4WANs3mA7A0+Vl0gMtBz+yV
	h7kL7XOuBXRSKm+q09cgSKabHZBKAIzqcg/lSkzgc7Vw6f2Ftz/46g8OXY7rMC/Xdjlf7QujotN
	RewAjLl+umYFEfTFQqXaSLKze0dMIIJ6y+wURgzr13j6N3AQBZzPPATqJ/+bZnsgLtz7bTXRP5C
	/TiBOqaZdDSu4RXWjxjHbPS0wVyuUc5Xpo78T6Mbp7kXcqukJ8rEzVuO1dv+ANpQtKNRW7BuWft
	4RBmjeSopl2kc0SPdio27ee1STDvTr6Dadr6dlut61SIcFjudrZxbf
X-Received: by 2002:a05:600c:4e48:b0:4bb:c507:3d74 with SMTP id
 5b1f17b1804b1-4bbc5073e19mr54482065e9.30.1796041586685; Mon, 30 Nov 2026
 04:26:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com> <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
In-Reply-To: <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 30 Nov 2026 05:26:13 -0700
X-Gm-Features: Aa3M54qJCkmLK0C6hI3JjneNRVkUCDy3Z27Qn12-aMjC5nyFJ79O-MUZOyq2dTk
Message-ID: <CAKEwX=OTDDASS5oWpLV1NMDDbymrUqnXimOSE23TMotUBBhqLg@mail.gmail.com>
Subject: Re: Virtual Swap Sync
To: Kairui Song <ryncsn@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, 
	Baoquan He <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Barry Song <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)" <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	=?UTF-8?Q?Suren_Baghdasaryan=EF=BF=BC?= <surenb@google.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, 
	Wenchao Hao <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, Linux Memory Management List <linux-mm@kvack.org>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Rik van Riel <riel@surriel.com>, Wei Xu <weixugc@google.com>, 
	Yosry Ahmed <yosry@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 9:40=E2=80=AFAM Kairui Song <ryncsn@gmail.com> wrot=
e:
>
> On Sun, Nov 22, 2026 at 11:32=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> >
> > On Thu, Nov 5, 2026 at 2:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wr=
ote:
> > >
> > > Hi folks,
> > >
> >
> > Hi folks - thanks everyone for attending. :)
> >
> > I summarized the points we discussed below - please let me know if I
> > missed anything or misunderstood a point.
> >
> > * Control interface: Google is interested in a knob to cease zswapping
> > (which already exists and will still work in vswap world). Kairui has
> > a use case for remapping all swapped-out pages.
> >
> > Vswap currently bypassed when zswap is off; per-cgroup selection could
> > be added as concrete use case arises (for e.g migration/compaction).
> >
> > David objected that a virtual swap abstraction should not carry a
> > swapoff interface per se. Folks also asked whether making vswap a
> > mandatory layer would make the implementation cleaner (Nhat will
> > explore this direction and follow up on this).
> >
> > * Virtual space sizing: We discussed using vm.overcommit_ratio and
> > vm.overcommit_memory to limit the host's logical memory footprint. The
> > exact sizing formula is still unclear - Nhat will follow up with
> > Kairui on whether it is acceptable.
> >
> > (Kairui, if possible, can you respond here for your exact use case? Do
> > you want to limit physical memory usage, or virtual? My understanding
> > is you want to gate physical + swap, which would be closer to the
> > latter).
>
> Hi, Sorry for the a bit late response, got too busy with many other
> things recently...
>
> For this part, it's a bit tricky, it's the logical / virtual part,
> basically like memsw but without cgroups. We need one host-global size
> for the logical footprint, enforced by the OOM killer, I think it will
> be easier to understand with the usage described below:
>
> Lightweight VMs are very common and we have a similar situation, and
> nowadays they are increasingly even more popular for AI agent
> sandboxes. Basically, these VMs run without components like user
> space oom killer or cgroup layouts inside.
>
> In one of our use cases, we give the workload a fixed logical
> footprint, e.g. on a 2G VM with 2G zram, so memset(region, 0xff, 4G)
> will work, memset(region, 0xff, 4G + 2M) will OOM (NOTE, it's not
> about same filled pages, just to demonstrate the usage, non same
> filled pages with high compression rate are also very common. And yeah
> it can't actually hold 4G that way but you know what I mean ;-) ).
>
> The underlying memory can be compressed or swapped. That's fine.
> However, letting the app use a much larger logical memory size would
> cause unexpected CPU time overcommitment or hangs. And leaking apps
> (especially nowadays with AI agents :P) are very common too. We do
> want to kill them.
>
> With cgroup v1 we have memsw. With lightweight VMs + zram, we set the
> zram size + RAM size to a reasonable size to limit logical usage.
> memory.swap.max stops being a logical limit anyway since vswap entries
> aren't counted there. Alternative solutions like, reclaiming memory on
> the host side, is not always doable, e.g., some hypervisors force
> hugetlb, or we simply have no control on that side for some platform.
>
> Problem with overcommit_ratio is that it is limiting the mmap size,
> not memset size. xswap provided a size option here.

Ah I see. It's logical footprint, but enforced on an allocation/used
basis rather than mapping (i.e address space reservation, which
existing vm.overcommit modes regulate).

I think swap sizing is still the wrong interface for this. IMHO, it's
a crude emulation, with some downsides:

Say the desired logical memory limit is 4GB. We have 2GB of physical
memory limit, so we emulate that by setting swap size to 2GB. Now say
I have a hot file cache of 1GB, and 3GB of cold anon. That should be
allowed, but you'd thrash prematurely or OOM because you can only
offload 2GB of anon, and compressed anon + 1GB of uncompressed anon +
1GB of file cache does not fit in that 2GB limit. If we can just
compressed a bit more all would be good, but this requires knowing
apriori compression ratio to properly set this limit right.

It also limits the offloading potential of the system. On a system
that relies on proactive guest-side reclaim to overcommit VMs, we
could have offloaded 3GB, but instead had to stop at 2. This adds up.

Unironically host-wide memsw is correct semantics here: physical
memory usage + anon offloaded ("swap"), but irregardless of split. I
think this calls for a new interface. If we're going to design
interfaces, why not go for the right one?

>
> I really want to know more about the Android case here too, does
> Android set a limited zram size for a similar reason?

Zram just presents itself like a physical swapfile, so I don't think
there's even an option to make it unlimited?
