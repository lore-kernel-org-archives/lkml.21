Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507507;
	b=Ev8xnmlbuqitbrdaS2LyVtMA75kPp1cJ0cpuGkdS1uqamswfHYwqKcWsQ39UUEBq+pqY
	 g9SM5V5ky5EZqsKplokur2Y6IVkU7ZcKgNaAwImhWrRSxthVjnHry+w9gwfT0w1kuW5DX
	 9vbbQwxUIRGW0LDeEEUyitGFZcOr25kuUhU4cePVBuxZaAtFBgkvSO8pM4qQAhU6dT+zN
	 vvlYy5xEfGkdIWNEZ5qvkXYUi1thGhcLgIe8Bs1MSoghxTKfSHeB9T35PJNFQVnNJNoLx
	 UW8I99xfRuNBsgoAoNb5yXRgGPfn+AHQa0Hk5EcnA6rDUP9d6LS3WhU0J8A8KSIfrdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dmBVeRagu5qFsu+EZHFhhQED5V0uUp/afBUu+vXkt0Y=;
	b=PG5PI0VMqfddn+SHVyktg8Ct/HUReiwkGPVUz5NR4dDIcx0YAFG13/B9gWQE0+rS3TAJ
	 03P3aCZpGzHO44ul3gKR5FFXGWeLBdj0bxBacFazy48XSqMqw9Vap+P84rJh7uWAS5UGT
	 Z/2ufW/TqorZgG0FmU6AZi5OvzLQ3uonqjiudSR22x0Ld6RgfD6QOWcbrAn61wT4s6lYQ
	 SiH5VbXsQhLb9ycQv2eJO1l/hA0/Ap/wzzq19SeRDexvkPs7ydcVbO0NYEeTsycJ+/Vzn
	 GF/ViTaLzctnmrrD1ax9Ku7MqoXbMxrNx8V0IKZ4DFo6JCWzx1KLu7F3rzkC21p+Ldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8YENRFV;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F8D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:38:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F8D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8YENRFV
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55e717f7c9fso7784961cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797507506; x=1798112306; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dmBVeRagu5qFsu+EZHFhhQED5V0uUp/afBUu+vXkt0Y=;
        b=A8YENRFV4Aio4/7gHjySeR8Bov+jBNyyXPTW79kQqwIwxuGUWEq8tT0EMrtZvdC9eE
         /6SFUTk8BnVlD1GAybAWmbDnWp8z6FJbu86VF91+zMs/PGuV/0gaXSoYPRbBMTYochRp
         hZhe0PFPJk16aP4Z5NQWz8cTAgfHojI0TIjplKks4HiBx9pc7Brdg1dal7ThPkcEWKkd
         t4U2IrW0OArkOuq1vxK5CkM2od4/l6VKZatAQguoM2GJ87tg2sT3XoKgolBj1pqTn9Fp
         EDV1bPlWa2kSEDyb5msl8uXXAzYwpn0nLVOctGRdmFbBIaeubbBh1la75PrWBe2dfiex
         Y65w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507506; x=1798112306;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dmBVeRagu5qFsu+EZHFhhQED5V0uUp/afBUu+vXkt0Y=;
        b=0pUjwcY9b4xbv0Fxt+zJUF2n4YutVQFwlPbE9FFW5JuRjm19D66JkmDSyo5LnfjVqC
         fSeAuvSisN62ZK4HSbXX4JpfVZ08OeJg1bLF1k66PHrCL45HO2qmoBjIupJAZVnNYIzg
         T2NXro+q5AzY95kMbmDJnUnE4bJIgQYa7YMi65u/YwvLqD6PH9kbR3dvr5fhq9sGMC1X
         C3cRWbqZ+s5WZrbqusKX0DzNT74Ttqp+RkNHayzRq4BqBzzYW+o5lhP8x9iX1Z4Tt9Nn
         x+212B6+kDjzW9neRxVnnX8JELq9oAAPUA+mSZaDYECkmwmqY5C0jltg+swU18EXonrh
         rtFg==
X-Forwarded-Encrypted: i=1; AL+hErHG2ahmKV5p00d1cXdDiQpj2/FbMR0u/If5zfSVoTYgfkK20wTo2Agd07CH0p45VjCR9qgkaDoKGyZbzA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOsEcsqdHylv1Q71wA/8xa53gbDMBUb2aXZ8nYHJQu7hcRcFUV
	6jDfgfzL3eqwm3oH0/S0tScb+NCdoaRYAN4qY3XkTXrzlGLRjQIOfiks
X-Gm-Gg: AZFdTZd6cjfyiL61Mhacx3e7DaXPzZABf87iJay/utZXpevFjNglqdZRWc2xlUu2mYk
	94wscnihymdGF0zyEeaG5dq04W7VZ4yGAeX7buBVlF4pfikL1zBok5ngwOj0UW4uAXng+s/te3Z
	KiELIHB+BIVDOa/sGFc3WibZmUjq3AJK3P/ps19IfVtba2+RZgjcoJgVBaDyfca2HHYX7cSRM3x
	tVglgxZd44RuuOfzwfNEZWoDcZr3hEVLLcx+R+N50Z5t5mL1tDsPHGiIF7K6AHqRcOhNSl/q45P
	aQvg3No03gcX9abwCTKzVwL3L7nKOdTG2hr83EU+DpJjGXvCG4Oh2wtpNFxvqUa3QDhTuVUUpjG
	hIvrWV9bwY+1DQ97kOQGW+IN//lS4gY/BmphrJcWbuRMNnLhvWdSMPvguJPr/xc9behkKxRSv3A
	CcK30aAyWMWWOpkcv3vqsKShHvQVIVx51fiZrwv7do9OyIsvl+reCnWdg4QVcvKUBTaEb14Z9nQ
	iAIYWleaChXL/cNjSHAiMY6TUz62etEUvyH4OyIB09Mw9FjE5hgx98cL9UeqXkM7izyHBYeRR31
	CJqSMOroNwaHYZkbFtFpMquUJ8VNSdykbuCnTcXP7LTMSTvL444JN/t2WnyuLYzwZwLSi2mraw1
	aZlGAmw==
