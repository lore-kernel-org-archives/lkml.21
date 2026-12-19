Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722986;
	b=hv8S03nWfmGs9R5pHceRdq18Hb4oWR68qbcyqdnHz7i/CZgJ+PFJDMSeLzBjOzG0yFrM
	 n5sJH5JuGlryrkIi81qv8EuTcjufXWDrOy8/q/u7UcdnmLcr5MoZnbDFjaVH30nC4174f
	 0tCs7Xbs7Q/yGQllMPHuq2EpzWMMq4KG6tiJ3bpjbcfd/JvIs2ZKJs5b7gCaO5OlEzdzU
	 BfnH6Uqy2dTvb6zHfDl+PURhBYRMAOTH+LQDPSJdEkVfDrjV0hazqkoHPJfE8AXa5gfOY
	 BJX5yldI8lGLONjjG5NftrdRY9gXkBbRnSL3eKmwNXiR49oA/6jPX1c3D7VlmBgufIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722986;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=e57WXYGvxvgH4XQbx/RMCYD3hiZXkbXUR8Ah3lkytx4=;
	b=v3CzQMzqBikye3/FA4vEdGtGc1wIJapSCOjKk+9IeJvwovtu1s5/kWDuAEIuBqL03Q1P
	 UprdE67Ad90eZf+8NOzPxh603kodA/RyC6vPsFVSi8vHwiGhxtwuw0Q1CUI+FBQkcZhwh
	 Z0XjfkqiUJJG3CdaTHtNmKHihgMEuvU5gcG9v/Xn6U3VktpbtGjvzAyfN8OoUOrVtSUt9
	 LtXKqfhDi5Z80ffMMXnT9Yw7uYGXum9UHzUBdgNdEnxAZPkl8ABZiOuWfVQvHDEJnPDfx
	 OcOOQwHL4ViCvLKmHxABtMhdq2zysHbac34X/dyqgDtEK1oGIsS4t+eSGhI6JVc1ijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3lUmuYo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F64606A334;
	Sat, 19 Dec 2026 23:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f3lUmuYo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7C51F000D9;
	Sat, 19 Dec 2026 23:29:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722986;
	bh=e57WXYGvxvgH4XQbx/RMCYD3hiZXkbXUR8Ah3lkytx4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=f3lUmuYomIskPk9cw0q0/0yrMC0fEz7R5inbAIUedU4JBkHcACUIKY4zTgPO0Yl3r
	 GmT8y1j1opHnwRIatNjzZHg210dSOeaZGyldp0vDs6dYbn6dieVZTopzCjDbZKuYOo
	 ViR0MDfovJPdDdW2GlokRJdB8sgNHTWO0eopV6Kq42UudbD6blxhb7r8ZMepMdhzJb
	 dVJNc/RHSpKHPmjb+D7C5rMFMKXLR3qJah02Xa5yW71g2KUeLXXd1S4PTuAlJdUi/n
	 TTBoOOFQJ34PufbZjmO9sDZF+Ik3EdxTEAVzz1u2jG4QqhUVExOoYPnFit6RXhaA+r
	 /CqEo+Ki7dCHg==
Subject: Re: [PATCH net-next v11 3/3] net: ti: icssg-prueth: Add ethtool ops
 for Frame Preemption MAC Merge
From: netdev-bot+sashiko@kernel.org
To: m-malladi@ti.com
Cc: icheng@nvidia.com, marco.crivellari@suse.com, kees+treewide@kernel.org,
 laixiangwu@cmss.chinamobile.com, arnd@arndb.de, horms@kernel.org, afd@ti.com,
 parvathi@couthit.com, haokexin@gmail.com, linux@armlinux.org.uk,
 vladimir.oltean@nxp.com, rogerq@kernel.org, danishanwar@ti.com,
 pabeni@redhat.com, kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, srk@ti.com,
 vigneshr@ti.com
