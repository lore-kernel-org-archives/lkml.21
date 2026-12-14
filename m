Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=166.125.252.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234909;
	b=aOTV8cnkeDL5nnv8pKH3GsRhsNLo74GymI0P5hBmkQ2Qjj+owzJ9HbkkEZzsAqMK2uwz
	 9I2nrRvleSzSgDzdklJVV76+uF9gC6yBvmc/m/iONEij5rc+lCWJftrrJwMe0GnlLnIar
	 nWy6GV5zyKCB6APKGULCeoo38pImfiI7mE3Fmy/biHCtUgarpDUUJBK+KZK/TKYtCaSYF
	 Fiy2hEP9hb9fdrMkyoFrxXOrlixvPGGL6MZ6Rb6VK1z+05YmavBAC2IB2bxQbFhVQeSrg
	 J1AjkTnYBTtTm6SqmqdW5RgXqw+vvlrm2daOTnevirsh6vaPAmuO3KUPnoTgHO3jhRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234909;
	h=DMARC-Filter:DKIM-Signature:X-AuditID:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:User-Agent:X-Brightmail-Tracker:X-Brightmail-Tracker:
	 X-CFilter-Loop;
	bh=dxbMy6LVypFMbdaq+zKEYjIBzrm+mG/cMsc5L5mD1W0=;
	b=ZK86U5Q0FqsKaUAilosk3QKTYNwleQaOtL/sifUTlKSkDFVx2EAyvQD9oVG3BP9zZesV
	 VGpNyfpkKjUb7Y7VQWUIHj7GGO1f0y5OehQaCHwHco060qwU/bxejUFKVynRaEArPqekT
	 pJAMry3g9FUvkPROSOTimyNhshQJV493jREirZsKj45jm1/nqFUQZa1phebeBVeqqgdf0
	 pt+7oGj+8qLVJ0ovjSuMxPRuJenT7hxVNZLnI17hREqByvVMf9sCUfTuwdBhVz+F0Pjg0
	 DTVoP0bktnidIjHWWbALQ3uKgEf4+mTBKNh6CYYWi9fkpPD37zx3wxFH1EdWY6sFT3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sk.com;
	spf=pass smtp.mailfrom=sk.com;
	dkim=pass header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=RpwRXF5a;
	arc=none smtp.remote-ip=166.125.252.92
Received: from invmail4.hynix.com (exvmail4.skhynix.com [166.125.252.92])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 225BC606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 225BC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sk.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sk.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sk.com header.i=@sk.com header.a=rsa-sha256 header.s=skhy1 header.b=RpwRXF5a
DKIM-Signature: v=1; a=rsa-sha256; d=sk.com; s=skhy1; c=relaxed/relaxed;
	q=dns/txt; i=@sk.com; t=1797234903; x=1799826903;
	h=From:Sender:Reply-To:Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=dxbMy6LVypFMbdaq+zKEYjIBzrm+mG/cMsc5L5mD1W0=;
	b=RpwRXF5a8gvpnO/E1tAlrpS5UKz/4qVxJEDi8qqATVG3KXyOFjgIm0lYdfIMkVZK
	rR17G0iS7h62m1MIpC9PYrZz91QPOWjzXX90PcCkpchLu9XQGXCjsnZUSSQJUTt8
	vE/cL3FxAjRLHFbSSrSqxGG40+cHH/Moa+kGy8PpWz9rMjBA1d7KY6m72Bs8GoXC
	F3oLygck06cjvBYsGAlHlQoowqbwoCOFDnrVo6XbTCSup2idcrC9mfSMo5pXespq
	R8VP5/QB5/+xaEmaH/G2v4r7sQA5uZ8xjsYA9C8712IewPZ6LU56iv7DXjfpO+tY
	qt/zbaNPlNubMkowKXb8Rg==;
