Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797157892;
	b=I+eLqUcGSA4HH0fUXtqIv/H8wjeJ+YCPaNJcX/rRGqTi5RSgCO+WvJ9HXs50zxN1+RVl
	 NMdCMZgV/OH75f68D0yy2/Hv1rmyqCUfqIJIkVgLxq5QSwyHwJXdcCsFSjC1vdHsc88/z
	 hbiAGVFdPp5ITr/4oOBlo+BRL5AZqYkgKg4VIUGG3UgIsSNGk4jsa4JZrS8NX7yV4GMSG
	 PSuNE2yYfZBpIgJVbfViaathGfJqo4qMSvK0TTYKZFuaSTnCoj8jmcRMYbhTsYw3a5q7j
	 LjC6ZYQ1kVqmAXeIap/I6/zzkHqlVn7661Fq+kAhO2utuatpHZ/DoHN1yAZe3Tti9cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797157892;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6+bRH55sqmigzYc+iLsn37mfRv1VB1aPVzv42PvzM+w=;
	b=w0zNWYuRE0iu7BooJMt5mq/znhmxVbGsgKM97MG8ZOo6XCX/FeVPAgIYS3e9estpYW9f
	 mJyGxXhXeOdkOspe5ctO6uZxdDlLFWHPaZsVzg33vnNRolTCgaZtdygQ2E2riZyXFezFD
	 THPkvkRdCJrQzZkpDHAiGboKlMICBRQ2g8q3B6VjYYJ9OLM3VggW9COF9DH6bdnleIXv2
	 V9XO9F1sdUH/fhkOU0zDbJrRuzWjW/Hq8TolnqPnikW7ibL8kDb42QdY0QDpGJsmnQSvX
	 GlQNY1kDuZZMZ5lj/skTDmjVKVMJYGLeM7LYCakQnbog/9LmXJ0BMkwQ94LTkO4VxgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bByEKJv9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF115606A327;
	Sun, 13 Dec 2026 10:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bByEKJv9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6DCF1F00936;
	Sun, 13 Dec 2026 10:31:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797157891;
	bh=6+bRH55sqmigzYc+iLsn37mfRv1VB1aPVzv42PvzM+w=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bByEKJv9KGWNlXKgr8Jlhs79l1HseXO27jMdX1e51dRCy7bzt15TNIiRX20ETMZXd
	 PPishyKlLYNZNh/KuRucy3fn2paOVhCi4S9vr8rKlJ7bEFB0M7n8kdoob+ksstz8h4
	 htEzObKRvRmNUxAn+JRfyEUPO3cJkgGFXKgH5F/SWXCjkGrx8KH6fPoFXAD83oqAlo
	 J+IfGLGie7closKjaIxhkTO5ssE3XjixAhaIsjskE5rzcC1fh8hput2psZ113YZ3JB
	 OvF2XRk0vUhSqYs7zZg0D4k805nG4PZFlQEhtwF01iqsg6knki4PCzYZhrMHnP/xoq
	 15reADuPTd3mA==
Subject: Re: [PATCH net] bonding: wait for an RCU grace period before freeing
 slave SA state
From: netdev-bot+sashiko@kernel.org
To: pointerliu@126.com
Cc: jv@jvosburgh.net, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, jianbol@nvidia.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 10:31:30 +0000
Message-ID: <179715789035.3136.14191880642569407539@kernel.org>
In-Reply-To: <20261212101552.1371904-1-pointerliu@126.com>
References: <20261212101552.1371904-1-pointerliu@126.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix only covers one of the two failover paths that unlink an
  SA and then free it without an RCU grace period.
- [Low] The new synchronize_rcu() in bond_ipsec_del_sa_all() runs with
  RTNL held, because bond_change_active_slave() does ASSERT_RTNL() at…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  keeps it in its new free loop.

--

bonding: wait for an RCU grace period before freeing slave SA state

This patch changes bond_ipsec_del_sa_all() so that it no longer frees the
driver SA state right after unlinking it. Deleted SAs now go onto a
temporary list, synchronize_rcu() is called once, and then the entries are
put back on bond->ipsec_list and their driver state is freed. The goal is
to close a slab use-after-free against RX readers that look up the SA
under rcu_read_lock(), such as mlx5 ipsec->sadb.

> diff --git a/drivers/net/bonding/bond_main.c b/drivers/net/bonding/bond_main.c
> index 042d7c75548fa..9fe8d04d6825a 100644
> --- a/drivers/net/bonding/bond_main.c
> +++ b/drivers/net/bonding/bond_main.c

[ ... ]

> @@ -627,6 +629,18 @@ static void bond_ipsec_del_sa_all(struct bonding *bond)
>  								    ipsec->xs);
>  		spin_unlock_bh(&ipsec->xs->lock);
>  
> +		list_move(&ipsec->list, &pending);
> +	}
> +
> +	/* xdo_dev_state_free() releases the driver's SA state, which is only
> +	 * unlinked from the driver's lookup structures above.  Wait for the
> +	 * readers that can still hold a pointer to it.
> +	 */
> +	if (!list_empty(&pending) && real_dev->xfrmdev_ops->xdo_dev_state_free)
> +		synchronize_rcu();

