Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796689085;
	b=AIJ3ns0RLLAPHBWCrD/eWb+uLdWjPA7nVEnmUAPuFlyFSudXLb9U1DmoM5SAyPLC2EkW
	 kIg9xplbQQ8kfoQ5ao6lKPZWYbKzbgecU0RKY3xDJZpbCfV2SLtTZiRO6VzmHrkl214/S
	 UgQReHSGw6gRe7dj+TxyayEIFrlSguwW1OafJrBxLeo6tj7YaGA/SL89AVRuDNyC4RG49
	 qR/QKpLXjAtzaoQiPE01KO4Kc1a6XS3HaMW2Ypte8LPOYOW1h50RJ2sAzahI95XOkrs01
	 +ty+ivu/MhmfeDgskKPYBO8T9M4HKbGqR4/Gt+5mxyBZihaIwuMJRrCMXulr0Jq8Kpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689085;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PegGUv3+QNiRJdHdL2+3horSe5J88ujy1Z59kSui+I4=;
	b=SH2niEamP1UQGBwRBH9eNFep/Qsu8wA5+V3ho+cKhuPiQq2KnCWTEVYbqzzArNBSuXez
	 qXKIZOaPUT3f150xXkJbwDrKM0sw/GuAsJWykUkQ6GHa9TBwSvSXA17hzVVFM1+xgxCgQ
	 aJ2GeVd1hz64iNjZTs/hOD9vVlxvTqG9X0H6IFWT6XnIzaQcb7WKe98Fb63OT40YZjPz7
	 H0WTF/YI7Jw91QjJi5OGQNI1WwxnQWklUiw/GQQaRSYt3kTxwAIo7DqZT65OWz0uuE4bH
	 0XiucHFTTf053/NqTXUJYqmCKHxGVe27HOCUw7i/y8bDSF7ZQmgoO3lf7kXBoxbO/DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dPfx5qD3;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FFF5606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 00:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FFF5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dPfx5qD3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796689084; x=1828225084;
  h=date:from:to:cc:subject:message-id;
  bh=PegGUv3+QNiRJdHdL2+3horSe5J88ujy1Z59kSui+I4=;
  b=dPfx5qD3QY+5TWOiDTFuvc6ijqWt9FY6k57msmUiMWTi/kBhHvgQF6j6
   vUKvv66oYORca/KyMieFO+6lgEowCVZl+hYl/+Og3zP/LJSVFOmsjYZdT
   AZzwe64Z0YWra7G3xHZA1SH7l6kO0i5IQqVDC5OAwSpCEftl8UREboGKQ
   XfSf785sizKdYi79o7rTYG2kKSsLvIbEehmvliewVWVB590rjMcyNhupB
   ZH6UTQ6/TuFKjmsk994HyRh6EeVoC6lAHlHHHulND6FwFF4a/CQfVEW5R
   xGsWXQboUzui3JqtSRX/op17cHboXAXrTZJnmtjwxbJXmO+oDGz3thb1y
   Q==;
X-CSE-ConnectionGUID: sCh5yJWsQ/CrSO2uvv9WjA==
X-CSE-MsgGUID: p9Q49c9tTkKsJUhhogYwwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5533592"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5533592"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 16:18:04 -0800
X-CSE-ConnectionGUID: Y8GsdYMUSxidqErlIgtBUA==
X-CSE-MsgGUID: L7HxGgU2TXyfPQEKqOe6Ow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14710971"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 07 Dec 2026 16:18:02 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaiu8-000000005iO-0Pjz;
	Tue, 08 Dec 2026 00:18:00 +0000
Date: Tue, 08 Dec 2026 01:17:20 +0100
From: kernel test robot <lkp@intel.com>
To: Thomas Zimmermann <tzimmermann@suse.de>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
 linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>
Subject: ld.lld: error: undefined symbol: sysfb_primary_display
Message-ID: <20261208010823.4MPa9ACr-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Thomas,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   36727e33dc6a7655d52370afb22696a0b418d70c
commit: c5a8f13f1e476c90f4bc184a58751d3e7ff88f2b efi: Support EDID information
date:   12 months ago
config: loongarch-randconfig-2000-20261207 (https://download.01.org/0day-ci/archive/20261208/20261208010823.4MPa9ACr-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 41615e87e7aabd6a85e3cb2f1bbfaced36e0f9fb)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208010823.4MPa9ACr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c5a8f13f1e47 ("efi: Support EDID information")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261208010823.4MPa9ACr-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: undefined symbol: sysfb_primary_display
   >>> referenced by fbmon.c:1508 (drivers/video/fbdev/core/fbmon.c:1508)
   >>>               drivers/video/fbdev/core/fbmon.o:(fb_firmware_edid) in archive vmlinux.a
   >>> referenced by fbmon.c:1508 (drivers/video/fbdev/core/fbmon.c:1508)
   >>>               drivers/video/fbdev/core/fbmon.o:(fb_firmware_edid) in archive vmlinux.a

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for CAN_DEV
   Depends on [n]: NETDEVICES [=n] && CAN [=y]
   Selected by [y]:
   - CAN [=y] && NET [=y]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
