Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846888;
	b=TAjYoWNfSOgO0uqAP9RIl3e63sEA8ZVfw+Syf9YlLaT51Qyja5tcU8vi1ccP69tuYn6s
	 hU6lvM3lZSlIN93zYunMxEVyrBW9f095ordTBljDuULep/DUQ6U2oSwR9zM0ZDPCdfmNI
	 cyJltfX6fHfnkLeQ0VqWjsWQn8XJLTBbNn+l3frlmX8qemm/VDVDtnMVm/mhDzYLDeMGY
	 h44ZVQU3TDU7ZeRS6dBkeY78O+Lq/EFOXGjSE/3uApSe0evB4kpAnWu4bk1KUVDRXF+ja
	 GJptsD1yLnOE9FhIDEz1bZBgSNFvkh80BC7a5EYhYU1P1FYSvH4ypn2tk3DXewh8Oug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846888;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=UuOi2fMAWtRnmFf93VZVS3V/AgiagIdci1SA8oliDW8=;
	b=ad6x/qd0qS22aln+UcYu8MQ+dCh04UIZFjg96GTCW4jlbazKfBtYGEMGCA/rwy4nmmLG
	 mLDSootAQQMdxhSzT3AQgt40Xrc7+Gs9h2lE0MPURaQuZlA2BroT7yMj2/1Ho9w1904dp
	 qfwnQVJzHBIIZO9pbC0OntMIgzZa9mY9N5w9d2SuJLkc80d55hc8kDPBuux7TglWSmGzi
	 W7+yD3ukKjNftD8Jmwv24sjM3OAVN4WswDZayAuN01LKGneyZg3ZpQBQWL93nZILoF7VN
	 oLjsolpDvReMpogsauj1YIUUbMU+uM7qxK1hnOgAmONypiD6RFVhDOlNIoTSzT/RD/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iqKBX7ix;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F62D606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 20:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F62D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iqKBX7ix
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796846887; x=1828382887;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UuOi2fMAWtRnmFf93VZVS3V/AgiagIdci1SA8oliDW8=;
  b=iqKBX7ixsY9VgaB3PBP64cx08Rl5DbOdNscqjsjZpYfG+mXxhpTQ2aA3
   jkWLyYmoRzPUB5Q8M/m/eJUNS0WdqxYmeYYq0b4XCJH8JMSAWqUnfmUtk
   keG05Lt5duEduiqoOQgfQ7vxVW0tqjPeW/LuG+YO2V2GhI6FHv1dzxj5P
   r9ahO6IlceAsq9tBKtEoC94tmSxAJ4IbBFOMowsZNLTmfS1Lj4mR/wcnQ
   DLASqNnkar6jk0e48cVTZHs7eFM1IZ8cRWaqI+nGlC2p949fe4IgUMAG5
   wGgm5IXNlCBeUBps5c+gSHrOSNeYnxP31l0ToJ5e8tSilDNkyeUe9Wh3F
   g==;
X-CSE-ConnectionGUID: NwvAJAy/RMe8Ka4L5uIKlQ==
X-CSE-MsgGUID: Wa0VdjJPRQOX7Mydl+iTDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5856801"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5856801"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 12:08:06 -0800
X-CSE-ConnectionGUID: 7l79clx6RK6jhbM0zRj3yA==
X-CSE-MsgGUID: 0AjmrO15RaW2Z480saauzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15382744"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 09 Dec 2026 12:08:04 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbNxI-000000003rN-3b8p;
	Wed, 09 Dec 2026 20:08:00 +0000
Date: Thu, 10 Dec 2026 04:07:41 +0800
From: kernel test robot <lkp@intel.com>
To: Chunsheng Luo <luochunsheng@ustc.edu>, Hugh Dickins <hughd@google.com>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Linux Memory Management List <linux-mm@kvack.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-kernel@vger.kernel.org, Chunsheng Luo <luffyluo@tencent.com>
Subject: Re: [PATCH] shmem: avoid materializing holes in private shmem
 mappings
