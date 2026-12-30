Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628794;
	b=TJGZ1brGh1aoomBKvdkvjHDN2I7kYQUVUkTaqxolCT7Rh32/gs1+AHxYlnVT5VeCVzSa
	 FQZg3X9Lz6lvcGgTjrGU/V8qai2U41cY+fnvvujYv91vdtDOHpYVtPc4mf4uzXO6LJ74v
	 88Q/uVjqV/qUURSKJBC5jNyA+CUjOyk7RD3DaLp+pcY6fho1OLcAVY7kF1XYivswp4mu/
	 GeeR1ZLluPL26MVdT3HjgrM7K4L1GXECqCkcyM5rFjaDhN+zHCRzwDMobXs7+QFYANfGI
	 ibJ0c90//BcBoICCHe6B0n/oph8NWx8L6VBDsICA7SRJb/c8K3w5PGhhrwCrNJ1Cmgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628794;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+7oEtwKrMjCOYA9WJchUssEpe0SWPnggdyvgunaZD+8=;
	b=l9bbYGamTYjBvs5DoFG/REtY2FuKETsnvZVjM4t3WbCNwom94Lx0o6mf7f31MxaMHM8e
	 fprWj4I/klDOrGo1qURBW4HYraP50Tni383915xRIF3M06794MWeH+6aRdTrXpwanu0zq
	 To/EA5Y25P6V1c6PR/rAlX9UJllwlT3+kcfeqO6b/wfim1R5rvBFU2bRmIoSoQOx+9xUa
	 yDoracuidRiuf6Zf32oBmKcBPqukEMiKJ1qpSl5zpUj48blPLeHgRyeFKVC0HMx396GvZ
	 S+jAghCR4wuQrSGoEPxXNua8C5iPHzuT81q389M2L6Mx1ovsjAZS+IG4nbCo5QvJ7/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/CUxoWm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08083606A31F;
	Wed, 30 Dec 2026 11:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/CUxoWm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20A161F000D9;
	Wed, 30 Dec 2026 11:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798628793;
	bh=+7oEtwKrMjCOYA9WJchUssEpe0SWPnggdyvgunaZD+8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h/CUxoWmV5XPqmc4Cg/EZpgCVM0bkD0fqXlr1AifBTGdHZzM0Lbx7bCAHxX8OWqub
	 LlYs1ZOz2vhY+AZkOFxbZFwU60LR7Ui+ixXA8bM753/1PmWSqF4HBbD4IoFYJPy7or
	 zH4J2sUZEK12d3X5nkdrjHVFKWeX0WLLagZskdn/2vlC4yXr9AL77f4PO9Q9hx/DrM
	 zeLUDK7cQwlbPM61rHAZVFvfaX5JxLV5eAkaXggcK01igD7iccBJXe7vfS3B4ayTKb
	 CkVyLFRlgg/KLsYyZlh5Haf+LNgd8Wn3t9Gh3e8FK69koQWkbBK+itDLtyxJB4FXkP
	 bWgFegkgyWXWg==
Subject:
 Re: [PATCH net v3] net: dsa: b53: enable assisted learning on the CPU port
From: netdev-bot+sashiko@kernel.org
To: kudzo51@gmail.com
Cc: netdev@vger.kernel.org, f.fainelli@gmail.com,
 florian.fainelli@broadcom.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux@armlinux.org.uk, linux-kernel@vger.kernel.org
Date: Wed, 30 Dec 2026 11:06:32 +0000
Message-ID: <179862879263.2435140.7388729602025454213@kernel.org>
In-Reply-To: <20261229110632.660606-1-kudzo51@gmail.com>
References: <20261229110632.660606-1-kudzo51@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 2 (1) · Medium: 4 (4) · Low: 1 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] b53 and bcm_sf2 do not isolate FDBs between bridges, so the new
  static CPU-port entries apply to every bridge on the switch that uses…
- [High] The stale-entry bug remains when the station moves from a b53
  LAN port to a user port of another DSA switch tree in the same bridge.
- [Medium] The exclusion for switches without Broadcom tags exists only
  in b53_setup(), which bcm_sf2 never calls.
