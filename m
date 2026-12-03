Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310030;
	b=4qWTSZLUMhSPtZaDTxEYHH5IVX1QfLcd+Y5qVm7hx+KFGr+7tqCx3RHki0Oak1+yHlqu
	 MqvgWt09/+R7/Z3IKflAdfvoIrcleL3wy/IH+SasH0Nmlre4i93uSzDwUGqiwvkWEeavg
	 A198BevcHaHcANz+OMz66z47Zdhq6+Ng7pGTHw7F82cFTdTzUrrdpiNAY+12jUR/N0AMd
	 tNSH5er+2AEPn6V6SrrQOXWMHhcSxB6Toy3OWjKhxXT5X6XL6jlzMnEOXTLc5BP63FJ/6
	 LZCTeTDCCFrJda429cS3CYMotsLYtA1I2eTPo2l+SUJHdfS86uINTUBVEPY9IHGHDPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310030;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jRQATDvTtzT7vRg87orGDwrUhnC02dLg0/D9TYRWRwk=;
	b=czbahcP3s6PTdCahKWBgBhUF58cdehK1WkVI18UcHJaxEdp+HPXdPJNi5iyQZT5MWntM
	 cycXe+O9H0SzcBiNnpND58Xvq1ZX1Y5pnxYXv4z9nEb7XEBOHZESWnEu9a+HobjdD++02
	 aN2oJh0FyFBJdVOTQTh7lCG5aWNgDciR8cBxgxUN3tC9+Z8ZSz3y1VgEN6qpTBMCmuRHw
	 MMJH4Mo9uXOBqahYRzd4EGl3piK0xlaCwPQWGzJWI4+jFLJA5kzPOJebxJ819O78rAhsW
	 RR0V7K0P/OpBrW/L74qlneRdJwCYpimuSLxj9sPkyP0mxpWC18DQLJV+l3PYga5wG1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kHkrRMFA;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1D66606A6A4
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1D66606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kHkrRMFA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=AC/uyxytAGkOIejkJl5QnKG+bcfmt4CB6pLRoCbuB5g=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796310028; v=1; x=1796914828;
 b=kHkrRMFAb3uneyMqENa9/BER6qiiQeI83BTV80Jn+gV6Bo73dOCOqhDGvFkasXMwNsFqck3K
 Ja4IEucuhU5hMSJNZqvenWeR2pNtNquKTdaZid6EekAAD2JSg6GvhFgAgsDmz1oopPPShaWeXLP
 xFaDtZO/ayiOjn1UwN9hIvEY=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3d21167791563ecd;
	Thu, 03 Dec 2026 15:00:24 +0000
X-Mizu-Trace-ID: 3d21167791563ecd
X-Migadu-Flow: FLOW_OUT
Date: Thu, 3 Dec 2026 15:00:01 +0000
From: Hao Li <hao.li@linux.dev>
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Suren Baghdasaryan <surenb@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
	Muchun Song <muchun.song@linux.dev>, Hao Ge <hao.ge@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	"Liam R. Howlett" <liam@infradead.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, Matthew Wilcox <willy@infradead.org>, 
	linux-fsdevel@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Jiayuan Chen <jiayuan.chen@linux.dev>, netdev@vger.kernel.org, Kees Cook <kees@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Amir Goldstein <amir73il@gmail.com>, Casey Schaufler <casey@schaufler-ca.com>, 
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>, 
	"Serge E. Hallyn" <serge@hallyn.com>, linux-security-module@vger.kernel.org, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, Eric Dumazet <edumazet@kernel.org>
Subject: Re: [PATCH slab/for-next v2 10/14] fanotify: specify
 SLAB_MAY_ACCOUNT for event caches
Message-ID: <axGD5HWicb03RJ4K@fedora>
References: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-0-7c680f02a734@kernel.org>
 <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-10-7c680f02a734@kernel.org>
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
In-Reply-To: <20261125-memalloc-prof-dont-waste-slabobj-ext-metadata-v2-10-7c680f02a734@kernel.org>

On Wed, Nov 25, 2026 at 09:37:11PM +0000, Harry Yoo (Meta) wrote:
> fanotify events are allocated with GFP_KERNEL_ACCOUNT and charged to
> the memcg of the listener. Specify SLAB_MAY_ACCOUNT when the object
> may be charged to a memcg. __GFP_ACCOUNT without SLAB_MAY_ACCOUNT
> will not be allowed.
> 
> Path: fsnotify() -> fanotify_handle_event()
>   -> fanotify_alloc_event(GFP_KERNEL_ACCOUNT)
>   -> kmem_cache_alloc(fanotify_{fid,path,perm,mnt}_event_cachep)
> 
> Cc: Jan Kara <jack@suse.cz>
> Cc: Amir Goldstein <amir73il@gmail.com>
> Cc: linux-fsdevel@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
> ---
>  fs/notify/fanotify/fanotify_user.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)

Looks good to me.
Reviewed-by: Hao Li <hao.li@linux.dev>

-- 
Thanks,
Hao
