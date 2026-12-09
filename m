Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854102;
	b=C17VTKvGpIdG/jspo1/NYNfRSg3b/0pGmpwwUjG4F+b1dJc4F15Dzuu6mC67cL4yG8d1
	 /GazCLEYqWQP3Rrl5baO/WQV6Cm18OpbWhfSsSB4uLetLKvFHnsC0QDCzbMntzPUmCkD5
	 JAIvcNKxk9g9qxnIxn0cKTt+mDBtlKNaahfOBvIPvKdGpGCNyrUKaM8w0sLnmKG5rA1hI
	 0aE0QNbq7pYaBbEw+I/VM+u7H03e3wlOi5L+3yvBskK6UNbG9aPKI6YLZJfvRS8Vp0e4M
	 FdXUjILcQVZlvhL7VDP3ahEAKlGq+WPOpA4+5ZB9E3G6VvhRJQf+f6zpGYsRHdvSoeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=A5fHQn/OmMJKSORpQezoG0ACh/Vnx+9gXrM5LdSHIwU=;
	b=jKhXnXvaYof4w/SC/H4SH9CRKDxVfPGqMb87EphAZZLiPcTFltnT12HwK5f+1gVmzoCq
	 lkCrt2h8zOmBQvOoq0DLBfpqSbNfF84ZAsWkKbfAm5yb2ywEq+3QE/nDBOgeayryUD6KU
	 bkvuPZbb+sZjJtNccIBbBIR0sBB81MnnNKgyf8Bg8s0T/b6vdfXrXPPBKXb6maTE+n6Tx
	 2hPBEiZcjMCPquTg1YM3tHT9CCyBa8+7GcknGRtOX6ejAItraAaRAd3Lq8/6FxX3q/jnt
	 44kLAonTpX7ES7SWYM3XwrZPKbowHUk6bxuDncr9UZ3jxF3teHmVEeQMkyfb27Q2RpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kNzZaXvE;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815E8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=kNzZaXvE
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so869878b3a.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796854101; x=1797458901; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A5fHQn/OmMJKSORpQezoG0ACh/Vnx+9gXrM5LdSHIwU=;
        b=kNzZaXvEFpyljwPgPU6l7Ut1P6sQ8BZjGraB3oBcC4KU92ywgn98PDcDhl6nn0C/r1
         4bx51gwY8fjpid9Dg3dRYTOLmKTwDnxV2R1295hyr7LKnnCLBKTooaVe0Ya5tmFFtGuT
         SV/KuEtpqqCEacd4UlQNlm+QZss4IYxcC5vUhFqIMt7cyiILidSzTwDkVtHBcb14HKzo
         K5nQGT48lcUC9CbX6EZSIaa1ZB6vVwJlexjE9Q/CQJ8kMCRdjT1VLXeQ+aG5M5S7FC8K
         wFM8OwsoVEKXZsF2pxPi7dUrZv1rGy8NphtZVwXkpYoIC4r/DtxqXDSlt5LqapBsPJTr
         zOXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854101; x=1797458901;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5fHQn/OmMJKSORpQezoG0ACh/Vnx+9gXrM5LdSHIwU=;
        b=Hf5Opd4ZN/Xz0rwJRjM7yZE15alUmpbx/uEL7cpRg+HV9dixyVNv9joWPoeY+HHuPX
         Wkeeys6OilIHKsTvKNdD51vu6T3AOROWeWlOHHbUG2FP9tKkGxkIXlIszBdmlKZ+XlO/
         02vqYjXJiTSzvrtQBBZi+hgv6XY+AeVnbi9fQNf7E1Jqu5gl9QegQTEcHWvXWeKO3lGd
         M65UObfZTBaHtiYLJSfZo8lV/1+mhQrCSkkbdFZChTn47HixTkg2g900KHL6u10rvWjC
         OnhX119xo+Z1BF2iwezBlgyEDIwwh8K52qXwsAJzT+H8sff1fmlvyuoDR7Jj646uTVn9
         6TyQ==
