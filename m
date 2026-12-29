Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506813;
	b=u1tsCvjrHif6ZGFEZDaTIlmn5wCS2cnXExl7Z3RaSXuAWBvpXgV0/VcljXZL30MhP3kX
	 f2FXwXNFkU/zxWSEJahcealkIBVDvzc/WrH/eXvrqJJSAiTpsjao3wm6BXbiCwtJjbMKS
	 4j1pMpVny/61U/K1ACzuDOi7d2jCFlBkzZJU5MNoOt3uQyNqdUkZlp0HbdMy/O7G/ZKCR
	 DkYKaYVraV/pfK3Ym0y5eedMqBdMTlWCQw5bjVz0qVmtZG/BBTYPITBEpFZzpjEC13A5Y
	 X/9vNqJ3/4CFDm4Ul0CLi8UsYPpAPwpCEoj/CE9NgR/QvDSJuEU7rTVm3cUkbObA71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506813;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i1uJX0bdv1HKgo20G8Vlbu/PECTV7VzoqfgfaQqyedg=;
	b=r0wdCY3tXzFIFFQUfZeVTtkMiZ8VtC+Oxahy3mKPq7/IZz9+chVI5aiACtPMpUl0qyj0
	 frsk5bqsdMJAOfwsxOOJA8zKb+wUP4peak1gsLI8YgwLJ5IA90psTD9LmBCeG41X9sT6g
	 +BQf2gZDACm1ZTI4AxjSCq9fsJOtMuyHHVfYwt8pkJLNV2fiSMLP93MAFe1Si1voCCDzw
	 RlHpdAguV8URmKuosjpAZkzF9e/U/ef+j3Wra9AtTiF4wr2RMHXSQQ9vkqGiFk2gC+9Ka
	 rks5AnsOAnz5h0HbGvVVcJ1s1aK7IyN1sAMPY9a5c/BOHdkOp5SvSkNsZs2pbDBZKOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=Lp8hetlu;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D73606A31F;
	Tue, 29 Dec 2026 01:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D73606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=Lp8hetlu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=i1uJX0bdv1HKgo20G8Vlbu/PECTV7VzoqfgfaQqyedg=; b=Lp8hetluYx23
	a0k+ELCSCIx9U++2YcR0lva1RhP1PnRE81/S8ElPvLCyuR1krmg1tsjXfHvg0D3M2DJcpERKvHoC0
	5Gw14YDppyHszGaxjUgtV1uQwhYcfTBVya5cELSqiggwUd0KeiIboXDxTa3UsoPCMPwQs/S0KuQJS
	hESQLKDb0TyHNhvzgev/mvijbh13jZMZVyCVDx+c97ZSMRq17LCXQg+e94oKQ/qeiaAJO9GILgP/4
	K6iJ0PaIGqcAEXE53dPrL99eouNzmsvI5rxxcAQyxrr1sn/8PmAFBCxoMK3nvbMYu2FPsle8MRDtF
	1DsNZQ9aDTrHI7U4rOSdMQ==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiLlr-00BcSS-00;
	Tue, 29 Dec 2026 02:13:09 +0100
From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
To: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Sridhar Samudrala <sridhar.samudrala@intel.com>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Faicker Mo <faicker.mo@gmail.com>
Cc: linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	syzbot+c6c86a1c56b5131f2d97@syzkaller.appspotmail.com,
	Wang Zhan <wang.zhan@smartx.com>,
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Subject: [PATCH net v3 1/2] net: fix self-deadlock when an upper disables a feature of its lower
Date: Tue, 29 Dec 2026 03:11:56 +0200
Message-ID: <20261229011252.4163902-2-eva.kurchatova@virtuozzo.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229011252.4163902-1-eva.kurchatova@virtuozzo.com>
References: <20261229011252.4163902-1-eva.kurchatova@virtuozzo.com>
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

Enabling LRO on an mlx5 device with VM macvtaps on top of it hangs
ethtool on a lock it holds itself:

  INFO: task ethtool:5963 is blocked on a mutex likely owned by task ethtool:5963.

