Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798771536;
	b=J10JalMyIk+Cliyevj3aubsrdups1ldGGI2pDUKk/jK5gmmulye6bod2OVBuUN9o4IQs
	 r8vgrgz++PnqiQRjHO1FsW4hckPHBF9k9U8SnGxjg3KVFCUySLfqzJUfTQdb3//bPsQ5+
	 cQrzNGloATTv1czz8FtP+Wsv/mLgUIlIPS7HSR205Og6KEpXZUGVIMdyTOQbzpiGhaak7
	 5/AlKNIsZ2Mgyuxgt2rQ2OzMhc7jj+IWIoIc+FSTqPssM7RKEdNC3qH1tlsp8px9JZxs8
	 QYwmiduBtDhWsuLdIgbPPQbkh1W1Q81hpXu96YAb2ffP2ps7mAqugZPmWNX8Sp9jVoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798771536;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=yPcL+Q+tojrBKRqlFzv+cJfC5NLTNcRXSEnQq9mV0AY=;
	b=zIufi7kSTgREjLilEWg25aRBgpOsjoGQFf9JXMKA5GzBqWSnMVA9ZiHETIA7oyL1g/vb
	 NFxFkPFeDtAEgaMx447lOStpHx95qpRJD2vCV/nicEynRD6EuUj5L+FmYJrth/WnptLXr
	 Icgmp2UM7I/DNWAs89wMgIYSa7pQt2S7tHi0SDgiN25Ks08l+LmFbjocU4mlQVT63xPRN
	 iFfl85Az0ZL3ex+PFYnrY4gG7tomo4B0NugwcpYgm3TQQf+1Un0vAQTgz0wDgjTZ4sbyC
	 5sBCsosOJ0dOiKhsm5v6PoNEtP8KG37pygMLe05U51czciKzkHoNsaZd4lQC2AOYK8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmAAAwgg;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CA6606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 02:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DmAAAwgg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798771536; x=1830307536;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=yPcL+Q+tojrBKRqlFzv+cJfC5NLTNcRXSEnQq9mV0AY=;
  b=DmAAAwggH+Jo/vMA/Jfxg9F8LZIfPDw+IKFbVWq/23WIC7EA3WfoBxhw
   pEQ/wRGg6cybzH+qUJ/ufgvrqoy826p6qiOOv+gmeQYaxm/WK5DYSFmVF
   +QfdYu7k5eITMDS6o9Wg8h0Jt3z0HRUVnXpACpsA2uepQCaOijbrAFbzO
   jt9MpXU0J06/W9LhkJ8SfT2GFcIraLU/sz5wDb+V/8aSfoRj1DmQ79NFe
   3KSP/NHDTlhIhW3FvGpkuCLaNIZS+n7sxzYlm7gKeBDH23Mze/gePensT
   M9jWrQyAViCi6duOT5DAxcuXA+cMJPa3Y9KK1apBPHy7DTiZxawUBe8nm
   A==;
X-CSE-ConnectionGUID: en9yuU8qQPisB8pllFMYiA==
X-CSE-MsgGUID: eBz9EEWRTVCzIajDKyLDvA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7704028"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7704028"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 18:45:35 -0800
X-CSE-ConnectionGUID: n2UydWVvTaaQ0a50B3Q4rw==
X-CSE-MsgGUID: ooUMmgusSn+lJEOqtnbj6w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="20860845"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 31 Dec 2026 18:45:32 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjSe2-000000000ln-1E3l;
	Fri, 01 Jan 2027 02:45:30 +0000
Date: Fri, 1 Jan 2027 03:44:47 +0100
From: kernel test robot <lkp@intel.com>
To: Han Gao via B4 Relay <devnull+gaohan.iscas.ac.cn@kernel.org>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Drew Fustini <fustini@kernel.org>,
	Kornel =?utf-8?Q?Dul=C4=99ba?= <mindal@semihalf.com>
Cc: oe-kbuild-all@lists.linux.dev, Han Gao <rabenda.cn@gmail.com>,
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] riscv: cpufeature: Disable Ssqosid when srmcfg is not
 accessible
Message-ID: <20270101033826.bgoWnVZl-lkp@intel.com>
References: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>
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
In-Reply-To: <20261231-riscv-ssqosid-probe-v1-1-0de6118995a2@iscas.ac.cn>

Hi Han,

kernel test robot noticed the following build errors:

[auto build test ERROR on f69035c81d74357401522b7e4275fa6d7f482a85]

url:    https://github.com/intel-lab-lkp/linux/commits/Han-Gao-via-B4-Relay/riscv-cpufeature-Disable-Ssqosid-when-srmcfg-is-not-accessible/20261231-233009
base:   f69035c81d74357401522b7e4275fa6d7f482a85
patch link:    https://lore.kernel.org/r/20261231-riscv-ssqosid-probe-v1-1-0de6118995a2%40iscas.ac.cn
patch subject: [PATCH] riscv: cpufeature: Disable Ssqosid when srmcfg is not accessible
config: riscv-randconfig-2002-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101033826.bgoWnVZl-lkp@intel.com/config)
compiler: riscv64-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101033826.bgoWnVZl-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101033826.bgoWnVZl-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   arch/riscv/kernel/cpufeature.c: In function 'riscv_ext_ssqosid_validate':
>> arch/riscv/kernel/cpufeature.c:392:25: error: expected ':' before '_ASM_EXTABLE'
     392 |  asm goto("1: csrr t0, " __stringify(CSR_SRMCFG) "\n"
         |                         ^
         |                         :
     393 |    "2: csrw " __stringify(CSR_SRMCFG) ", t0\n"
     394 |    _ASM_EXTABLE(1b, %l[fault])
         |    ~~~~~~~~~~~~          
>> arch/riscv/kernel/cpufeature.c:394:17: error: invalid suffix "b" on integer constant
     394 |    _ASM_EXTABLE(1b, %l[fault])
         |                 ^~
>> arch/riscv/kernel/cpufeature.c:395:17: error: invalid suffix "b" on integer constant
     395 |    _ASM_EXTABLE(2b, %l[fault])
         |                 ^~
>> arch/riscv/kernel/cpufeature.c:399:1: warning: label 'fault' defined but not used [-Wunused-label]
     399 | fault:
         | ^~~~~


vim +392 arch/riscv/kernel/cpufeature.c

   387	
   388	static int riscv_ext_ssqosid_validate(const struct riscv_isa_ext_data *data,
   389					      const unsigned long *isa_bitmap)
   390	{
   391		/* Firmware may list Ssqosid without setting mstateen0.SRMCFG */
 > 392		asm goto("1:	csrr	t0, " __stringify(CSR_SRMCFG) "\n"
   393			 "2:	csrw	" __stringify(CSR_SRMCFG) ", t0\n"
 > 394			 _ASM_EXTABLE(1b, %l[fault])
   395			 _ASM_EXTABLE(2b, %l[fault])
   396			 : : : "t0" : fault);
   397	
   398		return 0;
 > 399	fault:
   400		pr_warn_once("Ssqosid detected in ISA string, disabling as srmcfg is not accessible\n");
   401		return -EINVAL;
   402	}
   403	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
