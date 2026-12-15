Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332483;
	b=ym2TQdE0dPYqhjJuOp74ZtkvbyulS62+mlo6zYmEn/6O1C8y5XgyG6Uab8Ta0aGnNw3z
	 HopZVpf9WTCICimEmeHTQ8MOJBeYxF1Thim8xN5VkGG4d4BtSnlZ16kM8xC5uZSPUZOd4
	 rz3KD/Z2O6ysa0szDL98ENjxcHfso1vAB5sEy1Fb29fiQH1hBRfoVvI/jn6lLjOtdO95Q
	 OjclSKoIFVQWeqB7sysRfrWf3r7mIsrSZ4akjpASHnfCKLrwkH/y7KENClR4v7rP5b9Tp
	 zvjZrVd62HLTXtJrGVpdFSAv0vhAYP7YUPEibyt2osvcWkFLUxcxiEwwtrS15Gxz/OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+6mQaMkwzjrmJGSN2faYRiZyiR6CUWDSk3k12TIp8Yw=;
	b=giwFTxCC/xZEUeg2pozAEOqNDiBOz5UssultbROFhajrOMybvCMj6fyHA3s3b5jEcJ9R
	 xpadqLUpWTMFoVjwgLdi3/9NnMHfADpscNX28FP89PEwkMCkyALughD7I8HeeAHR3SBlz
	 YStg2ilYlkBDbC9JfGknFsiziCoHy4RHzWnVgoUGyoa9esZdqsHUDuDosnGS/opQhMFvU
	 9Ulq4bIMqCwEDH4bIT4Vn4in1RNkXES00b1Xis/kDxF3VH2vbnL+0oQivY6ag7LwpRkfB
	 eptfFGgcTW3oH3ZYFQhjNZtqndBu/KKfTWZfMn3fww8KUaLM0tuZLDUBl0k/WSvdhow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tot5zMIt;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F1F606A33B
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9F1F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tot5zMIt
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-9213922de73so7749886d6.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332482; x=1797937282; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+6mQaMkwzjrmJGSN2faYRiZyiR6CUWDSk3k12TIp8Yw=;
        b=tot5zMItClR6sxA2YyN3V5GOIiFxgtbUhqkBU0XhD6RT6Xaxd1l20qg3v/5P3xtscb
         kL2cSWDprZteaR2kxFPUezobZJpZfmgQa6V6z/6dv4BaITxAICsmQVi/vbqPepJRfn8d
         kwop52PKo5DHJUdnkR32pzs9giSXE/Jgpw2J+OuLIm1QEyzQLNpOCz4OgaU21nGJuXuM
         wY+PyXDhrs/0UvMTOL9RhoixG7QtXVbioDM8de21yrKU7M5SpGy4Bp8r3SyjFHSsUJS1
         UR9J9vQ7I04jQnUc+BTnrqylokNNFPqrFRRev9DPu24GKYipF5ckf4mjHaur9E7pCH2V
         95FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332482; x=1797937282;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+6mQaMkwzjrmJGSN2faYRiZyiR6CUWDSk3k12TIp8Yw=;
        b=v6qmMkLM7zZjqenNwXXT/vktaB9O/Ghzn2JKx/jzLzz9+sdwvz/KHzwNZM3EkyFadl
         xdrNzoJ1buomz5XdbIrW8EONr35vyHUGq27Y/hEcGyxn72H7N7Br6fv3QjoN/d65crH0
         KUKKIMAtl7vccWDcZeCLW19PrdiHMb0kb0eq25kCZCw1MwMandjLu6Jq1z5DHP6sj1tQ
         vfz0MbkfQ7bwJhyQBDGnYvyZJlTX6Yp4LzPkgvZiXnGBE8hUCptmJkTfS4R7tf4qA8mc
         TXRa7PjJlsLSvUVqWNWG4umd7nxz6OhPXSdJBTR1TGehozXv/xA9djsNpqkxqBUkc59J
         oNRg==
X-Forwarded-Encrypted: i=1; AL+hErGO4AFpuRdisNQVzpaUXPZtU+g59StXvTPApYtHtkMNWzBmKPr1LA+CN5p0A68In0WZpKWRWQrXfNrglik=@vger.kernel.org
X-Gm-Message-State: AB4q+uER5ERdZtEKrsT5y+j14LKjWHBtdaIkMtVY3ktGDRpqUafKu3U7
	o+31yF2yRqNgqpEOTE3fPhezgcQDwsRWtK3tELXUJL8yhFrFHcUJuPZl
X-Gm-Gg: AZFdTZfjeQ/F9vSfxoM2xq8cVYAYpRSpr5GCgtGT9V1/tWG9+TWZkvvq9gbquh0yC6x
	AdW+3JOhgaZFxMmWCrFtbsDbrjuX1iBbYmLy/fUUdNgoKpVgbZFB1vple7sf0mn3ozvpfeJvZMu
	lrx4kLK0Zko0eK8cYk7cBdbM/BlVci8ev90LwjoHaXwLpyj4TROmhknKtx63MiGDsHECQdr/dr+
	hNXUXojfHkYbQxDh5KHqPsP/Gg20a7in8CAoajdIrLSkoZCfT9n/JZrtHXNnrtpkovMyzHB1hGI
	TYG+nHTPoLUugRx9Mrc2shrMhNSxW9M/ojdrerx44qg00ZHtv9OQlpAMzYRtbRyZRZV0ZeY/f5S
	86ReCekYME8y+DWQroVogcMqUw1KiyNETn2EZezR8oteKdqI+9v6uUNmEF4h9JBctezmzEbwe+s
	17+nHvyFUL1AytzRAL564tinTOkp0zWqRRV7VU7cU3s2RewCMJQjAnpBdTZ7qpAQc5OOE6XOLkx
	kjSV+30y2B1CMCMeQd90OLMBMYV0awPAy908Go2O6K6qIpUm6cfeKSM97PWYr1uuMBwuf4Fbfnm
	AwJlDtYCoh7l/37yJLUTpqqLhFBf4o9SoPn0srLUMqNyHirIe199SzISQZqw7lquiQAwPN6fkjp
	arSY+bQ==
