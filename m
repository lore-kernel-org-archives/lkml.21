Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853727;
	b=sqf1sOwNlgXL1RU/Jyi3Gcx/aLqf/gi8xSNSvBEOdGV2HH5Pou5U/KCPoqasoXBHIQ+J
	 G2EoysQfrlySiDwAlXCEDcD1ehBrUYvZnkEEvsI7m34W79jzo9i9lRu3MoSBQzFHUShiO
	 Cn/V2zwe1bViGVa9sGfhdkdZLQ/jfJNtK5a1rLfPs6/giz2KGcEUAjKUfwEfVnAXcfz0S
	 P0E4bOhZbfIsHBEXNKZCIxQTTjbTuWCglAIP6Jmk+khv02SDIPrLOjEx+KjsKoZ75UeVB
	 jcLlxQFQ4E9RBXNF+7zVZhrwde0/DV/+MoazNhNTX38BXeoKofllkYJ3kQ/ks348xUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853727;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=evZ2/j79h8rtm2dufaK+42xV0zNp0sDbe5rb7fGW8oY=;
	b=IRijmfL31wEnaslw3Y86V9BvZNXtMF2/Vg2rjyJ/Z53FDGBh50nV1hkpIoP+KhTXHHwx
	 2zpzPspqTb/uZYuYDRfxicsFxzZjOck3qvzlhntZOeenTepU9UYVTVY//lKDslXdygI3k
	 Lx6OD6AQaliy7999o/3j0n0aV3ckTfV7D5VksFepUQPtBsLojpCe59iuLjw3q1yymQAHf
	 yOxaUb+5FaXgzWhHiySuEog69AoZgjhTZaAOSlncbm9dgqikMnxJq/m0kmg27jXpZHe/c
	 mDcZsq1Yhj6Qh53qWZzJOTVvrnaQ57+4etB9YgOXDUUiLahpt+0YcUKM+55m7M3hsqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2nRE0oQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB936606A692;
	Sat,  2 Jan 2027 01:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2nRE0oQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 020AB1F000D0;
	Sat,  2 Jan 2027 01:35:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798853727;
	bh=evZ2/j79h8rtm2dufaK+42xV0zNp0sDbe5rb7fGW8oY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=N2nRE0oQ2roAd/Pe3UxUvDWQrv9HeI1wAK5uGTyGoMpX8hdd7HyGyzPyk03r7LbYt
	 L/duRYYm+K1VKdxPxmAGni1d/a1vm6U6ksGc3ZINI254CYwGV9wJht0QPvGBsdkaXU
	 wOBHHJ416Pq3JOImri7e8FZPDbCB7rlMSvrtne0zepVjFBuFgY7l7VZgFSsISV4xN1
	 S5yIPsvgoQIbqrpsLBx6Vm+GlW5bi+WATr3oumReylCsiyVtQT732OvYV/D6yaEPh+
	 7vc2qRG7isMWzxBiFdI3EGmlGrWVauKh96y+KZMdQipjePR/xKXb8psngeyTvhg8Gb
	 ptlaN6bF+bmEQ==
Subject: Re: [PATCH net v3 2/2] net: fix self-deadlock syncing features to a
 device being registered
From: netdev-bot+sashiko@kernel.org
To: eva.kurchatova@virtuozzo.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 sridhar.samudrala@intel.com, sd@queasysnail.net, cratiu@nvidia.com,
 sdf@fomichev.me, faicker.mo@gmail.com, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org
Date: Sat, 02 Jan 2027 01:35:26 +0000
Message-ID: <179885372660.2435140.12745169902241421337@kernel.org>
In-Reply-To: <20261229011252.4163902-3-eva.kurchatova@virtuozzo.com>
References: <20261229011252.4163902-3-eva.kurchatova@virtuozzo.com>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [Medium] The fix leaves one NETDEV_REGISTER delivery site unconverted.
- [Low] The comments describing the notify-lock list in net/core/dev.c
  are broader than what the code maintains.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a self-
  deadlock on the same instance lock remains in hv_netvsc.
- [Low] This problem wasn't introduced by this patch, but
  net_failover_compute_features() in drivers/net/net_failover.c reads…

--

net: fix self-deadlock syncing features to a device being registered

This commit fixes a hang when an ops locked net_failover primary with LRO is
registered while the failover device has LRO off. register_netdevice(),
__dev_change_net_namespace() and failover_existing_slave_register() now put
the device on the list of devices locked by the notifying context, so
netdev_sync_lower_features() does not take its instance lock again.

> diff --git a/net/core/dev.c b/net/core/dev.c
> index 541aa28b1de78..f602a53d7122e 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -1653,12 +1653,14 @@ void netdev_notify_lock_push(struct netdev_notify_lock *nl,
>  	nl->outer = netdev_notify_locks;
>  	netdev_notify_locks = nl;
>  }
> +EXPORT_SYMBOL_NS_GPL(netdev_notify_lock_push, "NETDEV_INTERNAL");

[Severity: Low]
This isn't a runtime bug today, but could the comment on netdev_notify_locks
in net/core/dev.c be made more precise now that the list has more users?

    /* Devices locked by the context delivering their notifications, under RTNL */
    static struct netdev_notify_lock *netdev_notify_locks;

After this patch only NETDEV_FEAT_CHANGE and some NETDEV_REGISTER deliveries
push the device.

Documentation/networking/netdevices.rst also lists NETDEV_CHANGE,
NETDEV_CHANGENAME, NETDEV_UP, NETDEV_DOWN and NETDEV_GOING_DOWN as running
under the instance lock for ops locked devices, and none of those sites push.
For example, netif_open() does this with no push:

    call_netdevice_notifiers(NETDEV_UP, dev);

