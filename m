Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612047;
	b=dZdx4x1XtUr/eqBqchSrHRuqfj14G2aaIZCl7anqXiYXPcl/LIZC9Aq2asJSmAfp1rvC
	 0wMJHwGQCFgxlkdwKUeNb6WI7/ut/Tdcllcgbf2KU53f05sSjpcKVfJ7g2yrpI8b8VHqK
	 OnsU6WANPMJQAO+lC/gMRZPBuXwlAhCTmRGKBnAtI8TKKvdhRxJCkshpx9s5MwRRb6bg2
	 tDqg4ebrn66jSaLvEsrlwniu06DdVbEBlV8+l/NS49ULYHX0wuiSagQs+OXOtaSUcU68o
	 sgG9zz/uZJ8kafg4MtafWibwOZacrPG+KP2qVIGr7wkQrIScljkKjyrw+H0aVf20okA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612047;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=21fdaDU83/3vSEvor5Tf6JRqfe2yUk+JF7aYoR30K4Q=;
	b=HFjWoqElU0pUMP2n3Z0dQ7z82FOOiEoG6HD7/YMqUgd8qkziSy3s+5CnA1W6AVZq6QIx
	 Y0S6VGmBR4Ywjs9RZV/vdaOUl8xC76KCt80s2OzjeHU9ceysjzbHDSzK0PSms4zBrxDkL
	 sdK5VdPKzf53ijxeMUyfHh19iOgx0N/Z5aBk0rN5zzF9YO0N+GiXbPwvnwx9LhRSZ86mt
	 Ta8P4SyYAjdKTP8BC6b/3HlfIpJSGK3xkc+0uHFGp+2XjTGx3ClWrIrCOccGUZvYIRWLN
	 LKyM6tE5mjV5m7wucyEV3S1rhtNFZ6XtE5r298c8DEriX3oj9vJzPN36lshu0K2brdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UaSoQ4aj;
	arc=none smtp.remote-ip=91.218.175.6
Received: from mta0.migadu.com (out-6.mta0.migadu.com [91.218.175.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CBB3606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CBB3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=UaSoQ4aj
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sWjb7EkkdO16ROCsNJOKyQwP6IcscKkG5qRWs/K7598=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612044; v=1; x=1797216844;
 b=UaSoQ4aj7vb6D+ffY233RAIWOwCKQvag51ZBu9PuRh8O+/pQI6uL7f6FK9hET9SGyjp6zTIU
 u+zQg+2dF4eC/3nrCx3FX4KPLuTBmku5UhydgCcbXCg9ZyCBrHwOpC+o8BbSmUxJYNWzx/ho4mO
 5336Dkt7A4D9dNOCen0UuWTE=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 145f92f92f3ed35c;
	Mon, 07 Dec 2026 02:54:04 +0000
X-Mizu-Trace-ID: 145f92f92f3ed35c
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 10:54:01 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: Uladzislau Rezki <urezki@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axYfyZUwZaZFgukJ@fedora>
References: <20261201173727.90526-1-urezki@gmail.com>
 <aw-CGePR8R5CkNA9@fedora>
 <axVwNK7amCufumCq@milan>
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
In-Reply-To: <axVwNK7amCufumCq@milan>

On 12/06/26 at 03:24pm, Uladzislau Rezki wrote:
> On Wed, Dec 02, 2026 at 10:31:47AM +0800, Baoquan He wrote:
> > On 12/01/26 at 06:37pm, Uladzislau Rezki (Sony) wrote:
> > > vmalloc() is not allowed to be invoked from the NMI,
> > > hard-irq and softirq contexts because doing so may
> > > deadlock on internal locks.
> > > 
> > > Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
> > > on BH disabled context") replaced the deprecated in_interrupt()
> > > macro with explicit in_nmi() and in_hardirq() checks, but
> > > unintentionally dropped the softirq context check.
> > > 
> > > Example:
> > > 
> > > <snip>
> > > vzalloc() in a task
> > >  spin_lock(&vn->busy.lock)
> > >   <------ Hard irq
> > >    irq_exit()
> > >     process softirq on the same CPU
> > >      vmalloc()
> > >       spin_lock(&vn->busy.lock)
> > >        spins forever
> > > <snip>
> > > 
> > > Restore the original context restriction including BH-disabled
> > > task context.
> > > 
> > > Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
> > > invalid callers are reported without triggering a BUG.
> > > 
> > > Cc: David Hildenbrand (Arm) <david@kernel.org>
> > > Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
> > > Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > > ---
> > >  mm/vmalloc.c | 7 ++++++-
> > >  1 file changed, 6 insertions(+), 1 deletion(-)
> > > 
> > > diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> > > index a4c22c569b1d..fe5bdb4fde52 100644
> > > --- a/mm/vmalloc.c
> > > +++ b/mm/vmalloc.c
> > > @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
> > >  	struct vm_struct *area;
> > >  	unsigned long requested_size = size;
> > >  
> > > -	BUG_ON(in_nmi() || in_hardirq());
> > > +	/*
> > > +	 * Reject interrupt contexts, including BH-disabled task context.
> > > +	 */
> > > +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> > > +		return NULL;
> > 
> > 
> > Do we need bail out for irqs_disabled() case? I saw kvmalloc() made
> > this:
> > commit 693c2e04e3f1 ("mm: kvmalloc: Bail if called with soft or hard IRQs disabled")
> > 
> We can't just bail out if irq_disabled() because we will break the
> Linux boot. There is a vmalloc() call during the boot where IRQs are
> disabled.

Ah, I didn't realize that part. Anyway, the gap is tiny.

> 
> This patch restores the original behaviour with one exception it does
> not stop the kernel.

Yeah, it makes sense to me. Thanks.
