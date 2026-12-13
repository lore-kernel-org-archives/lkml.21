Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156502;
	b=rB49jjfd0ULelyx38R4YqD3Sr+EQgdmsx3OwuCL9Zq+DqPeXI8UAnUE/X8yZvowK8wbi
	 ENTWtYdxULPosrMa/k0NP9whCqeDkhgtkyenDaoUCCXb0jk8f7eYvNWl/irTpyH5BfH8a
	 IM/4bYJBr4HEvr44d7xT2p+1sra2ohS8oxbbCwXyc+YXFrXf9iJ3xf+ItGdyg/GkeKSGu
	 1Qg3TNW+7RPmlvchvfffE8w6ttCum/SyzbMcy/4pzwIbQXy6pKSGmB30zARYnzPCtFQ1r
	 l+GfE+b7s6/3P0pyaGiW2CrWDV0t+0ffz6T60sX7A8G/yikHi52fvPZYQG2SgWHxdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Omp9+6JkH6W77fvGGjuxHmK6T5aEpDcQPdTlHRccNZo=;
	b=OYTluLgcuHBMWKWewGg8shuNwYGWCGLKgE3UW55rr4HAnh0riSD5q/rysKkS872ES+U4
	 OR+5dcA5Sy/hQd9gXGJG2Qd8uMjG6ajB1fr7EzyZ2qCOflakMq3jcTCa4NproaaEjARpu
	 yNqQRKOJXyt+aLpKb+OX/0hxYWa/pVis+V6r1WmYTNbhAtu6g+3coeJAedxcxH/seJ8Lp
	 Ge2N+YGwqF5K+/J3+CjO5wOTNkiSmxkXtnv2jTGj1eUKI1q5NvAT9dTCNpZXgCgktoa5K
	 PzyYCAgFfBIfnoL6jDyiJCwKppHjR1q725KIw4AtOnCuasSZCB0CqmYNmyoKqFZONQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K1wPgjUY;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2527606A334
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2527606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K1wPgjUY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797156497; x=1828692497;
  h=date:from:to:cc:subject:message-id;
  bh=Omp9+6JkH6W77fvGGjuxHmK6T5aEpDcQPdTlHRccNZo=;
  b=K1wPgjUYTAForBYsnQdqgOpb+FeYIXP0u653WH52war+1SJs09C3109M
   Y54Bj/2GYM7+DPiQ0gjDi5GakQewqLdR12IW7Ieu/qNfyI2qTNDqT7UtN
   aIRf9OaSaKk/csxUarzBn2/MGvfQfu4X8YvVwD+z3OGOzg6vQ5ewhBFCC
   ymZfe3h35z2IDEW/jtkoBqkCXpnk0PFiAzOlYWZKFQvu4ZjrHUYReCbNm
   5lHcQc+kXtd6x+9JH16HQ5O4S2st7EiRN8jG391dXCV9yeWFpDxzYmQ+b
   XIkvg3XJD+SiQZ+bV0Ndtr+0ybxS/1VhjtCdbUAXH+9CgSLa8N3fOxgK8
   w==;
X-CSE-ConnectionGUID: V0A9MxSQSdaNS1tnZgES6w==
X-CSE-MsgGUID: 5kiUjYQWRvKFa+qIaC1NlA==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6233114"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6233114"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 02:08:17 -0800
X-CSE-ConnectionGUID: 4buzWwJhQvy/LYIbUl9GUw==
X-CSE-MsgGUID: ufTMaPJWTsy/yjP4CTt2TQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16293975"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 13 Dec 2026 02:08:14 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcgV2-000000002U1-0FZv;
	Sun, 13 Dec 2026 10:08:12 +0000
Date: Sun, 13 Dec 2026 11:07:57 +0100
From: kernel test robot <lkp@intel.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Linux Memory Management List <linux-mm@kvack.org>
Subject: mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits
 from constant value (80000000000000 becomes 0)
Message-ID: <20261213110650.vnxiuV7u-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
commit: 9ee6e52616a3231a34236220fb901675fda40291 mm: move drivers/char/mem.c to mm/char-mem.c
date:   9 weeks ago
config: arm-randconfig-r2304-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213110650.vnxiuV7u-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9ee6e52616a3 ("mm: move drivers/char/mem.c to mm/char-mem.c")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213110650.vnxiuV7u-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> mm/khugepaged.c:735:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)
   mm/khugepaged.c:1738:52: sparse: sparse: cast truncates bits from constant value (80000000000000 becomes 0)

