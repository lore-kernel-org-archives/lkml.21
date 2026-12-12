Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119592;
	b=l/uYR43LvnwLg5ItYxhydRANd+vIgUOHtl6bIlnVllIETnLzeFZ6/z3N+VXenUqLTAk9
	 /y2x1ePze4i1BUlPXpzoi9rTmhNj4557W9tJyMBw838vEG2YMMD/H3F92w9wVpvYHmyyo
	 iGTl8uYmUjotk5Qv99j6d0d1spxz66rs+NeKT2wuPJX23DVNJjlxOOO0vGHvTsldD2Pfa
	 bbdPmiOCAElxP6Y7AmIJXZlSzPuV0Oqtdm1MheCUyIt4kZzRGuanFrLn9d6X74IClCBan
	 G4DWW/i+ztIiG7t4gK8qn5QDZeIL69BxwixUBBFdDmBV5ox4yDgHgmYieJiAFVBduHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119592;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yvn/Q2UdGE074kzgTHxpLgo4nhEE7Z6LQ0p9zSesMJ4=;
	b=AK0pUhog3utrPMHw4xIPi+nBzxvL0C+hAU+54LGyo4xbK8nADvpw/df9wqFBzi70X+bK
	 0q1CUll7iN6OsG0eeFzF/RyLevI3ZWAglrOg8HjWwFAYgWMtJYhBpAyE8/CyEeIHgM8xG
	 GRkjeTHWYDcRMD3Hhdg6nmrzK3UuWRiB9nn1YkZIW8JK1xp1DPa4nCImLijDKi/9R/4/h
	 UcjZ1B059KZD8ouFC3kPMs/NiX9EFjOrCJm4kJ5KzP9EF6nCVxijWzHbVGjaPFqPubXpU
	 8mD3MsEyty52u6o9/icA05wKb4vbFKopP7JM0+uUvkgpxa4QXVhNdqQerNd9KY4IWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N2wY0H6W;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963D8606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:53:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 963D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N2wY0H6W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797119592; x=1828655592;
  h=date:from:to:cc:subject:message-id;
  bh=yvn/Q2UdGE074kzgTHxpLgo4nhEE7Z6LQ0p9zSesMJ4=;
  b=N2wY0H6WdzAE/eJ4xrr4GhhUIW6SjkNZKz5rrX+n7DPUs3WHaxH2/Y2/
   Ued6n/r6cg6uzk7Mia+FZkH5d45jNdDsvAuqDEIt9EgnAyPTVtnh3dyFX
   4eAbut+rqCM4fxpFZfSGdFFtSiPu4dsVGTcDovlxNVM1iid29CfgoVvee
   lvDkBkXZfYOFcwkgM1NTNL608bur+lX3dFOsry0hZK0XP8fLDGwLyb+9j
   mRbWXQZkzo40NfcBBIWKkbA+b7n4E0ep4FBU6EMNElWjGB4SsFdAwNIeT
   CFPR4FAPe+NssHkG7a68+J90CZNNqfz6Jjd79/z4dayC8myuH6o2Um/g3
   Q==;
X-CSE-ConnectionGUID: T7vfQ6x3Qy6dm6PXfsua8Q==
X-CSE-MsgGUID: 4TBFm8s0To20fcvfo/OxVw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6147468"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6147468"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 15:53:11 -0800
X-CSE-ConnectionGUID: CRWH6nHCQoaJBD4MNTqBnw==
X-CSE-MsgGUID: Cl9TmKx/TIGNo2Sz3qpJOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="17953293"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 12 Dec 2026 15:53:09 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcWtn-000000002Gx-0RDz;
	Sat, 12 Dec 2026 23:53:07 +0000
Date: Sun, 13 Dec 2026 00:52:20 +0100
From: kernel test robot <lkp@intel.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org,
 Dinh Nguyen <dinguyen@kernel.org>
Subject: drivers/firmware/stratix10-svc.c:1447:6-25: WARNING:
 atomic_dec_and_test variation before object free at line 1448.
Message-ID: <20261213005138.FCbaJJ6X-lkp@intel.com>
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
head:   368c8aaaef5e76664339c54d364cd65e0a1970b0
commit: 4b00d3b2f84324af9732d663cf0d228a074a37b1 firmware: stratix10-svc: Use proper atomic to fix possible double free
date:   5 weeks ago
config: arm64-randconfig-r2111-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213005138.FCbaJJ6X-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 10.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 4b00d3b2f843 ("firmware: stratix10-svc: Use proper atomic to fix possible double free")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261213005138.FCbaJJ6X-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/firmware/stratix10-svc.c:1447:6-25: WARNING: atomic_dec_and_test variation before object free at line 1448.

vim +1447 drivers/firmware/stratix10-svc.c

  1408	
  1409	/**
  1410	 * stratix10_svc_remove_async_client - Remove an asynchronous client
  1411	 *                                     from the Stratix10 service
  1412	 *                                     channel.
  1413	 * @chan: Pointer to the Stratix10 service channel structure.
  1414	 *
  1415	 * This function removes an asynchronous client associated with the
  1416	 * given service channel. It checks if the channel and the
  1417	 * asynchronous channel are valid, and then proceeds to decrement
  1418	 * the reference count for the common asynchronous channel if
  1419	 * applicable. If the reference count reaches zero, it destroys the
  1420	 * job ID pool and deallocates the asynchronous client ID. For
  1421	 * non-common asynchronous channels, it directly destroys the job ID
  1422	 * pool, deallocates the asynchronous client ID, and frees the
  1423	 * memory allocated for the asynchronous channel.
  1424	 *
  1425	 * Return: 0 on success, -EINVAL if the channel or asynchronous
  1426	 *         channel is invalid.
  1427	 */
  1428	int stratix10_svc_remove_async_client(struct stratix10_svc_chan *chan)
  1429	{
  1430		struct stratix10_svc_controller *ctrl;
  1431		struct stratix10_async_ctrl *actrl;
  1432		struct stratix10_async_chan *achan;
  1433	
  1434		if (!chan)
  1435			return -EINVAL;
  1436	
  1437		ctrl = chan->ctrl;
  1438		actrl = &ctrl->actrl;
  1439		achan = chan->async_chan;
  1440	
  1441		if (!achan) {
  1442			dev_err(ctrl->dev, "async channel not allocated\n");
  1443			return -EINVAL;
  1444		}
  1445	
  1446		if (achan == actrl->common_async_chan) {
> 1447			if (atomic_dec_and_test(&actrl->common_achan_refcount)) {
> 1448				ida_destroy(&achan->job_id_pool);
  1449				ida_free(&actrl->async_id_pool,
  1450					 achan->async_client_id);
  1451				kfree(achan);
  1452				actrl->common_async_chan = NULL;
  1453			}
  1454		} else {
  1455			ida_destroy(&achan->job_id_pool);
  1456			ida_free(&actrl->async_id_pool, achan->async_client_id);
  1457			kfree(achan);
  1458		}
  1459		chan->async_chan = NULL;
  1460	
  1461		return 0;
  1462	}
  1463	EXPORT_SYMBOL_GPL(stratix10_svc_remove_async_client);
  1464	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
