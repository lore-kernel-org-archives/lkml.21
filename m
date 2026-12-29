Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798577471;
	b=48MrvXqg2deV7LSonakNyRlP9b1KYDVjW/fxQ6ez7C6bWhsJnMorHiHithYTip8eUrCF
	 Waa/qm8dOP+kRks2d7o5z7ZZrCa1zPnEytNdz/IDKYDNm42XeIOYeDO/LkhkMLUOOnEFj
	 YkBTkuZKqgTQH/YEMmF4T6QqJX+lAPQ9L0GrezZGMzZCODWEIHNTki4QYKJKC53qvkyG5
	 4d6ULVug0PG/KHBQR/OhviBOOPaKR/O00nOGRw88983Cmvy5U5ZrkXzk/TBiDPamJY6WP
	 ewZ6oJDj8v+q0H0xkPr5rMU74iWmctXVqUh3F0SnBwX6VBzLK88fhYytmbl3Kdu6vCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798577471;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=HpQPQGFWn60ofdRi9XlzwdV3BUDEv0yncmZkXSjvyOs=;
	b=qokMevu2F/7UQ4vMse0s9rQLdUXwaoxWACYu/F8JZxLNU6ZlnSYRzZGe0CkLHgyMqB6P
	 tpsuMnRWtSE53qWBdoXPa8dQNElnxRXo5Ab39g25IBloRyW03sTBKHRFRtAFnP0L4lOV4
	 QECPevi7rCuOxNvyU2yP4aIXX4H9soHbs2BDQNGiqW9qpFExht8bwON17ZqkpYGmkSc7D
	 zeVdCN/Wh9lmyRn+DFIbyb4HkcrWqPBPq3NWQSiPsWxk3YLs5T3plzlH4Z4YAh5o1bJ7f
	 xZETNpZlc7lQy/gmimREo4DWb/LmEhqbr6R53qxlaFj/t+AOfCp8wt4d1z/cG2Sva2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TGQuKc5b;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E12606A335;
	Tue, 29 Dec 2026 20:51:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E12606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TGQuKc5b
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798577470; x=1830113470;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=HpQPQGFWn60ofdRi9XlzwdV3BUDEv0yncmZkXSjvyOs=;
  b=TGQuKc5b7MtctIIem33/XG5bYk3LXOCxc7IMi3FIwn01i4ulyn+6CMpI
   CoU3KvcpNVYPpaU5mjB/lgvpVG8sxW8+WQFa9iocc+jSFobHrnOOedzQ3
   f6hsbEebokEqa1f8xv1Nx2jgNRJCeGMCGnCUum+9WRfDLghUheVM/Xcjx
   k07l+hx9/IRyu8jo+Q4e9/kyszvLrb0LAWw4hBbpv/gMx0/uTKl4yopOQ
   ehFpTb92EEWCDVdTOUV3hqr5GhG6obgKriH53pOAWEbsk3NIeEnZl3ppf
   UzE4BTD4Ydsrz7ic61GuehTEpwdiAVgOpT58SibTOWU7WetT/aaBIIZt4
   Q==;
X-CSE-ConnectionGUID: e9MEkB7ARjKYPP3BaqNmGA==
X-CSE-MsgGUID: bw3RrXoIRN6SRQkPjV63Yg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7454991"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7454991"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 12:51:10 -0800
X-CSE-ConnectionGUID: fjOyYPuTQuStUQilQWYT9g==
X-CSE-MsgGUID: Tj2G8y2XRweKh1dswmmd+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20811433"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 29 Dec 2026 12:51:07 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xie9w-000000004LL-1uTN;
	Tue, 29 Dec 2026 20:51:04 +0000
Date: Tue, 29 Dec 2026 21:50:37 +0100
From: kernel test robot <lkp@intel.com>
To: Hongxing Xu <xing1989093@163.com>, loic.poulain@oss.qualcomm.com
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	mhi@lists.linux.dev, jeff.hugo@oss.qualcomm.com,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Add ACPI reset support
Message-ID: <20261229214455.tt1Tq2wu-lkp@intel.com>
References: <20261229134953.1162-1-xing1989093@163.com>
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
In-Reply-To: <20261229134953.1162-1-xing1989093@163.com>

Hi Hongxing,

kernel test robot noticed the following build errors:

[auto build test ERROR on v7.4]
[also build test ERROR on linus/master next-20261229]
[cannot apply to mani-mhi/mhi-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongxing-Xu/bus-mhi-host-pci_generic-Add-ACPI-reset-support/20261229-214953
base:   v7.4
patch link:    https://lore.kernel.org/r/20261229134953.1162-1-xing1989093%40163.com
patch subject: [PATCH] bus: mhi: host: pci_generic: Add ACPI reset support
config: x86_64-rhel-9.9-rust (https://download.01.org/0day-ci/archive/20261229/20261229214455.tt1Tq2wu-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229214455.tt1Tq2wu-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229214455.tt1Tq2wu-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/bus/mhi/host/pci_generic.c:1229:40: error: passing 'const char *' to parameter of type 'acpi_string' (aka 'char *') discards qualifiers [-Werror,-Wincompatible-pointer-types-discards-qualifiers]
    1229 |         status = acpi_evaluate_object(handle, method, NULL, &buffer);
         |                                               ^~~~~~
   include/acpi/acpixf.h:557:20: note: passing argument to parameter 'pathname' here
     557 |                                                  acpi_string pathname,
         |                                                              ^
   1 error generated.


vim +1229 drivers/bus/mhi/host/pci_generic.c

  1216	
  1217	static void mhi_pci_acpi_reset(struct mhi_controller *mhi_cntrl)
  1218	{
  1219		struct pci_dev *pdev = to_pci_dev(mhi_cntrl->cntrl_dev);
  1220		struct acpi_buffer buffer = { ACPI_ALLOCATE_BUFFER, NULL };
  1221		const char *method = mhi_pci_probe_acpi_reset_method(pdev);
  1222		acpi_handle handle = ACPI_HANDLE(&pdev->dev);
  1223		acpi_status status;
  1224	
  1225		/* acpi_evaluate_object() allocates and takes ACPICA locks: unsafe here */
  1226		if (oops_in_progress || !method)
  1227			return;
  1228	
> 1229		status = acpi_evaluate_object(handle, method, NULL, &buffer);
  1230		if (ACPI_FAILURE(status)) {
  1231			dev_err(&pdev->dev, "failed to execute ACPI %s: %s\n", method,
  1232				acpi_format_exception(status));
  1233			return;
  1234		}
  1235	
  1236		kfree(buffer.pointer);
  1237	}
  1238	#endif /* CONFIG_ACPI */
  1239	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
