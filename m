Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798589901;
	b=VF3kqD56hVex0h4J2XK6DNh8wf7HcAVXJJjIDMJL8c3noJIiYlSvsGGSPd+BvlNqsj1A
	 hsCEa3Fa01Smc+QqLfghmt6I3C4MdqjXtg87gCWqLaU6dnD3lYz1g1ORAPLV5QzS59VY5
	 pHyLLEA+MoWiIpTTc2whaoFql/VYBQd123XcBya2KqgYyr54OUBOlNcFU7dQsTDOB3jFU
	 ynsYqXmtQfbB94DgNovq7ZwkwbmrfFtNBHBZ/WGKSwE9EyVEYuTQoShh/u87L2/nE0wBF
	 y92SP21uqatsNv3sgyRjAvOzkIofpjDeTkNP4hG4SzKmcSA/3Sl3lw0NGuSYtkSPHNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798589901;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UYLdV3wnWfIy7Nov7f55RYoladyW7+2T9zd62wHoxIA=;
	b=dWnM3hyLbVJwW2L7NzgEM+K4Lt2vy75/O94CRLoXXoAhvYutf+QjR3WnNOzuDwQa7tCG
	 bltKZ8+ascqrEM9yiuajqYXcG5wNt3DM7dVnySqNWt/Os3PYBUFCJOgNwKNhDKQfyOCnT
	 63iZDuVlFKtYIMI1K0Baom/MJ79F9J+SVIVGwt6nT28vQQfF/m7Gz8dJokev5Nm8mkHrG
	 Ip9mc0RuT8awm2eUvSa7BBM74vof08SnATiP02uywRJJ2nDVRqte0K/cO3VXM6n4NY4rw
	 dc1/yFMMPcmRUMn/5g5CaGEXUi9itNcA80E78oRzQJ30RDwQ3mfW/0Sjsmr6JgcntUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQx+4HDc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E54606A31F;
	Wed, 30 Dec 2026 00:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQx+4HDc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E983B1F000D9;
	Wed, 30 Dec 2026 00:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798589900;
	bh=UYLdV3wnWfIy7Nov7f55RYoladyW7+2T9zd62wHoxIA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fQx+4HDcz8/pqYsAfnu3uGnwg30bIGbyAxYz1ykGbdc7hALUPFHwqUXRVxASZQaZn
	 0xfIgTn+tu6h9fC3pVLFTINMn40P4rO+kpTSarsrXkFMPfAcJjRJ+Y4fNeAONWZ9wr
	 sTxRez+8tNKesHybfKtwKcFBj7DOM43+2chBqvlsrjjHt1chy0GgihNFLr+L9lZEf2
	 nLXB3WIPmdz2uNR4ZEeDXTma5RPIuNWNus7mMOQ1g6vYVEeLvJE3pCXofgQj7lqcTu
	 kr4ygbrWtqm7VyxAMWRfrkYfbN+s3584F7x447VGft55hYs2Qaa5TniRI6X73nIbWs
	 XkpwnTs7FB0Jw==
Subject:
 Re: [PATCH net v2] net: dsa: b53: enable assisted learning on the CPU port
From: netdev-bot+sashiko@kernel.org
To: kudzo51@gmail.com
Cc: netdev@vger.kernel.org, f.fainelli@gmail.com,
 florian.fainelli@broadcom.com, jonas.gorski@gmail.com, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, linux@armlinux.org.uk, linux-kernel@vger.kernel.org
Date: Wed, 30 Dec 2026 00:18:19 +0000
Message-ID: <179858989949.2435140.17098505543219046605@kernel.org>
In-Reply-To: <20261226201728.857489-1-kudzo51@gmail.com>
References: <20261226201728.857489-1-kudzo51@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 11 potential
issue(s) to consider.

Critical: 0 · High: 3 (2) · Medium: 7 (1) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

New issues:
- [High] b53 and bcm_sf2 enable assisted_learning_on_cpu_port without FDB
  isolation between bridges: neither sets ds->fdb_isolation, and…
