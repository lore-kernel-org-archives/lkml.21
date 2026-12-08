Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796705019;
	b=HUXwBPMURQEAQ54tRbIpUkAHFEv5wP6JMJBVKLFbGUYXwDv/stzwviDKVkBW5mXuEHCW
	 heNCYmq6TKkfLeh0O+Xha/ggzEBkaoN/ms5XM6iR9SSiqAAUwc6pK7XHzJovvLcfuX5G9
	 RwrLUUMWEj1YMC/vtN9NBDqU4HKTBzzFojkBH7BGGc10/yx468UuE73B2UmLTZi/DxYWE
	 f8oEt554riToOdlbOPo9YiWfUEzDhK2XqyUAC5u0xwGPhpGgtlt1ln2llPxmtnth3A2SX
	 zPhyqxA+WqWmike403cXCu30d6XBPZ5i1SUgo6JnyzuKiIVxJnR6ITexyNnIGs25ODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796705019;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zLYzv9H+wKUhT5G1EwwLupxGNqOobXUhoUEZF/FvwTk=;
	b=WFGJzoC99jBQu/mVK2JgAvzwZ0jac93Jqxy4sAOiJSyMx4mnn2xtnnBLLpoeHm63Hdxn
	 9p2GcVFq3PUNvRIx9JqaBt95zBSp240Ny4Rr4Xzz5BO/1zS1mvn6a2SFlVRgvWRPIIn7u
	 w2MGWmrVfagSBdCZviRE7i/cubLp5vBrGzBJfGPV8jgblfmUQ2/QrSsF+up1jJlu50xF1
	 unXYy0GHyh4jV22hYqvuRzTLrx88tei3LMFPPZD77ryLWrRLt3J2DF0SdlqfycSy5Ubu5
	 UR2XXwZXh5CVSp0y6iri2mP/OLGuGCeahy8+yzktv6Sb752tE1tlpuLNR+koLh9GdBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AOkYlAbT;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3B07606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AOkYlAbT
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 51C9B1476;
	Mon,  7 Dec 2026 20:43:34 -0800 (PST)
Received: from localhost (a085714.arm.com [10.164.19.28])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 583C13F7B4;
	Mon,  7 Dec 2026 20:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796705017; bh=8P3v/BAQlydIF/78Xv0ZJKFNxEues32vv6t26eTOr+8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=AOkYlAbTrdkPTQI5y9vgf0mxjBYtzo1hw+bgXCTGEBKWtTzdQKHsTAX9mNPdCvs3D
	 6PAg5wRb02TFnYuhoxQ80L1Oz2eNxCylU10gi6F4wVH7sewjjJUaS40eftXobr5vFR
	 Bpj6s+wNMggqePJYWdBP8x9C7hwGPMXvsAyukVG0=
Date: Tue, 8 Dec 2026 10:13:33 +0530
From: Anshuman Khandual <anshuman.khandual@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Ryan Roberts <ryan.roberts@arm.com>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, Vladimir Murzin <vladimir.murzin@arm.com>, 
	Carl Worth <carl@os.amperecomputing.com>, Linu Cherian <linu.cherian@arm.com>, 
	Yeoreum Yun <yeoreum.yun@arm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH 1/2] arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
Message-ID: <ml5zhp7s6ilqx47bpyzo65jirqdc5rfhpnhl7anaukew2eomiy@ljsro7fmwitd>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
 <20261203132517.428942-2-fuad.tabba@linux.dev>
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
In-Reply-To: <20261203132517.428942-2-fuad.tabba@linux.dev>

On Thu, Dec 03, 2026 at 01:25:16PM +0000, Fuad Tabba wrote:
> kpti_map_pgtbl(), added by commit 47546a1912fc4 ("arm64: mm: install
> KPTI nG mappings with MMU enabled"), maps each page-table page at a
> fixed address near the top of the address space, after invalidating the
> address with TLBI VAAE1.
> 
> The operand is the address shifted right by 12, so its upper bits end
> up in the TTL field as a hint for a 64K level 3 entry. On a 4K or 16K
> kernel the hint is wrong, and a CPU with FEAT_TTL isn't required to
> invalidate the old translation. idmap_kpti_install_ng_mappings() can
> then read the previous table through it instead of the next one, whose
> mappings stay global with KPTI enabled.
> 
> Mask the operand down to VA[55:12], matching __TLBI_VADDR().
> 
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
> ---
>  arch/arm64/mm/proc.S | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/arch/arm64/mm/proc.S b/arch/arm64/mm/proc.S
> index 12aacc74f7647..e122622838ff3 100644
> --- a/arch/arm64/mm/proc.S
> +++ b/arch/arm64/mm/proc.S
> @@ -252,7 +252,7 @@ SYM_FUNC_ALIAS(__pi_idmap_cpu_replace_ttbr1, idmap_cpu_replace_ttbr1)
>  	str	xzr, [temp_pte, #8 * (\level + 2)]	// break before make
>  	dsb	nshst
>  	add	pte, temp_pte, #PAGE_SIZE * (\level + 2)
> -	lsr	pte, pte, #12
> +	ubfx	pte, pte, #12, #44

Might be better to add an inline comment here explaining how
the VA bits get extracted for TLBI operation in non-TTL mode.
Because significance of these magic numbers 12 and 44 might
not be obvious to someone reading these assembly code later.

	ubfx    pte, pte, #12, #44       // VA[55:12], TTL = 0

>  	tlbi	vaae1, pte
>  	dsb	nsh
>  	isb
> -- 
> 2.47.3
> 

Otherwise LGTM.

Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>
