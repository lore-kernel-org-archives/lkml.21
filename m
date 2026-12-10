Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931212;
	b=SQ56/BH91wiwIcY1kxxLUpLnhQbje6IPMU+7fu+5Nz9iytoykz6K7qgf2zZ9s+osfyap
	 5gIRxu8XhD/8FZ+ynq6zITnkYmjcfB1/KVKrtX/F5AXEbsEfNxtBWqJcT/3+J2vvf+P08
	 8Y+RUQg26XA59odpgKGniBROfI5v/GMcVRcFWjewwW8eBvPlhLRTI8XojDBazSOc8g+o5
	 FO+gU6GQ3S6xBi/s1YSJWZEXJ45zKXUUuXV3wHzikOK0rHoUQAnx6wxiS30Erh+DflKBT
	 PWj45qu2PhTFc0X54yn/0alGAp7/+Lp8qqCKj055GapMjPubD2vy5cWsO5skQhrAM5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931212;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZcUjpPCNYzBxhF8+Eqe5hv8QXYCID8ZaPrSfQ7uGakc=;
	b=qKIw0+0I9N9kwPG0CMUwnJdLydGVXTa7jRKtXVqsJlT8VEFz4mcn8GxymNC31YxsmBkB
	 dg60OeLhfN3BfZ+0tfdCXcYzSsJapaFK9nWzD13leKmpA9Yts3uuj4igGiFgBpFalOiIN
	 PBYSemcB8asH3agVbHgTkQbmBDEB5vdZ+SX3id0E4Ujh63qWO07lsy/Aehvrxc8uCD7jt
	 +pmuyCzAtSTExkSxBxbPegq/6hUHQrB4MHOB+DoNotF9g3rOORcEEvo/eZOsDIaAvJYWV
	 HPKaHtWW5Qo62CrhSgJpO2ZSCJr+wXvn0WxuoGa9/Pednawuux7t4zFYSHGBNbdEPlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPh4WxjL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5E0606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HPh4WxjL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FF981F00A3F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:33:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931212;
	bh=ZcUjpPCNYzBxhF8+Eqe5hv8QXYCID8ZaPrSfQ7uGakc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HPh4WxjLDX8IbKapG5AS46E+vq6sprbqPPpVDeQi61ZYboxFAD1a6QcedokU90Wr8
	 Kl9A/iJDP2HB3Q632tbY5lrEKasu1l3sdDyrydie0S7yMilYXuAFnvvNYFSP5kfb37
	 DpNiFZ7zzu40feVJyUAmpzokbN8ar+UMk/8uFpid+XcwZFXX/3c18HI2jXPYFoHDJd
	 YfgofNOqMKtN1JTWrNtmR8erR3dDUvT3T10lJ3I5mberLl3RyfFMBZkQkXw+ddLED7
	 HHVsE372ijX51HVecv1DLwil///EipJQPvZAP6yijyzB93l/59pFyGBNATMu2LBR1e
	 tlGhksXq/tJ4A==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5545be03b2so31274266b.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:33:32 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFd4KNylaM1VHbOY4E6+0LP4rMewOLrveDTOooiAB95430Tf6ciN/pqxgTmSqnYYHPjnd8smNBG03cRCY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MSN+bQJEQ1aEEyb7wew/uzUOzSneLFYvWNYqDw1V+mlWuwbk8
	OXBXLgz2UKdlF2riCZo9N4LQJxW2tWrc4gE4cjoUX5txoJlFcqp8X5U/BhZN/Nrqo+7uUydm8gG
	nE61i3EvGHGF/XQ0yNggCg3ZDLEPpwIc=
X-Received: by 2002:a17:907:7291:b0:c42:2d07:4c38 with SMTP id
 a640c23a62f3a-c55d1165e3bmr16059866b.26.1796931210783; Thu, 10 Dec 2026
 11:33:30 -0800 (PST)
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
 <axr09x_uHPbyGMqF@gremlin>
In-Reply-To: <axr09x_uHPbyGMqF@gremlin>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 11:33:17 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
X-Gm-Features: Aa3M54qv1H_jaoqQPr-3qg8-CfztGuGK4jkWokI0cPig3UVWuB2mOLA29V-lt0c
Message-ID: <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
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

On Thu, Dec 10, 2026 at 11:26=E2=80=AFAM Lorenzo Stoakes (ARM) <ljs@kernel.=
org> wrote:
>
> On Thu, Dec 10, 2026 at 10:24:30AM -0800, Yosry Ahmed wrote:
> > > > That being said, I do back up Roman as a co-maintainer and I am not=
 a
> > > > huge fan of stats based nominations and more imporatantly
> > > > de-nominations. Stats might be good to start discussion but it shou=
ld be
> > > > a personal decision of anybody involved.
> > >
> > > The problem is, if it comes down to personal decision only, that's th=
e same
> > > as saying an M: entry is for life, and at that point it stops being
> > > meaningful.
> > >
> > > I think establishing that maintainers are at least minimally active d=
uring
> > > a year is a sensible minimum, and stats are the fairest way of doing =
that.
> > >
> > > And nothing prevents somebody who finds more bandwidth from being
> > > reinstated as maintainer in any case.
> >
> > FWIW, I agree with Michal here. We can certainly use stats to start a
> > discussion, but I don't think it should be the ultimate decider. It
> > should be the people maintaining/working in the area, who probably
> > have a lot more context about why certain people could be inactive.
> >
> > Yes, maintainers can be reinstated, but it might feel like an uphill
> > battle that isn't worth it for a lot of people. If someone has to step
> > away for a while and then have capacity again, it might be
> > discouraging (or just not worth it) to have to fight their way back.
> > It's easy to lose people this way.
> >
> > Not saying maintainers should be for life, but that people should talk
> > about it and decide, not solely based on the stats.
> >
> > Just my 2c.
>
> My feeling was that over a year you'd even out the totally understandable
> situations in which a maintainer might temporarily not be able to engage.
>
> However, thinking about it more, I think I was wrong to front-loaded thin=
gs
> here for 6 months (I was hoping to get a sort of rough trend that way).
>
> So I will send a v2 which considers only a year without the 6 month
> front-loading.
>
> I think in light of this in particular, that will leave Roman excluded fr=
om
> the series in any case, as it's clear that such an agreement does indeed
> exist between him and his co-maintainers.
>
> Again, to highlight, this is purely a statistical thing + not intended to
> be a negative reflection on anybody whatsoever :)

Thanks for reconsidering, but please see Roman's other response (which
I also whole-heartedly agree with). It's not just about the time
window.
