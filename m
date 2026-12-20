Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753035;
	b=nyhRNOwR4xipkwMBJtGuZS+MWxF+tZAX42w+ZCkSBJ3jIR9dpSl9/Ic5iUiS9OX8gqjg
	 gcFlY5A14+q2pj6svg2mQlSP2JguVYsE/yiCdj9c16AxEi3avMzsBfc49MEYRqzBOoZvj
	 Cj0sDm2wRqWY7QeXG9/uUqW+kXz8w23FenJLXSUb9mQPDD1EmZ3HbFFJwDVV590/JU/RK
	 W/N19ZL9eXiP+9Sl+6Yq41IOeHpkFMUmJQPeI0YFSLjQUjkSObMAl0lh5ZyXjVT1lXXZk
	 lH+BpILXC694aSrAbsJVZqaK6SMvl4s690uwwVDaBZshJaeyfTwwOuXKh/NaT9yqXUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753035;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EF4xkx6mScwbqalSZwuHkn1nGM68NDOMOCqIf6fk5Fk=;
	b=VfCgOVTf/f0pYfYyRYcL/JOywtvY+fgSvWvoIZe6o6xyO0sAXEajwKr8fkkxWislsGro
	 SpXClhlfFQ2XM/k1x9jqPPbmpvyAxNElpSOe1aqBcuPihwI7FFA20Em/z83jKfbu8p7T7
	 8sAMpZZpc3lvujiXKETTiSjR16Tytdsm5bswZTfbY/dJmlx8pwN5YAT06MYjkSI0oaUS8
	 Vy/lrkXINV6lFGZcsrodXdZUw14jx4ux2KCSWnwncQzqOMstfsYb5ORt1Gn9i7JKY1ir4
	 GzNL3/0zKFjrpphZ9RJjkSL/QHkxXL/WHKUDP53Yn/Kok+taZclHc2W4bGYPX+NNf6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzSA4fHV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DA4606A33B;
	Sun, 20 Dec 2026 07:50:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzSA4fHV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0FA71F000D9;
	Sun, 20 Dec 2026 07:50:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753034;
	bh=EF4xkx6mScwbqalSZwuHkn1nGM68NDOMOCqIf6fk5Fk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=bzSA4fHVEbMHmtq2HR8SupwrT+kDxeUm9hXNyCzp9/Yq+Q7u08It0zqQnky1PWtac
	 +eD/G6e95AtVRmDBn6TZluihGWDnqEfVmsgWRlIS7G7bC5XCQmwkDDhECmk/SnRFDc
	 vTWiTKSmgrFQFSqJ2QTjP/YOn9Afeu7DGqtyu2qRM5FvT1M3oPI1NU0J0YZRJYP3+r
	 0y8RtzwIvqowliR2EQDd2zo7YoTNO4718YdgzUVZpDRiJHrotvN2+52bZWwSa7NxEu
	 BN/qj7OvPYCoewDWWSCNMSSjNddAD7Je22+lEw6gAvxmGcwUtLjNXtv07ZwrWMbLfE
	 avNotY5f2PeiQ==
Subject: Re: [PATCH net-next v8 7/7] net: phy: mediatek: add calibration logic
 for AN7583
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, joey@tinyisr.com, naseefkm@gmail.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Sun, 20 Dec 2026 07:50:33 +0000
Message-ID: <179775303329.3147.17860824129147162384@kernel.org>
In-Reply-To: <20261216065812.1788737-8-ansuelsmth@gmail.com>
References: <20261216065812.1788737-8-ansuelsmth@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 6 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] airoha_phy_auto_select_transformer() calls
  phy_package_lock(phydev), which is…
- [High] net: phy: leaked phy_package_lock() in
  airoha_phy_auto_select_transformer()
- [Medium] The commit message says only that AN7583 gets calibration and
  tuneup "to make EEE correctly work".
