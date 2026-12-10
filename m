Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946001;
	b=FMl/XvvS6ZNXXoWY2YWk/uzcViONP4itHqW5qePVEj2T/5JaqVYabzWI/a2L1FnvJrw9
	 t681pivFpoJoDSnmSb3JuCQ5ckjYlUm8o/ps5JYvRfBgGXrAaUsAGqhp4z/Yd2JwMwhRT
	 javqtOZqpN+op4+9Vt3pF+DxFzWTzbUt7YUPTWaFGfJt0VUdeWNgPIi58rfRakxT4ezPQ
	 lCb30rwLOn/zqy6MJDrs7kt2609+izWt8FAXlHMI8H7l8jBl9fULRcZlEFBIp/JcoKt4l
	 jJdQlLqtaT1oAQgIpfPkcEFJoUdijoJi2Peu05Y/f+3Z3vzxdU2Q0uXYNWM++31OncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946001;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=N1ER4aL0gSr2ddwIqT84j8Xml1WNVVPnfNFFKCbdikw=;
	b=uOYPTkhgZATjmE/qnzVOFp+EAkN/Ub4d7FGyRAD0qOxMkQ/rOGxwadFpGA+dsjmDjTLQ
	 43bMHPwFI5jFUF1kyfVW213uTd5lsE1O6QWlv0DR03NNaqQE6jNGpONd8bIGPHi8FQTdP
	 6OaQBw61cpXKKfpW0OUOZXBsEDAWugf4iTepULmAZ5L4oiinvZQYQTcjRFnLgS7j41+c5
	 st040xe1RUgUA7naINtRDkArvAup0HWz3pwgmnFqcRHcmLGvlcFh7CIYPzG/Phu+cVSxh
	 8DdIIfMdBIKIroala2VnCHMwhqvNbr0NRbpbxDPffRukH6IKbX992E2CMM+71L0SEng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEv2JkuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94553606A33B;
	Thu, 10 Dec 2026 23:40:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eEv2JkuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C20651F00A12;
	Thu, 10 Dec 2026 23:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946001;
	bh=N1ER4aL0gSr2ddwIqT84j8Xml1WNVVPnfNFFKCbdikw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eEv2JkuRrv3MpUCal/nimQRRJ+qQPk59FplwOjQRiMnd6EAmwezLeqOCrITivgTzY
	 nwP1ZPOe9RezL7ZFEdXHmJrzUgQ7x1hWPmrYP8K3PfqT+8KFuu+EIZ4mSLzv6wq566
	 3UKjzswfMRnBOHeHXhAyyI5bwvRPFMrPMd6RlYNsA+6lq/aao11Snpixo1FD2L/pP6
	 z3na+LziirT/3AzOkp3SxISGkI8T29SRau5UhlsZW8Ntq2nAT6H4oA7DTzpuoN6lGf
	 tk1kuplbfZRfKsGpVP1PWZGgwanlpjbZ5dDns9RH1IhmS+e1iNcLYQMJnp3O2c7mDO
	 75OqI7ghlwWbw==
Subject: Re: [PATCH net-next v21 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
From: netdev-bot+sashiko@kernel.org
To: namiltd@yahoo.com
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
Date: Thu, 10 Dec 2026 23:39:59 +0000
Message-ID: <179694599930.3148.10428569946915709675@kernel.org>
In-Reply-To: <176f28e4-c7a2-44b3-ac53-f0085eb29597@yahoo.com>
References: <176f28e4-c7a2-44b3-ac53-f0085eb29597@yahoo.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: dsa: realtek: missing cond_resched() in
  rtl8365mb_d_vlan_4k_set_ivl()
- [Low] rtl8365mb_d_vlan_4k_set_ivl() in
  drivers/net/dsa/realtek/rtl8365mb_vlan.c ignores L2 flush failures.
- [Low] In rtl8365mb_port_vlan_filtering()
  (drivers/net/dsa/realtek/rtl8365mb_main.c), the patch adds a new…

--

net: dsa: realtek: rtl8365mb: add VLAN 4k/IVL for family D

This adds a two-word 4K VLAN entry pack/unpack for family D. It also
makes IVL_EN follow a switch-wide policy based on VLAN filtering, using
a bitmap of VIDs in use so a toggle only rewrites active entries. After
a successful switch-wide IVL_EN change, dynamically learned L2 entries
are flushed on every user port.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
> index 2e35452d379f8..61ab324732847 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_main.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
> @@ -2333,8 +2333,21 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
>  	if (ret)
>  		goto undo_set_framefilter;
>  
> +	if (rtl8365mb_is_d(priv)) {
> +		mutex_lock(&priv->vlan_lock);
> +		ret = rtl8365mb_d_vlan_4k_refresh_ivl(ds, port, vlan_filtering);
> +		mutex_unlock(&priv->vlan_lock);
> +		if (ret)
> +			goto undo_egress_mode;
> +	}
> +
>  	return ret;
>  
> +undo_egress_mode:
> +	/* The previous state was the opposite of the new one, see below */
> +	(void)rtl8365mb_port_set_vlan_egress_mode(priv, port,
> +		vlan_filtering ? RTL8365MB_VLAN_EGRESS_MODE_REAL_KEEP :
> +				 RTL8365MB_VLAN_EGRESS_MODE_ORIGINAL);

[Severity: Medium]
Can this loop keep a CPU busy for a long time when many VLANs are
configured?

vlan_4k_used can have up to 4094 bits set, for example with a trunk
port carrying VIDs 1-4094. Each iteration calls fi->vlan_4k_read() and
may call fi->vlan_4k_write(). Both go through rtl8365mb_table_query()
over the management bus.

The commit message measures about 5 s to read all 4094 entries on an
RTL8367S-VB. With a full bitmap, one toggle would spend about that long
on the reads alone, and about as long again on the writes. If the last
VID fails, the rollback loop below walks the same VIDs a second time.

On the Realtek SMI interface nothing in this path sleeps:

- realtek_smi_read_reg() and realtek_smi_write_reg() bit-bang the
  GPIOs with ndelay() under spin_lock_irqsave().
- rtl8365mb_table_poll_busy() returns after the first register read,
  without reaching usleep_range(), when the table is already idle.
- Taking the uncontended map_lock mutex does not reschedule.

With CONFIG_PREEMPT_NONE, a single vlan_filtering toggle could hold a
CPU for 10 s or more. That is long enough to trigger RCU stall or soft
lockup warnings.

Only rtnl_lock and priv->vlan_lock are held here, and both are
sleepable. Would a cond_resched() in both the update loop and the
rollback loop be acceptable?

[Severity: Low]
This isn't a bug, but the "see below" comment points at the existing
comment under undo_transparent in rtl8365mb_port_vlan_filtering(), and
the two comments now disagree:

	 * VLAN_INGRESS and VLAN_EGRESS_TRANSPARENT states are directly derived
	 * from vlan_filtering. That way, we can simply undo it without
	 * checking the current HW state as we do with VLAN_EGRESS_MODE.

That comment says VLAN_EGRESS_MODE is undone by checking the hardware
state. The new undo_egress_mode path does not read anything back. It
assumes the previous mode was the opposite of vlan_filtering.

The rollback itself looks fine, since DSA only calls this op on a real
transition. Could the comment under undo_transparent be updated so it
matches the new code?

The commit message also doesn't mention this new rollback step, even
though it is in code shared with family C. Would a short note there
help?

>  undo_set_framefilter:
>  	if (prev_accepted_frame != accepted_frame)
>  		rtl8365mb_vlan_port_set_framefilter(priv, port,

[ ... ]

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> index 566c6bc1449af..897a13b56b674 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c

[ ... ]

> @@ -277,6 +325,161 @@ int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
>  				     data, ARRAY_SIZE(data));
>  }
>  

