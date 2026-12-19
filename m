Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723484;
	b=xWtbY+q4r4/4shQZ8tMHVcwoGB25Rf4p+wk9rhtFHiQXz4LV8Sm2aBl898MO17DbOeeR
	 tPQZ6NCMZNhp4YfSEtfo1nouoUnXH5zNuoLqqCX4jTJvPtGthG+9QgLy7y6x0ZRoDhYBR
	 xVTd4ipxQXPLtDJHv1xJkA6U5MeQq7QIl7ijO4bPJGLzLu2vw3ezTQl0QWelMGmcDtL3j
	 XpUtH/gBxsasv6qZp6GZPfdsrgs7oHTSdC+wsz10864eBR9zrAk1APF3Uc9Po92tXlQQz
	 n5tMwjObsWfg0IMP71/tPnHcpM6bxwuwWfSlagAsW20Jy/0Qat6hv3NelMfihSQ9gIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723484;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VcOKpawDBlK60GN5T0IUx6TDJjhXrarlIP8g/wuOzhs=;
	b=n3M5/zwzF5WIOIfAjHQgUM1kLsA85Wiu+KhXJH4ZfrMubNuzZVde5x6hUJRJEeQYpIu5
	 AqZXgMDH0yCZ5nEqxJmMRiMeG360gf1QxyI/wJeAunMOQ6X0iRolKhW0c3wfNH700hFlQ
	 y47s+0LayU8slb128abBEZh0M5gxQgQWEOetI9/+5tqVi2ZhhLp+y8EQqnUEDWlhM2Xmy
	 xe/XMHB6adFKXjZx8iD38Rpap+Pxsi+zEuLl8H2bABuIQDV8mLQlpQQPyk9a1EP792V82
	 En1VXQFrobUwPXLcd1WmFRaMk/S1b6lWNhQqdjtNumCn6rIFZtOjZyZaV1AOMNh5BGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJA2ENDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780C6606A336;
	Sat, 19 Dec 2026 23:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hJA2ENDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7315D1F000DA;
	Sat, 19 Dec 2026 23:38:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797723484;
	bh=VcOKpawDBlK60GN5T0IUx6TDJjhXrarlIP8g/wuOzhs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hJA2ENDbH8CHm5kPQ8STy0ogUH4ZS5tx1AjsW7aoqWhV1QD42dJS0s0HkY6vh/HLd
	 Hqobv1SAArDPvxQ7gkUqndF6ZrFYCF9pfwbFpBbfnUUrMklDdErp2JqNlR5pACiYci
	 xhRKgc2C9o8AqBLk0BiRQhS10YWdpQZ9LehaIu3ScgYQUBK6ebjAakxjlIdKWVb4FD
	 wrfoz9Mk3ZWffN0+RTkuS7Tw26CbnPPO9eZT7MqL9tbjALiBY7rrSHYkltFX0X4rmr
	 qsnNXfQWLo0n0R7oLl76T8xPuEFw7Mq+NUAq+ePt6uBey+LgvsYf2kL/raw0UWwujm
	 ZR4QrbfcROGug==
