Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340625;
	b=xY7m6XeOttj4rorks510Wuz+VcXSRS296YbCAuuFTW0HGPGO401jMAEg5Jlv8qfE8fpd
	 OwLid/J0TpQKyDaUDMO1s8GYRV9N+lG5FscD4FzDAHC/YWPL1jSzYsevjUT28dtuL/K93
	 ce9Zc0vzVb+izSVXdPyaTmzccLqN0r8eMOuxbHNdeMZ6DFw90mgUrKXIzQOxPP1DyvA9L
	 hCdo2UdRYsDHEiVLJ9jjsMfzxR5ls8uLnb4uM6qC8LJTTQUuP5xd14d8ufV7BoLkk8jKu
	 1yK1rx287r4dXsq6cQVUqVt8NkyawbYJMDbF7Se5UZ21Hfdx3Jkyw1VU9l+EMks84xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340625;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=WRbh0o/+UkeB6iUebF3/5nsVK4/Vy5Je7WwwM4/FMQI=;
	b=HZwpfvviTlM3V8OKE277OQTokFx4OoPf5nceM5tZbmjEePq2rMH+k311j/3YwkCAkibh
	 om7jkRenaz8puO44rSRfx/rhtpvuoiLjcDXwYKMhlCUX/3A4MkapTZH6MQOFX8R1xYOYS
	 NaeIs4eKfRl4OJAfQ76+YM1M0vbYbHNHB6qR1DKL+C2dNeI3CutLQaYiJ5W55X/P6NnG8
	 /lVmynzfCBC/zLTNIFC+FCc1cXFn0CidtPys9n4KGtsxYMvz+NS3sneokQ5FL3YxAwMAf
	 mQYbjJ6l1jm7APrH7tRUuhmlECwj5afzS6Gp3tISnzK7xHUaThRrKz9V+zsccA6nJ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsQGnQx7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BED606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsQGnQx7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE3D1F0156C;
	Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340625;
	bh=WRbh0o/+UkeB6iUebF3/5nsVK4/Vy5Je7WwwM4/FMQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HsQGnQx7PUjQaN8atNzKHvYQT+VvE+N/b2sEckpR5wjHj29gVKjyT38ezJszEd53k
	 1McpCkm7EGfPcYMtamF6y00xiJe4Gks22DaF+wSgFtUVKI/hfthxSpTmWQaJMMLTiW
	 YQACYrJTLAzR1q8GPyi3leF0BZiYQVoTJ0DMRVvGW8qaD1xo5Az+r2a+CpbR6UFuZA
	 NVodCc59cYTJi/AQ4+uhrz4L0nj+ho90nvk8b9oDaziLvdujQPUitjZFmOFRv4x+5k
	 WAUKKHKQWt2oHk3NtHk8LOlWmEE/iMXVlZy18c4C8WL1UI3EkzLfkX48+EElf4DqpF
	 WqMieveye2nBg==
Date: Tue, 15 Dec 2026 14:17:02 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Thomas Gleixner <tglx@kernel.org>, Rik van Riel <riel@redhat.com>,
	Frederic Weisbecker <fweisbec@gmail.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/cputime: Fix leaked and duplicated vtime at switch
 and fork
Message-ID: <ayE9zh6vO4_Kd-4l@localhost.localdomain>
References: <20261210144948.361872-1-keisuke.nishimura@inria.fr>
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
In-Reply-To: <20261210144948.361872-1-keisuke.nishimura@inria.fr>

Hi Keisuke,

Le Thu, Dec 10, 2026 at 03:49:49PM +0100, Keisuke Nishimura a écrit :
> With generic vtime, CPU time below TICK_NSEC stays pending in
> task_struct->vtime. A forked child inherits the parent's pending vtime,
> which is then accounted twice. As pointed out in a previous discussion
> [1], prev's pending vtime is not accounted to the CPU's kcpustat at
> context switch, and it is discarded at exit. The duplication at fork and
> the loss at exit have opposite effects and can partly cancel out.

