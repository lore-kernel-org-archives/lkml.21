Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.95.11.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972551;
	b=qPTiBhi7i38nhZg4U7+TgzA9DLZJOlm2u3JR6gymXlH1650V3walWCCrg5/9ryZOfwWC
	 R0eD9odOjnbzYmp+46a08Oh17jwxIr6XwXjTV0tbGs9M5eR2SpY9l2nIlDdAPFCZnurpN
	 AakkGu24wHCsxPfZv5cR48YaL5HZGbKllmLEGCoPlwq60NTIc+ZkD2Ma+cu+EIV2US1Jm
	 95lgaM+0O0vPI+51TGiFM2ihs36E9hrhEvP26Wo07BqurExYmsXiwUABHC2u9lO68b/RK
	 3mRLEwWWUpZx+wKDv9Ydt+G96bNnZWYu1YZujmfOglXUsTIquMiyMZ4Ui3QasmAs1kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972551;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=IesvpfoQ48LePJlnFkajRELZYixK+oKZCoitmaIbMK4=;
	b=WL5pW8AhPYndMKES75farJ/gG2ATbZRIJf5lHaH1Yk5Qt/Twe2wBhBuwXE5lVXUbDFhS
	 qzdvf7SiVugZzafzoJNwnnexwfqagEG19mgN2liU3iOnq1UlD3EGR9rxhiKy9uShN1wmy
	 f9q/biRNiW11GwoaWuAs0h7DAuuh5ac6Siv3T/tPGDCdekbYK19iSYUQE7NhHqvJ2O3wt
	 tNsmd5VQOEWqpZViUFGxne8Xklof2YjdyHF9JON/vRy2oZasKrZF1poL8eIa/tzgv1hEB
	 K365uO9ste2IIsFqVIqRV2uOm080YFWfiY7wDcpWFtCT/RGoydKVXiHb3Pg0hlT7YLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lst.de;
	spf=pass smtp.mailfrom=lst.de;
	arc=none smtp.remote-ip=213.95.11.211
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14CD606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id E1BBC68D0F; Fri, 11 Dec 2026 08:02:23 +0100 (CET)
Date: Fri, 11 Dec 2026 08:02:23 +0100
From: Christoph Hellwig <hch@lst.de>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org,
	Peter Zijlstra <peterz@infradead.org>,
	Christoph Hellwig <hch@lst.de>, kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any
 more users
Message-ID: <20261211070223.GB27360@lst.de>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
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
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
User-Agent: Mutt/1.5.17 (2007-11-01)

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.

Yeah:

Reviewed-by: Christoph Hellwig <hch@lst.de>

IIRC when I tried to remove it only i915 used it, so the two Xen
callers actually started using it despite the removal attempt.  Sigh.

