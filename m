Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556475;
	b=Ch686j7VljUWaRjJfaexGw9P/xD1gIXpV8trO7Mnl+iy/7twkSKVPlb9DH7dDSdPoLRV
	 WngUxzmneha17JCQfxyYLyQZIdtfEtPnlMbKykSXxTyS+PwrdWQe3DVfdqRlf9iMmeit8
	 Y3TkwfxsbZGAnB9jBgbBW8fKLTkAULv9+wB8QRc4xVtqH7bUO8H3tycIZamJnSKp6Ck23
	 9uPJ9URogMd4aGDiqAZKfo3U4fEH9PkjZ2UzsCM6fNzo+0js3292GkjDfHcZVGOsq8voo
	 puCQmp77TF5AEC6AZqwvFDslLa9iXRiui57lR9PNVIqxE7hvH2v74gLCeEnbqWW2p0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556475;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=AieggwbB4L+TJ5YqhWKW7MQRmKHK4ukQYFyqT5aZEKI=;
	b=ASjfCHrFJoyLnIj9Z/mfSBeKwf9fke8yIQLYABrAH4n1bIasgpmhKsrs04zNTiypGy7u
	 UPH3gWyFgfsKI3I4o9XZFnhV7vGzv7s/ByZpB066b48rhem5z9ZF5wPUJ2myAG7ZmffFo
	 YzXBAsuaDLZf+QOr5Wk6RBq3zX+mr0bpjAOdY9iWWBCc6t2toKnW8GOIgyUitDpm7DM42
	 9ab/qVMcagYzXmFLsyBBMG3bnqohVLE+T9agMHmoSYHx0/kmyhjG3VdopmbSkxd+xJvaA
	 qEM5oHxCNLG89RB27ycNU7kN8/va/1lOLuGYP+BzS2slq3/6hBbcQFRso65k3Sl8/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kRYsIbaJ;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69D86606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69D86606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kRYsIbaJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556475; x=1828092475;
  h=date:from:to:cc:subject:message-id;
  bh=AieggwbB4L+TJ5YqhWKW7MQRmKHK4ukQYFyqT5aZEKI=;
  b=kRYsIbaJ2KrCsDvFaJ5vQDixf3ndJuqQWbzGzIw31D17ukmqK+59KSMi
   MoZswHrh9DxBhCZO3q/zNOisie+Zhim9fCmzd+fI4zOXB3OMak20f4j7P
   96o0ZBHrh6ULNPSG6rMaRS9AhTvUv8xcM0CfHzDFfWCCgdSalxIKLYY/N
   mgPPnZCN1flazXGJGliijBPSVO+J1FXt9ylOwpwPRkpH+VDcmXIGdbLL/
   NrbmgY30qa+c93RBEJZcLlWEwhcQRcV8wboFy9wfV9Ydg8PGybBhUwtlV
   c/ZP/HmRd9fj9Q6HM3MX6qPAYMJMOY2AwNBOGFmYTT+4zVtuc/xDiilYE
   g==;
X-CSE-ConnectionGUID: pztmAQN6ROOLkLT1CvZv1A==
X-CSE-MsgGUID: 2WfAv+GoQ+mYKhCSNqAHyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384262"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384262"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:55 -0800
X-CSE-ConnectionGUID: VHNnyCmlS/S7hJ1usTjamA==
X-CSE-MsgGUID: Jl/fGfzZRpKxbt/r2hQ5oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498766"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004u1-1ByB;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:36 +0100
From: kernel test robot <lkp@intel.com>
To: Sean Wang <sean.wang@mediatek.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Felix Fietkau <nbd@nbd.name>
Subject: drivers/net/wireless/mediatek/mt76/mt7925/main.c:1239:25:
 sparse: sparse: incorrect type in initializer (different base types)
