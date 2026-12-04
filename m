Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796402238;
	b=enJOzUP04Z+2ARBVJIc8ouizm3sNn7b/IfZqbpMAJonnzHy9ZkRekVQX42EYXz/gGgAX
	 dXZJ46t5VnyljBZjdswH01wFqdnUP17Hz38Wb/AMJqSoh7WialRCls8Neh6/CBspujrE8
	 fAco/dx6hZnOX8a8tlUZHWW7/mOUUxtAfTBkuNL327XpOs+b4NR/Of68IVQoPQmhT0qoB
	 aZC5ckTMqw1RIGaBFnkaLpDb9+Yuto1NDMW2eFdvfEZtkxGWfa8VcvoGhLxFVxntHU+bt
	 +R4BZSF3L0Dnbr4Jd1CXBF8v3UX18QGzMo9q7rkJINuBmsdGPTjBttHXsBeMmOwuUqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796402238;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Myh00wQ3dJ4Dp0vz9U27xsA4rWtHHUsYX/70h55F8To=;
	b=lJjD1kzofRNoFd5f8RcqCbqOW07i5vQzEYondCmavResQcKNq+KxQSzc2XWzTFt++xpc
	 b53VHt166IjLId/lHnqLw+gb+vW1ALUf/qqxsORd9jWppdAZE/fOxTOxn4d1taNrysQQ2
	 hJIsiFvEYYAynDB6ys67I7cRGZanMlf9GfNoIE9Z4CexqQJyNh8yTOGw1iHO6z70sHdP6
	 oLTgA8XjG62zMy6R+nGOhhKZ0CIjwdJJwCKWdA5yvynQEW1sW4sKZsph2oNpj07+bCgVr
	 MV2DLRqGAzY1WOzwD261pU4CYrQWfaQgsyzqGkg790Qaw9ESijMAwVOvcBYX9Jbnlmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQQzriZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB93D606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 16:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQQzriZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6EE1F000C2;
	Fri,  4 Dec 2026 16:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796402238;
	bh=Myh00wQ3dJ4Dp0vz9U27xsA4rWtHHUsYX/70h55F8To=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=KQQzriZMAaExXivKVAilQfYPDHDoE1+IvfU/1HEvWWHhrt4nsv1jB1pBFgjEJtqHO
	 PTcdSlGDSfRgexwYoPsqAf/Tw6NU7nF+AmpZz/ZY3YXNnMMRNt/Z39S0jYr/k0i51M
	 3+yCkLNRr1PY2i83DZjuJBTiYItWLuQ+Tt9LlOcexvkB2eZu3puwVLc9Xv0KBcfZ2Y
	 7gxMO0mK/j8+2YksuGBoOveKshazeefV70iY/NUpnRKxLsRAFMSj9jt/LO57qK1EqU
	 7ZyvzKUif7YZ/ORjzxppfiON4sHa7f+sgOl/vU0usCAKt0hIRVcZPGu/2VVDL1icHe
	 rH7S7J8zxbJfA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 0C065CE0A35; Fri,  4 Dec 2026 08:37:13 -0800 (PST)
Date: Fri, 4 Dec 2026 08:37:13 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Michal Hocko <mhocko@suse.com>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Ben Gardon <bgardon@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>, linux-mm@kvack.org,
	LKML <linux-kernel@vger.kernel.org>, Chris Mason <mason@kernel.org>
Subject: Re: [PATCH v2] mm, oom: add rcu_barrier before hiding victim from
 the oom killer
Message-ID: <0f8b0f83-6b5e-443b-9246-75064f09adc9@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
 <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
 <axHUMPDrfaKgT7VR@tiehlicka>
 <ed6c5f64-7afe-45a2-8d18-e4e1c0052840@paulmck-laptop>
 <axJ4opmpMaWVsIdc@tiehlicka>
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
In-Reply-To: <axJ4opmpMaWVsIdc@tiehlicka>

On Fri, Dec 04, 2026 at 09:24:02AM +0100, Michal Hocko wrote:
> On Thu 03-12-26 13:36:50, Paul E. McKenney wrote:
> > On Thu, Dec 03, 2026 at 09:42:24PM +0100, Michal Hocko wrote:
> > > On Thu 03-12-26 12:02:00, Paul E. McKenney wrote:
> [...]
> > > > And yes, my concern is that RCU grace periods are blocked on reclaim
> > > > while reclaim blocks on an RCU grace period.  But maybe this code is
> > > > guaranteed to run in its own kthreads or similar?
> > > 
> > > Yes, oom_reaper itself is running in a dedicated kernel thread. Is that
> > > sufficient? I thought we could have an indirect dependency chain
> > > 
> > > RCU grace period			oom_reaper		oom_victim
> > > allocates memory						[blocked]
> > > 	looping in reclaim		rcu_barrier();
> > > 					[blocked]
> > > 					MMF_OOM_SKIP
> > 
> > Good point, RCU would need to do non-blocking allocations to avoid
> > that dependency chain.
> 
> Or pre-allocate so that it doesn't block from inside of the grace
> period.

I used to do just that, until we encountered systems whose firmware
claimed many more CPUs than actually existed, which caused people to
complain about the resulting useless RCU kthreads.  :-(

As a result, now many allocations happen when given CPU first comes
online.

> Anyway, thanks for the insight. I will drop the barrier from the
> oom_reaper and also the global memory reclaim 
> https://lore.kernel.org/all/20261202095450.296675-9-mhocko@kernel.org/T/#u

Would another approach be to prevent CPU hotplug during reclaim?
Or at least across the rcu_barrier() call?  No, that just gets us more
opportunities for deadlock between reclaim and CPU hotplug.  :-(

							Thanx, Paul
