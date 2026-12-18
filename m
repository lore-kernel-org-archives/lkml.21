Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564126;
	b=A2wJFx4c0iHMG5/0soQLlkR7fa/mSD8yZmLxlvTLgHd1bJwhou7kRNlzy3lDlLJUOZPe
	 jSlFw3ToOm0j2fQXUzxBuwHSHV+EGaLvOaWF/SJ7e0Hx5jBAaWTR01+fxQXmvCjnzuOvV
	 8TwZFNjgLKKffblM3X0Pk7J0hUyLJ+ycrFeR5B+euDX0RaoXHLRsNestBjZM/8I2lrn5O
	 T3NWBcVgCsjM+PBazM/cnsIoW6AppG8qcH/EPIZaB65xHgRjZ0OguUiLJjZAGFd3zCSSo
	 rHu3s6ueeBKWjgZWSl0mgzGVRDy9fEvHoVVlzAZn6wi5VH7atLnV3RXzwjyOpsldR9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564126;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n4Xe7QRVi/3FFJkb/ogrYSsPPgBs+VMaIxjEIgrvKWk=;
	b=T4NSAYKul5jCV8KYjCSe+6yX13xaL+c99BxhlqxWOzSxbVWjDSlQFGDW14I+k9UtFYdv
	 496taqy535ibIx7ThnU5+Jzk3NQ7WVztr/ovriY2GApMHLn9sd05Z8x/Ncy4vb/+mAEwx
	 DDxsodtC2ecxmqH6ETGkBQ/1Pbs0qL1jcs9bJSwRIkn1fMjYh5ZjIDmsfz3nZnWkfpZak
	 wkVfNzKXYNsgdxMbjcqIy0h7stjI9C4lTeUcomyKZo5bOii/2yTKdl7gu2AhX2X56ZGnS
	 9GTNvIfVw/gxWGg5IOnvH2Za3iSrOm/RyecAP4XLEr3+27rU5erKG4HImkWP9CrwPVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="dYE/D2RF";
	arc=none smtp.remote-ip=91.218.175.228