- [Medium] an7583_phy_package_config_init_once() always sets
  shared->mdi_resister_type = MDI_5R (the code has a 'FIXME: Read SoC…
- [Medium] an7583_phy_package_config_init_once() stores
  shared->mdi_resister_type, shared->r50_cal_tbl and…
- [Medium] net: phy: an7583_phy_config_init() leaves base PHY 0 in
  BMCR_PDOWN
- [Medium] net: phy: an7583_phy_config_init() mis-gates idle mode power
  writes
- [Medium] net: phy: unchecked MDIO/page errors corrupt PHY registers in
  calibration
- [Low] an7583_phy_config_init() now ignores the return value of
  phy_clear_bits(phydev, MII_BMCR, BMCR_PDOWN).
- [Low] The block comment above an7583_tx_amp_compensation_tbl starts
  with "2 chip revision", but the table has no revision dimension.
- [Low] In an7583_phy_config_init(), the comment "/* RX setting for
  5R_TXMR before AN setting */" sits in the `else` branch of `if…
- [Low] net: phy: mediatek: duplicate MTK_PHY_PAGE_EXTENDED_3 definition
  in mtk.h

--

net: phy: mediatek: add calibration logic for AN7583

This commit adds AN7583-specific TX amp compensation and R50 calibration
tables. It also extends an7583_phy_config_init() to run the shared Airoha
calibration, transformer detection and TX amp compensation, followed by
AN7583 tuneup writes and EEE setup. The AN7583 probe is switched to
an7581_phy_probe() and paged register access callbacks are added.

> diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/mediatek/airoha-ge-soc.c
> index 2aa9e6b2e0b27..e83c4cd236b9c 100644
> --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> @@ -162,6 +162,107 @@ static const u8 an7581_zcal_to_r45ohm[64] = {
>  	 52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30,  28,  27,  25
>  };
>  
> +/*
> + * 2 chip revision
> + * TXMR or discrete
> + * 2 MDI type
> + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> + * 4 PHY
> + */
> +static const int an7583_tx_amp_compensation_tbl[TRANSFORMER_TYPE_MAX]
> +					       [MDI_TYPE_MAX][CALIB_CONST_TYPE_MAX][4] = {

[Severity: Low]
This isn't a bug, but is the "2 chip revision" line right here? The table
has no revision dimension. an7583_phy_package_config_init_once() also
assigns &an7583_tx_amp_compensation_tbl directly and never looks at
shared->soc_pdidr.

The comment looks like it was copied from an7581_tx_amp_compensation_tbl,
which does have a leading per-revision dimension.

[ ... ]

> @@ -896,7 +997,9 @@ static int airoha_rx_offset_cal_sw(struct phy_device *phydev)
>  	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x100, 0x0);
>  	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x145, 0x1000);
>  
> -	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6, 0x1);
> +	if (phydev->drv->phy_id == AIROHA_GPHY_ID_AN7581)
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1,
> +			      MTK_PHY_RG_ANA_CAL_RG6, 0x1);
>  
>  	phy_package_unlock(phydev);
>  
> @@ -1760,10 +1863,131 @@ static int an7581_phy_led_polarity_set(struct phy_device *phydev, int index,
>  			      MTK_PHY_LED_ON_POLARITY, val);
>  }
>  
> +static int an7583_phy_package_config_init_once(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +
> +	/* FIXME: Read SoC MDI Resister Type if available or default to 5R */
> +	shared->mdi_resister_type = MDI_5R;

[Severity: Medium]
mdi_resister_type is hardcoded to MDI_5R here. Can any of the MDI_0R data
added by this patch ever be selected? That data is:

  - an7583_zcal_to_r50ohm_0R
  - the [MDI_0R] rows of an7583_tx_amp_compensation_tbl, for both DISCRETE
    and TXMR
  - the MDI_0R branches in an7583_phy_config_init() (VEND1 0x05 = 0x0200
    for TXMR, and the 0R "100M sharp" block for DISCRETE)

A board that really uses 0R MDI resistors would get the 5R R50 table, the
5R TX amp/R50 offsets and the 5R tuneup values. For example, DISCRETE/0R
has R50 offsets of +4/+4/+6/+4, but 0 is applied instead.

The commit message doesn't say that MDI type detection is missing. Could
it mention this?

> +
> +	if (shared->mdi_resister_type == MDI_0R)
> +		shared->r50_cal_tbl = an7583_zcal_to_r50ohm_0R;
> +	if (shared->mdi_resister_type == MDI_5R)
> +		shared->r50_cal_tbl = an7583_zcal_to_r50ohm_5R;
> +	shared->tx_amp_compensation_tbl = &an7583_tx_amp_compensation_tbl;
> +
> +	return 0;
> +}
> +
>  static int an7583_phy_config_init(struct phy_device *phydev)
>  {
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +	u8 phy_offset;
> +	int ret;
> +
>  	/* BMCR_PDOWN is enabled by default */
> -	return phy_clear_bits(phydev, MII_BMCR, BMCR_PDOWN);
> +	phy_clear_bits(phydev, MII_BMCR, BMCR_PDOWN);

[Severity: Medium]
This only clears BMCR_PDOWN on phydev itself. Is that enough when
phydev isn't package offset 0?

The helpers run from airoha_phy_calib() drive the shared analog block
through the base PHY. airoha_rext_cal_sw() enables the bandgap output
with VEND2 0x100 = 0xc000 on offset 0. airoha_cal_cycle() also works
on offset 0: it sets MTK_PHY_DA_CALIN_FLAG, polls
MTK_PHY_RG_AD_CAL_CLK and reads MTK_PHY_RG_AD_CAL_COMP.

config_init runs per port from phy_attach_direct(). If port 0 is
marked unused in DT, dsa_port_setup() never creates a user port for
it, and an7583_phy_config_init() never runs on offset 0. In that case,
or when ports 1-3 attach before port 0, the base PHY still has
BMCR_PDOWN set from reset while a sibling calibrates.

airoha_rext_cal_sw() already prepares VEND1 0x5c on offset 0 for the
case where another port starts calibration first, so that ordering
seems to be expected.

If BMCR_PDOWN on the base PHY gates the bandgap or the calibration
clock, airoha_cal_cycle() would time out and fail the attach.
Otherwise the calibration would latch bogus values. Does AN7583 need
BMCR_PDOWN cleared on offset 0 before the other ports calibrate, for
example from the init_once path?

[Severity: Low]
Should the return value of phy_clear_bits() still be checked here?

Before this patch, an MDIO error while clearing BMCR_PDOWN was returned to
phy_init_hw(). Now a failed write leaves the PHY powered down, and the
function still runs the full calibration, transformer detection and
compensation sequence.

> +
> +	phy_offset = phy_package_offset(phydev);
> +
> +	if (phy_package_init_once(phydev)) {
> +		ret = an7583_phy_package_config_init_once(phydev);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
Can a sibling PHY use shared->r50_cal_tbl or
shared->tx_amp_compensation_tbl before they are set?

phy_package_init_once() is just a test_and_set_bit() on shared->flags.
an7583_phy_package_config_init_once() then stores the pointers with plain
writes and no lock. A PHY that loses the init_once race does not wait for
those stores and goes straight to:

an7583_phy_config_init()
  airoha_phy_calib()
    airoha_start_cal(phydev, TX_R50, ...)
      airoha_tx_r50_cal_sw()
        zcal_ctrl = shared->r50_cal_tbl[zcal_ctrl];

Later, airoha_phy_tx_amp_compensation() dereferences
*shared->tx_amp_compensation_tbl.

Suppose two sibling AN7583 PHYs run their first config_init at the same
time, and the winner is preempted right after setting the bit. Would the
loser then dereference NULL?

The phy_package_lock() taken later in airoha_phy_calib() doesn't help,
because the winner's stores are not made under that lock.

The mt7530 DSA switch attaches its ports one after another, so this
ordering seems unlikely in practice. The same pattern also exists for
AN7581 from the earlier series commit. Could these constant pointers be
assigned in every PHY, or the init_once work be done under
phy_package_lock()?

> +
> +	ret = airoha_phy_calib(phydev);
> +	if (ret)
> +		return ret;
> +
> +	ret = airoha_phy_auto_select_transformer(phydev);

[Severity: High]
airoha_phy_auto_select_transformer() takes phy_package_lock() and then
returns directly if any of the phy_read_mmd() calls for VEND2 0x271,
0x269 or 0x26f fails. Only the exit label calls phy_package_unlock().

phy_package_lock() is mutex_lock(&phydev->mdio.bus->shared_lock), so
a single MDIO read error here leaves the bus-wide mutex held. Every
later phy_package_lock() on that bus would then hang:

  - the sibling ports in airoha_phy_calib() and
    airoha_rx_offset_cal_sw()
  - the same PHY on resume or re-init
  - phy_package_join() and phy_package_leave(), including the devm
    teardown

The early returns can't simply jump to exit, since bmcr_tmp hasn't
been saved and nothing has been modified yet. Should they drop the
lock before returning, for example through a separate unlock label?

These returns came in with the earlier AN7581 calibration patch in the
series, but this call makes them reachable from AN7583 for the first
time.

[Severity: High]
This call makes an existing error path in
airoha_phy_auto_select_transformer() reachable for AN7583. Does that path
leave the package lock held?

drivers/net/phy/mediatek/airoha-ge-soc.c:airoha_phy_auto_select_transformer() {
	...
	phy_package_lock(phydev);

	reg_271 = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x271);
	if (reg_271 < 0)
		return reg_271;

	reg_269 = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x269);
	if (reg_269 < 0)
		return reg_269;

	reg_26f = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x26f);
	if (reg_26f < 0)
		return reg_26f;
	...
}