Message-ID: <20261210040158.TqIS5TgT-lkp@intel.com>
References: <20261209081555.763924-1-luochunsheng@ustc.edu>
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
In-Reply-To: <20261209081555.763924-1-luochunsheng@ustc.edu>

Hi Chunsheng,

kernel test robot noticed the following build errors:

[auto build test ERROR on mm-core/for-next]
[also build test ERROR on akpm-mm/mm-everything linus/master v7.4-rc6 next-20261209]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Chunsheng-Luo/shmem-avoid-materializing-holes-in-private-shmem-mappings/20261209-161555
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
patch link:    https://lore.kernel.org/r/20261209081555.763924-1-luochunsheng%40ustc.edu
patch subject: [PATCH] shmem: avoid materializing holes in private shmem mappings
config: nios2-allnoconfig (https://download.01.org/0day-ci/archive/20261210/20261210040158.TqIS5TgT-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210040158.TqIS5TgT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261210040158.TqIS5TgT-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/nios2/include/asm/processor.h:22,
                    from include/linux/processor.h:6,
                    from include/linux/interrupt_rc.h:17,
                    from include/linux/spinlock.h:60,
                    from include/linux/swait.h:7,
                    from include/linux/completion.h:12,
                    from include/linux/shrinker.h:8,
                    from include/linux/list_lru.h:13,
                    from include/linux/fs/super_types.h:7,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
   mm/shmem.c: In function 'shmem_fault_zeropage':
>> mm/shmem.c:3082:39: error: implicit declaration of function 'my_zero_pfn'; did you mean 'is_zero_pfn'? [-Werror=implicit-function-declaration]
    3082 |         entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
         |                                       ^~~~~~~~~~~
   arch/nios2/include/asm/page.h:65:37: note: in definition of macro '__pte'
      65 | #define __pte(x)        ((pte_t) { (x) })
         |                                     ^
   mm/shmem.c:3082:31: note: in expansion of macro 'pfn_pte'
    3082 |         entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
         |                               ^~~~~~~
   In file included from include/asm-generic/div64.h:27,
                    from ./arch/nios2/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
>> mm/shmem.c:3095:45: error: passing argument 2 of 'const_test_bit' from incompatible pointer type [-Werror=incompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
         |                                             |
         |                                             mm_flags_t *
   include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/linux/bitops.h:60:41: note: in expansion of macro 'bitop'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                         ^~~~~
   mm/shmem.c:3095:22: note: in expansion of macro 'test_bit'
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                      ^~~~~~~~
   In file included from include/linux/bitops.h:28,
                    from include/linux/log2.h:12,
                    from include/asm-generic/div64.h:55,
                    from ./arch/nios2/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
   include/asm-generic/bitops/generic-non-atomic.h:166:64: note: expected 'const volatile long unsigned int *' but argument is of type 'mm_flags_t *'
     166 | const_test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
   In file included from include/asm-generic/div64.h:27,
                    from ./arch/nios2/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
>> mm/shmem.c:3095:45: error: passing argument 2 of 'generic_test_bit' from incompatible pointer type [-Werror=incompatible-pointer-types]
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                                             ^~~~~~~~~~
         |                                             |
         |                                             mm_flags_t *
   include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/linux/bitops.h:60:41: note: in expansion of macro 'bitop'
      60 | #define test_bit(nr, addr)              bitop(_test_bit, nr, addr)
         |                                         ^~~~~
   mm/shmem.c:3095:22: note: in expansion of macro 'test_bit'
    3095 |         if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
         |                      ^~~~~~~~
   In file included from include/linux/bitops.h:28,
                    from include/linux/log2.h:12,
                    from include/asm-generic/div64.h:55,
                    from ./arch/nios2/include/generated/asm/div64.h:1,
                    from include/linux/math.h:6,
                    from include/linux/math64.h:6,
                    from include/linux/time.h:6,
                    from include/linux/stat.h:19,
                    from include/linux/fs_dirent.h:5,
                    from include/linux/fs/super_types.h:5,
                    from include/linux/fs/super.h:5,
                    from include/linux/fs.h:5,
                    from mm/shmem.c:23:
   include/asm-generic/bitops/generic-non-atomic.h:121:66: note: expected 'const volatile long unsigned int *' but argument is of type 'mm_flags_t *'
     121 | generic_test_bit(unsigned long nr, const volatile unsigned long *addr)
         |                                    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~
>> mm/shmem.c:3107:13: error: implicit declaration of function 'pte_marker_uffd_wp' [-Werror=implicit-function-declaration]
    3107 |             pte_marker_uffd_wp(vmf->orig_pte))
         |             ^~~~~~~~~~~~~~~~~~
>> mm/shmem.c:3108:25: error: implicit declaration of function 'pte_mkuffd_wp'; did you mean 'pte_mkuffd'? [-Werror=implicit-function-declaration]
    3108 |                 entry = pte_mkuffd_wp(entry);
         |                         ^~~~~~~~~~~~~
         |                         pte_mkuffd
>> mm/shmem.c:3108:25: error: incompatible types when assigning to type 'pte_t' from type 'int'
   cc1: some warnings being treated as errors


vim +3082 mm/shmem.c

  3064	
  3065	/*
  3066	 * Map the shared zero page read-only for a private read fault on a hole.
  3067	 * This mirrors the zero-page path in do_anonymous_page(): a hole in a
  3068	 * private mapping is logically all-zeroes and must not be materialized
  3069	 * into the page cache.
  3070	 */
  3071	static vm_fault_t shmem_fault_zeropage(struct vm_fault *vmf)
  3072	{
  3073		struct vm_area_struct *vma = vmf->vma;
  3074		struct mm_struct *mm = vma->vm_mm;
  3075		unsigned long addr = vmf->address;
  3076		pte_t entry;
  3077		vm_fault_t ret = 0;
  3078	
  3079		if (pte_alloc(mm, vmf->pmd))
  3080			return VM_FAULT_OOM;
  3081	
> 3082		entry = pte_mkspecial(pfn_pte(my_zero_pfn(addr), vma->vm_page_prot));
  3083	
  3084		vmf->pte = pte_offset_map_lock(mm, vmf->pmd, addr, &vmf->ptl);
  3085		if (!vmf->pte)
  3086			return VM_FAULT_NOPAGE;
  3087	
  3088		if ((vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) ?
  3089		    !pte_same(ptep_get(vmf->pte), vmf->orig_pte) :
  3090		    !pte_none(ptep_get(vmf->pte))) {
  3091			update_mmu_tlb(vma, addr, vmf->pte);
  3092			goto unlock;
  3093		}
  3094	
> 3095		if (unlikely(test_bit(MMF_UNSTABLE, &mm->flags)))
  3096			ret = VM_FAULT_SIGBUS;
  3097		if (ret)
  3098			goto unlock;
  3099	
  3100		if (userfaultfd_missing(vma)) {
  3101			pte_unmap_unlock(vmf->pte, vmf->ptl);
  3102			return handle_userfault(vmf, VM_UFFD_MISSING);
  3103		}
  3104	
  3105		if (userfaultfd_wp(vma) &&
  3106		    (vmf->flags & FAULT_FLAG_ORIG_PTE_VALID) &&
> 3107		    pte_marker_uffd_wp(vmf->orig_pte))
> 3108			entry = pte_mkuffd_wp(entry);
  3109	
  3110		set_ptes(mm, addr, vmf->pte, entry, 1);
  3111		update_mmu_cache_range(vmf, vma, addr, vmf->pte, 1);
  3112		ret = VM_FAULT_NOPAGE;
  3113	unlock:
  3114		pte_unmap_unlock(vmf->pte, vmf->ptl);
  3115		return ret;
  3116	}
  3117	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