- [High] The stale-entry problem this patch sets out to fix remains when
  a station moves from a b53/bcm_sf2 LAN port to a user port of another…
- [High] The lockless roaming path __fdb_update() can send
  SWITCHDEV_FDB_ADD_TO_DEVICE twice for one move, followed by only one…
- [Medium] Assisted learning installs a static ARL entry towards the CPU
  port for every address learned on a foreign interface, and the switch…
- [Medium] b53_switch_alloc() sets ds->assisted_learning_on_cpu_port =
  true for both b53 and bcm_sf2, but the opt-out for DSA_TAG_PROTO_NONE…
- [Medium] With assisted learning enabled, each dynamically learned
  foreign address takes one reference per bridged user port on a CPU-…
- [Medium] Setting assisted_learning_on_cpu_port lets an L2 peer on a
  foreign bridge port write static entries into the switch ARL by…
- [Medium] On the BCM5325, static ARL entries that this patch installs
  for roaming stations can survive a warm reboot or kexec with no…
- [Medium] After system suspend/resume, the static CPU-port entries this
  patch relies on are lost on bcm_sf2 and not restored.
- [Medium] The fix does not cover a station that sends 802.1Q-tagged
  frames across a VLAN-unaware bridge.
- [Low] The known limits of this change are described only below the
  '---' line, so they are lost when the patch is applied.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a failed
  bridge offload leaves queued FDB work behind while the port's bridge…
- [High] This problem wasn't introduced by this patch, but
  dsa_user_fdb_event() stores a raw orig_dev pointer in deferred work…
- [Medium] This problem wasn't introduced by this patch, but
  b53_arl_rw_op() ignores the result of the register write that starts…
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/dsa/b53.rst is out of date.

--

net: dsa: b53: enable assisted learning on the CPU port

This commit sets assisted_learning_on_cpu_port in b53_switch_alloc(), so that
DSA installs addresses learned on foreign bridge ports as static ARL entries
towards the CPU port on b53 and bcm_sf2. b53_setup() clears the flag again for
switches running without Broadcom tags. The goal is to fix stale LAN port
entries after a station roams to an interface outside the switch.

> Let DSA put the addresses that the bridge learns on such interfaces into
> the address table, as static entries towards the CPU port. DSA removes
> such an entry when the bridge sees the station on a LAN port again. This
> also stops the switch from flooding the frames for Wi-Fi clients to all
> LAN ports, which it did because it did not know their addresses.

[Severity: Low]
This isn't a runtime bug, but could the known limits be moved from the notes
below the --- line into the changelog, so they are kept when the patch is
applied?

The statement about flooding is unqualified, but on BCM63xx there is one ARL
bin per bucket. For a colliding address, b53_fdb_add() in
drivers/net/dsa/b53/b53_common.c returns -ENOSPC through b53_arl_op():

	return is_valid ? ret : 0;

DSA then logs an error and the switch keeps flooding.

The notes also say that up to 6.12 b53_fdb_add() returns -EOPNOTSUPP on the
BCM5325 and BCM5365, so DSA logs an error per bridged LAN port for each
foreign address event. Someone doing a stable backport from the two Fixes:
tags would not see that.

There is also a second error that the notes do not mention. When the add
failed, dsa_port_do_fdb_del() in net/dsa/switch.c finds no tracking entry and
returns -ENOENT, so dsa_user_switchdev_event_work() in net/dsa/user.c prints
"failed to delete ..." for each LAN port as well.

[ ... ]

> uses as well, and clear it in b53_setup() for a switch without Broadcom
> tags. In the bridge setup that Documentation/networking/dsa/b53.rst has
> for such a switch, a VLAN interface on the conduit is a port of the
> bridge, and the bridge learns the stations behind the LAN ports on it.

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but should
Documentation/networking/dsa/b53.rst be updated, now that assisted learning
depends on tagged versus untagged operation?

The section "Configuration without tagging support" says:

    Older models (5325, 5365) support a different tag format that is not
    supported yet. 539x and 531x5 require managed mode and some special
    handling, which is also not yet supported.

