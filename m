Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084254;
	b=xJvzr0h53OvZWgjc6DNfxyWG3T2Q2pPmEXAFMeXuG8gjY/NBWPj2lF/lIV+Qd4uUQIA8
	 H5u4XC2+WHIOpEggAFelrUJJUssRNGpZzi4G0vyj5BzjLHJSqO5/M4ahWWZCUyDQzEfJU
	 LJEpxY2khJ8eQon1y9b47xTfageFH6XC2zoULeQUZgrcd5az11/gkDxlrJS1t1575Oztb
	 23vK00F3hqFZDlcpOC42th8JJHUhRFzVh/Q+5NN3GwqdR5RWHHZw9plNGub/BcICylTNA
	 /8QjAzwNk2HfjfiDT5zEu+t1p7aMwUV8xeUY0ACz6Pe+PORiRvt7+/Aq+HS94egWX8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084254;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WlnthzE6eL2pWdm0K5NymRSurUSz4iXTs3bKOiSfuZA=;
	b=VugcfAbKpqu+kmlo0yEA0Fo5TFEK1eY/DWhO/8HzeLqy9Zty9qq3YrFW2voyny9hBEe0
	 iDydvScNZLROzRt5xslf8Cu9/HoP88EFrt0zatTVEUqapEkxlesPMsuKQfSgugMPLF0sX
	 UyT7XnzzBYNWiw/35icNbSmej4h/YsAs7Zdxgdqg4N0BTHAcRb6rz37EKQeo25oDYE/35
	 srsbL1+zL0izGE/NTchqvqYDWuRALGzDmoX7b3vsmVBgJ5kousjOTzjsWmjjDqkJvuz7E
	 aw2BXEN/4XfnYbLriaC8yVskETNqSwHKOTh6+z5xGdGv+wzmWrwwW1lhrhaVVOHxxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HFfZapeK;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A908C606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 03:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A908C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HFfZapeK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798084254; x=1829620254;
  h=date:from:to:cc:subject:message-id;
  bh=WlnthzE6eL2pWdm0K5NymRSurUSz4iXTs3bKOiSfuZA=;
  b=HFfZapeKLToLCt3nAHIk9t/smvyVH6YRHoZF+kABa6AehO+x0sgGPaY/
   h74RrxPuZGzlQbnkMRHDNOxQ3R37naB0t0CK65sDNPZ3xDVnlviRvq0vj
   vfy27xHNNEqCOa9PgzPoWIMS7fk/BmefB++r4kUHjjbxTNoHiwcqpGj0Y
   iYaX3OAUSOrQrnTgAYLQp2BvRMyw4HeUcDhN4lcVX1qaxQxJAuDG0Pyvu
   yTg7RBnTxAi5mwJZt0EgQIJYeE/j7mug+6zy0ndY9kiDFBs3oYJK/qeuS
   I43pvwwOJTSxDHGQdTm2/ryLvcXr30jb94USTfufEbjGqcvv+OiKG+dwp
   A==;
X-CSE-ConnectionGUID: tSRO9nPOTxK97mgn3HDE2A==
X-CSE-MsgGUID: 7/Q5lezwQg2HViEusd1+5A==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7201717"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7201717"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:50:54 -0800
X-CSE-ConnectionGUID: rsdR7J76QzGczmKKyDD2Tw==
X-CSE-MsgGUID: 7Ti65Yp2T7GoPpZivOGsyA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19537730"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 23 Dec 2026 19:50:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgZqr-000000001fl-3M2f;
	Thu, 24 Dec 2026 03:50:49 +0000
Date: Thu, 24 Dec 2026 04:50:08 +0100
From: kernel test robot <lkp@intel.com>
To: "Theodore Ts'o" <tytso@mit.edu>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: arch/mips/include/asm/bitops.h:104:2: warning: used $at
 (currently $1) without ".set noat"
Message-ID: <20261224044537.k2iKXkfj-lkp@intel.com>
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
head:   902b6b938e50b59e47d86d701f9ad36f24d57a48
commit: 3ca8192f7950445d4319dab9dffc33f171bdb987 ext4: expand KUnit tests for fs/ext4/inode.c
date:   4 weeks ago
config: mips-randconfig-r2307-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224044537.k2iKXkfj-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224044537.k2iKXkfj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3ca8192f7950 ("ext4: expand KUnit tests for fs/ext4/inode.c")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224044537.k2iKXkfj-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from fs/ext4/inode-test.c:6:
   In file included from include/kunit/test.h:22:
   In file included from include/linux/kref.h:16:
   In file included from include/linux/spinlock.h:56:
   In file included from include/linux/preempt.h:107:
   In file included from ./arch/mips/include/generated/asm/preempt.h:1:
   In file included from include/asm-generic/preempt.h:5:
   In file included from include/linux/thread_info.h:14:
   In file included from include/linux/restart_block.h:9:
   In file included from include/linux/time64.h:5:
   In file included from include/linux/math64.h:6:
   In file included from include/linux/math.h:6:
   In file included from arch/mips/include/asm/div64.h:89:
   In file included from include/asm-generic/div64.h:55:
   In file included from include/linux/log2.h:12:
   In file included from include/linux/bitops.h:67:
