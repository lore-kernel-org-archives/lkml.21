Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.134.164.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529413;
	b=QuFZXYdmsoETppPOmHaPAhrpspDnOE6JhYVXRYXTPLAGzozmcnqwgdZZSBgRvjTpUYj6
	 foMvf1XeBUuZq00txN/pOaolYa7XyplmrWc07sT56t1c6O5KwelV1/+r9zY87BaRGZV+z
	 GVRYigRxtWJ088BbK1unRJvpjQRMWBVxkm8Qz1pQW03IBhOzkd9mqKdLAWcQ6eDjG+k3i
	 rgDRQ4aQ142Ff6EnVcVd/64apiUAp7NFnY+PH1MmsmTTqXC9N+ewjp+OvId+dsScrPCjq
	 bZnFyQltWiNEfWRyvRu4T4lA+SuToffB+VO//2f0G78tPgjw5YU0rCCrrU4L0GSag/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529413;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Date:From:To:cc:Subject:Message-ID:
	 MIME-Version:Content-Type;
	bh=e6T0HXMfn5oCZkcHYN8q0gFvSomI0Y+R2QTunQN7Ho8=;
	b=TtZheULg7P3Iyfl1Ih5N0wv7LI8wTFs4UAx8qJvIYHhiFLboykwoGHIL+vFtD5ieLrNe
	 DiJQKM63ge3a8MTMZmEh/LGvR/htrWPdDjy72dYdwKvATbqmuQ4/2UDKfmJNYYH0edXCj
	 iBGW+X5o43Mc3Rt2IulLz7yVk0bZGzl7TbgeUDuC977hYB/7T19sBUMldqw2PYWBuX/Uo
	 KYcp9cP49dMJRXp3hYCMlWUfByu9kXsrhUx5hSAGrkXUtYnTDk8kkqMRNXC0EH04s8bR4
	 L8ton2rTq86cLrJatZSVHT4tEh0Q+ebJe0jofLX4IjY6PacU2jh8vZPCAFBeTaZLHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=inria.fr;
	spf=pass smtp.mailfrom=inria.fr;
	dkim=pass header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=E9N0A3Qg;
	arc=none smtp.remote-ip=192.134.164.104
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1961606A330
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:30:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1961606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inria.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=E9N0A3Qg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=e6T0HXMfn5oCZkcHYN8q0gFvSomI0Y+R2QTunQN7Ho8=;
  b=E9N0A3QghUSPQUCydfFkJ/w8lxMTk+2xqfMwEgMlG7k8sOWfDDohTBg7
   sjKiSjeLfTD4yYdIVPChaDaDJ7Zjuh6Gf9rQWksXxhgv6nQUVmN74GnMq
   veqX4Okh1WgGXmgFPXvY8oKT4/IyEM8ExcqheYRvkDyXnEzdxc/sxG+MM
   k=;
X-CSE-ConnectionGUID: F3/aU6lwQCmQJGwLGDr/1w==
X-CSE-MsgGUID: 4hBggN8xT0a4MttR69aipA==
Authentication-Results: mail3-relais-sop.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,133,1794870000"; 
   d="scan'208";a="166660793"
Received: from 88-188-149-159.subs.proxad.net (HELO hadrien.home) ([88.188.149.159])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 08:30:11 +0100
Date: Tue, 29 Dec 2026 08:30:10 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: Johannes Berg <johannes.berg@intel.com>
cc: linux-kernel@vger.kernel.org, oe-kbuild-all@lists.linux.dev
Subject: net/wireless/reg.c:321:1-20: reset_regdomains() asserts &cfg80211_mutex
 is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
 (fwd)
Message-ID: <e91fbb1-9d80-9e0-dc5e-4815faa0c049@inria.fr>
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

Using __must_hold lets clang check the call sites.

julia

