Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669807;
	b=2lmovbpI6WtZ5Y5+cwjNpRcgi+LTGixAV1fC2n2O37Dxh0KBfvM/5l/2EFx7ktRTPzOx
	 cDX9jYe1xIacZCdJRXScVeRx3URENwH8DGZjPqhuJ9tj8EbP9J/fFDtV5XUzATM6205Vt
	 XGAgasuHcByYy/V6c2f5oIXIwjfA7T+UKvIt7JGMHT41E8+eBFRsfmuGQBhYlzs9ReNlY
	 HHTLh1VabL+VOOPBlXv9jsouW9XI8ZzLPoCfxAEqIM+lVbaPgOAV5vMULxG1CG873uoYT
	 ROmt3wagmMgj8S3jVJTQYek3ft71lgoN16efWtw5oYWBTk5wf5WakcG+38eINFrOt8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669807;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+xQ2hnTOS20jjz7LsFC0Qo5u5eetkmLyrI2FpiBQCno=;
	b=vDXx5iils80flUVhV3L7XKIUV/R9OgQylwT6zeyF7niQ485ga3tcAQrhYfrwrmnxxcEZ
	 9EjUOWt4IeJedda4Adkmi2h2RU2SFeHj6yAYDiJQmxSMXLJL4DwYsWYRXKdrKRKuJXRNe
	 nbeDKKNRip7cJ5qY+vjXftZ6SayQg4XiW60FzPQXtqPwDlBCNXvZ2EXYilp19SKfraiWP
	 94Hw5vK4rvH13SsRwQjoBU4YJqjPUsn5QRDRUrE6WPjLtT2iXJagJsZM/xig+uQaB8WjN
	 LMoQoQNA2/RT4oZkXjqfmjxVSldpecknP6+TQqqBmwdYJ17OZj1syAWMZ8ze//0MCLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVZPSBMZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A672B606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVZPSBMZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4C8D1F0093B;
	Mon,  7 Dec 2026 18:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669807;
	bh=+xQ2hnTOS20jjz7LsFC0Qo5u5eetkmLyrI2FpiBQCno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eVZPSBMZ4i6+JN3d9xTwVL+xzx0jyZEl58kMqW6rL80mhFM99IQLvG7IezeGTGE9h
	 dx/tfm4stSnOspETVHBUVjk9tHkgjQQOwCyTJEQuv/2icOZC39Pe7fBeFX1exf6aeA
	 MreTzJ0MiKlYJRhtbhONROO03Zxb82+h63oxi94MzgYuiSMFzRFMgJ/rPtROsxcUYX
	 vxXBW7lS8TvAQm3cn1DYx8zotiDTn+LK/JF+uyU5sp0/j3iT3BK5luLMnnp9XaiZuo
	 1KPEsGwQqQm0ngekuazX9TxDQxkJQcZ1uErdEcwsTDEdSFOxM5yLExB8eL9aiAZToG
	 +2vW05DeMFjKA==
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfauth.ams.internal (Postfix) with ESMTP id AB7A7198004A;
	Mon,  7 Dec 2026 13:56:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 13:56:42 -0500
X-ME-Sender: <xms:XQEXa6eYbcpVGTKSkxazbYLBJRzHZyQM1IIJQGGESf04hrUw3rknBA>
    <xme:XQEXa8YGKUlZSYLPTjcf7pUdsCBE5prYoPJ5_RxZL9QjtMuDd0YXWmybW6YKGyH2V
    ixt__FoBTwZvoJEa6rxHlKTJ4vMKVK9MB6iX47wkY5-joVCoRWURm-P>
X-ME-Received: <xmr:XQEXa37ILo5gEkplesH6Vxqqej1Pnh6vWgjuau3hWysjVCA9_oWP6xsam8w>
X-ME-Proxy-Cause: dmFkZTEmXPji9bUAbvtBgS/f39vYbXiViBbmYpunq79/ISoUOHzsvyK0++rMSMs0edI/sY
    3SDGdBFEyNIUUfJkZjl9Ie0X1mYud2ljeaqSQkg2g+YZUeU78g6hGRP3YHRK+h+OdFTBZh
    tOgDjrqd3BTsIsG0nRQAPAY2YXw+2gu7Vi9dgmg6HDUV/s2xuJM4UawGAZ+NCbiQ5CNWCA
    7HRFD9PSQKWYgGS7xT7wJfAZNXd5YZBn4POMbnxpSNQwjp585LcwCO+9qwbS0W8ySmfAss
    WELrVXJ+3HEdXzyMwGU4s7PT/bI1P8B3Ml9iveIYd9P6W1TH0j3xupxWpxxVdWBKcMjiAX
    G5b60hPeKzX3IjVyahN+ADkgIx08DfXkmesWJGtvMGeV5M81Sum2vHmfbqZlUn9XstCfq+
    Y9Bfj631BF8WFU8ba+Wyx1W6otrVcJmA7Hm3fp0hUHtw70VDKiNEwDnFmkCQSQrwSv/mYL
    dBXxCTAr0e2ydlVIziDyWYRnZMc1BA8iiwrYBcgnOpUoGSDWT5Gc9v1G2TS0hlTAcFKhFG
    sHl6XsPw9iG9tACAXyyOtb0A0yoevUhtBDmLkyYmKKTPGtXMy20VjrMLG73Iuj5C50ugS3
    /fCFKU5ZqWoL4/gP9bhVvKkqmokm2k1WOK/l7KwvVMgJ2drOoM3KFxTfTsGw
