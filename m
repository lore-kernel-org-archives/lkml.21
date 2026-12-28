Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445872;
	b=WxnDTu4N8YoFdVHgohoGK0z9aXijLJtzLuBc217Gk4zVb1tSN8mAn8Wz0QaHO3WWKeq4
	 mYel2gvMjQDDZiWECPPuuPOQlcknFd443CTF934dhq++xVIUFrypWIQi0ecIxM57MSd7t
	 1plLM0Lpx9xA6scipFmhxc6ppLFx2E+f7n32Sgiv458qV71EXz2n4TMQVgsSWSoZk+rZM
	 UA+nXUALwKmIT/PYyUghuEXMvUlPHpFEIgVQCXiqF9WE3mV6Q00KbRkFtJij8no7R56ob
	 TFz5s2nwKxa7BXQBQHm+aVr6TbqtkPbtsCr1LqWIL3QfDfe/ghu5YHJhnk9AUm0gIFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445872;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:
	 In-Reply-To:References:X-Mailer:Mime-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z+pSPpICpG6TaTAuo+y0gtQZ2hM5jrs3hy4qHJ3yuXw=;
	b=eqEv39yP5FUZ79sDVtLQTM5nvDdMpRMzyIT+EdxLmwM6lNGZ+7sZkiz5Lp8A8e4VnQDZ
	 iL/UxFxb8xtE3l2ebV4IRdQ8JiOBjyG/yYIZDeDGMXy1QNLisgDsfNDkfKxeE6uFb8jWj
	 5Nc/JK9Ch+yaeNTmwvvFBKqkBIoPOLt2/Tdh/N00clPZTPo3KrfJxrhiUMqN79rHDqpiE
	 PB4gI/46MXZvcHXreV+JOTP6XGPpHs4RsEhsjY2s+5mlWb3m6ZHNSSVX6pklxsYBanMHM
	 eTa7S1ztAUbHKWqhH/CDwl/hu1xSAuMdr1sGLcTAfyRhVIfVVAQ67ptI0CGugo2oi+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aRLECges;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48506606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:17:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=aRLECges
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870721F000D9;
	Mon, 28 Dec 2026 08:17:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798445871;
	bh=Z+pSPpICpG6TaTAuo+y0gtQZ2hM5jrs3hy4qHJ3yuXw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=aRLECgesBiGtUZV/v20i9B7o4mjsNsdZEaAMrBtvuCPlqjqYfKfNvfTpYu6K89SBA
	 s0fyUU2t6F01Pjd77pzHkhuii3QipHPM1AvDr8A+ncs8ukXX6ZX8FMm1M1o1btKaeT
	 WN9UQoImES4vb+ZypVMadu0Gv80m60HP0lWItGds=
Date: Mon, 28 Dec 2026 00:17:51 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Ding Feng <dingf3ng@gmail.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>, Wandun Chen <chenwandun1@gmail.com>,
 liam@infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 vbabka@kernel.org, jannh@google.com, pfalcato@suse.de
Subject: Re: [PATCH] mm/mlock: skip __mm_populate() for MLOCK_ONFAULT
Message-Id: <20261228001751.8475955375cf7c3254e44738@linux-foundation.org>
In-Reply-To: <20261219133352.42019-1-dingf3ng@gmail.com>
References: <20260722125133.543441-1-chenwandun1@gmail.com>
	<amC9AO3YoSnKewkp@lucifer>
	<20261219133352.42019-1-dingf3ng@gmail.com>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, 19 Dec 2026 21:33:52 +0800 Ding Feng <dingf3ng@gmail.com> wrote:

