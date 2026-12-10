Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908634;
	b=j0Pa14IbpEyAoIqjZ22UNemnjfaRL9GaCWbfNUh+ElXornFnXa7HLELPOsOsOuyvaIS4
	 ZmVxY6oraaDE/FdZG42fFDOqPMrjaPWmsa1wxFjAT3rM5yhWamd9F/UlCMjP5nvu+OIV9
	 QrvHS5gKlC2VTogUp14GufvLPbsRG/h5XBQv8YbrNq8FsgzAykazzD1LlQwL1Z3aqLtUr
	 Y6ybR5umAQ4sw4ToFatLdsQsstZ+om8/dVqRHSN+tyvXTU3CVhAIqYDS/IyAciAL9QGsu
	 PU/hAnVJxBR7SHHWPzGjkZj8WNPtR2g6Iev43dvQ9d7gu+iIt9J9+7USEMFNryL47Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908634;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tM/WSQ6wXK6lW1yt5pqtUOMBgxmrMUMSeijDB0WA/dA=;
	b=yUPSCOBpjK47Y4JWhJhZSe0aDHssBhjiiPDUyJWAbC4wkFaF/6EvfRYSB26Lxa6WKWBt
	 oN0k5XgDgOC3OzkNYNRgRoUA0qCKyKCFn9AsAWTy54UtufypOmc0nViLPkYStH4xX7S0r
	 d0z0qhxUVuwbCHTNKcnq/DXiY2yXzx894fTghYTOhJSt+oR13ohzvB29X1AI0PAqFlAHL
	 5z2x2y+M0tb5DylW/cLjUGL5ou2gEVo+bSDhjgk7uczmg2grkwvHRkASeQ9NMrlk05YUc
	 Rte+HKrxgm/sR6Q9nKlGy78gI4XCY3+htHZaBixHHaXjJ/aOf8LXAe0qz7aBS0Nuumg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PhVwe/2c";
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D07606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47D07606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhVwe/2c
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-862a5b64755so332507a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 05:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908633; x=1797513433; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tM/WSQ6wXK6lW1yt5pqtUOMBgxmrMUMSeijDB0WA/dA=;
        b=PhVwe/2czT2fpm0VaUN/1JydjZw5jRF4jP7HfQQDSfUDJY1zUY2CAhL3MqSsIaZgG/
         tfu8ayEV2dqwo3xcXE1B0BOMyeyoRxzonulNh/AzO8/SKyb9ysB3m7ea4dXOzI4Coiop
         89YGmIT2x5+kOv2UchWnJf84Skb6V/hLFChAU5ija+4sMN9pmC6j/SzoKTWaiqjUNSAa
         2ECXAywCpGVPbOxhWi8yAgOh6gobNGCMm/yzQbNG7kZ6Dh2cb35dpscNnhH+igYE729o
         fuO1++yEFz+V3Hn2XeCNhmcNGot3kLn39x8cEJ0NFF9637w/euwyLv5/LK4x6KZHaFkw
         JgNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908633; x=1797513433;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tM/WSQ6wXK6lW1yt5pqtUOMBgxmrMUMSeijDB0WA/dA=;
        b=eWIrRrhZ0fsJrvIsr7CLf+ftvGrjUuEgpINg46xRRCEXXj1frc4m75nnNZ0O5lRi6w
         xYdK7e18rn0EJaMz3YahWKHMrwRX71MpRPbEQY0QXDkLImTuWiIdMV4axiVZS+ir9PZQ
         uKleBhHPjenIiXPzUsKJslWAomupXGl4Kx2xN+PX5W4mIRrhR+BYYJrtz4EkX6E9Khtv
         /Qc9jUidjbVCsDZQ/AXe7whfnO9DL9gHOv6awb8hp1fQlkopc/cm3HmYm4ZTDa041f/O
         vxGA3rrJ54kGrL7hW3b4LwZrpnD2UIY9V3Wmj/tW2YMMOStrG68VNoeV9sKWLP/oLho8
         I6Dg==
X-Forwarded-Encrypted: i=1; AL+hErF7mJV09g/Gjp2j0UIBW0bTnncQuWONx8NLLYbt9ZimtgUaUtCnp1ELn5MYT62AART21uhJRamFLbQ4jWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ZwBgLsIjFW4QzME8Ycis1RFZJz1LOlvZuyL5ZDKzNR88mjWJY
	WnEWKyjjJkSURwClRQVmpOKypPvqzDWkwLWXCJN4diMI+q5kR5DemhMV
