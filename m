Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916549;
	b=s7pDYoMSsHjBgPaZkRU+EurF8LqFFLdN7kHeFHIkWZlANIjgQKsD05QskaS+xFpmqefy
	 Vhxa5Aha2QhWIMO7VrYFc2V7k7NOTiKs/LbApK8hySVtMlsH6PrLvB93k+U1scjCQGADc
	 RGWUa2kkyP1pRqMi2Bm+7K+SsMc1C2eTp/2tdIKMCwBwKzY5hZUX3/tkiuF6Qta8/af8D
	 MwT6XsQMISUMh0UT+wBPykSB31DEk85/onBfgdQ5acR4q/qCWdPCjBJ+JOuAUfOkuOGW+
	 bcD2psOSQdvdf233rDawpL5nISpwxsalVAJer/IobFQm9ocdnTaYClachF/d3yAS1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RZymmoCUyjvr6uccVnsGcZrwrORHat4egUOIHuUgNbk=;
	b=wPFHYOw12AmDeY4F2Gcm1GipWEjlyj6X2FDwcGQS36vYTDHty+HrBsweA4G8UoeuoNHG
	 E0mfHMtHqD7jMkeAn0oPKZ1KgeHid1lkOnW4mzyrGqus4zCT5/w5KXnApROQ3cym4UW7C
	 ExkdHXudpfd4ZtEKPTA+fD62YgAH2qZ5ofeycQlwi70gaOVoi30TkluQ1VbKV5tdhQowq
	 JCgZC4ubsvRBuT4Ert48mnYMlwEq7Sj2cW8uYNlzDu/nnRtnLmwJ8btto9pV286tZ8rJs
	 tgWkqkGtQJU6OBsPYwxXXjVNu61ubRvZswMVOqx1ga1umIoBu+t3nsAwSfVVihFXO2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYZWhGrb;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DBB7606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DBB7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XYZWhGrb
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4877837890fso1199938fac.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916548; x=1797521348; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RZymmoCUyjvr6uccVnsGcZrwrORHat4egUOIHuUgNbk=;
        b=XYZWhGrbYkfEck7asb9QCtSWxa8MFlhh5yb4rX8ngk1iKgbNdwXvbQXtte8M/8Bd9X
         limuLIMuV4S6MbXIIsZ/34Es7SCQ9WoejroqKS60VNBn0yfWxbbnstxM3Fac1g+rI3d5
         0U496tOVueq+gRdylpCftNNsYwUjPQeSRkmpdJGMbGQbN/sQm8dJhZbHklsu7DjVlb+8
         RmSDPuKNyrjO/OfL45mRDt31Puzvf9b8LgngeKSK73wh3L82m1f0sHqKeOatqvqL/Ycw
         CrFbX5On3KVopGORpfZCjUg3l3bKgtwQ3R2Iocdx2/7B8i9P6fWJrMiJngKmMQ9Uwkyx
         /lHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916548; x=1797521348;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RZymmoCUyjvr6uccVnsGcZrwrORHat4egUOIHuUgNbk=;
        b=ChKHTdJ6oR2l3TncJoZgq+MwzG5WA56KLAf6eZFbdYvUa1dlNl81VvuDPd1oSq+gHb
         TSf1+duK53ZvL3xZix5PA9WllcgyhkFsMgUbXqngdtpXrj4y3uz6Ah7AhVSZ6NB4Db0/
         YU6phfccII0DxD4VFEbZ9910jfKhZ0luAwBH6+r0q3KcihXw2o61qCLcfJLbz1MZcZvn
         XjP3iYXz8PZn+Y5l0EYw/jcuYkw+FU7kTzPJKKFYEW5+9zqupuDBYpeOrV1frUkaMA7s
         P79KM+9MdIZUSttgTJVb0NvaxQSNBEw7jvvrg2GQnvUUgxSkZjiUdOZDi9czjNWSkTCz
         A82A==
X-Forwarded-Encrypted: i=1; AL+hErHBMRYV+1Zu7PR5/J0dC6luxmMLRqMvJC/oJr0QSbx2zDMvmNwFWGcIXth4Urw1v5vNfSlM/dihnLRBKLs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O6i2j6md3IN0I1o4i1A74JyjEvi5Nsq1Rz+Em8tvDWNaRw0JU
	vQHAe1MYCG5u10/OznfvapYHDT+a3Qe7ykdCk56Wi+JhbkPjKI+S5lc7
