Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477685;
	b=DIXPBk2SkDM86i9IN6l88NFjPKBQ3iqnapmnoWKkJ2X3SjF5O2cypG82HRpFw5b5qovl
	 uG2VV6DNQvOiyFeLboHNV2R8Lk5K4gVHj3k8uIMVNFJrHuFV901YDWvvB4isvWtdy/OGn
	 Uc6d989ZQG1Pg0WM7Mt6xGRd9pDXvOYy3yDDw+aPU6BXLBwKW0CtnebhczL465BVB0/qw
	 YWd/V0JzFY9w1Ecw1lyIAVeAw9XArHtCUwebLp7eQyoMSt0bhj4EAhL/xnOWDLKMNXkrq
	 k+Y34ys0ez/ulkdXc2Mgn0BEQoAqecps1NUL5SyApXu8uVQyO4fAno7isl6TJPJ0t8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477685;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=zM1oQgcOuT/+9Sl/PZipoyw8GT0+cklCOx9iFmU6zkY=;
	b=GCGK3pMI0XqmOSCDJkVZqgfz/tZGgapGZ7gxQyVj+QwZas9tdoq4vmmc19nTQWxRMW5m
	 rP2wlvZclv6VcJeCD2StBLvWgVrMs6Gyw29IjloqbE65b+3jneiDEHOQPX0XDAWUYCcQx
	 EEdtDQEJsirH7a++CZHclaC2GZW5FlOQeqx29W7wZ+UpBI7J62v38YE+zJWgqivdqrLsP
	 z1KtnzCJv9vaxukY74Uwom+aWn0ZRgi9VokR8NKR/iFXwRvaZn6R03HvHj77TQZR9m1nF
	 g2GwfYH2e5R8L3bE8EISyj1WnJhdF3D0meOjk0fFtyS1qVqq8+DUttojtwPLJ+aJmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eL/sJ+Yr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1C2606A338;
	Thu, 17 Dec 2026 03:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eL/sJ+Yr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1390D1F00936;
	Thu, 17 Dec 2026 03:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797477685;
	bh=zM1oQgcOuT/+9Sl/PZipoyw8GT0+cklCOx9iFmU6zkY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eL/sJ+Yrvvj6cnf7HShGrYoWHTgB61xgty8roWNiN2UMYQpae9URRtPOLJsVepiF9
	 dW/svbvFNPnXu9NNZzlRc00yMCMZ6hWU6oqZ4eRN9c/hqyS74unhA5x1vqorxbYsti
	 02i5bnnD+tn8KqoM6oAzls1SWtVZD8cNgNxZMHlK4CfQUovpZwtUiygl2/oz+6A6Mm
	 3tuvoa3wWffTtcKBXTSQt8wexM+U4IST5c0dlNWd4N3IFOvT+sL+MH4kmSz3nVesKM
	 kf7CIW95uAoGEtQWQ2eEzXW0B8cPvEyfOHmLFC7od7Onu23TsFhQc72Vba1G/RCxSx
	 FjC9U6eNSMFfA==
Subject: Re: [PATCH net-next v25 09/15] net: dsa: realtek: rtl8365mb: use raw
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
Date: Thu, 17 Dec 2026 03:21:23 +0000
Message-ID: <179747768366.3147.7496533064828140719@kernel.org>
In-Reply-To: <c1ccac7f-9d76-44a1-9a95-67509039cc95@yahoo.com>
References: <c1ccac7f-9d76-44a1-9a95-67509039cc95@yahoo.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The kernel-doc of rtl8365mb_d_vlan_pvid_port_set()
  (drivers/net/dsa/realtek/rtl8365mb_vlan.c) is wrong.
- [Low] net: dsa: realtek: duplicate family D PVID read/mask in
  rtl8365mb_vlan.c

--

net: dsa: realtek: rtl8365mb: use raw VID for PVID on family D

This patch adds family D versions of the PVID get/reset/set/clear helpers.
They program a raw 12-bit VID in a per-port register and do not use the
VLAN MC table. It also makes the error paths in port_vlan_add() and
port_vlan_del() report rollback failures, and clears the family D PVID
registers during VLAN setup.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> index 9eb58f875e187..6f9fe50052dbf 100644
> --- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> +++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c

