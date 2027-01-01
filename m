Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798847221;
	b=RJ2BfgQz/xR0DEv8ZOJyoLKYChv9mSCMxuKxAIsCUUvQOG2OtK/hc1jKFD+y7s4Ah26p
	 e6H4I7/jv5sWIIi0uq7cq+MR737cbl4QRsHpGfB4a+xy1H/T890tDqBIwklgkj0bL5OBk
	 Bt6sUFjwarjvt1ny9q7vm4o8i5Qn31z8OvJ5BBp7FXhq5ByOXnTgU0cylkedVEUKhMOzy
	 IQb8s8RxED7l284/bD8FAxZcFinT8/gkL28daiRCPksBQep3BKOB4uP/gLaXn8LluGYsL
	 jFsaSHQAC+1KL3t4+SEOJoYoR4SMTUt+2/HqOovJ+5L3Ney1Kv3BDHlUwxREh0F4LIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798847221;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IjsFWlqW+3f8XZg5qbIfU5i04c3eEkrHV48lIYNkXAs=;
	b=rOiyt8CWQgnt3qgIbrj4QsCbcafKXW697lmhY6dndS9zUQDfmHOoXuuPIcMxJUh3EceF
	 ZDhsQQLomAquyRa5g8BtmpcuF5GetDV7CocME4ajD9No8K7qIOJYLvypLGGRdUSujpPJD
	 cyW2xoOxDBPpmj3P0SJiyAyf6DjDrez8o8SFGjJxbLxr6dEckEC+eNBR6iAsUSyhOaHyc
	 YXay/7V3C0SOZeH2JWu86iF6fLbzYsv6AfwflERa8KiB/QSkUbH91B5Kt8tg+LhAFbwMb
	 1sC83C4gtBdUCncYlolEB0WRFPro/al6lbP97J73Gc4k1lzfvkM+JoPhS+LFU4yzbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyyK50GT;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC719606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 23:46:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC719606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyyK50GT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798847219; x=1830383219;
  h=date:from:to:cc:subject:message-id;
  bh=IjsFWlqW+3f8XZg5qbIfU5i04c3eEkrHV48lIYNkXAs=;
  b=GyyK50GT1z/3ES8NjoBEg8Bxs0XmBbas3XzxzMHqZs7Zfx65veaDJ8Oc
   VdKxkDr/RiKajGuMfcKjFWW7acD2eZHmyl/RBDAbdFs8xya8gFVheJ71l
   L2y4BqvL75G4JqDN924uEJkRtioRXxnA3zxwITQ/Z7ZZTQ6UTJEU2SaqO
   CRqFM+bm+0/Q9kQ0tynAsVGPjQabkRnomyBnus4t75UnrKGUdwhHG5wRq
   S7TcAqmkb6kZy8+lfTUXZ4eVIFcAgpzJtoaWJAv3IpHKkK1Jbu+SuiymB
   5yGWyShRsdG9uSyc3I2PjwNArhCwxo5jP8OhibpKMhgQnr7kJrYvDw6Bx
   Q==;
X-CSE-ConnectionGUID: v0xxxPKGT0mHNzUyDABxoA==
X-CSE-MsgGUID: EvcBG16qS1C1dcdBC8DGjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7603983"
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="7603983"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 15:46:59 -0800
X-CSE-ConnectionGUID: GQiVUnVqRAG/3etqM7IK+g==
X-CSE-MsgGUID: AwKIa4xNQbi9re0XmjVnFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,141,1794902400"; 
   d="scan'208";a="22780433"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Jan 2027 15:46:57 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjmKk-0000000014T-134u;
	Fri, 01 Jan 2027 23:46:54 +0000
Date: Sat, 02 Jan 2027 00:46:14 +0100
From: kernel test robot <lkp@intel.com>
To: Hermes Wu <Hermes.wu@ite.com.tw>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Hans Verkuil <hverkuil@kernel.org>
Subject: drivers/media/i2c/it6625.c:1107:1-20:
 it6625_audio_settling() asserts &it6625->audio_lock is held but lacks
 __must_hold(&it6625->audio_lock) or __must_hold_shared(&it6625->audio_lock)
Message-ID: <20270102004536.oU2rgm6Q-lkp@intel.com>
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
commit: 7d4bce293a8ffbb0903b98c0ad0de169afa9ac2f media: i2c: it6625: add I2S audio capture DAI
date:   4 weeks ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102004536.oU2rgm6Q-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 7d4bce293a8f ("media: i2c: it6625: add I2S audio capture DAI")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20270102004536.oU2rgm6Q-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/media/i2c/it6625.c:1107:1-20: it6625_audio_settling() asserts &it6625->audio_lock is held but lacks __must_hold(&it6625->audio_lock) or __must_hold_shared(&it6625->audio_lock)
>> drivers/media/i2c/it6625.c:2227:1-20: it6625_audio_validate_locked() asserts &it6625->audio_lock is held but lacks __must_hold(&it6625->audio_lock) or __must_hold_shared(&it6625->audio_lock)
   drivers/media/i2c/it6625.c:715:1-20: it6625_read_audio_info() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
   drivers/media/i2c/it6625.c:1158:1-20: it6625_enable_stream_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)
   drivers/media/i2c/it6625.c:1176:1-20: it6625_set_mipi_config_locked() asserts &it6625->it6625_lock is held but lacks __must_hold(&it6625->it6625_lock) or __must_hold_shared(&it6625->it6625_lock)

vim +1107 drivers/media/i2c/it6625.c

  1103	
  1104	/* audio is present but its rate is not valid yet. Caller holds audio_lock. */
  1105	static bool it6625_audio_settling(struct it6625 *it6625)
  1106	{
> 1107		lockdep_assert_held(&it6625->audio_lock);
  1108	
  1109		return it6625->audio.read_ok && it6625->audio.present &&
  1110		       !it6625_audio_info_rate(&it6625->audio);
  1111	}
  1112	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
