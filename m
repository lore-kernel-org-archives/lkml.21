Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846580;
	b=Pvp8wRCXTAC4SK+o1wQJI54XUAS4l4+sTLPMXn23I4k9bk18mE7NMlOcV7ProTlIaGbw
	 EdOgGpms6SFWpMqd9AUk0psG+qrHPD/yi4HlyIFZ6f9v7DV0ZJB8omTBmd5JMn02B71Of
	 hvNB0zWtrOxTOdBqnUWALtAD+LmS5FVlsJfjZ0sYYo3oAd7HRx+g73kY6+34yiM09sOhy
	 7Pre4r50x25rWm6wjxsmsVNewEFGdgj58Hayp+Sr76UPNFuKgGjT5lfLnNkhDnUjVjhu6
	 ceojgrDn1HzFnzKaYSvIfn7NXCYH4Hc+oHQkoiDJVDLwqJTCrqLBJDKdPC9d+fgsr4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846580;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=uLAw+IyVT5PzRB1FxQ/5XN7C4K+LLrPmw7G0audjsfA=;
	b=ENO83cNnf+2SOE/PTkePzT2PK6WPT23L8f2MP9N/wPfu4l8JarCqb1FnY8Tze2jghaql
	 b1U8tg14r6z/YBizShKqdUnEyIHK+Cl+/5+sp+NhJC+zepBSmSvQ9pKRk1OTYGsyCGzIA
	 vPbSDtBqSO8r7Hn1hzzj+3B51H5btYKdvrBng2sXkb/iS2GmIDJq2lXBVwW+wUww5WdEz
	 AIhkLVLHY2CPQXACqPt8qdFf4IGdg/XrMab15Hm5A2OlHOHAwbjiQ5qGit1iFbtc0TGIj
	 4b1OL7hbw6pZcqgLpKTV2A8SPbjG7b9WmoOxTE2q2VA8WP9Xv6QfmX42UmOGHlffayQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5pyLUaR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD51606A681;
	Mon, 21 Dec 2026 09:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5pyLUaR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7C241F000E8;
	Mon, 21 Dec 2026 09:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846580;
	bh=uLAw+IyVT5PzRB1FxQ/5XN7C4K+LLrPmw7G0audjsfA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h5pyLUaRDPvO58mX25RlvlvE4VtKb7+YHetPeeFcRe0UV7eg/wDEcrvs9ND1XoJ4L
	 TARwyjve8WiWOzb03mBynUSzZrilMk80pvAIR4J5KU7/R0c+BJ7Or9LqmE7tzLxaWj
	 3lrH0sg/9dapnZUGHAca1vilJUE5AUHX4M0UwjIgdZgF1qCQ01and/k+3Yuw67pijM
	 /EboQZMD4TzeDZSrCp8uOLIM+/AlrqSqkEbfnhWBS0p/Mx3BLGJCi2uuKD/TuvRQuj
	 x4FBJzDao3zsRwV14ww2tVdDJa1IEAsyIfEghpuWLJIL8/qoH3cBSD8wmAITpWHLuM
	 vK3YL3p1CSCWA==
Subject: Re: [PATCH net] bonding: fix 3ad UAF and resource leaks in
 bond_enslave() error path
From: netdev-bot+sashiko@kernel.org
To: luob87709@gmail.com
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 09:49:39 +0000
Message-ID: <179784657918.3147.13169558520262764974@kernel.org>
In-Reply-To: <20261217084052.499-1-luob87709@gmail.com>
References: <20261217084052.499-1-luob87709@gmail.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new error unwind in bond_enslave() never clears
  bond->current_arp_slave.
- [High] The err_unregister path, taken when bond_master_upper_dev_link()
  fails, still never calls bond_3ad_unbind_slave(), so the 802.3ad use-…
- [Medium] The new bond_slave_ns_maddrs_del() calls in err_detach of
  bond_enslave() drop the NS multicast entries one extra time when…
- [Medium] The new slave-array refresh in err_upper_unlink calls
  bond_update_slave_arr(bond, NULL).
- [Medium] bonding: bond_hw_addr_flush() races with bond_set_rx_mode() in
  bond_enslave()
- [Low] The bond_alb_deinit_slave() call added to the
  vlan_vids_add_by_dev() failure path in bond_enslave() (line 2116) has…

--

bonding: fix 3ad UAF and resource leaks in bond_enslave() error path

The patch extends the bond_enslave() error unwind so it follows
__bond_release_one(). It undoes promiscuity, allmulti and address syncing,
unregisters the rx_handler and calls bond_3ad_unbind_slave() before the
upper unlink, and cleans up ns_maddrs, ALB state and carrier. The goal is
to fix a 3ad slab-use-after-free where another slave's aggregator keeps a
pointer into the freed new_slave.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 042d7c75548fa..4f0e669f2e381 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c

