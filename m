Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853726;
	b=RoWEUxXOCQFw6fyM2AgkGOpAx4G3ZPrCS/7qoXXAjO4MWo3e+kV9GKK2K1wE9JUA/yg7
	 4AogqyZAXg27X0dhkjgsbz8Fk6o0EjbOE2vHL3IQYskws+FTiv4XYQh7e7FdjBTTjwGxW
	 a0HINe5+vJr0VNC3nvCM528yIBm71nTYFUYSkcaJTya9maDFvMgSFkJ+0mBChz68Plw0i
	 W8fHSAl3KvDz14GSOBoeZ0TgkXT/lL4o/v16wm+z5aqalqhA8yQHzX7UWxuB26M2jjiRi
	 dwqpckuZrvjulnEv+dsu40vCXXq1dgAwjYjggSStyhmu5JVti7umBvbSSXQjhHjMcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853726;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=bA0Av3cm32gMw66k0Onpvec/usnw/Nlsk3L9xW/UynQ=;
	b=X15G+I7drcq9rv0YMuF0p/5y88hUmvNn5Mppxv6sG/vsrgLZ13uI6PuCO9OTNuYuj244
	 jwWGASKuRedAU3ood7a8aM/xqcj4CGJSgaAk1YZJ+BdXl+2UrwJ8XNd01BJeckc0VC3vS
	 9YBYKU8fn9GiU+V6G2cD2yr48Y0cuxJD1tsTFmFQ4IiM0yshDC1/L+BU9iKiH+FBcB/rO
	 yopg6ooBVzp6Kubvfe/5Ov6miyuhSduxKdcg57NuE5Nb09VK0r+aiipsjkM0uX78UfahI
	 Pbs7KmDFWwe+bKrkjL6eHGULMIVGm39d8DbJQsFAHhhTPblNlm+y1VFWdb2kRFmxWPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O9buhl/6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBF0606A31F;
	Sat,  2 Jan 2027 01:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9buhl/6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B96AD1F000C4;
	Sat,  2 Jan 2027 01:35:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798853726;
	bh=bA0Av3cm32gMw66k0Onpvec/usnw/Nlsk3L9xW/UynQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=O9buhl/63cA4PAx9xj225zHUuCUCGvVS7zYzpi/0p8+wXBtwYC7I2he8NlgPDPRpI
	 0F35diMb59dnYDLeTmgjiDBHSuqyz9g47Y8FTUIksZBx2gO9eCUChF79Hm+0CPJyT1
	 tN3DeSJ6AOGpiA3JnMWjctgtFVD9KAPbelMw4oeCwsgTSXhlXqJkcBlAtGFuGB40qW
	 aedol7s7rpo8ab2+vklxl6lVjGj7lEwoqmlS6GFLroOnEBHxjjeIneAVB1qaY5fbF3
	 0Dyrv9VE/4YFsqxGaO9O324KLAwuLfDTdtSt3C7vzYACK4Y+vwsdpNOpT6R0bYoZFw
	 XyF1gF9KJsQ1A==
Subject: Re: [PATCH net v3 1/2] net: fix self-deadlock when an upper disables
 a feature of its lower
From: netdev-bot+sashiko@kernel.org
To: eva.kurchatova@virtuozzo.com
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 sridhar.samudrala@intel.com, sd@queasysnail.net, cratiu@nvidia.com,
 sdf@fomichev.me, faicker.mo@gmail.com, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org
Date: Sat, 02 Jan 2027 01:35:25 +0000
Message-ID: <179885372531.2435140.2923183429865414428@kernel.org>
In-Reply-To: <20261229011252.4163902-2-eva.kurchatova@virtuozzo.com>
References: <20261229011252.4163902-2-eva.kurchatova@virtuozzo.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 (1) · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] The self-deadlock named in the subject, "when an upper disables
  a feature of its lower", is still reachable through…
- [Medium] The commit message says "Whoever sends NETDEV_FEAT_CHANGE of
  an ops locked device holds its instance lock", and the new skip logic…
- [Low] Documentation/networking/netdevices.rst is not updated for the
  new locking assumption.
- [Low] netdev_debug_event() in net/core/lock_debug.c encodes the
  expected locking for each netdev notifier, and it is not updated for…
- [Low] The comments on the new list promise more than the code provides.

Pre-existing issues:
- [Medium] BASELINE DECISION: REJECTED (medium-severity pre-existing
  problem).

--

net: fix self-deadlock when an upper disables a feature of its lower

This commit fixes a self-deadlock where an upper device reacting to
NETDEV_FEAT_CHANGE of an ops locked lower tries to take the instance lock
that the notifying context already holds. It adds an RTNL-protected list of
devices whose notification is being delivered under their lock, and
netdev_sync_lower_features() skips the lock for a lower found on that list.

