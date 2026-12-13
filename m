Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168748;
	b=0xNOfMIbkkCPmKaoeKNV+U0Py/eCagl+30r+eNesHInJh8sX93IOPTnxoacUF6D8Ovnk
	 R1bR4Lizp2zlDrRva4BQOKhSkgmqU0Bm3XnPDh6bTdqNsrE6b9HGDdZwjOptSbyTyCYMJ
	 YS7btCRZS+QzyVFmf9Y5YTpjsCbHGu4HJcLqtiRccEKYxnLUySKz7ABjVYeR9I4w2JxpP
	 M8nXFE93rYumL1Tn4ckevOhPn5kZlDja6ppF2BC6bmAlzhAFWNFWrRGmuB42eQ4x3QFnW
	 uP/fTRCLDfC0INFqOeR2PhN/i6Y/DfXTmgptcfHH6ZQJIgsnU73dtVpS1OAtRb6cdjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168748;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9ZRRgzdNYgIpDlQ3btgHtqzRLuMAQtWYh/znG+pBDPQ=;
	b=RE1MdzVcIkD/a15nyRQplAPgX1yUhYw51S4NOpPkQdqIoKZHUrYeDnoeZ0czZST3JF3H
	 7DK5wZboNBWrT0gy1UVUwRuep4PuWSrVLg4w/Yhrg91hCBwtnApqqlfwLlTKTEqdrl+2o
	 J9tYgUzMJdNf1XEjcc/OofmDYBwLCjVl8Qy6v9xPTORSI5tBYo180AnE+LO5UnLkbTzk4
	 cRaQsisB00GGt6ejo73Q6CszsDWlGOD4ZhKE5PPprnCcb/Cm+1nTzswDswEorBIeklAJn
	 WmeZUKc16byYvEvZi3xiFaqQGR+7v3Xqr5GRq+PKiFknqT/eFCyG3a6t2lslj/yzxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="L/jGO5Mi";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59D6D606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:32:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59D6D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L/jGO5Mi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797168747; x=1828704747;
  h=date:from:to:cc:subject:message-id;
  bh=9ZRRgzdNYgIpDlQ3btgHtqzRLuMAQtWYh/znG+pBDPQ=;
  b=L/jGO5MiQhtfUt1Fmiu9hTqruK/FALXau2P0NmYPZnOiect2SKKVkcdY
   kFPab7LB/jOWIKkbzbAbcj2Yj4dNpZoS/zU2Wj3oDl8AQjGy7ETYA9JCZ
   x8YQcR9ayJEB1Kflii3QLdZBLq47TeKLH3BfwtfkcKGCyKr7E0VmqUHvL
   sGdL017cObQPWWeuT4RvXlaajf3+excBODrVDFWxSrSApyvwapN9KP4E8
   9ad5nJrud8cmkD90tK/hrL5EwAGFDxZdRrNUZU3l7C3oGppwjvEbEOx+h
   THYhOsIkfC0ye/8YleY1bZWW1qu3FNL9XQ78kMq44g6OXOINg8aznIqm0
   g==;
X-CSE-ConnectionGUID: 1xSUsYH6RFWVDRfMkzgNeQ==
X-CSE-MsgGUID: SnubKetKSY+4i2CIrFR5cQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6224342"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6224342"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:32:26 -0800
X-CSE-ConnectionGUID: cTwwnTL8T7qMUAdnmmX6pA==
X-CSE-MsgGUID: GjKmN8n3RfqklfWyFtrqqg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16265277"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 13 Dec 2026 05:32:25 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcjgd-000000002YT-13qo;
	Sun, 13 Dec 2026 13:32:23 +0000
Date: Sun, 13 Dec 2026 14:31:36 +0100
From: kernel test robot <lkp@intel.com>
To: Florian Fuchs <fuchsfl@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: arch/sh/include/asm/uaccess_32.h:204:1: error: impossible
 constraint in 'asm'
Message-ID: <20261213142050.7oFDbKNU-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Florian,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
commit: 8b5dba9ea4a3f5ed994f03d6ca7686c49491b426 sh: uaccess: Require offsettable operands for 64-bit user access
date:   10 weeks ago
config: sh-randconfig-2002-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213142050.7oFDbKNU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8b5dba9ea4a3 ("sh: uaccess: Require offsettable operands for 64-bit user access")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213142050.7oFDbKNU-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/sh/include/asm/uaccess.h:77,
                    from include/linux/uaccess.h:13,
                    from drivers/gpu/drm/drm_property.c:24:
   drivers/gpu/drm/drm_property.c: In function 'drm_mode_getproperty_ioctl':