Date: Sat, 19 Dec 2026 23:29:44 +0000
Message-ID: <179772298434.3147.14103037347528933286@kernel.org>
In-Reply-To: <20261216160344.166468-4-m-malladi@ti.com>
References: <20261216160344.166468-4-m-malladi@ti.com>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 9 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Adding .get_mm makes __ethtool_dev_mm_supported() true on non-
  SR1 ICSSG, so stats_prepare_data() now accepts…
- [Medium] When emac_set_mm() runs with the link down, it updates
  iet->mac_verify_configure and iet->fpe_enabled.
- [Medium] The new disable-before-re-enable guard in emac_set_mm() (`if
  (iet->fpe_active && cfg->tx_enabled) icssg_config_ietfpe(ndev,…
- [Medium] emac_set_mm() runs under rtnl plus iet->fpe_lock.
- [Medium] emac_set_mm() runs the whole MAC Merge verify handshake
  synchronously while holding rtnl (the ethtool netlink set path takes…
- [Medium] emac_set_mm() stores the user's ethtool tx_min_frag_size,
  which is the minimum size of non-final fragments this port transmits…
- [Medium] net: ti: icssg-prueth: emac_set_mm() fails netlink on verify
  failure
- [Medium] net: ti: icssg: persisted fpe_enabled breaks
  emac_tc_setup_mqprio()
- [Medium] net: ti: icssg: emac_set_mm() leaves mutated iet state on
  firmware error
- [Low] The commit message does not mention that this patch changes
  emac_get_rmon_stats() (drivers/net/ethernet/ti/icssg/icssg_ethtool.c,…
- [Low] net: ti: icssg-prueth: emac_set_mm() ignores FPE disable return
  value

--

net: ti: icssg-prueth: Add ethtool ops for Frame Preemption MAC Merge

This patch adds .get_mm(), .set_mm() and .get_mm_stats() ethtool ops to
the ICSSG driver, plus new PA stats registers for the preemption
counters. It removes the MAC Merge PA counters from ethtool -S. It also
makes emac_get_rmon_stats() return early for pMAC requests.

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_ethtool.c b/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
> index b715af21d23ac..beb5f0e823587 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_ethtool.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_ethtool.c

[ ... ]

> @@ -189,6 +192,13 @@ static void emac_get_rmon_stats(struct net_device *ndev,
>  {
>  	struct prueth_emac *emac = netdev_priv(ndev);
>  
> +	/* ICSSG has a single set of MIIG counters (eMAC side only).
> +	 * pMAC RMON counters are not separately tracked, so leave
> +	 * stats at zero for PMAC requests.
> +	 */
> +	if (rmon_stats->src == ETHTOOL_MAC_STATS_SRC_PMAC)
> +		return;

[Severity: Low]
This changes what users see from the RMON group, but the commit message
doesn't mention it. The reasoning is only in the v10->v11 changelog,
which is dropped when the patch is applied.

Once .get_mm is wired up, ethtool -S --groups rmon --src pmac reaches the
driver for the first time. stats_prepare_data() only rejects EMAC and
PMAC sources when __ethtool_dev_mm_supported() is false. That request now
returns no RMON data.

Could the commit message describe this change?

The comment also says the stats are left "at zero". However,
stats_prepare_data() does this before calling the driver:

net/ethtool/stats.c:stats_prepare_data() {
    ...
	memset(&data->stats, 0xff, sizeof(data->stats));
    ...
}

So the pMAC counters stay ETHTOOL_STAT_NOT_SET and are left out of the
reply. They are not reported as zero. Should the comment say that?

Also, the core calls get_rmon_stats() once with the requested source and
does not aggregate eMAC and pMAC by itself. ethtool_aggregate_rmon_stats()
is an opt-in helper. Without the early return, a pMAC request would have
returned a copy of the eMAC counters rather than a double-counted
aggregate.

[Severity: Medium]
With .get_mm implemented, __ethtool_dev_mm_supported() is true on non-SR1
ICSSG, so ETHTOOL_MAC_STATS_SRC_EMAC is now accepted for the RMON group.
Only PMAC returns early here, so SRC_AGGREGATE and SRC_EMAC both get the
same MIIG counters.

When an MM layer is supported, the uAPI in include/uapi/linux/ethtool.h
defines the two differently:

 * @ETHTOOL_MAC_STATS_SRC_AGGREGATE:
 *	if device supports a MAC merge layer, this retrieves the aggregate
 *	statistics of the eMAC and pMAC. ...
 * @ETHTOOL_MAC_STATS_SRC_EMAC:
 *	if device supports a MM layer, this retrieves the eMAC statistics.

Can both sources be correct while preemptible traffic is flowing?

If the MIIG counters are port-wide, SRC_EMAC over-reports. The MIIG block
has an rx_smd_frags counter, which suggests it sees preemptible traffic.
If they are eMAC-only, as the new comment says, SRC_AGGREGATE
under-reports.

The am65-cpsw driver from the same vendor has the same limitation. Its
am65_cpsw_get_eth_mac_stats() reports only for the aggregate source:

	if (s->src != ETHTOOL_MAC_STATS_SRC_AGGREGATE)
		return;

Would that approach work here, unless the hardware can provide the split?

> +
>  	*ranges = emac_rmon_ranges;
>  
>  	rmon_stats->undersize_pkts = emac_get_stat_by_name(emac, "rx_bucket1_frames") -
> @@ -294,6 +304,134 @@ static int emac_set_per_queue_coalesce(struct net_device *ndev, u32 queue,

[ ... ]

> +static int emac_set_mm(struct net_device *ndev, struct ethtool_mm_cfg *cfg,
> +		       struct netlink_ext_ack *extack)
> +{

[ ... ]

> +	/*
> +	 * ethtool_mm_frag_size_min_to_add() validates that tx_min_frag_size
> +	 * is one of the four IEEE 802.3 valid values (60, 124, 188, 252 bytes).
> +	 * The firmware DRAM register PRE_EMPTION_ADD_FRAG_SIZE_LOCAL expects a
> +	 * byte count including FCS, not the 0..3 addFragSize encoding, so
> +	 * add_frag_size is used here only for input validation and not stored.
> +	 */
> +	err = ethtool_mm_frag_size_min_to_add(cfg->tx_min_frag_size,
> +					      &add_frag_size, extack);
> +	if (err)
> +		return err;
> +
> +	mutex_lock(&iet->fpe_lock);
> +	iet->verify_time_ms = cfg->verify_time;
> +	iet->tx_min_frag_size = cfg->tx_min_frag_size;

[Severity: Medium]
If icssg_config_ietfpe() fails, the four fields written here stay
changed while set_mm returns an error. That covers firmware command
failures as well as verify failures. Examples are
icssg_set_port_state() timing out with -ETIMEDOUT, or
PRE_EMPTION_ACTIVE_TX not reading back 1 and giving -EIO. The fallback
path in icssg_config_ietfpe() then clears fpe_active and turns
preemption off in the firmware.

emac_get_mm() then reports the new tx_enabled, verify_enabled,
verify_time and tx_min_frag_size as if they were in effect. No
ETHTOOL_MSG_MM_NTF is sent, because the request failed.

A retry is the bigger problem. ethnl_set_mm() first reads the current
state through get_mm, and only calls the driver if something differs:

	if (!mod)
		return 0;

Suppose the user repeats the same ethtool --set-mm command, say after a
transient firmware error or after enabling MM on the partner. The
command succeeds without ever reaching emac_set_mm(). FPE stays
inactive until the user turns tx-enabled off and on again.

Should emac_set_mm() restore the previous values before returning an
error? If verify failures end up returning 0 instead, would the
firmware command failures still need that rollback?

[Severity: Medium]
Is PRE_EMPTION_ADD_FRAG_SIZE_LOCAL the right register for the TX minimum
fragment size?

icssg_config_ietfpe() writes only this register:

	writew(iet->tx_min_frag_size + ETH_FCS_LEN,
	       config + PRE_EMPTION_ADD_FRAG_SIZE_LOCAL);

icssg_switch_map.h describes the two registers like this:

/* Non Final Fragment Size supported by Link Partner */
#define PRE_EMPTION_ADD_FRAG_SIZE_REMOTE                   0x05A4

/* Non Final Fragment Size supported by Firmware */
#define PRE_EMPTION_ADD_FRAG_SIZE_LOCAL                    0x05A6

The ethtool tx_min_frag_size is the minimum size of non-final fragments
this port sends. It normally reflects the link partner's addFragSize,
which matches the REMOTE description. The driver never writes REMOTE.

Suppose the firmware sizes the fragments it sends from REMOTE, or from
the larger of the two. Then would ethtool --set-mm tx-min-frag-size have
no effect on TX, while get_mm() reports a value that isn't applied?

A partner that needs 124, 188 or 252 byte fragments could then receive
smaller ones and count assembly errors.

Before this patch tx_min_frag_size was always ETH_ZLEN, so users could
not see which register was used. Could someone with the ICSSG firmware
documentation confirm which register controls TX fragmentation?

> +	iet->fpe_enabled = cfg->tx_enabled;
> +	iet->mac_verify_configure = cfg->verify_enabled;
> +	/* If FPE is active and being re-enabled, disable first so the firmware
> +	 * processes a clean enable with the updated settings. Without this, a
> +	 * repeated PREMPT_TX_ENABLE may be ignored and the verify handshake
> +	 * would time out, tearing down working FPE.
> +	 */
> +	if (iet->fpe_active && cfg->tx_enabled)
> +		icssg_config_ietfpe(ndev, false);

[Severity: Medium]
This is the first place that sets iet->fpe_enabled to true, and per the
commit message it stays true when verification fails. Was the mqprio
offload path checked for that state?

Take fpe_enabled true and fpe_active false, for example after
verify-enabled on against a partner without MAC Merge support. Then
emac_tc_setup_mqprio() calls icssg_iet_change_preemptible_tcs(), and
both early returns there are skipped:

	if (!iet->fpe_enabled && !iet->preemptible_tcs) {
	...
	if (iet->fpe_active) {
	...
	ret = icssg_config_ietfpe(emac->ndev, iet->fpe_enabled);

So adding any offloaded mqprio qdisc, even one with no preemptible TCs,
re-runs the verify handshake under rtnl against the same partner. When
it fails again, emac_tc_setup_mqprio() clears preemptible_tcs, calls
netdev_reset_tc() and returns the error. The qdisc can't be created at
all.

Removing an offloaded mqprio (num_tc == 0) takes the same path and
tries to enable FPE during teardown.

Before this patch fpe_enabled was never set, so none of this could be
reached. am65_cpsw_setup_mqprio() and enetc_setup_tc_mqprio() don't fail
mqprio setup when MAC Merge verification doesn't succeed.

Should a verify failure be able to fail the mqprio offload? Or should
icssg_iet_change_preemptible_tcs() only update the preempt mask here,
and leave FPE activation to set_mm and link-up?

[Severity: Low]
The return value of the disable call is dropped. If
icssg_set_port_state() times out on ICSSG_EMAC_PORT_PREMPT_TX_DISABLE,
the firmware never acknowledged the R30 command:

	ret = read_poll_timeout(emac_r30_is_done, done, done == 1,
				1000, 10000, false, emac);

emac_set_mm() still goes on to call icssg_config_ietfpe(ndev, true).
That sends PREMPT_TX_ENABLE while the disable may still be pending in
the firmware. With verify enabled, it can then wait in
icssg_iet_verify_wait() for up to 3 * verify_time_ms with rtnl and
fpe_lock held.

If the enable also fails, the error is logged and reported as a MAC
Merge verification failure, and verify_status can end up FAILED. The
real cause was the firmware not completing the disable.

Should emac_set_mm() check the result of the disable step and return
it without attempting the enable?

[Severity: Medium]
This guard treats fpe_active as meaning "the firmware last received
PREMPT_TX_ENABLE without a DISABLE". Can those two differ after a link
flap?

On link-down, emac_mac_link_down() sends only ICSSG_EMAC_PORT_DISABLE.
icssg_qos_link_state_update() then clears the DRAM bytes and the flag,
but never sends ICSSG_EMAC_PORT_PREMPT_TX_DISABLE:

		writeb(0, config + PRE_EMPTION_ENABLE_TX);
		writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
		iet->fpe_active = false;

On link-up the call chain is:

emac_mac_link_up()
  icssg_qos_link_state_update()
    icssg_iet_change_preemptible_tcs()
      icssg_config_ietfpe(emac->ndev, iet->fpe_enabled)

At that point fpe_active is false and fpe_enabled is true. A second
PREMPT_TX_ENABLE goes out with no disable before it.

If ICSSG_EMAC_PORT_DISABLE doesn't reset the firmware's preempt TX state,
this is the failure the comment describes. Verify would time out, the
code would jump to disable_tx, and FPE would stay inactive after every
link flap while fpe_enabled is still true. Is that possible here?

> +	err = icssg_config_ietfpe(ndev, cfg->tx_enabled);

[Severity: Medium]
What does get_mm report if this runs while the link is down?

icssg_config_ietfpe() returns 0 before it touches verify_status:

	if (!READ_ONCE(emac->link)) {
		netdev_dbg(ndev, "cannot change IET/FPE state when interface is down\n");
		return 0;
	}

By then mac_verify_configure has already been updated above.
emac_get_mm() then reports the new verify_enabled next to the old
verify_status.

For example, after probe icssg_qos_init() sets verify_status to
ICSSG_IETFPE_STATE_DISABLED and the link is down. Running
ethtool --set-mm ethX verify-enabled on tx-enabled on returns 0. Then
ethtool --show-mm shows verify-enabled on with verify-status DISABLED.

The reverse case also happens. If the link goes down while verify is
configured, icssg_qos_link_state_update() sets INITIAL. If verify is then
turned off with the link still down, get_mm reports verify_enabled false
with verify_status INITIAL.

The link-down handler sets the status from mac_verify_configure:

		iet->verify_status = iet->mac_verify_configure ?
			ICSSG_IETFPE_STATE_INITIAL : ICSSG_IETFPE_STATE_DISABLED;

Should the link-down path in emac_set_mm() or icssg_config_ietfpe() do
the same, so the two paths agree? Right now the state only corrects
itself at the next link-up.

[Severity: Medium]
Is the READ_ONCE(emac->link) check in icssg_config_ietfpe() enough to
serialize this against phylink link transitions?

emac_mac_link_down() and emac_mac_link_up() run from phylink_resolve().
They hold phy->lock and pl->state_mutex, but neither rtnl nor fpe_lock.
They update emac->link and send port commands before
icssg_qos_link_state_update() takes fpe_lock.

For link-down:

emac_set_mm()                       phylink_resolve()
  mutex_lock(&iet->fpe_lock)
  icssg_config_ietfpe()
    READ_ONCE(emac->link) == 1
                                      emac_mac_link_down()
                                        WRITE_ONCE(emac->link, 0)
                                        icssg_set_port_state(ICSSG_EMAC_PORT_DISABLE)
                                        icssg_qos_link_state_update()
                                          waits on fpe_lock
    icssg_set_port_state(PREMPT_TX_ENABLE)
    icssg_iet_verify_wait()
      polls up to 3 * verify_time_ms

In this case set_mm sends PREMPT_TX_ENABLE to a disabled port and
returns -ETIMEDOUT or -EIO to userspace. Meanwhile the rest of link-down
processing waits on fpe_lock for up to about 384 ms. That includes
netif_tx_stop_all_queues() and prueth_cleanup_tx_ts().

For link-up, emac_mac_link_up() sets link = 1 before
icssg_config_set_speed() and ICSSG_EMAC_PORT_FORWARD. set_mm can send
PREMPT_TX_ENABLE inside that window. If PRE_EMPTION_ACTIVE_TX then reads
1, fpe_active becomes true. The later icssg_iet_change_preemptible_tcs()
only reprograms the queue mask and does not send ENABLE again after
FORWARD.

The v11 changelog says the phydev->lock in emac_set_mm() is no longer
needed after the phylink migration. But phylink_resolve() in this tree
still takes it around mac_link_up/down:

	if (phy)
		mutex_lock(&phy->lock);
	mutex_lock(&pl->state_mutex);

So the removed lock was what serialized set_mm against these callbacks,
in the same phy->lock then fpe_lock order. What serializes them now?

> +	mutex_unlock(&iet->fpe_lock);

[Severity: Medium]
The whole verify handshake runs synchronously here while rtnl and
fpe_lock are held. icssg_iet_verify_wait() does:

	delay_us = iet->verify_time_ms * 1000;
	timeout_us = delay_us * ICSSG_IET_VERIFY_ATTEMPTS;

	ret = readb_poll_timeout(config + PRE_EMPTION_VERIFY_STATUS,

With a 128 ms verify_time this can sleep for up to 384 ms. The new
disable-before-enable step adds another firmware command round trip
under the same locks.

The earlier patch "net: ti: icssg-prueth: Migrate from phylib to
phylink" justifies the synchronous design. It says mac_link_up "runs
under phylink->state_mutex, not phydev->lock, so the verify handshake
does not block PHY management".

In this tree, phylink_resolve() takes phy->lock before state_mutex and
before it calls mac_link_up/down. Those callbacks then wait on fpe_lock
in icssg_qos_link_state_update().

Suppose set_mm is sleeping in the verify poll because the partner doesn't
answer. Wouldn't phylink_resolve() then hold phydev->lock while it waits
for fpe_lock, stalling the PHY state machine? Every other rtnl user would
be waiting as well.

emac_get_mm() also runs under rtnl and takes fpe_lock. Can userspace ever
see ETHTOOL_MM_VERIFY_STATUS_VERIFYING?

> +
> +	return err;
> +}

[Severity: Medium]
Should a failed verify handshake make set_mm return an error?

When the link is up and the partner doesn't answer or rejects verify,
icssg_iet_verify_wait() sets verify_status to ICSSG_IETFPE_STATE_FAILED
and returns -ETIMEDOUT or -EIO. icssg_config_ietfpe() clears fpe_active
and passes the error up, and emac_set_mm() returns it to userspace.

The commit message says fpe_enabled is the administrative state, and
that fpe_active and verify_status carry the operational result. That
matches Documentation/networking/ethtool-netlink.rst, where
ETHTOOL_A_MM_TX_ENABLED is the administrative setting and
ETHTOOL_A_MM_TX_ACTIVE can stay false when verification fails. But the
request itself still fails here.

In the core, ethnl_set_mm() ends with:

	ret = dev->ethtool_ops->set_mm(dev, &cfg, extack);
	return ret < 0 ? ret : 1;

So ethnl_default_set_doit() takes its error path and never sends
ETHTOOL_MSG_MM_NTF. The driver has still changed tx_enabled,
verify_enabled, verify_time and tx_min_frag_size. Listeners therefore
no longer match what get_mm reports.

am65_cpsw_set_mm() and ethtool_mmsv_set_mm() return 0 in this case and
let get_mm report verify-status FAILED with tx-active off. The
manual_failed_verification() case in the ethtool_mm.sh selftest sets up
exactly this situation. On ICSSG, the --set-mm step there would report
an error.

Could emac_set_mm() return 0 once the configuration is accepted, and
leave the verify result to get_mm?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216160344.166468-1-m-malladi%40ti.com
