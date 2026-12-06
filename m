Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796597785;
	b=PtGSFA86Jj6qTn0mPVfPL0Xto3m9P/l2oM+dR0LjDMZAu2QdfgMSil9OQJa4XON3h0h4
	 B1TN8KiDUhEUMpDy8xa5nnJ93tYRRBsoDOeevoKY6Nfxw6YEkEIS+wgFfVZoIJJBgcikS
	 melrLYMMi6bJBN8c18b6TRJmPDft9uMDsAFveyh+mm6DQ5AqKu9GNqpjRNHZTNiyJead3
	 foqg1VgpyQk1O7mhV1rDR/wfd6fHgeVWZwXYlPfVmcDVuVodFpU1CqoIPgIfb0AtjZmfR
	 J91Ykf1QAQI/Mnis/pNy1FKUiWGdH+78+2cGs1V6ibqHWaADy+aDBFty3w/JnYV2K4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796597785;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=W8eZSsZ8PTjo09F8BWwysOA0uP/04a21DIEe1DSCYRQ=;
	b=vSJlwzKIiVZF/trDV+naqXH0izGb5TDM7Pq77TyYhTQXOX7mDRDtFrR6AsKM5Kqd1bBj
	 JOs50fmnmdkavw79zK2lRxM8b1n4AE86X471VfCNhRCxW0Xn6yV8xAN7rPebEuwpq5+2k
	 rmsYiK48CF1uHDfTouC4BpCha9tlEagfMAFGEY4+kp6h3/DKQav5QaJ3KGCfcCWGge5Eh
	 ZU3WycqupwOqH5hXhw0FVp7HOF0iuCJc1azRghgY6mGN6bJYRpB7k0J7UiSg6B97T0gad
	 lOeRQIp5fZuLmaS9gz3Vl3pvDF69r4fSPhbE8aJfTANQJm8cJ5wIQSJMjGUeMvjf/og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="AOoRtw/n";
	arc=none smtp.remote-ip=95.215.58.141
Received: from mta1.migadu.com (out-141.mta1.migadu.com [95.215.58.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CB5606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17CB5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=AOoRtw/n
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xypzsXU3ijD7IRbVrWAwFOUirp+PiIAMJGwSrc3n4Fo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796597782; v=1; x=1797202582;
 b=AOoRtw/nDkX9KyAgKicwAHr3LsF64hWKS1Z6WpiSWHKHTVs3RuXXvm9LGV6aM+En4t3Zx0XV
 F3Wi8Qm2JAFYu/QaNqwJ778UZgqKE96yhuBhoJ0M3w9ePU7LUYL4ewANgnuk1LqclPdRWWdvJzR
 pkeX7X0Ity6uopVqpLA1HD6c=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c5deccc4f63d0ccf;
	Sun, 06 Dec 2026 22:56:22 +0000
X-Mizu-Trace-ID: c5deccc4f63d0ccf
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 14:56:20 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
	cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, Dave Chinner <david@fromorbit.com>, 
	Kairui Song <kasong@tencent.com>, Muchun Song <muchun.song@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>
Subject: Re: [PATCH 1/2] mm: list_lru: fix XArray node leak at destroy
Message-ID: <axXn_xGiwVkg0C2r@linux.dev>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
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
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>

On Fri, Dec 04, 2026 at 12:39:28PM -0500, Johannes Weiner wrote:
> From: Chris Mason <mason@kernel.org>
> 
> memcg_destroy_list_lru() tears down lru->xa by erasing its entries,
> and relies on the XArray to free each node once its last entry is
> gone. That is not how an XArray is torn down. A node can exist
> without entries, and nothing frees that one; it also keeps the count
> of its parent up, so the parent and everything above it stay
> allocated as well. The API has xa_destroy() for this: free the
> entries, then call it to free the nodes.
> 
> Empty nodes come from a store that gave up partway. xas_create()
> builds the path to a new index one level at a time, and links each
> node into the tree before it allocates the next. If that allocation
> fails, the linked node stays. This is by design: once xas_nomem()
> has refilled the cache, the retry descends into the node and
> completes the path, and later stores reuse it too. But if the retry
> cannot allocate either, the store returns -ENOMEM and the node stays
> empty. __memcg_list_lru_alloc() gets there with GFP_NOWAIT when the
> page cache allocates a node under memory pressure.
> 
> The leak is small, a few nodes per list_lru, and shows at umount.
> 
> Fix it by calling xa_destroy() once the entries are freed.
> 
> Fixes: bbca91cca9a9 ("mm: list_lru: replace linear array with xarray")
> Cc: Dave Chinner <david@fromorbit.com>
> Cc: Kairui Song <kasong@tencent.com>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Qi Zheng <qi.zheng@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