---------- Forwarded message ----------
Date: Tue, 29 Dec 2026 07:31:45 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: net/wireless/reg.c:321:1-20: reset_regdomains() asserts &cfg80211_mutex
     is held but lacks __must_hold(&cfg80211_mutex) or
    __must_hold_shared(&cfg80211_mutex)

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Johannes Berg <johannes.berg@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
commit: 294e01e7ac92e4d518e9aba029846412e83b63f6 wifi: cfg80211: add a mutex for regulatory/device list
date:   3 months ago
:::::: branch date: 12 hours ago
:::::: commit date: 3 months ago
config: mips-randconfig-r2107-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229072310.cv1XHIsn-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 294e01e7ac92 ("wifi: cfg80211: add a mutex for regulatory/device list")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229072310.cv1XHIsn-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> net/wireless/reg.c:321:1-20: reset_regdomains() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:463:1-20: cfg80211_save_user_regdom() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:1060:1-20: query_regdb_file() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:2598:1-20: update_all_wiphy_regulatory() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:3081:1-20: wiphy_all_share_dfs_chan_state() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:3269:1-20: reg_process_self_managed_hints() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:3567:1-20: restore_regulatory_settings() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex)
>> net/wireless/reg.c:4175:1-20: wiphy_regulatory_register() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
>> net/wireless/reg.c:4204:1-20: wiphy_regulatory_deregister() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
>> net/wireless/reg.c:4344:1-20: regulatory_propagate_dfs_state() asserts &cfg80211_mutex is held but lacks __must_hold(&cfg80211_mutex) or __must_hold_shared(&cfg80211_mutex); check prototype
   net/wireless/reg.c:2517:1-20: reg_leave_invalid_chans_wk() asserts &wiphy->mtx is held but lacks __must_hold(&wiphy->mtx) or __must_hold_shared(&wiphy->mtx); check prototype

vim +321 net/wireless/reg.c

