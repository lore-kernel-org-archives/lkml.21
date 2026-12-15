Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306562;
	b=Ds5B3CL36CFsj3wtVs4OYQN+wUFl4G2hDCfarR8bC/S6J88UOqtZ6zHf6tT/tPfhcFBP
	 utv5DdHd/k/u4G1652MC5Vc7hS9fvxR2FzA04kUmz/GIcpXTLiM0bLwvjCLDgup+7SuNi
	 g8nKaDihW+ROPIf+cXE9USB/zhV/5DZmiaDhFJ0u0WjPN+5ZrzRAE9NkXLT8jLoMXWhvP
	 dXpvPv7aCZTPklRrRCe8+8whF5mrujvs+hpJZNa5+gnzgzYr+K1wqC1oKHRZYJ26uOw66
	 QwOP59LquJ5gz7M4TFUL0jZTH/gE0Vd1VDXYvf4cgbWDIoNN9KlZoWO7M+7Yg+nTQ4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306562;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Gj5oV4sZAllqrIcL06w+GJ8KTYLIZjviLu9NbUAf9Wc=;
	b=xaIhQXlsT1fuwXaujNaEhHhn/+PWuSrc5f4l1zrHEmuXiavytXNQwIXKTEdM42EMF7av
	 6SW1MtddV0AsD3Z7WPpmqpJ5wZtePbZwxG57y/C6N3HusyLDd6ubEezOZCA0/wwDrC/7y
	 cefyxOUbBleRsZ3q+UtQGyFuJBrPgf0vGEaJExZmRr0Yw5VF3cMgFhcw1+++8O02wyN19
	 M00KeLjyaOpI6ojRg92+QixM8gpgFZmRu5IVnQS6zr7HiMV7heXmFwn9kIjcwULj8fKmT
	 Cuu+OWugPIkfTUB1VEQ59CJBQStkhhxBLhju98vj4cvd9FtTMLPE8ZlKIUi43sMAM2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2L2a+vl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD62606A32F;
	Tue, 15 Dec 2026 03:49:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2L2a+vl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCF0C1F00936;
	Tue, 15 Dec 2026 03:49:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306561;
	bh=Gj5oV4sZAllqrIcL06w+GJ8KTYLIZjviLu9NbUAf9Wc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S2L2a+vlV6ep5Re8iBNCWPPl/l5leRdoMl5QeWxpKNBifelTZgkOqO9Kx7tSMSuQB
	 xYAzhzENuw3DX+zYFLcvxQBnwRZIK0OHfkT9Lqmm06C7pueXFdor3h691iZjbpU3PF
	 25GhSzEkgcXpYxcrmNBBtNHCJ2taLeai8brvyhNTKte1ll8x51YaAlRGEoTM3sPsMj
	 ZbIKD4goODHYEMgqgspK57ocDnUGAHyrQ+kgY1UaAcZJniVCARf/2n7MxUdWTFgkXP
	 smNIOPpTLnjAsbN1tB2u2XZ7SkBhWeYrCWSwvVeLfbUpQfImOsn4XaVzUxRU0N6fKK
	 5up3l6Z84/0Eg==
Subject: Re: [PATCH net-next v22 09/15] net: dsa: realtek: rtl8365mb: use raw
 VID for PVID on family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Tue, 15 Dec 2026 03:49:20 +0000
Message-ID: <179730656032.3136.1704218400295888652@kernel.org>
In-Reply-To: <9ddd942a-616f-4585-aab5-382689e21edd@yahoo.com>
References: <9ddd942a-616f-4585-aab5-382689e21edd@yahoo.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new error path in rtl8365mb_port_vlan_del()
  (drivers/net/dsa/realtek/rtl8365mb_main.c) does not restore the port's…
- [Medium] When rtl8365mb_vlan_4k_port_del() fails,
  rtl8365mb_port_vlan_del() now puts the old PVID back with…
- [Low] The patch is titled 'use raw VID for PVID on family D' and says
  the new family D functions are not reachable yet.
- [Low] The kernel-doc of rtl8365mb_d_vlan_pvid_port_set() says it
  restores the previous PVID and frame filter 'matching the rollback…
- [Low] net: dsa: realtek: redundant uncached PVID reads in
  rtl8365mb_port_vlan_del()

--

net: dsa: realtek: rtl8365mb: use raw VID for PVID on family D

This adds family D versions of the PVID helpers. On family D the PVID is a
raw 12-bit VID in a per-port register, and these helpers bypass the VLAN MC
table. It also clears the family D PVID registers during VLAN setup and
reworks the rollback in the shared rtl8365mb_port_vlan_add() and
rtl8365mb_port_vlan_del() error paths.