X-ME-Proxy: <xmx:XQEXa7-fquVnrthUAs495edeJGOkxIynIy5NEVUd038FHTfm8UM5Pg>
    <xmx:XQEXaz0cLn9xi3Ck4Dlq_JZ3PBS8mecU2FaUAX_ZuweGu6gnbc_bDQ>
    <xmx:XQEXa7RpKB4z0JWlWpe92H-6mjQNr6YWZI-4bwMrr18aDuV2S5gqAQ>
    <xmx:XQEXa-cNu0vymSPRqGQ4jrEo16URJhFNRa7GfSxh-HnZVtmw3ib96g>
    <xmx:XQEXa22wx6uAoJrem56k0cukUDeR6AAPSdWOI4LzLouFn3jQg8KN4FgM>
Feedback-ID: i10464835:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 13:56:25 -0500 (EST)
Date: Mon, 7 Dec 2026 10:56:24 -0800
From: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hugh Dickins <hughd@google.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, Michal Hocko <mhocko@suse.com>, 
	Manfred Spraul <manfred@colorfullife.com>, Davidlohr Bueso <dave@stgolabs.net>, 
	Cyrill Gorcunov <gorcunov@gmail.com>, Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
	Usama Arif <usama.arif@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Rik van Riel <riel@surriel.com>, Vlastimil Babka <vbabka@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
	Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>, 
	David Stevens <stevensd@chromium.org>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	Alex Williamson <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>, 
	Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>, 
	Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>, Mel Gorman <mgorman@suse.de>, 
	Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
	Gerd Hoffmann <kraxel@redhat.com>, Vivek Kasireddy <vivek.kasireddy@intel.com>, 
	Dave Airlie <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
	Gregory Price <gourry@gourry.net>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Alistair Popple <apopple@nvidia.com>, Hagen Paul Pfeifer <hagen@jauu.net>, 
	James Bottomley <James.Bottomley@hansenpartnership.com>, Felix Kuehling <Felix.Kuehling@amd.com>, 
	Alex Sierra <alex.sierra@amd.com>, Balbir Singh <balbirs@nvidia.com>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>, Rakie Kim <rakie.kim@sk.com>, 
	Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Alexei Starovoitov <ast@kernel.org>, Xu Xin <xu.xin@linux.dev>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Shivank Garg <shivankg@amd.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org, 
	linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2 01/31] mm/shmem: count only the swapped pages in the
 requested range
Message-ID: <axcBFKnzC3CBc6cZ@shutemov.name>
References: <20261204-fixes_core_3-v2-0-9aad65727632@kernel.org>
 <20261204-fixes_core_3-v2-1-9aad65727632@kernel.org>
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
In-Reply-To: <20261204-fixes_core_3-v2-1-9aad65727632@kernel.org>

On Fri, Dec 04, 2026 at 01:49:52PM +0100, David Hildenbrand (Arm) wrote:
> shmem_partial_swap_usage() counts whole swap entries even when only part
> of an entry falls within the requested range. Further, when a walk
> starts inside a large entry, xas_pause() can resume beyond its end and
> skip subsequent entries.
> 
> Consequently, we can overcount "Swap" in /proc/<pid>/smaps and
> smaps_rollup, especially for private writable mappings where the
> function can be called once per empty PTE, but we can also undercount
> it.
> 
> Let's fix it by clamping each entry to the remaining range and advancing
> "start" to avoid counting pages twice, and by using xas_set() to resume
> at the first uncounted index after cond_resched_rcu().
> 
> This has low urgency, as it only affects the "Swap" statistics in
> /proc/<pid>/smaps and smaps_rollup. No need to CC stable.
> 
> Fixes: 50f381eccefd ("mm: shmem: extend shmem_partial_swap_usage() to support large folio swap")
> Reported-by: Chris Mason <mason@kernel.org>
> Reviewed-by: Zi Yan <ziy@nvidia.com>
> Tested-by: Gregory Price (Meta) <gourry@gourry.net>
> Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>

-- 
  Kiryl Shutsemau / Kirill A. Shutemov
