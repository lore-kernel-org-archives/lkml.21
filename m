Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506812;
	b=i55Cix1+QfTvU61lbJim6UuUkN8+NMb+JiATg+Pp8dtP/S8G3D1ZffUFbe9FQ7bBz/My
	 LRbwSrg3bbeQX84m731tuKTMokOERyvxonHgxwNlx8uHd0m9NCqEJj3vMtR6uH0ukusKA
	 zMOmPo7klSfQdZadPXFcbss/DtJE+5c6eDYLXhEBFs95sQn3hPrpbNPCvYYa5LPYbMUZR
	 0vCxtk40cHqvMSsU41c+4M2NToks3DrTS6whtxsDjnG9YFpDuIvp1R8Pj3j/Rf0hlJRGb
	 lC4z1GVS/Xcp6eey9bw2lLtdug0N07xtG1FZAJbnvIYRlpvwcobjwXCohSlUaIs4y7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506812;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GWIMJo1JaA4la7EstElvGljXfoNGWoQ/bpHa1FTsPiM=;
	b=lSw5yewvq6MeRr3YXjcYLI8iyNxXfUcZNqgZEV/EnZ671sbFWjAosvzo8UxjmmP7S2OS
	 mtGXjDrjux0GLXMV5t9rgow8zlvqaaWKwte4HNkHgpi1NKVMDALHnPniboqARS+tkuARN
	 7K8uD/y8DtaHhxCHf8eTdogdI+ZCvWDRVErXNO4nq+xH+Vm0qPe6wGJlkJjX+9mlZUBsa
	 KwiprbC3GXndirzhg9GW0a1goBtAQNvt8/4fVco1Onz4N/9TauJBWTIA65MvO4AemTIte
	 wyr2dDkWENv85ewRByHvFdN2UYf3GIl7GkFI0NVXkipZNA2A+TARWacBF+Khsr1Ddmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=R3PzLK9u;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21E1C606A330;
	Tue, 29 Dec 2026 01:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21E1C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=R3PzLK9u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=MIME-Version:Message-ID:Date:Subject:From:
	Content-Type; bh=GWIMJo1JaA4la7EstElvGljXfoNGWoQ/bpHa1FTsPiM=; b=R3PzLK9ue8vL
	Fpei/+We4vxL/oU41A79ESbR3estFHOM/jDezEuIDSw3DlLs+PtE14n5kqWuECJ4QSBzCdG3dPoOx
	LQ8QhqA73yyPvXhvH+SJUTZJrVlYXbbDaED1Gj8H3PYiaXQ3EGcnBsppoeVc9wqhRFNmP+M21rax4
	0ObOY9zJoyZyOtVmGiZYFanLvk6/zaFgelnocSxKw4+aKO6CkSkyFCKCPO1KKFwwn1Bk6QM7WbcKg
	WimbL91ApTvl7orFSG9Ie02+bCa//m7cG5VMq70d2ZngeGZjC1LSIdiEdvMFREzocds8x3iJUG/aF
	xACKZfX3InZDeYLoCvAf1A==;
Received: from ch-vpn.virtuozzo.com ([130.117.225.6] helo=LekKit-T14)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <eva.kurchatova@virtuozzo.com>)
	id 1xiLls-00BcSS-2O;
	Tue, 29 Dec 2026 02:13:11 +0100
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
	Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Subject: [PATCH net v3 2/2] net: fix self-deadlock syncing features to a device being registered
Date: Tue, 29 Dec 2026 03:11:57 +0200
Message-ID: <20261229011252.4163902-3-eva.kurchatova@virtuozzo.com>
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