X-Forwarded-Encrypted: i=1; AL+hErEwcW+/uITMXwj2fHdyko+pY0Scg9hgIBkJ+DO/CeAIXPMiHqhmJ//HIC9gZmoVktcsfi2lR9iHxMeA+jQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5gzyua2WcEv/SFe84PJbrYtO0gM0yByEVKDOEJ6BwRyQIPQc5
	7ykgaYGaHij4BfcC6Lh07Cm43Cno0cPkj3WHtAIjOoGmuML+KhnuQE3SgspAxdgURH8=
X-Gm-Gg: AZFdTZepQ2m9Jc8pSQr11AEdVYnw0sM2j0mLvxbffjoZlmitfYmL5v68odUvGJWUyYF
	XGELPNB7u7tD6lCv3DiyohG6orvz2INk3SjE88hMIR1o2d15+GV5Ct6SnLkzKLChdnYmzV5jJ4P
	KRckfRxijw65HAQTVo/JMcUpfL9ETybSNhrUAcv2e09hk+vVWI69YqE3+YbBJTJx4V1kOF/Kpkp
	V2oZvhb+8xUloqOJRQUVl3LhrV3H4v2AziClYRlFHIPIE46+s1l0e1vc6w54Pr9GSxBqru8LGz4
	ikq3wpvKK/N3gMAvDO9J6cWc6edgqwrUfkcdCJTBslC8N2xSO5wdsAI1alV7T95khIMdCREax9a
	k0UYi+31PES1XGVs3i7RKpJZHRAJaCfvMr12FEfx53UaLzK8Gt9AG7U9JffGdOHGfk8cAeS5BfZ
	Yxb6DjZUJVrRYfUdlKXU120wf2V+kW8I6j4/H+vFQ5pAlzrs1a/2aVdkNt5xAKZpvSTEqj2eQoV
	J55JBNEuOcCa8bYP59gLVGLmKVJtx7s6c2NCbM7btjECCYe9gv5wq+7+Rl2/SGtuQfNf54pxw2t
	ow91hXBj3YPWEbNA01/nagi2iVA7r5xyfOdk1oW1oA==
X-Received: by 2002:a17:90b:4f4a:b0:3b1:83aa:5b53 with SMTP id 98e67ed59e1d1-3b86f84f972mr4130599a91.58.1796854100810;
        Wed, 09 Dec 2026 14:08:20 -0800 (PST)
