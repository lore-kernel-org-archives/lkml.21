Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946003;
	b=i3ebTqHELvdEPFqqWm29bKyQ+aWjsWdX092fQvLeAz0ItF413F0fMSwNXjHsUHNm55+E
	 xiqmVoIwWd7yeTmdLDlldHbWa4OpHOsqNXNDn3ekBNNsVn7THvupVlpgkrQ8AtUAcMHWW
	 r/ieNY6N7FZ0+wrSzU3FWeE5ElxP1vQHR3CYKKEojTsJi9OaaXFaVKqMk+h5bp2GnTPuE
	 BuyeOsDzljQZh6IdNaYbT+p4Dm5z+fY4PDgULYbvMiPhcODnNRqvO2sgiQemf5kVUIncm
	 9zvwyqPv/8xuse6u+aCPRSeSzJh/D2fDBMZy3iMz6lYPnIttG9gYVREWqX8S6vvaPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946003;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TMGUMwKDRtNZSmQd6+9KQ8nyOrO1WVuUN4XIPR/Sivg=;
	b=anwINOnK52gSeEgbiCAukaSWN4AmGvIrwxOmHByOQTjZjhJD0Shvx8WMwAOoNVsC6D2N
	 ikAe0TwdrUocRvLgvj2uwIXYhxHyyT11HOYZr7v5hs6R7dNItYLJRAJB1U6tzQrSqM7nS
	 DZSm6mFxplqabzD6NFZObIjc11AOjy5biyQlMkew3rZSAbcD6UL+WgG39OuXckK2xduyh
	 vkW1Xy7dtlDI4yEdNBsjPMlHyfFQmFA05YHtH+K1IZtstqNI7uvQPYTLHEAciZyaQI7qv
	 98XT9w88Ct7I0rC6APn1kZH6nKmzzRp64JrgCy1AnZEmzGb50ZSUzknFBZuZZLSkW5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k61lXbqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0EC606A68B;
	Thu, 10 Dec 2026 23:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k61lXbqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC2221F00A06;
	Thu, 10 Dec 2026 23:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796946003;
	bh=TMGUMwKDRtNZSmQd6+9KQ8nyOrO1WVuUN4XIPR/Sivg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k61lXbqW1yXI9PYXTTG7OY9kamR51Sc7PkHPXMc0xHPGzo39nHvqZKyM7Np5qnysf
	 Cze+cuCLagdLBLXXxxkYB3ugQCnKEF5Jq+VipKk95FER9tWXT9jBn+Jt37volBoxw8
	 jjASGLYYfK89Gg2kTNjQLSjRgQJ0LN4EH2XJOHwcoW1MqC42duvN0VTzAfZbgpaur/
	 ljR0j9x2FX4PiqhmToK3o8MVQ/pcIAf62+akYdqNd4MYqFLZh2Znx3xIXV8Zmtrava
	 h1eoa91oc1m72DCVk9dIAUNvZqFoYlOlw064YojZei3onXp1+rAjmWMfJHX1FFXitp
	 eSygmsEVfW5xg==
Subject: Re: [PATCH net-next v21 09/15] net: dsa: realtek: rtl8365mb: use raw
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
Date: Thu, 10 Dec 2026 23:40:01 +0000
Message-ID: <179694600140.3148.9384480047604502@kernel.org>
In-Reply-To: <51e2134d-5ff3-4e0e-a69a-7365036576fc@yahoo.com>
References: <51e2134d-5ff3-4e0e-a69a-7365036576fc@yahoo.com>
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

- [Low] In drivers/net/dsa/realtek/rtl8365mb_vlan.c, the error path of
  rtl8365mb_d_vlan_pvid_port_clear() is not consistent with the…
- [Low] The kernel-doc 'Context:' sections of
  rtl8365mb_d_vlan_pvid_port_set() and…

--

net: dsa: realtek: rtl8365mb: use raw VID for PVID on family D