phy_package_lock() is mutex_lock(&phydev->mdio.bus->shared_lock). If any
of these reads fails, the bus-wide shared_lock is never released.

After that, every phy_package_lock() on that bus would block forever. That
includes airoha_phy_calib() and airoha_rx_offset_cal_sw() for sibling
PHYs, and the same PHY on resume or re-init. phy_package_join() and
phy_package_leave() on that bus take the same mutex, so they would block
too.

The early returns came in with the earlier series commit "net: phy:
mediatek: add calibration logic for AN7581". Before this patch, the AN7583
config_init only cleared BMCR_PDOWN and never reached this code.

Should these error paths call phy_package_unlock() before returning?

> +	if (ret)
> +		return ret;
> +
> +	ret = airoha_phy_tx_amp_compensation(phydev);
> +	if (ret)
> +		return ret;
> +

[Severity: Medium]
airoha_phy_calib(), airoha_phy_auto_select_transformer() and this
function now run on AN7583. Their MDIO error handling looks like it
can corrupt registers rather than fail.

In airoha_phy_tx_amp_compensation(), the ten phy_read_mmd() results
are stored in u16 locals such as reg_1e_12_read without a < 0 check.
On an MDIO error, -EIO becomes 0xfffb. That value is combined with the
an7583_tx_amp_compensation_tbl offsets and written back to VEND1 0x12,
0x16 to 0x19, 0x20 to 0x22, 0x174 and 0x175. The function still
returns 0.

