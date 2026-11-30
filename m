Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030467;
	b=3XWqKgU2xptl6llQ5Rc/FWRmUho4IRdcH8QBKZ1PNaQRDPTVhS//S7jOWtb3b2y16b7a
	 FCiSez/khDOhXMlzG6buALhbRb7yKsHYb+3QmQsRUOGbCbYIyUS71spYs6px/Pq+CoNE8
	 ed3RaqqbFmROhmh+H2YQDIHMLFhm/p7L21r3CoEsFcqOwNqOPmCzRja0ndRao0HLCAprZ
	 l6gHSsKsqsqJZlJAeU/RBMgx5/nMEyb3BSJTGkqkMvnA6G21YSV13bOvGiH5PuRZv0BVj
	 VxNGFHifjnp4R/UX2UZ4zCDIVkJCMudaxBUE1Rn/1+7/1mUWY7bxm8REPCykvwC6eZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030467;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=WqiEino/ebIF2fvpCScWTpR+HXUXEgMaSaomKTEJ4yQ=;
	b=lJwtYNmIwycdnkX9W/UDOtcxcxLhdsFntvW72tejf76+0x4ZUtnCscJePSviO9/NKfk2
	 edldddxm76hnVEdTYZ8Kh5SXE7nMjEO2jbgD1L9fN4snUKSO9lODxDqT3imBzbOzVRtqE
	 fhR96NXLz2WZV9HJoMkWlL3dsm6qvqHl6gXrMnld/TMvVT4ltz3rw3pTrdvIHqE4P4r/j
	 jtXG6QUFGaCskL+DHGGVZit5R9T8xnuZc2AmFMBAQDH8huQsWGSevcEXdH0MFVBMbFtmb
	 EgNTTdSNjrA2fYW1tmy2gE0FD9t+ykOzrNeD8EKuAKhqcL3SdWjC+rDBvcPDuGzRkDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WpHf5pHV;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 498AA606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:21:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 498AA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WpHf5pHV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796030466; x=1827566466;
  h=date:from:to:cc:subject:message-id;
  bh=WqiEino/ebIF2fvpCScWTpR+HXUXEgMaSaomKTEJ4yQ=;
  b=WpHf5pHVziMvwYyNT9en+su0P0BLONFWayj96RQXyUaVAEsXs4xx/M+F
   iZrG6q6W/xr0rzkdv5Mwnbdh4fJcg979au5noBQ0IgMODpmgWnEDlM0lb
   ADYtCUk6JwWwd5XE/g//7eA1IIhJ5z9JZEYx/3+psL610w4utMFxipf8z
   1gsMfl/ZtPh4RUFpcIv3wFUFHpG0sGDnm+RXCkejybAEPNestwD6Q+BZH
   Lf8rNuRcxKOh9KD+gTIYJChGEIzQpzwSLct5bl0+PhskY0H2/T/UBYdqK
   7qYSVmV3Wtv8MHfQhD71xA0QqRj1qDB+sCzI/ZifxXis0EFCwktByKw/B
   Q==;
X-CSE-ConnectionGUID: 6pBfwBxaRnuIIKIhc1gUZQ==
X-CSE-MsgGUID: Ikljcf8BTN6sATggMRmyOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4762105"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4762105"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 01:21:06 -0800
X-CSE-ConnectionGUID: ASL0oloASrOlvTAN51O7JA==
X-CSE-MsgGUID: yzdWyvwqRd+G4ARRe32C7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4409648"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 30 Nov 2026 01:21:04 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXxZF-000000001Kc-1spN;
	Mon, 30 Nov 2026 09:21:01 +0000
Date: Mon, 30 Nov 2026 10:20:02 +0100
From: kernel test robot <lkp@intel.com>
To: Magnus Lindholm <linmag7@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Matt Turner <mattst88@gmail.com>
Subject: include/linux/compiler.h:63:17: warning: '__if_trace' is
 static but declared in inline function 'mcpcia_iowrite64' which is not static