X-Received: by 2002:ac8:6e88:0:b0:55d:6cfa:3e78 with SMTP id d75a77b69052e-56050abba83mr15509921cf.34.1797507506123;
        Thu, 17 Dec 2026 03:38:26 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243d9de52asm31766916d6.36.2026.12.17.03.38.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:38:25 -0800 (PST)
Date: Thu, 17 Dec 2026 03:38:24 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261217113031.500509-9-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <axrhndQ0Jy7qB0qj@linux.dev>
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
In-Reply-To: <axrhndQ0Jy7qB0qj@linux.dev>

On Thu, Dec 10, 2026 at 09:37:40AM -0800, Shakeel Butt wrote:
> On Tue, Dec 08, 2026 at 04:14:45AM -0800, Joshua Hahn wrote:
> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> > nodes and only swaps out the ones it fails to demote. This is so that
> > limit reclaim participates in the cross-node LRU aging process.
> > 
> > But demoted folios still stay charged, so it does not bring the memcg
> > closer to the limit. It still counts towards reclaim progress though:
> > - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
> >   the pages are not swapped out.
> > - try_charge_memcg(): Demoted pages count towards progress, so retries
> >   are not used up.
> > 
> > When toptier nodes have room, this is the undercommit case that commit
> > 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg reclaim"")
> > describes at the end. A memcg at its limit keeps demoting its own memory
> > to the lower tier with no bound, as long as demotion target nodes have
> > capacity to take the demotions. This leads to memcg-limit bound
> > workloads on otherwise empty machines to run mostly out of the lower
> > tier. If NUMA balancing tiering mode is on, the demotions constantly
> > churn against promotion that then brings those pages back to DRAM.
> > 
> > This has been observed in Meta production workloads, where we see
> > pgdemote_direct taking up about 80% of pgsteal_direct, and CXL bandwidth
> > continuously being hammered while DRAM still has 60% of its memory free.
> > 
> > In can_demote(), for non-proactive cgroup reclaim, don't demote from a
> > node whose free pages are above WMARK_PROMO plus a watermark step, as
> > long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> > tiering mode. The extra step keeps a node that kswapd has just balanced
> > from immediately counting as having room.
> > 
> > The tradeoff is that while the toptier node has room, cold pages that
> > the memcg already has on the lower tier (e.g. from proactive reclaim
> > or earlier pressure on the node) can stay resident while warmer toptier
> > pages get swapped out first.
> > 
> > This still leaves 3 participants in the cross-node aging process:
> > proactive reclaim, kswapd / global direct reclaim, and memcgs that
> > cannot swap out.
> > 
> > Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> 

Thanks for your response, Shakeel!

> Hi Joshua,
> 
> I think this patch is just papering over the corner cases of the
> existing reclaim code, which is itself very confused about aging now
> that we have tiering and demotion.
> 
> Before tiering, each NUMA node aged its memory independently (whether
> that makes sense or not is a separate discussion). Once we define NUMA
> nodes as tiers, aging spans nodes/tiers, and demotion is part of the
> aging process, similar to deactivation from the active to the inactive
> list. Johannes made the same point in 3f1509c57b1b. In that world,
> avoiding demotion messes up the aging, and the tradeoff paragraph above
> is exactly that. That said, activation and deactivation within a node
> are much cheaper than promotion and demotion across nodes.

I think that is at the core of this issue that I'm seeing.

The LRU is a heuristic, and the active / inactive split makes sense
since it's a cheap way to manage the heuristic. But when it comes time
to move the hot / coldness across the tiers, there are two problems:
- Demotion is more expensive than just moving folios from one list to
  another, and
- It requires an additional cycle to demote + swap out.

I don't think we can realistically make migrating pages cheaper, which
is why this patch tries to address the second part of the equation.

> However the reclaim code is still structured around aging within a
> node, and demotion is patched on top of it as a hack. For example,
> get_scan_count() computes the scan targets of a node only from that
> node's LRUs, and shrink_folio_list() treats demotion as one more way
> to evict a folio and counts it as reclaimed. That is why demotion
> counts as progress for a memcg at its limit even though nothing gets
> uncharged. This patch adds one more hack on top, which decides who
> takes part in the cross-node aging and who does not.
> 
> We need to take a step back and restructure the reclaim code so that
> demotion is part of the aging process from the start, for example in
> how we compute the scan count. I think aging needs to be done across
> tiers/nodes, not within each node. I don't know yet what that will
> look like concretely, but I think we should invest in that instead of
> adding more hacks to reclaim.

I think changing the scan count is reasonable, although I don't think it
addresses the core issue which is that aging is no longer a cheap
operation since it requires many more steps when it involves
cross-tiers. Part of me wonders if each tier should be more aggressive
with tiering within the tier, and be more conservative when it comes to
moving pages in and out of each tier. That way we keep the cheap
active / inactive management but become conservative about doing
additional work to manage cross-tier migrations.

Just spitballing some ideas here for better long-term management.
I think maybe this could be something that could be worth discussing
in the upcoming LSFMM.

With that said, I wonder if there's anything short-term that we can do
to mitigate the scenario that we're seeing here, or the special case
that was outlined in 3f1509c57b1b ("Revert "mm/vmscan: never demote for
memcg reclaim""), which is an underutilized system.

Thanks again for your thoughts Shakeel! Looking forward to your reply.
Have a great day!!
Joshua