This patch adds family D versions of the PVID get/reset/set/clear helpers.
They program a raw 12-bit VID into a per-port register at 0x0700 + port and
skip the VLAN MC table. It also clears the family D PVID registers in
rtl8365mb_vlan_setup(), and tries to restore the previous PVID when the
first PVID write reports an error.

> diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
> index b02b8aeed3cfa..5a36ca9bbe297 100644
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
> + *
> + * Context: Can sleep. Must be called with &priv->vlan_lock held.

[Severity: Low]
This isn't a bug, but should this Context: line also say "Takes and
releases &priv->map_lock."?

Both rtl8365mb_d_vlan_pvid_port_set() and
rtl8365mb_d_vlan_pvid_port_clear() call regmap_read() and
regmap_update_bits() on priv->map. They do this directly and also through
rtl8365mb_vlan_port_get_framefilter() and
rtl8365mb_vlan_port_set_framefilter().

rtl83xx_probe() creates priv->map with rtl83xx_lock() and rtl83xx_unlock()
as its lock callbacks, and those take priv->map_lock.

The kernel-doc already says this for the family C versions, for the
dispatchers, and for the two family D helpers added in this patch,
rtl8365mb_d_vlan_port_reset_pvid() and rtl8365mb_d_vlan_port_get_pvid().
The kernel-doc of rtl8365mb_d_vlan_pvid_port_clear() below leaves it out
too.

> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int rtl8365mb_d_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
> +				   struct netlink_ext_ack *extack)
> +{

[ ... ]

> +int rtl8365mb_d_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid)
> +{

[ ... ]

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
> +			return ret;
> +		}
> +	}
> +
> +	ret = regmap_update_bits(priv->map,
> +				 RTL8365MB_D_VLAN_PVID_CTRL_REG(port),
> +				 RTL8365MB_D_VLAN_PVID_CTRL_MASK, 0);
> +	if (ret) {
> +		dev_err(priv->dev, "Failed to set port PVID to 0\n");
> +		goto undo_set_framefilter;
> +	}
> +
> +	return 0;
> +
> +undo_set_framefilter:
> +	if (filtering)
> +		(void)rtl8365mb_vlan_port_set_framefilter(priv, port,
> +							  prev_accepted_frame);
> +	return ret;
> +}

[Severity: Low]
Should this error path also write cur_pvid back to the PVID register?

The commit message says:

    Because a transport error may be reported after the new PVID has reached
    the chip, also make a best-effort attempt to restore the previous PVID
    when the initial register update reports an error.

rtl8365mb_d_vlan_pvid_port_set() does this restore. Here, the PVID = 0
write can report an error even though it reached the chip. In that case
undo_set_framefilter restores only the frame filter, and the port is left
with PVID 0 and an accept-any filter.

There is a similar gap when filtering is enabled. If the TAGGED_ONLY call
to rtl8365mb_vlan_port_set_framefilter() fails, the function returns
without restoring prev_accepted_frame. If that write did land, the port has
a tagged-only filter while the PVID is still set.

The error is returned through rtl8365mb_port_vlan_del() or
rtl8365mb_port_vlan_add(), so the bridge still treats vid as the port's
PVID. A later rtl8365mb_d_vlan_pvid_port_clear(vid) would read 0 from the
register and take the early return:

	/* Port is not using this VID as PVID. Nothing to remove. */
	if ((cur_pvid & RTL8365MB_D_VLAN_PVID_CTRL_MASK) != vid)
		return 0;

rtl8365mb_vlan_port_get_pvid() would also report a PVID that differs from
the bridge's. rtl8365mb_port_vlan_filtering() would then choose the frame
filter based on the wrong PVID.

This can only happen on management bus errors, and the family C clear path
has the same rollback pattern. The code is unchanged at the end of the
series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/7e21a9eb-14f5-40b1-ab9b-c88434d294e9%40yahoo.com
