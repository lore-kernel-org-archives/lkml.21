Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738063;
	b=ERgKp8FbnhlXTNoEpW7HAGbunRH+4HaOqg7Hor5agoZu9Osy5GT0LgnudwHXgVNsQnlG
	 70lunQq95mYXaODGESwX64XySUmLcbfe0iwYvTwBnADzfuezWqRlrzsZ4fmtwnbEnE32h
	 kc3YQxi1ZnnXKoc6pjU2i2lyfNsI8XOYlLcD297i+WZNOXDhgsUbYM/W7RYcI5GIaMTpO
	 +aRzGBwEGC7GX5EUwdQiUDMQOaeCqyx9t/VJX1bnrZJbUVDz4oDG+hzyE0k6jpueOJtTe
	 73vKbI7xG1eOEiqfP0MP4gzYMv7a0//Bhx2nNQ99as4AiP/M7MDJZQ7EtlkxbHMgNIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738063;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=vY0qbRRgKf5FOgJKdTfld5E+cOmeVkO1AVYObLjMrLY=;
	b=mg5h4NsnK4pHD6GSL4Qaauadky2tbwCub30kuwV8YepkhybyjuzvupQ1raV+IpH9spM4
	 1tbJBArtcier9T0jaBezd66tgArOLIa6AETuLBCGLE7XF2SA9IPvSnC3LCcat5Jt5v1P9
	 hv7X4D3KRfYeKdYvYZekGhwdp4CmL9bOlOg7SDNIZHDuRNIaUkwuFR28gfThqYvY+882m
	 Euc3gM/SYgoz3yantsy8zeLAo+QhG4IQzCYDC0zYYF/Y+mlPcqkYwdPgybgcEUH+wTD5J
	 zcbyiF7zeCZdWjrFQc4HGkDvw6q1+iq5foi7NcW0IuU5pNeBm6ssniQh9IzQhQSyVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oj3auSje;
	arc=none smtp.remote-ip=95.215.58.229
Received: from mta1.migadu.com (out-229.mta1.migadu.com [95.215.58.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5001C606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5001C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oj3auSje
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xsNAoFg6l3Pc5GuUz81hPZLDhQScghTVCze4Hy4Zoes=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796738060; v=1; x=1797342860;
 b=oj3auSjeRqc4RcpP0bTCrXGaMDWuMhk0WIXb3Zf2ww/yq+hRWwls5TmF+aRvnKxuva2VNw/u
 2Fs7VgBUB9iCbK2T2p0rZgzj+U40SU1Bs0aRt1kEH13LbTvGRRg6RyCPO4DCrG4Jfifv7X14Pe3
 Lw0bZ7cUhMbnezJ4p+6tO0ag=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 881f54fa9cf711a0;
	Tue, 08 Dec 2026 13:54:19 +0000
X-Mizu-Trace-ID: 881f54fa9cf711a0
X-Migadu-Flow: FLOW_OUT
Message-ID: <8b5fedbe-1c38-45ed-acc4-255b5c7f68ca@linux.dev>
Date: Tue, 8 Dec 2026 13:54:15 +0000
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
To: Nhat Pham <nphamcs@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org,
 kasong@tencent.com, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org,
 yosry@kernel.org, chengming.zhou@linux.dev, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261207210723.703678-1-usama.arif@linux.dev>
 <CAKEwX=MWn_tE+mCkedWfr6wcaiT97supip5PV_YKsZ7GzvH4sA@mail.gmail.com>
 <CAKEwX=P+TKOw8nm2BY7zR-uEfa3AWkUNmg8EpjDk_Uper=_5UQ@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAKEwX=P+TKOw8nm2BY7zR-uEfa3AWkUNmg8EpjDk_Uper=_5UQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 08/12/2026 02:13, Nhat Pham wrote:
> On Tue, Dec 8, 2026 at 5:04 PM Nhat Pham <nphamcs@gmail.com> wrote:
>>
>> On Tue, Dec 8, 2026 at 4:07 AM Usama Arif <usama.arif@linux.dev> wrote:
>>>
>>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
>>> synchronous devices") made the allocator take free clusters before
>>> nonfull ones on non-synchronous devices, so that the slots of a reclaim
>>> batch are contiguous and their writes can be merged.
>>>
>>> With zswap, swapout normally doesn't write to the device, so there is
>>> nothing to merge. But slots still pin metadata: a cluster keeps its
>>> swap and memcg tables until all 512 of its slots are free, and the
>>> zswap xarray needs a node for every 64-slot range with an entry.
>>> Preferring free clusters spreads long-lived entries across the device,
>>> so the metadata grows with the device size rather than with the amount
>>> of swapped memory.
>>>
>>> On a Meta production host with a 256G swapfile behind zswap, replaying
>>> two hours of swap slot allocations and frees with free-first populates
>>> more than twice as many clusters as nonfull-first, ~180M of extra
>>> metadata, and it is still taking fresh clusters at the end. Left
>>> running, it would populate the whole swapfile, for 640M of swap tables
>>> alone.
>>>
>>> Let's treat zswap like a synchronous device and fill nonfull clusters
>>> first when it is enabled. Discard devices keep spreading their writes.
>>> The cost is that pages zswap still sends to the device, on a rejected
>>> store or on writeback, may merge less well.
>>
>> Guess who predicted we would need this? ;)
>>
>> https://lore.kernel.org/all/CAKEwX=ML2oK4+8aaz89GFNgq=AwmEdXusG_EtkDNY8cbLbGtAw@mail.gmail.com/
>>
>>>
>>> In a VM with a 768M swapfile and a mix of short- and long-lived swap
>>> entries, free-first ends up with all 384 clusters populated; with this
>>> patch, 129 are, against the 122 needed.
>>>
>>> zswap_is_enabled() can change at runtime, so evaluate the policy once
>>> per allocation attempt. Otherwise, a toggle between the two checks in
>>> cluster_alloc_swap_entry() could skip the free list entirely.
>>> ---
>>>  mm/swapfile.c | 21 +++++++++++++++------
>>>  1 file changed, 15 insertions(+), 6 deletions(-)
>>
>> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
> 
> Aaaactuallly, on second thought.
> 
> Say we have a system where some tenants use disk swap and some tenants
> use zswap, relying on cgroup control to select the backend (so
> zswap_is_enabled() == true).
> 
> Would we disable Alex's optimization for the disk swap tenants? Do we want that?


They would lose it, yes. I looked at a per-cgroup check, but I don't
think it buys the disk tenants much.

The policy only matters when a CPU picks its next cluster, and that
cluster is then shared by every cgroup reclaiming on that CPU. With
both kinds of tenants active, a disk tenant's batch still lands in
whatever cluster the last zswap tenant picked, holes and all, and the
zswap tenants' long-lived entries still strand the free clusters the
disk tenants took. A folio-based check makes the outcome depend on who
happened to need the next cluster, and adds a memcg hierarchy walk to
the allocator for that which I have seen to be costly in other places.

The disk tenants also don't end up worse off than before: from
9a42aed48421 until Alex's fix, every device without discard was
nonfull-first, so on these systems this keeps what 6.18-7.3 did.

> 
> I wonder if it's worth it to do a per-cgroup check here? We already
> passed the folio to cluster_alloc_swap_entry(), so we might be able to
> do some best-effort check here?
> 
> (This is indeed getting really annoying to fix without vswap lol).

The mixed case is what vswap fixes properly, since zswap entries would
no longer take physical slots at all. It is the proper fix for this
problem and I feel something we really need for swap overall.

