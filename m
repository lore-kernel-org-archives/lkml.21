Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004025;
	b=OXtqGvf0gVXpYz32E5ytrCd2k1AcHh5BkX68SXWmWY32zV9unV4WMdDCUjC31B5ienSq
	 M31O/nW0rcBpi3VG1yw/WgvP+p+wR8tghRJn3BrS1+a+WPoN1YudmEX5QILB1HcR3ZUzI
	 RWDwCG2Nl9U04/OPWTVRTvJMa7t+6yE5lx3YUw/WJbD0eKyMuYHxvKgSuz+syf+UNvr3V
	 zxnUuyjiYzfZhjmlIWkpyGiamJFGH2NCZSiJYxr32uqZmpjweV2rdVmQgzGoNu7OmQc0W
	 iD169Y0Qr/UxZgqiRghGgnwaDq9QjQMCFpiVbBpbPV9v1+iDOhIbF9fPmYBcvkLw73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004025;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VZvWAvois8CBUgIVcamX2ZHNA+v2R02waCBAlFNS8Mg=;
	b=LrzSmML2WGvcIHXNoKTOgAFo6cTAfkMPgJfRRON/X/PGtQvnSTCsNFaks/rfpx0K2lBs
	 yy8NDiQ4tzYTRMrR7TdPwdnQOk+Hkqru0eB3ijauM3T7VhoEzPbSdu0YwcyKaNwQd38lm
	 uiD0k4oKDlaa3QVVxnhITCr1nelbc7BGIbbuPYBP4V3Akg25TLxHq83EH68OGhCOCtEG0
	 LFjf3cNT2uLcpofUC7WnOMERlD6G82pdrDlmrw9qkZR586nYkXP79VYD1IpzpIiJtnEVc
	 wZv66Jws1xPg9No0eeY0PDy4uZwl5pcILKklF/xwdPS6wjTgsi+9E7yKQ5dvNPvL4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq+FN4kQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EF22606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:47:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nq+FN4kQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D864E1F01569;
	Fri, 11 Dec 2026 15:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797004025;
	bh=VZvWAvois8CBUgIVcamX2ZHNA+v2R02waCBAlFNS8Mg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Nq+FN4kQrKeIiyZZaQ+rwlEZ8lS5i3wZRhmw2NFlz4+AgzNSb7LNfPaZciTbumo7h
	 l5zwmAdcP73J/g1Q1OpWLuRI+8Vt463rBVnNDpnbAx/i8MLz9aiq6vxS30qQvdDMcu
	 etumsi1XqhymLhkj5GR0Pnt29KsX6Ly6dSdQTiLCIa6uGGHpKCun1CQh7xADFKVfp/
	 PfrFLW0kAYJH1UK8X8DujK50i/dql/QbuI9Dh0HjLlAXL5+qwsA9+gORmoOrsdBT1a
	 s7sLvvqq5sWu3qa/RNtuRix43WRXI3Y0cNbcHVlII9Uit68/H/UIzvvE7mrcvE3HPt
	 yRIlkqeHb3yTQ==
Date: Fri, 11 Dec 2026 15:46:55 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, "Liam R. Howlett (Google)" <liam@infradead.org>, 
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	Jani Nikula <jani.nikula@linux.intel.com>, Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
	Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin <tursulin@ursulin.net>, 
	intel-gfx@lists.freedesktop.org, Juergen Gross <jgross@suse.com>, 
	Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org, 
	Peter Zijlstra <peterz@infradead.org>, Christoph Hellwig <hch@lst.de>, kernel-team@meta.com
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
Message-ID: <axwa6R82B4-xK9wZ@gremlin>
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

Nice, thanks!

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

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
Cheers, Lorenzo
