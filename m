Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797306567;
	b=k3tGrArc0+yXQIL8HOr/6wyDwCa73Dz09NE3EVI+oaxdD6hdL00lwzHcMdHjN6KCrU1T
	 z021yGZ/DUjJ7hTSXJxPKq6tgvwWPyoSgfar3oITknllwCqyrwAmCk7bmqVB1BHUgjDxS
	 PkAOIrZzHkesN0BfD/a7JNssfj1w+pjDZ8QdoW5ew7AT9EAU1QaE5+oo6Ch/U8Yt5fyl1
	 nrDLqG3p02Z9BKniRWfvtdlKbnms0Xry3CcS0BsAc+jSBmT+PxSvc5Rf5bI32qgL/U7gw
	 qUOfAwqey8IF1ELSX0BxqmUMQAzNS32djS/BJHG1OVeNE0eIwS/nb9HnXK8ZyTw3J8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797306567;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CG28t+0AP/G7v9nk9hk9b8es0vaolVBNgHyfdZ9e5Gs=;
	b=yVenJ0zUbKA/XWFxM62N1hXqhAlfVipUcNijjmXY8NYlC/LZ20wisD1IIbmkGVbXoBZ1
	 7oxHcQRFAjT7KwwytHLHBEs7g3UEVBiWdBoyw6/RcQJ8ILdEKAUEQ5ssxmUHDn673/jtZ
	 Uk2fShedNq2Tl8OL2aKAfVJtpc+i1x3ftQUxYUtsXnEv+kg8QaeXLsbSEAYQ9taknSGJg
	 xW6k12uxUV1WDbFKQsMD2nA/1/C96kJd7yisn7F2JCNlSfk5tTHait+isOOvyw0ZD4bpg
	 X+/t0UtZ4kUA/+/dNtRs4AdDeaNoSRxgZ3fOklOY3C/w/EeOk8GoEu7EM8AY2AqPkVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FKU+Xw/x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CEC606A69F;
	Tue, 15 Dec 2026 03:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKU+Xw/x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17DC1F00936;
	Tue, 15 Dec 2026 03:49:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797306566;
	bh=CG28t+0AP/G7v9nk9hk9b8es0vaolVBNgHyfdZ9e5Gs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FKU+Xw/x4b3F4BsnDLqHyjudin2CnJ4KoB8jgETHP8g2Wt07R+gDR4mtTsa84bm3c
	 YrNUb7A00LwpP2jKMgPmGAs0YdU1JhpkDwpuP6ibcVPGpmQg5lv+Aa+jGgBby7Vhcm
	 BvTva8xLWGpH8IuDTzK+fnhV4zR7+1fv7qPDYXiAl3pg3xArhMVvbJ7S4CzlMFLkTw
	 3+NHqabEV+lRkt26mAkxOInCCwGJ92GexCQHZUOYAKylo77LwIGCmqpRm0i13V5jyM
	 LUF4Si1wl/GVaqH/sqV+imF0rkQgg9TqpuhA4+VvMdOgSWbmOyaMlkBrScVouHXP9l
	 4siuHlzhgxM5Q==
