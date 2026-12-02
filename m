Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174161;
	b=XtFElzfqf3rOG3gW/bbN7tAGgZynOJXQ8nqQMgwOEIbbrKIPKK1y9HTYMF1gOPlMF1h3
	 D7VdjYDp5tD5fej3/OeATyU/IYiU+6GFfPM5A4v0slvuSLB9MQR1oN8zLJnR3mLPiL0oL
	 PG96dKJUvnsSHvDrHJ131q/5t1v74iiOt3vCqwJELTsVRPSJTGeKnXCskFF5Q6MwCwMPd
	 8C0XRDaRn3c/tXQV+byC/y0VFvU2DQ7Ejtko3VACR6dN54ACyoHNOOClnq7op0FyXA5jQ
	 XwJlfN12ev3hkdGd5OHlsxGsPS086t2aZUg44s1j0MoVB27zhWoxEQa/EsklRQiL1Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174161;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=W/KqXYXo2V6QCenpkIm8sIj4DhyKGLxOVogmvhoZVoE=;
	b=PCb4u1sMIJLO3QOUiljmU1b4X2XBm/UNkHMSwyeaaU7XaAWWhLEHQVruuSLsa+lWIl9o
	 HtI9uv7PAAqnjQWjXe3upd46ofV3YmP0BX2J0LQFUIuob/2yD/2raMe9PxFKotJuWN/nV
	 MiqcIqubCt3TDgjldaB2YHYrrpuKcovmVZVy2BJuUH8imwQ4G5I/RCBQIrvtT/jH4Az01
	 KsuSl+et84E9anNB/k/o9yMzdL9nbDGzHQZP54/2dGY8Syopsk3PfkY2rkEMHHKMh4qSu
	 B1x1i2USv8HAHeil0g5c78fn0NYWxz/3ROHQUV/x1OPqv1MBDI/C8JtrqhJFj+2g2UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IQeUqCaJ;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA185606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA185606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IQeUqCaJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796174161; x=1827710161;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=W/KqXYXo2V6QCenpkIm8sIj4DhyKGLxOVogmvhoZVoE=;
  b=IQeUqCaJDSIjVu2bGoGeKuvH/xlxSiRlL+BHT5XHMyQynowtz4NSd8Jr
   P/BoIywUaEYSTm8u4Opa2IPJp+u+Sc+hjn/EV0e1TTBP8a1RxcWnnUrRm
   3xPB0VG4tY2ZUbQTG2HeZ7Hy15JupWqZpYduOP+s+TwhHLdQ0D1R2y1KD
   zAHqpvj7kPt/QIfdHKLXXuxKXazfr0PkRAIyZSAW/Eaw67VYPgybS10uS
   T0xxSpyx+I74fBcbkU9W8y+NtRm7Chl5li+4X3WpojbUAAUBK0Pcj8cxC
   Ebu7V78O4IVChveMWinfo9w9ZfQGGpSVhrUYQvvsN4GMnGFMUckFskD2n
   Q==;
X-CSE-ConnectionGUID: Foy06zZaSJSBasn3PRvjLQ==
X-CSE-MsgGUID: +g1RzvJyQ56vQ9edv6r24A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4983271"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4983271"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:16:00 -0800
X-CSE-ConnectionGUID: bEa3NnlQQI2YMlmnmF20RQ==
X-CSE-MsgGUID: fI/eYFq+RJOPqJa6Ypi0Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13610916"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 17:15:58 -0800
Date: Wed, 2 Dec 2026 09:15:55 +0800
From: kernel test robot <yi1.lai@intel.com>
To: David Hildenbrand <david@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Pedro Falcato <pfalcato@suse.de>, linux-mm@kvack.org,
	yi1.lai@intel.com
Subject: [linus:master] [mm/gup]  2d9bcd3805:  will-it-scale.per_process_ops
 7.5% regression
Message-ID: <202612020918.777eaba8-lkp@intel.com>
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

kernel test robot noticed a 7.5% regression of will-it-scale.per_process_ops on:


commit: 2d9bcd380585abc436f055fbb618b34f98882004 ("mm/gup: limit pagecache folio refcount when grabbing references") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: will-it-scale
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) Platinum 8480CTDX (Sapphire Rapids) with 512G memory
parameters:

	nr_task: 100%
	mode: process
	test: futex1
	cpufreq_governor: performance




If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612020918.777eaba8-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261202/202612020918.777eaba8-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/mode/nr_task/rootfs/tbox_group/test/testcase:
  gcc-14/performance/x86_64-rhel-9.4/process/100%/debian-13-x86_64-20250902.cgz/lkp-spr-2sp5/futex1/will-it-scale

commit: 
  b8ba6cc994 ("iommufd: fix cleanup when adding memfd folio pins fails")
  2d9bcd3805 ("mm/gup: limit pagecache folio refcount when grabbing references")

b8ba6cc994322267 2d9bcd380585abc436f055fbb61
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
 9.199e+08            -7.5%  8.506e+08 ±  4%  will-it-scale.224.processes
   4106830            -7.5%    3797536 ±  4%  will-it-scale.per_process_ops
 9.199e+08            -7.5%  8.506e+08 ±  4%  will-it-scale.workload


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

