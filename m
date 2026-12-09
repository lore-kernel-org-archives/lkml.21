Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809040;
	b=zbjovuEdpgqowkAhf0C43ixhE2+qCCmVTdXlfHvRpv62RyeCNzM8kHujOzTSTGKVfjKl
	 TgWoA8hq6jpzpm5Yz17sKIIlFm1gjkIfUiIMzw+gf6/Ait2NaAOeIqP4TP9z3ZG7r6j0B
	 MGHR9XNhfoxdIPx4UxPDxBe/SbJcxYDjIUiw5ryMFcwzs+Hc9321jNnUJfJTMIUfwXcGW
	 58m4tUrAYGzYN7CMFE2N7dAwHCahpJMX+0VQ3IR4JfJYWtfsx0gBA+KW0SyP5qYwBB22w
	 5Zlgj6pbN06vwNFzDlwUFVhx2HAYgXM2ml1Ei/4IRmyYPKlgZ6dGRQ8InvM3omx+IXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809040;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=3IE+rbH/5pd2bzrYvxzP41AoT5RtCeLhUeTWOwlTG/E=;
	b=WiODd6jppTo6xWu4MKvG3F9XmNe0bL7ZcgQBDIxAOPGwIcrUYlLU69wM9TnasXnnXJN5
	 bNlwU2g/wzBws2hyQcv2+CbI/x3EpHu6bTLwuApREL5E7sVO1dAbu53r/+5Zi6ocUcwpE
	 XSlDUP+u1O02M1XZSiUCgMY7zpPb6wwYgoDWHU3M9GS0aAPmaiWAVVFP0VGj6o8P/yzDx
	 dM2pHTx8qe9dLqPSnPVocozPA+YjlHkzlBiye3OzCs8tODkjWxpMONtMSeriNuDhtqVcH
	 wy8sKAaQFaOHVWBiapOm97bzxWFVEzyKeCqhRsZeRe65av2Y+rAJ5jBmK33tI3Pkdjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke8Ssfbf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDAD606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 09:37:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke8Ssfbf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ADDB1F00936;
	Wed,  9 Dec 2026 09:37:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809040;
	bh=3IE+rbH/5pd2bzrYvxzP41AoT5RtCeLhUeTWOwlTG/E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ke8SsfbfRyAxAGunhkAvnr3Tc5tvk3baEolcDpDUbsjgT+c3kYyQ8TnVvwuPju4oo
	 Z+oiRULsMPmJyYa9Xvlq27K4bXJRosMNxz+6KDimmsEUqDGg7vOE+PcY3SR65PUDel
	 qTNJpVMb27rqXaRRYjbk8wmQr3jMltYgzapoIfIocksvjhdcxYmLKmusEOtGLO8qi+
	 F+KrxEA23NUEkZhTcQf98uGVi9/6FZYcaP3/TFCZ1prV70NMyjlxRQ6VixaQAK7+sy
	 YVw22ZtcJpNyGukLe7GWzHpxGZh1aKhjYTbwoDPg/hvCFB73j0mjzPCgK+835IlkU6
	 5rMKEfENUXqgg==
Message-ID: <49ee209f-f723-4b63-b80a-58e8f69e236f@kernel.org>
Date: Wed, 9 Dec 2026 10:37:14 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/4] mm: shmem: poison the full folio range on swapin
 error
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
 <79f1f08b14883e5645f76c07cacacdc1eb0355db.1796799525.git.baolin.wang@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <79f1f08b14883e5645f76c07cacacdc1eb0355db.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 08:10, Baolin Wang wrote:
> shmem_set_folio_swapin_error() can poison a large swap entry, but drops
> swap references and accounting for the entire cached folio. If the large
> swap entry has been split, the remaining entries refer to freed swap slots.
> 
> A possible race is, initially, S is an order-2 large swap entry and the
> swap cache is empty. On synchronous swap devices, three swapins of the
> same index can race:
> 
>   CPU0 (stale order)      CPU1 (allocation)      CPU2 (split)
>   read order=2; pause
>                          locked order-0 folio
>                                                 find order-0 folio
>                                                 split S -> S..S+3
>                                                 wait on order-0 folio lock
>                          memcg charge fails
>                          delete/unlock order-0 folio
>   resume with order=2
>   allocate order-2 folio
>   swap read fails
>   head S still matches
>   poison only S
>   drop refs for S..S+3
> 
> The large swap entry retains [poison, S+1, S+2, S+3]. Later accesses can
> use stale swap references, and freeing them can decrement info->swapped
> again.
> 
> To fix this issue, validate and poison the full folio range under the
> xarray lock before releasing its swap references and updating accounting,
> as shmem_add_to_page_cache() does.
> 
> Additionally, propagate the -EEXIST caused by a concurrent large swap
> entry split and hole punch from shmem_set_folio_swapin_error() to evict
> the mismatched folio and retry, so that a !uptodate large folio does not
> remain stuck in the swap cache, causing later accesses to the remaining
> pages to keep failing with -EIO and swapoff to spin forever in shmem_unuse_inode().
> 
> This issue is hard to hit in practice, so it's not urgent.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-d56c15f0-6bb7-4cb0-8a5c-716115caab8d
> Fixes: 5c241ed8d031 ("mm/shmem, swap: improve cached mTHP handling and fix potential hang")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David
