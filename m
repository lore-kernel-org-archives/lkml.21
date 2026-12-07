Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658210;
	b=Y8vqFnxhayrXK5Z3kKcUUquuTYM1dzAbNzhD+6vdkVrNeqvPBlQM4IDVT8Gp3m+oT12n
	 OqNOJbUXLnzneMnLsjr1JJkUCwg9/OY2zyrh0pQHsp4sRwp6SKGjgnHAhcHh4g5ERp1nf
	 gjcsgNu8LMTMrYFSjSFsmCi7m5krTI9P7sEeHU57xgSse/4FuT0oDEWJhCQ9VA/BIX3h8
	 oPI58JgoJ0TOp7UagqClDhoWXYO3o8Pok0yfHa9+IfxQYugLL79x+6z7IaK3uM9G+OOt5
	 KpvDFS5rWsnVnShCTw5Sj/i7p2G+FfTJ3i/lNkbrX/x6kpCY+BlDj3lmXuRn01LmPIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=5Yu9j1y+pcDcKAIpuHFFWx4xkihfrU1ByW8/KQ73zfc=;
	b=dWqYI79wTbWEeW0yp46L+hmNKWtD4rMRQm13WhTMMjbU7pdnvQDS0Cso/EAzJnPCqXAC
	 YeFnoKZPPMLm2c4K/wdlHoWIQXIZb/ehKjvrPMBHm+/PNh3qJ/Fw+eJDgHomctIm7diCL
	 HERRMWcx7EE10heV9KNftnViWhe3jc1KJWdlIKEmqYmvTge3b3V8nEe2Lsz37Phels90G
	 2JVhwZAQNkJjWcKkj55odHPJ2lTE/YomwHyEK7v+LK27JpIFwMD195CCFhvRwjYInqcLa
	 3iX8oUtADfeGF/9FQMQKwldIKHwDyDObc+aWwP3tfb3BB7PPEZHmykm8rSJ/+xsU+mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kT/7uLHt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF313606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kT/7uLHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFE761F00936;
	Mon,  7 Dec 2026 15:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796658209;
	bh=5Yu9j1y+pcDcKAIpuHFFWx4xkihfrU1ByW8/KQ73zfc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kT/7uLHt3lKZzjOkwkaInQA/ic4WrV1XR1K7t+2uP5T3F4eNqq7IfEfwHbU1j7bfb
	 u+UWap1G2BbMP8nY8KXq/GEYNKkO1tsrA1vTinHDMBwQrIPtiBP0tQoaZrPDdwxR7j
	 m51Trl1Twi4rpTs7s9XVMSKj251efzP7YUepC50RMPw0VltkCAg3qateqAmEapEDPq
	 ttv1RWIIrt1GA2u4tc9VE9owjeb0dsrM1PttC8DdpH1PUQx4zbNlyK9mEeFYRz6CAv
	 V5GLa6w3J+aWOUxcPPnYGwAeytQ2Imah9I2YDQeEKpktYbmXwz1g4xqclebyqxzg26
	 mMjC/HGEvIT7g==
From: Thomas Gleixner <tglx@kernel.org>
To: Shawn Shao <shawnq1@163.com>, peterz@infradead.org, luto@kernel.org
Cc: mathieu.desnoyers@efficios.com, paulmck@kernel.org, boqun@kernel.org,
 dvyukov@google.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rseq: run slice cleanup before syscall user dispatch
 returns
In-Reply-To: <20261207144359.4092975-1-shawnq1@163.com>
References: <20261207144359.4092975-1-shawnq1@163.com>
Date: Mon, 07 Dec 2026 16:43:25 +0100
Message-ID: <87tskpjduq.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Mon, Dec 07 2026 at 14:43, Shawn Shao wrote:
> Hello,

Hello is not part of a change log.

