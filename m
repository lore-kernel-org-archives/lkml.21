Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287694;
	b=Wl9KVX6AI2h4aUQ1CpLWDJx28tD7QhIob+sq2so+4qnt8pqWkHVO49aMGAJwlKNB16Lb
	 oz8ZV4SmH+YU7xI0e+PG6Em1hXXV9zgDyANIatXFcdmmz8A8Ei96Cgrie81174mR53sO1
	 ndX2gsCyR1E/Yfow722DB8fNBw7orO387A0alL3FnAO2UAxKF3jIBOuVFyJj9FWgpxNP3
	 NLZ4HyZYKbGj1OuhzHPaGcNfeRYTuHx7ouJ3Uz78QdhK9up8z3G+l4yYsEVshixEWoLq+
	 t3keQMsfwLiVx1GS6/Uqyw+VYweVuELEivNMS1iI5bDSNtRedB7mdO0CV15PII9Oeow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287694;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=/VdQA5ZCPzM2VAHaov0tHzb61O//bJB/7cS8PQNdxhU=;
	b=vwDa1PwfRMjHubQS1e2+Pb3rvlVnu6nOyo+JJSP0dkEBgp8ZR6dmTtoJ6mBseUwwMOYf
	 m02k5mxdICTRwHiPNReTL8ALf+M22TgJPzid4ykMIvsaaH0rsf0rUVaMQHF+dLPoB9yrl
	 f6WkBrP6VyiKfJTd0Irv0fMgISmzQajy87OoOC//wqxEdmUUi022wnNT8aF0eBqa6isQ6
	 ZLIpaJgFFp1R3j1114Ki65HYvz3s/kr79IusZrY6ZyDlHP4IzzEyNLE8hryAdQrohOicS
	 sJWEK5Tm0EscSEa64gYWitiYvHTsn03s5Gs6gS+qfGcjyLVlfJuFkgNqJy9LhoTuEWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OplU1G3G;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F3B606A324
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F3B606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OplU1G3G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=/VdQA5ZCPzM2VAHaov0tHzb61O//bJB/7cS8PQNdxhU=; b=OplU1G3GhsxD3XLV5/vSPJe2Cb
	vvgzCZ+BQCI9XgKig1qXNuvByIKxqCglF89S/vS5gBUE+elDz6zyqOFMs7t9Zl9UU2FiZaJZ9jN2z
	FxJoL/WQosGa2z7fZ/ZQepB1UyZVj36KJvh+Pl+jeAzFVTBh85KUcNIX4cZOvihezC+TbblKZgaUl
	f2DLthW2iuAYoOvyJDfzFKMiEPP9A3jWfJcEeCy4H7uokZDYI0O+4qGvbWSYfSZbur/JB609vli7m
	xd6yWIQYiw//WDsrz40fqAVM8vTA0uURnK8gkiNwbfJ4BXSFaxBZfWVT1F4r9ppdXNK3svJPOui4B
	Gh/woFmA==;
Received: from [38.23.173.19] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdEdA-000000094LI-0Xsc;
	Mon, 14 Dec 2026 22:34:52 +0000
Date: Mon, 14 Dec 2026 17:34:48 -0500
From: "Liam R. Howlett" <liam@infradead.org>
To: Sang-Heon Jeon <ekffu200098@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Baoquan He <baoquan.he@linux.dev>, David Hildenbrand <david@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Frank van der Linden <fvdl@google.com>, 
	Jiri Bohac <jbohac@suse.cz>, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Vlastimil Babka <vbabka@kernel.org>
Subject: Re: [PATCH 1/2] mm/cma: fix wrong reserved CMA size in log message
Message-ID: <nfaw35qd6zjnk7defy664ecr5avjpyznoxy6vccacmjvb2vb7r@l6jc32bpdg32>
References: <20261214174009.95841-1-ekffu200098@gmail.com>
 <20261214174009.95841-2-ekffu200098@gmail.com>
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
In-Reply-To: <20261214174009.95841-2-ekffu200098@gmail.com>

On 26/12/15 02:39AM, Sang-Heon Jeon wrote:
> cma_declare_contiguous_nid() prints the requested size, but the
> reserved area is rounded up to CMA_MIN_ALIGNMENT_BYTES.
> 
> For example, cma=128M on arm64 with 64K pages prints "Reserved 128 MiB"
> but reserves 512 MiB.
> 
> So print the size of the reserved area instead of the requested size.
> 
> Fixes: c009da4258f9 ("mm, cma: support multiple contiguous ranges, if requested")
> Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>

Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>

> ---
>  mm/cma.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/cma.c b/mm/cma.c
> index de35cfc02340..a380df91417b 100644
> --- a/mm/cma.c
> +++ b/mm/cma.c
> @@ -678,8 +678,8 @@ int __init cma_declare_contiguous_nid(phys_addr_t base,
>  		pr_err("Failed to reserve %ld MiB\n",
>  				(unsigned long)size / SZ_1M);
>  	else
> -		pr_info("Reserved %ld MiB at %pa\n",
> -				(unsigned long)size / SZ_1M, &base);
> +		pr_info("Reserved %lu MiB at %pa\n",
> +			cma_get_size(*res_cma) / SZ_1M, &base);
>  
>  	return ret;
>  }
> -- 
> 2.53.0
> 
