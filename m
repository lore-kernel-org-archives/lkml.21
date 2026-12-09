Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785439;
	b=UFb6cLpRfX/SXpxunfUq4hi7TerW9PvYVKGG55YZxzzy3MXnM78RviZoKkLVizhEXE4Z
	 /tJtPL2ogqLIuR0awCJgQMjO67aNxj3vpOxKZNE7Cwrgj3hQv1xyZu96ePqXVO3iRdpJI
	 a+SO2CTqIvwLDSr2Vp+FxCccbDsDi6fYEkbHJIgmu98dsVLUSCTtiWHHrhFsi8TAxi31N
	 BsuafTTxXvrx7EhUdCTdT14t3lnGH91ZYjxtdrtDqIfxBKuPzggmqy2varwUr9ioX9seb
	 ZJQ8bVNTVwZn31MR7hcm/krw2JGvcMMaf0lGzathB4d0E4e1TEvG7UlrURyx+qSI5Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785439;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=2IwAQbS+LwvjdMLPPOmAA1lZ/VVaa/uF+5EsteqjkhM=;
	b=IkDNxnEo0zquuoABsx54cpbDuA6dEzerq/r85d7wPPOTB0iVQIu1QSAZQYOUgDnF2AQb
	 As+odYQ+qA/oiTGzXiKx+pJ3WD9k2gJvo7KSLH2cUJzCetNkfvO9BdirHku7CtHyvGhvq
	 1sMmKXyZU6NxYN78smDSxM6nXjb6f8V/p7erUSixpq2GUJ6/NVLI3peEiN6X8SIw+oebq
	 DfkRBA9UhDc2AD8NIM27XIFfV7dzhissTbToUmqv0dSMyso6qbN0r6JDeYu7Vlw6U7rX7
	 N7DoHOtLMMdyyIyH0T+SlS7/Po+GI1R3moVGxHkvlP7qnESiWxjgSVpXMhKRygq1Mkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.51
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCB9606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 03:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCB9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.51 with ESMTP; 9 Dec 2026 12:03:48 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.127 with ESMTP; 9 Dec 2026 12:03:48 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Wed, 9 Dec 2026 12:03:48 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 0/3] mm/swap: swap tier phase 1: priority as tier,
 per-cgroup via debugfs
Message-ID: <axjFFOCkN0DaJ5ab@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4wp5Eiz57WOx1kLKTV7ba=mn8Xp0KVpbaH20NooUH1Dxw@mail.gmail.com>

On Tue, Dec 08, 2026 at 02:35:09PM +0800, Barry Song wrote:
> On Wed, Dec 2, 2026 at 4:48 PM Youngjun Park <youngjun.park@lge.com> wrote:
> >
> > This is v12 of the swap tier series [1], reworked after the v11
> > discussion [2][3]. In this phase 1, a swap priority is the tier, and a
> > per-cgroup maximum swap priority is set through debugfs.
> >
> > Motivation
> > ==========
> >
> > After the v10 discussion [4][5], I would like to first land the parts
> > that do not affect users, before anything touches memcg, with two goals
> > in mind.
> >
> > - Make per-cgroup swap device selection possible.
> > - Serve as a bridge that causes no trouble when the tier interface and
> >   memcg support are introduced later.
> >
> > Swap priority already gives us a tier-like structure.
> >
> > - Devices with different priorities are used in priority order.
> > - Devices with the same priority are used round-robin.
> >
> > So each distinct priority is one tier: a round-robin group, with
> > ordering only between tiers. The existing plists are already sorted this
> > way, so this series adds no tier list or new field. It only filters the
> > existing allocation walk by priority for a given memory cgroup.
> >
> > This is phase 1. When tiers are extended later, the same view holds: a
> > tier is simply named by (or replaces) its priority, and the debugfs
> > limit becomes the memcg interface.
> >
> > The swap queue of the per-priority allocation series [6] is such a
> > per-priority group. I think that concept could become the swap tier, if
> > the discussion goes that way. Kairui, Chris, Lian, what do you think?
> > Whichever lands first, I can rebase on the other.
> >
> > Use case
> > ========
> >
> > Interactive groups should get the fast tiers, and batch groups should be
> > kept off them. A top-down priority limit is all this needs.
> 
> Hi Youngjun,

Hi Barry.

> I'm also thinking about another use case. On Android, for example,
> people use zram, which supports writing idle or incompressible pages
> back to slower flash storage.

I agree. Once a backend transfer infrastructure exists, this use case
becomes very valuable.

> If we view zram as a faster tier and flash storage as a slower tier,
> this model essentially allows data to migrate from a faster tier
> to a slower one.
> I'm not saying that swap tiers necessarily need to support this model,
> but it might be worth considering if we want a more generic
> architecture that could also work with virtual swap.

My understanding is that with virtual swap, plus a tier abstraction,
an interface(by use trigger) and a migration trigger point (by kernel trigger),
ackend transfer should become straightforward, because a virtual swap entry can simply be
repointed to a different physical entry easily.

With zram, I see two options at now.

- If virtual swap is applied globally, it should not be enabled on
   top of zram, and the migration is handled inside zram itself.
- Alternatively, virtual swap takes over the role of zram and keeps
   a logical size. In that case we would need the interface and the
   migration trigger mentioned above.

Just sharing my thoughts here, not arguing for any particular direction :)

> >
> > Per-cgroup swap in debugfs
> > ==========================
> >
> > Johannes suggested [2] trying swap priority as the tier. Based on that:
> 
> This looks quite clean to me. Sounds good.
> 
> Maybe I'm overthinking this, but I was envisioning a swap tier
> architecture where data could migrate from faster tiers to slower
> ones based on some idle tracking mechanism.
> 
> For example, in zram, slots that haven't been accessed for a while
> can be marked as idle and subsequently written back to slower flash
> storage.
> 
> >
> > - Patch 1 introduces the swap tier as a swap priority.
> > - Patch 2 skips tiers above a memcg limit in the allocation path.
> > - Patch 3 sets the limit per cgroup through debugfs.
> >
> > The effective limit is the lowest one among the cgroup and its
> > ancestors (parent 50, child 100 gives 50).
> >
> >   # swapon -p 100 /dev/nvme0n1p2
> >   # swapon -p 50 /dev/sdb2
> >   # echo "/batch 50" > /sys/kernel/debug/swap/memcg_tiers
> >
> > /batch now uses only sdb2. Writing "max" removes the limit. Limits are
> > keyed by cgroup ID; a removed cgroup is shown as [removed:<id>] until
> > deleted by ID.
> 
> I'm fine with using the cgroup path. In MGLRU, however, the current
> debugfs interface uses the memcg ID, so I'm more accustomed to
> using memcg IDs :-)
> 
> Users can write the following command to ``lru_gen`` to evict
> generations less than or equal to ``min_gen_nr``.
> 
>     ``- memcg_id node_id min_gen_nr [swappiness [nr_to_reclaim]]``
> 
> 
> Either is fine with me, but is there a particular reason why you
> prefer the cgroup path over the memcg ID?

No particular reason. I used the cgroup path during the patch
iterations because it is easy to infer as a parameter of a memcg
interface. Internally I deal with the memcg ID anyway, and MGLRU
already uses it as a parameter, so I will consider taking the memcg
ID directly in the next series.

Thanks,
Youngjun

> Thanks,
> Barry
