Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039726;
	b=aL2nFIWLmS8x4X0aTKT5lsyukP6FjVrTOGimSANaO0LSUuODXExWxOqpRFOd+3zKTmpr
	 ryHBlmx65kQXbiidi9pX2KN+QqBMvVeoJXqBo+t68N7e3zSIGhAQ7MGd6jYL+saPJcY8U
	 M4IxS83wZ5iPB4Y63fx6YfmH4RksjUXhv6bckGSKbQJPA4VMfGBxmOXMzykBtiymMFbF3
	 rezZKdGphQvjY9ORFxiRJUlrGAbDDisMdlycPw3ZMVVphmLqpOIa1bP17COA4kn3k7mxR
	 kDLTnsDINyQhyanv4C6EpBIzraDMo+8acLsRD6uXX6291tTEvULJiHQeDqPdjZw6XsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039726;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=MWODydPtZYEPBCvBCOh0A0RLUaqo/wDu1v/e7u0rhbo=;
	b=OX7ImdZjyNTPobe0Xqu+WjlU0mhs38w5rGJxVbH7XEY02hUVHs8S6wCsGTFT3NurBw7e
	 bPVe7z0EB6yU6XSoNYD3lwKcqt8/fbiqdLb/6erH4Dk19wKFYsLK6vmB9j3MaVl24IsWp
	 q8XN29O3d/KxeZGLg8tiS6Q7M7pXyXmdBgksqhwGVN0Wmcy5VCZOmXKzz3c48ObIE00l3
	 WpPgjfYaV9pfS8JYIzhhBd2xpMFfPXr72DKArmf1H6ojL9R/2JcMsCORcbxzT9U+ULURx
	 EfxibPWVVNKWgPewt9P/jhWIq9yWiUPOLKku+8zQQ4uNWSGtsC6zfjJRupUijclsubg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKYl5oB+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C87B5606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PKYl5oB+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E93941F000D9;
	Wed, 23 Dec 2026 15:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039726;
	bh=MWODydPtZYEPBCvBCOh0A0RLUaqo/wDu1v/e7u0rhbo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PKYl5oB+h7BfEndDOOeBZGdVWLf3wJBzA/oFCk9W09dRTRiiIME8efdGCXXIcClaH
	 d5rO/XizT7OiLZ0eUuACdoW+kbb/srY28RQhpk6Sq0oEqXRdm118ewlzH8oAvroyGw
	 rhIOjILZvJE/Va1v5eP8/t07iIuB8Jp+SbZ+KAlrvb9JKrOm8yRs6D5DBBeZ6rFO6O
	 uP9U4wbxOcQNVOYoV2t5A9NQlqImw2kPOLghaKFmf0RyRgJDQ+BzjyhsIiHNpCkqA1
	 0SFQVRm3aTyHPYmRosvGwnXo7ZUd4JEqkKHSUh7bFy8TymoBlqm1+hydt+GnmzQX4K
	 oz26L77emtEsA==
Date: Wed, 23 Dec 2026 16:28:43 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	David Hildenbrand <david@kernel.org>,
	Rik van Riel <riel@redhat.com>, Thomas Gleixner <tglx@kernel.org>,
	Frederic Weisbecker <fweisbec@gmail.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Ingo Molnar <mingo@kernel.org>,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [PATCH v2 2/4] sched/cputime: Flush pending vtime when TASK_DEAD
Message-ID: <ayvoq9jpN6suYTTG@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-2-keisuke.nishimura@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261223131830.478701-2-keisuke.nishimura@inria.fr>

Le Wed, Dec 23, 2026 at 02:18:30PM +0100, Keisuke Nishimura a écrit :
> With generic vtime, CPU time below TICK_NSEC stays pending in
> task_struct->vtime when a task is switched out. If the task exits, the
> time is lost.
> 
> Flush pending user, system, and guest vtime when the task is dead.
> 
> This bug was found with the help of verification and testing. I used
> coding agents to help write this patch.
> 
> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
> Suggested-by: Frederic Weisbecker <frederic@kernel.org>
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>

Reviewed-by: Frederic Weisbecker <frederic@kernel.org>

-- 
Frederic Weisbecker
SUSE Labs