Message-ID: <20261204130749.JOu7teWf-lkp@intel.com>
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
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 6ace866cf6d2c5db3bcc8a0d55dcb2d705f2e7f8 wifi: mt76: mt7925: switch link STA allocation to RCU lifetime
date:   9 months ago
config: i386-randconfig-2302-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204130749.JOu7teWf-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204130749.JOu7teWf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6ace866cf6d2 ("wifi: mt76: mt7925: switch link STA allocation to RCU lifetime")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261204130749.JOu7teWf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/wireless/mediatek/mt76/mt7925/main.c:1239:25: sparse: sparse: incorrect type in initializer (different base types) @@     expected void *__tmp @@     got struct mt792x_link_sta * @@
   drivers/net/wireless/mediatek/mt76/mt7925/main.c:1239:25: sparse:     expected void *__tmp
   drivers/net/wireless/mediatek/mt76/mt7925/main.c:1239:25: sparse:     got struct mt792x_link_sta *
   drivers/net/wireless/mediatek/mt76/mt7925/main.c:1008:33: sparse: sparse: Initializer entry defined twice
   drivers/net/wireless/mediatek/mt76/mt7925/main.c:1008:33: sparse:   also defined here

vim +1239 drivers/net/wireless/mediatek/mt76/mt7925/main.c

  1194	
  1195	static int
  1196	mt7925_mac_sta_remove_links(struct mt792x_dev *dev, struct ieee80211_vif *vif,
  1197				    struct ieee80211_sta *sta, unsigned long old_links)
  1198	{
  1199		struct mt792x_sta *msta = (struct mt792x_sta *)sta->drv_priv;
  1200		struct mt76_dev *mdev = &dev->mt76;
  1201		unsigned int link_id;
  1202	
  1203		/* clean up bss before starec */
  1204		for_each_set_bit(link_id, &old_links, IEEE80211_MLD_MAX_NUM_LINKS) {
  1205			struct ieee80211_link_sta *link_sta;
  1206			struct ieee80211_bss_conf *link_conf;
  1207			struct mt792x_bss_conf *mconf;
  1208			struct mt792x_link_sta *mlink;
  1209	
  1210			if (vif->type == NL80211_IFTYPE_AP)
  1211				break;
  1212	
  1213			link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
  1214			if (!link_sta)
  1215				continue;
  1216	
  1217			mlink = mt792x_sta_to_link(msta, link_id);
  1218			if (!mlink)
  1219				continue;
  1220	
  1221			link_conf = mt792x_vif_to_bss_conf(vif, link_id);
  1222			if (!link_conf)
  1223				continue;
  1224	
  1225			mconf = mt792x_link_conf_to_mconf(link_conf);
  1226	
  1227			mt7925_mcu_add_bss_info(&dev->phy, mconf->mt76.ctx, link_conf,
  1228						link_sta, false);
  1229		}
  1230	
  1231		for_each_set_bit(link_id, &old_links, IEEE80211_MLD_MAX_NUM_LINKS) {
  1232			struct ieee80211_link_sta *link_sta;
  1233			struct mt792x_link_sta *mlink;
  1234	
  1235			link_sta = mt792x_sta_to_link_sta(vif, sta, link_id);
  1236			if (!link_sta)
  1237				continue;
  1238	
> 1239			mlink = rcu_replace_pointer(msta->link[link_id], NULL,
  1240						    lockdep_is_held(&mdev->mutex));
  1241			if (!mlink)
  1242				continue;
  1243	
  1244			msta->valid_links &= ~BIT(link_id);
  1245			mlink->sta = NULL;
  1246			mlink->pri_link = NULL;
  1247	
  1248			mt7925_mac_link_sta_remove(&dev->mt76, vif, link_sta, mlink);
  1249	
  1250			if (mlink != &msta->deflink)
  1251				kfree_rcu(mlink, rcu_head);
  1252	
  1253			if (msta->deflink_id == link_id)
  1254				msta->deflink_id = IEEE80211_LINK_UNSPECIFIED;
  1255		}
  1256	
  1257		return 0;
  1258	}
  1259	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