The same problem exists with bmcr_tmp and dev1e_145_tmp in
airoha_tx_offset_cal_sw(), airoha_tx_r50_cal_sw() and
airoha_phy_auto_select_transformer(). The phy_read(phydev, MII_BMCR)
result is truncated to u16 and written back unconditionally on exit.
An error therefore becomes a MII_BMCR write with BMCR_RESET,
BMCR_LOOPBACK, BMCR_PDOWN and BMCR_ISOLATE set.

airoha_phy_auto_select_transformer() also calls __mtk_tr_modify()
right after phy_select_page(phydev, MTK_PHY_PAGE_EXTENDED_52B5)
without checking that oldpage >= 0. If the page select fails, the
token ring writes to registers 0x10-0x12 land on whatever page is
currently selected. phy_write_paged() shows the expected pattern. The
phy_restore_page() return value is ignored as well.

Could these reads and page selects be checked and the errors
propagated, instead of writing back truncated errnos?

[ ... ]

> +	if (shared->transformer_type[phy_offset] == TXMR) {
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0881);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0881);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0881);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0881);
> +
> +		if (shared->mdi_resister_type == MDI_5R)
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0205);
> +		else
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0200);
> +	} else {
> +		if (shared->mdi_resister_type == MDI_5R) {
> +			/* RX setting for 5R_TXMR before AN setting */
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe7, 0x6666);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe9, 0x0003);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xfe, 0x0006);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe6, 0x1111);

[Severity: Low]
The comment says 5R_TXMR, but this branch only runs when
transformer_type[phy_offset] is not TXMR.

airoha_phy_auto_select_transformer() sets transformer_type = val < 0xe0,
where DISCRETE is 0 and TXMR is 1. So these RX writes only happen on 5R
DISCRETE ports.

