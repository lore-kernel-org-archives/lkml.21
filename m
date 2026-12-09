Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825257;
	b=friNiVcD7KqAaP4kRdDT2DiHspeeBZdxCcNz/zIjjl/Kgwhpn9wxHkR4xVwAzVWCwXV3
	 knIoRkqEPd57XdOlzEQBiabrnIGGeJEChyzuw6zDI8oaLxLWrAuujdWe87BwYjHn06bqM
	 LYWdoQYTfFJP9Cp7uQw3ucqHG650m5z0jj6LLNBtbtQrkmfbJ/ANvc9mG2PboI7Ffm/fz
	 IXSWzrDq9FokpBXAZiW3eF0fEzkjJN5zbeCJ5j/dbuzC4aMypLLFmVKWup8JlAQRMCrcQ
	 xFVEJqlfAUy7s7/KcG8YyYRzyTq6awqw26FszLZL+NLJF1b7MhQIMSvHcf4qdZFKIkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825257;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=XtPGzmhmBKfkNEbrB1FpgxkRRJGudbWEL14RTYqKvbw=;
	b=pQTd2uXwwXkQUHlGm78G4EtbxI9r93Mo/HBBFtvvMaZG9jBS76Nb8bPNSZvW23NcOyPB
	 j/1fi6d8nsABxn9ZsFTwzDnXPBGM3FAObgBd9V4vcAgkITxOv/nyLzOysY4VfudAGsWj/
	 2IeTw7E7KVaqzWExB3aNCvtHEZvtmc1KHjtwJdup27SIKZDgihSealEAct79sAAzYY695
	 Lp7D6bNd3Vk5uKWdePCjGVU6XHMcGt40vZikZeVZz69klciQ0me0PmktyQAm2fI5mkmaL
	 7fvC9yW4tZZ8SP87d0zvRlo0PP5YkNgJydihj1suGxH6oIuPwjAF4ZBo7RLabCRXxvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CamtXkD3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97148606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CamtXkD3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C83B1F00A14;
	Wed,  9 Dec 2026 14:07:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796825257;
	bh=XtPGzmhmBKfkNEbrB1FpgxkRRJGudbWEL14RTYqKvbw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CamtXkD3pWIOxCiu3B4chhMMUavRrq80ycJyAMtIELqaYmUMBMXRqNfWHwg6eH+W+
	 TaJRKym0yUx4NHaeOc00U3Nfvr3pXZQglgtochkyOyrsxQ58N9+WUeO0H+PGffCiJe
	 s/RDD5QRrHBG/nXSz9nwa+QBw2+bpeksFVNqCO5Zln++/CbmCcjqWIQHa+3OW2/20F
	 hclU5nedfGTPkLpakoyG5taM9ZcvXYUawWGvjmGxee7zUsPsk6wwQ9wYH7HPVQk02w
	 08P2ADX9+9JFz2gVXWZJnBGhhYEqIR3DhgAomDGfysYTHDRW2eCuJTvehsP2ezUMW1
	 bpDXxdPMbT7gA==
Message-ID: <1c9debae-eb08-40d1-8201-c605feb86ac6@kernel.org>
Date: Wed, 9 Dec 2026 15:07:31 +0100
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
Subject: Re: [PATCH RFC 4/4] mm, hugetlb: prevent allocating hugetlb_cma folio
 when pinning
To: Muchun Song <muchun.song@linux.dev>
Cc: Alexander Lobakin <alobakin@pm.me>,
 Mel Gorman <mgorman@techsingularity.net>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 David Rientjes <rientjes@google.com>, Gregory Price <gourry@gourry.net>,
 Oscar Salvador <osalvador@suse.de>, Shakeel Butt <shakeel.butt@linux.dev>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Usama Arif
 <usamaarif642@gmail.com>, "Harry Yoo (Meta)" <harry@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>,
 Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Qi Zheng <qi.zheng@linux.dev>
References: <20261208-page_alloc-sashiko-fixes-v1-0-ee7f3bb197d4@kernel.org>
 <20261208-page_alloc-sashiko-fixes-v1-4-ee7f3bb197d4@kernel.org>
 <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Content-Language: en-US
Autocrypt: addr=vbabka@kernel.org; keydata=
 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