[ ... ]

> @@ -1289,3 +1299,259 @@ int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)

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
Is the "matching the rollback behavior of the family C implementation"
part accurate?

Here is the rollback in rtl8365mb_c_vlan_pvid_port_set():

	ret = rtl8365mb_vlan_port_set_pvid(priv, port, vlanmc_idx);
	if (ret) {
		dev_err(priv->dev, "Failed to set port PVID\n");
		goto undo_vlan_mc_port_set;
	}
	...
	ret = rtl8365mb_vlan_port_set_framefilter(priv, port, accepted_frame);
	if (ret) {
		dev_err(priv->dev, "Failed to set port frame filter\n");
		goto undo_vlan_port_set_pvid;
	}

If the PVID write fails, family C never writes prev_vlanmc_idx back. If
the ANY_FRAME write fails, the jump skips undo_set_framefilter, so the
previous frame filter is not restored. All rollback results are also
cast to (void).

The family D helper restores both the PVID and the frame filter. It
restores the PVID even when the first PVID write fails, and it logs every
rollback failure.

rtl8365mb_c_vlan_pvid_port_clear() and rtl8365mb_d_vlan_pvid_port_clear()
differ in the same way. Family C returns with no restore when the
TAGGED_ONLY write fails. Family D jumps to undo_set_framefilter and also
restores cur_pvid when the PVID write fails.

After this patch, the two implementations behind the same
rtl8365mb_family_info ops recover from errors differently. The family C
gaps predate this patch.

Could the comment say that the family D helper restores more state than
family C? Alternatively, should family C get the same recovery, since the
commit message's reasoning ("a transport error may be reported after the
new PVID has reached the chip") applies to it as well?

> + *
> + * Context: Can sleep. Must be called with &priv->vlan_lock held.
> + * Takes and releases &priv->map_lock.
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
> +				   struct netlink_ext_ack *extack)

[ ... ]