Closes: https://lore.kernel.org/all/6a6be82b.77639fcc.3d4fd0.0014.GAE@google.com/

> diff --git a/net/core/dev.c b/net/core/dev.c
> index c28fc8e415edb..541aa28b1de78 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c
> @@ -1640,15 +1640,50 @@ int dev_get_alias(const struct net_device *dev, char *name, size_t len)
>  	return ret;
>  }
>  
> +/* Devices locked by the context delivering their notifications, under RTNL */
> +static struct netdev_notify_lock *netdev_notify_locks;

[Severity: Low]
This isn't a runtime bug, but could the comment on netdev_notify_locks in
net/core/dev.c be narrowed to what the list really tracks?

In this patch only NETDEV_FEAT_CHANGE delivery is recorded, through
netdev_features_change(). The later patch in the series adds NETDEV_REGISTER
and failover_existing_slave_register().

NETDEV_UP, NETDEV_DOWN, NETDEV_CHANGE, NETDEV_CHANGENAME and the
NETDEV_CHANGEMTU sent by dev_set_mtu() are also delivered under the lock of
an ops locked device, but they are never recorded. A false result from
netdev_notify_locked() therefore doesn't mean the lock is free.

netdev_notify_lock_push() also records devices that are not ops locked, for
which no instance lock is held.

The comment in netdev_sync_lower_features() has the same problem:

	/* Uppers reacting to @lower's notification run under @lower's lock */

Could both comments name the tracked events, and say that an entry implies a
held lock only for ops locked devices?

> +
> +void netdev_notify_lock_push(struct netdev_notify_lock *nl,
> +			     const struct net_device *dev)
> +{
> +	ASSERT_RTNL();
> +	netdev_assert_locked_ops(dev);
> +
> +	nl->dev = dev;
> +	nl->outer = netdev_notify_locks;
> +	netdev_notify_locks = nl;
> +}

[Severity: Medium]
Can netdev_notify_lock_push() record a device whose instance lock nobody
holds? The commit message says:

    Whoever sends NETDEV_FEAT_CHANGE of an ops locked device holds its
    instance lock: ethtool does, and __netdev_update_features() asserts it.

netvsc_set_features() in drivers/net/hyperv/netvsc_drv.c doesn't appear to
follow that rule. When a VF is attached, it does this without taking the
VF's instance lock:

	vf_netdev->wanted_features = features;
	netdev_update_features(vf_netdev);

With an ops locked VF such as mlx5, a feature change on the netvsc device
(for example ethtool -K eth0 lro off) that also changes the VF's features
would go through:

    __netdev_update_features(ndev)
      netvsc_set_features()
        netdev_update_features(vf_netdev)
          netdev_features_change(vf_netdev)
            netdev_notify_lock_push(&nl, vf_netdev)

netdev_assert_locked_ops() does nothing without lockdep, so the VF is
silently treated as locked. While that entry is on the list, a call to
netdev_sync_lower_features(upper, vf_netdev) would skip the lock and run the
VF driver's ndo_set_features unlocked. Before this patch, that function took
the lock itself.

I didn't find a notifier handler that reaches the skipped lock for a netvsc
VF today, so this looks latent.

Should netvsc_set_features() take the VF's instance lock, or should the
commit message stop presenting the rule as universal?

[ ... ]

>  /**
>   *	netdev_features_change - device changes features
>   *	@dev: device to cause notification
>   *
> - *	Called to indicate a device has changed features.
> + *	Called to indicate a device has changed features. The caller must
> + *	hold RTNL and, for an ops locked @dev, its instance lock.
>   */

[Severity: Low]
Should Documentation/networking/netdevices.rst be updated for this new
requirement on netdev_features_change()?

The section "Notifiers and netdev instance lock" lists the only notifiers
that run under the lock for devices with locked ops, and NETDEV_FEAT_CHANGE
is not among them. It says that notifiers not on the list "may run with or
without the instance lock", and it also asks:

    Please extend this documentation whenever you make explicit assumption
    about lock being held from a notifier.

netdev_sync_lower_features() now makes that assumption when it skips the
lower's lock.

The same section says drivers must not generate nested notifications of the
ops-locked types. Could the update also cover the nested NETDEV_FEAT_CHANGE
that this list is built to handle?

>  void netdev_features_change(struct net_device *dev)
>  {
> +	struct netdev_notify_lock nl;
> +
> +	netdev_notify_lock_push(&nl, dev);
>  	call_netdevice_notifiers(NETDEV_FEAT_CHANGE, dev);
> +	netdev_notify_lock_pop(&nl);
>  }