[ ... ]

> @@ -2111,6 +2112,8 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  	res = vlan_vids_add_by_dev(slave_dev, bond_dev);
>  	if (res) {
>  		slave_err(bond_dev, slave_dev, "Couldn't add bond vlan ids\n");
> +		if (bond_is_lb(bond))
> +			bond_alb_deinit_slave(bond, new_slave);
>  		goto err_close;
>  	}

[Severity: Low]
Is bond_alb_deinit_slave() needed on this path? new_slave has not been
linked into the bond yet. bond_alb_init_slave() only set up new_slave's
own MAC, which err_restore_mac restores, and its per-slave TLB data, which
is freed with the kobject.

bond_alb_deinit_slave()->rlb_clear_slave() ends with:

	if (slave != rtnl_dereference(bond->curr_active_slave))
		rlb_teach_disabled_mac_on_primary(bond, slave->dev->dev_addr);

That condition is always true here. In ALB mode with an existing active
slave, this makes the active slave promiscuous. It also sends learning
frames carrying the failed slave's MAC out the active port.

alb_change_hw_addr_on_detach() can also call alb_swap_mac_addr() and
alb_fasten_mac_swap() on an in-service slave whose MAC matches
new_slave->perm_hwaddr.

Before this patch, a vlan_vids_add_by_dev() failure left the hardware state
of the existing slaves alone. Could this hunk be dropped?

[ ... ]

> @@ -2353,12 +2357,28 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,

[ ... ]

>  err_upper_unlink:
> +	netdev_rx_handler_unregister(slave_dev);
> +	if (BOND_MODE(bond) == BOND_MODE_8023AD)
> +		bond_3ad_unbind_slave(new_slave);
>  	bond_upper_dev_unlink(bond, new_slave);
> +	if (bond_mode_can_use_xmit_hash(bond) ||
> +	    BOND_MODE(bond) == BOND_MODE_BROADCAST)
> +		bond_update_slave_arr(bond, NULL);

[Severity: Medium]
Should this pass new_slave as skipslave? __bond_release_one() calls
bond_update_slave_arr(bond, slave).

If either allocation in bond_update_slave_arr() fails, stale entries are
only removed when skipslave is set:

