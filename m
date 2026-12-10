Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796927084;
	b=glsLCiMEpccDvaYntqbAj4r73aCTwzH8QIq9EVFQHtfrHSnt8RuZoj+E0EkgjDsDUkKK
	 my2vrx0bn0ksjtBTqSiJyIG8nsxAYz/Pl4H/sVR2DDnW4J4tdmJov9s66h0xAupTkulwK
	 Y8D/chQYZ1W8PwPJyFOcedY/VPpozayT15T9DiaiCM62yhkWGUNLugE8xY0Jr0t3izuhw
	 axh2crUVL4E5cJri3xSQanCXGJsHybQmwvqqxRUriICIg5jewL0vGWXqupK9LPDpwTeo+
	 RPCUwMIvULX3wv7DEySVUOw5piLofFEm27Onkrox8xvGdQbJRZ26zx0xQ4TEhpDBTuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796927084;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=tTdadvfhFh6oLOc/rI7NLNpYm3OykIzsvztUm8ZG4lY=;
	b=IljeiI+/fhJTAUXdwx7bp9TgmnYOvRq5kIhUVVWjg4N+R/bAG8X366FOqVHRAMERzjPS
	 5FmvcE79qoihZfrqUKMW1FlPA61NuUvXFiYM5KIAevEKNTM5ZlF6rjy0tlLqNog2ciX/b
	 9Rxrmwa+zGUvTUjNQ3wD+COM63Yd5WyO5elcf9lMsc6AJ66ly65EM0oPI76ioYAz+Pty3
	 KziFsll5h7QpxUo+vVMOVhLXeKUxCeByktf+VYRMaZ3okE+/u9MCKv3PW8WVVtN9k/xc7
	 5w97fBmHLnnQ045I/qY+VeoPzeurw/vnFZ4aVOJUij2IbTK359lk64PZR1JK5M17OpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1y1eAHA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2756F606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d1y1eAHA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025411F0092B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 18:24:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796927084;
	bh=tTdadvfhFh6oLOc/rI7NLNpYm3OykIzsvztUm8ZG4lY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d1y1eAHA9t7G3CC/isQi9HTnilfj4URv8JVVI0ke9I8xGUmpZWoknewNVSkc2PHMT
	 Y8nE0njsA6AR33gGTOvTfaQ4R7LZp21UdUxpOiP/RFm0wuPpc5xqGluQQwS3wsXGm7
	 eo0/iNGf5DEC4EywqZNRox+a99aJ60x4Ul3zi729yr7c0wMzudvtRR4XclYsAEP6GX
	 vFZXIgEE4ohz3nwkoFSfWTLLWKd7A5lTBbZXCkvJ17B9C0rqVBfg8vITjIzjfagSey
	 +0QgRSJC29ZuMzsjZ0vYEROGLk7RevQM4KMuwAw7q4N83zpJTy5zlNY9sLZ8fjhRG/
	 NLLBLNgY56ZFQ==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c559e9bf774so16192766b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 10:24:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEXc5y9Td5RjFSgR8sgvBINvxvD+27y3/a0hep6Yp5S+8PI7ZKpBw1ujT8CZ3vhpTxDk7H0l2crOAuVkT0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/go/HvGwQKxOIimumXyjmTAARIsKumCnMjyCrdT41SS9vZMOAd
	SVJaW49/Na/AW221OpmIpOND8HsnAJrUBLlVsRU52h1aLoocT5ZikinKa6gKSvXwQ8OXILDAvgi
	Yir2LRWLS6CtnbKe3bNeHPbA8ghS5OXE=
X-Received: by 2002:a17:907:7b8c:b0:c4c:eb16:4014 with SMTP id
 a640c23a62f3a-c55d0cd3cc9mr8420466b.1.1796927082551; Thu, 10 Dec 2026
 10:24:42 -0800 (PST)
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
 <axrj5JJbBDtYRdjU@tiehlicka> <axrlo3Bt1EnMX7gN@gremlin>
In-Reply-To: <axrlo3Bt1EnMX7gN@gremlin>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 10 Dec 2026 10:24:30 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
X-Gm-Features: Aa3M54pUR5VUKJ9ZcODEvido1ftaFs3QlS1itqcPxowgeSQ92_jfOgqTLWUktR8
Message-ID: <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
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

> > That being said, I do back up Roman as a co-maintainer and I am not a
> > huge fan of stats based nominations and more imporatantly
> > de-nominations. Stats might be good to start discussion but it should be
> > a personal decision of anybody involved.
>
> The problem is, if it comes down to personal decision only, that's the same
> as saying an M: entry is for life, and at that point it stops being
> meaningful.
>
> I think establishing that maintainers are at least minimally active during
> a year is a sensible minimum, and stats are the fairest way of doing that.
>
> And nothing prevents somebody who finds more bandwidth from being
> reinstated as maintainer in any case.

FWIW, I agree with Michal here. We can certainly use stats to start a
discussion, but I don't think it should be the ultimate decider. It
should be the people maintaining/working in the area, who probably
have a lot more context about why certain people could be inactive.

Yes, maintainers can be reinstated, but it might feel like an uphill
battle that isn't worth it for a lot of people. If someone has to step
away for a while and then have capacity again, it might be
discouraging (or just not worth it) to have to fight their way back.
It's easy to lose people this way.

Not saying maintainers should be for life, but that people should talk
about it and decide, not solely based on the stats.

Just my 2c.
