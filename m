Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506954;
	b=4dL4OC4kck35GaBroKsv5NdP5EKAjAZWvRL9Xq+i15A4HWcGkeB35/Z2mq+uX+MINf0m
	 /uZa4iRsBgW0VN0hbNmar8YuWJEVycUR+coX8FtbMEfttQtilAL9eGQy4OIE9EyWQaTbU
	 co0+yptnxYVLAc6siRaGq84JYS4DA33XcnfyxkTjaoryf/wjIfBGrNigzKbqhFmsWWmls
	 5L07/0zwJ07uUR6TVLPNcSVwXe/22vibT/GW8H5scIHfNTOpiA60wg0ayEB0JW7sHnfjn
	 bcAcEiHokIS1sl5S1A866IhMbp4bctrtBEEAnY1SijfRjtgiQis83kfAk8Gk725guBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mRwUEYTwBitbZX0JDWNkzLHpACd2DzJRteADbBYNjc0=;
	b=cjJIhbcaZdB4v0djSrqzexOexqtsiEau0tL/7FbrhogipJ/nGXPbGQUMfb5F1ytvBPtN
	 aKLFS8yqteF5iZ0K5iYKAMq15Uflpj0qwl++hqDlboek4znIzgkLkyQrq59ojOF0L2bHW
	 M9lBKwHVIamHUvUr3/TyV3tXjU1QsR8yN1hPKmsrk+4HGgRwSQqYTXbhRScjPY76r1fk2
	 wEje5DAkOftsRfnVgVyRRWf8JBUl6hzHJ4mc+44wBQ7ULtjiihfrBhA6rUHxd/l0KXkgz
	 146LA3rKLQVl6GdNWpF1Q6SmLe2RuVuI1WEdIhzIr+6dXqAjWxVYiC4kPB1nmaq9JoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avCC13Qw;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E981B606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E981B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=avCC13Qw
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94caa6bc4d1so96426085a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506953; x=1798111753; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mRwUEYTwBitbZX0JDWNkzLHpACd2DzJRteADbBYNjc0=;
        b=avCC13QwOI4u77tSc7TeaJudcYoi1ZbXKDGNLkPvZGSrbtgwzpedEP0dD6fhsNOtiQ
         9tkXO6WwmuPw4tyicEk77Cwzi4CRUxsn3x7keT0BCrw07xL0BZ2+cUyV0TGNxfepPy+v
         XUz52YB2U1NBq2wYQ0FEz8kOzLqVvtZU+0bCM+lzfk0r6/jQkjsD9cMOfqMd+CxK1Egb
         2v/eIb3sl6F98GfWyo1zFqELsfdO1u+pTGD7iyjNSXMzZFBVE1UKxhY0W58YNvVS6pXj
         gRQkaD8tY0D5Z/G/RcID/L4sFt+SUMb4BlRzqCMB8k7yeynhVLYcDQ8En/pgeCxEejls
         DzyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506953; x=1798111753;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRwUEYTwBitbZX0JDWNkzLHpACd2DzJRteADbBYNjc0=;
        b=YIjZg4B5hApb0DIpHTxI5BuEN4aHxA7w4XIb2+RnrijINVGZLC23exkrrb5t7T8a6X
         /UiolNZgLiswVxWead4eNHRCUkWAGIQBxlMtYVEvJ1vm5YW5gxnDnC5k4f+7qlhK6bmR
         1yPVF1hyMZlYvkph+Sdf5iypOm4TY3rSOIjiFeJpP1ry7P6vOl/B1vjla5tMossdVDJ5
         M4848jTehGab7hVyiI+8yiV/Sc3gZ9kf/gilQ+BZCTXSR3EFyXsLICylURp1O1us5oPL
         YZGLoF/6YpP+00btDnevgl1r3MUejWx+PQL49g5WH4gKxjYDc7zZ8hncm+ex3MzHVT+Q
         M2JA==
