Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580591;
	b=Z0PjYzYZcn3XKKzoGykh+hhKqiiRVWtNO8r9Yz/nFHmJindoXD+0tmyRdoultp892ygE
	 l+KNZniHSd7iKtAbp9n3nB4lwwHO4fwafOQgUiSz8r8veOTXWOn4THq1MVd+cb3tC3E1A
	 bVwK8f0CiShDBXzwYZwIR+qZUNobpjxd4yAnQNbCf8jLWLQvepaaRbXZz/UJebyBxpFP1
	 RWl7uZtFjMSRgEb8i0JobYV8ymipjup+PiBIK2hWJI5BqQO1MpENYesd3BFMZk5yD7c33
	 W9lEl7hZB/90PTHGVQ8YboAiJ+bl+QXtcM60ahYp6d3gKiQZ7MASwCxsAnHcYh//t4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580591;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=dTRzZ816lqX1Y+Ll/5FDxzXdIhVXiHBCTxWW1AjpVcs=;
	b=adz+Ys/RGxAzuxdydWSij2OTSPlP2UfV38UMSPUCzuJN2lnyUSipda1HafaMS/9RB3vc
	 eeriDCZlox8LKIX14LBH8Km5s8kGJ1qQbCy1h4xaBJWTJ1Q38epz0vxyR2mjDXSLsuL6V
	 jZwKeUf4wZ57gbZuYNXmVTxfrdhBsnlQ3jHFUZrPhcrILLRAYYsQ20ps/kAipgW7+EXu1
	 sdMk95EkoDVbuJD6fnjboxhgOQo6tGBDe0g0dwsksFmmUMJhpW5Gukiu3wCqkhydpiaCl
	 r/hYtAvCVa6cM4+2rqpc6hwR/KbLRVDPAVrRaRfT0ZIc3fQOhbNEiEpRAB3ahgIDm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jiIDDknf;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840BE606A335;
	Tue, 29 Dec 2026 21:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 840BE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jiIDDknf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798580590; x=1830116590;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=dTRzZ816lqX1Y+Ll/5FDxzXdIhVXiHBCTxWW1AjpVcs=;
  b=jiIDDknfpnmSOMlrZjK7/Sx5JgqMoFfParUrqRGVnXxxmYQ/8QefySRA
   d4aPRX9JbaLew2bvhOM9rCl49VnZMNXan64CTILtRz8DtdEWw3AUtIQA6
   qbjBiOuMORQlzA8nfRAyoNzFbo41r08N2iac+B3kCUlZAj2e4P0k1rFeZ
   lIBDDEHBKox7/pnMvh9SbzdgpXjHXjbNkaMoZRHcM/aKhht2I54lcjAYy
   JSSemT1PGUTIqErrd9TX+HX1sur2grn9/VDBGwtLMJQE1p0VWTdT0FxrV
   486hyIgOkfftRcp2M7OTqmuoe/PMvDPd6b9k+EXn5llHRIjtjlSCFP/C6
   Q==;
X-CSE-ConnectionGUID: 6DYKY5dRTTuej+gKxkAsZg==
X-CSE-MsgGUID: CYSLkczMSIejO5ljMHejEg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7402199"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7402199"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 13:43:09 -0800
X-CSE-ConnectionGUID: QZui+fCuT46wrtPH3p8DOQ==
X-CSE-MsgGUID: piwkx84tSlOdIi7uNqeLzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="20618594"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 29 Dec 2026 13:43:08 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xieyH-000000004M3-0U0r;
	Tue, 29 Dec 2026 21:43:05 +0000
Date: Tue, 29 Dec 2026 22:42:29 +0100
From: kernel test robot <lkp@intel.com>
To: Hongxing Xu <xing1989093@163.com>, loic.poulain@oss.qualcomm.com
Cc: oe-kbuild-all@lists.linux.dev, mhi@lists.linux.dev,
	jeff.hugo@oss.qualcomm.com, Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] bus: mhi: host: pci_generic: Add ACPI reset support
Message-ID: <20261229223819.meBrdL7c-lkp@intel.com>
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

kernel test robot noticed the following build warnings:

[auto build test WARNING on v7.4]
[also build test WARNING on linus/master next-20261229]
[cannot apply to mani-mhi/mhi-next]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Hongxing-Xu/bus-mhi-host-pci_generic-Add-ACPI-reset-support/20261229-214953
base:   v7.4
patch link:    https://lore.kernel.org/r/20261229134953.1162-1-xing1989093%40163.com
patch subject: [PATCH] bus: mhi: host: pci_generic: Add ACPI reset support
config: x86_64-rhel-9.9-ltp (https://download.01.org/0day-ci/archive/20261229/20261229223819.meBrdL7c-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261229/20261229223819.meBrdL7c-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261229223819.meBrdL7c-lkp@intel.com/

All warnings (new ones prefixed by >>):

   drivers/bus/mhi/host/pci_generic.c: In function 'mhi_pci_acpi_reset':
>> drivers/bus/mhi/host/pci_generic.c:1229:47: warning: passing argument 2 of 'acpi_evaluate_object' discards 'const' qualifier from pointer target type [-Wdiscarded-qualifiers]
    1229 |         status = acpi_evaluate_object(handle, method, NULL, &buffer);
         |                                               ^~~~~~
   In file included from include/acpi/acpi.h:31,
                    from include/linux/acpi.h:27,
                    from drivers/bus/mhi/host/pci_generic.c:11:
   include/acpi/acpixf.h:557:62: note: expected 'acpi_string' {aka 'char *'} but argument is of type 'const char *'
     557 |                                                  acpi_string pathname,
         |                                                  ~~~~~~~~~~~~^~~~~~~~
   include/acpi/acpixf.h:61:9: note: in definition of macro 'ACPI_EXTERNAL_RETURN_STATUS'
      61 |         prototype;
         |         ^~~~~~~~~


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
