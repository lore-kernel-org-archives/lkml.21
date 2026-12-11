Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949192;
	b=yCsHxRWFqTVGZkVsrdD0N3FPdyMs6NzwqSS9uG3zU8uXVeKUgoWvYOoBeV+QhB+um4ie
	 Tu1dJK5ri1hur+HyTaCCUsYvFee61OxvDZwcQQZsrANmkfCMIPX6Ntr7Xa02KJ6SybbGC
	 ki2LXBRIBejdKCDgNcXrgTtDDMjaD334W3J8RZ5X/b7jiwPdCME+hezOK/rS5Kby2OqjS
	 UIF7XCgNJpFliIBsBnHWrxu0LQa4/4fLcgL7TCasTh6/FyR8erKfXs11QGU5UOe6BKFVw
	 fWjyvEqT1P+rkyFkzYxDDPjoUe8cy0VkTHUK00s/Nae9+N1JBYcBvXU1rxSn1GnOh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949192;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RcD5+vVtxrQZot7sS6Xi4xqqIRZaRNzaA8JmyvMoScY=;
	b=pj8+X75quv3oxTPYvWnnAI8x6TQSYk3lFiMYN/SibIBAP5GW/41qWQ0rqYS2ke5rh1zJ
	 BurMKIcISaplS/w4LH1RAAJLv/+hu27TtbbZX15mDh67fgBHaXZMwdJuldsk+uo97skiR
	 5Pjm2CYy9vftKKkaShMzmTalmPjCgMaByUkYLjLppTmptk3bPtFS0TDAD5xdQWCEPr7Wv
	 ESs8ry8DBObjUItV0ntR4sRIgwgq/XEvAiJ4FKfVwA7a/tDyZdnaf04qGtRJ5yYGgG++9
	 Z1eYTULm06bvYNsjNHiVBgwNUC16xjisaDcxcA/btE/S3BYGTIl0IjiF6ma2MBFaqWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="FW1/EBx3";
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61961606A31A;
	Fri, 11 Dec 2026 00:33:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61961606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FW1/EBx3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796949191; x=1828485191;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=RcD5+vVtxrQZot7sS6Xi4xqqIRZaRNzaA8JmyvMoScY=;
  b=FW1/EBx38RHV4N5WTOEipo8DCFF6XGnqVgxbw0kDBnZ/mi5z/o1RWLXn
   S7RJOPNyCYvdjM8uQEqY8bP0/s6MIJYJZqpa9pPwZyfoM4tqTA1OWFqKK
   pzSU9n7IXRaaIysVXgD+Wl4fEjRW5n0pyHOaTTR9zVpzL/WmiCYcmMkRj
   yLE9642iNYC9to+pisSMebMU0qAygh0yTzNr5MNqTlzqVA7jPBhp+tEJV
   m0uhHUs9W4BrbLH0AuHCUfy472xeFs8fZ7wqgsn8jaYWCU2TsyEYSL06Z
   VKp8XbbW0dH1PRyy1oY2l0Nkql5HK3PU/7Q+RYvGSGGvSRseN6y28CEy0
   g==;
X-CSE-ConnectionGUID: b0UtgKx+Q6G5u7pAug5GaA==
X-CSE-MsgGUID: Vebyge9sRc+2JXAzl1ttkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5880389"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5880389"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:33:10 -0800
X-CSE-ConnectionGUID: Aclo50LJSaS8JIVHMC1Zmw==
X-CSE-MsgGUID: DkSJ+R2tTUiTCO/dpGOz9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17373061"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:33:08 -0800
From: Baoli Zhang <baoli.zhang@linux.intel.com>
To: jv@jvosburgh.net,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com
Cc: gregkh@linuxfoundation.org,
	jamie.iles@oss.qualcomm.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baoli Zhang <baoli.zhang@linux.intel.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Simon Horman <horms@kernel.org>
Subject: [PATCH net v2] bonding: fix use-after-free in slave_kobj_release()
Date: Fri, 11 Dec 2026 08:33:02 +0800
Message-ID: <20261211003302.3934147-1-baoli.zhang@linux.intel.com>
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

slave_kobj_release() dereferences slave->bond to check for 802.3ad mode
before freeing ad_info. The slave kobject's parent is the slave device,
not the bond, so the bond may already be gone when the release runs.

Normally the last reference is put while the bond is still alive, but
with CONFIG_DEBUG_KOBJECT_RELEASE the release is deferred and the bond
can be freed first:

  BUG: KASAN: slab-use-after-free in slave_kobj_release+0xe8/0x100 [bonding]
  Read of size 4 at addr ffff888112c99118 by task kworker/9:1/60681
  Workqueue: events kobject_delayed_cleanup
  ...
  Freed by task 60681:
   kvfree+0x31/0x40
   netdev_release+0x8b/0xc0
   device_release+0xdf/0x2a0
   kobject_delayed_cleanup+0x148/0x520

ad_info is only allocated in 802.3ad mode and is NULL otherwise, since
the slave is allocated with kzalloc(), and the mode cannot be changed
while the bond has slaves. Drop the mode check and free ad_info
unconditionally.

Fixes: b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before freeing struct slave")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Simon Horman <horms@kernel.org>
---
v2:
  - Collect Reviewed-by tags from Jiayuan Chen and Simon Horman
  - Cc Greg Kroah-Hartman, who reviewed the commit named in Fixes
  - No code change
v1: https://lore.kernel.org/netdev/20261120130814.2131659-1-baoli.zhang@linux.intel.com/

 drivers/net/bonding/bond_main.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c75548fa..ef4b024fa8611 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1732,11 +1732,10 @@ static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
 static void slave_kobj_release(struct kobject *kobj)
 {
 	struct slave *slave = to_slave(kobj);
-	struct bonding *bond = bond_get_bond_by_slave(slave);
 
 	cancel_delayed_work_sync(&slave->notify_work);
-	if (BOND_MODE(bond) == BOND_MODE_8023AD)
-		kfree(SLAVE_AD_INFO(slave));
+	/* ad_info is only allocated in 802.3ad mode, NULL otherwise */
+	kfree(SLAVE_AD_INFO(slave));
 
 	kfree(slave);
 }

base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
-- 
2.43.0

