Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160219;
	b=lokBF98qydDeTfrjTmfTvmgjNoYD1ZoJBpyTAc/a+kMLYB2rAM50hoTGSEDyP2wsevR/
	 CyLO5Vc+mKTZl6uMqud7rpjh1dFwG54IGaJe5d9KpsW50vIPTddjGWDDcmmfDyftG6wXn
	 vOBe9AaWNT7O8ohT2JJYgV8mC+UjUhHcD7akapbYc/ZsoKi3NCfWmP3jIyZINo2x2NQ03
	 XM4IzkfSRNJBywYKLSzK/D9h4Xs/lcfOk11OAGuIfcJkia/+q7iGKAl+HD2hyUXl31/7o
	 4ZNijZ7fWaZN8FCREtGUeOk5B6nZ+3qehZT2cKPd0waYzyPNNhPK4qpM1IezsjimazA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160219;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=48/VY9L572+DLYlbaKtgm+O7/6KsjUmZEx4Ar6/wKMM=;
	b=qFFao9bGGw3nRw3zn0HvG0QXzbtWlX05ygMSxKsu+vqbYjrI7vGbPofcwyo/rDVx7id3
	 lA3rEbOxP0uwCmuXySpSlalhpTUrhpuM9wIQKvTzNTJtRI+tJZgkCNsLrzqeXT7ulPDpD
	 z5oJ8owGAFr30UWobJeeaq2M7BtC1oRv9K7ci0SkVsnXgfSh4YyWiUiIFQjAfHZ27EfV3
	 p9qO0AknpngIhiuTDFkMUTlCQKWd5wWwFE0lXvjrwxrHLGOhjGq5JsYbAvZxy/KYSVN26
	 f1B8a50OrwW7WxTTJj/mUTXcveG4ofwUuv2NZmtkF2ebsAPup6VpLeYYfuJxdaocSDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJmu7Bq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6306606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 21:23:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJmu7Bq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 934AA1F00893;
	Tue,  1 Dec 2026 21:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796160219;
	bh=48/VY9L572+DLYlbaKtgm+O7/6KsjUmZEx4Ar6/wKMM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KJmu7Bq0BVPYoNjwAqv30Caxoj6XOqun98eFgL+oeToxdtpyV9y5VD8SZGorNBhyw
	 ZlqO5Df5GFo7t4k4LSBV5LLIX9z413neGTnLGOra8m5LMlZjRfpd2fjSnejUd/xdro
	 +MB52HozOiVnwLjJIDcc+ebmdU7EWcJwX/rn9NS6I/zUM14pj8wb1ueZlhR5W3Ze/3
	 g5qifAFnlglgLEyeyZAe03E/NDOs+PXRbEfITVQ+DHAtW3pd+sxSJmOp8QhOUw+/pf
	 B1h+cjjxe8RF97bLN96XzThuy12p+a8vHs0/V8/quX5IPzJfL+y11ghxLv7Oothmp8
	 sXM1AZrSTHjjg==
Date: Tue, 1 Dec 2026 21:23:37 +0000
From: Harry Yoo <harry@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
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
	David Rientjes <rientjes@google.com>, Vlastimil Babka <vbabka@kernel.org>, Hao Li <hao.li@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Chris Li <chrisl@kernel.org>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
	Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yosry Ahmed <yosry@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Suren Baghdasaryan <surenb@google.com>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	Rik van Riel <riel@surriel.com>, Jason Gunthorpe <jgg@ziepe.ca>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 00/17] MAINTAINERS: remove inactive mm maintainers and
 reviewers
Message-ID: <aw8gcEHjaIDGtV3z@thinkstation>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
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
In-Reply-To: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>

Hi Lorenzo,

On Tue, Dec 01, 2026 at 06:58:52PM +0000, Lorenzo Stoakes (ARM) wrote:
> mm has moved to a proactive model of maintainership, and as such,
> MAINTAINERS needs to reflect those who are actively engaged in
> maintainership and review upstream.

I can see the motivation of this, some entries don't really make sense.

> Therefore, this series removes maintainers and reviewers from mm entries in
> which they are no longer active, based upon on-list activity over the past
> year.
> 
> Activity is measured as replies on linux-mm to other people's patches which
> touch the files listed in each entry.
> 
> Everybody removed accounted for less than 0.5% of the review in the entry
> over the past 6 months. Only entries which saw at least 100 series over the
> past year were considered.

But I do worry that we would lose critical knowledge and insight by
proactively dropping people who invented or reworked subsystems.

New maintainers often do not know exactly what previous challenges have
been tackled or why/how the subsystem was redesigned. Keeping the
previous or less active maintainers in Cc list for a while has some
value.

or am I worrying too much about it?

> Removals are per-entry, and a number of those removed remain active
> elsewhere in mm.
> 
> This is no comment whatsoever on anybody's past contributions - it is
> simply a bookkeeping exercise so the entries correctly reflect those who
> are actively engaged in the community.

-- 
Cheers,
Harry / Hyeonggon