Subject:
 Re: [PATCH net-next v3 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
From: netdev-bot+sashiko@kernel.org
To: wafgo01@gmail.com
Cc: netdev@vger.kernel.org, florian.fainelli@broadcom.com,
 jonas.gorski@gmail.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linux@armlinux.org.uk, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Sat, 19 Dec 2026 23:38:03 +0000
Message-ID: <179772348305.3147.11097326404358903705@kernel.org>
In-Reply-To: <20261216220536.320251-5-wafgo01@gmail.com>
References: <20261216220536.320251-5-wafgo01@gmail.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new b53_serdes_53134_config()
  (drivers/net/dsa/b53/b53_serdes.c:86-158) handles errors…
- [Medium] net: dsa: b53: b53_serdes_an_restart() unguarded for BCM53134
- [Medium] net: dsa: b53: incomplete MISC1 speed mask check in
  b53_serdes_53134_config()

--

net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G

This commit uses the existing b53_serdes PCS from the MDIO driver to set
up the BCM53134 IMP SerDes. It reaches the SerDes through the port 4 MII
page. It also adds a 53134 specific pcs_config sequence, taken from the
vendor driver, that forces 2.5G fiber mode, restarts the PLL sequencer and
polls for PLL lock.

> diff --git a/drivers/net/dsa/b53/b53_serdes.c b/drivers/net/dsa/b53/b53_serdes.c
> index 7460122f6abca..bf0394cfaeeac 100644
> --- a/drivers/net/dsa/b53/b53_serdes.c
> +++ b/drivers/net/dsa/b53/b53_serdes.c

[ ... ]

> @@ -22,19 +23,31 @@ static inline struct b53_pcs *pcs_to_b53_pcs(struct phylink_pcs *pcs)

[ ... ]

>  static u16 b53_serdes_read_blk(struct b53_device *dev, u8 offset, u16 block)
>  {
> +	u8 page = b53_serdes_page(dev);
>  	u16 value;
>  
> -	b53_write16(dev, B53_SERDES_PAGE, B53_SERDES_BLKADDR, block);
> -	b53_read16(dev, B53_SERDES_PAGE, offset, &value);
> +	b53_write16(dev, page, B53_SERDES_BLKADDR, block);
> +	b53_read16(dev, page, offset, &value);
>  
>  	return value;
>  }

[ ... ]

> @@ -65,6 +80,83 @@ static u16 b53_serdes_read(struct b53_device *dev, u8 lane,
>  	return b53_serdes_read_blk(dev, offset, block);
>  }
>  
> +/* Force the BCM53134 IMP SerDes to 2.5G fiber mode, sequence from the
> + * vendor driver.
> + */
> +static int b53_serdes_53134_config(struct b53_device *dev, u8 lane,
> +				   phy_interface_t interface)
> +{

[ ... ]

> +	/* do not restart the PLL when it already runs at 2.5G */
> +	ret = b53_read16(dev, B53_53134_SGMII_PAGE, B53_53134_SGMII_STATUS,
> +			 &sts);
> +	if (ret)
> +		return ret;
> +	ctrl = b53_serdes_read(dev, lane, B53_SERDES_DIGITAL_MISC1,
> +			       SERDES_DIGITAL_BLK);
> +	if ((sts & SGMII_STATUS_PLL_LOCK) && (ctrl & MISC1_FORCE_2P5G))
> +		return 0;
> +

[Severity: Medium]
The skip check only tests MISC1_FORCE_2P5G, which is BIT(4) of
DIGITAL_MISC1. The MISC1 definitions for this SerDes block in bnx2.h
and bnx2x_reg.h treat bit 4 as FORCE_SPEED_SEL and bits [3:0] as the
forced speed code. A code of 0 selects 2.5G and other values select
other forced speeds. Is the layout the same on the BCM53134?

If it is, the check also passes when firmware left some other forced
speed selected with the PLL locked. b53_serdes_53134_config() then
returns 0 without touching the SerDes, and the IMP port does not run
at 2.5G. The write further down already produces the right value,
because MISC1_REFCLK_SEL_50MHZ | MISC1_FORCE_2P5G clears bits [3:0].
Only the early return is too loose.

A read of 0xffff also passes the check. b53_mdio_read16() returns 0
and stores whatever mdiobus_read_nested() returned. On a floating bus
both SGMII_STATUS_PLL_LOCK in sts and bit 4 in ctrl then read as set.

Would it be more robust to compare (ctrl & GENMASK(4, 0)) against
MISC1_FORCE_2P5G, and maybe also require SGMII_STATUS_SPD_2P5G in sts?
Defining the speed field and the select bit separately in b53_serdes.h
would also make the intent clearer.

[ ... ]

> +	ctrl = b53_serdes_read(dev, lane, B53_SERDES_XGXS_CONTROL,
> +			       SERDES_XGXSBLK0_BLK);
> +	ctrl &= ~XGXS_CONTROL_START_SEQ;
> +	b53_serdes_write(dev, lane, B53_SERDES_XGXS_CONTROL,
> +			 SERDES_XGXSBLK0_BLK, ctrl);

[Severity: Medium]
b53_serdes_53134_config() checks the return codes of its direct
b53_read16(), b53_read32() and b53_write32() calls. Its SerDes block
accesses go through b53_serdes_read() and b53_serdes_write(), and those
return no status. What happens to these accesses on an MDIO error?

The path is:

phylink_pcs_config()->b53_serdes_config()->b53_serdes_53134_config()
  ->b53_serdes_read()->b53_serdes_read_blk()

b53_serdes_read_blk() ignores errors from both the BLKADDR write and the
data read. If b53_mdio_op() fails, b53_mdio_read16() returns before it
writes *val. That happens when the page or address write fails, or when
the completion poll times out with -EIO:

drivers/net/dsa/b53/b53_mdio.c:b53_mdio_read16() {
	ret = b53_mdio_op(dev, page, reg, REG_MII_ADDR_READ);
	if (ret)
		return ret;

	*val = mdiobus_read_nested(bus, BRCM_PSEUDO_PHY_ADDR, REG_MII_DATA0);
	...
}

b53_serdes_read_blk() then returns the uninitialized stack variable value.

Can this write garbage into XGXSCONTROL? ctrl comes from that unchecked
read. Every bit except START_SEQ is then written back twice around the
PLL sequencer restart:

	ctrl &= ~XGXS_CONTROL_START_SEQ;
	b53_serdes_write(..., SERDES_XGXSBLK0_BLK, ctrl);
	...
	ctrl |= XGXS_CONTROL_START_SEQ;
	b53_serdes_write(..., SERDES_XGXSBLK0_BLK, ctrl);

The skip check above depends on the same kind of read. If the MISC1 read
fails, the garbage value may still satisfy (ctrl & MISC1_FORCE_2P5G).
b53_serdes_53134_config() would then return 0 to phylink without
configuring the SerDes. The IMP port stays at reset defaults and passes no
traffic.

The block select and the data access are two separate writes. Suppose the
BLKADDR write is dropped but the data write succeeds. The data then goes
to whichever block was selected last. This sequence switches between
0x8000, 0x8300, 0x8340 and 0xffe0, so the write could land in an
unrelated SerDes register.

The data phase in b53_mdio_read16() has a related problem.
mdiobus_read_nested() returns an int, and an errno such as -EIO becomes
0xfffb when it is stored in the u16. That value has SGMII_STATUS_PLL_LOCK
(bit 11) set. Could the lock poll later in this function, and the skip
check above, then report a PLL lock the hardware never reported?

	do {
		ret = b53_read16(dev, B53_53134_SGMII_PAGE,
				 B53_53134_SGMII_STATUS, &sts);
		if (ret)
			return ret;
		if (sts & SGMII_STATUS_PLL_LOCK)
			break;
		...
	} while (--timeout);

Should b53_serdes_read() and b53_serdes_write() return errors here? Then
b53_serdes_53134_config() could fail the pcs_config call instead of
returning 0 with a misconfigured SerDes.

[ ... ]

> @@ -156,7 +272,18 @@ void b53_serdes_link_set(struct b53_device *dev, int port, unsigned int mode,
>  }
>  EXPORT_SYMBOL(b53_serdes_link_set);
>  
> +static unsigned int b53_serdes_inband_caps(struct phylink_pcs *pcs,
> +					   phy_interface_t interface)
> +{
> +	/* the BCM53134 IMP SerDes is forced to 2.5G, no in-band AN */
> +	if (pcs_to_b53_pcs(pcs)->dev->chip_id == BCM53134_DEVICE_ID)
> +		return LINK_INBAND_DISABLE;
> +
> +	return 0;
> +}
> +
>  static const struct phylink_pcs_ops b53_pcs_ops = {
> +	.pcs_inband_caps = b53_serdes_inband_caps,
>  	.pcs_get_state = b53_serdes_get_state,
>  	.pcs_config = b53_serdes_config,
>  	.pcs_an_restart = b53_serdes_an_restart,

[Severity: Medium]
b53_serdes_inband_caps() now returns LINK_INBAND_DISABLE for the
BCM53134, and the commit message says in-band mode should still work
by polling the SGMII status register. b53_serdes_an_restart() has no
BCM53134 check, though. What happens when the CPU port uses managed =
"in-band-status" with 2500base-x?

phylink_parse_mode() sets the Autoneg bit in pl->supported, and it
ends up in pl->link_config.advertising. b53_pcs_ops has no
pcs_validate() that would clear it. phylink_pcs_neg_mode() then picks
PHYLINK_PCS_NEG_INBAND_DISABLED, but pl->act_link_an_mode stays
MLO_AN_INBAND. phylink_pcs_an_restart() checks the Autoneg advertising
bit, phy_interface_mode_is_8023z() and act_link_an_mode. It does not
check pcs_neg_mode. So on start the path is:

phylink_start()->phylink_mac_initial_config()->phylink_major_config()
  ->phylink_pcs_an_restart()->b53_serdes_an_restart()

That sets BMCR_ANRESTART in the SERDES_MII_BLK BMCR right after
b53_serdes_53134_config() forced the SerDes to 2.5G without in-band AN.

The early return in b53_serdes_53134_config() makes this worse. If CFE
left the PLL locked at 2.5G, the BMCR is never rewritten, so whatever
ANENABLE state CFE left there is still set when the restart bit is
written. Could that disturb a link that was already up? Even when the
full sequence ran, this is a register write that contradicts what
b53_serdes_inband_caps() reports.

With the fixed-link setup from the commit message,
phylink_autoneg_inband() is false and this path is skipped. Should
b53_serdes_an_restart() return early for BCM53134_DEVICE_ID, the same
way b53_serdes_config() and b53_serdes_get_state() do?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216220536.320251-1-wafgo01%40gmail.com
