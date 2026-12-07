Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612391;
	b=aGQEa0BC94h/t+fG8jECP7gNuOUajVcjo/A/uFGwtc3sPTisN4/a/OERbgbIXe2Y0K37
	 CyS0MgS/s18cMnroNZV+b4N8gf9fl6zwSQiYOAioSFEfCCy4WKmyCgXpCnexYcb3q0HWo
	 Si4jV3hcy+CP8plEcgmVhsr6Z80LH8Yi8WsKoKtdXC7lJmc/s5u+37XNRSwaLygDeU53m
	 bZkWCspvl/wgX0EcUaeaudvsBjOLXlNKwDpmj4DCn/qqPoUznbk820I5CSqnHpDj3lkGs
	 0wvQPLvcCMkGy2LjRA1RI1L+NTFUwZyVnlnYGc3XbgN+aBIiqdTYxloKUCZQBQFN1Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612391;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8uTyne5cD0APF49OrAbpD0iaTb/xbft7Up7Hb6sRxlA=;
	b=FelVLipG8txefpKSLkyXaj1ZN+OHgQ9G6mU90VeHq8JNhk5JI0xy7igMuPbmF7gac1oU
	 hDHHowZrc94rktV/upMQ3AiR7YQQ7MCnvyj20hlOuTo+XPqt0bvqAOCzHtZaV/erX8906
	 PwgvcnzlIxllbP7jKFR9RkPC561ROhi5Owsyt/8VQ4KzY/pnhEC6zkGGTwp0O0qN0z7iQ
	 2OTJDscZmL9BQ3QU6NKufR++XNi84dEUbVrj/1u/Og3nEOwRIGoanVF58/7Y8rEa1B7q1
	 GXNQUddKxVOy4rbh017kbWcdQvApP1Y93JXYXZv7SBX9mJh2CMbHy5zoNfMGClLYVsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZsbjUKay;
	arc=none smtp.remote-ip=91.218.175.52
Received: from mta0.migadu.com (out-52.mta0.migadu.com [91.218.175.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E03606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E03606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZsbjUKay
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=cx4d8cglzYqrNJkQ28XEyDWKSxLW3YWCBeda5dckeOY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796612388; v=1; x=1797217188;
 b=ZsbjUKay9fEUejrp2DiOGtqqlAPOT7m+dB5r13/XlaT2ASp/pGH/S7BUgKTkB1/ATLnavI7H
 pj0XHiRCd5+thhvNomSTSIeC5LqE1W33ba+zswuaxby5gOGOt3W7agqsehNxmmgmrtHVcpB8BoJ
 TcqUuc8bfq5Ct3d8M+EQLG0o=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id 3b274e4dd79d956d;
	Mon, 07 Dec 2026 02:59:48 +0000
X-Mizu-Trace-ID: 3b274e4dd79d956d
X-Migadu-Flow: FLOW_OUT
Date: Mon, 7 Dec 2026 10:59:38 +0800
From: Baoquan He <baoquan.he@linux.dev>
To: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Cc: linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>,
	LKML <linux-kernel@vger.kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: Re: [PATCH v2] mm/vmalloc: Bail out if in softirq context
Message-ID: <axYhGg6Op8nFoO9q@fedora>
References: <20261201173727.90526-1-urezki@gmail.com>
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
In-Reply-To: <20261201173727.90526-1-urezki@gmail.com>

On 12/01/26 at 06:37pm, Uladzislau Rezki (Sony) wrote:
> vmalloc() is not allowed to be invoked from the NMI,
> hard-irq and softirq contexts because doing so may
> deadlock on internal locks.
> 
> Commit 04aa71da5f35 ("mm/vmalloc: do not trigger BUG()
> on BH disabled context") replaced the deprecated in_interrupt()
> macro with explicit in_nmi() and in_hardirq() checks, but
> unintentionally dropped the softirq context check.
> 
> Example:
> 
> <snip>
> vzalloc() in a task
>  spin_lock(&vn->busy.lock)
>   <------ Hard irq
>    irq_exit()
>     process softirq on the same CPU
>      vmalloc()
>       spin_lock(&vn->busy.lock)
>        spins forever
> <snip>
> 
> Restore the original context restriction including BH-disabled
> task context.
> 
> Use WARN_ON_ONCE() and return NULL instead of BUG_ON(), so
> invalid callers are reported without triggering a BUG.
> 
> Cc: David Hildenbrand (Arm) <david@kernel.org>
> Fixes: 04aa71da5f35 ("mm/vmalloc: do not trigger BUG() on BH disabled context")
> Signed-off-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> ---
>  mm/vmalloc.c | 7 ++++++-
>  1 file changed, 6 insertions(+), 1 deletion(-)

Reviewed-by: Baoquan He <baoquan.he@linux.dev>

> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index a4c22c569b1d..fe5bdb4fde52 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -3258,7 +3258,12 @@ struct vm_struct *__get_vm_area_node(unsigned long size,
>  	struct vm_struct *area;
>  	unsigned long requested_size = size;
>  
> -	BUG_ON(in_nmi() || in_hardirq());
> +	/*
> +	 * Reject interrupt contexts, including BH-disabled task context.
> +	 */
> +	if (WARN_ON_ONCE(in_nmi() || in_hardirq() || softirq_count()))
> +		return NULL;
> +
>  	size = ALIGN(size, 1ul << shift);
>  	if (unlikely(!size))
>  		return NULL;
> -- 
> 2.47.3
> 
