Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045685;
	b=Dxo4m2QQ4lbaPJr1cdwEafPgqgO75gecAl/9IW1Sc0uHfW13m571U2FkzhGN4dEANoBg
	 6kod57LdGp7pJM41Twkjtp1jxrO1Pp1ei9MDZGGzTo3tr2unAma5XoWvOk1cPP4H/jE02
	 RlsyuDZW4+NdcSmEXDqTLfU8a2pxy79pkApDHbuGBOgnDmDWPk4mxBeRMpW66Ksp5ifFj
	 sfM+A6/as9LkrxK4OU2f8rP6Se8ltEAcWr4i3sNSljpi05fiNljRNfnDhD3rHat4/5n9s
	 vhiaOpcv2RVKWukDElRbIVSU7CtaFagFqzP5lcsmR80AGTxb8ESzRqaR5p5AIfW5ogQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045685;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=uq5AHQ8oxEXZ78gMWLPU9+Sx4QQnXaTPve3y7uQq8tE=;
	b=aYeNFfOBjhGwbBXAMmRFJ9saIpT1KqfRkWSrwrvzeXbzFKi2ycOKteAKmJz305YTDjHC
	 3KT8bvtXp39Kz75AVlw3Lxc8vlA7WRd+z0OYKzcHQ8xmoWmHlk9RNy9WgmRFCFOwseGqw
	 T2O4SW7l6lImOXN0jooYXB8k1JK0eSLe/1wermZn/4hD5eFu9A8olhLsGChmfgbGSB+aX
	 mVbn602ckTwrmnhfnkOPSmZZJA4p4zLNlWeDNRrnZtRJMt81hLn/J5WEyKztahGFKQKGA
	 TAQed9AFMNFDjdh8beS7oQOGYXpbMT8phCqYr8rWNFux8jDwcbYenyy26yfPWWpFCUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eyGo/mO3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A6AC606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyGo/mO3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F9C11F000DA;
	Wed, 23 Dec 2026 17:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045684;
	bh=uq5AHQ8oxEXZ78gMWLPU9+Sx4QQnXaTPve3y7uQq8tE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eyGo/mO3LTjG2feK7te2W25IWAik6oKk5yZ/L2hEmxObg6clzg7ZiqFvay5u3qjS0
	 TLmJImFeGI9D2TChcwf8x7NL1rGZlItgt6RIi1e7oirclfDeVUvMGemkQqKgYTLbKK
	 /Lh97tytiHrN4K/Tvx0dy9PGx6LbZ372UMoX/iI2fO4sNK1SzRo51M/EZ4shFkmsH0
	 5fVHeBG4QkbZEmYihgzbOsHMpJ4D5WIkJdAFnpqLkPyYzsa9M4R2A4Eqf1Q6V++XQ4
	 CMYWf+EJRoln1Q6x9MxV1yTOcK+0BzOk04TbhEeBuUG/zpPX1aPOSkN/80lS0KAZbS
	 xOU412Z1Ct5+A==
Date: Wed, 23 Dec 2026 18:08:01 +0100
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
Message-ID: <ayv_8S2TCUD67xbA@localhost.localdomain>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-3-keisuke.nishimura@inria.fr>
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
In-Reply-To: <20261223131830.478701-3-keisuke.nishimura@inria.fr>

