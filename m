Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706441;
	b=T9xifhJBzD4HL/H1khQQV1k3req1IQcAcqM9bg/JwkCxW/wb3KqqJP3x1f1w+l3WFGAa
	 X+Bk1kkAYD1eUOpkehmPJSy0XKY2TBYdLVEQUizqiOYGVuaUCl3HIazN3S2fe/fyvPQ5K
	 NnTEqzW+/MzXBixg/sU+ChYE6Ubzf9RnwoZKTPvG/NNROGSF/PWvHV2Rftgn6mfXm8KkD
	 kH9yxzocy/7EJ0+EEezkqTZ7S84/+PZhVDnhPcFeIfiLr8mD510WGkKJfYhw7OLiexkJd
	 V11hNnjlcuBzD42jn37yOltN5onI7IZpyfHeN83+a48J5Wzu8+PqaLwg7GNTSq0fhUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706441;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=gJZP14Vh4BkaeUWKLSyeOG18seoZPNtnjSCCXnHIO4E=;
	b=EZOHYeL3sGrMEgvhXx/gJcnJcEI+oBLwPjxUVTD8xWlJDR399HLYREziLvwooG2P7+Mq
	 NI8yFU4uXkDlJ49psqXdVODn4co+/HVNTyRy6w6DtAfJRu005MDS159QprG+FElTc3krC
	 IacP5AuQOYpxZqLJkl7YLSu2e93txYBSDFy0E2t7Dn9DFJzCfs0YQ6SUtw9uELqqiYy9K
	 wlahVy6QMHMRzRydy2xrW9ZJuas8dJIUnPnDHZhal18u5aQyvk7dCEUegpkl2XLx6EG7V
	 fOZO/6xZxETZD/60CaUzM1X2GdzXJ2bKauL1PXkjzjKfLVya8XI4Yxgp3MWyYnVm2Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rsej35AX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B8E07606A682
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8E07606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Rsej35AX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2930C1476;
	Mon,  7 Dec 2026 21:07:17 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2D20E3F7B4;
	Mon,  7 Dec 2026 21:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796706439; bh=xDVT6H90lUM2X6Q/rBLkonG7iOPqmcSDdZUVzzcQpDs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Rsej35AXLSL+6eF98j/a7goB9cQ7Aq2kP0eGmrTGnV6T1BLhOX6y6JuCmBVKkKfZY
	 dlTcfAcvieuR9qa4UlmgW0C4Yph7YIFru/naCsHk3T38zKOH/AgAr0f0DPluRnALPR
	 UAkvcsZ9Z8X3m9/Nt9ucZqk9qC4bFM716mcOIwAQ=
Date: Tue, 8 Dec 2026 10:37:16 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vladimir Murzin <vladimir.murzin@arm.com>, 
	Carl Worth <carl@os.amperecomputing.com>, Linu Cherian <linu.cherian@arm.com>, 
	Yeoreum Yun <yeoreum.yun@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH 2/2] arm64: mm: Convert the temporary KPTI pgd address
 for TTBR1_EL1
Message-ID: <wimyq52syc52syzvbj3fzwy4fbrhief7xmkpvziv7pjxkdhkx5@szujdgjjhe3w>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
 <20261203132517.428942-3-fuad.tabba@linux.dev>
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
In-Reply-To: <20261203132517.428942-3-fuad.tabba@linux.dev>

On Thu, Dec 03, 2026 at 01:25:17PM +0000, Fuad Tabba wrote:
> Since commit 47546a1912fc4 ("arm64: mm: install KPTI nG mappings with
> MMU enabled"), idmap_kpti_install_ng_mappings() writes the address of
> the temporary pgd to TTBR1_EL1 without the phys_to_ttbr conversion. For
> a pgd above 2^48 with CONFIG_ARM64_PA_BITS_52, the CPU walks from the
> wrong table and the boot hangs.
> 
> The kernel image is kept below 2^48, but this pgd comes from the page
> allocator. Systems aren't known to have RAM that high.
> 
> Use load_ttbr1, which does the conversion.
> 
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/mm/proc.S | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
> index e122622838ff3..5b95489152a78 100644
> --- a/arch/arm64/mm/proc.S
> +++ b/arch/arm64/mm/proc.S
> @@ -313,9 +313,7 @@ SYM_TYPED_FUNC_START(idmap_kpti_install_ng_mappings)
>  
>  	/* Switch to the temporary page tables on this CPU only */
>  	__idmap_cpu_set_reserved_ttbr1 x8, x9
> -	offset_ttbr1 temp_pgd_phys, x8
> -	msr	ttbr1_el1, temp_pgd_phys
> -	isb
> +	load_ttbr1 temp_pgd_phys, x8, x9
>  
>  	mov	temp_pte, x5
>  	mov_q	pte_flags, KPTI_NG_PTE_FLAGS
> -- 
> 2.47.3
> 

Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>
