Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263803;
	b=KPCpVfocEwvaC2M5nG5j1ypwdNBLBm1PI0WnafrZHjQU3s//HjysS7NEqroc74RqK75s
	 Y21Kaas3g/D8UCq7zbSSzFfU0xrbZUJkSTP25NkBIoW07cQjRTW5dqCilzD6zdwsCpuQa
	 GnqPwvDBbPXSn0CmbcPDrRhCO583FVya0XanUzVZ7YtXiMoxBNIUuBGzMFRMDESCpS+CI
	 fdHQ1UL5mK68nt1+3N8/3L2vBHga9boRA9Lvng9nT0lslKtB5CMKQVrzTvBGCsZ9VcQJc
	 ojDBjV9H++GiIOgYo6pWeB84w/Em/KTyX5BTQ1fY9t7HkVWFanuBidUrMTrGC87oGTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263803;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jvH8plqYzr8vBG0x3pYBwd7uShkAwqHeWWfvCaA6q5g=;
	b=cS914sMrnUaN9rrXUHA/MvoK11qWmqPh+2HqiALClXPgjQ7TnkaK6hLasYoNneUKopIY
	 Gyogl3k/6Q+GVYk8HwtlZBsRMZwZhk/2OIKiqQaYexTmXZ9UY1ErzefWj/iroWij2ZYvI
	 G9AQXS7PBJRS8CZWOFdXa60ArZmRwatvCOoWDQqk72rxD64NEy8l/vijkXic71+KTxkK/
	 8Qpotnj5ahQ0g0QLrs80xzc+PC9CSg30XMMi91i/eUwcdp39ryPO+opTgEocjMUy4RLPd
	 vCAQU33d6Na4IZ1QFysuEhBZdrqCZsE10Izijn10nq+zh2WugA0vCVybE8qOZ7FvlBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GALbAnh0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D90606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GALbAnh0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEAC41F01564;
	Mon, 14 Dec 2026 15:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263803;
	bh=jvH8plqYzr8vBG0x3pYBwd7uShkAwqHeWWfvCaA6q5g=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=GALbAnh0R+nrI1HZ5F7r8ZrBcIrdzuZpEHxziujI5+4FGNNWsrhWUoW6DiMdBwTlk
	 2oQCcqM/OHGeg9C1g5sVPCxfyTWvNLKGdLmzw+Y9acByQovZRXX8KNmE6ANR26GcKq
	 4GoKHBnHIfmvHWS5DvENV78F2NqTUbsEr+g/PSMeGDznQrwKDiNtUQZ5DNDH43tV1L
	 VvKKyIpZOzXqow48PlpTl4vaoZOhw7/Qhte8w7cuXw5uPBHHpbiivBXOkSeMsqWNrm
	 /dTSR80A0Va1Uhe78yKmfaD2Vrlnh5nwb36i1hd2o+9DDsufVdzfr3j+q5E8WkBXNc
	 fbA5Zw7vGxQtQ==
Date: Mon, 14 Dec 2026 15:56:29 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Liam R. Howlett" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
	David Hildenbrand <david@kernel.org>, John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Michal Hocko <mhocko@kernel.org>, 
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Chris Li <chrisl@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Youngjun Park <youngjun.park@lge.com>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 11/13] MAINTAINERS: remove inactive THP reviewers
Message-ID: <ayAQwiCzMafd7TLO@gremlin>
References: <20261214-cleanup-inactive-mm-maintainers-v2-0-01225afefe67@kernel.org>
 <20261214-cleanup-inactive-mm-maintainers-v2-11-01225afefe67@kernel.org>
 <af5uyxglt6ls3fmo5avl3apnlvjujkv3bto552x774euy27bv3@sfftc7bhglsb>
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
In-Reply-To: <af5uyxglt6ls3fmo5avl3apnlvjujkv3bto552x774euy27bv3@sfftc7bhglsb>

On Mon, Dec 14, 2026 at 10:32:18AM -0500, Liam R. Howlett wrote:
> On 26/12/14 10:13AM, Lorenzo Stoakes (ARM) wrote:
> > Over the past 12 months 624 series touched the THP entry, drawing 3,696
> > replies.
> >
> > Ryan Roberts - 7 replies.
> > Liam R. Howlett - 10 replies.
> >
> > Remove both as reviewers.
> >
>
> THP has a lot going on.  I'm still following along and periodically
> attending the meetings on the (many) plans, but there are plenty of
> reviewers listed and actively working on parts of this that can provide
> insight.

Ack, absolutely. You don't have to tell me how overwhelming THP can be ;)

>
> For my entry:
> Acked-by: Liam R. Howlett (Google) <liam@infradead.org>

Thanks!

--
Cheers, Lorenzo