out:
	if (ret != 0 && skipslave) {
		bond_skip_slave(rtnl_dereference(bond->all_slaves),
				skipslave);
	...

A rebuild may already have added new_slave to bond->usable_slaves or
bond->all_slaves during the enslave window. One route is a synchronous
NETDEV_UP/CHANGE/DOWN on slave_dev, for example from a driver's ndo_bpf
during dev_xdp_propagate(). bond_slave_netdev_event() handles that with
bond_update_slave_arr(bond, NULL).

In that case, could the published arrays keep a pointer to new_slave after
kobject_put() frees it, so the xmit hash and broadcast TX paths read the
freed slave?

> +	netdev_compute_master_upper_features(bond->dev, true);
> +	goto err_detach;
>  
>  err_unregister:
>  	netdev_rx_handler_unregister(slave_dev);

[Severity: High]
err_unregister still skips bond_3ad_unbind_slave(). Can the 3ad
use-after-free from the commit message still happen when
bond_master_upper_dev_link() fails?

In __netdev_upper_dev_link(), __netdev_adjacent_dev_link_neighbour() adds
slave_dev to bond->dev->adj_list.lower before the CHANGEUPPER notifiers
run. A notifier failure then rolls back:

	ret = call_netdevice_notifiers_info(NETDEV_CHANGEUPPER,
					    &changeupper_info.info);
	ret = notifier_to_errno(ret);
	if (ret)
		goto rollback;

For example, dsa_user_changeupper() returns any dsa_port_lag_join() error
other than -EOPNOTSUPP.

During that window, bond_3ad_state_machine_handler() can see new_slave
through bond_for_each_slave_rcu(). bond_3ad_bind_slave() has already set
port->slave, so ad_port_selection_logic() can link the port into another
slave's aggregator->lag_ports.

bond_enslave() then goes err_unregister -> err_detach -> ... -> err_free.
That calls kobject_put(&new_slave->kobj) without unbinding the port.

Should err_unregister also call bond_3ad_unbind_slave() in 802.3ad mode?

> @@ -2370,9 +2390,19 @@ int bond_enslave(struct net_device *bond_dev, struct net_device *slave_dev,
>  	if (rcu_access_pointer(bond->curr_active_slave) == new_slave) {
>  		block_netpoll_tx();
>  		bond_change_active_slave(bond, NULL);
> +		if (ns_maddrs_added)
> +			bond_slave_ns_maddrs_del(bond, new_slave);

[Severity: Medium]
If new_slave was already made the active slave, does this remove the NS
multicast entries one more time than they were added?

Take active-backup mode with arp_validate and ns_targets set, where the
XDP check fails after new_slave became active:

bond_enslave()
  bond_slave_ns_maddrs_add(bond, new_slave)
    new_slave is a backup, dev_mc_add() runs
  bond_select_active_slave()
    bond_change_active_slave(bond, new_slave)
      bond_hw_addr_swap()
        bond_slave_ns_maddrs_del(bond, new_active)
          new_slave is still a backup, dev_mc_del() runs
  goto err_dec_slave_cnt -> err_detach
  bond_change_active_slave(bond, NULL)
    bond_hw_addr_swap(bond, NULL, new_slave)
      bond_slave_ns_maddrs_add(bond, old_active)
        new_slave is still active, nothing is added
    bond_set_slave_inactive_flags(old_active, ...)
  bond_slave_ns_maddrs_del(bond, new_slave)
    new_slave is now a backup, dev_mc_del() runs again

slave_can_set_ns_maddr() only checks the slave's current active flag. So
the final del runs against entries that were already removed.

__bond_release_one() avoids this. It calls bond_set_slave_inactive_flags()
on the slave before bond_change_active_slave(bond, NULL), so the add in
bond_hw_addr_swap() takes effect.

If another user of slave_dev holds the same solicited-node multicast
address, could this drop that user's reference?

> +		if (bond_is_lb(bond))
> +			bond_alb_deinit_slave(bond, new_slave);
>  		bond_select_active_slave(bond);
>  		unblock_netpoll_tx();
> +	} else {

[ ... ]

>  	}
> +	bond_set_carrier(bond);
>  	/* either primary_slave or curr_active_slave might've changed */
>  	synchronize_rcu();
>  	slave_disable_netpoll(new_slave);

[Severity: High]
Should bond->current_arp_slave also be cleared before new_slave is freed?
__bond_release_one() does this:

	RCU_INIT_POINTER(bond->current_arp_slave, NULL);

This unwind only resets primary_slave and curr_active_slave.
bond_change_active_slave(bond, NULL) does not touch current_arp_slave.

In active-backup mode with arp_interval set, bond_ab_arp_probe() runs from
bond->wq under rcu_read_lock() without RTNL. After
bond_master_upper_dev_link() has published new_slave, and while
curr_active_slave is still NULL, it can do:

	rcu_assign_pointer(bond->current_arp_slave, new_slave);

Enslave can then fail. One example: an XDP program on the bond and a slave
without ndo_bpf/ndo_xdp_xmit, which goes to err_dec_slave_cnt. Another is a
bond_sysfs_slave_add() failure, which goes to err_upper_unlink. In both
cases synchronize_rcu() and kobject_put() free new_slave while
bond->current_arp_slave still points at it.

Later accesses would use the freed slave:

- bond_ab_arp_commit() calls bond_set_slave_inactive_flags() on it.
- bond_ab_arp_probe() prints curr_arp_slave->dev->name.
- bond_arp_rcv() and bond_na_rcv() call slave_last_tx(curr_arp_slave).

Isn't this the same kind of dangling pointer from an async bond->wq worker
that the commit message describes for the 3ad state machine?

[ ... ]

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

[Severity: Medium]
Can a concurrent bond_set_rx_mode() sync the addresses back after
this flush? new_slave is still on bond->dev's lower list at this
point.

bond_set_rx_mode() runs under netif_addr_lock_bh(bond_dev) and
rcu_read_lock(), without RTNL. In non-primary modes it walks
bond_for_each_slave_rcu() and calls dev_uc_sync_multiple() and
dev_mc_sync_multiple() on each slave->dev. A dev_uc_add() or
dev_mc_add() on the bond from another context is enough to trigger
it.

Once bond_hw_addr_flush() drops the address lock, the unwind still
has a long way to go before new_slave stops being visible:

- bond_sysfs_slave_del()
- netdev_rx_handler_unregister(), which blocks in synchronize_net()
- bond_upper_dev_unlink()
- the synchronize_rcu() in err_detach, after which RCU readers can
  no longer hold new_slave

If bond_set_rx_mode() runs anywhere in that window, it re-syncs
bond_dev's uc/mc lists onto slave_dev. Nothing flushes them again.
That leaks netdev_hw_addr entries on slave_dev and sync_cnt
references on bond_dev's lists. The trigger is a failed XDP enslave
in round-robin, XOR, broadcast or 802.3ad mode while the bond is up.

__bond_release_one() avoids this. It calls bond_hw_addr_flush() only
after bond_upper_dev_unlink() and synchronize_rcu().

Would it work to move the promiscuity/allmulti/flush undo after the
synchronize_rcu() in err_detach? It would need a flag recording that
err_dec_slave_cnt was reached, similar to ns_maddrs_added.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217084052.499-1-luob87709%40gmail.com
