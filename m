Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556537;
	b=RYbZp/C3sLbNi2N7Ji1mQKTzHviOxQX7J5r98tCYVDVnMw1/XYTms3YcL7eZXmYMYxXu
	 2mYCFyataxdCI4kBX1ga1OcpiMFEBS6bHUJARzjmssn/3cSoEY51FM7eQ71RFNhrAg/zd
	 UeCPehnw9MUEQlOz+zbtZWk4nDj5ET/r4HIBxw1kVDTFty9WKH3plW14cM3vDRFWNLYah
	 r0/CAtuRihC7K23AoMaxeapqunnp9OMwrfoF7IzacLrGnhcIVO/DttUYpHdNitp7fN/4e
	 HZ/0/YZ4XITF8NGyVgR+LWwD2LiFJdx+BdtjLxcmjHB/1+5CisvaAA653dA8DXlB96g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=/u2pseQZuzrwMFoMnQRwOOiao/+hlP9IwfpCLDUEAPk=;
	b=X9/NDbV0E8+ej+s2lNORU/wfVZH8FRisxT809xRMXe4sC2XV88QrlhxdKchuGsSunBTu
	 n9na7CzZWkuNjJh0SZ2IBT9cjBMBiLfzdfkX+U9CiGJcLQ09aZ+zjafZg1H4uUpIv8DY4
	 vOz0Ub1VytMH2/M6NpsYjSoMP25sNvLBVKXIRBNCW1tdeZZETpL8X8U/HaxtdL7KWaDvS
	 mj9m6hGj+sKwdDy6oMUtnvLzfPnTa9SxJ6O85AhWHyi1Q47pNFfwoac5jGiaXBL8a2E9j
	 plsbHVYg6ALf6VZOh+84/1ZSPUg5OAf1nZAedWPiaW//0c7f3BLP2ar5rbs+5Llr3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TKhsxH+2;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44572606A324
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44572606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TKhsxH+2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id;
  bh=/u2pseQZuzrwMFoMnQRwOOiao/+hlP9IwfpCLDUEAPk=;
  b=TKhsxH+29PEVD58tOA5PPyBvxnS7VL89PVzS00Ki/KoBp4hSdiSefg7D
   kJ8xylBMEA0Su7F8a+N+0Z6Q74qka1mrBPQlgGv6DxIfwGnzf/L+ei5pu
   StnpgubkX4YdkoPpCaNkT2DTuDNQOR23EfYfulsdbnEwBoFB2RXez0WKq
   3YlOpVTmP5liXgTI2zhtTSzfnyPDuOnH/EBF9sC5EEMpKZzPT0vHTCTVM
   A+BHLzOztAuQAMU+ZI7Vhxpe2rOoZkggQ44+wjxqxaOy5BuHlKj5tbLI/
   o5ZbVNwhaCMRhBgHTT8+dFFdwF2v/y+dxpiTi+1/r8yzUPPyzkw1sj7XX
   A==;
X-CSE-ConnectionGUID: pR2wlZzZSj6h9ACKmBSG4g==
X-CSE-MsgGUID: CADp8Q0FS0aMZv1ZqmdyfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498707"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498707"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:56 -0800
X-CSE-ConnectionGUID: oIgxEAB2QkmimoBMauvqNA==
X-CSE-MsgGUID: jcVw876kTiaE0dmhW+6YOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804113"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:55 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQH-000000004x4-28Z0;
	Sun, 06 Dec 2026 11:28:53 +0000
Date: Sun, 06 Dec 2026 12:28:11 +0100
From: kernel test robot <lkp@intel.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>
Subject: include/linux/bitfield-fix-width.h:74:20: sparse: sparse:
 cast truncates bits from constant value (ffff0000 becomes 0)
Message-ID: <20261205002336.tWBfTHXk-lkp@intel.com>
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
head:   c3500c5ef648855b0063e763d3847688fe68711d
commit: 1c88ceb09d5e5506456a625043bc9b35ce86fc41 bitfield: get rid of __MAKE_OP machinery
date:   2 months ago
config: mips-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261205/20261205002336.tWBfTHXk-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205002336.tWBfTHXk-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 1c88ceb09d5e ("bitfield: get rid of __MAKE_OP machinery")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205002336.tWBfTHXk-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/net/wireless/realtek/rtlwifi/rtl8192se/fw.c: note: in included file (through include/linux/bitfield.h, include/linux/ieee80211.h, include/net/mac80211.h, ...):
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)
>> include/linux/bitfield-fix-width.h:74:20: sparse: sparse: cast truncates bits from constant value (ffff0000 becomes 0)

vim +74 include/linux/bitfield-fix-width.h

    70	
    71	static __always_inline
    72	void le16p_replace_bits(__le16 *p, u16 val, u16 field)
    73	{
  > 74		*p = (*p & ~cpu_to_le16(field)) | le16_encode_bits(val, field);
    75	}
    76	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