- [Medium] b53_setup() turns assisted learning off for the BCM5325 and
  BCM5365 because their CPU port "should" learn by itself.
- [Medium] A peer behind a foreign bridge port can now fill the switch
  address table by using many source MACs.
- [Medium] The fix does not cover 802.1Q-tagged traffic through a VLAN-
  unaware bridge.
- [Low] The new comment in b53_setup() says the BCM5325 and the BCM5365
  cannot turn learning off, but the driver treats only the BCM5325 that…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  makes a use-after-free in DSA core much easier to reach on b53 and…
- [Medium] This problem wasn't introduced by this patch, but
  bcm_sf2_sw_resume() resets the switch and does not write back the host…
- [Medium] This problem wasn't introduced by this patch, but if the ARL
  operation times out while DSA removes a CPU-port entry, the static…
- [Medium] This problem wasn't introduced by this patch, but two
  administrator commands break the pairing of add and delete events for…
- [Medium] This problem wasn't introduced by this patch, but
  b53_arl_rw_op() ignores the result of the register write that starts…
- [Low] This problem wasn't introduced by this patch, but the new BCM5365
  exclusion relies on is5365(), which always returns 0 without…
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/dsa/b53.rst still says that tagging is not…

--

net: dsa: b53: enable assisted learning on the CPU port

This patch sets assisted_learning_on_cpu_port for b53 and bcm_sf2, so that
DSA installs addresses learned on foreign bridge ports as static entries
towards the CPU port. The flag is cleared in b53_setup() for switches without
Broadcom tags and for the BCM5325 and BCM5365. The goal is to fix stale
address table entries when a station moves from a LAN port to a bridge port
outside the switch.

> So when a station moves from a LAN port to an interface of the same
> bridge that is outside the switch, for the switch it stays behind that
> port, as long as the link of the port stays up.

[Severity: High]
Does this fix cover a move to a user port of another DSA switch tree in the
same bridge? Such a port is also outside the switch, but the flag set in
b53_switch_alloc() seems to have no effect there.

__switchdev_handle_fdb_event_to_device() in net/switchdev/switchdev.c stops
at the DSA port that learned the address and never walks the bridge to reach
the other tree:

	if (check_cb(dev))
		return mod_cb(dev, orig_dev, event, info->ctx, fdb_info);

