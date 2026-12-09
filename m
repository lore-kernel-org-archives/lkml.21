Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789681;
	b=sd5xW9xEqvmf4of6MECIkglASO3KmV+hal/A8enpoZowos+HdhGMjYtUYJrrqzyjE7hb
	 0Pb6B4RYqCTtkq0zCfeFKlsJ5wljmMl6niwuOrcHgZKwoC528MBsz1QfDCLL32PipEAMh
	 GWMY5QHbKKUBK2BrRI0tIVn7XSHdVCYLWfcOOEEXuT86q8Qjl418ogX7k4JysQa5288r8
	 Q9ia/BSLsqKKFta9RYGkTXZfccesipbxpprmtD3SNfaPAiIpaKknccIDlig5sQImdexTZ
	 TF2XgMJw/tMGZ7wk+mpXTX5DrC8gI0JIi/yWFSsl5I8GsgBlJUcqoocq8GxfAfUHr5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789681;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=sQaE2PfP9GbT2rxHE7wYs+iSItqIqAPZhUgFEez858Y=;
	b=n5IdJxejKLQSq7zduVjFS71lrXT5+SNydkNr1NhvL56w4e803upiCkPFFAT6GdazeG13
	 IyN7s7ofeM0Bw7BtQPhH9swA91EgX/pNbW/oMkpoB7/gB/m+sEUR+wq3L9D/Ut2JAC0F9
	 TOXfDvgob0LSz2F07vuy5yuQfO7eB50QcsYcq3CLOCH6tWq/Rf7lK9wET+sHKff5OtHPO
	 CueiTw/itZpHdwKYPPijO/k5H3yIhvEbCMaqVW9M1qWgraxCEfw9Zb46IrBtUmT88OKUC
	 BKL+tdplCyA8g/GhsH/tfvzyRpHtEOYtlRpv6+4NuXg1OUTNnCUa3qQxDMjcv0YC/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.53
Received: from lgeamrelo13.lge.com (lgeamrelo13.lge.com [156.147.23.53])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F09D606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 04:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F09D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgeamrelo04.lge.com) (156.147.1.127)
	by 156.147.23.53 with ESMTP; 9 Dec 2026 13:14:37 +0900
X-Original-SENDERIP: 156.147.1.127
X-Original-MAILFROM: youngjun.park@lge.com
Received: from unknown (HELO yjaykim-PowerEdge-T330) (10.177.112.156)
	by 156.147.1.127 with ESMTP; 9 Dec 2026 13:14:37 +0900
X-Original-SENDERIP: 10.177.112.156
X-Original-MAILFROM: youngjun.park@lge.com
Date: Wed, 9 Dec 2026 13:14:36 +0900
From: Youngjun Park <youngjun.park@lge.com>
To: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <her0gyugyu@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Johannes Weiner <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Yosry Ahmed <yosry.ahmed@linux.dev>, Lian <lianux.mm@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v12 1/3] mm: swap: introduce the swap tier as a swap
 priority
Message-ID: <axjVrPF6qkUJU+Yk@yjaykim-PowerEdge-T330>
References: <20261202084826.2131931-1-youngjun.park@lge.com>
 <20261202084826.2131931-2-youngjun.park@lge.com>
 <CAGsJ_4x_2NZd84G2ymDmVunM-w0O4bTWNvFzTYonDGpcU937dg@mail.gmail.com>
 <axgOwnOPFp1GHCCB@gmail.com>
 <CAGsJ_4x5R-og8ietbytY2zSi5QMy6sfqqeX-T-Krqpwo8+QZPw@mail.gmail.com>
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
In-Reply-To: <CAGsJ_4x5R-og8ietbytY2zSi5QMy6sfqqeX-T-Krqpwo8+QZPw@mail.gmail.com>

