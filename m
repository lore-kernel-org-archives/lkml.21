Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559116;
	b=zZ791Pc/oNwssrRksOBiEOzavCPiBBW9Qz8GfQUNl4AJQMRWVLSLvER7BnVnij1bf5RP
	 70xyQAWUMxOYApVtmGNDz7mXN1cvOkyKa6jZuxmg6+uS8ep4Hk6A+lwihEL5q440PXhHc
	 2d9b6TY88Ik5gcKQXzMI/BBpL3iF7+FAkX6zcSrYnhWCBiEm7gB02SRVgG9T20A1Y+GhD
	 /vJDy9Ic10Fvb4akFjGU9hMhC2O8Vr3f79bFQum8aDBvwtin+f6BIQ360wKJIs27YZLSn
	 vdZiibiM/F7QRITa6zAKvfCoD2V++qqGrJu5+9CT2HEn6mqH1M0nANhMM9Za5rQOeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559116;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Gjsy+Qx3xqEptBskqdb+VZChvDk2wtQ1AInrmXv/6w=;
	b=XM/cPQew25Nu39B6yX7T/Ba2WPPcKF0MaMGTOfKZyOaYTx6rzWfqKmICFjKbRed1geUn
	 5/irMwVG3ic9SgXR2vNrl3B+atbyx0N0m5iGwlLz6u/fmEPe0PTYeaa9dbC1Xy7ye1tgC
	 eeJvG9svXf4ET1rQnsEEyllySp1sRQ3qcSUGWWAU8MkW/LHP9DuJ7rA+xvrMwPZzwoXkE
	 fUyr/eVzCnwuDJmkUCGKA+1px4Gx5E8it3p/3Dt5+iYqAF9j/kS6k9uahI7/Dl3Pr7LDV
	 Pk5OddE9zdmIYGHGRU9SBZkxWTatSmg+v+goz1p3yrHg47beRSKrJ76plcDYkx6q1Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ClojJVOM;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47565606A6AF;
	Fri, 18 Dec 2026 01:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47565606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ClojJVOM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797559116; x=1829095116;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8Gjsy+Qx3xqEptBskqdb+VZChvDk2wtQ1AInrmXv/6w=;
  b=ClojJVOM9EPHmGRtrnaWepQDaR86xAwzZ+SWGCO93UYaXb8HG8qnhZug
   3lrP4tGE1ecepOONRzpiMObqV9bKx27VAwQ7jbHrzNnG0HgH8kUE4msa9
   GYMyDE6y46mc06ukwx8KUPZaMfsiBZxibuE1wDwVczBIQKbokfERSWi8n
   4tBPAd+sLsJO8sfvLzbHIDwT3dqgeN7bD6fIHdsj7cVYTpELQPu0afIG/
   Kj+b8PSfYXJWFJResrNiU7V4RmCCUJaOVZRROJZ6866l3a7Ys9txMLydM
   1SEFuSDCHRbCIkoop9TyurW0BSJ28Uy86quvjcBQy629x1E+dVmWfoho3
   w==;
X-CSE-ConnectionGUID: Cvpp1B4SRhm6cBV5T8T5BA==
X-CSE-MsgGUID: 8DT+ZSb0RfyPjv1EBfx7WQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6723778"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6723778"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:58:36 -0800
X-CSE-ConnectionGUID: ERQRYKG+SuWp2TZFQjurcg==
X-CSE-MsgGUID: oRiA+JE/SIuRer4fRd5lzQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17768168"
Received: from emr-371.sh.intel.com ([10.112.106.129])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 17:58:32 -0800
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
Subject: [PATCH net v4 2/2] bonding: cancel the slave notify work before putting the slave
Date: Fri, 18 Dec 2026 09:58:17 +0800
Message-ID: <20261218015817.2859365-3-baoli.zhang@linux.intel.com>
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

Commit b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before
freeing struct slave") moved the cancel of slave->notify_work into
slave_kobj_release(). With CONFIG_DEBUG_KOBJECT_RELEASE that release is
delayed, and by the time it runs the bond may have destroyed bond->wq.

__bond_release_one() queues the notify work while holding RTNL, so the
work fails rtnl_trylock() and re-arms itself with a one jiffy delay.
destroy_workqueue() in bond_destructor() does not wait for a delayed
work whose timer is still pending, so the timer can fire later and try
to queue the work on the destroyed workqueue, which triggers the
"cannot queue" warning in __queue_work().

bond_enslave() has the same problem on its error path.

Cancel the work before putting the slave in both places. The work only
trylocks RTNL, so cancelling it synchronously under RTNL is fine.

Fixes: b9ad3e9f5a7a ("bonding: wait for sysfs kobject destruction before freeing struct slave")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
---
 drivers/net/bonding/bond_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index a02d9c8218c22..f3a2a5d1a12dc 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2398,6 +2398,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	dev_set_mtu(slave_dev, new_slave->original_mtu);
 
 err_free:
+	cancel_delayed_work_sync(&new_slave->notify_work);
 	kobject_put(&new_slave->kobj);
 
 err_undo_flags:
@@ -2599,6 +2600,7 @@ static int __bond_release_one(struct net_device *bond_dev,
 		slave_dev->priv_flags &= ~IFF_BONDING;
 
 	bond_xdp_set_features(bond_dev);
+	cancel_delayed_work_sync(&slave->notify_work);
 	kobject_put(&slave->kobj);
 
 	return 0;
-- 
2.43.0