In the other direction, failover_existing_slave_register() now pushes a
device while calling failover_slave_register() directly, without delivering a
notification.

No current upper was found that recomputes its features from one of the
uncovered events, but one that did would deadlock in
netdev_sync_lower_features() despite what the comment says.

Should the comment name the covered events and the direct failover case, or
should the remaining locked notifier sites maintain the list as well?

[ ... ]

> @@ -11947,7 +11950,9 @@ int register_netdevice(struct net_device *dev)
>  
>  	/* Notify protocols, that a new device appeared. */
>  	netdev_lock_ops(dev);
> +	netdev_notify_lock_push(&nl, dev);
>  	ret = call_netdevice_notifiers(NETDEV_REGISTER, dev);

[Severity: Medium]
Does the NETDEV_REGISTER replay in call_netdevice_register_net_notifiers()
need the same push/pop? That loop, used by register_netdevice_notifier(),
still only takes the instance lock:

net/core/dev.c:call_netdevice_register_net_notifiers() {
    ...
	for_each_netdev(net, dev) {
		netdev_lock_ops(dev);
		err = call_netdevice_register_notifiers(nb, dev);
		netdev_unlock_ops(dev);
    ...
}

failover_init() registers failover_notifier through this replay. If the
replay is what first links an ops locked primary with LRO on to a failover
device with LRO off, can this chain still hang?

    failover_event()
      failover_slave_register()
        net_failover_slave_register()
          net_failover_compute_features()
            netdev_change_features(failover_dev)
              netdev_sync_lower_features(failover_dev, primary)
                netdev_lock_ops(primary)

netdev_notify_locked(primary) returns false there, so the task would wait on
a mutex it already holds, with rtnl and pernet_ops_rwsem held.

The window looks narrow, and this path was not reproduced. It needs:

  - virtio_net, failover and the VF driver all built in
  - the primary registered after failover_existing_slave_register() scanned
    the namespace, but before failover_init() runs
  - the LRO states already differing at that point, which is not the default

Would wrapping call_netdevice_register_notifiers() in the replay loop with
netdev_notify_lock_push()/netdev_notify_lock_pop() close this gap?

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can
hv_netvsc still self-deadlock on the same instance lock from this
notification?

netvsc_netdev_event() handles NETDEV_REGISTER by calling
netvsc_register_vf(). If the matching synthetic NIC is in a different network
namespace, the VF is moved synchronously:

drivers/net/hyperv/netvsc_drv.c:netvsc_register_vf() {
    ...
	if (!net_eq(dev_net(ndev), dev_net(vf_netdev))) {
		ret = dev_change_net_namespace(vf_netdev,
					       dev_net(ndev), "eth%d");
    ...
}

For an ops locked VF, that gives:

    register_netdevice(vf)
      netdev_lock_ops(vf)
      call_netdevice_notifiers(NETDEV_REGISTER, vf)
        netvsc_netdev_event()
          netvsc_register_vf()
            dev_change_net_namespace(vf)
              __dev_change_net_namespace(vf)
                netdev_lock_ops(vf)

The second netdev_lock_ops() is unconditional, so the task would block
forever with rtnl held. This could happen when the synthetic NIC has been
moved out of init_net and its VF is then hot-added again.

The notify-lock list is only consulted in netdev_sync_lower_features(), so it
does not help here. Skipping the lock based on the list would not be enough
either, because the namespace move drops and retakes the lock and has to send
NETDEV_UNREGISTER without it.

Could the VF move be deferred to a work item, as netvsc already does with
vfns_work when the synthetic NIC itself is registered?

> +	netdev_notify_lock_pop(&nl);
>  	netdev_unlock_ops(dev);
>  	ret = notifier_to_errno(ret);
>  	if (ret) {

[ ... ]

> diff --git a/net/core/failover.c b/net/core/failover.c
> index 4c3894a02cb71..6410247bed763 100644
> --- a/net/core/failover.c
> +++ b/net/core/failover.c

[ ... ]

> @@ -224,7 +227,9 @@ failover_existing_slave_register(struct net_device *failover_dev)
>  			continue;
>  		if (ether_addr_equal(failover_dev->perm_addr, dev->perm_addr)) {
>  			netdev_lock_ops(dev);
> +			netdev_notify_lock_push(&nl, dev);
>  			failover_slave_register(dev);

[Severity: Low]
This isn't a bug introduced by this patch, but should
net_failover_compute_features() in drivers/net/net_failover.c use
rtnl_dereference() for the slave pointers?

It is reached from here through failover_slave_register() and
net_failover_slave_register() with rtnl held, but with no rcu_read_lock() on
the path:

drivers/net/net_failover.c:net_failover_compute_features() {
    ...
	primary_dev = rcu_dereference(nfo_info->primary_dev);
    ...
	standby_dev = rcu_dereference(nfo_info->standby_dev);
    ...
}

rcu_dereference() only accepts rcu_read_lock_held(), so a kernel with
CONFIG_PROVE_RCU can report "suspicious rcu_dereference_check() usage" when a
slave is registered or unregistered.

The pointers are serialized by rtnl, so this is only an annotation problem.
The surrounding functions already use rtnl_dereference() for them.

> +			netdev_notify_lock_pop(&nl);
>  			netdev_unlock_ops(dev);
>  		}
>  	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229011252.4163902-1-eva.kurchatova%40virtuozzo.com