b53_get_tag_protocol() in drivers/net/dsa/b53/b53_common.c now selects
DSA_TAG_PROTO_BRCM_LEGACY_FCS for the 5325 and 5365, and DSA_TAG_PROTO_BRCM
for the 539x and 531x5 families. It returns DSA_TAG_PROTO_NONE only when
b53_can_enable_brcm_tags() fails.

[ ... ]

> diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
> index 686d5eaf0bbee..6b87ed81fdefc 100644
> --- a/drivers/net/dsa/b53/b53_common.c
> +++ b/drivers/net/dsa/b53/b53_common.c
> @@ -1406,6 +1406,13 @@ static int b53_setup(struct dsa_switch *ds)
>  	 */
>  	ds->untag_bridge_pvid = dev->tag_protocol == DSA_TAG_PROTO_NONE;
>  
> +	/* Without tags, the conduit or a VLAN interface on it is a port of the
> +	 * bridge, which learns the stations behind the user ports there. Do
> +	 * not let DSA point them to the CPU port.
> +	 */
> +	if (dev->tag_protocol == DSA_TAG_PROTO_NONE)
> +		ds->assisted_learning_on_cpu_port = false;
> +

[Severity: Medium]
Is this opt-out missing for bcm_sf2?

b53_switch_alloc() sets the flag for both drivers, but only b53_setup() clears
it. In drivers/net/dsa/bcm_sf2.c, bcm_sf2_ops pairs the shared tag selector
with its own setup callback:

	.setup			= bcm_sf2_sw_setup,

bcm_sf2_sw_setup() neither calls b53_setup() nor checks dev->tag_protocol for
this flag. b53_get_tag_protocol() can still choose no tags for bcm_sf2 when
b53_can_enable_brcm_tags() fails, for example with a CPU port that is not tag
capable or a conduit on a switch that uses Broadcom tags:

	dev->tag_protocol = DSA_TAG_PROTO_NONE;

In that case, would DSA point the stations behind the LAN ports to the CPU
port, which is what the comment above wants to avoid? The changelog says that
a switch without tags keeps the old behaviour.

The only in-tree bcm_sf2 device tree found, bcm4908.dtsi, uses port 8 and is
not affected, so no known board triggers this.

Would clearing the flag in b53_get_tag_protocol() cover both drivers?