X-Gm-Gg: AZFdTZd2L76m4YYNoxUd1bF7D51eEH+Zl14VLPk9S8zU0vdhYiRvQoIFWo6ViT84Zvj
	j1fKN4vb6We8/lMLv2eKuOCGnNSSkRBdPHuCYhOJXJCuZxMoRVhESEeJZRUrVcxmcvwMZKwuzMT
	s1Et5UcZASTBnOak6z3sCjo9mz0eauqneOQC7+cIidr/KcUXNpsU3TE/tjif1SvtqKm+2dWhEP6
	uSB2qNMXwWj5chn8u3+PklEg4k/kR/IHQYoxJ7KJ6IkCPFWf7KCGyQ4UQucXrEo6eJ6vjdpZGp6
	aN1Za4kzGdDuLF4D517AvpqdurEQGeIy5Z6SU1iN8wk1fyEyf6hgKXik5B1/NouF5Y0U1Z522nX
	/LfzUFP6lxvS+3KnWVEsFAWUqmfSaaYcBh5qIc09d8eeQdq5ssCHxsUk+rlzVz/IjU+eBvhYgvn
	CWEh0CGfBRZOV4S+GL9zaP1PNP6O+hNiqMVhpraBTJnkV6bqTTnUhI+QqpA+Tny4HoT7qnWKJGH
	1YpbOH9rweVR7wePCfHs6lZlghQ5KoE52pD0tqCkwM34PeB5Ipz3pnaQf1/4jasBIC5iueB81PJ
	2/IzCGshUfB8zR78Vbu0aOwTmhd8Vk5dVANAgjTCPlaDDz5ANIDNY5TREn0t
X-Received: by 2002:a05:6870:c48:b0:49e:5d89:be9a with SMTP id 586e51a60fabf-4f5139c3720mr5069105fac.58.1796916548236;
        Thu, 10 Dec 2026 07:29:08 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:4e::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c0f3398fsm4530714fac.10.2026.12.10.07.29.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:29:07 -0800 (PST)
Date: Thu, 10 Dec 2026 07:29:06 -0800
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
Subject: Re: [PATCH v3] mm/vmscan: don't demote in memcg limit reclaim while
 the node has room
Message-ID: <20261210152650.3155944-16-joshua.hahnjy@gmail.com>
References: <20261208121446.2571154-1-joshua.hahnjy@gmail.com>
 <874icl97nf.fsf@DESKTOP-5N7EMDA>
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
In-Reply-To: <874icl97nf.fsf@DESKTOP-5N7EMDA>

On Thu, Dec 10, 2026 at 10:44:20AM +0800, Huang, Ying wrote:
> Joshua Hahn <joshua.hahnjy@gmail.com> writes:
> 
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
> > ---
> > v2 --> v3:
> > ==========
> > - Made sure not to let the watermark underflow. I opted to leave a
> >   comment there since it wasn't really obvious to me that this could
> >   happen.
> > - Wordsmithing
> >
> >  mm/vmscan.c | 34 ++++++++++++++++++++++++++++++++++
> >  1 file changed, 34 insertions(+)
> >
> > diff --git a/mm/vmscan.c b/mm/vmscan.c
> > index 3db55735b8628..ddaca0d4806f0 100644
> > --- a/mm/vmscan.c
> > +++ b/mm/vmscan.c
> > @@ -235,6 +235,37 @@ static void flush_reclaim_state(struct scan_control *sc)
> >  	}
> >  }
> >  
> > +/*
> > + * Demoted folios stay charged, so demotion for a memcg at its memory limit does
> > + * not reduce the memcg's usage. Prefer swap over demotions when the node has
> > + * more free pages than the promotion watermark, plus one extra step. The extra
> > + * step keeps a node that kswapd just balanced from counting as having room.
> > + * Proactive reclaim and memcgs that cannot swap still demote.
> > + */
> > +static bool prefer_swap_to_demotion(pg_data_t *pgdat, struct scan_control *sc,
> > +				    struct mem_cgroup *memcg)
> 
> The function name feels a little too general to me.  Could we make it
> more specific -- for example, demote_for_cgroup() or something similar?

Sounds good to me! How does limit_reclaim_skip_demotion()?
I'll send out a new version, I also need to address the other Sashiko
comment anyways.

Thanks Ying!
Joshua
