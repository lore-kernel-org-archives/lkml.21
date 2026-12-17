Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797496855;
	b=fiGA3cgy3+S73EkERgLpaNqmLYl+fp3qrySqA5J8uCKWjt4vpe85Ms+hjUM0VMHd4Pcw
	 rgdqCZ3k5akRQi/kbZK8lenUJNMjOOWjE4SH4Ml5Q0a6Ky6n4OKRTos2uL+bzb8u5oCBU
	 4DZQEnT0fTS9u0actblXFPYjJDYQSLDH8mg2gS1bB7VK7C2BaQJg8w0RXZV/20De2Jtdq
	 rdDMVpv77D50AyCN/38zyn7ntBIJ6ECN7yo9Bs7e7EHH7UiqD+hYjgFfX1kk5YX68f3n4
	 A/jw5VE6Hmb7czQ9x/WXxJOaig9ZQaHhjI3VtkGFinB2JWtMC3dnkhYrGJ5Jh8+9opg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496855;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rhH+xTwCj/lzH7BstAOmCSE+yJQ6GyO6cf2XlVI/mgY=;
	b=0nQNUcfzleJK69uT183/Yc1H1BRb8evx2yO+412i54+Xazps/yysNtzb4kdvaPC05Hnd
	 zO5t5f1jjdjMArMrKEZvM9UxJQcqQ68fz2xmsDtNA2gHC1i8wLwLuRRs37chMyyu0svuS
	 XIiQP4CuqBbgMsiZWOvQcoCs2+6VQL89DiH1X645Hb7rlovWsrYrVGjUl/8TyJ3o66cG/
	 0rNxZfB7bFhhopeQWLsj+N+UDLl3df9Xba7VrsnSb0BS7NNlVQo7KUqIv08+KjmJxHKoh
	 h6sNntitwmRnCfwN/BzG4jP/UgakLSFqlnnhGIRDqx511cFqzwwFhZMCPnXZKkMClaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjJK6Kix;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67BF2606A689;
	Thu, 17 Dec 2026 08:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZjJK6Kix
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797496855;
	b=jP90uMU+nwGYeTp3xg4gNxFGWTq2RnS7bBbGTllm8DB49FtYM85y3n2MgZJT4jL9H+0t
	 jMmDYXTx1f5Ch+Dt3kfn8rr03l3GTjaBlXPnSN6EU67w6V3jqIgchwQNzKkqfrVl1G/4K
	 MontkEZyCrK1Zxgh0ptXyNXHD/ORVezrDNEFmnV4iSYDJgugC3Nyo3oApNPB0nOcgCqf0
	 /OWk5L14BA/UuD3fj3eFjUnm0xvlO65+U/S7lGVxQbafppRvVzrwYZOtBfUOwE4ytuUS9
	 zZ4mH41F/tQbjD/vZiXCTtcTnJT/rPsKPS4c2B69+72CWULMf4uy2wTTiw4+2DYMRcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797496855;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rhH+xTwCj/lzH7BstAOmCSE+yJQ6GyO6cf2XlVI/mgY=;
	b=mTQtA47cibYHl86pJqo1ej0rHobX5MtbU87QGYxQjWndEzBrj1ppJrZaR3khIEJKC6oz
	 7rILNBVNf1T5PuXgU3jYITYDTtjJBJUI1iF9K2uCtXZ2+w9M14aXz5pS3Kjm3//xnPw65
	 byJlTYuULdAEv8Z+0uxgTPjKIbZM65BK7JZFCaui9/Hxe0qewY7T/TDpjqXGBJYDrOvNd
	 JLmofZ3pbSUnmsaBk2aeuWIMuZsNb31neT5oYmwZaHx5fzIg30YLvNLhecq6zFVTDtm7x
	 lco8QU/4/Zliy+ZpmwmN5lWYqy4ckXUxu2fYRVxVNdrgk6iEfLyicoUZAs8xvJqQPqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F5321F00936;
	Thu, 17 Dec 2026 08:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496855;
	bh=rhH+xTwCj/lzH7BstAOmCSE+yJQ6GyO6cf2XlVI/mgY=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=ZjJK6Kix29jMI8DAo1cf1iT6ifuA6VAlG2y4jZ96BgySHnb6PX4lhfOylw38KzOYJ
	 YqrJdFY9MBxFmBgn0l57md2F5u17Bt25IP3NXbP4FaUrG2CWZo8tbLTe1NWJwtP+hH
	 /76fP9zIjwsHF698oZftGCLrOnWtIWMfbUk8GJ3j3ehobM2gQ1nqTx1t4kREG+tdU0
	 UppkucMAilALRsw7evsIyPc+5W10mhLJ+pyOco/y5QHSwsCZbGB19CiqubwYERPD34
	 t5wMfRWsoGztqBPnkE0247+k1Sl9fHpQou0CA4OqAZWRjfaWk5zNoUoxG3kO/WbFTd
	 +FgOV9u4oscBA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B73DF54B17;
	Thu, 17 Dec 2026 08:40:53 +0000 (UTC)