In an7581_phy_config_init(), the same comment covers writes that run for
every transformer type. Is the comment stale here, or are the TXMR and
DISCRETE branches swapped?

[ ... ]

> +	/* EEE setting */
> +	phy_write_mmd(phydev, MDIO_MMD_AN, MDIO_AN_EEE_ADV, 0);

[ ... ]

> +	return an7581_phy_config_init_eee(phydev);
>  }
>  
>  static int en7528_phy_config_init(struct phy_device *phydev)
> @@ -1812,13 +2036,15 @@ static struct phy_driver mtk_socphy_driver[] = {
>  		PHY_ID_MATCH_EXACT(AIROHA_GPHY_ID_AN7583),
>  		.name		= "Airoha AN7583 PHY",
>  		.config_init	= an7583_phy_config_init,
> -		.probe		= airoha_phy_probe,
> +		.probe		= an7581_phy_probe,

[Severity: Medium]
The commit message describes this as adding calibration and tuneup "to
make EEE correctly work". The patch also seems to make three user-visible
changes for AN7583 that the message doesn't mention.

First, EEE is now off by default. an7583_phy_config_init() writes
MDIO_AN_EEE_ADV = 0 and then returns an7581_phy_config_init_eee(). On the
first init, that function does:

	if (!priv->eee_default_set) {
		linkmode_zero(phydev->advertising_eee);
		phydev->eee_cfg.eee_enabled = false;
		priv->eee_default_set = true;
	}

Before, the AN7583 config_init only cleared BMCR_PDOWN, so EEE followed
the phylib default.

Second, switching .probe from airoha_phy_probe to an7581_phy_probe adds
this:

	phydev->master_slave_set = MASTER_SLAVE_CFG_MASTER_PREFERRED;

As a result, every AN7583 port now advertises a master preference in
1000BASE-T autoneg.

Third, the airoha_rx_offset_cal_sw() hunk above now does the
MTK_PHY_RG_ANA_CAL_RG6 = 0x1 write only for AIROHA_GPHY_ID_AN7581. No
reason is given for why AN7583 has to skip it.

Could the commit message describe these changes?

[ ... ]

> @@ -1760,10 +1863,131 @@ static int an7581_phy_led_polarity_set(struct phy_device *phydev, int index,
>  			      MTK_PHY_LED_ON_POLARITY, val);
>  }
>  
> +static int an7583_phy_package_config_init_once(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +
> +	/* FIXME: Read SoC MDI Resister Type if available or default to 5R */
> +	shared->mdi_resister_type = MDI_5R;
> +
> +	if (shared->mdi_resister_type == MDI_0R)
> +		shared->r50_cal_tbl = an7583_zcal_to_r50ohm_0R;
> +	if (shared->mdi_resister_type == MDI_5R)
> +		shared->r50_cal_tbl = an7583_zcal_to_r50ohm_5R;
> +	shared->tx_amp_compensation_tbl = &an7583_tx_amp_compensation_tbl;
> +
> +	return 0;
> +}
> +
>  static int an7583_phy_config_init(struct phy_device *phydev)
>  {
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +	u8 phy_offset;
> +	int ret;
> +
>  	/* BMCR_PDOWN is enabled by default */
> -	return phy_clear_bits(phydev, MII_BMCR, BMCR_PDOWN);
> +	phy_clear_bits(phydev, MII_BMCR, BMCR_PDOWN);
> +
> +	phy_offset = phy_package_offset(phydev);
> +
> +	if (phy_package_init_once(phydev)) {
> +		ret = an7583_phy_package_config_init_once(phydev);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	ret = airoha_phy_calib(phydev);
> +	if (ret)
> +		return ret;
> +
> +	ret = airoha_phy_auto_select_transformer(phydev);
> +	if (ret)
> +		return ret;
> +
> +	ret = airoha_phy_tx_amp_compensation(phydev);
> +	if (ret)
> +		return ret;
> +
> +	/* Enable Idle Mode Power Setting */
> +	if (phy_offset == 0) {
> +		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x268, 0x07F1);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x703, 0x3111);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x271, 0x3C24);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x701, 0x1023);
> +	}
> +
> +	if (shared->transformer_type[phy_offset] == TXMR) {
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0881);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0881);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0881);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0881);
> +
> +		if (shared->mdi_resister_type == MDI_5R)
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0205);
> +		else
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0200);
> +	} else {
> +		if (shared->mdi_resister_type == MDI_5R) {
> +			/* RX setting for 5R_TXMR before AN setting */
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe7, 0x6666);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe9, 0x0003);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xfe, 0x0006);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe6, 0x1111);
> +			/* 100M sharp */
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0c86);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0c86);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0c86);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0c86);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x01, 0x01cb);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x02, 0x01c2);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x03, 0x0108);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x04, 0x0211);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0205);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x06, 0x0387);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x07, 0x03ce);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x08, 0x03c8);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0b, 0x0005);
> +		} else {
> +			/* 100M sharp */
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0886);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0886);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0886);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0886);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00, 0x0195);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x01, 0x01cb);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x02, 0x01c2);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x03, 0x0108);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x04, 0x0211);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0205);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x06, 0x0387);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x07, 0x03ce);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x08, 0x03c3);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0a, 0x0010);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0b, 0x0005);
> +		}
> +	}
> +
> +	/* RX Setting */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3c, 0xc000);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3d, 0x0000);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3e, 0xc000);
> +
> +	/* EEE setting */
> +	phy_write_mmd(phydev, MDIO_MMD_AN, MDIO_AN_EEE_ADV, 0);
> +
> +	/* 10M settings */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x1a3, 0x00d2);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x1a4, 0x010e);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x27b, 0x1177);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x27c, 0x0808);
> +
> +	phy_write_paged(phydev, MTK_PHY_PAGE_EXTENDED_3, 0x14, 0x190);
> +	phy_write_paged(phydev, MTK_PHY_PAGE_EXTENDED_1, 0x14, 0x3a18);
> +
> +	/* EEE keep only Pair A ON */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x630, 0x006E);
> +
> +	return an7581_phy_config_init_eee(phydev);
>  }
>  
>  static int en7528_phy_config_init(struct phy_device *phydev)

