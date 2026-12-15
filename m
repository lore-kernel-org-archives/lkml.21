Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360426;
	b=UxBN1QecLAmkYOGqrvaO5sDfONzDi/Xvus5p280DoSPGMlh6JoD1Mgnv2Ndm/vfUnJfY
	 NR5ckSkDfi7X4b7z35rezdapQcsVLGKpM9UmJ3TqZYC7rYyTcAQQ2CMcxXT++wBEEilog
	 v/dwQvE3pq1Dx6x0QnJ81JUg1xsrmopASJa6IQkE9zCAnK+3sdk2jSgEEmZAH0e2/pVR2
	 thEKTbfllz/pEasHFnzxPgYy99EFu7vD08tgcfKZReZZSY//HnbR4XEwTsMWhK4W1C8lD
	 xS/JxMI3hU7gArUw57QAXHr/DNVLWCR/NBPHJBmlgFHYVcuscIPX/zeUCoEp1WJfIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360426;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=RK84Owm/F4QnTvzsPWzon2Ou69jOv1gnk++pLLhWu8A=;
	b=E+FT/upVhHn432+H2TevRElAG5tDJCp0bB8OEO4RIAzks74VFzu7MQkGslnJJ9bY2Qi+
	 5hyuFafXG3XEEGgIrRbEeJQp6vOTGgyMkj7AVLNekxNA3aYVEmV+4OfqFsM+FKwYWvxPy
	 jNsGGFLLvuIlrdd7ouVEwaip3dwWwz2TYYqX+ctmprldKDL1s5+Vl62e5UyesfpDepDcs
	 /Q+MiH89hyP6/Hgy4lYBNw7F+0F2LINHx2+WTpCobsBdV0NolTRWh3I00jjtL/Z/Ms1Jn
	 7vVNfjK1NJCjXsdfRtIcnT+GqC7MJ8hyxg6BbrCRBtxB2qd/ZsW/+E9H5Y9nShfDNrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="LzkiZ/PJ";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB833606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB833606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=LzkiZ/PJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2FBEB497;
	Tue, 15 Dec 2026 10:47:02 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0D0053F632;
	Tue, 15 Dec 2026 10:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797360424; bh=QYpQmo910MVLwUu/9Vq1T0ddoVQ4uUzMbUYQ6kdYBzA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=LzkiZ/PJ9pPHYxEK2ZBgS5+zNs7/iVTTc4giF94EkukHClNxEllbR5wB8Zt0gZQHR
	 9uSpxt0H4+hHWGa49NhZemV5tyxK6THO2baMZhrq/6D10ZbKdW26dJj74kZlJO5+AE
	 gy5fE+g5B0arqFIi4P8huUkHvMe3doL4izAGVT4s=
Date: Tue, 15 Dec 2026 18:47:00 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Chris Mason <mason@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Kairui Song <kasong@tencent.com>, Zi Yan <ziy@nvidia.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Ying Huang <ying.huang@linux.alibaba.com>,
	Alistair Popple <apopple@nvidia.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate: unqueue a freed THP before dropping it
Message-ID: <ayGLJN25gusFmPlE@e129823.arm.com>
References: <20261215141331.35341-1-mason@kernel.org>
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
In-Reply-To: <20261215141331.35341-1-mason@kernel.org>

LGTM.

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

On Tue, Dec 15, 2026 at 09:50:31AM -0500, Chris Mason wrote:
> The deferred split shrinker oopses if it races with the migration of an
> unmapped anonymous THP.
> 
> A THP stays on the deferred split queue when it's isolated, unless
> migration manages to split it. If the process races in with an unmap,
> migration sees a refcount of 1, and drops the THP without putting it
> back on the LRU. A shrinker that grabs the THP in between is left
> with the last reference, and splits the THP as if it were on the LRU:
> 
>   migrate_pages_batch()         deferred_split_scan()
>     folio_ref_count() == 1
>                                   folio_try_get()
>     list_del(&folio->lru)
>     migrate_folio_done()
>       folio_put() // 2 -> 1
>                                   split_folio()
>                                     folio_ref_freeze() // succeeds
>                                     lru_add_split_folio()
>                                       // oops on poisoned folio->lru
> 
> This race was harmless until commit fea0f0ed65e8 ("mm/huge_memory: move
> anon_vma handling into the anon split helper") allowed splitting an
> unmapped anonymous THP.
> 
> The fix used here is to test a large folio's refcount by freezing it,
> and to take the folio off the deferred split queue while it is frozen.
> 
> Fixes: fea0f0ed65e8 ("mm/huge_memory: move anon_vma handling into the anon split helper")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix for a regression in v7.4-rc1.
> 
> I do have a repro for this one, happy to send if needed.
> 
>  mm/migrate.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 7841968dd1f52..7a6d2115b1c53 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -1829,6 +1829,26 @@ static void migrate_folios_undo_unused(struct list_head *pending_folios,
>  	list_splice(pending_folios, from);
>  }
>  
> +/*
> + * Returns true if we hold the last reference to an isolated folio, and may
> + * drop it without putting the folio back on the LRU.
> + *
> + * A large folio has to leave the deferred split queue for that. Otherwise
> + * deferred_split_scan() could still take a reference, and split the folio as
> + * if it were on the LRU.
> + */
> +static bool folio_unqueue_if_last_ref(struct folio *folio)
> +{
> +	if (!folio_test_large(folio))
> +		return folio_ref_count(folio) == 1;
> +
> +	if (!folio_ref_freeze(folio, 1))
> +		return false;
> +	folio_unqueue_deferred_split(folio);
> +	folio_ref_unfreeze(folio, 1);
> +	return true;
> +}
> +
>  /*
>   * migrate_pages_batch() first unmaps folios in the from list as many as
>   * possible, then move the unmapped folios.
> @@ -1943,7 +1963,7 @@ static int migrate_pages_batch(struct list_head *from,
>  			 * was freed from under us, so just drop our reference.
>  			 */
>  			if (likely(!page_has_movable_ops(&folio->page)) &&
> -			    folio_ref_count(folio) == 1) {
> +			    folio_unqueue_if_last_ref(folio)) {
>  				folio_clear_active(folio);
>  				folio_clear_unevictable(folio);
>  				list_del(&folio->lru);
> 
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> 

-- 
Sincerely,
Yeoreum Yun
