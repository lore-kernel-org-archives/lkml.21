Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798838639;
	b=Lv/9KFzJrpcu5sdIx0HXmpt0khPYnHBBfBUowHUt3T7vy+xFaGFo4OkSOTpDaUVu8//u
	 DqaqnZ3DWMqzzhyc3SMWME5yxlxvBjewWZiugRQhReWuh8fVQAfaQInMWrHzA0rQLYBwW
	 zvOR2K/Ia8ld29TxTvQO/hagjDQZ09nBAj5o4Z9LZJLFNOtJee3T99Z6EMA7NsKYm1bUf
	 RjxRNyjdkJknko7SZM9aGWu8OmnAJ+vjk82lj6YZosN6z9URKceUZbJp3cvxexG8mqSgo
	 QyO7gD5PE88xBNZ3HxHsXyJvBL22wQznflOkmSv0DCWKqYsIFlQn1cQqqWDFsxAZOtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798838639;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GoI450jyeQ0x/poPhbspT5uaefNfsh+E5jOpyVNgI/A=;
	b=32ZyCeg7Yz0uOWatw3F0szAKPthqM/OiP/zMJKFyXrCApergaVL5M9j7ALIFFOfNYAHY
	 bJGAs2tLQb/XhJkC9pOZLBmo12IyURQcH3XwLB12f0NcG5Ufrad3aQjDaX/VFqxx4QuNb
	 IK/J89YAdC3t+lp+KjE/SK5ZdBKriQhDI65k3h2loGj4L3qcvM0KrOTUKtqAhqGwdMAxR
	 gTHLzImQ9Qx7OeXQW6tYWuatclApP8tRQNlhxvlXW7pMK2JBp/aKz5uIUDMuRgWhU3faP
	 xREoB8JBKpru5IqYqXTHgaCv1J75pZXxmZPU429KIfGPrZKowuUj12nO2uzEtM1R2Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AjdaZ1oj;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE66606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 21:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCE66606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AjdaZ1oj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798838637; x=1830374637;
  h=date:from:to:cc:subject:message-id;
  bh=GoI450jyeQ0x/poPhbspT5uaefNfsh+E5jOpyVNgI/A=;
  b=AjdaZ1ojQV/yuKOwc4MigW2iWG8rZsae0e0mAJl/AFtMoodo3jZk73on
   znXZMJI0D+eu0F2CmrW9LnUMTSEJpCBSzRv8OEfqL7p50vQRmmfRThZy7
   pPgskF/Qb3DFZgNXIWjiwp5Ya5yYWB9k4EPfGiv5OBY7Y3To6O+y84D3l
   nT3y6J5rYE+UeckCKZjc2r01qjC/z3R4B48aNhfvinS3g/6UIk7LSgq4D
   tt3SUbdx/omKCxgQJRRX6BIpiPSB/3nt8RJq/GCTJxln1RGBkOTxlmLad
   ThvfV26T0jalMzRmlveKcbQ+FkxCkYcY/9SC7D+eaT5T0MNrA6nC4iMdp
   A==;
X-CSE-ConnectionGUID: tiyTYGxmS9WyXrgu75ONWQ==
X-CSE-MsgGUID: HV9fqOdtRNC/AgZG/d306w==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7658686"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7658686"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 13:23:56 -0800
X-CSE-ConnectionGUID: s48k80QARQ6aUn/lwTFjlw==
X-CSE-MsgGUID: lLr6tzC2RNOsAtt9bAeezg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="20781170"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 01 Jan 2027 13:23:53 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjk6J-0000000012N-2nrF;
	Fri, 01 Jan 2027 21:23:51 +0000
Date: Fri, 01 Jan 2027 22:23:04 +0100
From: kernel test robot <lkp@intel.com>
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 "Rafael J. Wysocki" <rjw@rjwysocki.net>,
 "Mario Limonciello (AMD)" <superm1@kernel.org>,
 Mark Pearson <mpearson-lenovo@squebb.ca>
Subject: drivers/platform/profile/core.c:78:1-20:
 profile_for_each_handler() asserts &profile_lock is held but lacks
 __must_hold(&profile_lock) or __must_hold_shared(&profile_lock)