> Nothing points to the new functions until the family D info is added
> together with the chip table entry in the last patch. They are
> non-static and declared in rtl8365mb_vlan.h because struct
> rtl8365mb_family_info in rtl8365mb_main.c references them.
>
> Apply the same best-effort recovery while clearing a PVID: restore the old
> PVID if clearing it reports an error, and restore the previous frame filter
> if programming TAGGED_ONLY reports an error, since either write may already
> have reached the chip.
>
> If removing a VLAN membership fails after its PVID was cleared, first
> restore the old VLAN membership and then the PVID. Restoring membership
> first avoids assigning untagged traffic to a VLAN from which the port may
> already have been removed. This shared error path covers both families.
>
> Use one family D raw-PVID write helper for setup, normal updates and
> rollback, so every path applies the same register mask. Also report a
> rollback failure if port_vlan_add() cannot restore the previous PVID
> after the VLAN 4K membership write fails.

[Severity: Low]
This isn't a bug, but would the shared error path changes be better as a
separate patch?

The subject is about family D, and the new family D functions are not
reachable until the last patch. However, the changes to
rtl8365mb_port_vlan_del() and rtl8365mb_port_vlan_add() run on the family C
chips that are already supported. These are:

- the early rtl8365mb_vlan_port_get_pvid() read and return in
  rtl8365mb_port_vlan_del()
- the new membership and PVID rollback in rtl8365mb_port_vlan_del()
- the rollback failure reporting in rtl8365mb_port_vlan_add()

The last few paragraphs come after the "Nothing points to the new
functions" paragraph and read like revision notes. Splitting this out would
also make bisecting easier.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index a15aa1738ed44..c300eaa030b09 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c

[ ... ]

