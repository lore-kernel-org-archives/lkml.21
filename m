Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559117;
	b=4+pEFH3ZE5SMmsGkGVw4fDEO+MiKVZbW9/HCDeOTZkb7fuF5198nTItT3bbdxUbW6/vC
	 Z+5Oecli0TMMG5u+zVd8gv+EcpIMBUg/Iww5jB4MEo6lCnbHEvV11OVNlgXpbIJLx6LGe
	 bdtjK15s9rEm+V0QF7oIiPnvywRC1H8f1VJFMzhLr9rQ7aTNIb0IXo5gAyEr0DvNaEfNr
	 mYc+QmsyKkLnXDwhmY144/MLK7TZMSdRUUTHrvtv4Edm2XDOy7WkDoKUjU0kWSu2eOn53
	 yhsh/YPbHvb4haykSYtiitYWwtuia6hV3XmErshX8LqFx8gD75KqkouO274QjF9/XJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559117;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=07DpFKtlsPu5DGVF5JV3QEHzgWMk1N2ymur5P7wDTLE=;
	b=oZBXE4HPXYjMpglY448JPYDFOCznPDBinwrnZy9lqrLCBsMYGAVK4I2Vp1+QA+SFyNYz
	 gCEhJM8BJRJiCqqhMEiI5m6D+tfzT/MpTENPNEL9IxG3xmd87viTpfY3Jcn8IBxpih0DQ
	 yVMI6KUXiEhsTxojr09HHtx9pzTNcqBRVDSf3IDFgKAj6kaeWSk6dPVrMC0Vrc3pyEs/V
	 hkOwsmqwX0NolmW2xi+te3a2p4FcDlDtOLZGa0CamYHxFHVS/CBffmZlXZmJgkD6XWjo/
	 kRw9L/Jnb4qG31fMDmqZnIi8KV7n2iAXLKjNH5StL5nmsfBdVW3F8T9XmHRX2iSPRIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0q3JChm;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D759F606A69A;
	Fri, 18 Dec 2026 01:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D759F606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i0q3JChm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797559112; x=1829095112;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=07DpFKtlsPu5DGVF5JV3QEHzgWMk1N2ymur5P7wDTLE=;
  b=i0q3JChmYHhSZwYLD7EhOrgGNhNy3WTWkjO6h/6pLGMj3No8ROpvJFme
   TbXosQmJ+hNsnjrL9rqKaaX9RB4m7T+VX3ieETJuWBvCYtobicx6e+c+P
   zizrRjx4GZX3vUfbncxLg5iK5W/4ERbMHRFScXOCn2iYRq3ihAg0ykrS/
   QVn6cTF95nCHJnNCZyR1R/QpXTh17xQBcCD65W8qSMFISU6nSEzLAzV3t
   KksRuwmH13otkkFyLurY7TG0BgmrafnGHN/Ba1ci6/KMdqu5VfB1NtEmW
   2eOvesugeSNVIrdT8YLfcNvIpEZtNh+2aFlzBiLq0DpYhNk4UHdNc3jmI
   g==;
X-CSE-ConnectionGUID: NaMdio2GSX6MJUuxpMV2pA==
X-CSE-MsgGUID: dOuGjrpUSse8WoEGXGngVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6723764"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6723764"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:58:31 -0800
X-CSE-ConnectionGUID: kr7HDq1hQSauz3/DhpklBA==
X-CSE-MsgGUID: Of/8E5ZUQl+7xVRzEraHQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17768155"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:58:27 -0800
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
Subject: [PATCH net v4 1/2] bonding: fix use-after-free in slave_kobj_release()
Date: Fri, 18 Dec 2026 09:58:16 +0800
Message-ID: <20261218015817.2859365-2-baoli.zhang@linux.intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218015817.2859365-1-baoli.zhang@linux.intel.com>
References: <20261218015817.2859365-1-baoli.zhang@linux.intel.com>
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
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
---
 drivers/net/bonding/bond_main.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c75548fa..a02d9c8218c22 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1732,11 +1732,9 @@ static void bond_upper_dev_unlink(struct bonding *bond, struct slave *slave)
 static void slave_kobj_release(struct kobject *kobj)
 {
 	struct slave *slave = to_slave(kobj);
-	struct bonding *bond = bond_get_bond_by_slave(slave);
 
 	cancel_delayed_work_sync(&slave->notify_work);
-	if (BOND_MODE(bond) == BOND_MODE_8023AD)
-		kfree(SLAVE_AD_INFO(slave));
+	kfree(SLAVE_AD_INFO(slave));
 
 	kfree(slave);
 }
-- 
2.43.0