[ ... ]

> +static int rtl8365mb_d_vlan_4k_set_ivl(struct dsa_switch *ds, bool want_ivl)
> +{

[ ... ]

> +	/* Dynamic entries were learned with the previous IVL/SVL key and must
> +	 * be discarded. Static entries are intentionally kept: their key is
> +	 * derived from the VID, so VID 0 stays in SVL/FID 1 and a non-zero VID
> +	 * stays in IVL.
> +	 */
> +	dsa_switch_for_each_user_port(dp, ds)
> +		rtl83xx_port_fast_age(ds, dp->index);
> +
> +	return 0;

[Severity: Low]
What happens here if the L2 flush fails? rtl83xx_port_fast_age() returns
void and only logs the l2_flush() error:

drivers/net/dsa/realtek/rtl83xx.c:rtl83xx_port_fast_age() {
    ...
	ret = priv->ops->l2_flush(priv, port, 0);
	mutex_unlock(&priv->l2_lock);
	if (ret)
		dev_err(priv->dev, "failed to fast age on port %d: %d\n", port,
			ret);
}

The flush can fail on a regmap write error or when the busy-bit poll
times out. Either way, rtl8365mb_d_vlan_4k_set_ivl() still returns 0,
and rtl8365mb_d_vlan_4k_refresh_ivl() then sets vlan_4k_ivl and
vlan_4k_ivl_valid.

Any later call with the same want_ivl returns early here:

	if (priv->vlan_4k_ivl_valid && want_ivl == priv->vlan_4k_ivl)
		return 0;

So the switch-wide flush is never retried. Dynamic entries learned
under the old SVL/IVL key can stay in the LUT, which the commit message
says should not happen:

    Such entries must not occupy LUT slots or become visible again
    after a later toggle.

Should the flush error be passed back to the caller? Another option is
to leave vlan_4k_ivl_valid false when a flush fails, so the next
filtering operation tries again.

A later patch in the series, "net: dsa: realtek: rtl8365mb: make L2/LUT
access work on family D", adds another rtl83xx_port_fast_age() call per
bridged port in rtl8365mb_port_vlan_filtering(). That call also ignores
errors.

> +
> +rollback:
> +	if (!can_rollback)
> +		return ret;

[ ... ]

> +/* Must be called with &priv->vlan_lock held. */
> +int rtl8365mb_d_vlan_4k_refresh_ivl(struct dsa_switch *ds, int port,
> +				    bool filtering)
> +{
> +	struct realtek_priv *priv = ds->priv;
> +	bool want_ivl = rtl8365mb_d_want_ivl(ds, port, filtering);
> +	int ret;
> +
> +	/* Avoid a full scan only when the cached hardware state is reliable. */
> +	if (priv->vlan_4k_ivl_valid && want_ivl == priv->vlan_4k_ivl)
> +		return 0;
> +
> +	ret = rtl8365mb_d_vlan_4k_set_ivl(ds, want_ivl);
> +	if (!ret) {
> +		priv->vlan_4k_ivl = want_ivl;
> +		priv->vlan_4k_ivl_valid = true;
> +	}
> +
> +	return ret;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/7e21a9eb-14f5-40b1-ab9b-c88434d294e9%40yahoo.com
