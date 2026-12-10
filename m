Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932637;
	b=pCxWJBIDDb/niM3lINDUbs3g//I8inI+qdgG0yxhUugKMX3Mmsn+NwuYDLQxweRCnAyd
	 sGLEW+uBLDXgMxtuskpxf4FPOV1/MnoFaYLfuTeFszfdCZlaBbhQBioEGcpGnOHLUdaCe
	 okfsV0CpJdxwnA1hmkZuhHPnuXtbPD22q40iCfWpM44Fil/U110tDKrf8Oeqa6zUFSYgS
	 NeJjcmxu4xWoLPZDpe1rjiT4Kj8AkjSt8afKEnYMvllq1gayTbOcAkK9U07px3TQkSYoE
	 VRrnAw7D9BfzVAgS68ODiznkxpfDh4CmslNc4jZ+ZpJ7v7CFAdirSVc+x02B+EfXKxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932637;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bVmB7WdMqgywhQLRr+p6tvomVyrAkpgYO94TXVYPx/U=;
	b=ieYC9R1LU7IPJwYnl3UjNCfSLe8w+hq6yxZaOdR8D+DEBMrEsZ1TMAct2QIv2OUujoyF
	 MDf6OJZGQX11cLLSmeAe8FdHFyKibxOz7BRrJD+pw9dE8T2JoEcVy60HNdnOC2H4wabGQ
	 6vayDMCfsM6KRzsuKlELo1rCHDGtLBpLMxaLhVcokuKvpsFKMOJ0LBMiYEEZXqCpGWHHm
	 iSR6ObRClziO8AJmT+JIPNZm95DGAfQma1+iqqFiQdykvxwqw8Nk1ZhVzW3G8P33n93Fr
	 7jC8HwIF1JgICWNsCs2Y7dOJRT0UpTVLzathiHVXZbJmOzK3fTIeDrex2Wgphvh9xpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hatEkoK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31939606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hatEkoK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5F771F00A12
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932636;
	bh=bVmB7WdMqgywhQLRr+p6tvomVyrAkpgYO94TXVYPx/U=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=hatEkoK/4yIbOI5pFMSoLTIzH0tEEFc/28dKxLoQBbQ3pcnR2wHCF1Rwrbb6B7bJk
	 VEC4tBTy+VnSGLE0hfYzlexOrUyMJkN5Kgv4tCcHOxafc/3shaTuVaZ8dgqpQCXzH9
	 YNfq4++EyD3EZxFUVwONMq28JAtBzxHQYIF/p95ewYIOYW71VR5yEyJbLq29vHVlc2
	 AG8XVxf0Uy2lmmfs8X+CW0TF6qNwMM4kVSGmi8VwTQonToPN1aW7ZXGiwH7+urI+Tc
	 bZ5KQ/xFBwnD+5v0nFNulZSehauqlQuo4dc0OtPdsdi/yxl07A/3Wab8Xh7humF35f
	 KNCCELV0aDKlg==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5552751333so32775366b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:57:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHpgA68/Y+oW1VQOp3dE9fnHS7a7RVj6jVFJQ4PJoLYy5Wak3tGlgwxOyc5ySJIXDhn+J3W74th/1uLKjY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEd9DJEalituLDb7j6v1Ghrj3SrpqP+LkqOXzBlIH2A+gSx6kD5
	YUi+kIrf0m+uQCWk3ROghRUblSi8tjJt0tYFpzwxSRVvwuQluEwgLCQptq8BZ69gsEBeewIC2nT
	zem8154iaYGvUQL0A1A7x0sOZGgFz4Xg=
X-Received: by 2002:a17:907:930a:b0:c55:6b54:5ed8 with SMTP id
 a640c23a62f3a-c55d10e6c05mr22451566b.12.1796932635625; Thu, 10 Dec 2026
 11:57:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-2-a20c7610600e@kernel.org>
 <axHNXbFRzigP0e5I@linux.dev> <axcDUOjhaLGK3-0c@gremlin> <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka> <axrlo3Bt1EnMX7gN@gremlin> <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
 <axr09x_uHPbyGMqF@gremlin> <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
 <6b61a4e0-40eb-49b7-9473-2e067111adb3@kernel.org>
In-Reply-To: <6b61a4e0-40eb-49b7-9473-2e067111adb3@kernel.org>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 11:57:03 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
X-Gm-Features: Aa3M54rIAHqLRnzOU4dBgiFKpPRngjr8F0FLhwH0vPdenL9CqtQi4nDG1YN-Onw
Message-ID: <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
	Matthew Brost <matthew.brost@intel.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
	Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
	Kiryl Shutsemau <kas@kernel.org>, Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 11:52=E2=80=AFAM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 20:33, Yosry Ahmed wrote:
> > On Thu, Dec 10, 2026 at 11:26=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@ker=
nel.org> wrote:
> >>
> >> On Thu, Dec 10, 2026 at 10:24:30AM -0800, Yosry Ahmed wrote:
> >>>
> >>> FWIW, I agree with Michal here. We can certainly use stats to start a
> >>> discussion, but I don't think it should be the ultimate decider. It
> >>> should be the people maintaining/working in the area, who probably
> >>> have a lot more context about why certain people could be inactive.
> >>>
> >>> Yes, maintainers can be reinstated, but it might feel like an uphill
> >>> battle that isn't worth it for a lot of people. If someone has to ste=
p
> >>> away for a while and then have capacity again, it might be
> >>> discouraging (or just not worth it) to have to fight their way back.
> >>> It's easy to lose people this way.
> >>>
> >>> Not saying maintainers should be for life, but that people should tal=
k
> >>> about it and decide, not solely based on the stats.
> >>>
> >>> Just my 2c.
> >>
> >> My feeling was that over a year you'd even out the totally understanda=
ble
> >> situations in which a maintainer might temporarily not be able to enga=
ge.
> >>
> >> However, thinking about it more, I think I was wrong to front-loaded t=
hings
> >> here for 6 months (I was hoping to get a sort of rough trend that way)=
.
> >>
> >> So I will send a v2 which considers only a year without the 6 month
> >> front-loading.
> >>
> >> I think in light of this in particular, that will leave Roman excluded=
 from
> >> the series in any case, as it's clear that such an agreement does inde=
ed
> >> exist between him and his co-maintainers.
> >>
> >> Again, to highlight, this is purely a statistical thing + not intended=
 to
> >> be a negative reflection on anybody whatsoever :)
> >
> > Thanks for reconsidering, but please see Roman's other response (which
> > I also whole-heartedly agree with). It's not just about the time
> > window.
>
> Well, to a big degree it is.
>
> As I wrote in my other reply:
>
> "
> Maintainers that are permanently inactive are not maintainers anymore, I =
think
> that's clear. I'd consider 6 months already borderline ... but life is fu=
ll of
> surprises so there can be valid cases where that's not the case.
> "
>
> So sure, if we expect people to actually maintain again soon, there are
> certainly cases where we should have exactly this discussion.
>
> If this whole discussion encourages people to actually maintain again or =
review
> more, that is *great success*. Lorenzo's push then actually helped remind=
 people
> what they signed up for.
>
> You say "that people should talk about it and decide, not solely based on=
 the
> stats." -- and that's precisely what we are doing here I would say?
>
> I mean, this is patch review. This stuff is not committed upstream yet.

Some comments on the series made it seem like this was a data-driven
decision that was kinda already made, not a discussion. Maybe I
misread the room :)
