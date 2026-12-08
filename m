Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.187
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689880;
	b=AY2dbt4JZQoUJ+VNyMuxdEmo4z8S4PeCJ8iSe/1h6hZEOPtAuVe3WJtYTWyQ/w2gAVbh
	 igjlt+DauEds9MC0UM67abbW7Xzxki2ryZVkGgTvFK3L0P56zV0oM4n5T8DOfP8tYpLkC
	 BmpdvOsywFc1mZMeHXUT+JLlQa/utRuds1oDa3/w3hWLU5CgNnNHwjrpYUWhYVBCRRcY5
	 TY5kHjgfAcHnOBeHhSaC0utU82D6FaBIHlA3fBIjjL9EXAJ3izYQMDzXQx2Y0xf2KBPDl
	 1SXEMcuYYkQPR8ZrsMgw+JkM96rIMJ3rpJ8CMtrlqhgSiwkdu/nqLUK5yvXOWBTRwTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689880;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ygi91k9yTxooGZQBVXMOqxfmheuWarsB+am9LhiVI8U=;
	b=DGSqq97DqqvnWSFxYz+R3z/SvvjT1S2m614V09ajhuP4qHmLT3DqQzv4H5bHSHCfmviS
	 Ahzn5ZOgMUDMXxBs2ePM9+/D21TS9TnKxiusOaQtNtYea7i7/0BH3WM7H+P/iPnhXxXpq
	 ZtJAzJT6JCZvf/KM2U9IjflXRxBc3HBVDSVak+sz6CH+oBxSqtOd8hDhOMK5H9VTW5Tuu
	 VAF2COY3qPv6ie3bYV80ruEL0nZ8jG8rxK5wt1VC5hunwrDOBO/z4m7JHUIQ+tiyt7vk5
	 optqfEozLe4N9Zi8bQsOogElxlJRJliDTuty4/UcIor8zog/TeTueEy58IxoEiKYgag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YojGqrPO;
	arc=none smtp.remote-ip=91.218.175.187
Received: from mta0.migadu.com (out-187.mta0.migadu.com [91.218.175.187])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A7F606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:31:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A7F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YojGqrPO
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xYKH7jryMNqAF09cHOwYeDXhk+FrBE4s5TZectSBFZQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796689876; v=1; x=1797294676;
 b=YojGqrPOwbz/P8ysxePt7eZsuY/nggQPupiqzNsE1RT4FDRqDW9UHnRsyIyjFNxhOtQWJqo1
 HScHje0fI6p3WgF2jZ6ZDfKcKYxAR+CDkOtKzgCsQI55wmLprxA6Tr+S3xe6Vur4JCCDwh8DYCp
 BtqhYMH7N3a+qekacDuChOHU=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8d6167169c74e59c;
	Tue, 08 Dec 2026 00:31:16 +0000
X-Mizu-Trace-ID: 8d6167169c74e59c
X-Migadu-Flow: FLOW_OUT
Message-ID: <6dbedd8a-2703-4889-ad47-cc3107201877@linux.dev>
Date: Tue, 8 Dec 2026 00:31:11 +0000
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
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 alex@ghiti.fr, hannes@cmpxchg.org, chengming.zhou@linux.dev,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261207210723.703678-1-usama.arif@linux.dev>
 <axcuvMMSzb7Y8y_-@google.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <axcuvMMSzb7Y8y_-@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 07/12/2026 14:10, Yosry Ahmed wrote:
> On Mon, Dec 07, 2026 at 01:07:23PM -0800, Usama Arif wrote:
>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
>> synchronous devices") made the allocator take free clusters before
>> nonfull ones on non-synchronous devices, so that the slots of a reclaim
>> batch are contiguous and their writes can be merged.
>>
>> With zswap, swapout normally doesn't write to the device, so there is
>> nothing to merge. But slots still pin metadata: a cluster keeps its
>> swap and memcg tables until all 512 of its slots are free, and the
>> zswap xarray needs a node for every 64-slot range with an entry.
>> Preferring free clusters spreads long-lived entries across the device,
>> so the metadata grows with the device size rather than with the amount
>> of swapped memory.
>>
>> On a Meta production host with a 256G swapfile behind zswap, replaying
>> two hours of swap slot allocations and frees with free-first populates
>> more than twice as many clusters as nonfull-first, ~180M of extra
>> metadata, and it is still taking fresh clusters at the end. Left
>> running, it would populate the whole swapfile, for 640M of swap tables
>> alone.
>>
>> Let's treat zswap like a synchronous device and fill nonfull clusters
>> first when it is enabled. Discard devices keep spreading their writes.
>> The cost is that pages zswap still sends to the device, on a rejected
>> store or on writeback, may merge less well.
>>
>> In a VM with a 768M swapfile and a mix of short- and long-lived swap
>> entries, free-first ends up with all 384 clusters populated; with this
>> patch, 129 are, against the 122 needed.
>>
>> zswap_is_enabled() can change at runtime, so evaluate the policy once
>> per allocation attempt. Otherwise, a toggle between the two checks in
>> cluster_alloc_swap_entry() could skip the free list entirely.
> 
> No SoB? :)
> 