[Severity: Medium]
Are all four of these registers really package global?

They are only written when phy_offset == 0, and through phy_write_mmd()
on phydev itself. VEND2 0x271 is treated as per-port elsewhere:
airoha_phy_auto_select_transformer() reads, modifies and restores it
on every PHY, and an7581_phy_config_init() writes both 0x271 and 0x268
unconditionally for each port. If 0x268 and 0x271 are per-port on
AN7583 as well, ports 1-3 never get the idle mode power setting.

Some of these registers may really be package global (0x701 and
0x703?). Those are only written when port 0 itself is attached. If
port 0 is unused in DT, its config_init never runs and the setting is
skipped for the whole package. If ports 1-3 attach first, they run
before it is applied.

Should the per-port registers be written on every PHY? The global
ones could be written to offset 0 from the init_once path, similar to
how airoha_rext_cal_sw() prepares the base PHY with
__phy_package_write_mmd(phydev, 0, ...).

[ ... ]

> diff --git a/drivers/net/phy/mediatek/mtk.h b/drivers/net/phy/mediatek/mtk.h
> --- a/drivers/net/phy/mediatek/mtk.h
> +++ b/drivers/net/phy/mediatek/mtk.h
> @@ -13,6 +13,7 @@
>  
>  #define MTK_EXT_PAGE_ACCESS			0x1f
>  #define MTK_PHY_PAGE_EXTENDED_1			0x0001
> +#define MTK_PHY_PAGE_EXTENDED_3			0x0003
>  #define MTK_PHY_PAGE_STANDARD			0x0000
>  #define MTK_PHY_PAGE_EXTENDED_52B5		0x52b5
>  

[Severity: Low]
This isn't a bug, but is this define needed? airoha-ge-soc.c already
includes mtk-ge-soc.h, which defines MTK_PHY_PAGE_EXTENDED_3 as 0x0003.
mtk-ge.c also has its own local definition with the same value, and it
includes mtk.h too.

An identical redefinition is legal C, so nothing breaks, but the
value now lives in three places. When MTK_PHY_PAGE_EXTENDED_1 was
moved into mtk.h, the local copy in mtk-ge.c was removed at the same
time.

Could this either drop the mtk.h hunk, or remove the copies from
mtk-ge-soc.h and mtk-ge.c?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216065812.1788737-1-ansuelsmth%40gmail.com