Received: from mta0.migadu.com (out-228.mta0.migadu.com [91.218.175.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0EE606A68C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0EE606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dYE/D2RF
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gOIn15JGY5T9n8W3eVyNS8n78m+f9+QTyedJeDFZc48=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797564113; v=1; x=1798168913;
 b=dYE/D2RFhH5ieibgXN7GrqKWyxoLqNIA5ZG3Lpju1R+HxdxRjxomO/4lm/b869c8ISkSxWfm
 EeYAgHS4F7PDug0xrhgFJ3Gd3pkG8AU9dTKwG9ekMY7WdXIOmEkePynZJSlFJhEVHVqKdCg6ypP
 e5AWVEjdW56Vrd4uswHYzl1s=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta10.migadu.com with ESMTPS id bfa908096e678c1d;
	Fri, 18 Dec 2026 03:21:53 +0000
X-Mizu-Trace-ID: bfa908096e678c1d
X-Migadu-Flow: FLOW_OUT
Date: Fri, 18 Dec 2026 11:21:43 +0800
From: Hangbin Liu <hangbin.liu@linux.dev>
To: luob87709@gmail.com
Cc: Jay Vosburgh <jv@jvosburgh.net>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Lin Jiapeng <ljp1205831794@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] bonding: fix 3ad UAF and resource leaks in
 bond_enslave() error path
Message-ID: <aySmx-SheYHkkE6o@fedora>
References: <20261217084052.499-1-luob87709@gmail.com>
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
In-Reply-To: <20261217084052.499-1-luob87709@gmail.com>

Hi Luo Bin,
On Thu, Dec 17, 2026 at 04:40:52PM +0800, Bin Luo via B4 Relay wrote:
> From: Bin Luo <luob87709@gmail.com>
> 
> In bond_enslave(), after bond_3ad_bind_slave() and
> bond_master_upper_dev_link() link new_slave into the bond's lower device
> list, bond_3ad_state_machine_handler() (running asynchronously on
> bond->wq under bond->mode_lock and rcu_read_lock()) can observe new_slave
> and attach its embedded port onto another slave's aggregator->lag_ports
> list in ad_port_selection_logic().
> 
> If a subsequent step in bond_enslave() fails (for example, XDP validation
> or propagation jumping to err_dec_slave_cnt, or bond_sysfs_slave_add() /
> dev_set_promiscuity() / dev_set_allmulti() failing), the error unwind path
> unlinks and frees new_slave without calling bond_3ad_unbind_slave().  The
> other slave's aggregator->lag_ports retains a dangling pointer into the
> freed struct slave, triggering a slab-use-after-free on the next 3ad state
> machine tick:
> 
>   BUG: KASAN: slab-use-after-free in ad_agg_selection_logic+0x177e/0x1ca0
>   Read of size 1 at addr ffff88800ef6806e by task kworker/u16:4/75
>   Workqueue: tbond0 bond_3ad_state_machine_handler
>   Call Trace:
>    ad_agg_selection_logic+0x177e/0x1ca0
>    bond_3ad_state_machine_handler+0x2e11/0x5700
>   Allocated by task 98:
>    bond_enslave+0x1850/0x5390
>   Freed by task 98:
>    slave_kobj_release+0xaa/0xd0
>    kobject_put+0x1f9/0x280
>    bond_enslave+0x1d0c/0x5390
> 
> In addition, when bond_enslave() jumps to err_dec_slave_cnt:
> - promiscuity, allmulti, synced unicast/multicast addresses, and the
>   802.3ad LACPDU multicast address added for non-primary modes are never
>   undone, leaking IFF_PROMISC, IFF_ALLMULTI, and multicast entries on
>   slave_dev;
> - bond_slave_ns_maddrs_add(), bond_alb_init_slave(), slave array, master
>   upper features, and carrier state are not cleaned up on error.

Please use latest net-next code. Most of the issues has been fixed.

Jiapeng is fixing the 3ad issue[1].

[1] https://lore.kernel.org/netdev/20261202111120.99494-1-ljp1205831794@gmail.com/

Thanks
Hangbin

> 
> Mirror __bond_release_one() in bond_enslave()'s error path: undo
> promiscuity, allmulti, and hardware addresses in err_dec_slave_cnt;
> unregister rx_handler and call bond_3ad_unbind_slave() before
> bond_upper_dev_unlink() (then refresh slave_arr and master features) in
> err_upper_unlink; and clean up ns_maddrs, ALB state, and carrier in
> err_detach (as well as ALB state if vlan_vids_add_by_dev() fails).
> 
> Fixes: 9e2ee5c7e7c3 ("net, bonding: Add XDP support to the bonding driver")
> Signed-off-by: Bin Luo <luob87709@gmail.com>
> ---
>  drivers/net/bonding/bond_main.c | 30 ++++++++++++++++++++++++++++++
>  1 file changed, 30 insertions(+)
> 
> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 042d7c7..4f0e669 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c
> @@ -1892,6 +1892,7 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  	const struct net_device_ops *slave_ops = slave_dev->netdev_ops;
>  	struct slave *new_slave = NULL, *prev_slave;
>  	struct sockaddr_storage ss;
> +	bool ns_maddrs_added = false;
>  	int res = 0, i;
>  
>  	if (slave_dev->type == ARPHRD_CAN ||
> @@ -2111,6 +2112,8 @@ skip_mac_set:
>  	res = vlan_vids_add_by_dev(slave_dev, bond_dev);
>  	if (res) {
>  		slave_err(bond_dev, slave_dev, "Couldn't add bond vlan ids\n");
> +		if (bond_is_lb(bond))
> +			bond_alb_deinit_slave(bond, new_slave);
>  		goto err_close;
>  	}
>  
> @@ -2295,6 +2298,7 @@ skip_mac_set:
>  	 * remove the maddrs if the slave is selected as active slave.
>  	 */
>  	bond_slave_ns_maddrs_add(bond, new_slave);
> +	ns_maddrs_added = true;
>  
>  	if (bond_uses_primary(bond)) {
>  		block_netpoll_tx();
> @@ -2353,12 +2357,28 @@ skip_mac_set:
>  /* Undo stages on error */
>  err_dec_slave_cnt:
>  	WRITE_ONCE(bond->slave_cnt, bond->slave_cnt - 1);
> +	if (!bond_uses_primary(bond)) {
> +		if (bond_dev->flags & IFF_PROMISC)
> +			dev_set_promiscuity(slave_dev, -1);
> +		if (bond_dev->flags & IFF_ALLMULTI)
> +			dev_set_allmulti(slave_dev, -1);
> +		if (bond_dev->flags & IFF_UP)
> +			bond_hw_addr_flush(bond_dev, slave_dev);
> +	}
>  
>  err_sysfs_del:
>  	bond_sysfs_slave_del(new_slave);
>  
>  err_upper_unlink:
> +	netdev_rx_handler_unregister(slave_dev);
> +	if (BOND_MODE(bond) == BOND_MODE_8023AD)
> +		bond_3ad_unbind_slave(new_slave);
>  	bond_upper_dev_unlink(bond, new_slave);
> +	if (bond_mode_can_use_xmit_hash(bond) ||
> +	    BOND_MODE(bond) == BOND_MODE_BROADCAST)
> +		bond_update_slave_arr(bond, NULL);
> +	netdev_compute_master_upper_features(bond->dev, true);
> +	goto err_detach;
>  
>  err_unregister:
>  	netdev_rx_handler_unregister(slave_dev);
> @@ -2370,9 +2390,19 @@ err_detach:
>  	if (rcu_access_pointer(bond->curr_active_slave) == new_slave) {
>  		block_netpoll_tx();
>  		bond_change_active_slave(bond, NULL);
> +		if (ns_maddrs_added)
> +			bond_slave_ns_maddrs_del(bond, new_slave);
> +		if (bond_is_lb(bond))
> +			bond_alb_deinit_slave(bond, new_slave);
>  		bond_select_active_slave(bond);
>  		unblock_netpoll_tx();
> +	} else {
> +		if (ns_maddrs_added)
> +			bond_slave_ns_maddrs_del(bond, new_slave);
> +		if (bond_is_lb(bond))
> +			bond_alb_deinit_slave(bond, new_slave);
>  	}
> +	bond_set_carrier(bond);
>  	/* either primary_slave or curr_active_slave might've changed */
>  	synchronize_rcu();
>  	slave_disable_netpoll(new_slave);
> -- 
> 2.43.0
> 
> 
> 