>  	/* The switch does not tell us the original VLAN for untagged
>  	 * packets, so keep the CPU port always tagged.
>  	 */
> @@ -3479,6 +3486,9 @@ struct b53_device *b53_switch_alloc(struct device *base,
>  	 */
>  	ds->vlan_filtering_is_global = true;
>  
> +	/* The switch does not learn addresses from the frames the CPU sends */
> +	ds->assisted_learning_on_cpu_port = true;
> +

[Severity: High]
Can enabling this in b53_switch_alloc() let a station in one bridge affect
forwarding in another bridge on the same switch?

Neither b53 nor bcm_sf2 sets ds->fdb_isolation, so
dsa_port_bridge_host_fdb_add() in net/dsa/port.c uses:

	db.bridge.num = 0;

b53_fdb_add() ignores its db argument, and b53_arl_op() then writes a static
{MAC, VID} entry towards the CPU port. That entry applies to every bridge
using the same VID, and VLAN-unaware bridges all use VID 0.

Suppose a station was learned on a foreign interface of br1 and then moves to
a LAN port of br0:

  frame from another br0 LAN port
    -> hits the static entry, goes to the CPU
    -> br0 picks the correct LAN port as egress
    -> nbp_switchdev_allowed_egress() returns false, because
       offload_fwd_mark is set and both ports share the hwdom
    -> frame is dropped

Would this last until the entry in br1 ages out, 300 seconds by default, even
if br0 sees the station?

Could a client on a foreign interface of br1, such as guest Wi-Fi, also cause
this by using the MAC address of a host in br0, for as long as it keeps
sending?

This assumes that source learning does not replace a static ARL entry, which
was derived from the code and not tested on hardware.

[Severity: High]
Does the stale entry remain when the station moves from a b53 or bcm_sf2 LAN
port to a user port of another DSA switch tree in the same bridge? The
changelog describes a move "to an interface of the same bridge that is outside
the switch", and such a port is one.

For any DSA user device, __switchdev_handle_fdb_event_to_device() in
net/switchdev/switchdev.c returns right after calling the callback on that
device:

	if (check_cb(dev))
		return mod_cb(dev, orig_dev, event, info->ctx, fdb_info);

So the b53 tree is never told about the add on the other tree's port.

dsa_user_fdb_event() in net/dsa/user.c then discards both the delete for the
old port and the add for the new one, before it looks at
assisted_learning_on_cpu_port:

	if (dsa_port_offloads_bridge_port(dp, orig_dev))
		return 0;

Wouldn't the old dynamic ARL entry then keep sending traffic from the other
b53 LAN ports to the port the station left, until it ages out?

bcm47094-asus-rt-ac88u.dts describes such a system, with some LAN ports on an
rtl8365mb in tree 1 and the others on the b53 switch in tree 0.

Should this be handled in the switchdev/DSA event fan-out, or should the
changelog exclude this case?

[Severity: High]
Can a race in __fdb_update() in net/bridge/br_fdb.c leave the static entry
behind permanently?

br_handle_frame_finish() reaches this function under RCU only. If two CPUs
process frames from a station that just moved from lan1 to tap0:

  CPU0 __fdb_update()                 CPU1 __fdb_update()
    old_dst is lan1                     old_dst is lan1
    notify RTM_DELNEIGH                 notify RTM_DELNEIGH
    br_fdb_dst_write(tap0)              br_fdb_dst_write(tap0)
    notify RTM_NEWNEIGH                 notify RTM_NEWNEIGH

Both adds reach dsa_port_do_fdb_add() in net/dsa/switch.c, where the second
one only does:

	refcount_inc(&a->refcount);

Each user port then holds two references instead of one. When the station
returns to a LAN port or ages out, there is one delete per user port, so this
check in dsa_port_do_fdb_del() never sees zero:

	if (!refcount_dec_and_test(&a->refcount)) {

b53_fdb_del() is not called and the static entry does not age.

Would the other LAN ports then lose the station without a time limit, instead
of for five minutes? The changelog says that "DSA removes such an entry when
the bridge sees the station on a LAN port again".

The race is in existing bridge code, but before this patch these drivers
ignored dynamically learned foreign addresses. Do the notifications need to be
serialized in the bridge, or the add made idempotent in DSA?

[Severity: High]
This is a pre-existing issue, not introduced by this patch, but can a failed
bridge offload cause a NULL pointer dereference in dsa_port_bridge_host_fdb_add()
in net/dsa/port.c?

During FDB replay, dsa_user_fdb_event() may queue some work items and then
fail this allocation:

	switchdev_work = kzalloc_obj(*switchdev_work, GFP_ATOMIC);
	if (!switchdev_work)
		return -ENOMEM;

br_switchdev_port_offload() only calls nbp_switchdev_del() on the error, and
dsa_port_bridge_join() continues with:

	if (err)
		goto out_rollback_unbridge;

That label is after both switchdev_bridge_port_unoffload() and
dsa_flush_workqueue(), so the queued work is not flushed before
dsa_port_bridge_destroy() does:

	dp->bridge = NULL;

A work item that runs later evaluates this in dsa_port_bridge_host_fdb_add():

	.bridge = *dp->bridge,

Items that already ran would also leave CPU port FDB references that are never
dropped.

With this patch, every dynamically learned foreign address queues work during
replay on b53 and bcm_sf2, so the window is easier to reach.

[Severity: High]
This isn't a bug introduced by this patch, but can dsa_user_fdb_event() in
net/dsa/user.c lead to a use-after-free of orig_dev?

The pointer is stored for deferred work without a device reference:

	switchdev_work->orig_dev = orig_dev;

When orig_dev is a foreign bridge port, such as a Wi-Fi or TAP interface,
nothing flushes the DSA workqueue when it leaves the bridge and is
unregistered. If the add work runs after the net_device was freed:

  dsa_user_switchdev_event_work()
    dsa_fdb_offload_notify()
      call_switchdev_notifiers(SWITCHDEV_FDB_OFFLOADED, orig_dev, ...)
        br_switchdev_event()
          br_port_get_rtnl_rcu(dev)

the last step reads dev->priv_flags, and possibly dev->rx_handler_data, from
freed memory.

Before this patch, only entries configured on foreign ports could get here on
b53 and bcm_sf2. Now every dynamically learned foreign address can, for
example clients that associate just before a Wi-Fi interface is torn down.

[Severity: Medium]
What happens when a station moves back from Wi-Fi to a LAN port and sends only
unicast to LAN hosts that the switch already knows?

b53_arl_op() in drivers/net/dsa/b53/b53_common.c marks the CPU port entry as
static:

	ent.is_static = true;

b53_br_join() enables direct forwarding between the LAN ports and uses
EAP_MODE_BASIC, so these frames would be switched in hardware and not reach
the bridge. __fdb_update() in net/bridge/br_fdb.c sends the delete only when
the bridge receives a frame from the station on another port.

Would replies from other LAN ports then hit the static entry and be forwarded
to the old Wi-Fi or TAP interface, until a broadcast, flooded or CPU-bound
frame corrects it or the bridge entry ages out? Before this patch, the switch
relearned the returning station from any frame.

Similarly, can a client on a foreign interface that uses the MAC address of a
LAN host now override the hardware entry of that host and divert its inbound
LAN traffic?

This assumes that hardware source learning does not overwrite a static entry,
which was not verified on hardware. The changelog reports tests only for the
move from LAN to the foreign interface. Could it describe this trade-off?

[Severity: Medium]
Can the static CPU port entry be leaked when userspace modifies the bridge FDB
entry of a station that was already learned on a foreign port?

Each such address takes one reference per bridged user port in dp->fdbs, and
the bridge does not guarantee one delete per add:

  a) bridge fdb replace S dev <foreign> master dynamic

     This sets BR_FDB_ADDED_BY_USER without a switchdev notification.
     br_switchdev_fdb_notify() in net/bridge/br_switchdev.c then suppresses
     the later delete, because the entry is added by user, not static and not
     externally learned.

  b) bridge fdb replace S dev <foreign> master static

     fdb_add_entry() in net/bridge/br_fdb.c sends a second add with no delete.
     dsa_port_do_fdb_add() in net/dsa/switch.c doubles the references, and the
     later delete drops only half of them.

  c) replacing the destination with a LAN port

     Only an add for that port is sent. The CPU port references remain
     although the ARL entry was overwritten, so a later add for S on Wi-Fi
     only raises the refcount and does not program the hardware.