X-Forwarded-Encrypted: i=1; AL+hErHVkOZtLnRUK/y4UlZQ2CTiGKSAFjI8BuItHRiY+xjZqeuMKtF+qTiyl4cKQ9bheg7EvDSp6CDEZL+D+zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZZd0Xnk82Rn1akGHz1uF8eTBjQ+C/FUtgPnolozydtPvjzCSV
	DOYMhZv7se4zogQqOg+cz2X8H69Pekmbu07Zj/4mbRhhqZeRUXRH1DCW
X-Gm-Gg: AZFdTZevmmasJTnCJ8vxxIKJEPGUZIf2BCD5lNqp06Jeyvr9KctfwcOhs5/6k/cRstk
	aV76a/m8GxQad2CqH2x0cDoc2leQB/cFvmkRS4CyWzuAUsL2txOElsiidqpCOVyqHsMcXVUoBnv
	M1R24BucA4yifOTyCYoKt3tGdNk/M5HBXQFcEOkO0kJv4/EI2LxUXoNYVhQyLekKktKC2vihNAn
	fhj5JYrICKtnH7TlWyOgqLp16wdbn3KLrisP/WCcXat6BnXOMc2xfN3k1mWf99HYGm8NTNZZZ1E
	In1+H9EOXXCG3kz0qazNfqyeAfTQRhKZe308sy6o6/0vqsdyOJIEKoSeIt+bgVZBzYx9fnApuEl
	RIzsu+Vocefx59tXR5Pi0Ug/U9VBx/osmrko3OUADwcWC5EiByVEtVC0VcoMgKo2AZ7FLsKHctD
	tka6CZ0dQNw7BAsaCSQVTsbxy1N02+LNruHvF41tWHPKz2xHz8+NMc+ZrV4Y/iakWKPhUlgr+7T
	e1vu+5QlF6ZLOm/cTrp06gPRmTPEurwRoRIVq3ijDWYMrTYVoOyegqHJwhyw1/PH5FESyngaSlf
	1hrNQwGK/Nz7gUhNUMB469c2P91kLPGcJUYWU5ZuKk4HDJbIbH2Hww49wnfugDR7h+rOxrZUGOw
	Af7b7
X-Received: by 2002:a05:620a:28cd:b0:94c:a8dc:78b9 with SMTP id af79cd13be357-94f13e1bf5dmr251998685a.74.1797506952611;
        Thu, 17 Dec 2026 03:29:12 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb8c53asm398106685a.32.2026.12.17.03.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:12 -0800 (PST)
Date: Thu, 17 Dec 2026 03:29:11 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Zi Yan <ziy@nvidia.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>, 
	Ying Huang <ying.huang@linux.alibaba.com>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261217112253.500509-8-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <065F777D-EA6E-4583-A673-00F562584988@nvidia.com>
 <20261210163132.3155944-18-joshua.hahnjy@gmail.com>
 <DNH83K426X9I.33KS6PN9IK5VO@nvidia.com>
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
In-Reply-To: <DNH83K426X9I.33KS6PN9IK5VO@nvidia.com>

