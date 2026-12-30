Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610020;
	b=QupxdJKer65o7/6JRiQn1tVJ5Leg0zsSiQGssC6J1tOHVYHTR4qIk92h+wFArOsFaLyX
	 N8D4d0GdpDhn5MsHQCab8qpQOtILyNZGba+mBclHQURn04kDAb9THpveHrztmEcC9S6Rm
	 L3O9DqXP0PwwXeHjWnBg28aaYHCfAjs4z/WS8wseU62Y4ZVZqB/cqPwwr6kzFRtSCpQJ6
	 6tVD2sZxKo2KzsknRkuaV67TVCJxidyaIEHYZf3CM/yAj3JMSCrg7LKRcz1eidIg09Ft3
	 GvOFKFXLQYmlI8D6j+V42+wNcJMzoNrCIp/LUjDxjrXBoBT4dg0VCN7K7JWkb3/EQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610020;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=rqpaZXVZwsOwwgBGP7FBqg4hM5ZIfcn3rdgz5UFNjSU=;
	b=n9C1z3apJWSHVkdxmWCe7fG2AkDKOiaORmRvNAvzMilnyYtjLIRUUAEekab5MSrlDqDd
	 mHw7HWkZgaAlLscGf537Tikz9B9xdferknr8ClvToZgZc+PaJjCBgBpWXZgFPcDGf7/ze
	 JZ1bXw32e/Vb8NGaSIIyr4bWUYyQDJ+JpR6QXuaUmPxZu7x/lpXX2WkUmEyFIhptt5fCk
	 K+xGIwdme+Akf2pJ8YVMSkgkQE0yyBliM97V2Bj2zXwLw6xtya/CtXL9kv1ikiPIXvrc/
	 +vO7uMgDQmDIg3/PWHhuTr6tA2vw6hAV/GVIBhiqZBpD2bTZGj90daeqN+KKM8jStLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=dbSiPv6W;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E1D606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25E1D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=dbSiPv6W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=rqpaZXVZwsOwwgBGP7FBqg4hM5ZIfcn3rdgz5UFNjSU=;
  b=dbSiPv6WUxDXc4/pFaY2oNEvX6FdS21Itno8uRfr1wE3MyuG3fq0i/Mt
   SN3rthn3xgz3b9YN2iQGawTj41nsqGZ8KWYZrEM2SaQ7u0w4/n0DUM9ku
   a9penFVs/03OAQhvzE1TcANoTuK9O3TOGq3JzwabmColNKPXzGuLWJ0Le
   k=;
X-CSE-ConnectionGUID: 6DJh+VRZRcWkqof5I7jvyg==
X-CSE-MsgGUID: 7mR2GZ72RNmfT5riOcEU6A==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,135,1794870000"; 
   d="scan'208";a="166713450"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 06:53:37 +0100
Date: Wed, 30 Dec 2026 06:53:36 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>, 
    =?ISO-8859-15?Q?Piotr_Pi=F3rkowski?= <piotr.piorkowski@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:59:1-20: pf_unprovision_vfs()
 asserts xe_sriov_pf_master_mutex(xe) is held but lacks
 __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
 (fwd)
Message-ID: <dcd24e73-3b99-348-efae-7255ac9637ab@inria.fr>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="8323329-859227795-1798610016=:4147"

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--8323329-859227795-1798610016=:4147
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8BIT

Using __must_hold allows clang to check callers.

julia

---------- Forwarded message ----------
Date: Wed, 30 Dec 2026 00:05:52 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/gpu/drm/xe/xe_sriov_pf_provision.c:59:1-20:
    pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks
    __must_hold(xe_sriov_pf_master_mutex(xe)) or
    __must_hold_shared(xe_sriov_pf_master_mutex(xe))

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
CC: "Piotr Piórkowski" <piotr.piorkowski@intel.com>
CC: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: eb1980e4220b3a2c94d9bbf1ed5aefd4235cff72 drm/xe/pf: Change provisioning mode under mutex
date:   7 weeks ago
:::::: branch date: 29 hours ago
:::::: commit date: 7 weeks ago
config: x86_64-randconfig-2100-20261228 (https://download.01.org/0day-ci/archive/20261230/20261230000445.3YrEkcZy-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: eb1980e4220b ("drm/xe/pf: Change provisioning mode under mutex")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261230000445.3YrEkcZy-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/xe/xe_sriov_pf_provision.c:59:1-20: pf_unprovision_vfs() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:119:1-20: pf_reprovision_default() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))
   drivers/gpu/drm/xe/xe_sriov_pf_provision.c:393:1-20: pf_bulk_apply_priority() asserts xe_sriov_pf_master_mutex(xe) is held but lacks __must_hold(xe_sriov_pf_master_mutex(xe)) or __must_hold_shared(xe_sriov_pf_master_mutex(xe))

vim +59 drivers/gpu/drm/xe/xe_sriov_pf_provision.c

a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  52
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  53  static void pf_unprovision_vfs(struct xe_device *xe, unsigned int num_vfs)
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  54  {
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  55  	struct xe_gt *gt;
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  56  	unsigned int id;
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  57  	unsigned int n;
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  58
eb1980e4220b3a2 Michal Wajdeczko 2026-10-27 @59  	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
eb1980e4220b3a2 Michal Wajdeczko 2026-10-27  60
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  61  	for_each_gt(gt, xe, id)
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  62  		for (n = 1; n <= num_vfs; n++)
eb1980e4220b3a2 Michal Wajdeczko 2026-10-27  63  			xe_gt_sriov_pf_config_release_locked(gt, n, true);
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  64  }
a5efeaf8a1dbb00 Michal Wajdeczko 2025-10-15  65

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
--8323329-859227795-1798610016=:4147--
