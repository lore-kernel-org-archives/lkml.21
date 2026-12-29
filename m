Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798530465;
	b=mi3uND+ddHCsCTb2QF6VOqkX/C4Ovl8NSIu3Xyk8HQIu7QE7C3dT8aSZrIHzUrLNaSn9
	 twg+jSIRdU7pfIIKrswQetOTU0eji/fxLdlu6SoR3QspaUl2k0iFVIn7tnf2duSG+z+bw
	 qFAQ6vj9spNTZKPDT7ZHyPKK0/e8r6RFfJQorKMEGPIovDNI3EyYgxJSzOcDx4PBXz8EG
	 d6jt0B9lvULlHCp/f8MvZLOSS3p87XtaEUdorHUR0owtthn5NysCmHSnvg18gSxH5knNi
	 GEuC1JLJ0ff6cuRwiNewUJSfilha7kxic+SH+ojnwwyTDCye3WIksPoryaVqnXNGrxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798530465;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type;
	bh=zfbYBFSy0jTymYl3XKbe8VRblqdzS8R3UWBtQ5IU+2o=;
	b=g+P91VWOhTZdAuTYyEo8K5bs4e3GNmwJ5FGk+ilGmYDHTeAdI9e6QDXzDtuvngI0Mzn8
	 7tInQrQtIP3Ten1T06jPMqeUT1EAhM2IPjVT1eyFQdblK9J+YJRr/g3FHccOMHMU6W8UK
	 FmoRc3o1AQE8A/9Yu1DpURxPw1If6E2NUNjPOOzgPYQjSKVRvFU6A4/YZyVYi0xK17HMs
	 pat4ZnBRA1F/b/6jvUlaQDRj5riJboTHiaJWIjARS+ORSgiYidc97cHF12O3kbTz3ZNs6
	 7RWK/PCnGlMQ4GD6NpybdV8owqdGKDX2b/giaPRxBZXkjUg5wZJq29PO5dD3e+aidfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ZSaTBlOn;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09421606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09421606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=ZSaTBlOn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:subject:message-id:mime-version;
  bh=zfbYBFSy0jTymYl3XKbe8VRblqdzS8R3UWBtQ5IU+2o=;
  b=ZSaTBlOnQ01SYlF1Ldwn9CTlSo3DU6FwoSWDnu2Q4KHA4O/5flhfw2bX
   0jcrnPF7Egk+s6/ZXtgCFyDdNIvLVexbiUFWqBBUq261qhVqsPytqD4p1
   kM5oyEJPXcexlOS8aaQZFeOpcV1NdlQYItHwn8l8Akh3e7/XqHekO2H29
   I=;
X-CSE-ConnectionGUID: G81vQvpASE+g2vo8YMFaFg==
X-CSE-MsgGUID: 9NESMzr6S9271+XST671ZQ==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166661437"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:47:42 +0100
Date: Tue, 29 Dec 2026 08:47:41 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Huisong Li <lihuisong@huawei.com>, "Rafael J. Wysocki" <rjw@rjwysocki.net>, 
    linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/cpuidle/cpuidle.c:722:1-20: cpuidle_unregister_device_no_lock()
 asserts &cpuidle_lock is held but lacks __must_hold(&cpuidle_lock) or
 __must_hold_shared(&cpuidle_lock); check prototype (fwd)
Message-ID: <597438d5-62ae-4d32-ce5d-c1915de277a@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

Using __must_hold allows clang to check the callers.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 08:43:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/cpuidle/cpuidle.c:722:1-20: cpuidle_unregister_device_no_lock()
     asserts &cpuidle_lock is held but lacks __must_hold(&cpuidle_lock) or
    __must_hold_shared(&cpuidle_lock); check prototype

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Huisong Li <lihuisong@huawei.com>
CC: "Rafael J. Wysocki" <rjw@rjwysocki.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: a4c6c18e93a1d24df9ab95794cef471c89daefe4 cpuidle: Extract and export no-lock variants of cpuidle_unregister_device()
date:   9 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 9 months ago
config: riscv-randconfig-r2109-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229083734.gniPqOyK-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 8.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: a4c6c18e93a1 ("cpuidle: Extract and export no-lock variants of cpuidle_unregister_device()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229083734.gniPqOyK-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/cpuidle/cpuidle.c:722:1-20: cpuidle_unregister_device_no_lock() asserts &cpuidle_lock is held but lacks __must_hold(&cpuidle_lock) or __must_hold_shared(&cpuidle_lock); check prototype

vim +722 drivers/cpuidle/cpuidle.c

4f86d3a8e29720 Len Brown             2007-10-03  716
a4c6c18e93a1d2 Huisong Li            2026-04-07  717  void cpuidle_unregister_device_no_lock(struct cpuidle_device *dev)
4f86d3a8e29720 Len Brown             2007-10-03  718  {
813e8e3d6aaa0b Konrad Rzeszutek Wilk 2013-12-03  719  	if (!dev || dev->registered == 0)
dcb84f335bee9c Venkatesh Pallipadi   2008-05-19  720  		return;
dcb84f335bee9c Venkatesh Pallipadi   2008-05-19  721
a4c6c18e93a1d2 Huisong Li            2026-04-07 @722  	lockdep_assert_held(&cpuidle_lock);
4f86d3a8e29720 Len Brown             2007-10-03  723
4f86d3a8e29720 Len Brown             2007-10-03  724  	cpuidle_disable_device(dev);
4f86d3a8e29720 Len Brown             2007-10-03  725
1aef40e288acfb Daniel Lezcano        2012-10-26  726  	cpuidle_remove_sysfs(dev);
f6bb51a53a7535 Daniel Lezcano        2013-06-12  727
f6bb51a53a7535 Daniel Lezcano        2013-06-12  728  	__cpuidle_unregister_device(dev);
4f86d3a8e29720 Len Brown             2007-10-03  729
4126c0197bc8c5 Colin Cross           2012-05-07  730  	cpuidle_coupled_unregister_device(dev);
a4c6c18e93a1d2 Huisong Li            2026-04-07  731  }
a4c6c18e93a1d2 Huisong Li            2026-04-07  732  EXPORT_SYMBOL_GPL(cpuidle_unregister_device_no_lock);
a4c6c18e93a1d2 Huisong Li            2026-04-07  733

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