>> arch/sh/include/asm/uaccess_32.h:204:1: error: impossible constraint in 'asm'
     203 | ({ \
         | ~~~~
     204 | __asm__ __volatile__( \
         | ^~~~~~~~~~~~~~~~~~~~~~~
     205 |         "1:\n\t" \
         |         ~~~~~~~~~~
     206 |         "mov.l  %S1,%2\n\t" \
         |         ~~~~~~~~~~~~~~~~~~~~~
     207 |         "mov.l  %R1,%T2\n\t" \
         |         ~~~~~~~~~~~~~~~~~~~~~~
     208 |         "2:\n" \
         |         ~~~~~~~~
     209 |         ".section       .fixup,\"ax\"\n" \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     210 |         "3:\n\t" \
         |         ~~~~~~~~~~
     211 |         "mov.l  4f,%0\n\t" \
         |         ~~~~~~~~~~~~~~~~~~~~
     212 |         "jmp    @%0\n\t" \
         |         ~~~~~~~~~~~~~~~~~~
     213 |         " mov   %3,%0\n\t" \
         |         ~~~~~~~~~~~~~~~~~~~~
     214 |         ".balign        4\n" \
         |         ~~~~~~~~~~~~~~~~~~~~~~
     215 |         "4:     .long   2b\n\t" \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~
     216 |         ".previous\n" \
         |         ~~~~~~~~~~~~~~~
     217 |         ".section       __ex_table,\"a\"\n\t" \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     218 |         ".long  1b, 3b\n\t" \
         |         ~~~~~~~~~~~~~~~~~~~~~
     219 |         ".previous" \
         |         ~~~~~~~~~~~~~
     220 |         : "=r" (retval) \
         |         ~~~~~~~~~~~~~~~~~
     221 |         : "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
         |         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     222 |         : "memory"); })
         |         ~~~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess_32.h:136:17: note: in expansion of macro '__put_user_u64'
     136 |                 __put_user_u64(x, ptr, retval);         \
         |                 ^~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess.h:72:17: note: in expansion of macro '__put_user_size'
      72 |                 __put_user_size(__pu_val, __pu_addr, (size),    \
         |                 ^~~~~~~~~~~~~~~
   arch/sh/include/asm/uaccess.h:20:33: note: in expansion of macro '__put_user_check'
      20 | #define put_user(x,ptr)         __put_user_check((x), (ptr), sizeof(*(ptr)))
         |                                 ^~~~~~~~~~~~~~~~
   drivers/gpu/drm/drm_property.c:485:21: note: in expansion of macro 'put_user'
     485 |                     put_user(property->values[i], values_ptr + i)) {
         |                     ^~~~~~~~


vim +/asm +204 arch/sh/include/asm/uaccess_32.h

9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  178  
0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  179  #if defined(CONFIG_CPU_LITTLE_ENDIAN)
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  180  #define __put_user_u64(val,addr,retval) \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  181  ({ \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  182  __asm__ __volatile__( \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  183  	"1:\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  184  	"mov.l	%R1,%2\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  185  	"mov.l	%S1,%T2\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  186  	"2:\n" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  187  	".section	.fixup,\"ax\"\n" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  188  	"3:\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  189  	"mov.l	4f,%0\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  190  	"jmp	@%0\n\t" \
0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  191  	" mov	%3,%0\n\t" \
0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  192  	".balign	4\n" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  193  	"4:	.long	2b\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  194  	".previous\n" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  195  	".section	__ex_table,\"a\"\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  196  	".long	1b, 3b\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  197  	".previous" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  198  	: "=r" (retval) \
8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  199  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  200          : "memory"); })
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  201  #else
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  202  #define __put_user_u64(val,addr,retval) \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  203  ({ \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10 @204  __asm__ __volatile__( \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  205  	"1:\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  206  	"mov.l	%S1,%2\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  207  	"mov.l	%R1,%T2\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  208  	"2:\n" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  209  	".section	.fixup,\"ax\"\n" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  210  	"3:\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  211  	"mov.l	4f,%0\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  212  	"jmp	@%0\n\t" \
0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  213  	" mov	%3,%0\n\t" \
0fb19dcb64ec4bd include/asm-sh/uaccess_32.h      Stuart Menefy 2007-11-30  214  	".balign	4\n" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  215  	"4:	.long	2b\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  216  	".previous\n" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  217  	".section	__ex_table,\"a\"\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  218  	".long	1b, 3b\n\t" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  219  	".previous" \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  220  	: "=r" (retval) \
8b5dba9ea4a3f5e arch/sh/include/asm/uaccess_32.h Florian Fuchs 2026-07-16  221  	: "r" (val), "o" (__m(addr)), "i" (-EFAULT), "0" (retval) \
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  222          : "memory"); })
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  223  #endif
9b01bd9ee640884 include/asm-sh/uaccess_32.h      Paul Mundt    2007-11-10  224  

:::::: The code at line 204 was first introduced by commit
:::::: 9b01bd9ee6408846c0553c03fb4b864353a845c9 sh: Split out uaccess.h in to _32 and _64 variants.

:::::: TO: Paul Mundt <lethal@linux-sh.org>
:::::: CC: Paul Mundt <lethal@linux-sh.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
