Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202287;
	b=zoRmKLaGmUzGNv8wxNRxSUy8cCUWoXMF29hbzMKGgb3y4h7K1JF1cPrwAmuix+z9yIa8
	 Y4Tw//xNp6/I/xgv0hP+ZcCoaZH367gu85tDDevWjadzZY+YV5sa8DcdSFlwMitzFrCNi
	 MO7b9taaOj3Zu786iwQV5pIqNHRn1kVyQRS80up94nW/GqajTJ2fwQ2YThYi5/z+RPgwD
	 Hr1QfTJXkLrxUMFrg4Qq5CIYv5TeTBT2IwX1uoeSI5itt9vjk2v/kdxaV1onBD7daCA5l
	 AE71IshxfjfXWAfXFfNCvNHgCxZ7NDX040iKY5oRI27DqlhqTi8z1ckLIFa/Xp0umiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202287;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1Yy/mBueog+9Xo3Vew0JemO7yhnhfLcTOOUy+7jTIlM=;
	b=o3iHWlddBtAOSqCr5MUmLA7DtD28i3U9mQwSKxR0CDp+DPG0JhNUx8zyTegvz6X/PyIe
	 Yhd9ts2av2AKQaCDXlqyPW13TwFvh12Klj6OZ/AEOsZN69uDEqyIutESRGwv6i48sdi9A
	 jrcsZwBTyK/xydIA17zJRSKCTMOTAkGuqQcNd5elmz6B8oI/SFR/Mc96UnTzX/Pwx00eB
	 XWVMmVk7svCuV8O/f0xd6ok5mF+x8yClNvLXrTqqhUhTBZ6jkxEcZ6b+RELwgp9hU8D4Z
	 Ef1+Qxkz2N0GUP5dXLT52U5Ix4XKxz6PJBV9yNhG1Pv5lnglvMgcAybO+LmZJA/O5sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqx1OJ9Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE671606A332
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 09:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqx1OJ9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52C821F000C1;
	Wed,  2 Dec 2026 09:04:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796202287;
	bh=1Yy/mBueog+9Xo3Vew0JemO7yhnhfLcTOOUy+7jTIlM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bqx1OJ9ZXdE+epFJZWoc0qB/xhktgCj2wp4+wX64cF5suDEy/7tmOq+w56TKQppww
	 DDk5J1UJBn1U0JNhnF+ydHNKE4Lfo1NnIsbLXQqfXRSUX2y8RPxp84uA6hqqe1R1n1
	 KNfdtR37I/GsOJFTygbXSs+x/b3wSuNCkXiasnq6SUEWsow2Ybem31pZO/B1n322oX
	 0EJEvx90O+LC1P5mmVbk6HznHAq/nO2XzX8wOAvICfpnZm0WNeEwEannjD5LUArf69
	 7v1yANfr9rxYh8gR13KSp8WMCsJ4xTgmWAbFgudAgao3T0deJO7jGeyIEiKxUi8BfJ
	 cTFo7YrO+IY0g==
Date: Wed, 2 Dec 2026 09:04:35 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Harry Yoo <harry@kernel.org>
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
Message-ID: <aw_eDN1Dz-JG_8WI@gremlin>
References: <20261201-cleanup-inactive-mm-maintainers-v1-0-a20c7610600e@kernel.org>
 <aw8gcEHjaIDGtV3z@thinkstation>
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
In-Reply-To: <aw8gcEHjaIDGtV3z@thinkstation>

On Tue, Dec 01, 2026 at 09:23:37PM +0000, Harry Yoo wrote:
> But I do worry that we would lose critical knowledge and insight by
> proactively dropping people who invented or reworked subsystems.
>
> New maintainers often do not know exactly what previous challenges have
> been tackled or why/how the subsystem was redesigned. Keeping the
> previous or less active maintainers in Cc list for a while has some
> value.
>
> or am I worrying too much about it?

I think so :) the criteria applied are essentially asking whether people have
been at all active over the past 6 months or at least somewhat active over the
past year. It's very broad.

So it would suggest that anybody falling into this category were not in fact
contributing advice like this due to being busy with other duties.

It's important these entries reflect those who have the bandwidth to engage.

--
Cheers, Lorenzo