dsa_user_fdb_event() in net/dsa/user.c then drops the event before it looks at
the assisted learning flag:

	if (switchdev_fdb_is_dynamically_learned(fdb_info)) {
		if (dsa_port_offloads_bridge_port(dp, orig_dev))
			return 0;

The old b53 switch gets no CPU port entry, so it would keep sending frames for
the station to the port it left until the entry ages out.

bcm47094-asus-rt-ac88u.dts has this layout, with lan5 to lan8 on an RTL8365MB
in tree 1 and the b53 SRAB switch in tree 0.

A flag in b53 can't close this gap. Should it be handled in the switchdev or
DSA core, or should the commit message exclude this case?

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index 686d5eaf0bbee..3c01f271c6495 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1406,6 +1406,15 @@ static int b53_setup(struct dsa_switch *ds)
>  	 */
>  	ds->untag_bridge_pvid = dev->tag_protocol == DSA_TAG_PROTO_NONE;
>  
> +	/* Without tags, the conduit or a VLAN interface on it is a port of the
> +	 * bridge, which learns the stations behind the user ports there. Do
> +	 * not let DSA point them to the CPU port. The BCM5325 and the BCM5365
> +	 * cannot turn learning off, so their CPU port should not need this.

[Severity: Low]
Is this comment in b53_setup() correct for the BCM5365? The rest of
drivers/net/dsa/b53/b53_common.c treats only the BCM5325 as unable to turn
learning off.

b53_port_set_learning() still writes B53_DIS_LEARNING on a BCM5365 when
b53_setup_port() asks for learning to be disabled:

	if (is5325(dev))
		return;

b53_br_flags_pre() also still accepts BR_LEARNING on that chip:

	if (!is5325(dev))
		mask |= BR_LEARNING;

The notes defer this to a separate patch, but until then the comment and the
driver contradict each other. Could the two be made consistent?

> +	 */
> +	if (dev->tag_protocol == DSA_TAG_PROTO_NONE || is5325(dev) ||
> +	    is5365(dev))
> +		ds->assisted_learning_on_cpu_port = false;

[Severity: Medium]
What clears the flag for a bcm_sf2 switch that ends up without Broadcom tags?
This check is only in b53_setup(), and bcm_sf2 uses its own setup callback:

drivers/net/dsa/bcm_sf2.c:bcm_sf2_ops {
	.get_tag_protocol	= b53_get_tag_protocol,
	.setup			= bcm_sf2_sw_setup,

bcm_sf2_sw_setup() never tests tag_protocol, but b53_get_tag_protocol() can
select no tags for bcm_sf2 as well:

	if (!b53_can_enable_brcm_tags(ds, port, mprot)) {
		dev->tag_protocol = DSA_TAG_PROTO_NONE;
		goto out;
	}

This happens when the CPU port is not 5, 7 or 8, or when the conduit already
uses BRCM or BRCM_PREPEND tags. The flag from b53_switch_alloc() then stays
set, and DSA would point LAN stations learned on the conduit or its VLAN
interface to the CPU port.

The notes say the bcm_sf2 CPU port gets Broadcom tags, and I found no in-tree
board that hits this, but the code does not guarantee it. Would clearing the
flag where the tag protocol is chosen cover both drivers?

[Severity: Medium]
Can the BCM5325 and BCM5365 really rely on their CPU port learning by itself?
b53_setup() turns assisted learning off for them on that assumption, which the
commit message says is untested.

The commit message also reports that a BCM4908 with learning enabled on the
CPU port still flooded frames for a station behind it.

These two chips use tags, since b53_get_tag_protocol() selects
DSA_TAG_PROTO_BRCM_LEGACY_FCS for them. brcm_leg_fcs_tag_xmit() in
net/dsa/tag_brcm.c sends every CPU frame as egress-directed:

	brcm_tag[2] = BRCM_LEG_EGRESS | BRCM_LEG_LEN_HI(fcs_len);

If the hardware does not learn from such frames, would the stale entry after a
move from a LAN port to Wi-Fi, and the flooding, both remain on these chips?

b53_fdb_add() has no restriction for them, so could the flag stay set there
until this is tested?

[Severity: Low]
This is a pre-existing issue, but the new BCM5365 exclusion in b53_setup()
depends on is5365() in drivers/net/dsa/b53/b53_priv.h, which always returns 0
without CONFIG_BCM47XX:

#ifdef CONFIG_BCM47XX
	return dev->chip_id == BCM5365_DEVICE_ID;
#else
	return 0;
#endif

b53_switch_detect() can still set chip_id to BCM5365_DEVICE_ID on such a
kernel. Wouldn't the flag then stay set, contrary to the comment?

Other BCM5365 handling is compiled out in that configuration too, so this may
have no separate effect.

[Severity: Low]
This is a pre-existing issue, but Documentation/networking/dsa/b53.rst no
longer matches the tag selection that this check in b53_setup() depends on.
The section "Configuration without tagging support" says:

	Older models (5325, 5365) support a different tag format that is not supported
	yet. 539x and 531x5 require managed mode and some special handling, which is
	also not yet supported. The tagging support is disabled in these cases and the
	switch need a different configuration.

b53_get_tag_protocol() now selects DSA_TAG_PROTO_BRCM_LEGACY_FCS for the
BCM5325 and BCM5365, and falls through to DSA_TAG_PROTO_BRCM for 539x and
531x5, unless b53_can_enable_brcm_tags() fails.

Tag use now also decides whether assisted learning is active. Could the
document be updated?

> +
>  	/* The switch does not tell us the original VLAN for untagged
>  	 * packets, so keep the CPU port always tagged.
>  	 */
> @@ -3479,6 +3488,9 @@ struct b53_device *b53_switch_alloc(struct device *base,
>  	 */
>  	ds->vlan_filtering_is_global = true;
>  
> +	/* b53_setup_port() turns learning off on the CPU port */
> +	ds->assisted_learning_on_cpu_port = true;

[Severity: High]
Can setting this flag in b53_switch_alloc() let one bridge blackhole a LAN
station in another bridge on the same switch?

b53 and bcm_sf2 do not set fdb_isolation, so dsa_port_bridge_host_fdb_add() in
net/dsa/port.c sets db.bridge.num to 0. b53_fdb_add() then ignores its db
argument, and b53_arl_op() matches an existing entry by MAC and VID only
before rewriting it:

	if (!is_multicast_ether_addr(addr)) {
		ent.port = port;
		ent.is_valid = is_valid;
	...
	ent.vid = vid;
	ent.is_static = true;

Suppose br0 has a switch port and a foreign port such as guest Wi-Fi, and br1
has lan2 and lan3, with both bridges using the same VID:

  MAC M is learned by the switch on lan2 in br1
  MAC M is then learned (or spoofed) on the foreign port of br0
    dsa_user_fdb_event()
      dsa_port_bridge_host_fdb_add()
        b53_fdb_add()
          b53_arl_op() rewrites {M, vid} to a static CPU port entry
  lan3 sends unicast to M, and the switch forwards it to the CPU

The bridge then refuses to send the frame back to lan2, because source and
destination share a hwdom in nbp_switchdev_allowed_egress():

	return !test_bit(p->hwdom, &cb->fwd_hwdoms) &&
		(!skb->offload_fwd_mark || cb->src_hwdom != p->hwdom);

VLAN-unaware bridges all use VID 0, so they would always share the key.

The shared table is older than this patch, but dynamically learned foreign
addresses did not reach it before. How long the fault lasts depends on whether
the hardware relearns over a static entry, which the tree does not document.

[Severity: Medium]
With this flag set, can a peer behind a foreign bridge port fill the switch
address table by using many source MACs?

dsa_user_fdb_event() used to return early for these addresses on b53 and
bcm_sf2. Now b53_arl_op() writes each one as a static entry that the switch
does not age out. LAN stations that hash to a full bucket could not be
learned, so their unicast would be flooded.

When a bucket is full, b53_arl_op() returns -ENOSPC for the add, and
dsa_user_switchdev_event_work() in net/dsa/user.c logs it without rate
limiting, once per user port in the bridge:

	dev_err(ds->dev,
		"port %d failed to add %pM vid %d to fdb: %d\n",
		dp->index, addr, vid, err);

The later delete finds no tracked entry, fails with -ENOENT and is logged as
well.

The state recovers when the bridge ages the entries, and fdb_max_learned can
limit this, but it is off by default. The notes mention the -ENOSPC message
for the BCM63xx only. Should the messages be rate limited, or the number of
these entries be bounded?

[Severity: Medium]
Does assisted learning help for 802.1Q-tagged traffic through a VLAN-unaware
bridge?

Without VLAN filtering, br_handle_frame_finish() in net/bridge/br_input.c uses
VID 0 for the station, so DSA programs {MAC, vid 0} towards the CPU port:

	vid = vlan ? vlan->vid : 0;

The switch appears to keep the VID from the wire in its lookup key, because
dev->vlan_enabled is true from b53_switch_alloc() onwards and
b53_enable_vlan() sets:

	vc0 |= VC0_VLAN_EN | VC0_VID_CHK_EN | VC0_VID_HASH_VID;

b53_arl_read() compares the VID as well, so the old {MAC, wire VID} entry for
the LAN port would not be replaced:

	if (dev->vlan_enabled && ent->vid != vid)
		continue;

Would tagged frames then keep going to the old port until that entry ages out?
The hardware lookup behaviour is inferred from the register comments, not
measured. Was the move tested with tagged frames?

[Severity: High]
This isn't a bug introduced by this patch, but setting the flag in
b53_switch_alloc() makes a use-after-free of the foreign net_device in
net/dsa/user.c much easier to reach on b53 and bcm_sf2.

dsa_user_fdb_event() stores the device in the work item without taking a
reference:

	switchdev_work->orig_dev = orig_dev;

Can the following happen when a TAP or Wi-Fi interface is removed while an add
is still queued?

  address learned on the foreign port
    dsa_user_fdb_event() queues work with orig_dev
  foreign interface is unregistered
    del_nbp() deletes its entries, but does not wait for the DSA workqueue
    net_device is freed
  queued add runs
    dsa_user_switchdev_event_work()
      dsa_fdb_offload_notify() passes orig_dev to the notifier chain
        br_switchdev_event()
          p = br_port_get_rtnl_rcu(dev);   <- reads the freed net_device

The DSA workqueue is ordered and each address table operation does register
I/O and may sleep, so a peer sending many source addresses could build the
backlog this needs.

The missing reference dates from commit 93c798230af5. Before this patch, b53
and bcm_sf2 reached this path only for static or local foreign entries.

Could dsa_user_fdb_event() hold a tracked reference on orig_dev until the work
finishes?

[Severity: Medium]
This is a pre-existing issue, but what removes a CPU port entry when its
delete times out in b53_arl_op()? The timeout returns before the static entry
is cleared:

	ret = b53_arl_rw_op(dev, 1);
	if (ret)
		return ret;

dsa_port_do_fdb_del() in net/dsa/switch.c then keeps its software entry:

	if (err) {
		refcount_set(&a->refcount, 1);
		goto out;
	}

dsa_user_switchdev_event_work() only logs the error and nothing retries. Later
add and delete pairs move the refcount between 1 and higher values, so the
hardware entry would never be removed.

With the flag set, this can now also affect a station that has moved back to a
LAN port.

[Severity: Medium]
This is a pre-existing issue, but with the flag set in b53_switch_alloc(), two
administrator commands on an address already learned on a foreign port can now
leave a static CPU port entry behind on b53 and bcm_sf2.

The first one sends a second add without a delete:

	bridge fdb replace <mac> dev wlan0 master static

fdb_add_entry() in net/bridge/br_fdb.c changes the learned entry in place and
notifies again, so dsa_port_do_fdb_add() in net/dsa/switch.c takes references
that no delete returns.

The second one suppresses all later events, including the delete:

	bridge fdb replace <mac> dev wlan0 master dynamic

This is due to the early return in br_switchdev_fdb_notify() in
net/bridge/br_switchdev.c:

	if (test_bit(BR_FDB_ADDED_BY_USER, &fdb->flags) &&
	    !test_bit(BR_FDB_STATIC, &fdb->flags) &&
	    !test_bit(BR_FDB_ADDED_BY_EXT_LEARN, &fdb->flags))
		return;

In both cases, doesn't the switch entry outlive the bridge entry? This would
need a fix in the bridge or DSA core, not in b53.

[Severity: Medium]
This is a pre-existing issue, but are the assisted learning entries restored
after resume on bcm_sf2?

bcm_sf2_sw_resume() in drivers/net/dsa/bcm_sf2.c resets the switch and runs
setup again:

	ret = bcm_sf2_sw_rst(priv);
	...
	ds->ops->setup(ds);

Nothing there writes back the host entries that DSA still tracks in
cpu_dp->fdbs. A later add for the same address only increments the refcount in
dsa_port_do_fdb_add() and skips the hardware write.

If the reset clears the address table, which I inferred and did not find
documented, the switch would flood frames for those stations again. This patch
adds more entries of that kind.

[Severity: Medium]
This is a pre-existing issue, but can b53_arl_rw_op() in
drivers/net/dsa/b53/b53_common.c report success for an operation that never
started? The result of the write that starts it is ignored:

	b53_write8(dev, B53_ARLIO_PAGE, B53_ARLTBL_RW_CTRL, reg);

	return b53_arl_op_wait(dev);

b53_spi_write8(), for example, can return an error before the write reaches
the switch. If the next status read succeeds with ARLTBL_START_DONE clear,
b53_arl_op_wait() returns 0.

On a delete, b53_fdb_del() passes that success on and dsa_port_do_fdb_del()
frees its record, while the static CPU port entry stays in the switch.

Assisted learning uses this path for roaming stations. Could the return value
of b53_write8() be checked here?

> +
>  	mutex_init(&dev->reg_mutex);
>  	mutex_init(&dev->stats_mutex);
>  	mutex_init(&dev->arl_mutex);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229110632.660606-1-kudzo51%40gmail.com