Message-ID: <20261130101047.sTN5jjdA-lkp@intel.com>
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
head:   fe6ff8d5d675c01793b9f051d16055dd4aa75244
commit: d1ee975398a357be8f56836a87ae55c51770e4f0 alpha: enable lockdep hardirq state tracking
date:   4 months ago
config: alpha-randconfig-2200-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130101047.sTN5jjdA-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 14.4.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130101047.sTN5jjdA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d1ee975398a3 ("alpha: enable lockdep hardirq state tracking")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130101047.sTN5jjdA-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/array_size.h:5,
                    from include/linux/kernel.h:16,
                    from arch/alpha/kernel/sys_rawhide.c:12:
   include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'ev5_flush_tlb_current_page' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/tlbflush.h:32:9: note: in expansion of macro 'if'
      32 |         if (vma->vm_flags & VM_EXEC)
         |         ^~
>> include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'mcpcia_iowrite64' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/core_mcpcia.h:353:9: note: in expansion of macro 'if'
     353 |         if (!__mcpcia_is_mmio(addr))
         |         ^~
>> include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'mcpcia_ioread64' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/core_mcpcia.h:343:9: note: in expansion of macro 'if'
     343 |         if (!__mcpcia_is_mmio(addr))
         |         ^~
>> include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'mcpcia_iowrite32' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/core_mcpcia.h:333:9: note: in expansion of macro 'if'
     333 |         if (!__mcpcia_is_mmio(addr))
         |         ^~
>> include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'mcpcia_ioread32' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/core_mcpcia.h:323:9: note: in expansion of macro 'if'
     323 |         if (!__mcpcia_is_mmio(addr))
         |         ^~
