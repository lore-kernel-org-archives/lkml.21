Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853064;
	b=kGYRs0Ft8uspZO3O693Nt16Al+Dp8gKwpkHrnOiZcIHUFYLQeKeiE0ta593knFvEMUXY
	 b9w9jDQ57SkkZSEX+TU85aJ2J9TIAyq+gkY9TWDmhd29rzuud66naRb6r+lL0GJsBXYT3
	 8+EASvGP9n86sXE1kq6e51f11q+QeFDILO3uwjZXc3LXPRS0Mtlo0NYp7X73ueNhI4M7I
	 tv5M1QShPSsKjWg6hoNQmptwM3spQZH0N9wnJTSbrV92zUxaJ5nkTQ6ZABFiL+bvT1DXx
	 NVt/cm15qmI9LYwlil3KTYY0iANItuK2C92ElA4XBpMEt4CQz8VcUb/NfGcwdG4SQpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853064;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=r3+6KJvUFJcTdnSPU8R7e+TnDDvOWFHWu+cM8zcHM6s=;
	b=Ny1PQCPXFsceNfaLcphCARCrADs6ljMbXemiW1WVliPkF2oWqJLT3Iq5XE07w4EWLxY+
	 Yq/oAKcRyv5VqGa/Sn+wd7QUzZnTD6c4MDUwwIZvTuzgWZ1dxC31XvCUMAybjc2ogwAlO
	 vdOm9yw/4d0PXhprOa3I98taF5t6+ZPUzt0DdDpEiUYxuZlnc58dEimIUo9862zRy+cUB
	 DXdCCCxzlWODJC2+qltjuR/pyGesm1xpMHvjKgzQ3ArD2gHQ6xe9WMn11HclsZA82WW15
	 9KYZ/Xn4MJ2WsBALeOGqxBdhddiYamhjviruQkhbCYMtdO2JFCSRnO6Us7k0ki0rr3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oAFSq8CE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AF638606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:37:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF638606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oAFSq8CE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ED1271576;
	Mon, 21 Dec 2026 03:37:39 -0800 (PST)
Received: from raptor (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8946A3F85F;
	Mon, 21 Dec 2026 03:37:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797853062; bh=MHYdLsI1c1VzxFYTAK+5HZ0DNavkGH3RgveeSWVclhM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=oAFSq8CEDQg86u4ymP5KMvHzdbHM/LvRWTfjeKDp9mqHIxgihgb+b2y3uvEqlADSp
	 Ip85zIRwrhOz5CwA9J041yMa25IwH+NyKtfqL2R+4ZWS8anQCzsx/cMLhodulvmwY1
	 Q3vZa90ODJF0e/++hfl6LvZIV3swBkB8wgp37aDk=
Date: Mon, 21 Dec 2026 11:37:37 +0000
From: Alexandru Elisei <alexandru.elisei@arm.com>
To: pavee.zheng@gmail.com
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Alistair Popple <apopple@nvidia.com>,
	Balbir Singh <balbirs@nvidia.com>,
	Byungchul Park <byungchul@sk.com>,
	Gregory Price <gourry@gourry.net>,
	Joshua Hahn <joshua.hahnjy@gmail.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/migrate_device: skip migration when dst is compound
 and src is not
Message-ID: <aykPgdxMDR4lCsHL@raptor>
References: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>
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
In-Reply-To: <20261217-patch-fix-mm-migrate-device-compound-mismatch-v1-1-c1782910e1e7@gmail.com>

Hi,

On Thu, Dec 17, 2026 at 10:32:28PM +0800, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> When __migrate_device_pages() sees a destination entry with
> MIGRATE_PFN_COMPOUND set and a source entry without it, it clears
> MIGRATE_PFN_MIGRATE to abort migration of that entry, but does not
> jump to the next label.
> 
> Execution therefore falls through to folio_migrate_mapping() and
> folio_migrate_flags() with an order-0 source folio and a compound
> destination folio. With CONFIG_MEMCG and CONFIG_DEBUG_VM enabled,
> mem_cgroup_migrate() triggers
> VM_BUG_ON_FOLIO(folio_nr_pages(old) != folio_nr_pages(new), new).

That looks to be the case to me.

> Otherwise, folio_migrate_mapping() copies the anonymous mapping to the
> compound destination without accounting MTHP_STAT_NR_ANON and
> mem_cgroup_migrate() moves the single-page charge onto the compound
> destination while clearing the source folio's memcg_data. Because
> MIGRATE_PFN_MIGRATE was cleared, __migrate_device_finalize() then frees
> the destination folio (uncharging a full compound folio and decrementing
> MTHP_STAT_NR_ANON) and restores the source folio with its memcg_data
> cleared.
> 
> This mismatch can be reached in nouveau_dmem_migrate_to_ram(), which
> caches order = folio_order(sfolio) before calling migrate_vma_setup().
> If a concurrent partial madvise(MADV_DONTNEED) splits the device-private
> PMD after do_huge_pmd_device_private() drops the PMD lock,
> migrate_vma_setup() splits the source folio and populates an order-0
> src entry without MIGRATE_PFN_COMPOUND, while
> nouveau_dmem_migrate_to_ram() still allocates a compound destination
> folio and sets MIGRATE_PFN_COMPOUND on dst[0].
> 
> Jump to next after clearing MIGRATE_PFN_MIGRATE so the mismatched entry
> is skipped (with nr already 1) and __migrate_device_finalize() cleanly
> unlocks and puts the untouched destination folio while restoring the
> source folio.
> 
> Fixes: a30b48bf1b24 ("mm/migrate_device: implement THP migration of zone device pages")
> Cc: stable@vger.kernel.org
> Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
> ---
> This analysis and patch draft were prepared with the assistance of an AI
> coding assistant.
> 
> Compile-tested on arm64 (Debian GCC 12.2.0, defconfig with
> CONFIG_ZONE_DEVICE=y, CONFIG_DEVICE_PRIVATE=y,
> CONFIG_TRANSPARENT_HUGEPAGE=y, CONFIG_MEMCG=y, and CONFIG_DEBUG_VM=y)
> via "make W=1 mm/migrate_device.o" (0 errors, 0 warnings), and checked
> with scripts/checkpatch.pl --strict. A full kernel build and
> runtime/GPU/HMM testing were not performed.
> ---
>  mm/migrate_device.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/mm/migrate_device.c b/mm/migrate_device.c
> index b4660eeb975a..8b6396b666ec 100644
> --- a/mm/migrate_device.c
> +++ b/mm/migrate_device.c
> @@ -1223,6 +1223,7 @@ static void __migrate_device_pages(unsigned long *src_pfns,
>  				(dst_pfns[i] & MIGRATE_PFN_COMPOUND) &&
>  				!(src_pfns[i] & MIGRATE_PFN_COMPOUND)) {
>  				src_pfns[i] &= ~MIGRATE_PFN_MIGRATE;
> +				goto next;

This is definitely a logic error, because a source pfn without
MIGRATE_PFN_MIGRATE communicates to the caller that the pfn wasn't
migrated, yet the code migrates the mapping and the folio flags to the
destination.

I think we should skip nr = folio_nr_pages(newfolio) instead though, and
mark all the source pfns up to i+nr as not migrated. Can't put my finger on
exactly what will blow up, but it feels wrong to migrate __to__ the tail
pages of a compound page, but skip the head page.

Any thoughts here?

Thanks,
Alex