X-Gm-Gg: AZFdTZdJtEa/q+h2H/oFcnnvXWMjkxZXV/wNQoagSw6WMHG/hPXjgFutt0ROThzgEbv
	JFeAMGN1u7dDdFKl7qa1cbiTDOyFdYn6paC1eGPbcLeJ4Vvk4yD4HCHeuOIMNelOpw1X0SdrGIM
	E25VnvaekWd/JYyBHfyoQc196FeYqaq+rzxLGA5LgzNeDWACd5SNMq238Ia6Q/jJZbwBUV+ffCQ
	fGS8QF2vkBZQm3LxgNMS/s6du6DZhtICMcuufUqrkWNDLfSdB6lgbBlQJsGI7T1AZcJ7v7gSJr0
	vQWpmMuevsyrXDFzuBMVUT1vdOHcQLwz2BntmI9vzxDSwAhvVHDw1ANyCw6j0w2boSID91T/Y+d
	L196k601fxJgCxsbT+5gb9XK6VFXdlPWCF2nZkkT6fQaAvdGPTRvr3i8cn2NbkNQWlqYqkzIf0V
	YeIkTuvmxQ4fb2oezOUZKxi57DuoTWHN6f3KWMHDd1XF1KVlnJVy+E/m+zPz3fdyak4T+b/Zl/b
	6NavefMYwt9BNq91LrQizwqqQGgrw+GiG54Z1G8xZoJ65ukNu5hWVIl64sjewHEP6uNenZQ2iYI
	MC5IVJKxcJTIYcUeHKSKoGjwv3GcAJD96Rw4FDE47WZo/qzREND32DgcaadXqQ==
X-Received: by 2002:a05:6830:438b:b0:826:b77:adef with SMTP id 46e09a7af769-8643c3b1ab5mr5763186a34.14.1796908633011;
        Thu, 10 Dec 2026 05:17:13 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98032fsm5247149a34.19.2026.12.10.05.17.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:17:12 -0800 (PST)
Date: Thu, 10 Dec 2026 05:17:11 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Huang, Ying" <ying.huang@linux.alibaba.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
	Johannes Weiner <hannes@cmpxchg.org>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Qi Zheng <qi.zheng@linux.dev>, 
	David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, Rakie Kim <rakie.kim@sk.com>, 
	Kairui Song <kasong@tencent.com>, Barry Song <baohua@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [RFC PATCH 1/2] mm/memory-tiers: move pgdat_free_space_enough()
 out of the scheduler
Message-ID: <20261210131124.3155944-12-joshua.hahnjy@gmail.com>
References: <20261130215258.2202513-1-joshua.hahnjy@gmail.com>
 <20261130215258.2202513-2-joshua.hahnjy@gmail.com>
 <179685702971.3270528.10469465011601788209.b4-reply@b4>
 <87o6at7rli.fsf@DESKTOP-5N7EMDA>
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
In-Reply-To: <87o6at7rli.fsf@DESKTOP-5N7EMDA>

On Thu, Dec 10, 2026 at 11:16:25AM +0800, Huang, Ying wrote:
> "Gregory Price (Meta)" <gourry@gourry.net> writes:
> 
> > On 2026-11-30 13:52 -0800, Joshua Hahn wrote:
> >> pgdat_free_space_enough() decides when a top tier node has enough free
> >> memory that NUMA balancing promotes slow memory pages without applying
> >> the hot threshold. It is a memory tiering policy, but it lives in
> >> kernel/sched/fair.c as a static helper, so mm cannot use it.
> >> 
> >> Move it to mm/memory-tiers.c and declare it in <linux/memory-tiers.h>,
> >> next to node_is_toptier(), with a stub that returns false when
> >> !CONFIG_NUMA_MIGRATION. NUMA balancing depends on CONFIG_NUMA_MIGRATION,
> >> so its caller always gets the real function.
> >> 
> >> The next patch uses it in reclaim, so that memcg limit reclaim and
> >> promotion share one definition of a top tier node with room.
> >> 
> >> No functional changes intended.
> >> 
> >> Signed-off-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> >
> >
> > Debating whether we should just rename this to something like
> >
> >   node_above_promo_wmark()
> >
> > or something.  "free space enough" is not very descriptive
> 
> Or something like should_skip_rate_limit()?

Yeah, I do think the name is not really descriptive :p

I think node_above_promo_wmark() is a bit underspecific, since we do add
the "enough" magic number to the promo watermark. And maybe
should_skip_rate_limit() is good, but I think it would be nice to add
that we are making this decision based on free memory.

How about pgdat_has_promo_headroom()?
I also like should_promote_unthrottled() : -)

FWIW, this patch got dropped in the new versions [1] but I'd be happy to
just send a standalone patch to change the name.

Thanks both, have a great day!
Joshua

[1] https://lore.kernel.org/all/20261208121446.2571154-1-joshua.hahnjy@gmail.com/