05f1a3ea2dc0d5 Luis R. Rodriguez   2013-11-05  315
379b82f4c9dc6e Johannes Berg       2012-12-06  316  static void reset_regdomains(bool full_reset,
379b82f4c9dc6e Johannes Berg       2012-12-06  317  			     const struct ieee80211_regdomain *new_regdom)
734366deaee05b Johannes Berg       2008-09-15  318  {
458f4f9e960b9a Johannes Berg       2012-12-06  319  	const struct ieee80211_regdomain *r;
458f4f9e960b9a Johannes Berg       2012-12-06  320
294e01e7ac92e4 Johannes Berg       2026-10-06 @321  	lockdep_assert_held(&cfg80211_mutex);
e8da2bb4fe9ecb Johannes Berg       2012-12-03  322
458f4f9e960b9a Johannes Berg       2012-12-06  323  	r = get_cfg80211_regdom();
458f4f9e960b9a Johannes Berg       2012-12-06  324
942b25cf9028e7 Johannes Berg       2008-09-15  325  	/* avoid freeing static information or freeing something twice */
458f4f9e960b9a Johannes Berg       2012-12-06  326  	if (r == cfg80211_world_regdom)
458f4f9e960b9a Johannes Berg       2012-12-06  327  		r = NULL;
942b25cf9028e7 Johannes Berg       2008-09-15  328  	if (cfg80211_world_regdom == &world_regdom)
942b25cf9028e7 Johannes Berg       2008-09-15  329  		cfg80211_world_regdom = NULL;
458f4f9e960b9a Johannes Berg       2012-12-06  330  	if (r == &world_regdom)
458f4f9e960b9a Johannes Berg       2012-12-06  331  		r = NULL;
942b25cf9028e7 Johannes Berg       2008-09-15  332
458f4f9e960b9a Johannes Berg       2012-12-06  333  	rcu_free_regdom(r);
458f4f9e960b9a Johannes Berg       2012-12-06  334  	rcu_free_regdom(cfg80211_world_regdom);
734366deaee05b Johannes Berg       2008-09-15  335
a3d2eaf0dcad6d Johannes Berg       2008-09-15  336  	cfg80211_world_regdom = &world_regdom;
458f4f9e960b9a Johannes Berg       2012-12-06  337  	rcu_assign_pointer(cfg80211_regdomain, new_regdom);
a042994dd377d8 Luis R. Rodriguez   2011-11-28  338
a042994dd377d8 Luis R. Rodriguez   2011-11-28  339  	if (!full_reset)
a042994dd377d8 Luis R. Rodriguez   2011-11-28  340  		return;
a042994dd377d8 Luis R. Rodriguez   2011-11-28  341
05f1a3ea2dc0d5 Luis R. Rodriguez   2013-11-05  342  	reg_update_last_request(&core_request_world);
734366deaee05b Johannes Berg       2008-09-15  343  }
734366deaee05b Johannes Berg       2008-09-15  344
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  345  /*
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  346   * Dynamic world regulatory domain requested by the wireless
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  347   * core upon initialization
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  348   */
a3d2eaf0dcad6d Johannes Berg       2008-09-15  349  static void update_world_regdomain(const struct ieee80211_regdomain *rd)
734366deaee05b Johannes Berg       2008-09-15  350  {
c492db370c17c4 Johannes Berg       2012-12-06  351  	struct regulatory_request *lr;
734366deaee05b Johannes Berg       2008-09-15  352
c492db370c17c4 Johannes Berg       2012-12-06  353  	lr = get_last_request();
734366deaee05b Johannes Berg       2008-09-15  354
c492db370c17c4 Johannes Berg       2012-12-06  355  	WARN_ON(!lr);
e8da2bb4fe9ecb Johannes Berg       2012-12-03  356
379b82f4c9dc6e Johannes Berg       2012-12-06  357  	reset_regdomains(false, rd);
734366deaee05b Johannes Berg       2008-09-15  358
734366deaee05b Johannes Berg       2008-09-15  359  	cfg80211_world_regdom = rd;
734366deaee05b Johannes Berg       2008-09-15  360  }
734366deaee05b Johannes Berg       2008-09-15  361
a3d2eaf0dcad6d Johannes Berg       2008-09-15  362  bool is_world_regdom(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  363  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  364  	if (!alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  365  		return false;
1a9193185f462a Johannes Berg       2012-12-03  366  	return alpha2[0] == '0' && alpha2[1] == '0';
b2e1b30290539b Luis R. Rodriguez   2008-09-09  367  }
8318d78a44d49a Johannes Berg       2008-01-24  368
a3d2eaf0dcad6d Johannes Berg       2008-09-15  369  static bool is_alpha2_set(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  370  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  371  	if (!alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  372  		return false;
1a9193185f462a Johannes Berg       2012-12-03  373  	return alpha2[0] && alpha2[1];
b2e1b30290539b Luis R. Rodriguez   2008-09-09  374  }
8318d78a44d49a Johannes Berg       2008-01-24  375
a3d2eaf0dcad6d Johannes Berg       2008-09-15  376  static bool is_unknown_alpha2(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  377  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  378  	if (!alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  379  		return false;
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  380  	/*
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  381  	 * Special case where regulatory domain was built by driver
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  382  	 * but a specific alpha2 cannot be determined
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  383  	 */
1a9193185f462a Johannes Berg       2012-12-03  384  	return alpha2[0] == '9' && alpha2[1] == '9';
b2e1b30290539b Luis R. Rodriguez   2008-09-09  385  }
8318d78a44d49a Johannes Berg       2008-01-24  386
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  387  static bool is_intersected_alpha2(const char *alpha2)
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  388  {
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  389  	if (!alpha2)
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  390  		return false;
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  391  	/*
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  392  	 * Special case where regulatory domain is the
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  393  	 * result of an intersection between two regulatory domain
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  394  	 * structures
fb1fc7add5d205 Luis R. Rodriguez   2009-02-21  395  	 */
1a9193185f462a Johannes Berg       2012-12-03  396  	return alpha2[0] == '9' && alpha2[1] == '8';
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  397  }
3f2355cb9111ac Luis R. Rodriguez   2008-11-12  398
a3d2eaf0dcad6d Johannes Berg       2008-09-15  399  static bool is_an_alpha2(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  400  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  401  	if (!alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  402  		return false;
59b348be7597c4 Nikita Zhandarovich 2025-02-28  403  	return isascii(alpha2[0]) && isalpha(alpha2[0]) &&
59b348be7597c4 Nikita Zhandarovich 2025-02-28  404  	       isascii(alpha2[1]) && isalpha(alpha2[1]);
b2e1b30290539b Luis R. Rodriguez   2008-09-09  405  }
8318d78a44d49a Johannes Berg       2008-01-24  406
a3d2eaf0dcad6d Johannes Berg       2008-09-15  407  static bool alpha2_equal(const char *alpha2_x, const char *alpha2_y)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  408  {
b2e1b30290539b Luis R. Rodriguez   2008-09-09  409  	if (!alpha2_x || !alpha2_y)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  410  		return false;
1a9193185f462a Johannes Berg       2012-12-03  411  	return alpha2_x[0] == alpha2_y[0] && alpha2_x[1] == alpha2_y[1];
b2e1b30290539b Luis R. Rodriguez   2008-09-09  412  }
59d393ad92f719 Tony Vroon          2008-06-11  413
69b1572bd82046 Luis R. Rodriguez   2009-02-21  414  static bool regdom_changes(const char *alpha2)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  415  {
458f4f9e960b9a Johannes Berg       2012-12-06  416  	const struct ieee80211_regdomain *r = get_cfg80211_regdom();
761cf7ecffc4bc Luis R. Rodriguez   2009-02-21  417
458f4f9e960b9a Johannes Berg       2012-12-06  418  	if (!r)
b2e1b30290539b Luis R. Rodriguez   2008-09-09  419  		return true;
458f4f9e960b9a Johannes Berg       2012-12-06  420  	return !alpha2_equal(r->alpha2, alpha2);
8318d78a44d49a Johannes Berg       2008-01-24  421  }
8318d78a44d49a Johannes Berg       2008-01-24  422
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  423  /*
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  424   * The NL80211_REGDOM_SET_BY_USER regdom alpha2 is cached, this lets
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  425   * you know if a valid regulatory hint with NL80211_REGDOM_SET_BY_USER
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  426   * has ever been issued.
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  427   */
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  428  static bool is_user_regdom_saved(void)
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  429  {
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  430  	if (user_alpha2[0] == '9' && user_alpha2[1] == '7')
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  431  		return false;
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  432
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  433  	/* This would indicate a mistake on the design */
1a9193185f462a Johannes Berg       2012-12-03  434  	if (WARN(!is_world_regdom(user_alpha2) && !is_an_alpha2(user_alpha2),
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  435  		 "Unexpected user alpha2: %c%c\n",
1a9193185f462a Johannes Berg       2012-12-03  436  		 user_alpha2[0], user_alpha2[1]))
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  437  		return false;
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  438
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  439  	return true;
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  440  }
09d989d179d0c6 Luis R. Rodriguez   2010-01-29  441
e9763c3c295a8b Johannes Berg       2012-12-03  442  static const struct ieee80211_regdomain *
e9763c3c295a8b Johannes Berg       2012-12-03  443  reg_copy_regd(const struct ieee80211_regdomain *src_regd)
3b377ea9d4efc9 John W. Linville    2009-12-18  444  {
3b377ea9d4efc9 John W. Linville    2009-12-18  445  	struct ieee80211_regdomain *regd;
3b377ea9d4efc9 John W. Linville    2009-12-18  446  	unsigned int i;
3b377ea9d4efc9 John W. Linville    2009-12-18  447
323bbfcf1ef883 Linus Torvalds      2026-02-21  448  	regd = kzalloc_flex(*regd, reg_rules, src_regd->n_reg_rules);
3b377ea9d4efc9 John W. Linville    2009-12-18  449  	if (!regd)
e9763c3c295a8b Johannes Berg       2012-12-03  450  		return ERR_PTR(-ENOMEM);
3b377ea9d4efc9 John W. Linville    2009-12-18  451
3b377ea9d4efc9 John W. Linville    2009-12-18  452  	memcpy(regd, src_regd, sizeof(struct ieee80211_regdomain));
3b377ea9d4efc9 John W. Linville    2009-12-18  453
38cb87ee47fb82 Stanislaw Gruszka   2018-08-22  454  	for (i = 0; i < src_regd->n_reg_rules; i++)
3b377ea9d4efc9 John W. Linville    2009-12-18  455  		memcpy(&regd->reg_rules[i], &src_regd->reg_rules[i],
3b377ea9d4efc9 John W. Linville    2009-12-18  456  		       sizeof(struct ieee80211_reg_rule));
3b377ea9d4efc9 John W. Linville    2009-12-18  457
e9763c3c295a8b Johannes Berg       2012-12-03  458  	return regd;
3b377ea9d4efc9 John W. Linville    2009-12-18  459  }
3b377ea9d4efc9 John W. Linville    2009-12-18  460
e646a0257b64db Johannes Berg       2019-02-05  461  static void cfg80211_save_user_regdom(const struct ieee80211_regdomain *rd)
e646a0257b64db Johannes Berg       2019-02-05  462  {
294e01e7ac92e4 Johannes Berg       2026-10-06 @463  	lockdep_assert_held(&cfg80211_mutex);
e646a0257b64db Johannes Berg       2019-02-05  464
e646a0257b64db Johannes Berg       2019-02-05  465  	if (!IS_ERR(cfg80211_user_regdom))
e646a0257b64db Johannes Berg       2019-02-05  466  		kfree(cfg80211_user_regdom);
e646a0257b64db Johannes Berg       2019-02-05  467  	cfg80211_user_regdom = reg_copy_regd(rd);
e646a0257b64db Johannes Berg       2019-02-05  468  }
e646a0257b64db Johannes Berg       2019-02-05  469

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
