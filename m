Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328121;
	b=wkK1K6XxEWZfiXSQklEMeomt8nyQ4+66taQDBwhDsMup0QwSEq7Pptn3jx/vdJcfeW7Q
	 BwlSpArNVKzb4kieVZNfQ6Mrbtc0D+vQCeBTNtXRhXSBN374Rw/ZrlahWe02WwnLTvTko
	 ex9BUss+lD39hqLxYTpUy+0hUrGIPGGaaDpnYWyVFXs/mN1PzSSPDJrsTyhXAN07lfmpX
	 BP2wt/YEOvXmsygugi8ZPjKt75x/9M/0theuIC5jsamPvtjqf+feB/5rgxJn1j/eLOG2S
	 vt/TbjarqAHMjGSfTLfeOxYuzSpTkpGa88HjVKfbCBKXdhbaoEhxuVjSDHwkOz0+fyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328121;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2ccKFdmnYL99nRh8etqSmqB96cXxPTKHJcnK1NW8V60=;
	b=dZlJ8QFyGyVoImMDkcNkcvwM/r0Zq/0iqHax9DeQo/rP5VtM31A/jwsFFBaOrgeCh3Ls
	 SAOF0oJba8tk1VrsDO3Nz8j2U/vq6QQ9yVlLFBCArL7awFezh3cFUN1nkyI3eFS2wm/pw
	 wgzbOH6tNrwCAERKLQfmgBK3I32A7D8hWYInpgcrfWYkNsf0/J691GVOuafKuR1R73Wck
	 kXQ3D0vkCaDZKz6i2u4R+TrecsAM690ZhRpe3ISKheKFPOzgCpepvG57vo2y75uh1tK8w
	 MQfD0NLV83HnqNARUVuDoRB8JeA2ZDszVsPY5B/twD7Er3TzN1dFijj/FPyocJLcxEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3gvu4DT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32800606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 20:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d3gvu4DT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C1E1F000C2;
	Thu,  3 Dec 2026 20:02:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796328120;
	bh=2ccKFdmnYL99nRh8etqSmqB96cXxPTKHJcnK1NW8V60=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=d3gvu4DTAURXM29EF5vTOi7b0Yxt22UdT7V9Atu1QuRWirHlquCOWHxpUAE6scndG
	 FxXBtyzwhVpCTKQMgGkwLQVLLrhubsCWZ8dGOSEShb/JbyEHCMs3KR6NWlJvUkUo7F
	 +Y8SpfIcW7GzkapAwjp0ugbsZrmxLxMwXlzhcQKIW7r2fMcSskDSJ5hp43kQTNSEIr
	 +CvOUnnopmmW7Bd/+V8jDBMac690QVsecxVmesHIQDYuk7y6Aja0D5ymsFDtbP1OlK
	 RBstXINCi+IE0gXDkcR4p/4wS/1KM+uUUGT599keC+uTcgrmFY9nWT/x61Vf3tzZ+N
	 bGPHmc96S65aw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 79387CE06FB; Thu,  3 Dec 2026 12:02:00 -0800 (PST)
Date: Thu, 3 Dec 2026 12:02:00 -0800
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
Message-ID: <71c575f6-60e6-48cf-9673-2727458733f4@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261202095450.296675-10-mhocko@kernel.org>
 <20261202212147.379270-1-mhocko@kernel.org>
 <axE2JCDKYtHkXh0r@gremlin>
 <d67a9553-e1db-47db-b6d2-203617c988cb@paulmck-laptop>
 <axGw2wieU-VXyFdF@tiehlicka>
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
In-Reply-To: <axGw2wieU-VXyFdF@tiehlicka>

On Thu, Dec 03, 2026 at 07:11:39PM +0100, Michal Hocko wrote:
> On Thu 03-12-26 09:39:53, Paul E. McKenney wrote:
> [...]
> > > And this is a super sensitive point - will this always result in forward
> > > progress? Could it be significantly delayed?
> > 
> > Normal grace period latencies tend to be in the tens or hundreds of
> > milliseconds.  And RCU CPU stall warnings happen when a given grace period
> > extends for more than 21 *seconds*, so long RCU grace periods can happen.
> > On the other hand, grace periods this long are (and should be) treated
> > as bugs.
> 
> Yes, I guess it is expected that this can take a long time. And this
> particular patch adds it to two places: 
> 	- exit_mmap for an oom_victim
> 	- oom_reaper
> 
> The former is dying and if that takes longer while it is guaranteed to
> release its own memory from page tables which are freed through RCU then
> this is good. We do not even need a guarantee of a fwd progress here.
> 
> The latter is more sensitive as it needs the guarantee of fwd progress. 
> Although it doesn't hold any locks explicitly it ensures that the
> currently selected oom victims will be torn down - either through them
> exiting or remotely through the reaper. In either case they are declared
> MMF_OOM_SKIP in the end.
> If that takes longer then still not anything really earth shattering as
> long as this cannot block for unbound amount of time.

OK, good to know!

> > > Are there any lock dependencies that could be problematic?
> > 
> > Given that you are asking this, I am assuming that if this rcu_barrier()
> > gets stuck, reclaim also gets stuck.
> > 
> > You are not allowed to acquire sleeplocks in RCU callback functions,
> > and you are not allowed to hold spinlocks across an rcu_barrier(), so
> > at a high level, no.
> 
> Thanks for the confirmation. That was my understanding.
> 
> > One theoretical problem would be if RCU allocated
> > memory while doing a grace period, and the call to rcu_barrier() blocked
> > the grace period that its callback functions were in turn waiting on.
> > And there might be something like this that could happen when a CPU
> > was coming online for the very first time, especially if that CPU was
> > a rcu_nocbs CPU, which needs kthreads to be created.
> > 
> > No locks involved, but self-deadlock nevertheless.
> 
> Could you clarify a bit please? So this would be possible only during
> early boot while hitting OOM because RCU internals would be blocked on
> the memory allocation which cannot be resolved?

Also when bringing a CPU online during runtime, potentially.  There are
some oddball configurations that bring up only some of the CPUs initially,
and bring up the rest later.  One way to do this is to have qemu and
the kernel have different ideas about the number of CPUs that exist.

And yes, my concern is that RCU grace periods are blocked on reclaim
while reclaim blocks on an RCU grace period.  But maybe this code is
guaranteed to run in its own kthreads or similar?

Either way, I freely confess that I have not traced out an actual
failure scenario.

> > So maybe make that rcu_barrier() execute asynchronously?
> 
> Well the thing is that we need to use it to order MMF_OOM_SKIP setting
> in the oom_reaper case.

OK, that would rule out asynchrony.  ;-)

> > And/or do a
> > synchronize_rcu_expedited(), also asynchronously?
> 
> As this is mostly a best effort to ensure a lot of memory is not sitting
> to be freed in rcu callbacks then I would much rather just drop the
> rcu_barrier from oom_reap_task.

The main advantage of doing an rcu_barrier() would be in kernels built
with CONFIG_RCU_LAZY=y, in which case rcu_barrier() would "motivate"
lazy callbacks, potentially large numbers of them.

On the other hand, RCU does a shrinker_register() in that case, so
maybe those lazy callbacks are already covered.

							Thanx, Paul
