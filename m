Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225334;
	b=O0yZpMOofRvh4davllc4AJP8R3/SsHXWSUTcVmOst9K2Ws24CiocDe27m8VIpPDZuqLJ
	 JdLtTpMdDhTO35roJnrYfmqilLX5uj8HpYQJPZSKDssX491ZQsmXyhZN/0sgjdetIabrM
	 5hKTCwbzU6+BD3aSzeKH5XI43T8E8saZOptr165T5Wlzapa2/EQCpu0F2c4eEqwkkU6v5
	 Eb+r4k6eS6cf683OksM8VeDIQqN4FFzWZ49hC7qluiqormzmfkOjyuzOalYo7dDO8a8/O
	 VTNjCpx4PJv4eygqiz4Mcuek/b1tRnuIU6JRGfGxrrscDVYmTqL535Ejp8pXtVCIPJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XFJBYwP1fuWfiX99UGlTfLEbR4UArSwKKNbwo5MVp4w=;
	b=fPkgqnitgs3LDlnEryXR1X9moZJf3RUU1LxP0NDOF7z0VkboNncYAPQTHQGlLQYv0Lm+
	 960RWnKRcg4wep/QY7dTy/1rXi0LjnYvf9g2llObdLEK90QULRHRKL0bTU1mtokWewXit
	 BO8/frgBGF01p/ARefS0FPbd9GbUGzYZ02DqnQ5DCT7n141Ly+xXpzPtmUwo8Jg7zYplp
	 +Pvw+llQccAc07yAIpFgsxkbif704egnFmt4DwOJt7pHiG3hJO/Li26pTRDbyUwwmR2ei
	 5LC8Tjw4fix/zC8pnF9b4N4+IjcY1SJy4iDVpEWXe1h650CgfOYKUaYMw1lZQgYHJDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vd6URWCm;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34147606A33B
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 15:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34147606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vd6URWCm
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86103aaac12so7427604a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 07:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225333; x=1796830133; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XFJBYwP1fuWfiX99UGlTfLEbR4UArSwKKNbwo5MVp4w=;
        b=Vd6URWCmhxNDcIR9j1iZnSVVb14o59gA7cP7L+1PEVoT2iCgRr9Y8JbGlNqeyTuw7P
         6DNySuOWiSynK5Op6itCTcZ0z8/Uh332RJuPDB93u31hdl2InV4qMazLSn9cJ0FJJ4A4
         G+5MPtNIHoqfZDFKvOnb/f5ibLllHbA/1bjwfHoXW+3lMHt1IFG+c/sDwNT/hh7wSDiW
         0kzLsMjsNf0mBdqx8r3ykNsS+xzYwm0IwVehE0wuGKQZqUcz+yboLFsdN4hXJ5Qkr5Xn
         uskloFABTxrIaE/vsBjT3svnvChzzSnXiwLoPJLNx+8cC89Gq2mWIUHVjhB5RgyBubJF
         WlUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225333; x=1796830133;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=XFJBYwP1fuWfiX99UGlTfLEbR4UArSwKKNbwo5MVp4w=;
        b=JCzvwzRMA+PD+N5XQ9GA3h66cD6/5rDDs+JoCrMY77eQUJFLgmPiyhop9LqCFi2Zin
         uDGb1rsXfSJxO5j0N487tILb8UByL7NYwwpxkoCkXh4Eho77zQSzNsnabxEGhlTxYy10
         PAtJH4/Mp1+MMmZvlJrcxlPJ+tEOPuX1KVotk4ZaF6rk6Cp6u7z2Niky55AozL2QVMJd
         a/ow4DfisD2wG4GGVHZu07aBoMgh3KoYi2C5RaSM9ms1hIiRsfH8YX/PloJ2GvK9bsOx
         Ozt5BW8xCiIkGPYeBgaWDyriU6tZeMvtq22qp9gUVQ5OszZW3+RyT3qmASYAtH397J2+
         xa3Q==
X-Forwarded-Encrypted: i=1; AL+hErGp+P+s+a4f3KWWKJD8kVXbOpPryx1yHRJ9PHnMVDgOh6Yvb20Edwpu34pAGznq3zboKtPlnqlqrZnPqtY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oNMccdae6TJP51bcN1k8nnild2/sr6eglB+asnvP1LLhDpzz1
	RX7bx/09RIkpgASjdX4mdeR/SAGjAENlyK9Y33YGj7RvQt6IeYCYdQYziCBzPQ==
X-Gm-Gg: AZFdTZevxkLuNZwnVzoaUELuzCmCth+ia5ruJIQFIvnOHsqGDjncECbkmEFmBZ/xDd9
	su4MxyqKVM65Jj1E+RQGEtJNouJ8NceTtOG2mzbXrIzQA35oIeD0LljJZgHqGJLU9tk3IXcFSdk
	QO4/hjTEftxtY8naZ2gLLN/5pgVBnry3T9z4dkBCw7pysQXdwtc7PzG5nIGzPTukAYuTKgrm1XN
	UUMIpzH+sV0FMH2dUlXz+hMjG79KyQFCbz7E0LmrhSE9VZfFXRYCTjnqnMlNFh5Qfvu6ggzXVIH
	gDykUej6fAynct08ni5moqFmTtuD/hPQb89eSfbnyUyp+PkPI3LciTf/xI5pe6t/02ke3dPf6JF
	hQpSxmISlbqqlyISt5+5SqB+3hBlHk756lcFqfkg/YSeUdYo4CjTvWiBvWZL0ygbjAfEMRA3JJP
	wuibIHulbq8TEcPISh6+jQ782ClQqA67MWQoKe9iHP4bIfgtyuRIkJ8dAackDcsMtVy0fOyL7z3
	RJ4Wd6ZUZa+YLviS5j1nVwUubgyMv6viRxv42mox4ZqFeNY7Ath6OzaaJiH7nPGfIaTUY3rUT0G
	1/+HKsmt15AWrw4deCHbgsDUAu8IE4+g+CRsfgEPxZkAHmYwmOOKuxKJG0s=