>> arch/mips/include/asm/bitops.h:104:2: warning: used $at (currently $1) without ".set noat" [-Winline-asm]
     104 |         __bit_op(*m, "or\t%0, %2", "ir"(BIT(bit)));
         |         ^
   arch/mips/include/asm/bitops.h:33:3: note: expanded from macro '__bit_op'
      33 |         "1:     " __stringify(LONG_LL)  "       %0, %1  \n"     \
         |          ^
   <inline asm>:4:13: note: instantiated into assembly here
       4 | 1:      ll      $2, 0($1)       
         |                       ^
   In file included from fs/ext4/inode-test.c:6:
   In file included from include/kunit/test.h:22:
   In file included from include/linux/kref.h:16:
   In file included from include/linux/spinlock.h:56:
   In file included from include/linux/preempt.h:107:
   In file included from ./arch/mips/include/generated/asm/preempt.h:1:
   In file included from include/asm-generic/preempt.h:5:
   In file included from include/linux/thread_info.h:14:
   In file included from include/linux/restart_block.h:9:
   In file included from include/linux/time64.h:5:
   In file included from include/linux/math64.h:6:
   In file included from include/linux/math.h:6:
   In file included from arch/mips/include/asm/div64.h:89:
   In file included from include/asm-generic/div64.h:55:
   In file included from include/linux/log2.h:12:
   In file included from include/linux/bitops.h:67:
>> arch/mips/include/asm/bitops.h:104:2: warning: used $at (currently $1) without ".set noat" [-Winline-asm]
     104 |         __bit_op(*m, "or\t%0, %2", "ir"(BIT(bit)));
         |         ^
   arch/mips/include/asm/bitops.h:35:3: note: expanded from macro '__bit_op'
      35 |         "       " __stringify(LONG_SC)  "       %0, %1  \n"     \
         |          ^
   <inline asm>:6:11: note: instantiated into assembly here
       6 |         sc      $2, 0($1)       
         |                       ^
   2 warnings generated.


vim +104 arch/mips/include/asm/bitops.h

cc99987c375e499 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   62  
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   63  /*
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   64   * These are the "slower" versions of the functions and are in bitops.c.
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   65   * These functions call raw_local_irq_{save,restore}().
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   66   */
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   67  void __mips_set_bit(unsigned long nr, volatile unsigned long *addr);
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   68  void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr);
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   69  void __mips_change_bit(unsigned long nr, volatile unsigned long *addr);
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   70  int __mips_test_and_set_bit_lock(unsigned long nr,
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   71  				 volatile unsigned long *addr);
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   72  int __mips_test_and_clear_bit(unsigned long nr,
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   73  			      volatile unsigned long *addr);
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   74  int __mips_test_and_change_bit(unsigned long nr,
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   75  			       volatile unsigned long *addr);
8da36b26e3d8640 arch/mips/include/asm/bitops.h Matthew Wilcox (Oracle  2023-10-04   76) bool __mips_xor_is_negative_byte(unsigned long mask,
8da36b26e3d8640 arch/mips/include/asm/bitops.h Matthew Wilcox (Oracle  2023-10-04   77) 		volatile unsigned long *addr);
92d11594f688c8b arch/mips/include/asm/bitops.h Jim Quinlan             2012-09-06   78  
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   79  /*
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   80   * set_bit - Atomically set a bit in memory
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   81   * @nr: the bit to set
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   82   * @addr: the address to start counting from
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   83   *
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   84   * This function is atomic and may not be reordered.  See __set_bit()
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   85   * if you do not require the atomic guarantees.
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   86   * Note that @nr may be almost arbitrarily large; this function is not
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   87   * restricted to acting on a single-word quantity.
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   88   */
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   89  static inline void set_bit(unsigned long nr, volatile unsigned long *addr)
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   90  {
c042be02d730534 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   91  	volatile unsigned long *m = &addr[BIT_WORD(nr)];
c042be02d730534 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   92  	int bit = nr % BITS_PER_LONG;
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16   93  
fe7cd97e68fac18 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   94  	if (!kernel_uses_llsc) {
fe7cd97e68fac18 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   95  		__mips_set_bit(nr, addr);
fe7cd97e68fac18 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   96  		return;
fe7cd97e68fac18 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   97  	}
fe7cd97e68fac18 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   98  
59361e9975fd567 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01   99  	if ((MIPS_ISA_REV >= 2) && __builtin_constant_p(bit) && (bit >= 16)) {
f0b7ddbd794bdff arch/mips/include/asm/bitops.h Huang Pei               2021-12-15  100  		__bit_op(*m, __stringify(LONG_INS) " %0, %3, %2, 1", "i"(bit), "r"(~0));
fe7cd97e68fac18 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01  101  		return;
fe7cd97e68fac18 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01  102  	}
fe7cd97e68fac18 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01  103  
cc99987c375e499 arch/mips/include/asm/bitops.h Paul Burton             2019-10-01 @104  	__bit_op(*m, "or\t%0, %2", "ir"(BIT(bit)));
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16  105  }
^1da177e4c3f415 include/asm-mips/bitops.h      Linus Torvalds          2005-04-16  106  

:::::: The code at line 104 was first introduced by commit
:::::: cc99987c375e499a95572504d69c215591222072 MIPS: bitops: Abstract LL/SC loops

:::::: TO: Paul Burton <paul.burton@mips.com>
:::::: CC: Paul Burton <paul.burton@mips.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
