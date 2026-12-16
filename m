Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430160;
	b=ZKXbYQpLcjTJowm1ZsGOFxhSxnpdbTvG8FnG1qxfnKA2U9xE2x0+hxPJcN6Lk3VOh8RD
	 i9HZ2z9ng1x3kjO1sQ0DEXzY4QGe2CQkMeeYq/j0ckzXl5MxHxXXWbzzTE/3wZFE7LuCf
	 21PMI/c9xRMjRZpDKLCWpxhIk55oJ1l66ZD7KqMwGsdTUG0Yr1FjbtnkZ5fHX8VI3EyM0
	 JDzSufFmw8l0SZ6KJDC3IOR0MEU08mFsE0oYF0yrHpV17PpaGX9Pn6LLHTjfCJL12awwE
	 4KkXUXJjelDpFAWchHtJ+pFXVe8/kDdhAeOQigkkmxPFGG/Wkw+A5Fr6iuv+ECvJ1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430160;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7+1CkjX+czYFcCLZPkuOu+6zhp7UZDj1XWFHS/eps00=;
	b=17zXCgaeVFxtywc34soJ+EIfuPoaErR8JOd0pRiLFAPdbPe6tV9nVqWc1IxCfFC/vs4G
	 P1U5OqK/qCJ03dseH22u+NJqQwu4zU788YCHNoWeEv0OpXekorEdmJatzgqd2FUrMdRu2
	 Y0n7S4rTPQfhOJGRa/mTJdwP0DYh7SPuleSdzUF9O8JejAs+T6e80B5eH536r/XFZXCrl
	 JTVNxUTdYTKB7wo40HNxNvCOoQOLT0FBVlRyeAeJP7YD8PcKguVhJZrPYp9KEGSoqDOE3
	 L2halZ0s8jlkicKiK8OoXmTSI8WSaru747l08Q76WEk1kc2KSPOLdg4Ii8jo4IffPHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IUqMp2xs;
	arc=none smtp.remote-ip=91.218.175.166
Received: from mta0.migadu.com (out-166.mta0.migadu.com [91.218.175.166])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39014606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39014606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IUqMp2xs
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=nZH4bJzoI9dNnwnGkv4UT168XFTuBkJ8rUMBYCNkP1M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797430157; v=1; x=1798034957;
 b=IUqMp2xsew7KC9rrXRzC6Ca8kkhO8VAOKr9fgSwfV9JoKASbDYIE3PSFfXd64kaxXTsYmR8O
 gzlD0g8dUnL7Ru5YKjp3KUrlthihwfOSBQZsYJ/ly5icriHKc6+Yjk+ETuCuLoPaghkdR+lYTTY
 oshMK8xyhmEGO4dtWJmFmtw0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id bb21bfdc6a212c5f;
	Wed, 16 Dec 2026 14:09:16 +0000
X-Mizu-Trace-ID: bb21bfdc6a212c5f
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Kees Cook <kees@kernel.org>
Cc: Usama Arif <usama.arif@linux.dev>,
	David Laight <david.laight.linux@gmail.com>,
	tglx@kernel.org,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	peterz@infradead.org,
	hpa@zytor.com,
	gustavoars@kernel.org,
	ardb@kernel.org,
	hca@linux.ibm.com,
	nathan@kernel.org,
	ndesaulniers@google.com,
	morbo@google.com,
	justinstitt@google.com,
	linux-hardening@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com,
	rkeilty@meta.com,
	atish.patra@linux.dev,
	dgreid@meta.com
Subject: Re: [PATCH v2 2/2] x86/kstack_erase: Use memset64() for large stack fills
Date: Wed, 16 Dec 2026 06:09:08 -0800
Message-ID: <20261216140909.1386508-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <202612142037.3DA1709B0@keescook>
References: 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 20:38:59 -0800 Kees Cook <kees@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 07:35:24PM +0000, David Laight wrote:
> > I've done a whole load more benchmarking since I last commented on this code.
> > In all my tests 'rep stosq' beat the code loop (even one that writes twice
> > as fast as yours) for all lengths on all the cpu I tested provided that the
> > loop count is different from the previous value.
> 
> Shouldn't the compiler be lowering this loop into a rep stosq already?

Hi Kees,

It doesn't: gcc 11 and 15 and clang 22 and 23 all leave it as a loop
of 8-byte stores (gcc 15 unrolls it by two). With clang 22,
stackleak_erase() in the unpatched kernel has:

1:      movq   $0xffffffffffff4111,(%rdx)
        add    $0x8,%rdx
        cmp    %rdi,%rdx
        jb     1b

The most a compiler does with a fill loop is call memset(), which
repeats a single byte, so it can't express this 8-byte poison. And in
the kernel memset() is REP STOSB or an unrolled loop, not REP STOSQ.

Even if a compiler did emit REP STOSQ here, it would do so for every
length, as it can't know that most of these fills are only 64-128
bytes. That is the case I measured as slower: getppid() got about 3%
slower on bare-metal Cooper Lake than with either v2 or the generic
loop. So the patch keeps the loop for short spans and calls memset64()
only above 512 bytes.

> 
> > For long lengths it is much faster if the destination is aligned.
> > This isn't really a FSRM (or FSRS) feature - since they refer to short
> > lengths and 'rep stosb' wins on Haswell.
> > 
> > (If anyone wants the test program I can send them a copy.)
> > 
> > For fast stack clearing you really do want do align the base address.
> > Either by using the same 'magic value' for the stack limit or rounding up
> > and ignoring that fact the the lowest word might not be cleared.
> > (You might manage to use a CMOV to avoid the stack limit, but you don't
> > really want a branch the might get mispredicted - costs 40 clocks....)
> 
> All of this I would really expect the compiler to notice the word-size
> assignments.
> 

The compiler can't round erase_low down to an aligned base: that writes
below the range, which is only safe because those words are already
poison (except STACK_END_MAGIC on a task's first erase). By hand it did
not help: aligning the long fills gained nothing measurable, and REP
STOSQ for every length from a 64-byte aligned base made getppid() 5.5%
slower than v2. The full numbers are in my reply to David:
https://lore.kernel.org/all/20261214154307.1884525-1-usama.arif@linux.dev/

Thanks,
Usama

> -- 
> Kees Cook
> 