> syscall_trace_enter() handles syscall user dispatch before running
> rseq_syscall_enter_work(). When syscall user dispatch intercepts a syscall,
> the early return skips the rseq slice cleanup. A SIGSYS handler can therefore
> observe a slice grant that should have been revoked on syscall entry.
>
> Run the rseq entry work on the intercepted path before returning. Pass an
> explicit flag so an intercepted rseq_slice_yield syscall does not set the
> yielded result even though its syscall body did not run.

     What has this to do with the syscall body?

> With the default slice window under QEMU TCG, two baseline diagnostic runs
> retained the granted bit in all five SIGSYS handler entries. Two patched runs
> retained it in none. A normal-syscall control still clears the grant. A
> separate intercepted-yield control confirms that the blocked yield does not
> leave a false successful-yield result.
>
> The Gist contains the reproducer, intercepted-yield control, initramfs
> builder, kernel configuration, and baseline/patched console output.
>
> HEAD commit:    28a23309c8e40d651faf4cc3cc9b71458a11b987
> git tree:       e278a1c710c228a94d5da930ac0404597987c57e
> source version: Linux 7.4.0-rc5
> architecture:   x86-64
> compiler:       gcc 11.4.0, GNU ld 2.38
> QEMU:           QEMU emulator version 6.2.0
>
> Gist: https://gist.github.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc
> PoC: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/d42cdba83aee74241da12b7448703b75d7fb8b38/poc.c
> Console output: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/9f7b93d21d487aeaf7a3ecae11c40ea514bc17b8/console-output.txt
> Kernel config: https://gist.githubusercontent.com/shaos26/a9da3729a6a98f243b56b242c58e6dbc/raw/39b94c93dfe48facdbad39f513506d2df1040007/kernel-config.txt

Neither goes this Gist muck into the change log

> Thanks,
> Shawn Shao

Nor the Thanks.

That's either material for a cover letter or goes below the '---' seperator.

> @@ -692,7 +692,7 @@ static void rseq_slice_validate_ctrl(u32 expected)
>   * applications, where the code requesting the grant cannot control the
>   * code within the critical section.
>   */
> -void rseq_syscall_enter_work(long syscall)
> +void rseq_syscall_enter_work(long syscall, bool syscall_skipped)
>  {
>  	struct task_struct *curr = current;
>  	struct rseq_slice_ctrl ctrl = { .granted = curr->rseq.slice.state.granted };
> @@ -725,7 +725,7 @@ void rseq_syscall_enter_work(long syscall)
>  		if (!curr->rseq.event.sched_switch) {
>  			rseq_slice_set_need_resched(curr);
>  
> -			if (syscall == __NR_rseq_slice_yield) {
> +			if (!syscall_skipped && syscall == __NR_rseq_slice_yield) {
>  				rseq_stat_inc(rseq_stats.s_yielded);
>  				/* Update the yielded state for syscall return */
>  				curr->rseq.slice.yielded = 1;

What's the point of that syscall_skipped flag?

If at all then the same can be accomplished via:

			/* The intercepted syscall still terminates a granted slice. */
			if (work & SYSCALL_WORK_SYSCALL_RSEQ_SLICE)
				rseq_syscall_enter_work(0);

simply because rseq_syscall_enter_work() only cares whether it's
__NR_rseq_slice_yield or not. No?

But why do you care at all?

If userspace invoked rseq_slice_yield() then it correctly terminates the
grant and sets the yielded flag.

The intercept can then result in two situations:

   1) The interceptor restarts the syscall, which won't see
      SYSCALL_WORK_SYSCALL_RSEQ_SLICE but it will correctly return the
      result.

   2) The interceptor diverts the code to something else, then the
      result is stale but equally uninteresting as any other stale
      result. That's what your previous patch fixed.

The next request/grant will clear it. So what?

Your change log completely fails to describe the actual real world
problem you are trying to solve with that state muck.

I agree that not aborting the grant is wrong, but this state fiddling
looks like a purely academic exercise. So if you can't come up with a
coherent real world issue then the proper solution is to reverse the
order of these work items, so that the slice work runs first.

Thanks,

        tglx
