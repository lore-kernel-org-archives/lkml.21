Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884990;
	b=UdWCyB7TKraymERG/TA1rmjDrnCsNzoMNfZr0sQlA5vDYHFbB7L9O+audo0o5t8KJwlq
	 B13zz9vcC8yIr+1eFdfcuzVi4myHnp0xpid3s43ONN0otcp7tztYYGnyrsMMMhQZ6ign0
	 +miA+Q2D3bmHv4imM8YhYsvrtC0fQP4Xtf+Pl3/LIkAq7a7AbGYKjcXnEcuVQrxzY4RpI
	 4gVb/9hiPV0Ttj4kw/CvsZROU8D+qEBp4R15BT8nGa5dRXwJkdKVxjJ8gF8UfHZxwXtX0
	 2i8CZ7b5f3FN4AkBexOo1NoAmCV2UquxniOnDRIM+b5CfwmXXgAEhsj6FFs2j+QTNFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884990;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=g/7D6+qa7OWWYU1C9M30/D+zSNoD5ZH7INC8X9/VE1A=;
	b=1h5/L91WjqUyd+7ILqSEBHGV1hMAPAHtIBNbfmITZonc+KL1CE2kO8+lZEl5YJZEq5cL
	 GK+CSsDx/61AXaOK6dTuYhFiHVPNDf/IU7a+wVaaFsZBjSZ6HHuthBXDzh6flQhjl25tC
	 s7aRstrF4oG5+i/1vjIlipZvo0F9tJqQpocUKoCm4Ifsb2PTOufJ+kejCkGCP4YF1S1I0
	 +wWVb+YgK0I4f4W7tRKd+gg+A0piZ8XerTuxpWZLyWhYqU7kC3p0OZgsZWOm9KIfK7vQq
	 hbCASerK6WZAHRDMZ2tGliP1x9XjlH1PYcO+g71aWW7Eet4WML3JrgpXDP3uIWgZ43Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U5FPqGRI;
	arc=none smtp.remote-ip=91.218.175.10
Received: from mta0.migadu.com (out-10.mta0.migadu.com [91.218.175.10])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB1EA606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB1EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=U5FPqGRI
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fWoJQ2TuUd4QSaAiAqWSJnkHdq3fzqCgNymO5TrYKHE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796884987; v=1; x=1797489787;
 b=U5FPqGRI+83JPrWFRUzOqxpv3btCZGcQw+F+xUfxvCoGjUHw6OTcJKzY2+H+Ue0lmM0rpL0C
 lBnUQTu4CXkh+tOvLVhrdjtDuX+b+7nNudXjXM7Ek6SdzX+QRYzPAKFtaWnqujOLt/TO+cnYefQ
 OVjGFbA3soMynbKtxfvjt/fo=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7768a47fc19edb8f;
	Thu, 10 Dec 2026 06:43:07 +0000
X-Mizu-Trace-ID: 7768a47fc19edb8f
X-Migadu-Flow: FLOW_OUT
Date: Thu, 10 Dec 2026 06:42:51 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Alexei Starovoitov <ast@kernel.org>, kernel-team@meta.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/slab: do not check the cpuset if !allow_spin in
 get_from_any_partial()
Message-ID: <axpJa_FxsGwO-9Gk@fedora>
References: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>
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
In-Reply-To: <20261208-cpuset-nolock-fix-v1-1-673f4c4d1e2f@kernel.org>

On Tue, Dec 08, 2026 at 10:36:35PM +0000, Harry Yoo (Meta) wrote:
> kmalloc_nolock() allocations may acquire a spinlock (callback_lock)
> when checking whether a NUMA node is allowed in the cpuset:
> 
>   kmalloc_nolock()
>   -> ___slab_alloc()
>   -> get_from_any_partial()
>   -> cpuset_zone_allowed()
>   -> cpuset_current_node_allowed()
>   -> spin_lock_irqsave(&callback_lock, flags)
> 
> Calling kmalloc_nolock() in the critical section protected by
> callback_lock produces a lockdep warning:
> 
>   WARNING: possible recursive locking detected
>   bash/125 is trying to acquire lock:
>   (callback_lock){....}-{3:3}, at: cpuset_current_node_allowed+0x8b/0x1c0
> 
>   but task is already holding lock:
>   (callback_lock){....}-{3:3}, at: arch_rethook_trampoline+0x0/0x60
>   [...]
>   Call Trace:
>    _raw_spin_lock_irqsave+0x3f/0x70
>    cpuset_current_node_allowed+0x8b/0x1c0
>    ___slab_alloc+0x334/0x750
> 
> Fix this by not calling cpuset_zone_allowed() in get_from_any_partial()
> when spinning is not allowed. kmalloc_nolock() is mostly called by BPF
> and it does not have much to do with the task like interrupt handlers.
> 
> While at it, restructure the loop to avoid complicating the if
> condition further.
> 
> kmalloc_nolock() can now take partial slabs from nodes outside the
> cpuset of the current task.
> 
> Link: https://lore.kernel.org/linux-mm/aw7BfOwVJ0ghUIHT@minisforum
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Link: https://sashiko.dev/#/bug/linux-8c5a158f-912b-470d-aec0-8abe8a5d329d
> Fixes: af92793e52c3 ("slab: Introduce kmalloc_nolock() and kfree_nolock().")
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  mm/slub.c | 37 ++++++++++++++++++++-----------------
>  1 file changed, 20 insertions(+), 17 deletions(-)
> 

Looks good to me.

Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