Registering an ops locked net_failover primary that has LRO, while the
failover device has it off, hangs in register_netdevice(). net_failover
links the primary from NETDEV_REGISTER and syncs the failover device's
features down to it, and netdev_sync_lower_features() then waits for
the primary's instance lock, which register_netdevice() holds across
that notification since commit 4c975fd70002 ("net: hold instance lock
during NETDEV_REGISTER/UP").

The same happens when the primary moves to another namespace, and in
failover_existing_slave_register(), which takes the lock itself since
commit b84c5632c7b3 ("net: net_failover: Fix the deadlock in slave
register").

Put the device on the list of devices locked by the notifying context
in these three places, as netdev_features_change() does.

Reproduced in QEMU with netdevsim as the primary of a virtio-net
standby, the PCI check of net_failover relaxed for the test.

Fixes: af5f54b0ef9e ("net: Lock lower level devices when updating features")
Fixes: b84c5632c7b3 ("net: net_failover: Fix the deadlock in slave register")

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
---
 net/core/dev.c      | 8 ++++++++
 net/core/failover.c | 6 ++++++
 2 files changed, 14 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 541aa28b1de7..f602a53d7122 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1653,12 +1653,14 @@ void netdev_notify_lock_push(struct netdev_notify_lock *nl,
 	nl->outer = netdev_notify_locks;
 	netdev_notify_locks = nl;
 }
+EXPORT_SYMBOL_NS_GPL(netdev_notify_lock_push, "NETDEV_INTERNAL");
 
 void netdev_notify_lock_pop(struct netdev_notify_lock *nl)
 {
 	WARN_ON_ONCE(netdev_notify_locks != nl);
 	netdev_notify_locks = nl->outer;
 }
+EXPORT_SYMBOL_NS_GPL(netdev_notify_lock_pop, "NETDEV_INTERNAL");
 
 static bool netdev_notify_locked(const struct net_device *dev)
 {
@@ -11802,6 +11804,7 @@ static int netdev_check_ops(struct net_device *dev)
  */
 int register_netdevice(struct net_device *dev)
 {
+	struct netdev_notify_lock nl;
 	int ret;
 	struct net *net = dev_net(dev);
 
@@ -11947,7 +11950,9 @@ int register_netdevice(struct net_device *dev)
 
 	/* Notify protocols, that a new device appeared. */
 	netdev_lock_ops(dev);
+	netdev_notify_lock_push(&nl, dev);
 	ret = call_netdevice_notifiers(NETDEV_REGISTER, dev);
+	netdev_notify_lock_pop(&nl);
 	netdev_unlock_ops(dev);
 	ret = notifier_to_errno(ret);
 	if (ret) {
@@ -13129,6 +13134,7 @@ int __dev_change_net_namespace(struct net_device *dev, struct net *net,
 {
 	struct netdev_name_node *name_node, *tmp;
 	struct net *net_old = dev_net(dev);
+	struct netdev_notify_lock nl;
 	char new_name[IFNAMSIZ] = {};
 	int err, new_nsid;
 
@@ -13301,7 +13307,9 @@ int __dev_change_net_namespace(struct net_device *dev, struct net *net,
 	/* Add the device back in the hashes */
 	list_netdevice(dev);
 	/* Notify protocols, that a new device appeared. */
+	netdev_notify_lock_push(&nl, dev);
 	call_netdevice_notifiers(NETDEV_REGISTER, dev);
+	netdev_notify_lock_pop(&nl);
 	netdev_unlock_ops(dev);
 
 	/*
diff --git a/net/core/failover.c b/net/core/failover.c
index 4c3894a02cb7..6410247bed76 100644
--- a/net/core/failover.c
+++ b/net/core/failover.c
@@ -15,6 +15,8 @@
 #include <net/netdev_lock.h>
 #include <net/failover.h>
 
+#include "dev.h"
+
 static LIST_HEAD(failover_list);
 static DEFINE_SPINLOCK(failover_lock);
 
@@ -216,6 +218,7 @@ static void
 failover_existing_slave_register(struct net_device *failover_dev)
 {
 	struct net *net = dev_net(failover_dev);
+	struct netdev_notify_lock nl;
 	struct net_device *dev;
 
 	rtnl_lock();
@@ -224,7 +227,9 @@ failover_existing_slave_register(struct net_device *failover_dev)
 			continue;
 		if (ether_addr_equal(failover_dev->perm_addr, dev->perm_addr)) {
 			netdev_lock_ops(dev);
+			netdev_notify_lock_push(&nl, dev);
 			failover_slave_register(dev);
+			netdev_notify_lock_pop(&nl);
 			netdev_unlock_ops(dev);
 		}
 	}
@@ -315,3 +320,4 @@ module_exit(failover_exit);
 
 MODULE_DESCRIPTION("Generic failover infrastructure/interface");
 MODULE_LICENSE("GPL v2");
+MODULE_IMPORT_NS("NETDEV_INTERNAL");
-- 
2.98.0

