Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818594;
	b=n75za6ZZ4tgPC05StBNd+JcWpfsI9wm/Nk9rhIYoxp1XyTnaw9BRT+hRC02iZCoHSRy4
	 CNnz8J1lg054hNUg7FVePbGwclqpvYcDWqxL+85IokWt77OedXcuxA5s0esx91WWnLa8i
	 B5NlvuvLKftAZ1J0ql+r0qsktn4OCWf5Q05Z78qnJ1tdQ2gCyu4zgr2nv+APDp4qCFSmP
	 CGvWuC//9BbaugZlEIxzBYJcAZNVaOvlt9H9Gf9/Hk4Ubeghe+4WclBGrIc9amp0U2SVL
	 5hc1gOCkM4boeUAGQJTp+u7zYEXg/rpkzMEs8TBZK9l85QyRnb5Km2KsK2mTedzbe9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818594;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=GxTldNv0cq1wqODJugqc+1GIMgLAU5qKmrIY1xgLJtU=;
	b=h68q0XrQn+tOtzkrz2BuOEqwsM4h0wJ03oN+gN89/mwmDrbPCQH7y8ynNGNFHSBgJmF3
	 5u9R1NLHwkWRU2RLpcVgL2te0lNc3d34zgPfsFi8qKGK4lCxciMLmEgQZeV+wJBvOnn6l
	 r5v5FGWVDxk8lXAXvtER0WL8dwqmXQTyA8XjOG66u06r4n623WHaxB6erjhjTPR35zeYU
	 Xc0QvfmHbHiMTuyvyK89cKWQyGg7UL5Dsz/szDmLc4n2XJ7tUT7+81FpvaGVor96g8RsU
	 UT+TrbSsJuEbW0OmOZ1UEH5r7JUqwwIKL8OH48Nk7jRvhjQ9QJAkgFLOSYTV8D5k+/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X631xT3r;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37CBF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37CBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=X631xT3r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797818593; x=1829354593;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=GxTldNv0cq1wqODJugqc+1GIMgLAU5qKmrIY1xgLJtU=;
  b=X631xT3rPmshnwMxzrJaLxW622NHW+n3c4/0o48XHWq70rvsrlONZOFA
   Rw1HT6tcrhoRRiAwToOd4+AlSCIGk6z1enyh+G7HfkF8nprG4bZ1shzjQ
   LOyTHb/JOTFpzcZhZs8TIwQXojFNpXiNcHE9Sv1ezspFCGqubWg8JdkWF
   Qw/lxw597Id+uRV/HCK0U7md2kaUDeLByuamu4HYVlLl8lPbBzikvdUx+
   JHw2Ug66Dla3ldvbKNodyp104fc1ohFSAvFNtovQwHkF1NiUVI6n5Zswa
   agh8LdSpEUrhDlBxmkMBOTEW644eHFaeAZd3ZJROTou+SA4Xo+yNLEafz
   A==;
X-CSE-ConnectionGUID: q3UeUfn9T2OxTrt6tB3g4A==
X-CSE-MsgGUID: dGevQJuwQTiIK1aVW6TL3A==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6908700"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6908700"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:03:13 -0800
X-CSE-ConnectionGUID: uaCttoyDTxOrxx4qml/ubA==
X-CSE-MsgGUID: 2DeNVn/wTkKhkrlbtmqXlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18714885"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 18:03:11 -0800
Date: Mon, 21 Dec 2026 10:03:07 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Lorenzo Stoakes <ljs@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	x86@kernel.org, Ingo Molnar <mingo@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Waiman Long <longman@redhat.com>, yi1.lai@intel.com
Subject: [tip:locking/core] [locking/rwsem]  366f9b2ba4:
 blogbench.write_score 64.4% regression
Message-ID: <20261221022519.4f9f574-lkp@intel.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit



Hello,

kernel test robot noticed a 64.4% regression of blogbench.write_score on:

commit: 366f9b2ba4bc7087c302c50b39f994962b759ccb ("locking/rwsem: Don't let readers retain the lock past a queued writer") https://git.kernel.org/cgit/linux/kernel/git/tip/tip.git locking/core

testcase: blogbench
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 72 threads 1 sockets INTEL(R) XEON(R) 6553P-B (Granite Rapids) with 32G memory
parameters:

	disk: 1SSD
	fs: btrfs
	cpufreq_governor: performance

If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/20261221022519.4f9f574-lkp@intel.com

Details are as below:
-------------------------------------------------------------------------------------------------->

The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261221/20261221022519.4f9f574-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/disk/fs/kconfig/rootfs/tbox_group/testcase:
  gcc-14/performance/1SSD/btrfs/x86_64-rhel-9.4/debian-13-x86_64-20250902.cgz/lkp-gnr-1ap2/blogbench

commit: 
  66fdf3b779 ("Merge branch 'locking/urgent' into locking/core, to merge fixes")
  366f9b2ba4 ("locking/rwsem: Don't let readers retain the lock past a queued writer")

66fdf3b779d88249 366f9b2ba4bc7087c302c50b39f
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
    288912            +3.8%     299938        blogbench.read_score
  61865133           -61.2%   23996246 ±  3%  blogbench.time.file_system_outputs
   8793598            +9.6%    9638051        blogbench.time.involuntary_context_switches
      6863            +3.4%       7094        blogbench.time.percent_of_cpu_this_job_got
     17131            +2.9%      17627        blogbench.time.system_time
      3475            +5.6%       3668        blogbench.time.user_time
   3421716           +53.5%    5253893        blogbench.time.voluntary_context_switches
      7502           -64.4%       2671 ±  3%  blogbench.write_score


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

