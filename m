Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798780899;
	b=fHFVad/KoOAjRnOA7jxl+Vq0vfcQo8JMhyv4URktM18UhoYgKzWf10N7KZpyLDSGT4VD
	 2ZqAUQf22sMrTzjWhIqHvt565w9KbT/oRm92vXwHKklBfA2dFPNJB0/7s+oRQU0yhe54A
	 9u9BvOMSUUo7RJYPl/vp3UJZMfIJ/pBlEcKAQ0QcdgWMdQ59rpiUJaK+ZBieSjvtRhhgT
	 bxF/zdd0RlqR4WfjnNC/2/5WaFiHRu3S0j2pcvUJfPn3u8Ctnn51yDO34OiyWZ8X1vfVX
	 9E7GagGbKxb4op0cMXWNg7eJnK/qQS2fmkec3BywTbTM+mELnK9DG0D8yZgj6/emm8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798780899;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=SIz+wu4gXFSQDgTRyE7mGIa+6VMaCov7qRqUukiYjPA=;
	b=R2zaObB5KhtBnKrpnyW1UFb38Ee8L5XwI7KS/H8AYP3JxafihBJdRmXKylSEZTnVwsWM
	 veQtP3Lk2xr8Tb58yxrpLeIRuoJ10WU4dfEMa0Dtgd3AakSFzHWqoRrGx9O3+DtA0Uj5Y
	 gB0ciCZW/AOX3QWzp0sl/neDq4rMD+lLQkYN9NBAvADcG/sIU0Pa9qlUzrwtPGwRxBM4g
	 DMxfEeayWX0UpI3SpcUyiR20jf1cgUTmTB738rywh4r/qZbfJ1GQm7FrMh04SOfyn7bKF
	 OOCq/2JYt7w+XSMbUBAd091aZjMBzgRqIwmm59dhWKXJWaxtPlDqzdKmub1KVOkqzuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gspJaSud;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D4D6606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 05:21:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D4D6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gspJaSud
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798780898; x=1830316898;
  h=date:from:to:cc:subject:message-id;
  bh=Ukob9EwAG3I5Hxtv40GcqlAaw4FT77E5paAnJKDypoQ=;
  b=gspJaSudddfmAFRmQ72YgZyWgvchXqlsVGvDdp3LCA3mD4Izlf1jsCCQ
   4Zb0VZacr3RFdUkCMbhVcKJzdWRQQaBQwerQACOfugNX3VfTk5K5lnYTu
   bh0S+viF5JqJ7zZgqkm7Q028eWppaZLaXCGG1v9AgGUpWo2ZMChbQmDQd
   HLvFs2fiJrSPQz6pfedFx8YHpqu/5D4eO5nd8+dbp9lV64YnHd50BymE+
   CjNGk9RIQQtTuiA9AIW2bJjTr1a4C8oPgZDytFD5cfM1lHX3WCeCvweZi
   sgH90BcoMMKHwEhDop2/XZdRoDB9tecaPQTIh+aQVquBHYtqDiIQw2cSg
   g==;
X-CSE-ConnectionGUID: 3vd/KQA1SQWc7dfZdmFniw==
X-CSE-MsgGUID: PcBcr7IwTr+Z4ds2pMMwbw==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="2413807"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="2413807"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 21:21:37 -0800
X-CSE-ConnectionGUID: ACqVSLUUTxOyB1hQ34mwkQ==
X-CSE-MsgGUID: ToqetbY9QbyGevkQZKOhnA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="22776518"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 31 Dec 2026 21:21:35 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjV52-000000000oN-3GrT;
	Fri, 01 Jan 2027 05:21:32 +0000
Date: Fri, 01 Jan 2027 06:20:58 +0100
From: kernel test robot <lkp@intel.com>
To: Eduard Zingerman <eddyz87@gmail.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Alexei Starovoitov <ast@kernel.org>
Subject: {standard input}:8780: Error: operands mismatch -- statement
 `sub.l -112(%fp),-172(%fp)' ignored
Message-ID: <20270101061514.szAOnywW-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: bbc631085503a7fde9617be18b0657cc9a83910a bpf: replace min/max fields with struct cnum{32,64}
date:   8 months ago
config: m68k-randconfig-r2106-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101061514.szAOnywW-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101061514.szAOnywW-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: bbc631085503 ("bpf: replace min/max fields with struct cnum{32,64}")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101061514.szAOnywW-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/linux/bvec.h:10,
                    from include/linux/blk_types.h:10,
                    from include/linux/writeback.h:13,
                    from include/linux/memcontrol.h:23,
                    from include/linux/bpf.h:32,
                    from include/linux/bpf-cgroup.h:5,
                    from kernel/bpf/verifier.c:7:
   include/linux/highmem.h: In function 'clear_user_pages':
   include/linux/highmem.h:234:63: warning: parameter 'vaddr' set but not used [-Wunused-but-set-parameter=]
     234 | static inline void clear_user_pages(void *addr, unsigned long vaddr,
         |                                                 ~~~~~~~~~~~~~~^~~~~
   Assembler messages:
>> {standard input}:8780: Error: operands mismatch -- statement `sub.l -112(%fp),-172(%fp)' ignored

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