X-Received: by 2002:a05:6214:3c9a:b0:923:b6c1:47dd with SMTP id 6a1803df08f44-92423b56ffdmr31687916d6.46.1797332476979;
        Tue, 15 Dec 2026 03:01:16 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:49::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9242690da89sm8227796d6.2.2026.12.15.03.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:01:16 -0800 (PST)
Date: Tue, 15 Dec 2026 03:01:15 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Chris Li <chrisl@kernel.org>, Kairui Song <kasong@tencent.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Barry Song <baohua@kernel.org>, Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH] mm, swap: don't retry swap table allocation from reclaim
 context
Message-ID: <20261215105121.500509-4-joshua.hahnjy@gmail.com>
References: <20261214141729.2689622-1-joshua.hahnjy@gmail.com>
 <ayAsfxOoj6oqo_Cq@linux.dev>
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
In-Reply-To: <ayAsfxOoj6oqo_Cq@linux.dev>

Hello Shakeel! Thanks a lot for taking a look : -)

On Mon, Dec 14, 2026 at 10:03:48AM -0800, Shakeel Butt wrote:
> On Mon, Dec 14, 2026 at 06:17:28AM -0800, Joshua Hahn wrote:
> > When swap_cluster_populate() can't allocate a swap table atomically, it
> > drops the cluster locks and retries with GFP_KERNEL. Every caller of
> > shrink_folio_list() runs with PF_MEMALLOC set, though. In that context,
> > apart from waking kswapd, the retry can't do better than the atomic
> > attempt:
> > - Both attempts pass __GFP_HIGH | __GFP_NOMEMALLOC, so they get the same
> >   min / 2 watermark and no access to the PF_MEMALLOC reserves.
> > - __alloc_pages_slowpath() gives up before direct reclaim and compaction
> >   when PF_MEMALLOC is set, to avoid reclaim recursion.
> > 
> > In theory, another task (e.g. kswapd) can free pages in the meantime,
> > which would let the second attempt succeed. But in a VM with
> > vm.defrag_mode=1, none of the ~160k fallback attempts under PF_MEMALLOC
> > succeeded.
> 
> Here we know how many second attempts failed but no idea how many succeeded,
> right?

Actually for the VM tests, I do know know that there were actually no
successes. But this was under a very specific scenario so for the
O(100k) production number I don't know how many times it succeeded.
I'll make this clearer in the next version.

> > Skip the retry under PF_MEMALLOC and put the cluster back on the free
> > list, as the existing failure path does. Callers outside of reclaim are
> > left unchanged and keep the fallback.
> > 
> > Previously, the futile second attempt was made without __GFP_NOWARN,
> > and at Meta this led to O(100k) warnings per day across the fleet.
> 
> I don't see __GFP_NOWARN in the second allocation attempt in latest mm tree.

Yes, I'm not adding a __GFP_NOWARN but we just skip the fallback under
PF_MEMALLOC so the callers outside of reclaim still do warn when their
allocation fails. I'll reword it so it's clearer in the next version!

> > 
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> > ---
> >  mm/swapfile.c | 12 +++++++++++-
> >  1 file changed, 11 insertions(+), 1 deletion(-)
> > 
> > diff --git a/mm/swapfile.c b/mm/swapfile.c
> > index bad1e45878cc6..759bb5746aa11 100644
> > --- a/mm/swapfile.c
> > +++ b/mm/swapfile.c
> > @@ -570,7 +570,7 @@ static void swap_cluster_assert_empty(struct swap_cluster_info *ci,
> >  
> >  /*
> >   * Allocate swap table for one cluster. Attempt an atomic allocation first,
> > - * then fallback to sleeping allocation.
> > + * then fallback to sleeping allocation outside of reclaim.
> >   */
> >  static struct swap_cluster_info *
> >  swap_cluster_populate(struct swap_info_struct *si,
> > @@ -591,6 +591,16 @@ swap_cluster_populate(struct swap_info_struct *si,
> >  					      __GFP_NOWARN, true))
> >  		return ci;
> >  
> > +	/*
> > +	 * Under PF_MEMALLOC, the fallback can't reclaim and has the same
> > +	 * watermark as the atomic attempt, so it is unlikely to do better.
> > +	 */
> > +	if (current->flags & PF_MEMALLOC) {
> > +		move_cluster(si, ci, &si->free_clusters, CLUSTER_FLAG_FREE);
> > +		spin_unlock(&ci->lock);
> > +		return NULL;
> 
> What's the consequence of returning NULL (or allocation failure) here?
> 
> Overall I think this is fine as only swapon, hibernation and DRM shmem writeout
> can call here outside of reclaim context. We just need to clarify in the commit
> message what's the worse that can happen with allocation failure here in the
> reclaim context.

Returning null here only means this free cluster can't be used. Then
cluster_alloc_swap_entry() will move to a cluster that already has a
table.

In the worst case nothing else has a free slot and folio_alloc_swap()
fails. I don't think we make the worst case much worse (in my VM testing
there were no additional successes on the retry, so it seems like we
fail in the same conditions), but I'll make this clearer in v2.

Thanks Shakeel, have a great day!
Joshua