>> include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'mcpcia_iowrite16' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/core_mcpcia.h:261:9: note: in expansion of macro 'if'
     261 |         if (__mcpcia_is_mmio(hose)) {                                   \
         |         ^~
   arch/alpha/include/asm/core_mcpcia.h:313:9: note: in expansion of macro 'MCPCIA_FROB_MMIO'
     313 |         MCPCIA_FROB_MMIO;
         |         ^~~~~~~~~~~~~~~~
>> include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'mcpcia_ioread16' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/core_mcpcia.h:261:9: note: in expansion of macro 'if'
     261 |         if (__mcpcia_is_mmio(hose)) {                                   \
         |         ^~
   arch/alpha/include/asm/core_mcpcia.h:301:9: note: in expansion of macro 'MCPCIA_FROB_MMIO'
     301 |         MCPCIA_FROB_MMIO;
         |         ^~~~~~~~~~~~~~~~
>> include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'mcpcia_iowrite8' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/core_mcpcia.h:261:9: note: in expansion of macro 'if'
     261 |         if (__mcpcia_is_mmio(hose)) {                                   \
         |         ^~
   arch/alpha/include/asm/core_mcpcia.h:289:9: note: in expansion of macro 'MCPCIA_FROB_MMIO'
     289 |         MCPCIA_FROB_MMIO;
         |         ^~~~~~~~~~~~~~~~
>> include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'mcpcia_ioread8' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/core_mcpcia.h:261:9: note: in expansion of macro 'if'
     261 |         if (__mcpcia_is_mmio(hose)) {                                   \
         |         ^~
   arch/alpha/include/asm/core_mcpcia.h:277:9: note: in expansion of macro 'MCPCIA_FROB_MMIO'
     277 |         MCPCIA_FROB_MMIO;
         |         ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'ev5_switch_mm' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/mmu_context.h:148:9: note: in expansion of macro 'if'
     148 |         if ((mmc ^ asn) & ~HARDWARE_ASN_MASK) {
         |         ^~
   include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function '__get_new_mm_context' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/mmu_context.h:124:9: note: in expansion of macro 'if'
     124 |         if ((asn & HARDWARE_ASN_MASK) >= MAX_ASN) {
         |         ^~
   include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'set_hae' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/io.h:47:9: note: in expansion of macro 'if'
      47 |         if (new_hae != alpha_mv.hae_cache)
         |         ^~
   include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function 'pte_clear' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   include/linux/compiler_types.h:682:17: note: in expansion of macro 'if'
     682 |                 if (!(condition))                                       \
         |                 ^~
   include/linux/compiler_types.h:690:9: note: in expansion of macro '__compiletime_assert'
     690 |         __compiletime_assert(condition, msg, prefix, suffix)
         |         ^~~~~~~~~~~~~~~~~~~~
   include/linux/compiler_types.h:702:9: note: in expansion of macro '_compiletime_assert'
     702 |         _compiletime_assert(condition, msg, __compiletime_assert_, __COUNTER__)
         |         ^~~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:36:9: note: in expansion of macro 'compiletime_assert'
      36 |         compiletime_assert(__native_word(t) || sizeof(t) == sizeof(long long),  \
         |         ^~~~~~~~~~~~~~~~~~
   include/asm-generic/rwonce.h:60:9: note: in expansion of macro 'compiletime_assert_rwonce_type'
      60 |         compiletime_assert_rwonce_type(x);                              \
         |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/alpha/include/asm/pgtable.h:214:9: note: in expansion of macro 'WRITE_ONCE'
     214 |         WRITE_ONCE(pte_val(*ptep), 0);
         |         ^~~~~~~~~~
   include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function '__memset' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/string.h:36:17: note: in expansion of macro 'if'
      36 |                 if (__builtin_constant_p(n)) {
         |                 ^~
   include/linux/compiler.h:63:17: warning: '__if_trace' is static but declared in inline function '__memset' which is not static
      63 |                 __if_trace = {                          \
         |                 ^~~~~~~~~~
   include/linux/compiler.h:57:69: note: in expansion of macro '__trace_if_value'
      57 | #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
         |                                                                     ^~~~~~~~~~~~~~~~
   include/linux/compiler.h:55:28: note: in expansion of macro '__trace_if_var'
      55 | #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
         |                            ^~~~~~~~~~~~~~
   arch/alpha/include/asm/string.h:35:9: note: in expansion of macro 'if'
      35 |         if (__builtin_constant_p(c)) {


vim +63 include/linux/compiler.h

2bcd521a684cc9 Steven Rostedt 2008-11-21  49  
2bcd521a684cc9 Steven Rostedt 2008-11-21  50  #ifdef CONFIG_PROFILE_ALL_BRANCHES
2bcd521a684cc9 Steven Rostedt 2008-11-21  51  /*
2bcd521a684cc9 Steven Rostedt 2008-11-21  52   * "Define 'is'", Bill Clinton
2bcd521a684cc9 Steven Rostedt 2008-11-21  53   * "Define 'if'", Steven Rostedt
2bcd521a684cc9 Steven Rostedt 2008-11-21  54   */
a15fd609ad53a6 Linus Torvalds 2019-03-20 @55  #define if(cond, ...) if ( __trace_if_var( !!(cond , ## __VA_ARGS__) ) )
a15fd609ad53a6 Linus Torvalds 2019-03-20  56  
a15fd609ad53a6 Linus Torvalds 2019-03-20 @57  #define __trace_if_var(cond) (__builtin_constant_p(cond) ? (cond) : __trace_if_value(cond))
a15fd609ad53a6 Linus Torvalds 2019-03-20  58  
a15fd609ad53a6 Linus Torvalds 2019-03-20  59  #define __trace_if_value(cond) ({			\
2bcd521a684cc9 Steven Rostedt 2008-11-21  60  	static struct ftrace_branch_data		\
e04462fb82f8dd Miguel Ojeda   2018-09-03  61  		__aligned(4)				\
33def8498fdde1 Joe Perches    2020-10-21  62  		__section("_ftrace_branch")		\
a15fd609ad53a6 Linus Torvalds 2019-03-20 @63  		__if_trace = {				\
2bcd521a684cc9 Steven Rostedt 2008-11-21  64  			.func = __func__,		\
2bcd521a684cc9 Steven Rostedt 2008-11-21  65  			.file = __FILE__,		\
2bcd521a684cc9 Steven Rostedt 2008-11-21  66  			.line = __LINE__,		\
2bcd521a684cc9 Steven Rostedt 2008-11-21  67  		};					\
a15fd609ad53a6 Linus Torvalds 2019-03-20  68  	(cond) ?					\
a15fd609ad53a6 Linus Torvalds 2019-03-20  69  		(__if_trace.miss_hit[1]++,1) :		\
a15fd609ad53a6 Linus Torvalds 2019-03-20  70  		(__if_trace.miss_hit[0]++,0);		\
a15fd609ad53a6 Linus Torvalds 2019-03-20  71  })
a15fd609ad53a6 Linus Torvalds 2019-03-20  72  

:::::: The code at line 63 was first introduced by commit
:::::: a15fd609ad53a631a927c6680e8fb606f42a712b tracing: Simplify "if" macro code

:::::: TO: Linus Torvalds <torvalds@linux-foundation.org>
:::::: CC: Steven Rostedt (VMware) <rostedt@goodmis.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