Subject: Re: [PATCH net-next v22 15/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Tue, 15 Dec 2026 03:49:25 +0000
Message-ID: <179730656537.3136.8056529757684292084@kernel.org>
In-Reply-To: <4871a938-de6b-4209-a600-007957856ff5@yahoo.com>
References: <4871a938-de6b-4209-a600-007957856ff5@yahoo.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: dsa: rtl8365mb: rtl8365mb_port_vlan_del() rollback clears
  untag bit
- [Low] On RTL8367S-VB (family D), rtl8365mb_setup() always calls
  rtl8365mb_sds_raise_rate_limits() (rtl8365mb_main.c around line 3928).

--

net: dsa: realtek: rtl8365mb: add support for RTL8367S-VB

This patch adds the RTL8367S-VB (chip ID 0x6642) to the chip table as the
first family D chip, with a new rtl8365mb_family_d ops table. The ops table
points at the family D implementations from the earlier patches in the
series. Family D has no init jam table, and rtl8365mb_d_ext_config_forcemode()
becomes static.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index 7f74677e8e192..fd5b8d7bd8568 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
> @@ -89,6 +89,18 @@
>   * things will work out-of-the-box for other chips, and a careful review of the
>   * vendor driver may be needed to expand support. The RTL8365MB-VC seems to be
>   * one of the simpler chips.
> + *
> + * The RTL8367S-VB (chip ID 0x6642) is not part of the family listed above. It
> + * belongs to a newer generation, which this driver calls family D. Its
> + * registers differ in the VLAN table, the external interface speed and RGMII
> + * configuration, the SerDes, the L2 lookup table (FDB/MDB entry layout, no
> + * EFID, LUT configuration registers) and the table access control register,
> + * so the code paths specific to it are selected with rtl8365mb_is_d() or
> + * through struct rtl8365mb_family_info. Unlike family C, it does not use an
> + * initialization jam table: the vendor RTL8367D driver leaves switch_init()
> + * empty, the max packet length is taken from 0x088C (selected by default
> + * through 0x0883; the alternate config at 0x088D is not used), and 0x03FA
> + * is left at its reset default.
>   */

[Severity: Low]
This says the vendor RTL8367D switch_init() is empty. Does that match what
rtl8365mb_setup() now does on this chip?

The new RTL8367S-VB entry advertises SGMII/HSGMII on port 6:

    { 6, 0, PHY_INTF(SGMII) | PHY_INTF(HSGMII) },

Because of that, rtl8365mb_sds_probe_option() always sets sds_supported on
family D:

	if (rtl8365mb_is_d(priv)) {
		mb->sds_supported = true;
		return 0;
	}

So on every RTL8367S-VB probe, rtl8365mb_setup() calls
rtl8365mb_sds_raise_rate_limits(). That function writes 0xFFFF to 0x00CF and
0x0398 and sets bits [2:0] of 0x00D0 and 0x0399.

The only reason given for those writes is the comment above
rtl8365mb_sds_raise_rate_limits():

    /* The vendor driver raises the port 6 ingress and egress rate limiters to
     * their maximum in its switch init, unconditionally for the whole chip
     * family. ...
     * ... family D has no init jam table
     * and leaves 0x03FA at its reset default, matching the vendor RTL8367D API.
     */

That describes the family C vendor switch init. It covers family D only for
0x03FA, not for the four rate limiter registers.

The commit message also says that "throughput above 1 Gbps on the SerDes
port have not been tested", so no family D hardware test backs these writes
either.

The earlier "add family D SDS13 PCS support" commit message says the port 6
rate limiter addresses were checked against the vendor RTL8367D API and match
family C. That check isn't recorded anywhere in the code or comments.

Could the comment above rtl8365mb_sds_raise_rate_limits() explain why these
writes also apply to family D, since the vendor RTL8367D switch_init() does
not make them? If they don't apply, should they be skipped on family D?

[ ... ]

> @@ -848,6 +864,24 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
>  	.qos_set_untag_pcp = rtl8365mb_c_qos_set_untag_pcp,
>  };
>  
> +static const struct rtl8365mb_family_info rtl8365mb_family_d = {
> +	.family = RTL8365MB_FAMILY_D,
> +	.ext_config_forcemode = rtl8365mb_d_ext_config_forcemode,
> +	.vlan_4k_read = rtl8365mb_d_vlan_4k_read,
> +	.vlan_4k_write = rtl8365mb_d_vlan_4k_write,
> +	.vlan_port_get_pvid = rtl8365mb_d_vlan_port_get_pvid,
> +	.vlan_port_reset_pvid = rtl8365mb_d_vlan_port_reset_pvid,
> +	.vlan_pvid_port_set = rtl8365mb_d_vlan_pvid_port_set,
> +	.vlan_pvid_port_clear = rtl8365mb_d_vlan_pvid_port_clear,
> +	.l2_entry_size = RTL8365MB_D_L2_ENTRY_SIZE,
> +	.l2_data_to_uc = rtl8365mb_d_l2_data_to_uc,
> +	.l2_uc_to_data = rtl8365mb_d_l2_uc_to_data,
> +	.l2_data_to_mc = rtl8365mb_d_l2_data_to_mc,
> +	.l2_mc_to_data = rtl8365mb_d_l2_mc_to_data,
> +	.qos_iprio_to_hw = rtl8365mb_d_qos_iprio_to_hw,
> +	.qos_hw_to_iprio = rtl8365mb_d_qos_hw_to_iprio,
> +};
> +
>  /**
>   * struct rtl8365mb_chip_info - static chip-specific info
>   * @name: human-readable chip name

[Severity: Medium]
This isn't introduced by this patch, but this is the patch that makes
the family D VLAN ops reachable, so I'm raising it here. The error
unwind in rtl8365mb_port_vlan_del() was added earlier in this series.
It affects family C as well.

Suppose the deleted VID is the port's current PVID, and
rtl8365mb_vlan_4k_port_del() fails after the PVID was already cleared.
The rollback then calls

	rtl8365mb_vlan_4k_port_add(ds, port, vlan, NULL)

with the same vlan object that was passed in for the delete.

That object comes from br_switchdev_port_vlan_del(), which only fills
in .vid, so vlan->flags is 0. rtl8365mb_vlan_4k_port_set() then takes
the else branch:

	if (include && (vlan->flags & BRIDGE_VLAN_INFO_UNTAGGED))
		vlan4k.untag |= BIT(port);
	else
		vlan4k.untag &= ~BIT(port);

It writes the entry back with BIT(port) cleared in vlan4k.untag.

Isn't that the opposite of a rollback? Take a PVID VLAN that was
untagged on this port, such as VLAN 1 on a default bridge port or any
access port PVID. The port goes back into the member set and gets its
PVID restored. But it now egresses that VLAN tagged, which breaks
untagged traffic until userspace reconfigures the port.

As far as I can tell, rtl8365mb_vlan_4k_port_set() already handles
both failure cases:

- on a read failure it leaves the hardware untouched;
- on a write failure it restores old_vlan4k, including the untag bit.

So the membership re-add doesn't seem to be needed in either case, and
it only damages the entry.

Could the rollback be limited to restoring the PVID? Or, if the re-add
is needed for some case I'm missing, could it keep the untag state the
entry had before the delete, rather than deriving it from the flags of
the delete request?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/4ed49960-855f-4c31-b009-3ecb9ac7fb5e%40yahoo.com