> @@ -1289,3 +1299,259 @@ int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
>  
>  	return fi->vlan_pvid_port_clear(ds, port, vid);
>  }
> +
> +/**
> + * rtl8365mb_vlan_4k_port_is_member() - Check VLAN 4K membership of a port
> + * @priv: realtek_priv pointer
> + * @port: port index
> + * @vid: VLAN ID
> + * @member: set to true if @port is a member of @vid
> + *
> + * Context: Can sleep. Must be called with &priv->vlan_lock held.
> + * Takes and releases &priv->map_lock.
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int rtl8365mb_vlan_4k_port_is_member(struct realtek_priv *priv, int port,
> +				     u16 vid, bool *member)
> +{
> +	const struct rtl8365mb_family_info *fi;
> +	struct rtl8365mb_vlan4k vlan4k;
> +	int ret;
> +
> +	lockdep_assert_held(&priv->vlan_lock);
> +
> +	fi = rtl8365mb_get_family_info(priv);
> +	ret = fi->vlan_4k_read(priv, vid, &vlan4k);
> +	if (ret)
> +		return ret;
> +
> +	*member = !!(vlan4k.member & BIT(port));
> +
> +	return 0;
> +}
> +
> +static int
> +rtl8365mb_d_vlan_port_write_pvid(struct realtek_priv *priv, int port, u16 vid)
> +{
> +	return regmap_update_bits(priv->map,
> +				  RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
> +				  RTL8365MB_D_VLAN_PVID_CTRL_MASK,
> +				  vid & RTL8365MB_D_VLAN_PVID_CTRL_MASK);
> +}
> +
> +/**
> + * rtl8365mb_d_vlan_port_reset_pvid() - Put a port's PVID in its neutral state
> + * (family D)
> + * @priv: realtek_priv pointer
> + * @port: the port number
> + *
> + * On family D the PVID is a raw VID in a per-port register whose value after
> + * reset is not defined by the driver (it may come from the hardware default or
> + * from an EEPROM), so clear it to 0.
> + *
> + * Context: Can sleep. Takes and releases &priv->map_lock.
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int rtl8365mb_d_vlan_port_reset_pvid(struct realtek_priv *priv, int port)
> +{
> +	return rtl8365mb_d_vlan_port_write_pvid(priv, port, 0);
> +}
> +
> +/**
> + * rtl8365mb_d_vlan_port_get_pvid() - Retrieve the port PVID (family D)
> + * @priv: realtek_priv pointer
> + * @port: port index
> + * @pvid: pointer to store the retrieved VLAN ID
> + *
> + * Family D has no VLAN MC table: the PVID is read straight from the per-port
> + * register.
> + *
> + * Context: Can sleep. Takes and releases &priv->map_lock.
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int rtl8365mb_d_vlan_port_get_pvid(struct realtek_priv *priv, int port,
> +				   u16 *pvid)
> +{
> +	u32 data;
> +	int ret;
> +
> +	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
> +			  &data);
> +	if (ret)
> +		return ret;
> +
> +	*pvid = data & RTL8365MB_D_VLAN_PVID_CTRL_MASK;
> +	return 0;
> +}
> +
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
> + *
> + * Context: Can sleep. Must be called with &priv->vlan_lock held.
> + * Takes and releases &priv->map_lock.
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
> +				   struct netlink_ext_ack *extack)
> +{
> +	enum rtl8365mb_frame_ingress prev_accepted_frame;
> +	struct realtek_priv *priv = ds->priv;
> +	u32 prev_pvid;
> +	int rollback_ret;
> +	int ret;
> +
> +	lockdep_assert_held(&priv->vlan_lock);
> +
> +	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
> +			  &prev_pvid);
> +	if (ret) {
> +		dev_err(priv->dev, "Failed to read current PVID\n");
> +		return ret;
> +	}
> +	prev_pvid &= RTL8365MB_D_VLAN_PVID_CTRL_MASK;
> +
> +	ret = rtl8365mb_vlan_port_get_framefilter(priv, port,
> +						  &prev_accepted_frame);
> +	if (ret) {
> +		dev_err(priv->dev, "Failed to get current framefilter\n");
> +		return ret;
> +	}
> +
> +	ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, vid);
> +	if (ret) {
> +		dev_err(priv->dev, "Failed to set port PVID\n");
> +		/* The write may have reached the chip before the transport
> +		 * reported an error. Restore the previous value as a best-effort
> +		 * operation.
> +		 */
> +		rollback_ret =
> +			rtl8365mb_d_vlan_port_write_pvid(priv, port, prev_pvid);
> +		if (rollback_ret)
> +			dev_err(priv->dev,
> +				"Failed to restore port PVID after write error: %pe\n",
> +				ERR_PTR(rollback_ret));
> +		return ret;
> +	}
> +
> +	/* Changing accept frame is what enables PVID (if not enabled before) */
> +	ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
> +						  RTL8365MB_FRAME_TYPE_ANY_FRAME);
> +	if (ret) {
> +		dev_err(priv->dev, "Failed to set port frame filter\n");
> +		goto undo_pvid_write;
> +	}
> +
> +	return 0;
> +
> +undo_pvid_write:
> +	rollback_ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, prev_pvid);
> +	if (rollback_ret)
> +		dev_err(priv->dev, "Failed to restore port PVID: %pe\n",
> +			ERR_PTR(rollback_ret));
> +
> +	rollback_ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
> +							   prev_accepted_frame);
> +	if (rollback_ret)
> +		dev_err(priv->dev, "Failed to restore port frame filter: %pe\n",
> +			ERR_PTR(rollback_ret));
> +	return ret;
> +}
> +
> +/**
> + * rtl8365mb_d_vlan_pvid_port_clear() - Remove a port's raw-VID PVID
> + * configuration (family D)
> + * @ds: DSA switch instance
> + * @port: port index
> + * @vid: VLAN VID for PVID
> + *
> + * Reads back the previous PVID and frame filter first so both can be restored
> + * if clearing the PVID fails partway through.
> + *
> + * Context: Can sleep. Must be called with &priv->vlan_lock held.
> + * Takes and releases &priv->map_lock.
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int rtl8365mb_d_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
> +{
> +	enum rtl8365mb_frame_ingress prev_accepted_frame =
> +		RTL8365MB_FRAME_TYPE_ANY_FRAME;
> +	struct realtek_priv *priv = ds->priv;
> +	bool filtering;
> +	u32 cur_pvid;
> +	int rollback_ret;
> +	int ret;
> +
> +	lockdep_assert_held(&priv->vlan_lock);
> +
> +	ret = regmap_read(priv->map, RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
> +			  &cur_pvid);
> +	if (ret) {
> +		dev_err(priv->dev, "Failed to read current PVID\n");
> +		return ret;
> +	}
> +	cur_pvid &= RTL8365MB_D_VLAN_PVID_CTRL_MASK;
> +
> +	/* Port is not using this VID as PVID. Nothing to remove. */
> +	if (cur_pvid != vid)
> +		return 0;
> +
> +	filtering = dsa_port_is_vlan_filtering(dsa_to_port(ds, port));
> +
> +	/* Changing accept frame is what really removes PVID. But only do
> +	 * that if VLAN filtering is enabled.
> +	 */
> +	if (filtering) {
> +		ret = rtl8365mb_vlan_port_get_framefilter(priv, port,
> +							  &prev_accepted_frame);
> +		if (ret) {
> +			dev_err(priv->dev,
> +				"Failed to get current framefilter\n");
> +			return ret;
> +		}
> +
> +		ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
> +							  RTL8365MB_FRAME_TYPE_TAGGED_ONLY);
> +		if (ret) {
> +			dev_err(priv->dev, "Failed to set port frame filter\n");
> +			goto undo_set_framefilter;
> +		}
> +	}
> +
> +	ret = rtl8365mb_d_vlan_port_write_pvid(priv, port, 0);
> +	if (ret) {
> +		dev_err(priv->dev, "Failed to set port PVID to 0\n");
> +		/* The write may have reached the chip before the transport
> +		 * reported an error. Restore the previous value as a best-effort
> +		 * operation.
> +		 */
> +		rollback_ret =
> +			rtl8365mb_d_vlan_port_write_pvid(priv, port, cur_pvid);
> +		if (rollback_ret)
> +			dev_err(priv->dev,
> +				"Failed to restore port PVID after clear error: %pe\n",
> +				ERR_PTR(rollback_ret));
> +		goto undo_set_framefilter;
> +	}
> +
> +	return 0;
> +
> +undo_set_framefilter:
> +	if (filtering) {
> +		rollback_ret = rtl8365mb_vlan_port_set_framefilter(priv, port,
> +								   prev_accepted_frame);
> +		if (rollback_ret)
> +			dev_err(priv->dev,
> +				"Failed to restore port frame filter: %pe\n",
> +				ERR_PTR(rollback_ret));
> +	}
> +	return ret;
> +}

[Severity: Low]
rtl8365mb_d_vlan_port_get_pvid() is added a few lines above and does
exactly this: it reads RTL8365MB_D_VLAN_PVID_CTRL_REG(port) and masks
the result with RTL8365MB_D_VLAN_PVID_CTRL_MASK. Here the same read and
mask are open coded into the u32 prev_pvid, and
rtl8365mb_d_vlan_pvid_port_clear() repeats them a third time into the
u32 cur_pvid.

Both values end up in rtl8365mb_d_vlan_port_write_pvid(), which takes a
u16 vid, and cur_pvid is also compared against the u16 vid argument.
Nothing misbehaves today since the mask keeps the value within 12 bits,
but the commit message says the single write helper exists so that
every path applies the same register mask. Doesn't the same reasoning
apply to the read side?

Could rtl8365mb_d_vlan_pvid_port_set() and
rtl8365mb_d_vlan_pvid_port_clear() use rtl8365mb_d_vlan_port_get_pvid()
instead, with prev_pvid and cur_pvid declared as u16? That would leave
one place that knows how the family D PVID register is read.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/9d1c4cee-d768-44a5-8a5e-bdd666391f53%40yahoo.com
