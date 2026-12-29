Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557469;
	b=HSzfSBTc5jmabcT6utfUDRFNBnZfvGdKOkazNGh2e/AXc7VGjCICid9XYm4LlDiuOJgp
	 EI6UX5S1eZc7q8bjtp7pXrZuTMRUB6tchkXAHXDlI33dx3Nlky6WxAvl0FqVIurZYvowW
	 Haa5rjURpPV+MsXT755NBkO7TqvlL8gDSPGGj2V6OwdQZQLQz94a9O50eMoBeQPfK78me
	 RYR6s7MhkaLX61QGUSVX+iN9uFYsg80vcYcBOqy3HRdIHOhI0Q5pJKJ62YWF5wo7qXuHY
	 PZHKKJTWHXtrNpaLfwUbuiYPRViQlHsKPMmlOjQv0Srq/eZ7T6daN6m5KFAxe2nIxig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557469;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cAiBr4W8t8OWDgAEErLh/QW1Z7wqrho9Xvunb15ktwo=;
	b=f857KyXdJJj+RJoI4+1ZKiFB5chMc9sWtpf31FZJxA2B/zfyzxbg5ZS9S+TvajONMO7i
	 XxmHF2q+N4g05QJpRgthWD6dtwfZlXQOn+pW3n2URO1m8nXmAX1pb2WDF4Rd5nslCApK3
	 aozDq+qIwPTd+7TVv9IZsSxs4P4gYsSnsO3BiiOkec+sMMW/ZssS6IfLkMGuZpgqrBYK6
	 Ile2yB4/SK1ltOYkYuFAlj4BQPSFiZCjOQePft2hKjyfD12m5vV+fXy2W3d5a31vANo/3
	 hRMCm7563GQ/yOxDtNMX0qU9Icn2c3nlXwTrWYbJJMppOSNhrLDw03uPIhulbf+vq1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K475QzKM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59486606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K475QzKM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C4931F000DA;
	Tue, 29 Dec 2026 15:17:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798557468;
	bh=cAiBr4W8t8OWDgAEErLh/QW1Z7wqrho9Xvunb15ktwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K475QzKMM5ryvYZwyBG9w1GbL3RnYHx7wOf5WGvYylUCw3Vj1YwZ5npb66yuiy8oN
	 G5wXExPAHoKHC9NPWfDxVHJsUxzKleJvB0cgHv+EJfdzJ6lu5Acpm3Ile14slWszli
	 7OHqh+5vy5e5/MbRMtNEbuvzNhzmL8KoiZgiWzCej3MXnIug4qg5SVIilHHTjNY6bv
	 0kFuZfyfFTrUcDIaV6Cstoab29Cva6dwnMkpuGZSB00DPC4fT4t+HMuo89fK4UOcvu
	 3aWtunGoFnN6Xxb93xN0eZblc/50RvR+iaw4sbrJkFpATVN/8p7gcJI/dB7YcVRxsN
	 jDpOc7kHKhIgg==
Date: Tue, 29 Dec 2026 16:17:46 +0100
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
Subject: Re: [PATCH v2 3/4] sched/cputime: Flush pending user and guest vtime
 at exit
Message-ID: <azPPGkCFnL_AXpzE@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-3-keisuke.nishimura@inria.fr>
 <ayv_8S2TCUD67xbA@localhost.localdomain>
 <ceefbddb-50b1-4b62-b6f7-b7182b3bd539@inria.fr>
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
In-Reply-To: <ceefbddb-50b1-4b62-b6f7-b7182b3bd539@inria.fr>

Le Thu, Dec 24, 2026 at 05:23:21AM +0100, Keisuke Nishimura a écrit :
> 
> Thanks, I like this approach.
> 
> My concern is that it could extend an existing double-accounting bug: when a
> process-wide POSIX CPU timer starts, cputime_atomic is synchronized with
> thread_group_cputime(), which includes pending vtime. When the accumulated
> vtime reaches TICK_NSEC, the flush adds the already counted time to
> cputime_atomic again. Currently, this only affects pending time included for
> the current vtime state of running tasks. With this change, it would also
> affect VTIME_INACTIVE tasks and pending time from other states.
> 
> I plan to send a fix for the root cause (probably early next year). I will
> include your change in that version.

Ok.

> Also,  maybe utime should include vtime->gtime?
> 
>     *utime = t->utime + vtime->utime + vtime->gtime;

Looks like it yes :-)

-- 
Frederic Weisbecker
SUSE Labs
