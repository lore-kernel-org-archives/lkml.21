Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314617;
	b=Ahf1NspiNdQZ3wgwdTQuQ7H4fc4bd1BMaMGhwJ6bogRVfzMFq76CtRYlF+m5IRVd0dBn
	 cMAB+S5KPWxBvPRPH7WeGnkVYYLGw7i4s5FVqrUdY7ArZJNN7DfoMzAzxYHupYNczjRTw
	 WMmeivBx862h4C4C+z7jRBSMcORa6Q8buw6LOofZLtm7OG8o2j+k7DfNFpDWLvYJcw7Iv
	 kFQ/RP8q3waY+YOdLGr4LJyHcL483PKoMIclzCt5d6Suz0aQ23P0snqzjWL3dAQo8K+M8
	 mDxTVnmZF1GzlRCfVNn5QWK/sBCBW4zcWDh/PTFaU3tLx0hPKrGE08hffwzUxy0HYZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314617;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=8kRs3vOBww7LlV+r4DMamu/hsAohFm/EAmEgWaQSQkM=;
	b=rWo+ZobMtnxDaiShHLkkoqpfNZeC4m+0TEz0kEOt0S9+TDuaQfFhdB+Cg2kswMte+ZPo
	 BohC+/o3+qwV4l36zU3aEXtrneXbkUet5gLKFxkidPRUGru7Rb4N/O2x6TpMXRUqLyJYx
	 DE/LpB79Q//PWCKkwG5ph+srfkC5kSyXobbkugYq4JLvIOYw3tukdCGU+NAFNwFsz3DG0
	 sn6lQUpJ5LDHdbWO4laxntQ1pbqDqgFuEbgs+yZo2LIAcEaSe6tGBjPRYCkoUQ1THD9dU
	 Aq13ulzcxIECvtVybpd20DIjBAHvYJPW6pZSSflhrvyU+13bdzWEtwb9D3eO8xbpsow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nN3Kd2ma;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C46606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nN3Kd2ma
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52AF61F00930
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 16:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314617;
	bh=8kRs3vOBww7LlV+r4DMamu/hsAohFm/EAmEgWaQSQkM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nN3Kd2maxVBRqAhEcik1IvFmmkRbYVPyMojg7XA0wBCBycaxwFmiflKmZvD7GMKnD
	 E+tlPLgkUARbU72yNuIZNfvUmwWxaCIKVXbw6qSiyeW/tLk9KoURR4pkgWLDe8puBK
	 OgpYs9hJSOAB19NUzjCqftPIc6MSzA7tz43JFn+6zrKZXafP9PTqYdx/6/EipZVSkj
	 UChXNKLD+rGRMhjt978XnxIgBIIBNwBT/4VhIjCoxj8kJrQ62eut3X01fn9gK4lIQZ
	 aB3UL62aLLDMZt4x1UJISVCHHobAkb9wK2MrF2tHg0T+vyTFieeLvXTnTz0aoblHVG
	 HEI8NujYctVJA==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c521de65d01so5554266b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 08:16:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE/7+WsjfdVqdvFgdgskYi3FJBmr9cqGLxAZy4QDOx1V9FFRBFwvNUT8rgFLtg8MMyrysq50H0dk1T9KMg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Wde4y40xO0iyfopNedgaKVaZnFdLWIuH8pbzSYxV5qsE+fX03
	PpF+xiwms9ITb/YqEnp+7Ud2ww+a/KQq1StyUzxL4pJQnWdk0waNJcGjuuADkDhgOuXEO2KTUy5
	uOy9OmA+gScjes1AtnvgwIV1s5Y8Nr8w=
X-Received: by 2002:a17:907:2d13:b0:c50:ca93:19a0 with SMTP id
 a640c23a62f3a-c513aab9bcemr3720607766b.40.1796314616097; Thu, 03 Dec 2026
 08:16:56 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
 <CAGsJ_4x9SGBQCy=kghFJRJ+06__kDcFvJedKLJ22tUYiNJOg6A@mail.gmail.com>
 <aw_SotsMY3wHiNcQ@google.com> <CAGsJ_4yuP2KhSnPzn00h9qDSjqTcs=QXmQvCbNWUPvSF9ezaVw@mail.gmail.com>
 <axDcRh5HUDWJQXfe@google.com> <CAGsJ_4yoogQHpxGigawTfMPEKL_A6OkfEfsmJHzDHLPS3FCUQg@mail.gmail.com>
 <axDhwDyXvP7jRmoP@google.com> <axDknU_Jp0asc1nS@google.com>
 <18eda4bfd6c242a5.3137322e32332e3235332e313736.202733.0000sendgmr@google.com> <axD1mD2liCtT5rfN@google.com>
In-Reply-To: <axD1mD2liCtT5rfN@google.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Thu, 3 Dec 2026 08:16:44 -0800
X-Gmail-Original-Message-ID: <CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com>
X-Gm-Features: Aa3M54rZ3RYyPDguKZjyoziKykOXOSuZ5P5yoAySiSvTDNCWWQ4J5X44cp5KzXs
Message-ID: <CAO9r8zMnR=RYVFPgkjN26rd0=EmkrXPZr4WMNueCOBBaK4UUVg@mail.gmail.com>
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
To: Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Chris Wiseman <chriswiseman@google.com>, Barry Song <baohua@kernel.org>, 
	Nanzhe Zhao <nzzhao@126.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Minchan Kim <minchan@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > 3. The 10-second timer doesn't know about memory pressure, whereas the
> > shrinker ran when reclaim wanted pages.  Not a blocker, just the first
> > thing I'd watch if the Pixel numbers don't come back down.
>
> So that 10 seconds cooldown is there because those slot-free calls don't
> come alone, usually.  It's more likely to be a burst of slot-free's and
> 10 seconds wait kind of tries to space them (burst and compaction) out.

10 seconds could be too long or too short, and it can hit another
slot-free burst. What if we kick the deferred work by a smaller amount
every time instead of a fixed "10 seconds after first slot-free"?
Basically, if (let's say) 1 second passes with no slot freeing, then
the async compaction runs and checks the threshold?

Also, does compact_threshold belong in zsmalloc not zram, so that it
can also be used for zswap? I also wonder if the proactive compaction
zram interface should be deprecated in favor of just tuning the
threshold to have a single mechanism for zsmalloc compaction.

> > Andrew, please drop mm-zsmalloc-remove-shrinker.patch from mm-new for
> > now.  Once we have the Pixel 6 numbers, we can send a 2-patch series
> > with Sergey's patch first and the shrinker removal second so git bisect
> > doesn't hit a regressing commit.  Sergey, happy to carry your patch or
> > rebase mine on top of yours, whichever you prefer.
>
> I think your patch will go in as is, no need to rebase, the remaining
> work will stack on top of it.  I guess we want shrinker replacement,
> just need to figure out what do we replace it with.

Might be better to put it at the end so that there's no intermittent
regressions. Not a big deal tho.
