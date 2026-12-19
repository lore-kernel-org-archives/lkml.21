Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797650419;
	b=sFts9bgdbcleov9TGSZ5dIbrtDSoUY7UOBKt0yNN5P6kX9Pc9z+XQ6P5NvGZSXh3wAo/
	 z1hiaWAxEIRtgC3Uk9R+xcMZi3gUbm1WtceR9MtWmQnwz1xPytrZwwU1VayfpbBSBqGdA
	 zgMfFbECZl6b0HApdzJPmVM1mQzfa3AGl5pVaKnpxTVU7D8SQbQ4PqTLn8Qj45yykgyaU
	 QtxTfHDNGWaXcGEs1ibr8u47wovfbn8I9X5hNICC5GJDSZ4Vi6qevph9V04nrMLYOJP3/
	 E5lX67n3fhQsB3BYdJnoaKMdEMb2ykj/w6ZFTCTRm8Vme2FHR079XleU6nFfE04GsVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797650419;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=czlgBu8IGIbyTlkuo4tloU/fKp11kr+ciKkgQk5qHZI=;
	b=aBWmxbz5uAHBsxVqzDTdmascM7HXM+FEs62lXaks8MylXyKTAb3/DsbcQ7kd/ZZ+N0aP
	 CKxRtkSdarzYJYEnwDaUWpq3uLpNhTFo/2bh8v9a2iN6VZGE1NbcffGicoiXyMh9EtrHE
	 5pDJKXjwjtHcKLT+71hkeVdLJN4VEM1uf6/C068TJaLmP3Bzr1Nl5Yi4PlZXfz/prryC2
	 dIZOnoJi1rbWFBb0h64zKNHGSFDsw4YFyf22sOaVu0d0Yw1YMh4hJC2WeAnHFi0KyUykR
	 PHWnTZqzBLPhTI5c92u4WgQiVDBkD3tQbjOtMsvfR+olIV6LuK6Tf7m1QHZYMwHuNXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H5E51CFg;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 739F2606A693;
	Sat, 19 Dec 2026 03:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 739F2606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=H5E51CFg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797650419; x=1829186419;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=czlgBu8IGIbyTlkuo4tloU/fKp11kr+ciKkgQk5qHZI=;
  b=H5E51CFgF9sGg0nu1EFiEmD8uJPyAVFSHv5/lF/Kz6vzxEQBOsrsNJHQ
   L87yKs2ScLDTscjRAEjnNqpXgirkxOEqs7RRaBvRA9btRl/DeSGpe7347
   d5SISApuHE42ZdkKAmHJhPP4GXlH9ZitUIIu/eIJWuXQtBY51N/qBFoFr
   vqfePCLJKJC+UfaCgcTUm6llNWud4MsizGpVtN4FxZ5HnYWsGczrx7Lh1
   08QyZ7rQnZuA+VTSJoSjz9vW5RvDavfcN80xLcwZBnGhfCC9N7ZjYTDSF
   Dv7y8VzyRXUq/yWEM1Cyz8kfCEfPsGuVeqgjYPXx42FpNUEiQt2eEwVji
   Q==;
X-CSE-ConnectionGUID: af9MQx70RsqE7BrjNfpl+g==
X-CSE-MsgGUID: cSerXNAlSyOrhqdGcVk36w==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6676947"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6676947"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 19:20:18 -0800
X-CSE-ConnectionGUID: SPyX00aPTkiniQ5PxvFf1A==
X-CSE-MsgGUID: +Lzzq7D5Qn6QndrZDlxLkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="17955955"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 18 Dec 2026 19:20:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xekzV-000000004pZ-0bb2;
	Sat, 19 Dec 2026 03:20:13 +0000
Date: Sat, 19 Dec 2026 04:19:30 +0100
From: kernel test robot <lkp@intel.com>
To: Nave <naveh.me123@gmail.com>, krzk@kernel.org, kuba@kernel.org,
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
	horms@kernel.org
Cc: oe-kbuild-all@lists.linux.dev, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+c2d417f06523d8133c6a@syzkaller.appspotmail.com,
	Nave <naveh.me123@gmail.com>
Subject: Re: [PATCH net v3] nfc: nci: stop queuing cmd_work when
 unregistering device
Message-ID: <20261219041509.ThUJiYr1-lkp@intel.com>
References: <20261217170238.19271-1-naveh.me123@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217170238.19271-1-naveh.me123@gmail.com>

Hi Nave,

kernel test robot noticed the following build warnings:

[auto build test WARNING on net/main]

url:    https://github.com/intel-lab-lkp/linux/commits/Nave/nfc-nci-stop-queuing-cmd_work-when-unregistering-device/20261217-190238
base:   net/main
patch link:    https://lore.kernel.org/r/20261217170238.19271-1-naveh.me123%40gmail.com
patch subject: [PATCH net v3] nfc: nci: stop queuing cmd_work when unregistering device
config: nios2-randconfig-2200-20261219 (https://download.01.org/0day-ci/archive/20261219/20261219041509.ThUJiYr1-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261219041509.ThUJiYr1-lkp@intel.com/

smatch warnings:
net/nfc/nci/core.c:1655 nci_cmd_work() warn: inconsistent indenting

vim +1655 net/nfc/nci/core.c

  1629	
  1630	static void nci_cmd_work(struct work_struct *work)
  1631	{
  1632		struct nci_dev *ndev = container_of(work, struct nci_dev, cmd_work);
  1633		struct sk_buff *skb;
  1634	
  1635		pr_debug("cmd_cnt %d\n", atomic_read(&ndev->cmd_cnt));
  1636	
  1637		/* Send queued command */
  1638		if (atomic_read(&ndev->cmd_cnt)) {
  1639			skb = skb_dequeue(&ndev->cmd_q);
  1640			if (!skb)
  1641				return;
  1642	
  1643			kcov_remote_start_common(skb_get_kcov_handle(skb));
  1644			atomic_dec(&ndev->cmd_cnt);
  1645	
  1646			pr_debug("NCI TX: MT=cmd, PBF=%d, GID=0x%x, OID=0x%x, plen=%d\n",
  1647				 nci_pbf(skb->data),
  1648				 nci_opcode_gid(nci_opcode(skb->data)),
  1649				 nci_opcode_oid(nci_opcode(skb->data)),
  1650				 nci_plen(skb->data));
  1651	
  1652	
  1653					nci_send_frame(ndev, skb);
  1654	
> 1655			spin_lock_irq(&ndev->cmd_q.lock);
  1656			if (!test_bit(NCI_DESTROYING, &ndev->flags))
  1657				mod_timer(&ndev->cmd_timer,
  1658					  jiffies + msecs_to_jiffies(NCI_CMD_TIMEOUT));
  1659			spin_unlock_irq(&ndev->cmd_q.lock);
  1660	
  1661			kcov_remote_stop();
  1662		}
  1663	}
  1664	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
