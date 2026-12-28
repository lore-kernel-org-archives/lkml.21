Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473707;
	b=fEcc0cRSiivC66AsZbBw1otf4McAI9zigYW73fgkbgzewTlWvXE7iRNaojWRtp9/mqIp
	 TvHA6MN25POiyXEbjO4pLXtrDVIbdT/2qztvZX6DKJPNDT4NKD33JXgHlSsZLUZ7AYtuU
	 /IBmg8JOstbWu+ZKylxQZ4A7ulebC+Kn4+I3R1ho1h4NYwLFSvtk6QLQrYgUuavf1hmal
	 RNXZd1KlQANXRxRDnyJ+IGKE9LNGDb52QDH7LmWn9vP8NYfZLYx+bdWSEuL49ta0EVhMk
	 0s1Q0ZNeKDqV6mbdzrGG+o3tOZToXEmfZoEAIhT5neGIus4wmPino0/ellhZZpdD8Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473707;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=uQBpKcxpjw0KOkvHp1O/R6DTqJO/yP5MbG3C6i8wMQc=;
	b=b1swQ6HijsSAtNwk7xlszmNmGmx1q2jQJM9mesM+JmU0bGib1YU24HRFCY96HKghQO8j
	 e3Sy4gFvIxAMkwKw3jt/6gTzjn8NdsxcAA3d05VvhxvZUwzL7F+sHeaZV+32SWmhc0CHJ
	 mHJnbq8/yRwqG7XadhFwr9TsHRYp40oQqmodLzfRaMEaGsBtQcPyC+DSijNCIQxPtg2PN
	 8CfFGDpQCw5SIARvH41dTJ/hEcpp4F/uD0ooP32NKUmDQseVW3AsppuJShdV26aFh8jzC
	 kmbkMm5ZX7I/5KVg7FQKhjxaNklycIyxLQ6NZAlVMSSKgksrto61SNQDGNXrdpBfllQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b="p3tl/vaG";
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A41C606A335
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 16:01:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A41C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=p3tl/vaG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=uQBpKcxpjw0KOkvHp1O/R6DTqJO/yP5MbG3C6i8wMQc=;
  b=p3tl/vaGOO1Yh6PYCgzGwBkxi+xSDAwCcNdPwUDZxGFCzeih5i+P+Pce
   PR6alp79HI07oiuMNuvgBO0LP+sZ7NuMeGOzHKgBLu1uhN/svjmPfaIwM
   0sfjIoC3OM4+j+m+snAv2GZZ+yGmozRibqSKNvt5itP2P+9aVTCfA+NgV
   4=;
X-CSE-ConnectionGUID: OCaTHd2rQvqOY7Z/++4OxA==
X-CSE-MsgGUID: zXltLvtgQFCPkjBosIpzvw==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,132,1794870000"; 
   d="scan'208";a="166636407"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 17:01:43 +0100
Date: Mon, 28 Dec 2026 17:01:41 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Hagen Paul Pfeifer <hagen@jauu.net>
cc: Thomas Gleixner <tglx@kernel.org>, linux-kernel@vger.kernel.org, 
    oe-kbuild-all@lists.linux.dev
Subject: kernel/time/timekeeping.c:761:1-20: tk_update_leap_state_all()
 asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or
 __must_hold_shared(&tkd->lock) (fwd)
Message-ID: <829c5e29-4ff3-e0f7-81bc-f0b28ffbc113@inria.fr>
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

Using __must_hold allows the callers to be checked by clang.

julia

---------- Forwarded message ----------
Date: Mon, 28 Dec 2026 16:45:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: kernel/time/timekeeping.c:761:1-20: tk_update_leap_state_all() asserts
    &tkd->lock is held but lacks __must_hold(&tkd->lock) or
    __must_hold_shared(&tkd->lock)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Hagen Paul Pfeifer <hagen@jauu.net>
CC: Thomas Gleixner <tglx@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: b272821c7fe55bdd5480ed179eb58f9af912b974 timekeeping: Skip unchanged leap state publication in adjtimex()
date:   3 weeks ago
:::::: branch date: 4 days ago
:::::: commit date: 3 weeks ago
config: sparc-randconfig-r2108-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228163906.lzvvx2hO-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b272821c7fe5 ("timekeeping: Skip unchanged leap state publication in adjtimex()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261228163906.lzvvx2hO-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> kernel/time/timekeeping.c:761:1-20: tk_update_leap_state_all() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
   kernel/time/timekeeping.c:840:1-20: timekeeping_restore_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)
   kernel/time/timekeeping.c:848:1-20: timekeeping_update_from_shadow() asserts &tkd->lock is held but lacks __must_hold(&tkd->lock) or __must_hold_shared(&tkd->lock)

vim +761 kernel/time/timekeeping.c

833f32d763028c John Stultz        2015-06-11  752
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  753  /*
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  754   * Leap state update for both shadow and the real timekeeper
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  755   * Separate to spare a full memcpy() of the timekeeper.
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  756   */
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  757  static void tk_update_leap_state_all(struct tk_data *tkd)
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  758  {
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  759  	struct timekeeper *tks = &tkd->shadow_timekeeper;
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  760
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24 @761  	lockdep_assert_held(&tkd->lock);
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  762
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  763  	tk_update_leap_state(tks);
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  764  	if (tkd->timekeeper.next_leap_ktime == tks->next_leap_ktime)
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  765  		return;
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  766
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  767  	write_seqcount_begin(&tkd->seq);
b272821c7fe55b Hagen Paul Pfeifer 2026-11-24  768  	tkd->timekeeper.next_leap_ktime = tks->next_leap_ktime;
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  769  	write_seqcount_end(&tkd->seq);
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  770  }
ae455cb7b8ad2c Anna-Maria Behnsen 2024-10-09  771

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
