Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559113;
	b=GQRL37EWNMiqas3k9b8B0triSPTanYJZvWiDkAzMFwu9GrTZZcuWQi8nyy/5xCeKcNPg
	 pFDNvCL0qawoTIgeLKnx0F6Etk5vDgEZMtSYwLaAXsJqQd8KlMdST8mf/0KvYiZwhEJ7I
	 Ik9l8hwJmGIGFSPJBU8VPhVvRj/OaumdJyYxsNINwg53SWBEuPIzNp3W86kVLdXGBqj7e
	 1e36K9fbn4I9kfLM43iSdiZKLVAG65E53gMR57BLgjRKnfXwbZYdxt5oCupaNgU9kLHZi
	 nWrLQd/ODXMJK2orhE4eWsTl1LWoyyRPju9d+LqMz8slr66D2m4ShUPpAcAWTaVc/bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559113;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k11ChqIybR5V8q0Yls24DK6zbP2ZX0OVIHox4OMEpDM=;
	b=Dj6pS5txSmxNjUzwzkaUeJLSBzXcO6QQ6N581tON5Nt+v8zf8lMN7q0YyC8cISTpTmbI
	 7BTy4aYXAd99/+3F7sIQEA6se3fugLZjfmM4NEtFNKkvTiEJdqFc5mMnZ/eAxuHuRRKPm
	 QLWK4FxYJj0oRG1M1PM6WXmfUfj1UgPq65uPagnUYkuUAddTJS9BTS5T0kSYz+JPaKbG5
	 7UdAkJsqNXC3IwH1DdgsAIiCLioAidgxMyfw/Da6O/iAjs8tIZ9O5jzqjdTfOU0Ga8iwg
	 lGAyW84Y+TKsFoh/adZ72KaxpCgJSXwmYopwyp5Q5iJgmt293QfpyEDv5FnlKS9HtTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zh+dEk+s;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EB7606A33F;
	Fri, 18 Dec 2026 01:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02EB7606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zh+dEk+s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797559107; x=1829095107;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=k11ChqIybR5V8q0Yls24DK6zbP2ZX0OVIHox4OMEpDM=;
  b=Zh+dEk+sFyBWk5ipUeW3rovXETZG1m7rFDTSRtCRPPGl2Uc69BBipVb0
   ckHrJ5RWDhJSbV0Jv2CL9Bpy9BWrcfL87goNYeIU3EA3ThYDfeJ5fQZoH
   grfljcwH/b7jCRrOGVyh6edituUgRQPufV3Z9zfe9drpA2ljaKX7n6rRN
   RtOwcU7Id7h6/kk/BlITsHKmUr0ZGpCGe5z3on5mlzHvPShMxpywKgWWQ
   T//sFDaUFgweu8Pp22MfbudU4qcrOyLEEqlqJjlC75J+xLFqQaRk7pxhS
   RQyPZEn4NcukZUiZaDj7JI6aSUFbhCtKXLgRzQG0bCOn5se5ZJzTfNjCJ
   Q==;
X-CSE-ConnectionGUID: aq9mPhAITAi+kOadpJMYMA==
X-CSE-MsgGUID: nRCS1KA6T7OT4vtBoERFKA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6723748"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6723748"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:58:26 -0800
X-CSE-ConnectionGUID: Srb4B41XTFSF3eoUcAopJw==
X-CSE-MsgGUID: QE8AczcpRDWDAVks8snKmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17768146"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:58:22 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: Jay Vosburgh <jv@jvosburgh.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jamie Iles <jamie.iles@oss.qualcomm.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Simon Horman <horms@kernel.org>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	baoli.zhang@linux.intel.com
Subject: [PATCH net v4 0/2] bonding: fix slave teardown with a deferred kobject release
Date: Fri, 18 Dec 2026 09:58:15 +0800
Message-ID: <20261218015817.2859365-1-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before
freeing struct slave") moved the final cleanup of a slave into the
release function of its kobject. With CONFIG_DEBUG_KOBJECT_RELEASE that
release runs one to four seconds later, when the bond may be gone, and
two parts of it still depend on the bond:

1. slave_kobj_release() reads the bond mode to decide whether to free
   ad_info. Syzkaller found this as a KASAN slab-use-after-free on a
   kernel with CONFIG_DEBUG_KOBJECT_RELEASE.

2. slave->notify_work is cancelled only there. It can re-arm itself on
   bond->wq after the bond has destroyed that workqueue. Sashiko pointed
   this out in its review of v3.

Patch 1 is v3 unchanged. Patch 2 is new.

Testing, with KASAN, lockdep, CONFIG_DEBUG_KOBJECT_RELEASE and
DEBUG_OBJECTS_WORK/TIMERS in a QEMU guest:

- Patch 2's problem needs RTNL to be busy when the notify work retries,
  and the slave release to come after the bond's own queue kobjects are
  released. To hit it, a test-only change made the work always fail
  rtnl_trylock(), and the bond was created with tx_queues=1. Then
  creating and deleting an active-backup bond with a dummy slave 20
  times gave "workqueue: cannot queue bond_netdev_notify_work on wq"
  from delayed_work_timer_fn() with patch 1 only, and nothing with both
  patches.

- The bonding selftests give the same results with and without patch 2,
  and there are no lockdep, KASAN or debugobjects reports.

Changes in v4:
- Add patch 2, which cancels the slave notify work before the slave is
  put (Sashiko)
- Rebase on net/main

v3: https://lore.kernel.org/netdev/20261216015133.1142601-1-baoli.zhang@linux.intel.com/
- Drop the comment above kfree() (Greg)
- Collect Reviewed-by from Hangbin Liu

v2: https://lore.kernel.org/netdev/20261211003302.3934147-1-baoli.zhang@linux.intel.com/
- Collect Reviewed-by tags from Jiayuan Chen and Simon Horman
- Cc Greg Kroah-Hartman, who reviewed the commit named in Fixes

v1: https://lore.kernel.org/netdev/20261120130814.2131659-1-baoli.zhang@linux.intel.com/

Baoli Zhang (2):
  bonding: fix use-after-free in slave_kobj_release()
  bonding: cancel the slave notify work before putting the slave

 drivers/net/bonding/bond_main.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)


base-commit: 6d1727c1573e687c576cfdc9a49e45450f01df51
-- 
2.43.0

