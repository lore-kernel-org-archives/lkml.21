Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.92.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833434;
	b=nAFCwv1s22MXS9mLsInamLEO4EnOZDSu9VPm4NB+SrAkbQF9uDJgk7U1QpbtdsHM8FC3
	 2Xn+Dfmu5r1Krqypbm1Re3XW6D7nB9owguOsL2EM/3NTqzGx9U8KZIHwhtlY6LntnHhF4
	 xUvFpLtQcFCPduJWH+ND+O29u1qTT4mTJXu+ut3ZEbSKebyR8eDoh09ZMy3wxhKxpVr3D
	 wHS1aziv8W2Lg4MEoCUBBs2QL/Q2+YHh8onH959slQfsBTF4P9f7ycaBL8hxvXrizcTQx
	 T2S55kWBJhMjNWXI7NP47tmsqmVpkbJ+jz0F+jokoPy7TZW4Gbouog8EofwmKMxoYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833434;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8GK8tgbCx0TJWkryd6pcBXpQTmvDRB7u8okTZF9zJQw=;
	b=P7gjW+8d1hHfV4XHQZko6dR1HIObZ9Y1rIpGOXPi19PFTJqqKyryX0Hf2SmxQdXG163Z
	 b5FljJTArHHi0q0wfPvErZ4xGU/NEdtmq3JPMGs3Y/jtS36wx7EiDSrDMS0lYckkjr1Pb
	 ScMhvS2FXzTL8gk8b7FJ8G8thWGU+BWsuJgzSVN2UFkXQHs/dsdHLysh35hETsX5BnMuC
	 RD+6TWpBcmhkPS59NPKRyzuKnih+5fqw4P+GrIeMQ9/uJ66ckfrG0SMM5FCVraCEct4hR
	 8pAJ3DgnltDuYndn+476pC7fEbOBxsB6Lgyuaz3G68Smo8lI87lUF37Uc277TbAO9yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=E9yN7JNX;
	arc=none smtp.remote-ip=90.155.92.199
Received: from desiato.infradead.org (desiato.infradead.org [90.155.92.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6522D606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:23:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6522D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=E9yN7JNX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=8GK8tgbCx0TJWkryd6pcBXpQTmvDRB7u8okTZF9zJQw=; b=E9yN7JNXHeF9AZWWqJRQEifZbg
	+LsMiqvnIpMCSM7AnuLR3bbSzlL6XsKWuIj3x9brCD0JQfKgryMKjyZw0Ks7kWCKOyGQfmXWv4oFz
	hWxIDqjkHnEDQ8uVH+ePjt4/yaTFiEFh9Yx9R2Ayi9srVlKN1pJUzlPJ9/mWdS4iQkCIWYOXlNpdF
	S/JQ7jSEiQaXuQV8p5zXcGCtt5XEa83ryO4LRF9ksW1lWnjMbfEJVBKcGFWrAGtbfNnFl/lTHQx9L
	pFPX4xwfAICaX1QABdhsvZ8rh5CTbvfsXSQR2ouPq7N0AAI0r0MZGLIPzy14XUFR/ZCyz6RG+XsYy
	HkGg0pxQ==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by desiato.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbKSH-00000000sly-3IWD;
	Wed, 09 Dec 2026 16:23:45 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 5E50830033D; Wed, 09 Dec 2026 17:23:44 +0100 (CET)
Date: Wed, 9 Dec 2026 17:23:44 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Petr Pavlu <petr.pavlu@suse.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] x86/unwind/orc: Avoid tracing the per-frame RCU read lock
Message-ID: <20261209162344.GW2883950@noisy.programming.kicks-ass.net>
References: <20261209145603.61178-1-zhaogongyi@bytedance.com>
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
In-Reply-To: <20261209145603.61178-1-zhaogongyi@bytedance.com>

On Wed, Dec 09, 2026 at 10:56:03PM +0800, Zhao Gongyi wrote:
> ORC holds an RCU read lock while looking up and using a frame's unwind
> data. With lockdep enabled, that lock can emit a lock:lock_acquire
> event. Perf can re-enter ORC while collecting a callchain for the
> event.
> 
> In a lockdep-enabled QEMU run on 7.4-rc5, an NMI dump taken during an
> RCU stall showed two ORC walks on the stalled CPU's IRQ stack:
> 
>   <IRQ>
>   perf_trace_lock_acquire
>   lock_acquire
>   unwind_next_frame
>   perf_callchain_kernel
>   ...
>   perf_trace_lock_acquire
>   lock_acquire
>   unwind_next_frame
>   arch_stack_walk
> 
> Use the underlying RCU read-side primitives to keep the module's ORC
> data alive without emitting lock_acquire or lock_release events for
> this read lock. Keep the rcu_is_watching() checks at both ends of the
> critical section. The module latch tree uses rcu_dereference_raw().
> The BPF fallback uses its own lockdep-instrumented reader.
> 
> Fixes: 14daa3bca217 ("x86: Use RCU in all users of __module_address().")
> Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
> ---

I must say I really dislike this. At the very least make an rcu_notrace
class we can use, instead of duplicating random bits of rcuupdate.h

> diff --git a/arch/x86/kernel/unwind_orc.c b/arch/x86/kernel/unwind_orc.c
> index 6407bc9256bfb78448e1cfa3e9a1755168670e7c..602423add415155e20b4d7f5ef2b3dac898750c0 100644
> --- a/arch/x86/kernel/unwind_orc.c
> +++ b/arch/x86/kernel/unwind_orc.c
> @@ -491,8 +491,16 @@ bool unwind_next_frame(struct unwind_state *state)
>  	if (unwind_done(state))
>  		return false;
>  
> -	/* Don't let modules unload while we're reading their ORC data. */
> -	guard(rcu)();
> +	/*
> +	 * Don't let modules unload while we're reading their ORC data.
> +	 * Use __rcu_read_lock() instead of rcu_read_lock(): the lockdep
> +	 * lock:lock_acquire/lock_release tracepoint can collect a perf
> +	 * callchain and re-enter the unwinder in the same context. Keep
> +	 * rcu_read_lock()'s rcu_is_watching() diagnostic.
> +	 */
> +	__rcu_read_lock();
> +	RCU_LOCKDEP_WARN(!rcu_is_watching(),
> +			 "rcu_read_lock() used illegally while idle");
>  
>  	/* End-of-stack check for user tasks: */
>  	if (state->regs && user_mode(state->regs))
> @@ -698,6 +706,10 @@ bool unwind_next_frame(struct unwind_state *state)
>  		goto err;
>  	}
>  
> +	RCU_LOCKDEP_WARN(!rcu_is_watching(),
> +			 "rcu_read_unlock() used illegally while idle");
> +	__rcu_read_unlock();
> +
>  	return true;
>  
>  err:
> @@ -705,6 +717,9 @@ err:
>  
>  the_end:
>  	state->stack_info.type = STACK_TYPE_UNKNOWN;
> +	RCU_LOCKDEP_WARN(!rcu_is_watching(),
> +			 "rcu_read_unlock() used illegally while idle");
> +	__rcu_read_unlock();
>  	return false;
>  }
>  EXPORT_SYMBOL_GPL(unwind_next_frame);
> 
> base-commit: 41d1119e2f8577b4bd01d31321c6761af9140ce7
> -- 
> 2.39.5 (Apple Git-154)