> @@ -2461,15 +2470,33 @@ static int rtl8365mb_port_vlan_del(struct dsa_switch *ds, int port,
>  		return -EOPNOTSUPP;
>  
>  	mutex_lock(&priv->vlan_lock);
> +	ret = rtl8365mb_vlan_port_get_pvid(priv, port, &pvid_vid);
> +	if (ret)
> +		goto out_unlock;
> +
>  	ret = rtl8365mb_vlan_pvid_port_clear(ds, port, vlan->vid);
>  	if (ret)
>  		goto out_unlock;
>  
>  	ret = rtl8365mb_vlan_4k_port_del(ds, port, vlan);
> -	/* There is little incentive to try to undo the removal of PVID (if it
> -	 * was really in use) as an error here might indicate the ASIC stopped
> -	 * to answer.
> -	 */
> +	if (ret && pvid_vid == vlan->vid) {
> +		/* Restore membership before the PVID, so untagged ingress is never
> +		 * assigned to a VLAN from which the port may have been removed.
> +		 */
> +		rollback_ret = rtl8365mb_vlan_4k_port_add(ds, port, vlan, NULL);

[Severity: Low]
This isn't a bug, but does this make every VLAN delete read the PVID
registers twice?

rtl8365mb_vlan_port_get_pvid() reads the PVID here. Then
rtl8365mb_vlan_pvid_port_clear() is called unconditionally, and it reads
the same registers again before comparing against vlan->vid.

On family C, rtl8365mb_c_vlan_pvid_port_clear() repeats the PVID_CTRL
read and the 4-word VLANMC bulk read, so that is five extra register
reads when a PVID is configured. On family D,
rtl8365mb_d_vlan_pvid_port_clear() repeats the PVID_CTRL read.

rtl83xx_probe() sets up priv->map with REGCACHE_NONE. Each of these
reads is therefore a real access over MDIO or bit-banged SMI, and each
register read over MDIO is four MDIO transactions.

The usual case is a VID that is not the PVID. There the clear call only
repeats the reads and returns 0. This adds up on bulk deletes such as
bridge vlan del with vid 1-4094, or br_vlan_flush(), which call
port_vlan_del() once per VLAN under rtnl.

priv->vlan_lock is held across both calls, so the PVID cannot change in
between. Could rtl8365mb_vlan_pvid_port_clear() be skipped when
pvid_vid != vlan->vid? The error path below already depends on the same
pvid_vid == vlan->vid comparison.

[Severity: Medium]
Does this rollback restore the port's previous untagged membership?

The vlan object here comes from the delete request.
br_switchdev_port_vlan_del() builds it without any flags:

net/bridge/br_switchdev.c:br_switchdev_port_vlan_del() {
	struct switchdev_obj_port_vlan v = {
		.obj.orig_dev = dev,
		.obj.id = SWITCHDEV_OBJ_ID_PORT_VLAN,
		.vid = vid,
	};
    ...
}

dsa_user_vlan_del() passes it through unchanged, so
BRIDGE_VLAN_INFO_UNTAGGED is never set. rtl8365mb_vlan_4k_port_set()
clears the untag bit on any include without that flag:

	if (include && (vlan->flags & BRIDGE_VLAN_INFO_UNTAGGED))
		vlan4k.untag |= BIT(port);
	else
		vlan4k.untag &= ~BIT(port);

A PVID VLAN, such as the bridge default_pvid 1, is normally egress
untagged. After this rollback the port would be a tagged member, so frames
in that VLAN would leave the port tagged.

Is the outer re-add needed at all? If the 4K read in
rtl8365mb_vlan_4k_port_set() failed, the entry was never changed. If the 4K
write failed, rtl8365mb_vlan_4k_port_set() already writes back the
complete old entry:

		rollback_ret = fi->vlan_4k_write(priv, &old_vlan4k);

That restores member and untag together. In both cases this call seems to
overwrite a correct entry with member set and untag cleared. This path also
runs on family C.

The commit message says "first restore the old VLAN membership and then
the PVID". That does not seem to hold for the untag bit.

> +		if (rollback_ret) {
> +			dev_err(priv->dev,
> +				"VID %u: failed to restore VLAN membership: %pe\n",
> +				vlan->vid, ERR_PTR(rollback_ret));
> +			goto out_unlock;
> +		}
> +
> +		rollback_ret = rtl8365mb_vlan_pvid_port_set(ds, port, pvid_vid, NULL);

[Severity: Medium]
Can restoring the PVID here leave the hardware out of sync with the bridge?
This call writes pvid_vid back and sets the frame filter to ANY_FRAME.

The bridge does not keep the VLAN when the switchdev delete fails.
__vlan_del() only warns:

net/bridge/br_vlan.c:__vlan_del() {
    ...
		err = __vlan_vid_del(p->dev, p->br, v);
		if (err)
			br_warn(p->br,
				"port %u(%s) failed to delete vlan %u from switchdev: %pe\n",
				(unsigned int)p->port_no, p->dev->name,
				v->vid, ERR_PTR(err));
    ...
}

It then clears BRENTRY, unpublishes the port VLAN and frees it through
call_rcu(). The 8021q __vlan_vid_del() path also only warns and deletes
the vid_info. Neither caller retries the delete.

After this rollback, untagged ingress on the port would again be assigned
to pvid_vid and forwarded to that VLAN's members. The bridge, meanwhile,
believes the port no longer has that VLAN or PVID. Nothing clears this
state until another PVID is configured.

Before this patch, the cleared PVID (TAGGED_ONLY while filtering) at least
matched the bridge's view of untagged traffic.

The commit message's reason, "avoids assigning untagged traffic to a VLAN
from which the port may already have been removed", seems to assume the
caller keeps the VLAN on error. Does that hold for the in-tree callers?

> +		if (rollback_ret)
> +			dev_err(priv->dev,
> +				"VID %u: failed to restore port PVID: %pe\n",
> +				vlan->vid, ERR_PTR(rollback_ret));
> +	}
>  
>  out_unlock:
>  	mutex_unlock(&priv->vlan_lock);

[ ... ]

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> index 9eb58f875e187..6225e5c173066 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c

[ ... ]

> +/**
> + * rtl8365mb_d_vlan_pvid_port_set() - Configure a port's PVID as a raw VID
> + * written to its dedicated register (family D)
> + * @ds: DSA switch instance
> + * @port: port index
> + * @vid: target VID
> + * @extack: netlink extended ACK for error reporting
> + *
> + * Reads back the previous PVID and frame filter first so both can be
> + * restored if enabling the new PVID fails partway through, matching the
> + * rollback behavior of the family C implementation.

[Severity: Low]
This isn't a bug, but is "matching the rollback behavior of the family C
implementation" accurate?

In rtl8365mb_c_vlan_pvid_port_set(), a failure to write the PVID index
skips the PVID restore:

	ret = rtl8365mb_vlan_port_set_pvid(priv, port, vlanmc_idx);
	if (ret) {
		dev_err(priv->dev, "Failed to set port PVID\n");
		goto undo_vlan_mc_port_set;
	}

A frame filter write failure there jumps to undo_vlan_port_set_pvid. That
label is below undo_set_framefilter, so the frame filter is not restored.

rtl8365mb_c_vlan_pvid_port_clear() also does not rewrite vlanmc_idx when
writing PVID 0 fails. rtl8365mb_d_vlan_pvid_port_clear() does rewrite
cur_pvid.

So the two implementations leave different hardware state after a failure.

Also, @extack is documented "for error reporting", but the function never
uses it.

> + *
> + * Context: Can sleep. Must be called with &priv->vlan_lock held.
> + * Takes and releases &priv->map_lock.
> + * Return: 0 on success, or a negative error code on failure.
> + */

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/4ed49960-855f-4c31-b009-3ecb9ac7fb5e%40yahoo.com