Ahh forgot to add -S when committing, thanks for pointing it out!

Not sure if I will need to resend the patch(?) but adding it here:

Signed-off-by: Usama Arif <usama.arif@linux.dev>

> I assume that with vswap we can get rid of such hacks/workarounds
> because the virtual and physical swap spaces are different?
> 

Yes, with vswap zswap entries only take virtual slots, so this
would not be needed.

The only issues is that 2ec6ad932675 is in 7.4 and tagged for
backport to the 6.18.y–7.3.y stable trees.
Every zswap user on those kernels gets the spread-out metadata now,
which is 100s of MBs of extra metadata for high zswap usage workloads.

>> ---
>>  mm/swapfile.c | 21 +++++++++++++++------
>>  1 file changed, 15 insertions(+), 6 deletions(-)
>>
>> diff --git a/mm/swapfile.c b/mm/swapfile.c
>> index d59fa82208620a..76cae521135cee 100644
>> --- a/mm/swapfile.c
>> +++ b/mm/swapfile.c
>> @@ -1024,13 +1024,20 @@ static bool __swap_cluster_alloc_entries(struct swap_info_struct *si,
>>  
>>  /*
>>   * Prefer a new cluster over a nonfull one if the device needs discard, to
>> - * spread out the writes, or if it is not synchronous, to keep the slots
>> - * of a swapout batch contiguous so that its writes can be merged.
>> + * spread out the writes, or if swapout writes directly to an asynchronous
>> + * backing device, to keep the slots of a swapout batch contiguous so that its
>> + * writes can be merged.  When zswap is enabled, swapout stores pages in memory
>> + * rather than submitting contiguous device writes, so reuse nonfull clusters
>> + * first to avoid fragmenting swap tables and zswap XArray nodes across the
>> + * entire swapfile.
>>   */
>>  static bool swap_prefer_free_cluster(struct swap_info_struct *si)
>>  {
>> -	return (si->flags & SWP_PAGE_DISCARD) ||
>> -	       !(si->flags & SWP_SYNCHRONOUS_IO);
>> +	if (si->flags & SWP_PAGE_DISCARD)
>> +		return true;
>> +	if ((si->flags & SWP_SYNCHRONOUS_IO) || zswap_is_enabled())
>> +		return false;
>> +	return true;
>>  }
>>  
>>  /* Try use a new cluster for current CPU and allocate from it. */
>> @@ -1174,6 +1181,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>  	struct swap_cluster_info *ci;
>>  	unsigned int order = likely(folio) ? folio_order(folio) : 0;
>>  	unsigned int offset = SWAP_ENTRY_INVALID, found = SWAP_ENTRY_INVALID;
>> +	bool prefer_free;
>>  
>>  	/*
>>  	 * Swapfile is not block device so unable
>> @@ -1203,7 +1211,8 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>  	}
>>  
>>  new_cluster:
>> -	if (swap_prefer_free_cluster(si)) {
>> +	prefer_free = swap_prefer_free_cluster(si);
>> +	if (prefer_free) {
>>  		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>>  		if (found)
>>  			goto done;
>> @@ -1215,7 +1224,7 @@ static unsigned long cluster_alloc_swap_entry(struct swap_info_struct *si,
>>  			goto done;
>>  	}
>>  
>> -	if (!swap_prefer_free_cluster(si)) {
>> +	if (!prefer_free) {
>>  		found = alloc_swap_scan_list(si, &si->free_clusters, folio, false);
>>  		if (found)
>>  			goto done;
>> -- 
>> 2.53.1-Meta
>>

