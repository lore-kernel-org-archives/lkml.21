Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755127;
	b=cJB55pqQ0xjIocLjojtAFLfiD3eTUQICB/hSNKPUD7yaaCPLqgpyzaWBUxGMKwA152et
	 4mW7UM9bJ6Hb64wgQcJoYIrHQHsIhhcLQlknhM+5KWiFQsPzGZ6nWYV+/IGNcwVDS2plD
	 L9h6JecAOTU+h/l6bzXi2MAvKDStNUC4zH44pmBWAMvUIfudD2/KflR/I96R8kBj084c7
	 2jJ4RfZOsot1YhVH0G6p6wOyy0iMYIUNIVLDINVYVZecPZDbfz3RAs1pK2SXLHlXbyt2K
	 M5LYJ+7jGSW0b+h+mJHgkvCR5MEeofyoXLqECKM6oMa+Cf1tAGzOtI0YPF+wa7NmzbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755127;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=yac65avu5UzgIg6+qs1seK4JmzwAdLoduO93r8+uRso=;
	b=JJdPKE2bR3+YNY1olPC55f0gwQp0zpsH6adjEaPRSdZBSs0igK54q2veL7u/qtlGwgCU
	 8XMLNwTu+wzAOjqqP9lc4eC8P+qBGx8uWxOGLOaYBf953b0bBiunfQCHIw3iFk7+lcAym
	 ykJaiau6X4HqH94WpbUms0/qcNaNz6TZ+Kpr0vwy52xtQNkvRDCRGqIhejORZS18uzysH
	 PMgqbHaO+tH7WOgMMO+Exfkph+Lx8mnwIEAGJT8S+9viUa4MjcS5X7Z08b9i0uVJxD/po
	 nvd+djAXeSnxN/lKcOvqdbvZi724f9z/YuzovSM1E5L+w5d7YBgPxbQgbzU/3Yt3dtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=otTqeCrA;
	arc=none smtp.remote-ip=91.218.175.158
Received: from mta0.migadu.com (out-158.mta0.migadu.com [91.218.175.158])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCCE606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCCE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=otTqeCrA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=olmDU2zk5cBFBYbRmWqlP187b3FAaGIbrX1KHi/Hhlw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796755122; v=1; x=1797359922;
 b=otTqeCrAsUHYax28ULo+mDueS4UuWP0Ns/K1IjJ3O+uKyAnSMlY9DNJJRHGFTuyukJ6MIl06
 OWXv6T/CdVs+1Qyke+dHhXvHMmgyx3TL2yicO8tgj+2RdNN1GqD7u5Ic9zbigmuPHdNQwgmdTp8
 k4VdreXjWED/5HMJVCU3ufE8=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d8bc69b3f7464fe0;
	Tue, 08 Dec 2026 18:38:42 +0000
X-Mizu-Trace-ID: d8bc69b3f7464fe0
X-Migadu-Flow: FLOW_OUT
Message-ID: <cf1b8697-4a6f-45f3-8b44-e2b56f0887dd@linux.dev>
Date: Tue, 8 Dec 2026 18:38:40 +0000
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
 <8b5fedbe-1c38-45ed-acc4-255b5c7f68ca@linux.dev>
 <CAKEwX=PHyL16_ZVbozH6vcQpdqP-J2T0wUaNjhifEHq6H0qVkQ@mail.gmail.com>
