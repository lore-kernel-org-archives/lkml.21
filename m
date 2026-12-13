Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797158204;
	b=x7BZ2U2Zudm/zvT2pVFBiskfOHdF07Ea5Us4Knl10/N7gUQUh0gsHChQcNs1qd5sHc2l
	 Sv1zqkcg7b8BDvZQpX1PgiYAMyjtCSD5+p08xjTrcrQJWZI8FGLOJFLlpMSVOObCejQrv
	 cmEiPrxgb3unXkwO0APX/YdUJWxw4ENNa3PSrjc3UlGEqksqrt0vJRdf5LTfI12fyTNTm
	 ceSblnJLCpiJfeDXGTN+QJDrj5HdmFuRjgCaASqTIeZgrvGmDM0ksCIFg1y/nlWJJKkfO
	 WLvPLXH2wcQkNShRM23WQlGrrLhKZPIKJqeFdeLKNdaEV30UEXwK7uaNSDCQBOLhRpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797158204;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=OfSOelIpIaKnpPC41U6JVtEzB7I5j+AA+4WzfkGek0I=;
	b=XBrowgy7fVYBb3gUYLxuFYhZLtBNpVU0Q/0KYRoWXPAlrfPaJCnl58bf0lPFXbxLUw5s
	 /y8QzUl3wbwC+GNiAVsBQ49o1XB1NcslQDx6BBKYFkGR3eQ4f4uFZ8PWZDqbNvfhrz9eT
	 q3RO3haWazU5GqhK5lqGjqqoY6OzmKDrwOqzMLrqapR/OEgdz9Hr+iHIty7mi0093UJ6p
	 RWnwS+VYpWaeE//3v6urC9eWB7LwYeynNmtir/XxglLv9IFp3jWIc9O3erx3lgjVa5B6R
	 1PVQloTBOespbYt0fcdZZFEcsVE7BCs0kum9pXwbnwBwtO69CYfBud1xW4Ur7gTqJrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8qRlir2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEC1606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8qRlir2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3D081F00936;
	Sun, 13 Dec 2026 10:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797158204;
	bh=OfSOelIpIaKnpPC41U6JVtEzB7I5j+AA+4WzfkGek0I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e8qRlir2wSvc4PqzQw0eG9qQHM037nuBYRbhu7HtLn/XF7OPwPo0Jlin5v9cQewqJ
	 VNOH/E9gPoObpsLjGzVJnF4Ya1wV2HHC5QZSiW5kbeWlIUmmkxAGusoKKmbQIOt7gh
	 NAXBOA6OB1G3Yml8UI4G1wz6AM+E0zvt4KyxQo1nu7942KCLBCMwL7Ebj2rK/DLsjc
	 AyVMzs4mgEmo05OIcztn9mKSyiv2dUrKKagsBVkDTrX7tjDbLJfrChbd3VppeyLpyc
	 SZ0RCQ34gatI6RxIklSnUD0a6Ixb/YYy1hbWinFbNEaZF6+0t/TXQYqO58rRSPOfri
	 ST1khN0km0BCA==
Date: Sun, 13 Dec 2026 12:36:35 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>,
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>,
	Stefano Stabellini <sstabellini@kernel.org>,
	xen-devel@lists.xenproject.org,
	Peter Zijlstra <peterz@infradead.org>,
	Christoph Hellwig <hch@lst.de>, kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
Message-ID: <ax51M7DlxnRt7hMh@kernel.org>
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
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
In-Reply-To: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>

On Thu, Dec 10, 2026 at 11:38:10PM -0500, Chris Down wrote:
> apply_to_page_range() lets a driver write user PTEs directly without any
> of the checks which vmf_insert_pfn() and friends do. Drivers should
> absolutely not be (ab)using it.
> 
> Unexporting it needs longer term discussion about what to do with i915,
> gntdev, and privcmd, but for now let's make sure the tumour cannot grow
> any further in the interim.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> ---
>  mm/memory.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/memory.c b/mm/memory.c
> index 7a0ed3a9ed2d..9abcc4e3a06a 100644
> --- a/mm/memory.c
> +++ b/mm/memory.c
> @@ -3740,7 +3740,7 @@ int apply_to_page_range(struct mm_struct *mm, unsigned long addr,
>  {
>  	return __apply_to_page_range(mm, addr, size, fn, data, true);
>  }
> -EXPORT_SYMBOL_GPL(apply_to_page_range);
> +EXPORT_SYMBOL_FOR_MODULES(apply_to_page_range, "i915,xen-gntdev,xen-privcmd");
>  
>  /*
>   * Scan a region of virtual memory, calling a provided function on
> 
> base-commit: 5c05274b2f45e48d714ffe012533f104d3d67d5f
> -- 
> 2.56.1
> 

-- 
Sincerely yours,
Mike.