Those are two different issues, can you split fork/exit fixes in two patches?

> 
> If the accounted system time is zero (e.g., the pending vtime was
> discarded), cputime_adjust() counts all runtime as user time. With many
> short-lived children, this biases the children's times towards user
> time.
> 
> Flush pending vtime when switching a task out. All CPU time accumulated
> during its execution is accounted before it becomes inactive. Also,
> clear the pending vtime of a new task.
> 
> To measure the effect, I ran UnixBench (spawn and shell1) and the GNU
> coreutils 9.5 test suite ("make -j1 check-TESTS") on tmpfs in a QEMU/KVM
> guest. The workloads ran on a nohz_full vCPU in an isolated cgroup v2
> cpuset partition. UnixBench throughput is in loops per second (lps) for
> spawn and loops per minute (lpm) for shell1. For coreutils, the last
> column is the wall time of the test suite. The table shows the mean of
> five runs.
> 
>                     GNU time        cgroup v2 cpu.stat
> Workload  Kernel    user      sys      user    system   Throughput/Wall
> spawn     Before  21.30s    8.69s     6.91s    23.09s         12701 lps
>           Patch    6.85s   23.14s     6.84s    23.16s         12391 lps
> shell1    Before  46.84s   13.15s    30.06s    29.94s         13166 lpm
>           Patch   29.93s   30.06s    29.93s    30.07s         13248 lpm
> coreutils Before  36.48s   16.72s    24.55s    29.64s            88.22s
>           Patch   24.27s   28.67s    24.66s    29.26s            87.99s
> 
> In GNU time, user+sys is about the same on both kernels. Before the
> patch, much of the system time is counted as user time. With the patch,
> GNU time matches cgroup v2.
> 
> This bug was found with the help of verification and random testing. I
> used coding agents to help write this patch.
> 
> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
> Link: https://lore.kernel.org/all/YzQB8afi2rCPvuC1@hirez.programming.kicks-ass.net/ [1]
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> ---
>  kernel/fork.c          |  1 +
>  kernel/sched/cputime.c | 12 ++++++++++++
>  2 files changed, 13 insertions(+)
> 
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 5efceb8d58a7..ebf5efa58423 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -2229,6 +2229,7 @@ __latent_entropy struct task_struct *copy_process(
>  	seqcount_init(&p->vtime.seqcount);
>  	p->vtime.starttime = 0;
>  	p->vtime.state = VTIME_INACTIVE;
> +	p->vtime.utime = p->vtime.stime = p->vtime.gtime = 0;
>  #endif
>  
>  #ifdef CONFIG_IO_URING
> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> index 17f3cbd5d403..035b483d44f7 100644
> --- a/kernel/sched/cputime.c
> +++ b/kernel/sched/cputime.c
> @@ -1001,6 +1001,18 @@ void vtime_task_switch_generic(struct task_struct *prev)
>  		__vtime_account_idle(vtime);
>  	else
>  		__vtime_account_kernel(prev, vtime);
> +	if (vtime->utime) {
> +		account_user_time(prev, vtime->utime);
> +		vtime->utime = 0;
> +	}
> +	if (vtime->stime) {
> +		account_system_index_time(prev, vtime->stime, CPUTIME_SYSTEM);
> +		vtime->stime = 0;
> +	}
> +	if (vtime->gtime) {
> +		account_guest_time(prev, vtime->gtime);
> +		vtime->gtime = 0;
> +	}

task_cputime()/task_gtime() already handles the pending utime/stime/gtime
that is fed to cputime_adjusted(). It seems that we only lose the pending
time on exit. So how about doing the above flush only when prev->state ==
TASK_DEAD ?

Thanks.

>  	vtime->state = VTIME_INACTIVE;
>  	vtime->cpu = -1;
>  	write_seqcount_end(&vtime->seqcount);
> -- 
> 2.34.1
> 

-- 
Frederic Weisbecker
SUSE Labs