From: Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org>
To: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net] bonding: fix 3ad UAF and resource leaks in
 bond_enslave() error path
Date: Thu, 17 Dec 2026 16:40:52 +0800
Message-ID: <20261217084052.499-1-luob87709@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496852; l=5081;
 i=luob87709@gmail.com; h=from:subject:message-id;
 bh=RyjOBW/CWWDsihHRSeek3RwKXIFKl/2quwzC+ziUCtc=;
 b=VH8OiLdabNXLvGLD8fHITsT9rmVPbJXkyBgqVNQYXahDOwKC/CCUeG7RqgPGyvT0JI+mYgDxs
 cgVw1xTG/BsBNe1Va1X25rw42qW8V1ymbIuPksHr8RrqwzEeHTp81Cn
X-Developer-Key: i=luob87709@gmail.com; a=ed25519;
 pk=qac/JyfPpjPD91IsbcZY5AvHG2LdM5meIPeVzh4kuN0=
X-Endpoint-Received: by B4 Relay for luob87709@gmail.com/default with
 auth_id=1739
X-Original-From: Bin Luo <luob87709@gmail.com>
Reply-To: luob87709@gmail.com

From: Bin Luo <luob87709@gmail.com>

In bond_enslave(), after bond_3ad_bind_slave() and
bond_master_upper_dev_link() link new_slave into the bond's lower device
list, bond_3ad_state_machine_handler() (running asynchronously on
bond->wq under bond->mode_lock and rcu_read_lock()) can observe new_slave
and attach its embedded port onto another slave's aggregator->lag_ports
list in ad_port_selection_logic().

If a subsequent step in bond_enslave() fails (for example, XDP validation
or propagation jumping to err_dec_slave_cnt, or bond_sysfs_slave_add() /
dev_set_promiscuity() / dev_set_allmulti() failing), the error unwind path
unlinks and frees new_slave without calling bond_3ad_unbind_slave().  The
other slave's aggregator->lag_ports retains a dangling pointer into the
freed struct slave, triggering a slab-use-after-free on the next 3ad state
machine tick:

  BUG: KASAN: slab-use-after-free in ad_agg_selection_logic+0x177e/0x1ca0
  Read of size 1 at addr ffff88800ef6806e by task kworker/u16:4/75
  Workqueue: tbond0 bond_3ad_state_machine_handler
  Call Trace:
   ad_agg_selection_logic+0x177e/0x1ca0
   bond_3ad_state_machine_handler+0x2e11/0x5700
  Allocated by task 98:
   bond_enslave+0x1850/0x5390
  Freed by task 98:
   slave_kobj_release+0xaa/0xd0
   kobject_put+0x1f9/0x280
   bond_enslave+0x1d0c/0x5390

In addition, when bond_enslave() jumps to err_dec_slave_cnt:
- promiscuity, allmulti, synced unicast/multicast addresses, and the
  802.3ad LACPDU multicast address added for non-primary modes are never
  undone, leaking IFF_PROMISC, IFF_ALLMULTI, and multicast entries on
  slave_dev;
- bond_slave_ns_maddrs_add(), bond_alb_init_slave(), slave array, master
  upper features, and carrier state are not cleaned up on error.

