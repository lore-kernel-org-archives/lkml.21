Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934151;
	b=zOaHibCgfVeNLBXf/aQHPzolUjNWlZuSgm8PKnrFkfeFBFG92vN0haupD+JG1F5FIi3+
	 12dI6PiD+jDwY31WRCW0pHOwPm9+zNI4v8GBqvtvaHpWAdcuw6hrx6XpHLC10txdMBrYm
	 trZIAKv5BwMsseOWrWxalddA00ykApszC6pS54xqpjinWlCOG9kxCX/XuAe97ZvksdDH1
	 9FaaVSN3bo8Ovh5JGdd1TXhwg/M1+lkwOpJlcdk0mZSGRh9JNxyiDl/VHzSfQhWnKcKzy
	 AkT47NmKLD6Ffp8+k/EsWNlCsYRd8mecz8sAwQYWqMnqvzdIzU+aLxWuD2O38+dpZDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934151;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=APBXFebgZmoBfiJJgo5bzIab7ycJKOCqhg0TObdmLYg=;
	b=t9VzMcrT21Dn5USbEjvlYpLRv7f25uveCZHGqrBMVbJqsziUyB2zVDwSqamGUYoY69QU
	 vwj2mK5t0ywSX1pazh+4OCBz09UVsPHOlXruUd6BW6yGsZw7IB7AdXkestpa/jDjQkBos
	 DRtoAUdVGMFxTLxl7cKwYVj/hUkZ9ZM3X3f17jbGq0TgSYshmHVfM1ubVI+FgXR2vuSMx
	 dT2vDD6+upWW+6yC+SMo8MCracuxdAt0sOVsBDMI70s4vnqAmk8uWEWgRJB/uuh9rD40b
	 qiKYydb8HXzR76qZ4E9PfVu+A8tauldEwlhmFegt/VbvM/+f31qcDcJBrgC+wBmWUNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NPaFY1Aj;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F05EE606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F05EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NPaFY1Aj
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EF8C81476;
	Thu, 10 Dec 2026 12:22:26 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7480D3F632;
	Thu, 10 Dec 2026 12:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796934149; bh=7Y/x2Bff1YwMMWA9PLivOoqvaVWRO1jSEQMbKruCmjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NPaFY1AjGmkBVMQQWuFrVNHeTE0h2X2qwgD7f+/lzEUMXHaM5+Pzf/Lu4ikSxTCGe
	 9NATmYY35A9RGj531juVBQsHTbHq1GEmc8P7otKNmzVzoQtRU5ASxL+im5EhNQJac2
	 lj8GtsXUWeOPEHVouhv7oFHt0ECrx6OhJvUPNP5c=
Date: Thu, 10 Dec 2026 20:22:25 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	Carl Worth <carl@os.amperecomputing.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH 0/2] arm64: mm: Fix a TLBI operand and a TTBR1 write in
 the KPTI nG rewrite
Message-ID: <axsKAb_DzqUgaeOm@e129823.arm.com>
References: <20261203132517.428942-1-fuad.tabba@linux.dev>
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
In-Reply-To: <20261203132517.428942-1-fuad.tabba@linux.dev>

Reviewed-by: Yeoreum Yun <yeoreum.yun@arm.com>

> Hi folks,
> 
> This series fixes a TLBI operand and a TTBR1_EL1 write in
> idmap_kpti_install_ng_mappings(). Both came up while I was working on
> the ISB fix to the same code [1].
> 
> The first masks the TLBI operand in kpti_map_pgtbl(). Its upper bits
> hold a wrong TTL hint on 4K and 16K kernels, which can leave kernel
> mappings global. I couldn't find a CPU with FEAT_TTL that requires
> KPTI, so hitting this takes kpti=on. The Falkor workaround in
> tramp_map_kernel has the same unmasked operand. I left it alone, as
> AFAICT the CPUs with that erratum predate FEAT_TTL.
> 
> The second converts the temporary pgd's address before writing it to
> TTBR1_EL1, which changes the value only for tables above 2^48 on a
> 52-bit PA kernel.
> 
> Both bugs were introduced by commit 47546a1912fc4 ("arm64: mm: install
> KPTI nG mappings with MMU enabled"). I left out the Fixes: tags, as I
> don't think either is worth a backport.
> 
> Tested on QEMU (4K, and 64K with 52-bit PA) and on FVP, with "nokaslr
> kpti=on". The second bug reproduces on QEMU with RAM placed at 2^48.
> Without the patch the boot hangs, and with it the kernel boots. I
> couldn't reproduce the first, as QEMU ignores the TTL hint and on FVP
> the patch doesn't change which mappings end up global.
> 
> Based on Linux 7.4-rc1 (6628e7d4c6b25; also applies to arm64
> for-next/fixes a7e632493acf3).
> 
> Cheers,
> /fuad
> 
> [1] https://lore.kernel.org/all/20261120121638.194154-1-fuad.tabba@linux.dev/
> 
> Fuad Tabba (2):
>   arm64: mm: Mask the TLBI operand in kpti_map_pgtbl()
>   arm64: mm: Convert the temporary KPTI pgd address for TTBR1_EL1
> 
>  arch/arm64/mm/proc.S | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> -- 
> 2.47.3
> 

-- 
Sincerely,
Yeoreum Yun