Content-Language: en-US
From: Usama Arif <usama.arif@linux.dev>
In-Reply-To: <CAKEwX=PHyL16_ZVbozH6vcQpdqP-J2T0wUaNjhifEHq6H0qVkQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 08/12/2026 09:58, Nhat Pham wrote:
> On Tue, Dec 8, 2026 at 8:54 PM Usama Arif <usama.arif@linux.dev> wrote:
>>
>>
>>
>> On 08/12/2026 02:13, Nhat Pham wrote:
>>> On Tue, Dec 8, 2026 at 5:04 PM Nhat Pham <nphamcs@gmail.com> wrote:
>>>>
>>>> On Tue, Dec 8, 2026 at 4:07 AM Usama Arif <usama.arif@linux.dev> wrote:
>>>>>
>>>>> Commit 2ec6ad932675 ("mm, swap: only prefer nonfull clusters on
>>>>> synchronous devices") made the allocator take free clusters before
>>>>> nonfull ones on non-synchronous devices, so that the slots of a reclaim
>>>>> batch are contiguous and their writes can be merged.
>>>>>
>>>>> With zswap, swapout normally doesn't write to the device, so there is
>>>>> nothing to merge. But slots still pin metadata: a cluster keeps its
>>>>> swap and memcg tables until all 512 of its slots are free, and the
>>>>> zswap xarray needs a node for every 64-slot range with an entry.
>>>>> Preferring free clusters spreads long-lived entries across the device,
>>>>> so the metadata grows with the device size rather than with the amount
>>>>> of swapped memory.
>>>>>
>>>>> On a Meta production host with a 256G swapfile behind zswap, replaying
>>>>> two hours of swap slot allocations and frees with free-first populates
>>>>> more than twice as many clusters as nonfull-first, ~180M of extra
>>>>> metadata, and it is still taking fresh clusters at the end. Left
>>>>> running, it would populate the whole swapfile, for 640M of swap tables
>>>>> alone.
>>>>>
>>>>> Let's treat zswap like a synchronous device and fill nonfull clusters
>>>>> first when it is enabled. Discard devices keep spreading their writes.
>>>>> The cost is that pages zswap still sends to the device, on a rejected
>>>>> store or on writeback, may merge less well.
>>>>
>>>> Guess who predicted we would need this? ;)
>>>>
>>>> https://lore.kernel.org/all/CAKEwX=ML2oK4+8aaz89GFNgq=AwmEdXusG_EtkDNY8cbLbGtAw@mail.gmail.com/
>>>>
>>>>>
>>>>> In a VM with a 768M swapfile and a mix of short- and long-lived swap
>>>>> entries, free-first ends up with all 384 clusters populated; with this
>>>>> patch, 129 are, against the 122 needed.
>>>>>
>>>>> zswap_is_enabled() can change at runtime, so evaluate the policy once
>>>>> per allocation attempt. Otherwise, a toggle between the two checks in
>>>>> cluster_alloc_swap_entry() could skip the free list entirely.
>>>>> ---
>>>>>  mm/swapfile.c | 21 +++++++++++++++------
>>>>>  1 file changed, 15 insertions(+), 6 deletions(-)
>>>>
>>>> Reviewed-by: Nhat Pham <nphamcs@gmail.com>
>>>
>>> Aaaactuallly, on second thought.
>>>
>>> Say we have a system where some tenants use disk swap and some tenants
>>> use zswap, relying on cgroup control to select the backend (so
>>> zswap_is_enabled() == true).
>>>
>>> Would we disable Alex's optimization for the disk swap tenants? Do we want that?
>>
>>
>> They would lose it, yes. I looked at a per-cgroup check, but I don't
>> think it buys the disk tenants much.
>>
>> The policy only matters when a CPU picks its next cluster, and that
>> cluster is then shared by every cgroup reclaiming on that CPU. With
>> both kinds of tenants active, a disk tenant's batch still lands in
>> whatever cluster the last zswap tenant picked, holes and all, and the
>> zswap tenants' long-lived entries still strand the free clusters the
>> disk tenants took. A folio-based check makes the outcome depend on who
>> happened to need the next cluster, and adds a memcg hierarchy walk to
>> the allocator for that which I have seen to be costly in other places.
> 
> Hmmm I would think there is some degree of per-reclaim-batch (which
> will belongs to the same cgroup, i.e same swap backend)
> CPU-stickiness, no? Otherwise Alex's optimization wouldn't work in the
> first place...
> 
> 
>>
>> The disk tenants also don't end up worse off than before: from
>> 9a42aed48421 until Alex's fix, every device without discard was
>> nonfull-first, so on these systems this keeps what 6.18-7.3 did.
> 
> Yeah it's no worse off than before Alex's fix. Would be nice if we can
> get best of both worlds though :)
> 


You are right, a reclaim batch comes from one cgroup, so
the cgroup that fills the current cluster usually picks the next one
too.
The check only runs when a CPU needs a new cluster, not for every slot.
And zswap_store() already walks the hierarchy for every folio in
obj_cgroup_may_zswap().


I will send a v2 doing what you suggested.

>>
>>>
>>> I wonder if it's worth it to do a per-cgroup check here? We already
>>> passed the folio to cluster_alloc_swap_entry(), so we might be able to
>>> do some best-effort check here?
>>>
>>> (This is indeed getting really annoying to fix without vswap lol).
>>
>> The mixed case is what vswap fixes properly, since zswap entries would
>> no longer take physical slots at all. It is the proper fix for this
>> problem and I feel something we really need for swap overall.
> 
> Yeah no arguments from my end :) The core of the issues is really just
> the weird coupling of backends which have completely different optimal
> allocation strategies. Vswap (assuming we set it up right) just solves
> it at the root of the problem...

Completely agree!