vim +735 mm/khugepaged.c

948ec48e568649b Nico Pache (Red Hat    2026-08-11  686) 
40bd4ff09068574 Shivank Garg           2026-01-18  687  static enum scan_result __collapse_huge_page_isolate(struct vm_area_struct *vma,
40bd4ff09068574 Shivank Garg           2026-01-18  688  		unsigned long start_addr, pte_t *pte, struct collapse_control *cc,
5a9c05d86683db5 Nico Pache             2026-06-05  689  		unsigned int order, struct list_head *compound_pagelist)
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  690  {
5a9c05d86683db5 Nico Pache             2026-06-05  691  	const unsigned int max_ptes_none = collapse_max_ptes_none(cc, vma, order);
5a9c05d86683db5 Nico Pache             2026-06-05  692  	const unsigned int max_ptes_shared = collapse_max_ptes_shared(cc, order);
5a9c05d86683db5 Nico Pache             2026-06-05  693  	const unsigned long nr_pages = 1UL << order;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  694  	struct page *page = NULL;
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  695) 	struct folio *folio = NULL;
1acc369373008b9 Wei Yang               2025-09-22  696  	unsigned long addr = start_addr;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  697  	pte_t *_pte;
40bd4ff09068574 Shivank Garg           2026-01-18  698  	int none_or_zero = 0, shared = 0, referenced = 0;
40bd4ff09068574 Shivank Garg           2026-01-18  699  	enum scan_result result = SCAN_FAIL;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  700  
5a9c05d86683db5 Nico Pache             2026-06-05  701  	for (_pte = pte; _pte < pte + nr_pages;
1acc369373008b9 Wei Yang               2025-09-22  702  	     _pte++, addr += PAGE_SIZE) {
c33c794828f2121 Ryan Roberts           2023-06-12  703  		pte_t pteval = ptep_get(_pte);
074f027d15c10cb Lance Yang             2025-10-20  704  		if (pte_none_or_zero(pteval)) {
45b310faeefaea8 Nico Pache             2026-06-05  705  			if (++none_or_zero > max_ptes_none) {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  706  				result = SCAN_EXCEED_NONE_PTE;
948ec48e568649b Nico Pache (Red Hat    2026-08-11  707) 				count_collapse_event(order, THP_SCAN_EXCEED_NONE_PTE,
948ec48e568649b Nico Pache (Red Hat    2026-08-11  708) 						     MTHP_STAT_COLLAPSE_EXCEED_NONE);
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  709  				goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  710  			}
45b310faeefaea8 Nico Pache             2026-06-05  711  			continue;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  712  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  713  		if (!pte_present(pteval)) {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  714  			result = SCAN_PTE_NON_PRESENT;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  715  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  716  		}
c0ffe79eedc1d6f Kiryl Shutsemau (Meta  2026-07-08  717) 		if (pte_uffd(pteval)) {
c0ffe79eedc1d6f Kiryl Shutsemau (Meta  2026-07-08  718) 			result = SCAN_PTE_UFFD;
dd47ac428c3f5f3 Peter Xu               2023-04-05  719  			goto out;
dd47ac428c3f5f3 Peter Xu               2023-04-05  720  		}
1acc369373008b9 Wei Yang               2025-09-22  721  		page = vm_normal_page(vma, addr, pteval);
3218f8712d6bba1 Alex Sierra            2022-07-15  722  		if (unlikely(!page) || unlikely(is_zone_device_page(page))) {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  723  			result = SCAN_PAGE_NULL;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  724  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  725  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  726  
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  727) 		folio = page_folio(page);
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  728) 		VM_BUG_ON_FOLIO(!folio_test_anon(folio), folio);
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  729  
05620419776ab07 Vernon Yang            2026-02-21  730  		/*
05620419776ab07 Vernon Yang            2026-02-21  731  		 * If the vma has the VM_DROPPABLE flag, the collapse will
05620419776ab07 Vernon Yang            2026-02-21  732  		 * preserve the lazyfree property without needing to skip.
05620419776ab07 Vernon Yang            2026-02-21  733  		 */
05620419776ab07 Vernon Yang            2026-02-21  734  		if (cc->is_khugepaged && !(vma->vm_flags & VM_DROPPABLE) &&
05620419776ab07 Vernon Yang            2026-02-21 @735  		    folio_test_lazyfree(folio) && !pte_dirty(pteval)) {
05620419776ab07 Vernon Yang            2026-02-21  736  			result = SCAN_PAGE_LAZYFREE;
05620419776ab07 Vernon Yang            2026-02-21  737  			goto out;
05620419776ab07 Vernon Yang            2026-02-21  738  		}
05620419776ab07 Vernon Yang            2026-02-21  739  
ff7e03a87169d3c Nico Pache             2026-03-25  740  		/* See collapse_scan_pmd(). */
003fde4492c88ac David Hildenbrand      2025-03-03  741  		if (folio_maybe_mapped_shared(folio)) {
5a9c05d86683db5 Nico Pache             2026-06-05  742  			/*
5a9c05d86683db5 Nico Pache             2026-06-05  743  			 * TODO: Support shared pages without leading to further
5a9c05d86683db5 Nico Pache             2026-06-05  744  			 * mTHP collapses. Currently bringing in new pages via
5a9c05d86683db5 Nico Pache             2026-06-05  745  			 * shared may cause a future higher order collapse on a
5a9c05d86683db5 Nico Pache             2026-06-05  746  			 * rescan of the same range.
5a9c05d86683db5 Nico Pache             2026-06-05  747  			 */
45b310faeefaea8 Nico Pache             2026-06-05  748  			if (++shared > max_ptes_shared) {
71a2c112a0f6da4 Kiryl Shutsemau        2020-06-03  749  				result = SCAN_EXCEED_SHARED_PTE;
948ec48e568649b Nico Pache (Red Hat    2026-08-11  750) 				count_collapse_event(order, THP_SCAN_EXCEED_SHARED_PTE,
948ec48e568649b Nico Pache (Red Hat    2026-08-11  751) 						     MTHP_STAT_COLLAPSE_EXCEED_SHARED);
71a2c112a0f6da4 Kiryl Shutsemau        2020-06-03  752  				goto out;
71a2c112a0f6da4 Kiryl Shutsemau        2020-06-03  753  			}
d8ea7cc8547ca3f Zach O'Keefe           2022-07-06  754  		}
3a460f245f000c6 Nico Pache             2026-06-05  755  		/*
3a460f245f000c6 Nico Pache             2026-06-05  756  		 * TODO: In some cases of partially-mapped folios, we'd actually
3a460f245f000c6 Nico Pache             2026-06-05  757  		 * want to collapse.
3a460f245f000c6 Nico Pache             2026-06-05  758  		 */
3a460f245f000c6 Nico Pache             2026-06-05  759  		if (!is_pmd_order(order) && folio_order(folio) >= order) {
3a460f245f000c6 Nico Pache             2026-06-05  760  			result = SCAN_PTE_MAPPED_HUGEPAGE;
3a460f245f000c6 Nico Pache             2026-06-05  761  			goto out;
3a460f245f000c6 Nico Pache             2026-06-05  762  		}
71a2c112a0f6da4 Kiryl Shutsemau        2020-06-03  763  
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  764) 		if (folio_test_large(folio)) {
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  765) 			struct folio *f;
fece2029a9e65b9 Kiryl Shutsemau        2018-03-22  766  
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  767  			/*
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  768  			 * Check if we have dealt with the compound page
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  769  			 * already
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  770  			 */
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  771) 			list_for_each_entry(f, compound_pagelist, lru) {
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  772) 				if (folio == f)
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  773  					goto next;
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  774  			}
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  775  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  776  
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  777  		/*
775d28fd45a2f5e Kefeng Wang            2024-08-26  778  		 * We can do it before folio_isolate_lru because the
cc044178edc9d7b Nico Pache (Red Hat    2026-08-11  779) 		 * folio can't be freed from under us. NOTE: folio lock
cc044178edc9d7b Nico Pache (Red Hat    2026-08-11  780) 		 * is needed to serialize against split_huge_page()
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  781  		 * when invoked from the VM.
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  782  		 */
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  783) 		if (!folio_trylock(folio)) {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  784  			result = SCAN_PAGE_LOCK;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  785  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  786  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  787  
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  788  		/*
9445689f3b6170c Kiryl Shutsemau        2020-06-03  789  		 * Check if the page has any GUP (or other external) pins.
9445689f3b6170c Kiryl Shutsemau        2020-06-03  790  		 *
9445689f3b6170c Kiryl Shutsemau        2020-06-03  791  		 * The page table that maps the page has been already unlinked
9445689f3b6170c Kiryl Shutsemau        2020-06-03  792  		 * from the page table tree and this process cannot get
f0953a1bbaca71e Ingo Molnar            2021-05-06  793  		 * an additional pin on the page.
9445689f3b6170c Kiryl Shutsemau        2020-06-03  794  		 *
9445689f3b6170c Kiryl Shutsemau        2020-06-03  795  		 * New pins can come later if the page is shared across fork,
9445689f3b6170c Kiryl Shutsemau        2020-06-03  796  		 * but not from this process. The other process cannot write to
9445689f3b6170c Kiryl Shutsemau        2020-06-03  797  		 * the page, only trigger CoW.
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  798  		 */
0b43b8bc8ef88bb Shivank Garg           2025-05-26  799  		if (folio_expected_ref_count(folio) != folio_ref_count(folio)) {
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  800) 			folio_unlock(folio);
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  801  			result = SCAN_PAGE_COUNT;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  802  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  803  		}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  804  
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  805  		/*
cc044178edc9d7b Nico Pache (Red Hat    2026-08-11  806) 		 * Isolate the folio to avoid collapsing a hugepage
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  807  		 * currently in use by the VM.
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  808  		 */
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  809) 		if (!folio_isolate_lru(folio)) {
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  810) 			folio_unlock(folio);
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  811  			result = SCAN_DEL_PAGE_LRU;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  812  			goto out;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  813  		}
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  814) 		node_stat_mod_folio(folio,
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  815) 				NR_ISOLATED_ANON + folio_is_file_lru(folio),
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  816) 				folio_nr_pages(folio));
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  817) 		VM_BUG_ON_FOLIO(!folio_test_locked(folio), folio);
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  818) 		VM_BUG_ON_FOLIO(folio_test_lru(folio), folio);
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  819  
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  820) 		if (folio_test_large(folio))
8dd1e896735f6e5 Vishal Moola (Oracle   2023-10-20  821) 			list_add_tail(&folio->lru, compound_pagelist);
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  822  next:
d8ea7cc8547ca3f Zach O'Keefe           2022-07-06  823  		if (cc->is_khugepaged &&
e8122742cfb4e28 Nico Pache (Red Hat    2026-08-11  824) 		    folio_pte_referenced(folio, vma, addr, pteval))
0db501f7a34c11d Ebru Akagunduz         2016-07-26  825  			referenced++;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  826  	}
74e579bf231a337 Miaohe Lin             2021-05-04  827  
62b98015d98815a Dev Jain               2025-09-08  828  	if (unlikely(cc->is_khugepaged && !referenced)) {
74e579bf231a337 Miaohe Lin             2021-05-04  829  		result = SCAN_LACK_REFERENCED_PAGE;
74e579bf231a337 Miaohe Lin             2021-05-04  830  	} else {
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  831  		result = SCAN_SUCCEED;
50dbe531291abfa Fan Ni                 2025-04-24  832  		trace_mm_collapse_huge_page_isolate(folio, none_or_zero,
ceaa0b641311e62 Nico Pache             2026-06-05  833  						    referenced, result, order);
50ad2f24b3b48c7 Zach O'Keefe           2022-07-06  834  		return result;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  835  	}
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  836  out:
5503fbf2b0b80c1 Kiryl Shutsemau        2020-06-03  837  	release_pte_pages(pte, _pte, compound_pagelist);
50dbe531291abfa Fan Ni                 2025-04-24  838  	trace_mm_collapse_huge_page_isolate(folio, none_or_zero,
ceaa0b641311e62 Nico Pache             2026-06-05  839  					    referenced, result, order);
50ad2f24b3b48c7 Zach O'Keefe           2022-07-06  840  	return result;
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  841  }
b46e756f5e47031 Kiryl Shutsemau        2016-07-26  842  

:::::: The code at line 735 was first introduced by commit
:::::: 05620419776ab07f1d057bdca5be846f263df1fd mm: khugepaged: skip lazy-free folios

:::::: TO: Vernon Yang <yanglincheng@kylinos.cn>
:::::: CC: Andrew Morton <akpm@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
