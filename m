Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005983;
	b=ZpKg9EMGyVVwPk1nQ/3PBB+22U+2KR0EssK6GpfOs6GeegwVJru5Hkq4rLmJUD4UIGvT
	 xy/fOHxDUToZaxi403888il24m4RsPWyRvnLU0yaaVnSxx+zNO7tPfqqYsu4Im7CCkKEX
	 fBtM2bPBzTRdlcfv1noWAwp3q6dj5F03v02ZPhlE/NpyfohmIigaVW2YVmIvyugo8Ofk8
	 4gbgaXjEBBY1cJwQVprlE1w73uzxY2pUJwbFzmAOEQSUOfWSGoThxBjNykxkgn4X4WDWa
	 t03mP9ISd3feEfdR+M0g91OYEvfY1QQfyAG6Cvc75sFXUzfA0sG9gpEdXfEBMX9QkPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005983;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=CBdhRUhxl/WmcBHOhByUNRFNeCWiByHIWaMxXy4PvOE=;
	b=WZBOSnr5H+PxLY0ouWkMSXBmuFlyqd5/0NwIqUb9/5R8KrQEiSrjCHBCZU06gHoc2olS
	 u1OSoBpIEBiR1OgAjGedWy9lIGul4rumdRb6cePvVLQGorihu8Dg8bdHbET7vNfl2J7pm
	 wCGcJPWaebvl7lroaF7vakbSslJfJTWlXapRzwrnkKDaZQVPccLJh22mcmV2cXtGhsVBL
	 oNO7ZwhSexgGuUFO6Nc2+yhJsd7V6Vr30TIRNB/sZQXS6wXf5wGXZ0G+cX+KZHdzYSXuT
	 exKnI3D5CY11HXZRaFFYa8w86owS4KVw6WGjjomdFyfKWucNZnPo4mqBFEnlpEQweQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0C1Wj6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974E5606A69A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0C1Wj6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2458F1F0157D;
	Fri, 11 Dec 2026 16:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005983;
	bh=CBdhRUhxl/WmcBHOhByUNRFNeCWiByHIWaMxXy4PvOE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I0C1Wj6D84w3mS8T4lTithBYRlCHAySD/F898FlabqbwtD06kOzbfdrNwTZUGvATI
	 8DmPUbCqqtveQiIbDO5K0mfZXukdhZ/ZYpCYEKc/kykCHY/jrVmP1Shuv1pI00KpRR
	 nX1dVNo1f4Tv1qY/H0hOcf8Ilr7EftS7A5uo1ro4dqEnYBzwaIfHeXMERvQR5lZTYz
	 frgUVlYtppiVIf/dh++1qKirWVjgCYFuuxk7DHFtbu7V5DrtLLRPsIlS0kL6AFCq/+
	 Est7bM4zAQDK+YKuNRGHbS4TkAVGeTL5ISZmV8Cx1CTsbFLDOgvbYb8+9PwFTgkdCc
	 1zTpVsFmVoSsQ==
Date: Fri, 11 Dec 2026 16:19:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	liam@infradead.org, surenb@google.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, akpm@linux-foundation.org
Subject: Re: [PATCH v3 04/10] mm/madvise: factor the cold and pageout folio
 split
Message-ID: <axwhkXy68Op_xdnw@gremlin>
References: <20261210031403.3567263-1-gourry@gourry.net>
 <20261210031403.3567263-5-gourry@gourry.net>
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
In-Reply-To: <20261210031403.3567263-5-gourry@gourry.net>

On Wed, Dec 09, 2026 at 10:13:57PM -0500, Gregory Price (Meta) wrote:
> Both the huge-PMD and PTE paths of madvise_lru_pmd_entry() split a folio
> they hold locked and referenced, then drop the lock and the reference,
> with the same three calls open-coded at each site.
>
> Move that sequence into madvise_lru_split_folio(), which returns the
> result of split_folio().
>
> No functional change intended.
>
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Couple comments below, more so explorative, LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/madvise.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
>
> diff --git a/mm/madvise.c b/mm/madvise.c
> index e15d241f646f..bc3ff71c9f5e 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -430,6 +430,16 @@ static bool madvise_lru_folio_is_filtered(struct folio *folio,
>  	       (pageout_anon_only && !folio_test_anon(folio));
>  }
>
> +/* Split a locked and referenced folio, then drop the lock and reference. */

Being nitty, maybe say 'try to split...' and describe the return value?

> +static int madvise_lru_split_folio(struct folio *folio)
> +{
> +	int err = split_folio(folio);
> +
> +	folio_unlock(folio);
> +	folio_put(folio);
> +	return err;
> +}
> +
>  static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  		unsigned long end, struct mm_walk *walk)
>  {
> @@ -478,16 +488,11 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  			goto huge_unlock;
>
>  		if (next - addr != HPAGE_PMD_SIZE) {
> -			int err;
> -
>  			if (!folio_trylock(folio))
>  				goto huge_unlock;
>  			folio_get(folio);
>  			spin_unlock(ptl);
> -			err = split_folio(folio);
> -			folio_unlock(folio);
> -			folio_put(folio);
> -			if (!err)
> +			if (!madvise_lru_split_folio(folio))
>  				goto regular_folio;
>  			return 0;

Kinda weird semantics (already existing, not your fault) of error = return 0 :)
but I guess this is best-effort?

>  		}
> @@ -559,9 +564,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  				lazy_mmu_mode_disable();
>  				pte_unmap_unlock(start_pte, ptl);
>  				start_pte = NULL;
> -				err = split_folio(folio);
> -				folio_unlock(folio);
> -				folio_put(folio);
> +				err = madvise_lru_split_folio(folio);
>  				start_pte = pte =
>  					pte_offset_map_lock(mm, pmd, addr, &ptl);
>  				if (!start_pte)
> --
> 2.56.1
>

--
Cheers, Lorenzo
