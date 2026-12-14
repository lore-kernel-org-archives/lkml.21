Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287693;
	b=Xrqlwi7G/rObaAFqkaBTN+Xj/HS3KnYsWOqYNo6Nf3hdGzmOBeuTPALGnfREG8Ep1q3O
	 uEZkTFtdH2cVF9yjCl3q6/kB+0dNaedokJccztLy05KUKiTMz7LFGIbZS21a3VxDXLRMp
	 KO1QHajrgjjKY78aWRa3JBSUY4HaDrGvd9ADM02YaBsY4bWIVFcxsOzyZ3Bslg7xP4rrv
	 pV3Tf8qOLMaJWF2l8Y9X5mrVEo7Z7lM2zvrSdEJ810K5yu8bBt8giXEIWN8/Zf4+m8Mst
	 p4R90L56rEux+CSuYu+bervePqsU3G7nGD1pDncU4uzCixFivZbjDqv+rxdKi8u0zxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287693;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hlOSrZ/S/OBoC9G+0iG/AcryijHfoERvT38OFkxX0hY=;
	b=1hfY9gIu9UIQxbE8obcSSZH98FzQiDrFohWfj8lI8bz/x38gaFT8hR8fJSuQ4T7PTwqx
	 EIg1y4lWlLfkKYIkWewPFkbRNxWrIbPfHMJUlngIN3W+oWQTkJOzBjLNpwbz8wqiffluM
	 6yBFsW51KL+GaTUMqeQF++tLOmjk1urncdzcd6SE2uEkwk4+5+vCLK+FkDfWzdVOG10JN
	 RLTyMP34+tqH7VlEtcGojUuysajeh1EUWhLwyWCy8mezCdPlg7wsJL1CFYKYbsXdd0Rx9
	 Hz6TN4cATUKFK9v84o7op96Mp3whN3abyOH3L5IzW2DhR+BD507sfP7JcMtRs9ho0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gt7vHgNH;
	arc=none smtp.remote-ip=91.218.175.141
Received: from mta0.migadu.com (out-141.mta0.migadu.com [91.218.175.141])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8850606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8850606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=gt7vHgNH
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mCe6kOYJD86vAAN4RMO+ss4NT2lX62G6pF8gbjs3FWU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797287689; v=1; x=1797892489;
 b=gt7vHgNH5E/iyi5YryXLFlapf30AtqRrXFr+9nw8g+qoJGTuGkVd92I5jsxqjPU0Nnbxzujr
 5solVyzpEpVNwxvxxrqgOZdYpF0ixuIK95Q0N0iKJXavhYQ6WsZYJTnZyWJ29L2f239ntYzgxKn
 zTWx+dhOkwj/RbLz4bEo2tfs=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b673c6caf6b4776b;
	Mon, 14 Dec 2026 22:34:49 +0000
X-Mizu-Trace-ID: b673c6caf6b4776b
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 14:34:44 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Kairui Song <ryncsn@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Nhat Pham <nphamcs@gmail.com>, Usama Arif <usama.arif@linux.dev>, 
	Hugh Dickins <hughd@google.com>, Meta kernel team <kernel-team@meta.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, jiayuan.chen@linux.dev
Subject: Re: [PATCH v2 0/4] mm, memcg: stop orphaned swap cache from using up
 memcg IDs
Message-ID: <ayBVKl-AGp1gMolk@linux.dev>
References: <20261209193504.737094-1-shakeel.butt@linux.dev>
 <CAMgjq7BRTdtLZ5LEEA6vj7qu8jntt9DEuthjpViiiZCgwKEX=g@mail.gmail.com>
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
In-Reply-To: <CAMgjq7BRTdtLZ5LEEA6vj7qu8jntt9DEuthjpViiiZCgwKEX=g@mail.gmail.com>

+Jiayuan 

On Tue, Dec 15, 2026 at 02:16:00AM +0800, Kairui Song wrote:
[...]
> We had a similiar problem but with a different source, we are seening
> that swapped out shmem pins the ID. And they can't be reclaimed, until
> umount or swapoff, so I think the root fix should be something like:
> https://lore.kernel.org/linux-mm/20261209-b4-objcg-map-v1-0-a896dc7ca970@tencent.com/

Hi Kairui,

Thanks for taking a look.

Yes, removing the private ID space, as your objcg map series does,
would stop the ID exhaustion no matter what holds the slots, shmem
included. However this series is about the orphans themselves. Even
without the ID limit they keep their memory and swap slots: Jiayuan's
report has 250 GiB and I am seeing couple of GiBs to tens of GiBs
stuck in orphaned swap cache.

> Not saying I'm agains your fix :-D, actually I agree with fixing it
> first. And orphaned swap cache is a problem, and we have another
> related report and fix attempt here:
> https://lore.kernel.org/linux-mm/20261014090821.227366-1-jiayuan.chen@linux.dev/

Thanks for the pointer, I missed that thread. It is the same race as
patch 1. This series retries only the slots of the folio that could
not be freed and walk the whole device only if the queue is full instead
of walking it each time. Though I think even that can be improved. In
addition the patches 2-4 cover additional sources upfront like migration
and split, the KSM copy in do_swap_page(), and reclaim after the process has
exited.

[...]

> Hmm, will this cover all paths that can leave orphaned swap cache?
> Seem not and this is best-effort?

So, for the paths that are covered, the retry is not best effort i.e.
a folio is retried until it is freed and if the queue is full, a full
sweep is done (which should find such folios). However there are
definitely paths that are missing and leace an orphan behind. I did
another sweep and found that I missed __uprobe_write(), KSM's replace_page()
for folio under writeback, device-exclusive entries.

> What about reclaiming from the swap-cluster side instead? The existing
> per-device reclaim worker could be extended from full_clusters to sweep
> in-use clusters with cache, just an idea though.

That worker, like the allocator's reclaim of full clusters, only runs
once swap is more than half used. In our prod hosts, ID exhaustion is
happening even when swap is mostly empty.

A walk over all in-use clusters also has to read every slot and look up
every folio still in the swap cache which we should avoid or should be
very rare. However I think if I move my patch 1's retry queue to the
swap side by marking such folio's cluster in a per-device bitmap and have
a per-device worker walk only the marked clusters then that would work, no
need to handle fixed size queue (in my patch) and should be better than
full sweep. I will prototype this and if numbers look good, v3 will be
that.

Shakeel