In a) and b), would S stay pinned to the CPU port after it returns to a LAN
port? At runtime b53_flush_arl() clears only dynamic entries.

This needs CAP_NET_ADMIN, and the imbalance is in existing core code, but the
patch makes dynamically learned addresses depend on it for these drivers.

[Severity: Medium]
Does this let an L2 peer on a foreign bridge port fill the switch ARL with
static entries by sending frames with many source MAC addresses?

For each new address, dsa_user_fdb_event() in net/dsa/user.c now allocates and
queues one work item per bridged user port, without a limit on the queue
depth:

	switchdev_work = kzalloc_obj(*switchdev_work, GFP_ATOMIC);

The worker does several register accesses per address and can sleep in
b53_arl_op_wait(). The static entries stay until the software bridge ages them
out, so stations that hash to the same buckets cannot be learned and their
traffic is flooded.

Once a bucket is full, b53_fdb_add() returns -ENOSPC, and
dsa_user_switchdev_event_work() prints this for every user port without rate
limiting, and a similar message for the later delete:

	dev_err(ds->dev,
		"port %d failed to add %pM vid %d to fdb: %d\n",
		dp->index, addr, vid, err);

Realistic sources would be wired foreign NICs, TAP or VM ports and 4-address
Wi-Fi links. An ordinary Wi-Fi client gets about one address per association.
fdb_max_learned limits this only if the administrator sets it.

