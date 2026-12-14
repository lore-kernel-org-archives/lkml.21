Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287730;
	b=mrTdf/W+llUSpK7RRfDjTcwc8L0gHFrFopRYdXaafztumAGX24erAb8UAZe0hlb9fFto
	 edoe50u2zFWPP0chhx8aM/JDvZP9hRp213RgVtALWBWiRq1y5ivRiN8w8Se1INE6u5cjI
	 jvzMinXw6HwwXUruokWdQcEJR7SfoeCmGnfcdmZ1Rt08FKF64piJqUz0aTPKp6HoTykYg
	 WTNcFZ2HhC4O0gNzIJQS2dOBEqjMm8EJFPJjE2TOIWROk4SqS02dWz/hwgNSnuqQ/HjxM
	 VNKub7WyFwY/k2ZBiDUtjwpuw/hMeo4Sw1XbJCt3IGllDU4DK46w91H/BaghgMhlG7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287730;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GKv/GuUTUHJGesynyWd13l6FZCRq80KgP/8chA+f1j0=;
	b=4qtwtR9Lf1xbzALJ3jXesEBQSAWvUFh5U9q0vy/Ty5dEAKmPCcMkijGpeRXZAuKQYXTG
	 avt16GNFuBd5KHNIlzHhhL7fNu2TxmbhrsqbzK3DIS4eDSct/0QWPeSRqxAJ23SOTGDkE
	 N05cW9HP4IUwG+/r3Hj0ljMhAvkoablUwz3awRA0O4iYJsT+BiqD2ib8+vXaP8PrO98Cp
	 2vzvgufPxtudp+3tFSOc+e4INEavIjtQvxZP0eIFsDDxnakJH4Ubb9KpczPYk2Ubi4F/c
	 8ALG2J9efAiPIompMITV0GhI1Qpz5zc4SUiLU6GSWNHWJek6aK7cGC92+4b9mXqONrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iXI3o9iL;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A449606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:35:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A449606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iXI3o9iL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=GKv/GuUTUHJGesynyWd13l6FZCRq80KgP/8chA+f1j0=; b=iXI3o9iLaausrSD+B0FtqlQ3Rw
	H0yhvlm8TPkJPWGwU/0Nt5kYg47bhDMRI9kGZWlFQ0KP4My9DOhBb3PB8sfkEXgLfiz+B9+/SQWHi
	MN0s6UrZpWKPipmwInv/L1cezzV4sfs2FXNW2N083+EaUe5ZZVi855T2VPD0uGVU2DlFMdMTVYcMn
	TbXHN7DKDXPpOm7ZcfH4kR5ROsS6LZFZl1o9sfLeeFRpRne27Ezhvb1RcKyZBPV1Vb+os6Bb5txxf
	pnDg8ufJljfrwJgIQjgwo8IwDLs5r0Opncmq+SuXoangYBl+jF6eiiaT1nK1UwoQeRCWYS1cBbJPw
	9g6rS7ZQ==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEdk-000000094YS-44dv;
	Mon, 14 Dec 2026 22:35:29 +0000
Date: Mon, 14 Dec 2026 17:35:26 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Baoquan He <baoquan.he@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Frank van der Linden <fvdl@google.com>, 
	Jiri Bohac <jbohac@suse.cz>, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Vlastimil Babka <vbabka@kernel.org>
Subject: Re: [PATCH 2/2] crash: fix wrong reserved CMA size in log message
Message-ID: <s7gizxnhnemalm6oam7ymm6nmwavjmykceq6v76mjg32dvtqbx@gl4ychxpujrv>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-3-ekffu200098@gmail.com>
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
In-Reply-To: <20261214174009.95841-3-ekffu200098@gmail.com>

On 26/12/15 02:39AM, Sang-Heon Jeon wrote:
> reserve_crashkernel_cma() prints the requested size, but the reserved
> area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
> 
> For example, crashkernel=128M,cma on arm64 with 64K pages prints
> "crashkernel CMA reserved: 128 MB in 1 ranges" but reserves 512 MB.
> 
> So print the size of the reserved area instead of the requested size.
> 
> Fixes: ab475510e042 ("kdump: implement reserve_crashkernel_cma")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

This just for a backport?

I think this conflicts on mm-new?

> ---
>  kernel/crash_reserve.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/crash_reserve.c b/kernel/crash_reserve.c
> index eee37a11380c..84b8d31cfc55 100644
> --- a/kernel/crash_reserve.c
> +++ b/kernel/crash_reserve.c
> @@ -500,7 +500,7 @@ void __init reserve_crashkernel_cma(unsigned long long cma_size)
>  			crashk_cma_ranges[crashk_cma_cnt].start +
>  			cma_get_size(res) - 1;
>  		++crashk_cma_cnt;
> -		reserved_size += request_size;
> +		reserved_size += cma_get_size(res);
>  	}
>  
>  	if (cma_size > reserved_size)
> -- 
> 2.53.0
> 