[Severity: High]
Does this cover the other half of the same failover? The add path in
bond_ipsec_add_sa_all() seems to be able to unlink an SA and free it with
no grace period in between.

During failover, bond_ipsec_del_sa_all() clears xso.real_dev:

bond_change_active_slave()
  bond_ipsec_del_sa_all()
    ipsec->xs->xso.real_dev = NULL;

While real_dev is NULL, the user can delete the SA over xfrm netlink. That
path takes xfrm_cfg_mutex, not RTNL. bond_ipsec_del_sa() does nothing
because real_dev is NULL. The final put then queues the state for the GC:

xfrm_state_gc_task()
  synchronize_rcu()
  xfrm_state_gc_destroy()
    xfrm_dev_state_free()
      bond_ipsec_free_sa()
        mutex_lock(&bond->ipsec_lock)   <- held by bond_ipsec_add_sa_all()

Meanwhile bond_ipsec_add_sa_all() adds the SA to the new slave and then
deletes it again in the dead-state branch:

bond_ipsec_add_sa_all() {
    ...
		if (real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev,
							     ipsec->xs, NULL)) {
    ...
		if (ipsec->xs->km.state == XFRM_STATE_DEAD &&
		    real_dev->xfrmdev_ops->xdo_dev_state_delete)
			real_dev->xfrmdev_ops->xdo_dev_state_delete(real_dev,
								    ipsec->xs);
		ipsec->xs->xso.real_dev = real_dev;
    ...
}

On mlx5, xdo_dev_state_add() publishes sa_entry in ipsec->sadb with
xa_insert_bh(). xdo_dev_state_delete() only does xa_erase_bh().

When bond_ipsec_free_sa() then gets ipsec_lock, it sees xso.real_dev set
to the new slave. It calls xdo_dev_state_free() right away, and
mlx5e_xfrm_free_state() ends with kfree(sa_entry).

The GC grace period finished before the erase in bond_ipsec_add_sa_all().
Can an RX reader in mlx5e_ipsec_offload_handle_rx_skb() that did xa_load()
between the insert and the erase then use sa_entry after it is freed?

To fully close the use-after-free described in the commit message, would
this also need a grace period after the XFRM_STATE_DEAD delete in
bond_ipsec_add_sa_all(), or a deferred free there?

[Severity: Low]
This isn't a correctness problem, but this synchronize_rcu() runs with
RTNL held and with bond->ipsec_lock held. bond_change_active_slave() does
ASSERT_RTNL() before it calls bond_ipsec_del_sa_all().

As a result, every active-slave change with offloaded SAs holds RTNL for a
full normal grace period. That also happens before the new
curr_active_slave is set.

The readers being waited for are RX paths. Would synchronize_net() fit
better here? It switches to synchronize_rcu_expedited() when
rtnl_is_locked().

> +
> +	list_for_each_entry_safe(ipsec, tmp, &pending, list) {
> +		list_move(&ipsec->list, &bond->ipsec_list);
>  		if (real_dev->xfrmdev_ops->xdo_dev_state_free)
>  			real_dev->xfrmdev_ops->xdo_dev_state_free(real_dev,
>  								  ipsec->xs);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but the
new free loop keeps it. Both xdo_dev_state_delete() and
xdo_dev_state_free() are called through real_dev, which is
curr_active_slave->dev, and not through ipsec->xs->xso.real_dev. Nothing
checks that the two devices are the same.

Can they differ? bond_ipsec_add_sa() picks the slave under rcu_read_lock()
and installs the SA without holding RTNL or ipsec_lock:

bond_ipsec_add_sa() {
    ...
	rcu_read_lock();
	bond = netdev_priv(bond_dev);
	slave = rcu_dereference(bond->curr_active_slave);
	real_dev = slave ? slave->dev : NULL;
	netdev_hold(real_dev, &tracker, GFP_ATOMIC);
	rcu_read_unlock();
    ...
	err = real_dev->xfrmdev_ops->xdo_dev_state_add(real_dev, xs, extack);
	if (!err) {
		xs->xso.real_dev = real_dev;
		...
		list_add(&ipsec->list, &bond->ipsec_list);
    ...
}

Suppose a failover from slave A to slave B happens while
xdo_dev_state_add() is running on A. Both bond_ipsec_del_sa_all() and
bond_ipsec_add_sa_all() miss xs, because it is not on ipsec_list yet. xs
then lands on the list with xso.real_dev == A while B is active.

On the next failover away from B, bond_ipsec_del_sa_all() uses
real_dev = B. xs passes the !xso.real_dev check, so B's delete and free
callbacks run on an offload_handle that A's driver created.

If A and B use different drivers, B's driver treats A's offload_handle as
its own type. For example, mlx5 casts it to
struct mlx5e_ipsec_sa_entry *. If they use the same driver, the wrong
hardware SA is torn down and A's entry leaks. The pr_warn_ratelimited()
about a real_dev mismatch in bond_ipsec_dev() suggests this state is
expected to occur.

Could this loop use ipsec->xs->xso.real_dev instead? Alternatively, it
could skip entries whose xso.real_dev does not match real_dev.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212101552.1371904-1-pointerliu%40126.com