> This patch also fixes a user-visible bug, which may answer Lorenzo's
> question of why we should care. We found it with a verification tool we
> are building, which checks a syscall's code against its man page, and
> then confirmed it on a running kernel.
> 
> populate_vma_page_range() returns early only when the VMA has
> VM_LOCKONFAULT. mlock_fixup() sets neither VM_LOCKED nor VM_LOCKONFAULT
> on a VMA that vma_supports_mlock() rejects (hugetlb, DAX, droppable, the
> gate VMA). On those VMAs __mm_populate() faults in the whole range,
> although the caller asked for MLOCK_ONFAULT.
> 
> On a 2 MiB MAP_HUGETLB mapping, the same on v7.4-rc7 and on 6.12:
> 
> - mlock2(MLOCK_ONFAULT) with one free huge page returns 0 and faults the
>   page in: HugePages_Free goes from 1 to 0, and mincore() reports all
>   512 base pages resident. On an anonymous mapping the same call leaves
>   every page non-resident.
> 
> - With an empty pool (the mapping made with MAP_NORESERVE),
>   mlock2(MLOCK_ONFAULT) fails with ENOMEM, though it has nothing to
>   fault in.
> 
> - mlockall(MCL_CURRENT | MCL_ONFAULT) also faults the huge page in.
> 
> The patch tests the flags of the call rather than those of the VMA, so
> it skips __mm_populate() on these VMAs as well. I have not tested the
> patch itself.

I scanned the open source world and found one possible hit:

: : This is more than an unnecessary VMA walk.  A reproduced hugetlb case
: : shows mlock2(MLOCK_ONFAULT) faulting in a hugepage, or returning ENOMEM
: : when the pool is empty.
: : 
: : QEMU's opt-in mem-lock=on-fault mode runs mlockall() after guest RAM is
: : mapped.  With lazy hugetlb backing, it may populate guest RAM early,
: : increasing startup time and consuming hugepages before the guest needs
: : them.  I found no reported QEMU failure from this, but the code path
: : is real.  OVS and Seastar normally call mlockall() before creating
: : their hugepage mappings, so I found no corresponding case there.

I scanned google3,android&chromium (which is a staggering amount of
code) and found 5 hits.  tl;dr this change will benefit a small number
of things, but the effect will be small.

: * Android System Service Framework (PinnerService)
:   - File: /frameworks/base/services/core/java/com/android/server/
:     PinnerService.java
:   - Impact: Optimizes lazy file locking (MLOCK_ONFAULT) used to keep
:     critical boot APKs and UI frameworks pinned in RAM.
:   - Estimate: Low. Bypasses redundant VMA looping during system boot
:     and app pinning. Saves negligible CPU cycles, but marginally
:     cleans up kernel execution paths during boot-up.
: 
: * Android Low Memory Killer Daemon (lmkd)
:   - File: /system/memory/lmkd/lmkd.cpp
:   - Impact: Streamlines memory-locking routines where mlockall() is
:     called with MCL_ONFAULT to prevent daemon eviction.
:   - Estimate: Minimal. Daemon initialization happens once at startup.
:     Eliminating the redundant population pass saves a one-time fraction
:     of a millisecond, with no runtime performance impact.
: 
: * Android Virtualization Framework & crosvm (Virtual Machine Monitor)
:   - File: /src/sys/unix/vmm.rs (in crosvm)
:   - Impact: Improves guest memory initialization paths when running
:     VMs with locked guest memory via MLOCK_ONFAULT.
:   - Estimate: Low-to-Medium. Reduces host mmap_lock hold times during
:     VM creation. Helps prevent lock contention spikes on systems
:     spinning up multiple microVMs concurrently.
: 
: * On-Device Machine Learning & AI Runtimes
:   - Impact: Optimizes model loading paths where large model weights
:     are mapped with MLOCK_ONFAULT to load them lazily.
:   - Estimate: Low. Saves a minor amount of CPU overhead when mapping
:     gigabyte-sized model allocations. The actual model file loading
:     and page-faulting paths remain unchanged.
: 
: * Sandboxed Container & Virtualization Runtimes
:   - Impact: Reduces mmap_lock read-lock hold times during lightweight
:     VM initialization.
:   - Estimate: Low. Shaves off redundant system-call overhead during
:     initial setup. Prevents potential minor latency outliers on hosts
:     experiencing heavy concurrent container/sandbox spawns.

