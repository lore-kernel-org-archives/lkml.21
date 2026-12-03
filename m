Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296442;
	b=1J1Vb+1MdgaT1Zj61MdI130RYvxlaI4NaX3YCSEnyg68Q7kVl4kGo5Q0ItyNJQC9ehME
	 BaDC8HdcXzsjYzRLknU3CPaa7Yh4DjgKZn05XPHbApfH2Snvv4rAmHfDi7X14iztp9jyP
	 I5aRwbCZBF4g+n+bi4G/4vQ4tAZYctLhn42kikK/9f94Db/mdDd7En327oPmsg7qwsYiW
	 gtWKGEvUuQb2kuk8kEW1poJ9TA1wOyNkGXrCvPxhEh0VZpNNpxq+JiSscRkMa7YhEBJNB
	 7MtuObyMGEZqkJ+0uOMb2Lrm0ybevEEIjQ/fKefcihIMdh4K3rVmHyBGx7PXD97+cVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296442;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=a3b0BNX0NNImJ/TwbZ/3UqWCmW+4/WfEskb32qrIgK0=;
	b=P8bMfdC8LRe1hcJ7nSIg367ye4AHBpfCBpCf8pR/H6Ky9eO+dD1zLGzm3jghw3YoN3bf
	 w8LPMAjbaYKh8T4zhbkK/nicC/9AVl7oWjr9+TuNN5KCtqciCRZRCGbemFck7DQ0W0qsi
	 AsIwV0nW3/vJNTpktfGnAbgoVNAkGxEzy8crZwS4uxxbr7Q1IqjKHBpX5HpWqvGKudnsE
	 aPoRvI+dY4ECIQyu1kByud4MuDOx936Q6A33SekbIUcXXySYag3ege/B/TQmavKV4xevD
	 9geMitSWyinBC3eLR0tmlpqKH+R9zxfVz1VlP+eIePoPeiTh1NCW85Pa1Mnvb7dFLhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="fFUM/RnD";
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC452606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 11:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC452606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFUM/RnD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796296442; x=1827832442;
  h=date:from:to:cc:subject:message-id;
  bh=a3b0BNX0NNImJ/TwbZ/3UqWCmW+4/WfEskb32qrIgK0=;
  b=fFUM/RnDstKk9pAMUHZhwHU/vDgDxjz1g+x8K4hrrVyKuYch+Ns0M4tY
   q8hAQNWzZV0QRuXIgN2TR9h1yW/01pHcXZ9Zih3NfO6OWKz3DLA0Q0yzN
   q4DfBOx5dCBaT3L7xUbrwmMCeNLRk0w8frEV10uZyHqshlf8iT+qk+P3/
   GsXDxCNbqiuGrY8ePtcOcOppyTpylZr3RYlywhPjBtVNk8tk5NjEejjom
   z5J0F+5XW3TpzmBea9A0C7PNwCulL0N6S212tVi5zLkMALVTzQUyKgzfJ
   49jaujuWwS0JnIrYeh6xFb9MiL36fITnii9FdHFTHz59M9wDxuoFifBI9
   g==;
X-CSE-ConnectionGUID: 6jiNPGjVSM+FlNY9H9lGEA==
X-CSE-MsgGUID: 1ZzHaaqqQfaOG4HG94YyZw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5262867"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5262867"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 03:14:01 -0800
X-CSE-ConnectionGUID: 4lfLJCKPQieOwq2uIf0dNg==
X-CSE-MsgGUID: 3fHPS26aSxywMRxrerVeig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="13717743"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 03:13:59 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ4lB-000000003hc-2XPy;
	Thu, 03 Dec 2026 11:13:57 +0000
Date: Thu, 03 Dec 2026 12:13:52 +0100
From: kernel test robot <lkp@intel.com>
To: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: drivers/power/sequencing/pwrseq-pcie-m2.c:149:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261203120400.MUYWGmjV-lkp@intel.com>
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
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 52e7b5bd62bab3851f25d8b70ad7eae9e94aba60 power: sequencing: Add the Power Sequencing driver for the PCIe M.2 connectors
date:   10 months ago
config: sparc-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203120400.MUYWGmjV-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203120400.MUYWGmjV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 52e7b5bd62ba ("power: sequencing: Add the Power Sequencing driver for the PCIe M.2 connectors")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261203120400.MUYWGmjV-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/power/sequencing/pwrseq-pcie-m2.c:149:9: sparse: sparse: Initializer entry defined twice
   drivers/power/sequencing/pwrseq-pcie-m2.c:153:9: sparse:   also defined here

vim +149 drivers/power/sequencing/pwrseq-pcie-m2.c

   147	
   148	static const struct of_device_id pwrseq_pcie_m2_of_match[] = {
 > 149		{
   150			.compatible = "pcie-m2-m-connector",
   151			.data = &pwrseq_pcie_m2_m_of_data,
   152		},
   153		{ }
   154	};
   155	MODULE_DEVICE_TABLE(of, pwrseq_pcie_m2_of_match);
   156	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
