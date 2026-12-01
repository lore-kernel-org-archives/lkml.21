Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106591;
	b=sHYPW4h1kEpe+SPHX7PQ8Ed+Hg/CsBLqnrSpYYnX9rGk9IiEJyTxysdjj5FKSrKehSCP
	 KrpNu+XAXiKxVHppwZJUFOVCuO1Ehbio20vRpsv3xMmAuKPZmSBdib05SE2ehWEjbhcBs
	 Ympi/1Onzjuq9Wk1gbTtrSTDZQW2romklEGmt0Gs40zEz6KIn5RRWWihUu6b12O8mmYU6
	 T61t6lgHUwJwMKcBgdJ6gHQHp27h9xbYfhS8kJ0rINL4/RfBrsgjKGca8ioxn+vtofpUa
	 na+l/cxR0kXc+pvhnPcK9o9PITF0O7jJ3cQGUwmKK2amcs7OPOJPKWZ46MMituqkTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106591;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=UwPGexQ6wfGeqFW+ocS9nGn7dRgH9RJEuiGwB+SD6TI=;
	b=2O4ma42/4mi1/OO/DNiu7dgpHBYn7fYhb1a4ULrDTB76h69iWkLDXttJheCeltMdOxW7
	 aA6Cyv+LIsgQqcERnpoOvdS+pj8cUb1Vd/HyktSRPE5HOFVuO7jTimqMiCQvJ9HOVTs18
	 vquuDViV0xbdjpOFWpKeDC4vET4vuaD7jCf9FyY4Z04iJczQZvm+yiOG1Ij7FIK8Q54BH
	 2cqs5fIWfyIM85vrT54dbQ99qf/Jj+7tDDsAuepfKRa1awX8uXkyiO4eo24wuY8ys+Ubj
	 zTeNWi/Aiyj6atsxie/wuFlSiPrWzk8+03zfJvm3OJDL46zYq/uDQiDbufngdbUvN9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BNBic0e8;
	arc=none smtp.remote-ip=95.215.58.148
Received: from mta1.migadu.com (out-148.mta1.migadu.com [95.215.58.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8036606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:29:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8036606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BNBic0e8
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4RtW805D4h/8c4ttC8MvTYJM1XZ8sn6TujANJN4Kh3s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796106589; v=1; x=1796711389;
 b=BNBic0e8CCR8CoN2pgunYDWLA/RU0A3bet3+KcBwfIcYHgP9eyXP8VUSZeOW+KwzPzXGF7VF
 0gQwQlv29ljviTAaXf/DoPfiH4uIJtCqJS0mBY3pwZxGA7xFxPaKrTVkVO09wlFdteV1G0kWNMA
 IF/X0RiyUE9aEvrUdfvH8R+4=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 69820afaf9a9f04d;
	Tue, 01 Dec 2026 06:29:48 +0000
X-Mizu-Trace-ID: 69820afaf9a9f04d
X-Migadu-Flow: FLOW_OUT
From: Hangbin Liu <hangbin.liu@linux.dev>
Date: Tue, 01 Dec 2026 14:29:17 +0800
Subject: [PATCH net v2 2/3] bonding: update slave array on link change for
 broadcast mode
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-bond_broadcast_updelay-v2-2-969e1844f2c4@kylinos.cn>
References: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
In-Reply-To: <20261201-bond_broadcast_updelay-v2-0-969e1844f2c4@kylinos.cn>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Tonghao Zhang <tonghao@bamaicloud.com>, 
 Nikolay Aleksandrov <razor@blackwall.org>, Shuah Khan <shuah@kernel.org>
Cc: "jiangjiehua (A)" <jiangjiehua1@huawei.com>, 
 Hangbin Liu <hangbin.liu@linux.dev>, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Hangbin Liu <hangbin.liu@linux.dev>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Hangbin Liu <liuhangbin@kylinos.cn>

The MII monitor uses the usable-slave array to decide whether to
bypass updelay. When no slave can transmit, the first recovering
slave should become usable without waiting for updelay (bonding.rst
section 13.1 paragraph 4). When another slave can still transmit,
the recovering slave should wait.

In broadcast mode, the array is rebuilt when a slave is added or
removed, but not when its link state changes. A stale empty array can
make a recovering slave bypass updelay while another slave is still
forwarding. A stale nonempty array can make the first recovering
slave wait even though no slave can transmit.

Rebuild the arrays upon MII link-state changes. The ARP monitor
`bond_loadbalance_arp_mon` also needs to be updated, since the bonding
monitor mode may be changed at runtime. Apply the same logic in
`bond_open()` and `bond_slave_netdev_event()`.

This relies on the preceding revert of commit 45fc134bcfad ("bonding: do
not set usable_slaves for broadcast mode") to publish the refreshed
usable-slave array.

Fixes: e0caeb24f538 ("net: bonding: update the slave array for broadcast mode")
Cc: stable@vger.kernel.org
Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
---

For Sashiko:

When the bond mode switch from balance-xor to balance-rr, or broadcast
to balance-rr, the published usable_slaves is not changed. This is
issue for balance-rr and will be addressed in another patch.
---
 drivers/net/bonding/bond_main.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index d6675e87d06b..a8c79fa9f5bf 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -2780,6 +2780,7 @@ static void bond_miimon_link_change(struct bonding *bond,
 		bond_alb_handle_link_change(bond, slave, link);
 		break;
 	case BOND_MODE_XOR:
+	case BOND_MODE_BROADCAST:
 		bond_update_slave_arr(bond, NULL);
 		break;
 	}
@@ -3588,7 +3589,8 @@ static void bond_loadbalance_arp_mon(struct bonding *bond)
 
 		if (slave_state_changed) {
 			bond_slave_state_change(bond);
-			if (BOND_MODE(bond) == BOND_MODE_XOR)
+			if (BOND_MODE(bond) == BOND_MODE_XOR ||
+			    BOND_MODE(bond) == BOND_MODE_BROADCAST)
 				bond_update_slave_arr(bond, NULL);
 		}
 		if (do_failover) {
@@ -4010,7 +4012,8 @@ static int bond_slave_netdev_event(unsigned long event,
 		 * events. If these (miimon/arpmon) parameters are configured
 		 * then array gets refreshed twice and that should be fine!
 		 */
-		if (bond_mode_can_use_xmit_hash(bond))
+		if (bond_mode_can_use_xmit_hash(bond) ||
+		    BOND_MODE(bond) == BOND_MODE_BROADCAST)
 			bond_update_slave_arr(bond, NULL);
 		break;
 	case NETDEV_CHANGEMTU:
@@ -4411,7 +4414,8 @@ static int bond_open(struct net_device *bond_dev)
 			static_branch_inc(&bond_bcast_neigh_enabled);
 	}
 
-	if (bond_mode_can_use_xmit_hash(bond))
+	if (bond_mode_can_use_xmit_hash(bond) ||
+	    BOND_MODE(bond) == BOND_MODE_BROADCAST)
 		bond_update_slave_arr(bond, NULL);
 
 	return 0;

-- 
2.56.0