[Severity: Low]
This isn't a runtime bug, but should netdev_debug_event() in
net/core/lock_debug.c be updated to match?

NETDEV_FEAT_CHANGE is still in the group that only reaches ASSERT_RTNL():

	case NETDEV_CHANGE:
	case NETDEV_REGISTER:
	case NETDEV_UP:
	case NETDEV_DOWN:
	case NETDEV_GOING_DOWN:
		netdev_assert_locked_ops_compat(dev);
		fallthrough;
	...
	case NETDEV_FEAT_CHANGE:
	...
		ASSERT_RTNL();
		break;

netdev_features_change() now requires the instance lock for ops locked
devices, so the checker disagrees with the function that emits the event. It
would not flag a future NETDEV_FEAT_CHANGE sent directly through
call_netdevice_notifiers() without that lock.

Could NETDEV_FEAT_CHANGE move to the group that asserts the ops lock?

>  EXPORT_SYMBOL(netdev_features_change);
>  
> @@ -11280,13 +11315,18 @@ static void netdev_sync_lower_features(struct net_device *upper,
>  	netdev_features_t upper_disables = NETIF_F_UPPER_DISABLES;
>  	netdev_features_t feature;
>  	int feature_bit;
> +	bool locked;
> +
> +	/* Uppers reacting to @lower's notification run under @lower's lock */
> +	locked = netdev_notify_locked(lower);
>  
>  	for_each_netdev_feature(upper_disables, feature_bit) {
>  		feature = __NETIF_F_BIT(feature_bit);
>  		if (!(features & feature) && (lower->features & feature)) {
>  			netdev_dbg(upper, "Disabling feature %pNF on lower dev %s.\n",
>  				   &feature, lower->name);
> -			netdev_lock_ops(lower);
> +			if (!locked)
> +				netdev_lock_ops(lower);

[Severity: High]
Is the self-deadlock from the subject line still reachable through
netif_disable_lro() in net/core/dev.c? That function also disables a feature
on the lowers of a device, but it takes their locks unconditionally and
doesn't consult the new list:

	netdev_for_each_lower_dev(dev, lower_dev, iter) {
		netdev_lock_ops(lower_dev);
		netif_disable_lro(lower_dev);
		netdev_unlock_ops(lower_dev);
	}

It can run from a notification delivered under that same lower's lock. Take
an ops locked device as a bridge port, with
net.ipv6.conf.default.forwarding=1 and a bridge MTU not set by the user.

First the port MTU is set to 1200. br_mtu_auto_adjust() lowers the bridge
MTU, and addrconf_notify() removes the bridge's inet6_dev because the MTU is
below IPV6_MIN_MTU.

Then the port MTU is set back to 1500:

    do_setlink() or dev_set_mtu()
      netdev_lock_ops(port)
      NETDEV_CHANGEMTU for the port
        br_device_event()
          br_mtu_auto_adjust()
            dev_set_mtu(br->dev, 1500)
              NETDEV_CHANGEMTU for the bridge
                addrconf_notify()
                  ipv6_add_dev(br)
                    netif_disable_lro(br)
                      netdev_lock_ops(port)

Wouldn't the last step block on a mutex this task already holds, with RTNL
held as well? The port doesn't need to support LRO, since the lock is taken
before any feature check. A dummy device as the port looks sufficient,
because drivers/net/dummy.c sets request_ops_lock.

The unconditional lock in netif_disable_lro() came from commit ad7c7b2172c3,
but the path matches the case described in the subject.

Using netdev_notify_locked() in netif_disable_lro() would not be enough by
itself, because NETDEV_CHANGEMTU delivery isn't recorded on the list in
either patch of the series.

>  			lower->wanted_features &= ~feature;
>  			__netdev_update_features(lower);
>  

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but can
ethnl_set_features() in net/ethtool/features.c report LRO as enabled when it
is turned off again here before the request completes?

The reply is built from new_active and sent before the notification:

	ret = features_send_reply(dev, info, req_wanted,
				  wanted_diff_mask, new_active,
				  active_diff_mask, compact);
	...
	if (mod)
		netdev_features_change(dev);

Consider a macvtap created while LRO was on, whose tap offloads exclude TSO.
macvtap_update_features() drops LRO from vlan->set_features, but LRO stays in
the macvtap's wanted_features.

netdev_sync_upper_features() checks only upper->wanted_features, so enabling
LRO on the lower succeeds and the reply says so.

The NETDEV_FEAT_CHANGE handler, macvlan_device_event(), then recomputes the
macvtap's features without LRO, and netdev_sync_lower_features() clears LRO
on the lower.

Should the reply be built after netdev_features_change() has run?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229011252.4163902-1-eva.kurchatova%40virtuozzo.com
