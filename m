Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048356;
	b=Qkt45lv9qSZp21JCoTiSIZXKhidfZxGngoRnpBXO6b/BIMOuPSVPfpyv5nvoCG1hfwon
	 0MnjyKVTqWidjpPFbRtIKEqS9SndahG2q1SNWJL+t6LHV/t92AcV7qCwLPNWIDZlXuyWC
	 mOXKYFwSALcPCHTDx5NAhToRFDU4EGkSXL7O2olG8E22jAYYmas7KI3CkkKGrNVmtusc9
	 rONHoCFXYsNkpu7dVugyA77L70oTZ4UuKhtYildVXmTeYxifhAeS2wGZ3Ox/MsV6kej6D
	 FFglBoni3lwtDf1f0x1hcFVB83iwZ6ygDtf9RvotBEQTCPcyMIEtuiY5E8iEIXPiheQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048356;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=jgyKNXG1x6ypEse6D/oCeSfTaUA6QJu5ZRj6FTqNkss=;
	b=rSkRg1KHtSEQjU4Lke4XMG/MbAj1JyC0ATgpMLsnOp32TIGVsPLjY6kN73lNDXqEhdYV
	 TzocNO8VME+0VLngCyH2b15j6ooEtZOtyDtolYQhoCxKefNDtmqzoNc0ExnOr/oLDciBn
	 vUr9jtt1Px+FHCw64CLBx0DwIba/bRqHui6ODSfkLhPHDK8pzPUOEwj3ECltaVnHSVgES
	 EG/5CB95T6KT+4aMRywdbwDfQBuENuC+M6Xj2pxpskgL0Qwfzguzj2whJvjaFyeECXAwI
	 Ajh2Fhm2HQpZjSYkoNr9nWnNVzVjw2tIrn8Ltvyzz1EUI3AbpUvY8xyRrceZXgzT9pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWz+W7p4;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F8EA606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F8EA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cWz+W7p4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796048357; x=1827584357;
  h=date:from:to:cc:subject:message-id;
  bh=jgyKNXG1x6ypEse6D/oCeSfTaUA6QJu5ZRj6FTqNkss=;
  b=cWz+W7p48tBaISsW5qiY2rPJthrqmAYNKEHy/CwcNlB0SErKRmR9fJye
   8s01ZEWjUuI+0JE9TuHD0Qa0LxlpimM/wfXz/SwkbSu1FNC5NA0YrNGzt
   LWxtT6mnnoKzdAuYcfMGag6W143fArFTgbAc5YlzIsLGRSX5Sho9cZF6M
   W96/iyAAwpuvncHDARHshbOmW1FRHJFF3B+e5i60S9Rc6JT88ef0xtfsv
   Fo1hUHNJWVX4rbVTsutdVGxtrPqr1+RrXlyyUvww2llr3/e1QWM2ykNt5
   +g9WzJjL2fA1VM4AEi1V4YmLnDDKn/rOj9d7veyyWYxyoh5ECpAnIYSzz
   A==;
X-CSE-ConnectionGUID: Ry27N5SRTVygYZZzQ8Ydug==
X-CSE-MsgGUID: RsGDHTq/R72vqz+vfZSfBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4885407"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4885407"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 06:19:17 -0800
X-CSE-ConnectionGUID: d+tK9TrhQ1ivLxmm2cufsA==
X-CSE-MsgGUID: OjY0wZgvT9uACJq1pL2oDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13251671"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 30 Nov 2026 06:19:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY2Do-000000001O2-14tO;
	Mon, 30 Nov 2026 14:19:12 +0000
Date: Mon, 30 Nov 2026 15:18:23 +0100
From: kernel test robot <lkp@intel.com>
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>,
 David Disseldorp <ddiss@suse.de>, SeongJae Park <sj@kernel.org>
Subject: WARNING: modpost: vmlinux: section mismatch in reference:
 ssleep+0x14 (section: .text.unlikely) -> initcall_level_names (section:
 .init.data)
Message-ID: <20261130151700.81w2WJFn-lkp@intel.com>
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
commit: 3fb2d124b64716f16355b9b722b2f062c0702f24 init: do_mounts: use kmalloc() for allocations of temporary buffers
date:   6 months ago
config: xtensa-randconfig-r2105-20261130 (https://download.01.org/0day-ci/archive/20261130/20261130151700.81w2WJFn-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130151700.81w2WJFn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 3fb2d124b647 ("init: do_mounts: use kmalloc() for allocations of temporary buffers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261130151700.81w2WJFn-lkp@intel.com/

All warnings (new ones prefixed by >>, old ones prefixed by <<):

>> WARNING: modpost: vmlinux: section mismatch in reference: ssleep+0x14 (section: .text.unlikely) -> initcall_level_names (section: .init.data)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