Le Wed, Dec 23, 2026 at 02:18:32PM +0100, Keisuke Nishimura a écrit :
> With generic vtime, an exiting task calls __exit_signal() in VTIME_SYS.
> task_cputime() then only adds the pending system time, so the pending
> user time of an exiting thread is lost from the thread group's utime.
> 
> Flush pending user and guest vtime in do_exit(). The task does not return
> to userspace, so only system time can become pending after this.
> 
> This bug was found with the help of verification and testing. I used
> coding agents to help write this patch.
> 
> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> ---
> v2:
> - New patch.
> ---
>  include/linux/vtime.h  |  2 ++
>  kernel/exit.c          |  2 ++
>  kernel/sched/cputime.c | 23 +++++++++++++++++++++++
>  3 files changed, 27 insertions(+)
> 
> diff --git a/include/linux/vtime.h b/include/linux/vtime.h
> index 82825e775499..82a27f9d951a 100644
> --- a/include/linux/vtime.h
> +++ b/include/linux/vtime.h
> @@ -18,12 +18,14 @@ extern void vtime_user_exit(struct task_struct *tsk);
>  extern void vtime_guest_enter(struct task_struct *tsk);
>  extern void vtime_guest_exit(struct task_struct *tsk);
>  extern void vtime_init_idle(struct task_struct *tsk, int cpu);
> +extern void vtime_exit_task(struct task_struct *tsk);
>  #else /* !CONFIG_VIRT_CPU_ACCOUNTING_GEN  */
>  static inline void vtime_user_enter(struct task_struct *tsk) { }
>  static inline void vtime_user_exit(struct task_struct *tsk) { }
>  static inline void vtime_guest_enter(struct task_struct *tsk) { }
>  static inline void vtime_guest_exit(struct task_struct *tsk) { }
>  static inline void vtime_init_idle(struct task_struct *tsk, int cpu) { }
> +static inline void vtime_exit_task(struct task_struct *tsk) { }
>  #endif
>  
>  static inline bool vtime_generic_enabled_cpu(int cpu)
> diff --git a/kernel/exit.c b/kernel/exit.c
> index d5e7bc2af804..125b1923a074 100644
> --- a/kernel/exit.c
> +++ b/kernel/exit.c
> @@ -71,6 +71,7 @@
>  #include <linux/unwind_deferred.h>
>  #include <linux/uaccess.h>
>  #include <linux/pidfs.h>
> +#include <linux/vtime.h>
>  
>  #include <uapi/linux/wait.h>
>  
> @@ -923,6 +924,7 @@ void __noreturn do_exit(long code)
>  
>  	seccomp_filter_release(tsk);
>  
> +	vtime_exit_task(tsk);
>  	acct_update_integrals(tsk);
>  	group_dead = atomic_dec_and_test(&tsk->signal->live);
>  	if (group_dead) {
> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> index 822c55a5e4a0..8241fb37df0d 100644
> --- a/kernel/sched/cputime.c
> +++ b/kernel/sched/cputime.c
> @@ -1036,6 +1036,29 @@ void vtime_task_switch_generic(struct task_struct *prev)
>  	write_seqcount_end(&vtime->seqcount);
>  }
>  
> +/*
> + * Flush the pending user and guest time of the exiting current task. It does
> + * not return to userspace, so only system time can become pending after this.
> + */
> +void vtime_exit_task(struct task_struct *tsk)
> +{
> +	struct vtime *vtime = &tsk->vtime;
> +	unsigned long flags;
> +
> +	local_irq_save(flags);
> +	write_seqcount_begin(&vtime->seqcount);
> +	if (vtime->utime) {
> +		account_user_time(tsk, vtime->utime);
> +		vtime->utime = 0;
> +	}
> +	if (vtime->gtime) {
> +		account_guest_time(tsk, vtime->gtime);
> +		vtime->gtime = 0;
> +	}
> +	write_seqcount_end(&vtime->seqcount);
> +	local_irq_restore(flags);
> +}

How about this instead?

diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 17f3cbd5d403..20d84ad2cf17 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -1045,9 +1045,9 @@ u64 task_gtime(struct task_struct *t)
 	do {
 		seq = read_seqcount_begin(&vtime->seqcount);
 
-		gtime = t->gtime;
+		gtime = t->gtime + vtime->gtime;
 		if (vtime->state == VTIME_GUEST)
-			gtime += vtime->gtime + vtime_delta(vtime);
+			gtime += vtime_delta(vtime);
 
 	} while (read_seqcount_retry(&vtime->seqcount, seq));
 
@@ -1076,8 +1076,8 @@ bool task_cputime(struct task_struct *t, u64 *utime, u64 *stime)
 		ret = false;
 		seq = read_seqcount_begin(&vtime->seqcount);
 
-		*utime = t->utime;
-		*stime = t->stime;
+		*utime = t->utime + vtime->utime;
+		*stime = t->stime + vtime->stime;
 
 		/* Task is sleeping or idle, nothing to add */
 		if (vtime->state < VTIME_SYS)
@@ -1091,9 +1091,9 @@ bool task_cputime(struct task_struct *t, u64 *utime, u64 *stime)
 		 * add pending nohz time to the right place.
 		 */
 		if (vtime->state == VTIME_SYS)
-			*stime += vtime->stime + delta;
+			*stime += delta;
 		else
-			*utime += vtime->utime + delta;
+			*utime += delta;
 	} while (read_seqcount_retry(&vtime->seqcount, seq));
 
 	return ret;

-- 
Frederic Weisbecker
SUSE Labs