X-AuditID: a67dfc5b-403ff70000009fae-c7-6b1fa0d728b1
Date: Mon, 14 Dec 2026 16:55:02 +0900
From: Byungchul Park <byungchul@sk.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Miaohe Lin <linmiaohe@huawei.com>,
	Naoya Horiguchi <nao.horiguchi@gmail.com>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Alexander Graf <graf@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	Xu Xin <xu.xin@linux.dev>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>,
	Michal Hocko <mhocko@kernel.org>,
	David Rientjes <rientjes@google.com>,
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Nico Pache <nico.pache@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	kernel_team@skhynix.com
Subject: Re: [PATCH 05/17] MAINTAINERS: remove inactive migration reviewers
Message-ID: <20261214075502.GA21347@system.software.com>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-5-a20c7610600e@kernel.org>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-Brightmail-Tracker: H4sIAAAAAAAAA02SX0yTZxjF837/3q9Nm73rcLzIJq7GzLCpOLx45gzZlmz7lmXJFrzSC22k
	kVJoXREUtwUmS4GiILgN6QpWwbZCo1AKXZmAtnaAM46psx2zuE4JsEGYhGCqC87WLPPul3NO
	znMuHpFVfSGsFHWGfVqTQVOoFuScfE5xcn3YnqHPMl+lYDvnFqA/sg0Gbzzk4W7gCAuPBn5A
	UFcdE6D7ygIPh37/gwGnrYWBqd4HCAZchwT4qmqCgXh0GEPVzxEWOj0fwol2L4Lw+BkE10bX
	Q/PxEQTdk6cwDPe2YrD1VGCYPOXFEI2FMZy9HBCg5v5pDq732wSYcD/iYfbOu7BUlw5/LTlY
	cPhjHHS03mKh606EB9+tJgyX45+Bd2gJw7TThmG8JspA00+DPNz09PJgbu9moMG9Ai6d8zFw
	+PuvEUxZH0+erzvPwLFrdgEeOEMIlmvqMVTP3OZg/uY9DPbxIA+d7nyYqmwQ4HDlMQGG4i4E
	34Ym8JtbJNeYhZfcrW4kBWfnWWkoaJL81iiW7J4SqdZ8HUtfXprjpUV/PZJ6XJlS2/kZRvJ0
	1AiSZ6ERS5a5G4w0cvwhJ/ljr3+Utl2+NU9bqCvVmjbm7JLnL5z18ntrZQfa+iJMBarCFiSK
	lGymQwOfWpAsiZ3Tt3GCObKWRit/5BMskJdpJBJnE5xCXqW/Wr5hLEgusiREqHNukEsYz5EP
	6GDYlwwpCdDmsRMowSrSgmhb1/4n+rN0tPluMs+STBpZnmESG1iSTp3LYkKWkW00eM+R3LCC
	rKEX+oaTtyjpkVHvL7X8k6Fp9KIrwh1FxPpUrfWpWuv/tXbEdiCVzlBapNEVbt6QX2bQHdiw
	21jkQY8f0/H5Pzu+QwtjuQFERKRWKEfqV+lVvKa0uKwogKjIqlOUfc9n6FXKPE3ZQa3JuNNU
	UqgtDqB0kVOnKl9b2p+nIns0+7R6rXav1vSfy4iylRUotWT1jLf8THZ5c268pOuFC2wPuqgw
	bmqJnTanFYznZfwtrsv6ZGeUe/Gdl57ZsVGvyylIPZKaYsmurp01Lk4Q//spTd4Q2n1wtc+1
	drtjUXf0vay3fOY3yrfa8Svtk7t0WDH6W/90w5RBbvx4S6P3zwJFMDQWfjt7VaMxV7yfM6/m
	ivM1mzJZU7HmX+2J5v+UAwAA