Mirror __bond_release_one() in bond_enslave()'s error path: undo
promiscuity, allmulti, and hardware addresses in err_dec_slave_cnt;
unregister rx_handler and call bond_3ad_unbind_slave() before
bond_upper_dev_unlink() (then refresh slave_arr and master features) in
err_upper_unlink; and clean up ns_maddrs, ALB state, and carrier in
err_detach (as well as ALB state if vlan_vids_add_by_dev() fails).

Fixes: 9e2ee5c7e7c3 ("net, bonding: Add XDP support to the bonding driver")
Signed-off-by: Bin Luo <luob87709@gmail.com>
---
 drivers/net/bonding/bond_main.c | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
index 042d7c7..4f0e669 100644
--- a/drivers/net/bonding/bond_main.c
+++ b/drivers/net/bonding/bond_main.c
@@ -1892,6 +1892,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
 	const struct net_device_ops *slave_ops = slave_dev->netdev_ops;
 	struct slave *new_slave = NULL, *prev_slave;
 	struct sockaddr_storage ss;
+	bool ns_maddrs_added = false;
 	int res = 0, i;
 
 	if (slave_dev->type == ARPHRD_CAN ||
@@ -2111,6 +2112,8 @@ skip_mac_set:
 	res = vlan_vids_add_by_dev(slave_dev, bond_dev);
 	if (res) {
 		slave_err(bond_dev, slave_dev, "Couldn't add bond vlan ids\n");
+		if (bond_is_lb(bond))
+			bond_alb_deinit_slave(bond, new_slave);
 		goto err_close;
 	}
 
@@ -2295,6 +2298,7 @@ skip_mac_set:
 	 * remove the maddrs if the slave is selected as active slave.
 	 */
 	bond_slave_ns_maddrs_add(bond, new_slave);
+	ns_maddrs_added = true;
 
 	if (bond_uses_primary(bond)) {
 		block_netpoll_tx();
@@ -2353,12 +2357,28 @@ skip_mac_set:
 /* Undo stages on error */
 err_dec_slave_cnt:
 	WRITE_ONCE(bond->slave_cnt, bond->slave_cnt - 1);
+	if (!bond_uses_primary(bond)) {
+		if (bond_dev->flags & IFF_PROMISC)
+			dev_set_promiscuity(slave_dev, -1);
+		if (bond_dev->flags & IFF_ALLMULTI)
+			dev_set_allmulti(slave_dev, -1);
+		if (bond_dev->flags & IFF_UP)
+			bond_hw_addr_flush(bond_dev, slave_dev);
+	}
 
 err_sysfs_del:
 	bond_sysfs_slave_del(new_slave);
 
 err_upper_unlink:
+	netdev_rx_handler_unregister(slave_dev);
+	if (BOND_MODE(bond) == BOND_MODE_8023AD)
+		bond_3ad_unbind_slave(new_slave);
 	bond_upper_dev_unlink(bond, new_slave);
+	if (bond_mode_can_use_xmit_hash(bond) ||
+	    BOND_MODE(bond) == BOND_MODE_BROADCAST)
+		bond_update_slave_arr(bond, NULL);
+	netdev_compute_master_upper_features(bond->dev, true);
+	goto err_detach;
 
 err_unregister:
 	netdev_rx_handler_unregister(slave_dev);
@@ -2370,9 +2390,19 @@ err_detach:
 	if (rcu_access_pointer(bond->curr_active_slave) == new_slave) {
 		block_netpoll_tx();
 		bond_change_active_slave(bond, NULL);
+		if (ns_maddrs_added)
+			bond_slave_ns_maddrs_del(bond, new_slave);
+		if (bond_is_lb(bond))
+			bond_alb_deinit_slave(bond, new_slave);
 		bond_select_active_slave(bond);
 		unblock_netpoll_tx();
+	} else {
+		if (ns_maddrs_added)
+			bond_slave_ns_maddrs_del(bond, new_slave);
+		if (bond_is_lb(bond))
+			bond_alb_deinit_slave(bond, new_slave);
 	}
+	bond_set_carrier(bond);
 	/* either primary_slave or curr_active_slave might've changed */
 	synchronize_rcu();
 	slave_disable_netpoll(new_slave);
-- 
2.43.0