Received: from localhost ([2a03:2880:2ff:45::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5eb2sm24484135ad.23.2026.12.09.14.08.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:08:20 -0800 (PST)
Date: Wed, 9 Dec 2026 14:08:19 -0800
From: Joe Damato <joe@dama.to>
To: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andi Kleen <ak@linux.intel.com>,
	Youling Tang <youling.tang@linux.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org, Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Message-ID: <axnRUyNyQNMUXgh2@devvm20253.cco0.facebook.com>
References: <20261103060658.696994-1-martin.ankerl@gmail.com>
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
In-Reply-To: <20261103060658.696994-1-martin.ankerl@gmail.com>

On Tue, Nov 03, 2026 at 07:06:20AM +0100, Martin Leitner-Ankerl wrote:
> x86-64 does not define ARCH_HAS_PREFETCH, so prefetch() from
> <linux/prefetch.h> is just __builtin_prefetch(). The kernel builds with
> -mno-sse, and clang then drops __builtin_prefetch() without a warning,
> while gcc emits prefetcht0. An x86-64 defconfig vmlinux has 8
> prefetcht0 with clang 22.1.8, all from inline assembly, and 62 with gcc
> 16.2.1. Also prefetch_range() is empty on x86-64 with any compiler, it
> needs ARCH_HAS_PREFETCH.
> 
> Give x86-64 its own prefetch(), a prefetcht0 in inline assembly, which
> every x86-64 CPU has, and define ARCH_HAS_PREFETCH for 64-bit too. Not
> the 32-bit alternative: it becomes prefetchnta on CPUs with SSE, a
> non-temporal prefetch, which would change what gcc builds emit today.
> 
> Afterwards clang's vmlinux has 57 prefetcht0, the new ones in 34
> functions, e.g. __blk_mq_alloc_requests(), prepend_path(),
> __alloc_skb(), tcp_ack() and the receive paths of e1000, tg3, sky2,
> r8169 and forcedeth. gcc's stay at 62. With gcc 16.2.1, prefetch_range()
> adds 16 to hfi1's receive functions and 8 to scsi_debug, which a
> defconfig does not build. Youling Tang proposed to define
> ARCH_HAS_PREFETCH in <linux/prefetch.h> instead [1].
> 
> KVM guest with one CPU on a Ryzen 9 7950X at a fixed 4.5 GHz, clang
> 22.1.8, 6 boots per kernel in turns, ns per call, median (range):
> 
>                     before                 after
>   io_uring IOPOLL   680.1 (679.6..684.6)   664.9 (663.1..668.4)   -2.3%
>   getcwd()          912.9 (912.0..1019.4)  901.4 (900.1..907.3)   -1.3%
> 
> IOPOLL reads 4 KiB from null_blk, 32 per submit; getcwd() is 40
> directories deep. Built with gcc, where both kernels have the same
> prefetches, the two differ by +0.4% and 0.0%. pread() with O_DIRECT, UDP
> and TCP over loopback, times() and clock_gettime() change no more than
> that. Unfortunately the NIC receive paths need real hardware, so they
> are not measured.
> 
> Fixes: ab483570a13b ("x86 & generic: change to __builtin_prefetch()")
> Link: https://lore.kernel.org/20240529032059.899347-2-youling.tang@linux.dev/ # [1]
> Cc: Youling Tang <tangyouling@kylinos.cn>
> Cc: Nikolay Borisov <nik.borisov@suse.com>
> Signed-off-by: Martin Leitner-Ankerl <martin.ankerl@gmail.com>

I could be mistaken, but AFAICT this patch was not yet applied. My testing on
real hardware shows a very significant impact.

I don't want to steal Martin's thunder, but if the x86 folks want anything
addressed before this can be applied, I'd be happy to help in any capacity from
sending an updated patch (assuming Martin can't/doesn't want to) to testing on
real hardware; please let me know how I can help.

I ran into this independently while testing an mlx5 RX prefetch patch
[1] on a clang-built kernel (clang 21.1.7): the patch's prefetches were
missing from the binary, and so were the existing net_prefetch() calls
in the mlx5 RX path. A gcc build of the same mlx5 en_rx.o has 11 prefetcht0
from prefetch()/net_prefetch(); the clang build has none.

I backported this patch to a 6.16 kernel and measured it on a NIC
receive path: Xeon Gold 6548N (Emerald Rapids, DDIO on), ConnectX-7 at
200G, 24 queues, one per core, a chain of XDP programs doing XDP_TX,
678B average packets from a traffic generator.

18 Mpps (97 Gb/s), no RX drops either way:

                               before     after
  prefetcht0/packet              0.01      2.01
  softirq, % of 24 cores         47.3      38.4
  cycles/packet                  2423      2046   -16%
  instructions/packet            5273      5247
  IPC                            2.17      2.57
  L3 misses/packet               2.12      0.57

For comparison, the mlx5 prefetch lookahead patch [1] on top of this one,
reduces softirq to ~34% and cycles/packet to 1752, at 18 Mpps.

The 2 prefetches per packet are the existing net_prefetch() on the
packet in mlx5e_skb_from_cqe_mpwrq_linear(), now emitted.

Tested-by: Joe Damato <joe@dama.to>

[1] https://lore.kernel.org/netdev/20261104195241.1883539-1-antonio@mandelbit.com/
[2] https://lore.kernel.org/netdev/axnLW8wP1VYcqxLT@devvm20253.cco0.facebook.com/