X-Brightmail-Tracker: H4sIAAAAAAAAA02Sb1DLcRzH7/v7387ufqb4qQfOHO52Fc6/Dzl6xO9u58+5HvGAnX6nWQ2b
	IodLc60mkUSbVaO0rEnNKqFik/74E63TdC0mSUfX6YhC03KOZ697//nc+8GHwSX9ZDijVB8S
	NGpFopQSEaItMbqobss81dIHs8B8007BHW8cNHb9IOGd6wwOgYZHCHIy/RRUPxklIf3NWwys
	5kIMBmsmEDSUp1NwQd+HwbivhQb9Cy8OFY7NUFzqRNDdcx1BZ1sUGAtaEVQPXKWhpaaIBvOt
	NBoGrjppcBe2keDzd9NQ2e6iIOvbNQI8d8wU9NkDJHzq3whjORHwcawMh7J6PwG2ol4cqvq9
	JNT1XqKhffwYOJvGaPhgNdPQk+XD4FJHIwkvHTUkZJRWY5BrD4OHN+swyL6bj2DQNLV7JOce
	BnmdFgomrM0IJrPO0pA59JqAkZefabD0uEmosCfAoC6XgmxdHgVN4+UILjf30bExfPlzA8nb
	i+yId38awfkmt4avN/lo3uJI5k9neGj+1MNhkv9Sfxbxt8plfMm9IYx32LIo3jF6nuYNw10Y
	31rwg+Dr/Wu2he8QrYsXEpUpgmbJ+t2ihNFKJ3ngdMiRklovlob0tAGFMBy7gqv48HqaCXYh
	59M9JoNMsYs5r3ccD3IoG8m9MlzEDEjE4Gwzy1mHG4mgMYuVc43dddMhMQuc8XkxCrKELURc
	SdXhP/pMrs34bjqPszLOOzk0dYiZ4gjOOskE5RA2jnN/LpveEMYu4O7XtmDnkNj0X9v0X9v0
	r21BuA2FKtUpSQpl4sporSohVa08Er1nf5IDTb1e2fGfubfRF88mF2IZJJ0hjt0SppKQihRt
	apILcQwuDRXXzp6nkojjFalHBc3+XZrkREHrQhEMIZ0jNidP7pOwexWHBJUgHBA0f12MCQlP
	Q2tXP7Od2NARp+4MJVpXBeSxS4zFJ3J2uAI31qiqfKceHaxcv/xNpHrC2Vf661WDbrTkwdDi
	Yzfe5n+/Ij+570XMhh5Pe3q8MaYAkz9WRef1RsXPZ/YuihwosCPZ9vxk/c6tXuJuwzfZ+6+D
	fl22Z6ZxbkXmioB4rCijw1b6VN8llxLaBMUyGa7RKn4D8g9tenYDAAA=
X-CFilter-Loop: Reflected

On Tue, Dec 01, 2026 at 06:58:57PM +0000, Lorenzo Stoakes (ARM) wrote:
> Over the past 12 months 282 series touched the migration entry, drawing
> 1,328 replies (182 series, 772 replies over the past 6 months).
> 
> Byungchul Park - no replies.
> Joshua Hahn - 5 replies.
> Matthew Brost - 23 replies, 3 over the past 6 months.
> 
> Remove all three as reviewers.

Ack.  No time for that work.  Thanks.

	Byungchul

> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
> ---
>  MAINTAINERS | 3 ---
>  1 file changed, 3 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index e5163bfcc858..64d95ecca4a0 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -17644,9 +17644,6 @@ F:      mm/workingset.c
>  MEMORY MANAGEMENT - MIGRATION
>  M:     David Hildenbrand <david@kernel.org>
>  R:     Zi Yan <ziy@nvidia.com>
> -R:     Matthew Brost <matthew.brost@intel.com>
> -R:     Joshua Hahn <joshua.hahnjy@gmail.com>
> -R:     Byungchul Park <byungchul@sk.com>
>  R:     Gregory Price <gourry@gourry.net>
>  R:     Ying Huang <ying.huang@linux.alibaba.com>
>  R:     Alistair Popple <apopple@nvidia.com>
> 
> --
> 2.56.1