X-Received: by 2002:a05:6830:4c0e:b0:862:b1cf:cdcd with SMTP id 46e09a7af769-8631594f21emr31185695a34.16.1796225333091;
        Wed, 02 Dec 2026 07:28:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:10::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168c1bc5sm28037906a34.6.2026.12.02.07.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:28:52 -0800 (PST)
Date: Wed, 2 Dec 2026 07:28:52 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Michal Hocko <mhocko@kernel.org>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Qi Zheng <qi.zheng@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [RFC PATCH 2/2] mm/vmscan: don't demote in memcg limit reclaim
 while the node has room
Message-ID: <20261202150538.294531-6-joshua.hahnjy@gmail.com>
Mail-Followup-To: "Huang, Ying" <ying.huang@linux.alibaba.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-3-joshua.hahnjy@gmail.com>
 <87qzg1yv12.fsf@DESKTOP-5N7EMDA>
 <20261201155714.294531-1-joshua.hahnjy@gmail.com>
 <87fqwgzau0.fsf@DESKTOP-5N7EMDA>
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
In-Reply-To: <87fqwgzau0.fsf@DESKTOP-5N7EMDA>

On Wed, Dec 02, 2026 at 10:16:07AM +0800, Huang, Ying wrote:
> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> 
> > On Tue, Dec 01, 2026 at 09:45:13PM +0800, Huang, Ying wrote:
> >> Hi, Joshua,
> >> 
> >> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> >> 
> >> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> >> > nodes and only swaps out the ones it fails to demote. Demoted folios
> >> > stay charged, so it does not bring the memcg closer to the limit.
> >> > It still counts towards reclaim progress though:
> >> > - try_to_free_mem_cgroup_pages(): If demotion can satisfy the nr_pages,
> >> >   pages are not swapped out.
> >> > - try_charge_memcg(): Demoted pages count towards progress, so retries
> >> >   are not used up.
> >> >
> >> > When toptier nodes have room, this is the undercommit case that commit
> >> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> >> > describes at the end. A memcg at its limit keeps demoting its own memory
> >> > to the lower tier with no bound, as long as demotion target nodes have
> >> > capacity to take the demotions. This leads to memcg-limit bound
> >> > workloads on otherwise empty machines to run mostly out of the lower
> >> > tier. If NUMA balancing tiering mode is on, the demotions constantly
> >> > churn against promotion that then brings those pages back to DRAM.
> >> >
> >> > This has been observed in Meta production workloads, where we see
> >> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> >> > continuously being hammered while DRAM still has 60% of its memory free.
> >> >
> >> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> >> > node that pgdat_free_space_enough() considers to have enough room, as
> >> > long as memcg can swap. This is the same check that promotion makes
> >> > to determine when the toptier is full.
> >
> > [... snip ...]
> >
> >> > +	if (sc && cgroup_reclaim(sc) && !sc->proactive && memcg &&
> >> > +	    mem_cgroup_get_nr_swap_pages(memcg) > 0 &&
> >> > +	    pgdat_free_space_enough(pgdat))
> >
> > Hi Ying, I hope you have been doing well, thanks a lot for taking a
> > look at the patch!
> >
> >> pgdat_free_space_enough() is much larger than WMARK_PROMO.  Is it better
> >> to use a watermark that is closer to it?
> >
> > Yeah, that's a good point. Thinking about it again, I guess space_enough
> > is only the ratelimiting threshold, so it wouldn't make much heuristic
> > sense here anyways. Maybe pgdat_balanced() is a better fit here? Then
> > this check here will be in agreement with kswapd.
> 
> I'm not sure whether it's good to use pgdat_balanced() directly.  Could
> we use a simplified version with just some extra free space to deal with
> stats drift?

I think you could have an iterator that just checks the usage against
the promo watermark, maybe like:

for (zone) {
	if (!managed_zone(zone))
		continue;
	if (zone_watemark_ok(zone, 0, promo_wmark_pages(zone),
	                     ZONE_MOVABLE, 0))
		return true;
}

As for if we need the extra free space I'm not really sure. It would be
there to prevent an accidental demotion skip, but given that the drift
can be at most 125 pages per cpu, I'm not sure if it's big enough to
cause too much concern? Also I think this would push the error in the
other direction where we demote when we have enough room.

I don't feel particularly strongly about this, just wanted to think out
loud. FWIW I think migrate_balanced_pgdat() does something similar.
If you think this will be a concern, I'd be happy to just change that
watermark check above to promo + step.

> > Hopefully the rest of the commit makes sense to you.
> 
> Yes.  I think that it's a real problem we need to deal with.

Thanks Ying! 
 
> > Thanks again,
> > I hope you have a great day!
> 
> You too!

: -)