[Severity: Medium]
On the BCM5325, can these static entries survive a warm reboot or kexec?

b53_switch_reset() in drivers/net/dsa/b53/b53_common.c ends with:

	return b53_flush_arl(dev, FAST_AGE_STATIC);

but b53_flush_arl() does nothing on this chip:

	if (is5325(dev))
		return 0;

The driver has no software reset for the BCM5325, and
b53_switch_get_reset_gpio() returns ERR_PTR(-ENODEV) without CONFIG_BCM47XX.
dsa_switch_shutdown() does not remove FDB entries either.

If neither the board nor the bootloader resets the switch, would a station
that is on a LAN port after the reboot stay pinned to the CPU port? Static
entries do not age, and dp->fdbs is empty in the new kernel, so nothing
triggers a delete.

Whether a given board resets the switch on a warm restart was not verified.

[Severity: Medium]
Are these entries restored on bcm_sf2 after system suspend and resume?

bcm_sf2_sw_resume() in drivers/net/dsa/bcm_sf2.c resets the chip with
bcm_sf2_sw_rst() and then calls:

	ds->ops->setup(ds);

This restores ports and VLANs but does not reprogram the ARL, and
dsa_switch_resume() does not replay the FDB. DSA still has the addresses in
dp->fdbs, so for a repeated add dsa_port_do_fdb_add() in net/dsa/switch.c only
raises the refcount and skips the hardware write.

For stations on foreign interfaces that keep their bridge FDB entries across
suspend, would the switch flood their traffic to all LAN ports again, and
would stale LAN entries stay uncorrected, until the bridge deletes and re-adds
the address?

This assumes that the chip reset clears the ARL, which was not tested. The
missing replay is older than this patch, but the patch newly depends on these
entries.

[Severity: Medium]
Does this cover a station that sends 802.1Q tagged frames across a bridge with
vlan_filtering set to 0?

b53_enable_vlan() in drivers/net/dsa/b53/b53_common.c keeps VID-based hashing
and matching enabled in that mode:

	vc0 |= VC0_VLAN_EN | VC0_VID_CHK_EN | VC0_VID_HASH_VID;

So the switch would hold the old LAN entry as, for example, {MAC, 100}. The
bridge has no VLAN context when filtering is off, because br_allowed_ingress()
in net/bridge/br_vlan.c leaves *vlan as NULL, and it learns the moved station
with VID 0. DSA then installs {MAC, 0} towards the CPU port.

b53_arl_read() skips entries with a different VID:

	if (dev->vlan_enabled && ent->vid != vid)
		continue;

Would the stale {MAC, 100} entry then remain, and tagged traffic from LAN
ports keep going to the port the station left until that entry ages out? An
example would be a VM moving from a LAN port to a TAP interface.

The hardware behaviour with ingress VID checks disabled was not tested.

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but should
b53_arl_rw_op() in drivers/net/dsa/b53/b53_common.c check the result of the
write that starts the ARL operation?

	b53_write8(dev, B53_ARLIO_PAGE, B53_ARLTBL_RW_CTRL, reg);

	return b53_arl_op_wait(dev);

If the write fails on the bus, for example when b53_mdio_write8() in
drivers/net/dsa/b53/b53_mdio.c returns an error before issuing the operation,
and the next status read succeeds, ARLTBL_START_DONE is already clear.
b53_arl_op_wait() then returns 0 for an operation that never ran.

During a delete, dsa_port_do_fdb_del() in net/dsa/switch.c would then free its
tracking entry while the static entry stays in hardware. With this patch, if
that happens while a station moves back to a LAN port, would the station stay
pinned to the CPU port with no software record?

>  	mutex_init(&dev->reg_mutex);
>  	mutex_init(&dev->stats_mutex);
>  	mutex_init(&dev->arl_mutex);

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226201728.857489-1-kudzo51%40gmail.com
