Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933280;
	b=XS7bCKNOLu9IJlmH1+vr7iqGTBwBrhahM2W+FxUkxFHHPbrvXQkT8YOx6xA6VgylnYiB
	 XOB09AdTnP6KXCqhHcrjslVe6wv7e1duC6qa7hTX9ArHbBfJe3DYSfWdB+ONJ12tnzeyD
	 Yi4A5YYODIUCFErovYtICX62UKFHm2A4nsTU5OyM5TrwZGeELwl7KXaetFUAMUUMP7xrH
	 RcXb0IhKXRSVIMEqDU5VKVxTubZ6IANheBo2rxRJIhwxBtuht2EbA74YkUEuvZYOBVEsi
	 8nVPVxH6LZFDk08ESQJoweO9Nhx9VfsvmyUVBprTFmCCPJEi5UGj7P2S35o+StCPSkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933280;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rWdJVPvUyXiCuz/GFiBI5a9HLeEnhO5S5tLEYWatVnM=;
	b=kC9AWOJEM2NU+7FfiIu43AWFIHIX+DC+/8eS4u/7uTiWoQ/iQCOinYhxRoW25F9Q+gWa
	 9xKV30jgIsNa+4+N8oMLWNHYcIq+XSCFp3QvDDeTTTIpezzSbHqahsLRTJLDpuAXWwfbO
	 pvgWcsG793I52ky+EFlNPWVrpLQ2i0iTLDjJHKAURuaB+Tv1lrwLuewMKMEFmTFAXnlj0
	 GY2LEqpX/7Z/4OesP1xFfblyqx3uRsanQQ2/4SNS0i3nLTgj9VB/GeLnFLTUMmZSdQSih
	 Xs0vmyX9IQ1A9g+2SAlxb+TdbkERwndyO7EBuSYrPdQipnj89CN7zcLgfrDdd6UpvVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRjKIR3C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FF6606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRjKIR3C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D66B41F0092B;
	Thu, 10 Dec 2026 20:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933280;
	bh=rWdJVPvUyXiCuz/GFiBI5a9HLeEnhO5S5tLEYWatVnM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PRjKIR3Cbt3iLt4m4MjVFPPu0uHzQp1Cy6dXIB95S96SaIUxucJlCKU3dNCYeHg/9
	 XRtAxli/ZtzH40N/ToORvKVuXggHvJtPchJVhlykqKyEJhvH/nRmxjXjBVjMFYlT3R
	 RHyHK/5zguOs/epzgNte2ZxZm0/+Wc3DtqnR8p1447+GuAdkxSTw/EN0grryETPbc3
	 2Jlc/APHBU0JhJN2lVtuCXNDadB1tu5wUEzNSUaqwAn8ZfHbo2mS8hIiIOnt6CielQ
	 7uuYjCdXErMMcVyes6xWEc6+yRV+lAApjgxq8Kmt8VPx3nners1YJzu2BhOEqikLwh
	 Z73Q3woP5pt0Q==
Date: Thu, 10 Dec 2026 20:07:40 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, David Rientjes <rientjes@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Muchun Song <muchun.song@linux.dev>, Suren Baghdasaryan <surenb@google.com>, 
	Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, Rik van Riel <riel@surriel.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 02/17] MAINTAINERS: remove inactive memcg maintainer
Message-ID: <axsEwETpY0lorZSe@gremlin>
References: <axHNXbFRzigP0e5I@linux.dev>
 <axcDUOjhaLGK3-0c@gremlin>
 <7ia4cxrcizu4.fsf@castle.c.googlers.com>
 <axrj5JJbBDtYRdjU@tiehlicka>
 <axrlo3Bt1EnMX7gN@gremlin>
 <CAO9r8zPvLNp46K-6sgeBSLKcJctUOw_+UqSyA1HxWhQeGs1t9Q@mail.gmail.com>
 <axr09x_uHPbyGMqF@gremlin>
 <CAO9r8zOadgaVHkbtp58dOYzvCA=ALyRzTBaGOHh_NXhfdod_GQ@mail.gmail.com>
 <6b61a4e0-40eb-49b7-9473-2e067111adb3@kernel.org>
 <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>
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
In-Reply-To: <CAO9r8zMUDJxtSR08ZmXS1QFnP_NPhkoORXnTaRsx0nWwfHGb1w@mail.gmail.com>

On Thu, Dec 10, 2026 at 11:57:03AM -0800, Yosry Ahmed wrote:
> Some comments on the series made it seem like this was a data-driven
> decision that was kinda already made, not a discussion. Maybe I
> misread the room :)

I conceded a methodology change as a result of discussion in reply to you
earlier in the thread, so clearly there is discussion to be had here :)

I think any attempt to make changes like this is liable to cause unintended
misinterpretation and I'm sorry for any upset or perceived disrespect, as
I've been at pains to point out, that was not what was intended, at all.

Personally, as always with everything I have done for mm, I am doing it to
serve the community, even when they are difficult or painful things.

Having said that, I apologise if the approach was perceived to be incorrect
or disrespectful.

I outlined the reasons why I felt this was the most sensible way of doing
what was best for everybody else, but I am only human, so perhaps the
reasoning was flawed.

The hope overall was to keep MAINTAINERS up to date and to encourage
engagement and to maintain the vibrant and excellent community we have in
mm.

--
Cheers, Lorenzo
