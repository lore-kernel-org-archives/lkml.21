Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039242;
	b=q6P5D66aeXtFNZrjtyyeT99XW+5pX6r4sIVYmQZHZ4A9buUAYFAM8vJRIi0gMXPIgIH8
	 1el0T0tJ8o8gFerksNCieOi9LOJ9c1c6XkquU2qafNv1b/DyUm3FXALc1Mu+BfYmJR46c
	 1jg27kW2JSTNWjzOpwFklh4EXZqR0TIPRAgHq4STXSpiR0TQg/C6C7gw8e0vasSQ4apUT
	 PHJq8vMuFAl7mp5KUvBtBZPUKd4zJK3Eq0LmtOfQI08HmZw4ZepVkGYHmPH1bGUys3Tdu
	 mB6HpSHb4jvDi9p7Qi5D7wvOSlyl2NpB0dBsJAN++a7bUQUnzxOiiTwiGNI1bjCfI3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039242;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=u/klrIQvA+n7L7Z0mtWV0iucTquW87Po3w4EHbr2/nI=;
	b=uxr9KCEGv5V2WgJ+lyhez1otIGu6deyK7wk009WIiy2syj8kpxjHn7LC+EWiqmjjsdqU
	 EMcia65kbt/aD6u33ScQZMZt621fjDm5abq6C5j8bDn2unnL4rsQ5Vjxix3AJynJfvU9z
	 LsvHGsRlX6pqLZpGh2cKwup5cphdOtHSYmCSF8R9FRIojdiRgrjWffY8RMx/sulhom3Lv
	 eIiUHhXkDweS4y7c7wtGgmRMoE8BCZu0ALL5jhVKzp/lGNAo47mOGHalzP0dThIG/ufaA
	 D8Y68nErcTdbokja/Akd4cZlQ/ZfL9L20PjgEhz3fhBUU/fLJ555q8TyNvGu6KZjWCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bm2/teEU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717F3606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 15:20:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bm2/teEU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A02EF1F000E7;
	Wed, 23 Dec 2026 15:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039242;
	bh=u/klrIQvA+n7L7Z0mtWV0iucTquW87Po3w4EHbr2/nI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bm2/teEUZGPndSJyN3H3TYuDiS9jTUi7bfOlx9BFHH8oEHwrT6Yoah7RtdQfhsIFa
	 mYkpJwKi4QBWVvOivSAZ3UsdWzZ93rfrQV8eKO33YX+JNeFObm18drf1Bgk0EmRdXv
	 ZGry2nG4P80NDtZpFm0ahHJ+BJ/gOTR2go32ty5df41ysMCCgspxiwbspu+96nUda0
	 0I0z3U9NLC6eYlN5WYr8R2mL9+9Z2QkvSXMoJ2WNMumoBxckJsb0XoSswtPhc+6JX7
	 5qQBcgKDhC563El5eroSyk5MFmiPlGB8FNCw+iPcO0fKiiNbVwfTMLsaUWZk/hWDs+
	 4P3TkjPj3XGyg==
Date: Wed, 23 Dec 2026 16:20:39 +0100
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
Subject: Re: [PATCH v2 1/4] sched/cputime: Clear pending vtime at fork
Message-ID: <ayvmx4rD0Q_FnStj@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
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
In-Reply-To: <20261223131830.478701-1-keisuke.nishimura@inria.fr>

Le Wed, Dec 23, 2026 at 02:18:28PM +0100, Keisuke Nishimura a écrit :
> With generic vtime, CPU time below TICK_NSEC stays pending in
> task_struct->vtime. A forked child inherits the parent's pending vtime,
> which can then be accounted twice.
> 
> Clear the pending vtime of the new task in copy_process().
> 
> This bug was found with the help of verification and testing. I used
> coding agents to help write this patch.
> 
> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>

Reviewed-by: Frederic Weisbecker <frederic@kernel.org>

-- 
Frederic Weisbecker
SUSE Labs
