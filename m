Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007617;
	b=MwxsJVzOAL2BGUTUMRbRBluNTZu51WFVAm35k9b3A3NLMCzfrT5X4s9N3HgwqG41JWtH
	 Ezr9TE0ioZRBUqZyVjzU4nB6AlvpkYnsiuPr90Tuj2Qkz9cZLVWeTc3RCfJNyT4U0gmY8
	 1Zh3QtefVNOYtzGnx0KUzhJ9iWURzlZ0F0LfoMiHMcMSASIpATNWGnD6RTI1epkdPpsYf
	 24OsPxHXAAJXz168K/lj3+h8+Q9tTtuQ8mgpdVnrcw0+2Ty3SfGJ63Np6Bv514yo3gNMq
	 I/eTgyFhNXxAWMQpdqjXdmTrISm2UysXRhfsv2j1pUFZ0CV4wbGOaOjMQWOq6PCpxQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007617;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=rGrf+Ane1ZziRqpuRvy2azATWve2H3YMMtyILhmr26w=;
	b=4Xvz47xKkC5epdBCOzVWTaa1nH0I2sSjx6eqTohXkynwD+RxTKvMUp/G4Ao7ignKHAzm
	 BJf2RuueIDT5GslB0ZiZqtRaY0n5as2u1Xb2w5p2hSDg06ShXhyjYu59kAXRp+PsA8LVl
	 bxHXADm8hCX2FEfP0tQFjA/Gghx4AI9I4CcAZnPMFjlJqkWt6mr1FA4nlgYIWZsX6PqAS
	 1Zfee2XkCAkGHxS1B2uMglgcZ1jScLThJ+WD33GbYhV+ye2Wrno1fKiKW8vpKq5tLWR7b
	 SmjmX6jZUjmHf05+a7bflC3YuU86fH9TeVT3wpGWDuczDRAZW0KZXw/q8c2eHRFCmbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6d5koB9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AB4606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6d5koB9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252311F01563;
	Fri, 11 Dec 2026 16:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007616;
	bh=rGrf+Ane1ZziRqpuRvy2azATWve2H3YMMtyILhmr26w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z6d5koB9nOoilXJ1sYPIS+2Z6jgfJPWPG+d4k5Toh5vgwC6jCHnaw+85+olYYc27P
	 ET/YZvD5pWQPOrNz4miYPXbr3HQsAIZ2LMv47li5X6b+WgWukHzDx82AEFfrp47VKs
	 7+NDVTRrFe9PajCqUBlhZLxfNaPt6vuntDdzcR2Qsb8d2s0XB2X+jYIlkzQrg8gLLk
	 HhPV2FBCrnTMsfoS+xq+5Rj+OEmYaNGrqALhYj26m4ATuqYX0wj2qFumZIrwhpJD1q
	 5G7vsU9Gsopp68idCtd90mQoGzx21JC5F17cfEoqtZRcgA7vUKb6LmJ0VQ/xttAo/Y
	 v14sFEg8PPr8w==
Date: Fri, 11 Dec 2026 16:46:54 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Christoph Lameter <cl@gentwo.org>, 
	Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH 3/3] mm/slub: copy only the requested size in kvrealloc()
Message-ID: <axwlNCzYz4JnTyQ6@thinkstation>
References: <20261201165256.1286791-1-ekffu200098@gmail.com>
 <20261201165256.1286791-4-ekffu200098@gmail.com>
 <axvmBRqFQdi6CKmu@minisforum>
 <CABFDxMHqJp+0=iGGhuNg6ZqoOw8o_HOt2f8oX1mGExCjv6=FrQ@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABFDxMHqJp+0=iGGhuNg6ZqoOw8o_HOt2f8oX1mGExCjv6=FrQ@mail.gmail.com>

On Fri, Dec 11, 2026 at 11:18:23PM +0900, Sang-Heon Jeon wrote:
> 2026년 12월 11일 (금) 오후 9:23, Harry Yoo <harry@kernel.org>님이 작성:
> > diff --git a/mm/slub.c b/mm/slub.c
> > index 947cdc1f6b4f..7f37bb7464e5 100644
> > --- a/mm/slub.c
> > +++ b/mm/slub.c
> > @@ -7305,11 +7305,12 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
> >                         return NULL;
> >
> >                 if (!ZERO_OR_NULL_PTR(p)) {
> > -                       struct slab *slab = virt_to_slab(p);
> > +                       struct page *page = virt_to_page(p);
> > +                       struct slab *slab = page_slab(page);

claude flagged this will silently break in v6.18 as it applies cleanly
but page_slab() doesn't return NULL on v6.18.

So I kept it as:

                if (!ZERO_OR_NULL_PTR(p)) {
                        struct page *page = virt_to_page(p);
                        struct slab *slab = virt_to_slab(p);
                        size_t old_size;

                        if (!slab)
                                old_size = page_size(page);
                        else
                                old_size = get_orig_size(slab->slab_cache, (void *)p);

However backporting it to v6.12 would still need more care. Ugh :)

> Looks okay to me as well. I'll address it and send another v2 patch
> which only includes this single patch.

Since it is pretty tight I am queueing it to slab/for-next now.
I'll post the adjusted patch, please take another look to make sure
it's correct.

Again thank you for fixing this, Sang-Heon!

-- 
Cheers,
Harry / Hyeonggon