On Wed, Dec 09, 2026 at 04:04:50AM +0800, Barry Song wrote:
> On Tue, Dec 8, 2026 at 10:06 PM Youngjun Park <her0gyugyu@gmail.com> wrote:
> >
> > On Tue, Dec 08, 2026 at 04:25:48PM +0800, Barry Song wrote:
> > > On Wed, Dec 2, 2026 at 4:48 PM Youngjun Park <youngjun.park@lge.com> wrote:
> > [...]
> > > > +static inline short swap_tier(struct swap_info_struct *si)
> > > > +{
> > > > +       return si->prio;
> > > > +}
> > >
> > > I'm having a hard time understanding why a priority is a tier and
> > > a tier is a priority. Treating the two as interchangeable seems
> > > rather counterintuitive to me.
> > >
> >
> > Hi Barry! Thanks for the review.
> >
> > Up to v10, a tier was defined through a sysfs interface. Here the
> > helper simply says that a tier is the set of swap devices with the
> > same priority.
> >
> > As I have defined it, a tier is one group of swap devices with the
> > same service speed. Devices in a tier are used round-robin(possibly changed when we introduce interface)
> > , and ordering exists only between tiers. A swap priority already works
> > this way, so each priority is a tier.
> >
> > If it still feels counterintuitive, could you point me to which part?
> 
> My understanding of tiers is something like tier 1, tier 2, tier 3,
> etc. Typically, tier 1 is faster, smaller, and more expensive, while
> tier 2 is slower, larger, and cheaper.
> 
> Also, with tiers, we usually have some notion of promotion and
> demotion. For example, if I wanted to enjoy life a bit more, I
> might choose to demote myself from a tier 1 city to a tier 2 or
> tier 3 city. :-)
> 
> I find it rather counterintuitive that tier 100 (priority 100) is
> supposed to be faster than tier 50 (priority 50). And why would we
> even have such large tier numbers in the first place?

Hi Barry,

Thanks for the detailed explanation :)

Numerically, I think the semantics are the same. For visibility, we
could expose proper names such as "tier 1" and "tier 2", e.g. in
/proc/swaps, and in a future memcg interface as "tier 1 (priority N)".

> >
> > > Would it be possible to drop the tier abstraction entirely from
> > > the code for now? We could simply have something like:
> > [...]
> > > This would make the code more intuitive. We can always introduce
> > > a proper tier abstraction later when there is a concrete need for
> > > one.
> >
> > After working on the swap tier concept through v10, I settled on
> > defining a tier by the priority itself. I think this also lines up
> > with the per-priority allocation queue from Kairui and Lian.
> >
> > My use case would still work without the tier abstraction. But I have
> > been proposing it as a use case of swap tiers all along, and I think
> > the current proposal fits it well.
> >
> > What do you think?
> 
> Your use case makes perfect sense to me, and I'm perfectly fine
> with using the tier concept in the cover letter and changelogs.
> 
> However, if the current implementation doesn't fit the conventional
> notion of tiers, I think we'd be better off keeping the code as
> simple as possible for now. We can introduce a proper tier
> abstraction later when there is a concrete need for one and when
> the concept makes sense in both the design and the code.
> 
> For now, I find that it just makes the code harder to read and
> rather confusing.

I think defining the tier concept the community has in mind through
priority would help alignment later. Using priority as the term does
not conflict with what tiers are meant to do. For example:

 - fast tier -> slow tier migration is high priority -> low priority
   migration;
 - a fast tier is a group with a faster service speed, so the higher
   priority is preferred when swap entries are allocated.

It also means no new infrastructure is needed for the tier basic infrastructure.

That is my preference, but let me explain how I got here. The
direction has shifted a bit from RFC to v13. It started from my own
use case, and following Chris's feedback it was framed as a tier
concept. Since the community seemed interested in tiers, I tried to
push my company's use case while also refining the tier concept and
aligning it with the community. As a result, two things are mixed in
this series. landing the tier concept, and per-cgroup swap control as
a use case of it.

If you think they should be separated now, I can do that. Removing
the tier abstraction from this series is not a big problem for me,
and I agree with it :)

I respect your opinion. Since I have thought about tiers over that 1 year,
I would still like the community to review the idea of matching tier
with priority. So my plan would be one of:

 - Drop the tier abstraction in v13 (Chris, your thoughts?)
 - Introduce it together with Lian's patch
 - Introduce it after Lian's patch, when migration and the memcg
   interface come in

Or, if the idea itself doesn't hold, I'd like to hear that too, and I
am fine giving up on matching tier with priority.

Thanks,
Youngjun