Message-ID: <20270101221952.GebiLmhL-lkp@intel.com>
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
head:   4282ca8931bb8199f569bb2bb46752b22b6b31f4
commit: 699041135f75b13af046e6d847d98f28a3311aae platform profile: Extract the core from ACPI
date:   7 weeks ago
config: sparc64-randconfig-r2102-20261231 (https://download.01.org/0day-ci/archive/20270101/20270101221952.GebiLmhL-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 699041135f75 ("platform profile: Extract the core from ACPI")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270101221952.GebiLmhL-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/platform/profile/core.c:78:1-20: profile_for_each_handler() asserts &profile_lock is held but lacks __must_hold(&profile_lock) or __must_hold_shared(&profile_lock)
>> drivers/platform/profile/core.c:123:1-20: _store_class_profile() asserts &profile_lock is held but lacks __must_hold(&profile_lock) or __must_hold_shared(&profile_lock)
>> drivers/platform/profile/core.c:142:1-20: _notify_class_profile() asserts &profile_lock is held but lacks __must_hold(&profile_lock) or __must_hold_shared(&profile_lock)
>> drivers/platform/profile/core.c:163:1-20: get_class_profile() asserts &profile_lock is held but lacks __must_hold(&profile_lock) or __must_hold_shared(&profile_lock)
>> drivers/platform/profile/core.c:302:1-20: _aggregate_choices() asserts &profile_lock is held but lacks __must_hold(&profile_lock) or __must_hold_shared(&profile_lock)
>> drivers/platform/profile/core.c:324:1-20: _remove_hidden_choices() asserts &profile_lock is held but lacks __must_hold(&profile_lock) or __must_hold_shared(&profile_lock)

vim +78 drivers/platform/profile/core.c

77be5cacb2c2d8 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   71  
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   72  static int profile_for_each_handler(void *data,
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   73  				    int (*fn)(struct device *dev, void *data))
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   74  {
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   75  	struct platform_profile_handler *handler;
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   76  	int ret;
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   77  
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20  @78  	lockdep_assert_held(&profile_lock);
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   79  
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   80  	list_for_each_entry(handler, &profile_handlers, node) {
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   81  		ret = fn(&handler->dev, data);
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   82  		if (ret)
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   83  			return ret;
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   84  	}
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   85  
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   86  	return 0;
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   87  }
b66621ad2a8fb5 drivers/acpi/platform_profile.c Daniel Lezcano    2026-10-20   88  
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   89  /**
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   90   * _commmon_choices_show - Show the available profile choices
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   91   * @choices: The available profile choices
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   92   * @buf: The buffer to write to
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   93   *
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   94   * Return: The number of bytes written
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   95   */
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   96  static ssize_t _commmon_choices_show(unsigned long *choices, char *buf)
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   97  {
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   98  	int i, len = 0;
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05   99  
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  100  	for_each_set_bit(i, choices, PLATFORM_PROFILE_LAST) {
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  101  		if (len == 0)
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  102  			len += sysfs_emit_at(buf, len, "%s", profile_names[i]);
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  103  		else
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  104  			len += sysfs_emit_at(buf, len, " %s", profile_names[i]);
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  105  	}
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  106  	len += sysfs_emit_at(buf, len, "\n");
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  107  
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  108  	return len;
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  109  }
52a67be8ee274b drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  110  
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  111  /**
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  112   * _store_class_profile - Set the profile for a class device
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  113   * @dev: The class device
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  114   * @data: The profile to set
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  115   *
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  116   * Return: 0 on success, -errno on failure
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  117   */
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  118  static int _store_class_profile(struct device *dev, void *data)
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  119  {
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  120  	struct platform_profile_handler *handler;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  121  	int *bit = (int *)data;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  122  
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05 @123  	lockdep_assert_held(&profile_lock);
d960f14800b581 drivers/acpi/platform_profile.c Kurt Borja        2025-01-15  124  	handler = to_pprof_handler(dev);
778b94d7ac17b5 drivers/acpi/platform_profile.c Mario Limonciello 2025-02-28  125  	if (!test_bit(*bit, handler->choices) && !test_bit(*bit, handler->hidden_choices))
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  126  		return -EOPNOTSUPP;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  127  
b5ca1a4488a5e6 drivers/acpi/platform_profile.c Kurt Borja        2025-01-15  128  	return handler->ops->profile_set(dev, *bit);
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  129  }
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  130  
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  131  /**
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  132   * _notify_class_profile - Notify the class device of a profile change
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  133   * @dev: The class device
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  134   * @data: Unused
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  135   *
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  136   * Return: 0 on success, -errno on failure
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  137   */
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  138  static int _notify_class_profile(struct device *dev, void *data)
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  139  {
d960f14800b581 drivers/acpi/platform_profile.c Kurt Borja        2025-01-15  140  	struct platform_profile_handler *handler = to_pprof_handler(dev);
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  141  
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05 @142  	lockdep_assert_held(&profile_lock);
c4f7d255be321d drivers/acpi/platform_profile.c Kurt Borja        2025-01-15  143  	sysfs_notify(&handler->dev.kobj, NULL, "profile");
c4f7d255be321d drivers/acpi/platform_profile.c Kurt Borja        2025-01-15  144  	kobject_uevent(&handler->dev.kobj, KOBJ_CHANGE);
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  145  
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  146  	return 0;
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  147  }
e836b7dfbabaa9 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  148  
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  149  /**
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  150   * get_class_profile - Show the current profile for a class device
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  151   * @dev: The class device
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  152   * @profile: The profile to return
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  153   *
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  154   * Return: 0 on success, -errno on failure
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  155   */
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  156  static int get_class_profile(struct device *dev,
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  157  			     enum platform_profile_option *profile)
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  158  {
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  159  	struct platform_profile_handler *handler;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  160  	enum platform_profile_option val;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  161  	int err;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  162  
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05 @163  	lockdep_assert_held(&profile_lock);
d960f14800b581 drivers/acpi/platform_profile.c Kurt Borja        2025-01-15  164  	handler = to_pprof_handler(dev);
b5ca1a4488a5e6 drivers/acpi/platform_profile.c Kurt Borja        2025-01-15  165  	err = handler->ops->profile_get(dev, &val);
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  166  	if (err) {
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  167  		pr_err("Failed to get profile for handler %s\n", handler->name);
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  168  		return err;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  169  	}
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  170  
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  171  	if (WARN_ON(val >= PLATFORM_PROFILE_LAST))
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  172  		return -EINVAL;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  173  	*profile = val;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  174  
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  175  	return 0;
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  176  }
d2785e39429a33 drivers/acpi/platform_profile.c Mario Limonciello 2024-12-05  177  

:::::: The code at line 78 was first introduced by commit
:::::: b66621ad2a8fb553c4cb75b9d69fead4f0532933 ACPI: platform_profile: Separate handler locking from sysfs lifetime

:::::: TO: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
:::::: CC: Rafael J. Wysocki <rafael.j.wysocki@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