On Thu, Dec 10, 2026 at 12:19:21PM -0500, Zi Yan wrote:
> On Thu Dec 10, 2026 at 11:46 AM EST, Joshua Hahn wrote:
> > On Thu, Dec 10, 2026 at 11:11:16AM -0500, Zi Yan wrote:
> >> On 8 Dec 2026, at 7:14, Joshua Hahn wrote:
> >> 
> >> > When a memcg hits a memory limit, reclaim demotes folios from toptier
> >> > nodes and only swaps out the ones it fails to demote. This is so that
> >> > limit reclaim participates in the cross-node LRU aging process.
> >> >
> >> > But demoted folios still stay charged, so it does not bring the memcg
> >> > closer to the limit. It still counts towards reclaim progress though:
> >> > - try_to_free_mem_cgroup_pages(): if demotion can satisfy nr_pages,
> >> >   the pages are not swapped out.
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
> >> > node whose free pages are above WMARK_PROMO plus a watermark step, as
> >> > long as memcg can swap. WMARK_PROMO is where kswapd stops reclaiming in
> >> > tiering mode. The extra step keeps a node that kswapd has just balanced
> >> > from immediately counting as having room.
> >> >
> >> > The tradeoff is that while the toptier node has room, cold pages that
> >> > the memcg already has on the lower tier (e.g. from proactive reclaim
> >> > or earlier pressure on the node) can stay resident while warmer toptier
> >> > pages get swapped out first.
> >> 
> >> This approach looks like a hack to me. A proper solution should make
> >> memcg memory tiering aware and use a proper policy, e.g., counting
> >> lower tier memory usage as N% of the actual memory size. With that,
> >> demoting actually reducing the memory usage below the memory limit.
> >
> > Hi Zi, thanks for your feedback!
> >
> > Hmm, are you suggesting that we have a weighted charging system where
> > a gigabyte of real memory footprint usage in a lower tier is only
> > charged a fraction of the memory footprint?
> 
> Yes.

Hi Zi! Sorry for the late reply. I sat down and tried to think of a good
solution but I could not, so I will just try to address your questions
here the best I can.

I am on board with making improvements to the cross-NUMA LRU aging
pipeline. I think I would also like to hear the opinion of memcg and
reclaim maintainers on whether it makes sesne to have a weighted memory
footprint charging system. 

> > This to me seems like a pretty big change to a lot of things, most
> > importantly interpretability for users in terms of their workload's
> > total memory footprint, among other things.
> 
> I know, but with LLMs, a prototype is much easier than before. Based on
> your patch, it is obvious that current memcg infrastructure can no
> longer accommodate the memory tiering needs. Instead of adding a proper
> support, it just tries to fix an incapable system.
> 
> >
> >> Otherwise, someone in the future will come up with a patch trying to
> >> work around this tradeoff and the code is going to be a mess.
> >
> > Obviously I am biased ; -) but I think the tradeoff here is bounded,
> > since cold pages that are already in CXL get the same reclaim pressure
> > as before (see my reply to Ying [2]) and what this patch does instead is
> > just stops adding to them.
> 
> Like you said above, pages in a lower tier can be colder than the
> swapped out pages. Are you sure you will not come back in several months
> and present another patch that tries to squeeze more performance due to
> this suboptimal choice? Why is WMARK_PROMO plus a step a good threshold?
> Do you have before and after performance numbers to back it up?

The real threshold is WMARK_PROMO and I used it because this is where
kswapd stops reclaiming in tiering mode, so it is already where the
kernel would consider the node as not being under pressure. I think we
can make the "step" a bit more interpretable, it's to prevent hysteresis
so that a node that kswapd just balanced doesn't count as having room
right away.

> Why not take a step back and think about a proper solution? The partial
> charging idea might be a big change, how about adding a mechanism to
> trigger swapping out pages from a lower tier when the memory limit is
> reached?

I have done several iterations of this (reclaiming from lower tiers
before moving to higher tiers) and it has always led to performance
regressions :/ I think there should be a better way to do this, though.
I think I'll have to think about this a bit more before I can have a
good answer on what the right thing to do is.

> I am not trying to block this, but since we have too many "I am special"
> code in the kernel and that makes the code not maintainable, I just want
> to reduce some of the new ones.

That's fair. I think though, that in this case this was something that
was explicitly called out in the patch that enabled demotions in limit
reclaim ( see 3f1509c57b1b ("Revert "mm/vmscan: never demote for memcg
reclaim"") ) where there may need to be a way for the kernel to bypass
this aging when it hurts the system instead.

I'll stew on this some more. 

Thanks for your time, Zi! Have a great day : -)
Joshua