ethtool sends NETDEV_FEAT_CHANGE of an ops locked device under its
instance lock. An upper that lacks LRO reacts by disabling it on the
lower in netdev_sync_lower_features(), which takes that lock since
commit af5f54b0ef9e ("net: Lock lower level devices when updating
features"). macsec, macvtap, a macvlan, bond or team enslaved to a VRF,
and a macvlan enslaved to a batman-adv device, as in the syzbot report,
all get there.

Whoever sends NETDEV_FEAT_CHANGE of an ops locked device holds its
instance lock: ethtool does, and __netdev_update_features() asserts it.
Keep a list, under RTNL, of the devices whose notification is being
delivered by the context holding their lock, asserting the lock as a
device is added, and skip the lock in netdev_sync_lower_features() for
a lower found on it.

Fixes: af5f54b0ef9e ("net: Lock lower level devices when updating features")
Reported-by: syzbot+c6c86a1c56b5131f2d97@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6a6be82b.77639fcc.3d4fd0.0014.GAE@google.com/
Suggested-by: Wang Zhan <wang.zhan@smartx.com>

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 net/core/dev.c | 47 ++++++++++++++++++++++++++++++++++++++++++++---
 net/core/dev.h | 10 ++++++++++
 2 files changed, 54 insertions(+), 3 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index c28fc8e415ed..541aa28b1de7 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1640,15 +1640,50 @@ int dev_get_alias(const struct net_device *dev, char *name, size_t len)
 	return ret;
 }
 
+/* Devices locked by the context delivering their notifications, under RTNL */
+static struct netdev_notify_lock *netdev_notify_locks;
+
+void netdev_notify_lock_push(struct netdev_notify_lock *nl,
+			     const struct net_device *dev)
+{
+	ASSERT_RTNL();
+	netdev_assert_locked_ops(dev);
+
+	nl->dev = dev;
+	nl->outer = netdev_notify_locks;
+	netdev_notify_locks = nl;
+}
+
+void netdev_notify_lock_pop(struct netdev_notify_lock *nl)
+{
+	WARN_ON_ONCE(netdev_notify_locks != nl);
+	netdev_notify_locks = nl->outer;
+}
+
+static bool netdev_notify_locked(const struct net_device *dev)
+{
+	struct netdev_notify_lock *nl;
+
+	for (nl = netdev_notify_locks; nl; nl = nl->outer)
+		if (nl->dev == dev)
+			return true;
+	return false;
+}
+
 /**
  *	netdev_features_change - device changes features
  *	@dev: device to cause notification
  *
- *	Called to indicate a device has changed features.
+ *	Called to indicate a device has changed features. The caller must
+ *	hold RTNL and, for an ops locked @dev, its instance lock.
  */
 void netdev_features_change(struct net_device *dev)
 {
+	struct netdev_notify_lock nl;
+
+	netdev_notify_lock_push(&nl, dev);
 	call_netdevice_notifiers(NETDEV_FEAT_CHANGE, dev);
+	netdev_notify_lock_pop(&nl);
 }
 EXPORT_SYMBOL(netdev_features_change);
 
@@ -11280,13 +11315,18 @@ static void netdev_sync_lower_features(struct net_device *upper,
 	netdev_features_t upper_disables = NETIF_F_UPPER_DISABLES;
 	netdev_features_t feature;
 	int feature_bit;
+	bool locked;
+
+	/* Uppers reacting to @lower's notification run under @lower's lock */
+	locked = netdev_notify_locked(lower);
 
 	for_each_netdev_feature(upper_disables, feature_bit) {
 		feature = __NETIF_F_BIT(feature_bit);
 		if (!(features & feature) && (lower->features & feature)) {
 			netdev_dbg(upper, "Disabling feature %pNF on lower dev %s.\n",
 				   &feature, lower->name);
-			netdev_lock_ops(lower);
+			if (!locked)
+				netdev_lock_ops(lower);
 			lower->wanted_features &= ~feature;
 			__netdev_update_features(lower);
 
@@ -11295,7 +11335,8 @@ static void netdev_sync_lower_features(struct net_device *upper,
 					    &feature, lower->name);
 			else
 				netdev_features_change(lower);
-			netdev_unlock_ops(lower);
+			if (!locked)
+				netdev_unlock_ops(lower);
 		}
 	}
 }
diff --git a/net/core/dev.h b/net/core/dev.h
index 4e9e8cd15697..39a224959a51 100644
--- a/net/core/dev.h
+++ b/net/core/dev.h
@@ -180,6 +180,16 @@ void netif_rx_mode_run(struct net_device *dev);
 void netif_rx_mode_sync(struct net_device *dev);
 void netif_rx_mode_cancel_retry(struct net_device *dev);
 
+/* An entry of the list of devices locked by the notifying context */
+struct netdev_notify_lock {
+	const struct net_device *dev;
+	struct netdev_notify_lock *outer;
+};
+
+void netdev_notify_lock_push(struct netdev_notify_lock *nl,
+			     const struct net_device *dev);
+void netdev_notify_lock_pop(struct netdev_notify_lock *nl);
+
 /* Events for the async netdev work, tracked in netdev->work_core_pending. */
 enum netdev_work_core {
 	NETDEV_WORK_RX_MODE	= BIT(0),	/* run the rx_mode update */
-- 
2.98.0

