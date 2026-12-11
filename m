Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951623;
	b=dXZrBIk/RuTTqGVlkLnXx4RA3W0H3eA7CnOco/3GV5WsH74/i96fKjJ9dV84f/BuZCrx
	 NsI5/ydgnndJ2s93BbweZQigI6TZeKr6ClovxBOdjV9rMtsZXRSoX8jNxgniRVRmrcrjQ
	 /fNk7Y+298jdKZdQVClMQFOmfXZfgXM5ffy5dT3UiNbWuDKck4RZpyis1VMBsYQOibyfQ
	 NmUj8OHudBgwAgm9GpJpkXGXb7onM3yGwhpZ6kCnQttvubSy3faEAr1sRGI6srdTWPMPU
	 Q56GfdeOzJQ60GjQ0ETlGD8eEciFVgerFUB4g0iz7wVDh+3rhCkSB4c/SNJgT8wXdFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951623;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xn5G/YWnT5X5ocBWoySZO0BDkRql/nWUsF46G3GBCyo=;
	b=YCeDXeZKwLAxRbWhNfMjGC+VZ98FT1LrE/ZUYvdAQoI8KLQytEfCUzsN5b98dpIzBxxL
	 fY1XI3E849o+zDAOIg9TT4NCFNK07DDEjubn+LI8KZPWtmpquveSGUH15+IgxwnuZVTpj
	 upboGXLkst2r3N6WTvFmd+rqEWStzkTxTYm/oG5EpUDXwY8CNCw+G+LRQ5FcDAbGsw2Te
	 4MwE/E7SzjhH6noF9+3n5QaWGplS1LjWFAnvuFvQoPX+CnofKIMlLznL0VN09eGThg/HJ
	 YJfgNyBXVmzs3WRk0ATbEFZ96hAqRF+044ABCQhNr/cpy4PrczR39N21gsEZB6vJCbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eV8hmWlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347C9606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eV8hmWlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FFE71F0093B;
	Fri, 11 Dec 2026 01:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796951622;
	bh=xn5G/YWnT5X5ocBWoySZO0BDkRql/nWUsF46G3GBCyo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eV8hmWlBOFm5n08DFntRdOMjGX/sJogBRir3jjUvyjAmBHDYicMggTSRUG7J2mcbo
	 EpmhUia501LNyhjzc0VDCntaOxvsyw6FP8Oy8TuKOZeqf8J32mRJDLrxQASbyuoaO0
	 f8F2kUKoAGAQvYwLERp8M9LNbFMaW2ukYqRt8u0i03prjX/LLHX/wAqOYjL+ivYfPy
	 Op4Eg27wX0mpO1H3w6orsfpWsIJkInzSUUc8ShdY+LxZa911PbHxdxpwrhLoSdYBR1
	 kigUcmzjnF+K83Erjrd7DM6W70mV8c7tbBQwTo12ib4Tc33djfBGdqecnM5j7WKO4s
	 5DtuuVoygPd0A==
Date: Fri, 11 Dec 2026 01:13:40 +0000
From: Harry Yoo <harry@kernel.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Christoph Lameter <cl@gentwo.org>, 
	Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, Hao Li <hao.li@linux.dev>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Michal Hocko <mhocko@suse.com>, Roman Gushchin <roman.gushchin@linux.dev>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in
 kvrealloc()
Message-ID: <axtM4l7aYKZ3sLS5@minisforum>
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>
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
In-Reply-To: <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com>

On Wed, Dec 09, 2026 at 01:58:10AM +0900, Sang-Heon Jeon wrote:
> If SLAB_STORE_USER is enabled, the requested size is tracked and
> kzalloc() zeroes only the requested size.
> 
> But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> the requested size up to ksize(p), which might be non-zero even if
> __GFP_ZERO is set.
> 
> So factor out realloc_orig_size() from __do_krealloc() and use it in
> kvrealloc(). Since realloc_orig_size() returns the size of big kmalloc
> objects, remove the zero handling of orig_size as well.
> 
> Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> Suggested-by: Harry Yoo <harry@kernel.org>
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> ---

We should probably pick this up as part of PR for 7.5-rc1.
(unlike other patches that are less urgent).

Hmm, apparently my suggestion led to quite an intrusive patch to be
backported :) Sorry.

v1 looks more appropriate for backporting.

I need more thoughts on how to refactor this and improve readability,
but let's fix the bug first.

I'll review v1 of this and either pick it up or adjust :)

Thank you and sorry for the noise!

-- 
Cheers,
Harry / Hyeonggon