In-Reply-To: <6B320ABE-A8E2-47EE-B8FF-5066ECB52BEC@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 07:40, Muchun Song wrote:
> 
> 
>> On Dec 9, 2026, at 02:12, Vlastimil Babka (SUSE) <vbabka@kernel.org> wrote:
>> 
>> A local LLM review of the fix for [1] flagged that with hugetlb_cma we
>> can also allocate a folio using hugetlb_cma_alloc_frozen_folio() when
>> pinning, but these folios are not pinnable.
> 
> Hi Vlastimil,
> 
> Actually, folios allocated from hugetlb_cma are pinnable, while those
> allocated from other cma regions (or MOVABLE zones) are not pinnable.

Ah looks like that's in linux-next since
https://lore.kernel.org/all/818fb0b4bbb234e4a2bd0552d61634f1a8431616.1793850539.git.zhengqi.arch@bytedance.com/

Thanks, I did the review on top of page_alloc/for-next only and missed this.

>> 
>> Fix this by checking PF_MEMALLOC_PIN. If the fallback to non-CMA range
>> succeeds, the pin also succeeds instead of a previous -ENOMEM.
>> 
>> This however doesn't address the case when the folio was already mapped,
>> so the pin will still fail in these cases.
>> 
>> There is also a user visible effect where pins can now fail with
>> -EFAULT instead of -ENOMEM, when a non-CMA range can't be allocated or
>> hugetlb_cma_only is set.
>> 
>> Furthermore, in hugetlb_wp(), when the owner of a MAP_PRIVATE mapping
>> fails to allocate for COW, it calls unmap_ref_private() to unmap the
>> folio from child processes and then retries. The comment there notes
>> that a child may be killed if it later faults.
>> 
>> Before the patch, a pin-triggered COW in the owner allocated a CMA
>> folio, so that path was not taken. With the patch, when the allocation
>> fails, the children lose their mapping and the owner reuses the
>> original folio. The pin then succeeds only if that folio is itself
>> pinnable.
>> 
>> [1] https://sashiko.dev/#/bug/linux-f06466c2-0ceb-47c6-8d67-87e94eb01b8b
>> 
>> Fixes: eb02f14c4a2b ("mm/hugetlb: allow overcommitting gigantic hugepages")
>> Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
>> ---
>> mm/hugetlb.c | 9 ++++++---
>> 1 file changed, 6 insertions(+), 3 deletions(-)
>> 
>> diff --git a/mm/hugetlb.c b/mm/hugetlb.c
>> index da5d04edf7c1..664bacc41d59 100644
>> --- a/mm/hugetlb.c
>> +++ b/mm/hugetlb.c
>> @@ -1364,9 +1364,12 @@ static struct folio *alloc_gigantic_frozen_folio(int order, gfp_t gfp_mask,
>> {
>> 	struct folio *folio;
>> 
>> -	folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
> 
> So the problem is in alloc_contig_frozen_pages_noprof not hugetlb_cma_alloc_frozen_folio.
> We should fix alloc_contig_frozen_pages_noprof. Something like:
> 
> diff --git a/mm/page_alloc.c b/mm/page_alloc.c
> index aa1ed599c7c6..589ec20791a7 100644
> --- a/mm/page_alloc.c
> +++ b/mm/page_alloc.c
> @@ -7614,6 +7614,8 @@ struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
>         bool skip_hugetlb = true;
>         bool skipped_hugetlb = false;
> 
> +       gfp_mask = current_gfp_context(gfp_mask);
> +
>  retry:
>         zonelist = node_zonelist(nid, gfp_mask);
>         zonelist_cookie = zonelist_iter_begin();
> 
> Muchun,
> Thanks.
> 
>> -	if (folio)
>> -		return folio;
>> +	/* CMA folios are not longterm pinnable */
>> +	if (!(current->flags & PF_MEMALLOC_PIN)) {
>> +		folio = hugetlb_cma_alloc_frozen_folio(order, gfp_mask, nid, nodemask);
>> +		if (folio)
>> +			return folio;
>> +	}
>> 
>> 	if (hugetlb_cma_exclusive_alloc())
>> 		return NULL;
>> 
>> -- 
>> 2.56.1
>> 
> 

