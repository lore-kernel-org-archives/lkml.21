Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753033;
	b=fY+lzz/NJIKNs1fFNFYWmAeXWUXrFmYET8uUWBQw9M3iZdKBJ4jExQKXaec78CUcwX8N
	 6GOV8FS4oYFeHqgV3oQdfVfnvy/O3vdCl6rQosGW4R0T7L9GTnfOFcy8O0e2hNP2X1D77
	 EzRzaPLWMbvcgne/ZULv/qpA0WpB/V2g5ZaYOMZ9DIFuVq1ILz04G2fFwdZccqiuGwmDp
	 HR2xPV4Yo0qJ8VGHHgI6PpjxC6rYOCvfg5vVS40/eCbH7CepkAm5oMixyURPV1wWQ7ptu
	 8K5St4VIcmVqTzvKAmBA7C5knii/tMxL4Bk/k4zSJFApqH090sJYAKKOuVK3HpRxVPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753033;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lyBKGJwWosGSoDn+4YgrlGPPYjhhqxa90zjuFLHbqcE=;
	b=E6XHqFbTFIYv9jeDbkmBRnJngenMoLU/ftOfMaFH0EMIfi2TSHWBcRjfcXLoJCltvQ1S
	 mC/nF7srHNfa5h8msN2fbmpka2HCDqNXSpz/RISnUiAazktHjZWn7eTfmqWeuyUHqvYGy
	 he+08YHTiPCJUY8X/D4i4e+3/uFKWFLrWU9vJ3FW0ZMVvIPqePQSrIUU005wZvj3l/2vD
	 40NwqgF5Guj59s8EZE0tIVVJQ5XxJopYatPplNS+Fzuxofv1iXZY4Fj+eqyi4Np/Pg1oo
	 BFYC9iE7dMq4/tFVMjEmma0ic8Y7RPlfkr0PNhc/kjbnWcPhBUbwfg8WSV+BX/i4gsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrBuhRut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F983606A33C;
	Sun, 20 Dec 2026 07:50:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UrBuhRut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8291F000DE;
	Sun, 20 Dec 2026 07:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753033;
	bh=lyBKGJwWosGSoDn+4YgrlGPPYjhhqxa90zjuFLHbqcE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UrBuhRutyLfKQbwdiRgSs0/CyvL4iBZ21r9xa/wuQIVQbKYZyMaZfIPQFJnmRCEdG
	 RGO/OG6kYcmA8BoNnWrLFZn4O5vt/uUk88myvdwYtvITM+qH1h5GRjmumvfzIuGluE
	 ZPrr2Hl2Wux+6xP8wBSSSODNTy9uXHKgfzMM1VFAz7fwltSanqW33Zr6I2mqFfHb2g
	 RN6YDk4UhmY4hwe/hW1AZqFVBRAushj6XBE49CFgSsNmara45ZOTw+0sIeEWtNrh18
	 XS4heoMvea4XtlyVL6jnKSOG68lW79YVFs9AIQUjJlpaO2TcUPHEgTiB7QM1xKv1Rz
	 XCBcxKl/KOlIQ==
Subject: Re: [PATCH net-next v8 6/7] net: phy: mediatek: add calibration logic
 for AN7581
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, joey@tinyisr.com, naseefkm@gmail.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Sun, 20 Dec 2026 07:50:31 +0000
Message-ID: <179775303151.3147.5191445071898791542@kernel.org>
In-Reply-To: <20261216065812.1788737-7-ansuelsmth@gmail.com>
References: <20261216065812.1788737-7-ansuelsmth@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 18 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 8 · Low: 9

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] airoha_phy_auto_select_transformer() leaks the package mutex.
- [Medium] Several MDIO reads are stored into u16 without checking for an
  error, and the value is later written back to hardware.
- [Medium] The patch silently turns EEE off by default on AN7581.
- [Medium] The new an7581_phy_probe() wrapper sets
  phydev->master_slave_set = MASTER_SLAVE_CFG_MASTER_PREFERRED (line…
- [Medium] airoha_phy_probe() joins every EN7528, AN7581 and AN7583 PHY
  to a PHY package with a hardcoded base address of…
- [Medium] Shared package fields (tx_amp_compensation_tbl, r50_cal_tbl,
  soc_pdidr, mdi_resister_type) are filled in by…
- [Medium] an7581_phy_config_init() reruns the full software calibration
  (TX R50, TX offset and TX amp for four pairs, each a sweep of up to…
- [Medium] Each port's calibration reprograms analog blocks on the base
  PHY (package offset 0, address 9).
- [Medium] net: phy: mediatek: unchecked phy_select_page() in AN7581
  calibration
- [Low] Calibration state is left set on the base PHY.
- [Low] airoha_tx_offset_cal_sw() has no saturation handling.
- [Low] The saturation check after each calibration sweep cannot tell a
  real transition at the boundary from hitting the bound with no…
- [Low] airoha_tx_amp_cal_sw() forces BMCR to 1000/FD without saving the
  old value.
- [Low] Transformer detection forces VEND1 0xc9 to 0xffff (line 1087),
  then 'restores' it to 0x0fff (line 1145) without ever reading the…
- [Low] an7581_phy_package_config_init_once() always sets
  shared->mdi_resister_type = MDI_5R, with no detection, DT property or…
- [Low] The patch adds MODULE_VERSION("01.01.20260306") to an in-tree
  netdev PHY driver, 'as suggested by Airoha'.
- [Low] The patch adds `#define MTK_PHY_PAGE_EXTENDED_1 0x0001` to mtk-
  ge-soc.h (line 16), but mtk.h line 15 already defines the same macro.
- [Low] net: phy: mediatek: sleep > timeout under mdio_lock in
  airoha_cal_cycle()

--

net: phy: mediatek: add calibration logic for AN7581

This adds software calibration (REXT, TX R50, TX offset, TX amp and RX
offset), transformer detection and TX amp compensation tables for the
Airoha AN7581 built-in PHY. These come with a large set of tuning register
writes in a new config_init. All Airoha SoC PHYs now join a PHY package
with a hardcoded base address of 0x9, and a MODULE_VERSION string is added.

> diff --git a/drivers/net/phy/mediatek/airoha-ge-soc.c b/drivers/net/phy/mediatek/airoha-ge-soc.c
> index 21bc9de8352a1..2aa9e6b2e0b27 100644
> --- a/drivers/net/phy/mediatek/airoha-ge-soc.c
> +++ b/drivers/net/phy/mediatek/airoha-ge-soc.c
> @@ -1,16 +1,1700 @@

[ ... ]

> +static int airoha_cal_cycle(struct phy_device *phydev, unsigned int addr_offset,
> +			    int devad, u32 regnum, u16 mask, u16 cal_val)
> +{
> +	int reg_val;
> +	int ret;
> +
> +	phy_lock_mdio_bus(phydev);
> +
> +	__phy_package_modify_mmd(phydev, addr_offset, devad, regnum, mask, cal_val);
> +
> +	__phy_package_set_bits_mmd(phydev, addr_offset, MDIO_MMD_VEND1,
> +				   MTK_PHY_RG_AD_CALIN, MTK_PHY_DA_CALIN_FLAG);
> +
> +	__phy_package_set_bits_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_AD_CALIN,
> +				   MTK_PHY_DA_CALIN_FLAG);

[Severity: Medium]
Every port's calibration sets MTK_PHY_DA_CALIN_FLAG on the base PHY
(package offset 0, address 9) and reads the comparator result from it.

airoha_tx_offset_cal_sw(), airoha_tx_amp_cal_sw() and
airoha_tx_r50_cal_sw() also enable the bandgap output on that PHY. They
also rewrite its RG0, RG1 and RG6 calibration bits:

    __phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0xc000);

This runs whenever any port goes through phy_init_hw(), for example when
another port is attached or resumed.

What happens to port 0 if it has link and is passing traffic at that
point? What if it is powered down with BMCR_PDOWN, which this family
enables by default? The package lock stops two calibrations from
overlapping, but nothing seems to check the state of port 0's own
datapath. The hardware effect of toggling these enables on a live PHY is
not documented, so this may turn out to be harmless.

> +
> +	ret = __phy_package_read_mmd_poll_timeout(phydev, 0, MDIO_MMD_VEND1,
> +						  MTK_PHY_RG_AD_CAL_CLK, reg_val,
> +						  reg_val & MTK_PHY_DA_CAL_CLK, 500,
> +						  ANALOG_INTERNAL_OPERATION_MAX_US,
> +						  false);
> +	if (ret) {
> +		phydev_err(phydev, "Calibration cycle timeout\n");
> +		goto exit;
> +	}
> +
> +	__phy_package_clear_bits_mmd(phydev, addr_offset, MDIO_MMD_VEND1, MTK_PHY_RG_AD_CALIN,
> +				     MTK_PHY_DA_CALIN_FLAG);
> +
> +	__phy_package_clear_bits_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_AD_CALIN,
> +				     MTK_PHY_DA_CALIN_FLAG);

[Severity: Low]
This poll runs with bus->mdio_lock held. airoha_cal_cycle() takes
phy_lock_mdio_bus() at the top and only drops it at exit. The sleep
interval is 500 us, but the timeout is
ANALOG_INTERNAL_OPERATION_MAX_US, which is 20 us.

With those values, read_poll_timeout() reads MTK_PHY_RG_AD_CAL_CLK
once. If MTK_PHY_DA_CAL_CLK is not set yet, it then sleeps in
usleep_range(126, 500). The 20 us deadline has always passed by then,
so it reads once more and returns -ETIMEDOUT if the bit is still clear.
The real wait is a single sleep of up to 500 us, and the timeout value
does not bound anything.

That sleep happens with the whole MDIO bus locked. airoha_cal_cycle()
runs for every step of the REXT, TX R50, TX offset and TX amp sweeps,
for four pairs and up to four ports per package. Every other user of
the bus waits behind it each time. That includes the state machines of
the other ports, ethtool and LED updates.

cal_cycle() in mtk-ge-soc.c uses the same 500/20 values, but through
phy_read_mmd_poll_timeout(), which drops the bus lock between reads.

Is 20 us the real bound for DA_CAL_CLK? If so, could the poll use a
sleep that fits inside it? If the clock can take longer, should the
timeout be raised to match?

Every caller already holds phy_package_lock(). Could the bus lock
also be released around the poll, as cal_cycle() does?

[Severity: Low]
On the poll timeout path, the goto exit skips both clear_bits calls, so
MTK_PHY_DA_CALIN_FLAG stays set on the target port and on port 0. Should
the flag be cleared before exiting?

airoha_rext_cal_sw() leaves similar state behind. It sets this on port 0:

    /* BG voltage output */
    __phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0xc000);
    /* tst_mode2 */
    __phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0xff, 0x2);

It also sets RG0 to CKINV | ANA_CALEN | REXT_CALEN. Both of its -EINVAL
returns leave all of this in place.

Even on success, VEND2 0xff is never written back. This is the only write
to it in the driver. Is port 0 meant to stay in tst_mode2 after REXT
calibration, or is a restore missing?

[ ... ]

> +	while (zcal_ctrl > 0 &&
> +	       zcal_ctrl < FIELD_MAX(MTK_PHY_RG_REXT_ZCAL_CTRL_MASK)) {
> +		zcal_ctrl += calibration_polarity;
> +
> +		ret = airoha_cal_cycle(phydev, 0, MDIO_MMD_VEND1,
> +				       MTK_PHY_RG_ANA_CAL_RG5,
> +				       MTK_PHY_RG_REXT_ZCAL_CTRL_MASK, zcal_ctrl);

[ ... ]

> +		if (ret != first_calib)
> +			break;
> +	}
> +
> +	if (ret < 0) {
> +		phydev_err(phydev, "REXT SW calibration failed.\n");
> +		return -EINVAL;
> +	}
> +
> +	if (zcal_ctrl == 0 ||
> +	    zcal_ctrl == FIELD_MAX(MTK_PHY_RG_REXT_ZCAL_CTRL_MASK)) {
> +		zcal_ctrl = 32;
> +		phydev_err(phydev, "REXT SW calibration saturation. Defaulting to %x.\n",
> +			   zcal_ctrl);
> +	}

[Severity: Low]
Can this check tell a real transition at the rail from a sweep that never
flipped? The loop above breaks on ret != first_calib, and that can happen
exactly when zcal_ctrl reaches 0 or 63.

In that case the measured value is thrown away, replaced with 32, and an
error is logged. airoha_tx_amp_cal_sw() and airoha_tx_r50_cal_sw() use the
same check, so they would print a false saturation warning in the same
situation.

[ ... ]

> +static int airoha_tx_offset_cal_sw(struct phy_device *phydev, u8 txg_calen_x)
> +{

[ ... ]

> +	/* Force 1G full duplex for calibration */
> +	bmcr_tmp = phy_read(phydev, MII_BMCR);
> +	phy_write(phydev, MII_BMCR, BMCR_FULLDPLX | BMCR_SPEED1000);
> +
> +	/* Force MDI */
> +	dev1e_145_tmp = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x0145);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0145, 0x1010);

[Severity: Medium]
What happens here if phy_read() or phy_read_mmd() returns an error? The
result goes into a u16 unchecked, so -ETIMEDOUT becomes 0xff92. The exit
path then writes it back unconditionally:

    /* Restore BMCR */
    __phy_write(phydev, MII_BMCR, bmcr_tmp);

That value has BMCR_RESET, BMCR_LOOPBACK, BMCR_PDOWN, BMCR_ISOLATE and
other bits set. airoha_tx_r50_cal_sw() handles bmcr_tmp and dev1e_145_tmp
the same way, and airoha_phy_auto_select_transformer() does the same with
bmcr_tmp.

airoha_phy_tx_amp_compensation() has the same problem. It reads ten trim
registers (VEND1 0x12, 0x16 through 0x22, 0x174 and 0x175) into u16 without
checks. It computes new values from them and writes them back, keeping
some of the raw bits:

    phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x19,
                  (reg_1e_19_read & 0x00ff) + (reg_1e_19_header * 256));

It then always returns 0, so the caller never learns about a failed read.
The indirect switch MDIO accessors used on EN7581 can return -ETIMEDOUT.

[ ... ]

> +	while (zcal_ctrl > 0 && zcal_ctrl < 63) {
> +		zcal_ctrl += calibration_polarity;
> +
> +		ret = airoha_cal_cycle(phydev, phy_package_offset(phydev),
> +				       MDIO_MMD_VEND1, reg, mask,
> +				       zcal_ctrl << __ffs(mask));

[ ... ]

> +		if (ret != first_calib)
> +			break;
> +	}
> +
> +exit_cal:
> +	if (ret < 0) {
> +		phydev_err(phydev, "TX Offset calibration failed.\n");
> +		ret = -EINVAL;
> +	}

[Severity: Low]
If the comparator never flips, the loop stops with zcal_ctrl at 0 or 63.
Each airoha_cal_cycle() has already written the candidate into the pair's
TX_AMP_OFFSET field in 0x172/0x173, so the rail value stays in the
register. The function then returns 0 and logs nothing.

airoha_rext_cal_sw() falls back to 32 on saturation, and
airoha_tx_amp_cal_sw() and airoha_tx_r50_cal_sw() at least warn. Should
saturation be handled here too?

[ ... ]

> +static int airoha_tx_amp_cal_sw(struct phy_device *phydev, u8 txg_calen_x)
> +{

[ ... ]

> +	/* Force 1G full duplex for calibration */
> +	phy_write(phydev, MII_BMCR, BMCR_FULLDPLX | BMCR_SPEED1000);

[ ... ]

> +	/* Restore AN enable */
> +	__phy_write(phydev, MII_BMCR, BMCR_ANENABLE);

[Severity: Low]
Unlike airoha_tx_offset_cal_sw(), airoha_tx_r50_cal_sw() and
airoha_phy_auto_select_transformer(), this function does not save BMCR
before it forces 1000/full. On both the success and the error path it
writes the constant BMCR_ANENABLE on exit.

Does this drop any BMCR_PDOWN, BMCR_ISOLATE or forced speed/duplex state?
It also enables autoneg in hardware without BMCR_ANRESTART.
airoha_phy_auto_select_transformer() then saves this constant as its
"original" BMCR. Hardware and phylib disagree until config_aneg runs
again.

[ ... ]

> +static int airoha_phy_auto_select_transformer(struct phy_device *phydev)
> +{

[ ... ]

> +	/* Serialize transformer detection with the other PHY calibrations */
> +	phy_package_lock(phydev);
> +
> +	reg_271 = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x271);
> +	if (reg_271 < 0)
> +		return reg_271;
> +
> +	reg_269 = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x269);
> +	if (reg_269 < 0)
> +		return reg_269;
> +
> +	reg_26f = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x26f);
> +	if (reg_26f < 0)
> +		return reg_26f;

[Severity: High]
Does this leak the package mutex? phy_package_lock() takes
bus->shared_lock, but all three of these error returns skip
phy_package_unlock(). The later error paths use goto exit, which does
unlock.

After a single failed read here, every later phy_package_lock() on the
bus blocks forever. That covers:

- calibration of the other ports in config_init
- re-init of this port on resume, or after a BMCR_RESET from ioctl
- phy_package_join() and phy_package_leave(), which take the same
  bus->shared_lock

So probing or unbinding any PHY on that bus would hang as well.

[ ... ]

> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xc9, 0xfff);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x151, 0x0);

[Severity: Low]
Is 0xfff the intended value here? Earlier in this function, detection
forces VEND1 0xc9 to 0xffff without reading the original value first:

    phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xc9, 0xffff);

The "restore" value differs from that only in the top nibble. If an f was
dropped, bits 15:12 of 0xc9 end up cleared after every config_init. The
other registers in this routine (0x271, 0x269, 0x26f and BMCR) are saved
and restored.

[ ... ]

> +static int an7581_phy_config_init_eee(struct phy_device *phydev)
> +{
> +	struct mtk_socphy_priv *priv = phydev->priv;
> +	int ret;
> +
> +	/* Default to EEE off on the first initialization */
> +	if (!priv->eee_default_set) {
> +		linkmode_zero(phydev->advertising_eee);
> +		phydev->eee_cfg.eee_enabled = false;
> +		priv->eee_default_set = true;
> +	}

[Severity: Medium]
This turns EEE off by default on AN7581. an7581_phy_config_init() also
clears the advertisement in hardware on every call:

    /* EEE setting */
    phy_write_mmd(phydev, MDIO_MMD_AN, MDIO_AN_EEE_ADV, 0);

Before this patch AN7581 had no config_init, and the mt7988_setup() path
used by EN7581 does not disable EEE. So EEE came up with whatever phylib
derived from the hardware advertisement.

The commit message says:

    multiple register settings for EEE and 10/100M to correctly work.

That reads as fixing EEE, not disabling it by default. Is the new default
intended? If so, could the commit message give the reason?

Would phy_disable_eee() fit better than a private eee_default_set flag?
mtk-ge.c uses it and explains why in a comment.

[ ... ]

> +static int an7581_phy_package_config_init_once(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +
> +	/* FIXME: Read SoC PDIDR if available or default to 2 (latest) */
> +	shared->soc_pdidr = 2;
> +
> +	shared->mdi_resister_type = MDI_5R;

[Severity: Low]
The MDI resistor type is hardcoded to MDI_5R, with no detection, DT
property or FIXME. All the MDI_0R entries in an7581_tx_amp_compensation_tbl
are empty, so a board with 0R resistors would get the 5R compensation
values.

The commit message mentions the PCB layout dependency and the PDIDR
hardcode, but not this one. Could it be mentioned there, or get a FIXME
like soc_pdidr has?

> +	if (shared->soc_pdidr == 2)
> +		shared->tx_amp_compensation_tbl = &an7581_tx_amp_compensation_tbl[1];
> +	else
> +		shared->tx_amp_compensation_tbl = &an7581_tx_amp_compensation_tbl[0];
> +	shared->r50_cal_tbl = an7581_zcal_to_r45ohm;
> +
> +	return 0;
> +}
> +
> +static int an7581_phy_config_init(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +	u8 phy_offset;
> +	int oldpage;
> +	int ret;
> +
> +	phy_offset = phy_package_offset(phydev);
> +
> +	if (phy_package_init_once(phydev)) {
> +		ret = an7581_phy_package_config_init_once(phydev);
> +		if (ret)
> +			return ret;
> +	}

[Severity: Medium]
phy_package_init_once() sets its flag with test_and_set_bit() before
an7581_phy_package_config_init_once() fills in tx_amp_compensation_tbl,
r50_cal_tbl, soc_pdidr and mdi_resister_type. Those stores happen without
phy_package_lock() and without release ordering.

Suppose a second PHY of the same package runs its first config_init at
the same time. Could it see the flag already set, skip the init, and reach
one of these while the pointers are still NULL?

    airoha_tx_r50_cal_sw():
        zcal_ctrl = shared->r50_cal_tbl[zcal_ctrl];

    airoha_phy_tx_amp_compensation():
        tx_amp_table = &(*shared->tx_amp_compensation_tbl)[transformer_type][mdi_resister_type];

The in-tree DSA setup and resume paths look serialized, so this may not
be reachable today. rext_sw_calib_done, on the other hand, is handled
under the package lock.

> +
> +	ret = airoha_phy_calib(phydev);
> +	if (ret)
> +		return ret;
> +
> +	ret = airoha_phy_auto_select_transformer(phydev);
> +	if (ret)
> +		return ret;

[Severity: Medium]
The full software calibration and transformer detection now run on every
phy_init_hw(). That includes attach, mdio_bus_phy_resume() and a
BMCR_RESET through ioctl.

The work is TX R50, TX offset and TX amp for four pairs, each a sweep of
up to about 32 calibration cycles, plus RX offset. Only REXT is cached,
through rext_sw_calib_done.

Transformer detection also sleeps unconditionally while it holds the
package lock:

    phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x15,
                  FIELD_PREP(GENMASK(14, 12), val) | 0x161);
    msleep(500);

The four ports of a package therefore run one after another. That adds at
least about 2 seconds per package to every resume, plus the sweeps.

Can the calibration and detection results be cached after the first run?
If not, could the commit message say why?

[ ... ]

> @@ -18,6 +1702,16 @@ static int an7581_phy_probe(struct phy_device *phydev)
>  		dev_err(&phydev->mdio.bus->dev,
>  			"Failed to setup PHY LED pinctrl\n");
>  
> +	/*
> +	 * Hardcode the base address to the default port0 PHY address of the
> +	 * PHY package.
> +	 */
> +	ret = devm_phy_package_join(&phydev->mdio.dev, phydev,
> +				    AIROHA_DEFAULT_PORT0_ADDR,
> +				    sizeof(struct airoha_socphy_shared));
> +	if (ret)
> +		return ret;

[Severity: Medium]
This joins every EN7528, AN7581 and AN7583 PHY to a package with base
address 0x9. Nothing checks that the PHY really sits at addresses 9 to 12.

The calibration code relies on phy_package_offset(), a u8 computed as
mdio.addr - 9. It is used for:

- per-port accesses
- the writes to "port 0" at address 9
- the index into transformer_type[4] and the tables
- the selector in airoha_phy_auto_select_transformer():

    default:
        ret = -EINVAL;
        goto exit;

No in-tree DT or binding pins these addresses. Without an mdio node,
mt7530_setup_mdio() maps PHY address to port index:

    bus->phy_mask = ~ds->phys_mii_mask;

If a PHY were at an address below 9 or above 12, the offset would wrap.
Per-port package accesses would then fail with -EIO. Writes would go to
address 9, where there may be no PHY. config_init would fail with -EINVAL
and leave the port unusable, where before this patch AN7581 had no
config_init at all. The -EINVAL above does keep the array indexing in
bounds.

Could the base address be checked against mdio.addr?

EN7528 also joins and allocates a package that it never uses.

[ ... ]

> @@ -27,6 +1721,19 @@ static int an7581_phy_probe(struct phy_device *phydev)
>  	return 0;
>  }
>  
> +static int an7581_phy_probe(struct phy_device *phydev)
> +{
> +	int ret;
> +
> +	ret = airoha_phy_probe(phydev);
> +	if (ret)
> +		return ret;
> +
> +	phydev->master_slave_set = MASTER_SLAVE_CFG_MASTER_PREFERRED;

[Severity: Medium]
How is this change related to calibration? AN7581 has no config_aneg, so
genphy_config_aneg()->genphy_setup_master_slave() now programs CTL1000 to
prefer master. Before, the setting was left unknown and the hardware
default applied.

This changes 1000BASE-T master/slave resolution with link partners and
what ethtool reports, and the commit message does not mention it. AN7583
also picks this up later in the series through an7581_phy_probe().

[ ... ]

> @@ -124,5 +1834,6 @@ static const struct mdio_device_id __maybe_unused airoha_socphy_tbl[] = {
>  MODULE_DESCRIPTION("Airoha SoC Gigabit Ethernet PHY driver");
>  MODULE_AUTHOR("Christian Marangi <ansuelsmth@gmail.com>");
>  MODULE_LICENSE("GPL");
> +MODULE_VERSION("01.01.20260306");

[Severity: Low]
This isn't a bug, but netdev has been removing per-driver version strings
because they go stale and say nothing beyond the kernel version. Nothing
ties this date string to the calibration tables, so it will likely be
wrong after the next table update.

Would a comment naming the vendor SDK revision the tables came from serve
the same purpose?

> diff --git a/drivers/net/phy/mediatek/mtk-ge-soc.h b/drivers/net/phy/mediatek/mtk-ge-soc.h
> index bcc4d0a435ef4..637dffe8a9bd0 100644
> --- a/drivers/net/phy/mediatek/mtk-ge-soc.h
> +++ b/drivers/net/phy/mediatek/mtk-ge-soc.h
> @@ -13,6 +13,7 @@
>  
>  #define MTK_EXT_PAGE_ACCESS			0x1f
>  #define MTK_PHY_PAGE_STANDARD			0x0000
> +#define MTK_PHY_PAGE_EXTENDED_1			0x0001
>  #define MTK_PHY_PAGE_EXTENDED_3			0x0003

[Severity: Low]
This isn't a bug, but mtk.h already defines MTK_PHY_PAGE_EXTENDED_1 with
the same value, and airoha-ge-soc.c includes both headers. The identical
redefinition builds today. If one copy is ever edited, the build will warn
about a mismatched redefinition.

The last patch of the series does the reverse: it adds
MTK_PHY_PAGE_EXTENDED_3 to mtk.h while mtk-ge-soc.h still defines it.

[ ... ]

> @@ -1,16 +1,1700 @@
>  // SPDX-License-Identifier: GPL-2.0+
> +#include <linux/bitfield.h>
> +#include <linux/delay.h>
>  #include <linux/pinctrl/consumer.h>
>  #include <linux/phy.h>
>  
> +#include "../phylib.h"
>  #include "mtk.h"
>  #include "mtk-ge-soc.h"
>  
> +#define AIROHA_DEFAULT_PORT0_ADDR		0x9
>  #define AIROHA_PHY_MAX_LEDS			2
>  
> -static int an7581_phy_probe(struct phy_device *phydev)
> +enum airoha_mdi_resister_type {
> +	MDI_0R,
> +	MDI_5R,
> +
> +	MDI_TYPE_MAX,
> +};
> +
> +enum airoha_transformer_type {
> +	DISCRETE,
> +	TXMR,
> +
> +	TRANSFORMER_TYPE_MAX,
> +};
> +
> +enum airoha_calib_const_type {
> +	TX_AMP_TEST_A,
> +	TX_AMP_TEST_B,
> +	TX_AMP_TEST_C,
> +	TX_AMP_TEST_D,
> +	TX_AMP_1G_A,
> +	TX_AMP_1G_B,
> +	TX_AMP_1G_C,
> +	TX_AMP_1G_D,
> +	TX_AMP_100M_A,
> +	TX_AMP_100M_B,
> +	TX_AMP_10M_A,
> +	TX_AMP_10M_B,
> +	R50_A,
> +	R50_B,
> +	R50_C,
> +	R50_D,
> +
> +	CALIB_CONST_TYPE_MAX,
> +};
> +
> +struct airoha_socphy_shared {
> +	enum airoha_transformer_type transformer_type[4];
> +	enum airoha_mdi_resister_type mdi_resister_type;
> +	bool rext_sw_calib_done;
> +	const int (*tx_amp_compensation_tbl)[TRANSFORMER_TYPE_MAX][MDI_TYPE_MAX]
> +					    [CALIB_CONST_TYPE_MAX][4];
> +	const u8 *r50_cal_tbl;
> +	u32 soc_pdidr;
> +};
> +
> +/*
> + * 2 chip revision
> + * TXMR or discrete
> + * 2 MDI type
> + * TX AMP test/TX AMP 1G/TX AMP 100M/TX AMP 10M/R50
> + * 4 PHY
> + */
> +static const int an7581_tx_amp_compensation_tbl[2][TRANSFORMER_TYPE_MAX]
> +					       [MDI_TYPE_MAX][CALIB_CONST_TYPE_MAX][4] = {
> +	{ /* IC version 1 */
> +		[DISCRETE] = {
> +			{ },
> +			{
> +				[TX_AMP_TEST_A] = { -9, -7, -7, -5 },
> +				[TX_AMP_TEST_B] = { -9, -9, -7, -4 },
> +				[TX_AMP_TEST_C] = { -9, -7, -9, -6 },
> +				[TX_AMP_TEST_D] = { -11, -9, -10, -8 },
> +				[TX_AMP_1G_A] = { -9, -7, -7, -5 },
> +				[TX_AMP_1G_B] = { -9, -8, -7, -4 },
> +				[TX_AMP_1G_C] = { -9, -7, -9, -6 },
> +				[TX_AMP_1G_D] = { -11, -8, -10, -8 },
> +				[TX_AMP_100M_A] = { 4, 3, 4, 4 },
> +				[TX_AMP_100M_B] = { 4, 4, 5, 4 },
> +				[TX_AMP_10M_A] = { 0, 0, 0, 0 },
> +				[TX_AMP_10M_B] = { 0, 0, 0, 0 },
> +				[R50_A] = { 0, 0, 0, 0 },
> +				[R50_B] = { 0, 0, 0, 0 },
> +				[R50_C] = { 0, 0, 0, 0 },
> +				[R50_D] = { 0, 0, 0, 0 },
> +			},
> +		},
> +		[TXMR] = {
> +			{ },
> +			{
> +				[TX_AMP_TEST_A] = { -12, -11, -9, -6 },
> +				[TX_AMP_TEST_B] = { -9, -13, -9, -5 },
> +				[TX_AMP_TEST_C] = { -5, -4, -3, 1 },
> +				[TX_AMP_TEST_D] = { -9, -8, -7, -5 },
> +				[TX_AMP_1G_A] = { -12, -11, -9, -6 },
> +				[TX_AMP_1G_B] = { -9, -13, -9, -5 },
> +				[TX_AMP_1G_C] = { -5, -4, -3, 1 },
> +				[TX_AMP_1G_D] = { -9, -8, -7, -5 },
> +				[TX_AMP_100M_A] = { -2, -2, 0, 2 },
> +				[TX_AMP_100M_B] = { -2, -2, 1, 1 },
> +				[TX_AMP_10M_A] = { 0, 0, 0, 0 },
> +				[TX_AMP_10M_B] = { 0, 0, 0, 0 },
> +				[R50_A] = { 15, 15, 15, 15 },
> +				[R50_B] = { 15, 15, 18, 15 },
> +				[R50_C] = { -8, -8, -8, -8 },
> +				[R50_D] = { -8, -8, -8, -8 },
> +			},
> +		},
> +	},
> +	{ /* IC version 2 */
> +		[DISCRETE] = {
> +			{ },
> +			{
> +				[TX_AMP_TEST_A] = { -11, -11, -12, -7 },
> +				[TX_AMP_TEST_B] = { -9, -10, -9, -8 },
> +				[TX_AMP_TEST_C] = { -6, -3, -7, -4 },
> +				[TX_AMP_TEST_D] = { -7, -8, -10, -7 },
> +				[TX_AMP_1G_A] = { -11, -11, -12, -7 },
> +				[TX_AMP_1G_B] = { -9, -10, -9, -8 },
> +				[TX_AMP_1G_C] = { -6, -3, -7, -4 },
> +				[TX_AMP_1G_D] = { -7, -8, -10, -7 },
> +				[TX_AMP_100M_A] = { 2, 2, 1, 2 },
> +				[TX_AMP_100M_B] = { 3, 3, 3, 3 },
> +				[TX_AMP_10M_A] = { 0, 0, 0, 0 },
> +				[TX_AMP_10M_B] = { 0, 0, 0, 0 },
> +				[R50_A] = { 12, 12, 12, 12 },
> +				[R50_B] = { 7, 7, 7, 7 },
> +				[R50_C] = { 2, 2, 0, 0 },
> +				[R50_D] = { 0, 0, 2, 2 },
> +			},
> +		},
> +		[TXMR] = {
> +			{ },
> +			{
> +				[TX_AMP_TEST_A] = { -10, -12, -12, -11 },
> +				[TX_AMP_TEST_B] = { -10, -11, -11, -10 },
> +				[TX_AMP_TEST_C] = { -5, -7, -9, -3 },
> +				[TX_AMP_TEST_D] = { -8, -10, -7, -8 },
> +				[TX_AMP_1G_A] = { -12, -6, -6, 4 },
> +				[TX_AMP_1G_B] = { -10, -5, -5, 1 },
> +				[TX_AMP_1G_C] = { -5, -3, -4, 11 },
> +				[TX_AMP_1G_D] = { -8, -3, -3, 4 },
> +				[TX_AMP_100M_A] = { 2, 1, 0, 3 },
> +				[TX_AMP_100M_B] = { 0, 0, 0, 3 },
> +				[TX_AMP_10M_A] = { 0, 0, 0, 0 },
> +				[TX_AMP_10M_B] = { 0, 0, 0, 0 },
> +				[R50_A] = { 15, 15, 15, 15 },
> +				[R50_B] = { 15, 15, 18, 15 },
> +				[R50_C] = { 4, 4, 4, 4 },
> +				[R50_D] = { 4, 4, 4, 4 },
> +			},
> +		},
> +	},
> +};
> +
> +static const u8 an7581_zcal_to_r45ohm[64] = {
> +	127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127, 127,
> +	127, 127, 127, 127, 127, 127, 127, 127, 123, 119, 115, 112, 108, 104, 100,  96,
> +	 94,  92,  88,  85,  82,  80,  76,  74,  72,  68,  66,  64,  62,  60,  56,  55,
> +	 52,  50,  48,  46,  44,  42,  40,  39,  36,  35,  32,  32,  30,  28,  27,  25
> +};
> +
> +/* One calibration cycle consists of:
> + * 1.Set DA_CALIN_FLAG high to start calibration. Keep it high
> + *   until AD_CAL_COMP is ready to output calibration result.
> + * 2.Wait until DA_CAL_CLK is available.
> + * 3.Fetch AD_CAL_COMP_OUT.
> + */
> +static int airoha_cal_cycle(struct phy_device *phydev, unsigned int addr_offset,
> +			    int devad, u32 regnum, u16 mask, u16 cal_val)
> +{
> +	int reg_val;
> +	int ret;
> +
> +	phy_lock_mdio_bus(phydev);
> +
> +	__phy_package_modify_mmd(phydev, addr_offset, devad, regnum, mask, cal_val);
> +
> +	__phy_package_set_bits_mmd(phydev, addr_offset, MDIO_MMD_VEND1,
> +				   MTK_PHY_RG_AD_CALIN, MTK_PHY_DA_CALIN_FLAG);
> +
> +	__phy_package_set_bits_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_AD_CALIN,
> +				   MTK_PHY_DA_CALIN_FLAG);
> +
> +	ret = __phy_package_read_mmd_poll_timeout(phydev, 0, MDIO_MMD_VEND1,
> +						  MTK_PHY_RG_AD_CAL_CLK, reg_val,
> +						  reg_val & MTK_PHY_DA_CAL_CLK, 500,
> +						  ANALOG_INTERNAL_OPERATION_MAX_US,
> +						  false);
> +	if (ret) {
> +		phydev_err(phydev, "Calibration cycle timeout\n");
> +		goto exit;
> +	}
> +
> +	__phy_package_clear_bits_mmd(phydev, addr_offset, MDIO_MMD_VEND1, MTK_PHY_RG_AD_CALIN,
> +				     MTK_PHY_DA_CALIN_FLAG);
> +
> +	__phy_package_clear_bits_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_AD_CALIN,
> +				     MTK_PHY_DA_CALIN_FLAG);
> +
> +	ret = __phy_package_read_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_AD_CAL_COMP);
> +	if (ret < 0)
> +		goto exit;
> +
> +	ret = FIELD_GET(MTK_PHY_AD_CAL_COMP_OUT_MASK, ret);
> +	phydev_dbg(phydev, "cal_val: 0x%x, ret: %d\n", cal_val, ret);
> +
> +exit:
> +	phy_unlock_mdio_bus(phydev);
> +
> +	return ret;
> +}
> +
> +static int airoha_rext_cal_sw(struct phy_device *phydev)
> +{
> +	int calibration_polarity;
> +	u8 zcal_ctrl = 32;
> +	int first_calib;
> +	int ret;
> +
> +	phy_lock_mdio_bus(phydev);
> +
> +	/* Prepare the base PHY if a different port started calibration. */
> +	if (phy_package_offset(phydev))
> +		__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, 0x5c, 0x6666);
> +
> +	/* BG voltage output */
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0xc000);
> +	/* tst_mode2 */
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0xff, 0x2);
> +
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0,
> +				MTK_PHY_RG_CAL_CKINV | MTK_PHY_RG_ANA_CALEN |
> +				MTK_PHY_RG_REXT_CALEN);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6, 0);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	phydev_dbg(phydev, "Start REXT SW cal.\n");
> +	first_calib = airoha_cal_cycle(phydev, 0, MDIO_MMD_VEND1,
> +				       MTK_PHY_RG_ANA_CAL_RG5,
> +				       MTK_PHY_RG_REXT_ZCAL_CTRL_MASK, zcal_ctrl);
> +
> +	if (first_calib < 0) {
> +		phydev_err(phydev, "REXT SW calibration failed.\n");
> +		return -EINVAL;
> +	}
> +
> +	/* If REXT calibration failed:
> +	 * - increase dB until calibration succeed.
> +	 * If REXT calibration succeeded:
> +	 * - decrease dB until calibration fail to fine tune it.
> +	 */
> +	if (first_calib == 1)
> +		calibration_polarity = -1;
> +	else
> +		calibration_polarity = 1;
> +
> +	while (zcal_ctrl > 0 &&
> +	       zcal_ctrl < FIELD_MAX(MTK_PHY_RG_REXT_ZCAL_CTRL_MASK)) {
> +		zcal_ctrl += calibration_polarity;
> +
> +		ret = airoha_cal_cycle(phydev, 0, MDIO_MMD_VEND1,
> +				       MTK_PHY_RG_ANA_CAL_RG5,
> +				       MTK_PHY_RG_REXT_ZCAL_CTRL_MASK, zcal_ctrl);
> +		/* Exit if we either failed or succeeded compared to the
> +		 * first calibration result. (aka we finished fine tuning or
> +		 * we succeeded with calibration)
> +		 */
> +		if (ret != first_calib)
> +			break;
> +	}
> +
> +	if (ret < 0) {
> +		phydev_err(phydev, "REXT SW calibration failed.\n");
> +		return -EINVAL;
> +	}
> +
> +	if (zcal_ctrl == 0 ||
> +	    zcal_ctrl == FIELD_MAX(MTK_PHY_RG_REXT_ZCAL_CTRL_MASK)) {
> +		zcal_ctrl = 32;
> +		phydev_err(phydev, "REXT SW calibration saturation. Defaulting to %x.\n",
> +			   zcal_ctrl);
> +	}
> +
> +	phy_lock_mdio_bus(phydev);
> +
> +	__phy_package_modify_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG5,
> +				 MTK_PHY_RG_REXT_TRIM_MASK,
> +				 FIELD_PREP(MTK_PHY_RG_REXT_TRIM_MASK, zcal_ctrl));
> +	__phy_package_modify_mmd(phydev, 0, MDIO_MMD_VEND2, MTK_PHY_RG_BG_RASEL,
> +				 MTK_PHY_RG_BG_RASEL_MASK,
> +				 FIELD_PREP(MTK_PHY_RG_BG_RASEL_MASK, zcal_ctrl >> 3));
> +
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0, 0);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	return 0;
> +}
> +
> +static int airoha_tx_offset_cal_sw(struct phy_device *phydev, u8 txg_calen_x)
> +{
> +	u16 dev1e_145_tmp, bmcr_tmp;
> +	int calibration_polarity;
> +	u16 reg_dac1, reg_dac2;
> +	int zcal_ctrl = 32;
> +	int first_calib;
> +	u16 reg, mask;
> +	int ret;
> +
> +	phy_package_lock(phydev);
> +
> +	phy_lock_mdio_bus(phydev);
> +
> +	/* BG voltage output */
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0xc000);
> +
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0,
> +			MTK_PHY_RG_ANA_CALEN);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1,
> +			MTK_PHY_RG_TXVOS_CALEN);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0,
> +				MTK_PHY_RG_ANA_CALEN);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1,
> +				MTK_PHY_RG_TXVOS_CALEN);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	/* Force 1G full duplex for calibration */
> +	bmcr_tmp = phy_read(phydev, MII_BMCR);
> +	phy_write(phydev, MII_BMCR, BMCR_FULLDPLX | BMCR_SPEED1000);
> +
> +	/* Force MDI */
> +	dev1e_145_tmp = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x0145);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0145, 0x1010);
> +
> +	/* 1e_96[15]:bypass_tx_offset_cal, Hw bypass, Fw cal */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x96,
> +		      0x8000);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3e,
> +		      0xf808);
> +
> +	switch (txg_calen_x) {
> +	case PAIR_A:
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(12));
> +		reg_dac1 = MTK_PHY_RG_DASN_DAC_IN0_A;
> +		reg_dac2 = MTK_PHY_RG_DASN_DAC_IN1_A;
> +		reg = MTK_PHY_RG_CR_TX_AMP_OFFSET_A_B;
> +		mask = MTK_PHY_CR_TX_AMP_OFFSET_A_MASK;
> +		break;
> +	case PAIR_B:
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(8));
> +		reg_dac1 = MTK_PHY_RG_DASN_DAC_IN0_B;
> +		reg_dac2 = MTK_PHY_RG_DASN_DAC_IN1_B;
> +		reg = MTK_PHY_RG_CR_TX_AMP_OFFSET_A_B;
> +		mask = AIROHA_PHY_CR_TX_AMP_OFFSET_B_MASK;
> +		break;
> +	case PAIR_C:
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(4));
> +		reg_dac1 = MTK_PHY_RG_DASN_DAC_IN0_C;
> +		reg_dac2 = MTK_PHY_RG_DASN_DAC_IN1_C;
> +		reg = MTK_PHY_RG_CR_TX_AMP_OFFSET_C_D;
> +		mask = MTK_PHY_CR_TX_AMP_OFFSET_C_MASK;
> +		break;
> +	case PAIR_D:
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(0));
> +		reg_dac1 = MTK_PHY_RG_DASN_DAC_IN0_D;
> +		reg_dac2 = MTK_PHY_RG_DASN_DAC_IN1_D;
> +		reg = MTK_PHY_RG_CR_TX_AMP_OFFSET_C_D;
> +		mask = AIROHA_PHY_CR_TX_AMP_OFFSET_D_MASK;
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		goto exit;
> +	}
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, reg_dac1,
> +		      0x8000);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, reg_dac2,
> +		      0x8000);
> +
> +	phydev_dbg(phydev, "Start TX Offset SW cal.\n");
> +
> +	ret = airoha_cal_cycle(phydev, phy_package_offset(phydev),
> +			       MDIO_MMD_VEND1, reg, mask,
> +			       zcal_ctrl << __ffs(mask));
> +	if (ret < 0)
> +		goto exit_cal;
> +
> +	first_calib = ret;
> +
> +	/* If TX Offset calibration failed:
> +	 * - increase dB until calibration succeed.
> +	 * If TX Offset calibration succeeded:
> +	 * - decrease dB until calibration fail to fine tune it.
> +	 */
> +	if (first_calib == 1)
> +		calibration_polarity = -1;
> +	else
> +		calibration_polarity = 1;
> +
> +	while (zcal_ctrl > 0 && zcal_ctrl < 63) {
> +		zcal_ctrl += calibration_polarity;
> +
> +		ret = airoha_cal_cycle(phydev, phy_package_offset(phydev),
> +				       MDIO_MMD_VEND1, reg, mask,
> +				       zcal_ctrl << __ffs(mask));
> +		/* Exit if we either failed or succeeded compared to the
> +		 * first calibration result. (aka we finished fine tuning or
> +		 * we succeeded with calibration)
> +		 */
> +		if (ret != first_calib)
> +			break;
> +	}
> +
> +exit_cal:
> +	if (ret < 0) {
> +		phydev_err(phydev, "TX Offset calibration failed.\n");
> +		ret = -EINVAL;
> +	}
> +
> +exit:
> +	phy_lock_mdio_bus(phydev);
> +
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0x0);
> +
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_A, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_B, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_C, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_D, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_A, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_B, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_C, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_D, 0);
> +
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0, 0);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x96, 0x0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3e, 0xc000);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, 0);
> +
> +	/* Restore BMCR */
> +	__phy_write(phydev, MII_BMCR, bmcr_tmp);
> +
> +	/* Restore MDI */
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0145, dev1e_145_tmp);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	phy_package_unlock(phydev);
> +
> +	return ret < 0 ? ret : 0;
> +}
> +
> +static int airoha_tx_amp_cal_sw(struct phy_device *phydev, u8 txg_calen_x)
> +{
> +	u16 mask_gbe, mask_tbt, mask_tst, mask_hbt;
> +	u16 reg, reg_100, reg_dac1, reg_dac2;
> +	int calibration_polarity;
> +	u8 zcal_ctrl = 32;
> +	int first_calib;
> +	int mdi;
> +	int ret;
> +
> +	mdi = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x145);
> +	if (mdi < 0)
> +		return mdi;
> +
> +	phy_package_lock(phydev);
> +
> +	phy_lock_mdio_bus(phydev);
> +
> +	/* BG voltage output */
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0xc000);
> +
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x145, 0x1010);
> +
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0,
> +				MTK_PHY_RG_CAL_CKINV | MTK_PHY_RG_ANA_CALEN);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1,
> +				MTK_PHY_RG_TXVOS_CALEN);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0,
> +		      MTK_PHY_RG_CAL_CKINV | MTK_PHY_RG_ANA_CALEN);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1,
> +		      MTK_PHY_RG_TXVOS_CALEN);
> +	/* select 1V */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6, 0x10);
> +
> +	/* enable Tx VLD*/
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3e, 0xf808);
> +
> +	/* Force 1G full duplex for calibration */
> +	phy_write(phydev, MII_BMCR, BMCR_FULLDPLX | BMCR_SPEED1000);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_A,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_A,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_B,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_B,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_C,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_C,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_D,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_D,
> +		      0x8000 | 0xf0);
> +
> +	switch (txg_calen_x) {
> +	case PAIR_A:
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(12));
> +		reg_dac1 = MTK_PHY_RG_DASN_DAC_IN0_A;
> +		reg_dac2 = MTK_PHY_RG_DASN_DAC_IN1_A;
> +		reg = MTK_PHY_TXVLD_DA_RG;
> +		mask_gbe = MTK_PHY_DA_TX_I2MPB_A_GBE_MASK;
> +		mask_tbt = MTK_PHY_DA_TX_I2MPB_A_TBT_MASK;
> +		reg_100 = MTK_PHY_TX_I2MPB_TEST_MODE_A2;
> +		mask_hbt = MTK_PHY_DA_TX_I2MPB_A_HBT_MASK;
> +		mask_tst = MTK_PHY_DA_TX_I2MPB_A_TST_MASK;
> +		break;
> +	case PAIR_B:
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(8));
> +		reg_dac1 = MTK_PHY_RG_DASN_DAC_IN0_B;
> +		reg_dac2 = MTK_PHY_RG_DASN_DAC_IN1_B;
> +		reg = MTK_PHY_TX_I2MPB_TEST_MODE_B1;
> +		mask_gbe = MTK_PHY_DA_TX_I2MPB_B_GBE_MASK;
> +		mask_tbt = MTK_PHY_DA_TX_I2MPB_B_TBT_MASK;
> +		reg_100 = MTK_PHY_TX_I2MPB_TEST_MODE_B2;
> +		mask_hbt = MTK_PHY_DA_TX_I2MPB_B_HBT_MASK;
> +		mask_tst = MTK_PHY_DA_TX_I2MPB_B_TST_MASK;
> +		break;
> +	case PAIR_C:
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(4));
> +		reg_dac1 = MTK_PHY_RG_DASN_DAC_IN0_C;
> +		reg_dac2 = MTK_PHY_RG_DASN_DAC_IN1_C;
> +		reg = MTK_PHY_TX_I2MPB_TEST_MODE_C1;
> +		mask_gbe = MTK_PHY_DA_TX_I2MPB_C_GBE_MASK;
> +		mask_tbt = MTK_PHY_DA_TX_I2MPB_C_TBT_MASK;
> +		reg_100 = MTK_PHY_TX_I2MPB_TEST_MODE_C2;
> +		mask_hbt = MTK_PHY_DA_TX_I2MPB_C_HBT_MASK;
> +		mask_tst = MTK_PHY_DA_TX_I2MPB_C_TST_MASK;
> +		break;
> +	case PAIR_D:
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(0));
> +		reg_dac1 = MTK_PHY_RG_DASN_DAC_IN0_D;
> +		reg_dac2 = MTK_PHY_RG_DASN_DAC_IN1_D;
> +		reg = MTK_PHY_TX_I2MPB_TEST_MODE_D1;
> +		mask_gbe = MTK_PHY_DA_TX_I2MPB_D_GBE_MASK;
> +		mask_tbt = MTK_PHY_DA_TX_I2MPB_D_TBT_MASK;
> +		reg_100 = MTK_PHY_TX_I2MPB_TEST_MODE_D2;
> +		mask_hbt = MTK_PHY_DA_TX_I2MPB_D_HBT_MASK;
> +		mask_tst = MTK_PHY_DA_TX_I2MPB_D_TST_MASK;
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		goto exit;
> +	}
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, reg_dac1,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, reg_dac2,
> +		      0x8000 | 0xf0);
> +
> +	phydev_dbg(phydev, "Start TX Amp SW cal.\n");
> +
> +	ret = airoha_cal_cycle(phydev, phy_package_offset(phydev),
> +			       MDIO_MMD_VEND1, reg, mask_gbe,
> +			       zcal_ctrl << __ffs(mask_gbe));
> +	if (ret < 0)
> +		goto exit_cal;
> +
> +	first_calib = ret;
> +
> +	/* If TX Amp calibration failed:
> +	 * - increase dB until calibration succeed.
> +	 * If TX Amp calibration succeeded:
> +	 * - decrease dB until calibration fail to fine tune it.
> +	 */
> +	if (first_calib == 1)
> +		calibration_polarity = -1;
> +	else
> +		calibration_polarity = 1;
> +
> +	while (zcal_ctrl > 0 &&
> +	       zcal_ctrl < FIELD_MAX(MTK_PHY_RG_REXT_ZCAL_CTRL_MASK)) {
> +		zcal_ctrl += calibration_polarity;
> +
> +		ret = airoha_cal_cycle(phydev, phy_package_offset(phydev),
> +				       MDIO_MMD_VEND1, reg, mask_gbe,
> +				       zcal_ctrl << __ffs(mask_gbe));
> +		/* Exit if we either failed or succeeded compared to the
> +		 * first calibration result. (aka we finished fine tuning or
> +		 * we succeeded with calibration)
> +		 */
> +		if (ret != first_calib)
> +			break;
> +	}
> +
> +exit_cal:
> +	if (ret < 0) {
> +		phydev_err(phydev, "TX AMP calibration failed.\n");
> +		zcal_ctrl = 32;
> +		phy_modify_mmd(phydev, MDIO_MMD_VEND1, reg,
> +			       mask_gbe | mask_tbt,
> +			       (zcal_ctrl << __ffs(mask_gbe)) |
> +			       (zcal_ctrl << __ffs(mask_tbt)));
> +
> +		ret = -EINVAL;
> +		goto exit;
> +	}
> +
> +	if (zcal_ctrl == 0 ||
> +	    zcal_ctrl == FIELD_MAX(MTK_PHY_RG_REXT_ZCAL_CTRL_MASK))
> +		phydev_warn(phydev, "TX AMP SW calibration saturation.\n");
> +
> +	phy_modify_mmd(phydev, MDIO_MMD_VEND1, reg,
> +		       mask_gbe | mask_tbt,
> +		       (zcal_ctrl << __ffs(mask_gbe)) |
> +		       (zcal_ctrl << __ffs(mask_tbt)));
> +
> +	phy_modify_mmd(phydev, MDIO_MMD_VEND1, reg_100,
> +		       mask_hbt | mask_tst,
> +		       (zcal_ctrl << __ffs(mask_hbt)) |
> +		       (zcal_ctrl << __ffs(mask_tst)));
> +
> +exit:
> +	phy_lock_mdio_bus(phydev);
> +
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0x0);
> +
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_A, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_B, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_C, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_D, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_A, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_B, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_C, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_D, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x145, mdi);
> +
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0, 0);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6, 0x0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3e, 0xc000);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, 0);
> +
> +	/* Restore AN enable */
> +	__phy_write(phydev, MII_BMCR, BMCR_ANENABLE);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	phy_package_unlock(phydev);
> +
> +	return ret < 0 ? ret : 0;
> +}
> +
> +static int airoha_tx_r50_cal_sw(struct phy_device *phydev, u8 txg_calen_x)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +	u16 dev1e_145_tmp, bmcr_tmp;
> +	int calibration_polarity;
> +	int p0_ana_cal_rg6;
> +	u8 zcal_ctrl = 32;
> +	int first_calib;
> +	u16 val;
> +	int ret;
> +
> +	phy_package_lock(phydev);
> +
> +	phy_lock_mdio_bus(phydev);
> +
> +	/* Preserve the base PHY's RX calibration setting. */
> +	p0_ana_cal_rg6 = __phy_package_read_mmd(phydev, 0, MDIO_MMD_VEND1,
> +						MTK_PHY_RG_ANA_CAL_RG6);
> +	if (p0_ana_cal_rg6 < 0) {
> +		phy_unlock_mdio_bus(phydev);
> +		phy_package_unlock(phydev);
> +		return p0_ana_cal_rg6;
> +	}
> +
> +	/* BG voltage output */
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0xc000);
> +
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0,
> +				MTK_PHY_RG_CAL_CKINV | MTK_PHY_RG_ANA_CALEN);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +	/* select 1V */
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6, 0x10);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0,
> +		      MTK_PHY_RG_CAL_CKINV | MTK_PHY_RG_ANA_CALEN);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +	/* select 1V */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6, 0x10);
> +
> +	/* Force 1G full duplex for calibration */
> +	bmcr_tmp = phy_read(phydev, MII_BMCR);
> +	phy_write(phydev, MII_BMCR, BMCR_FULLDPLX | BMCR_SPEED1000);
> +
> +	/* Force MDI */
> +	dev1e_145_tmp = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x0145);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0145, 0x1010);
> +
> +	/* disable tx slew control */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0185, 0x0000);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00fb, 0x0100);
> +
> +	switch (txg_calen_x) {
> +	case PAIR_A:
> +		phy_set_bits_mmd(phydev, MDIO_MMD_VEND1,
> +				 MTK_PHY_RG_ANA_CAL_RG0,
> +				 MTK_PHY_RG_ZCALEN_A);
> +		break;
> +	case PAIR_B:
> +		phy_set_bits_mmd(phydev, MDIO_MMD_VEND1,
> +				 MTK_PHY_RG_ANA_CAL_RG1,
> +				 MTK_PHY_RG_ZCALEN_B);
> +		break;
> +	case PAIR_C:
> +		phy_set_bits_mmd(phydev, MDIO_MMD_VEND1,
> +				 MTK_PHY_RG_ANA_CAL_RG1,
> +				 MTK_PHY_RG_ZCALEN_C);
> +		break;
> +	case PAIR_D:
> +		phy_set_bits_mmd(phydev, MDIO_MMD_VEND1,
> +				 MTK_PHY_RG_ANA_CAL_RG1,
> +				 MTK_PHY_RG_ZCALEN_D);
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		goto exit;
> +	}
> +
> +	phydev_dbg(phydev, "Start TX r50 SW cal.\n");
> +	first_calib = airoha_cal_cycle(phydev, 0, MDIO_MMD_VEND1,
> +				       MTK_PHY_RG_ANA_CAL_RG5,
> +				       MTK_PHY_RG_REXT_ZCAL_CTRL_MASK,
> +				       zcal_ctrl);
> +
> +	if (first_calib < 0) {
> +		phydev_err(phydev, "TX r50 SW calibration failed.\n");
> +		ret = -EINVAL;
> +		goto exit;
> +	}
> +
> +	/* If TX r50 calibration failed:
> +	 * - increase dB until calibration succeed.
> +	 * If TX r50 calibration succeeded:
> +	 * - decrease dB until calibration fail to fine tune it.
> +	 */
> +	if (first_calib == 1)
> +		calibration_polarity = -1;
> +	else
> +		calibration_polarity = 1;
> +
> +	while (zcal_ctrl > 0 &&
> +	       zcal_ctrl < FIELD_MAX(MTK_PHY_RG_REXT_ZCAL_CTRL_MASK)) {
> +		zcal_ctrl += calibration_polarity;
> +
> +		ret = airoha_cal_cycle(phydev, 0, MDIO_MMD_VEND1,
> +				       MTK_PHY_RG_ANA_CAL_RG5,
> +				       MTK_PHY_RG_REXT_ZCAL_CTRL_MASK,
> +				       zcal_ctrl);
> +		/* Exit if we either failed or succeeded compared to the
> +		 * first calibration result. (aka we finished fine tuning or
> +		 * we succeeded with calibration)
> +		 */
> +		if (ret != first_calib)
> +			break;
> +	}
> +
> +	if (ret < 0) {
> +		phydev_err(phydev, "TX r50 SW calibration failed.\n");
> +		ret = -EINVAL;
> +		goto exit;
> +	}
> +
> +	if (zcal_ctrl == 0 ||
> +	    zcal_ctrl == FIELD_MAX(MTK_PHY_RG_REXT_ZCAL_CTRL_MASK))
> +		phydev_warn(phydev, "TX r50 SW calibration saturation.\n");
> +
> +	zcal_ctrl = shared->r50_cal_tbl[zcal_ctrl];
> +
> +	switch (txg_calen_x) {
> +	case PAIR_A:
> +		val = BIT(15) | FIELD_PREP(AIROHA_PHY_CR_TX_R50_OFFSET_A_MASK, zcal_ctrl);
> +		phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> +			       MTK_PHY_RG_CR_TX_R50_OFFSET_A_B,
> +			       BIT(15) | AIROHA_PHY_CR_TX_R50_OFFSET_A_MASK, val);
> +		break;
> +	case PAIR_B:
> +		val = BIT(7) | FIELD_PREP(MTK_PHY_CR_TX_R50_OFFSET_B_MASK, zcal_ctrl);
> +		phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> +			       MTK_PHY_RG_CR_TX_R50_OFFSET_A_B,
> +			       BIT(7) | MTK_PHY_CR_TX_R50_OFFSET_B_MASK, val);
> +		break;
> +	case PAIR_C:
> +		val = BIT(15) | FIELD_PREP(AIROHA_PHY_CR_TX_R50_OFFSET_C_MASK, zcal_ctrl);
> +		phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> +			       MTK_PHY_RG_CR_TX_R50_OFFSET_C_D,
> +			       BIT(15) | AIROHA_PHY_CR_TX_R50_OFFSET_C_MASK, val);
> +		break;
> +	case PAIR_D:
> +		val = BIT(7) | FIELD_PREP(MTK_PHY_CR_TX_R50_OFFSET_D_MASK, zcal_ctrl);
> +		phy_modify_mmd(phydev, MDIO_MMD_VEND1,
> +			       MTK_PHY_RG_CR_TX_R50_OFFSET_C_D,
> +			       BIT(7) | MTK_PHY_CR_TX_R50_OFFSET_D_MASK, val);
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		goto exit;
> +	}
> +
> +exit:
> +	phy_lock_mdio_bus(phydev);
> +
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0, 0);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG0, 0);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG1, 0);
> +
> +	/* Enable tx slew control */
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0185, 0x0001);
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00fb, 0x0000);
> +
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0x0);
> +
> +	if (phy_package_offset(phydev))
> +		__phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6, 0x0);
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6,
> +				p0_ana_cal_rg6);
> +
> +	/* Restore BMCR */
> +	__phy_write(phydev, MII_BMCR, bmcr_tmp);
> +
> +	/* Restore MDI */
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0145, dev1e_145_tmp);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	phy_package_unlock(phydev);
> +
> +	return ret < 0 ? ret : 0;
> +}
> +
> +static int airoha_rx_offset_cal_sw(struct phy_device *phydev)
> +{
> +	phy_package_lock(phydev);
> +
> +	/* Hw bypass, Fw cal */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x96, 0x0);
> +	/* tx/rx_cal_criteria_value */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x37, 0x0033);
> +
> +	/* rx offset cal by Hw setup */
> +	phy_clear_bits_mmd(phydev, MDIO_MMD_VEND1, 0x39,
> +			   BIT(14) | BIT(11));
> +
> +	/* disable rtune calibration */
> +	phy_clear_bits_mmd(phydev, MDIO_MMD_VEND2, 0x107,
> +			   BIT(12));
> +
> +	/* bypass tx/rx dc offset cancellation process */
> +	phy_set_bits_mmd(phydev, MDIO_MMD_VEND1, 0x171,
> +			 BIT(8) | BIT(7));
> +
> +	/* rx offset calibration start */
> +	phy_set_bits_mmd(phydev, MDIO_MMD_VEND1, 0x39,
> +			 BIT(13));
> +
> +	/* rx offset calibration stop */
> +	phy_clear_bits_mmd(phydev, MDIO_MMD_VEND1, 0x39,
> +			   BIT(13));
> +
> +	usleep_range(10000, 11000);
> +
> +	phy_clear_bits_mmd(phydev, MDIO_MMD_VEND1, 0x171,
> +			   BIT(8) | BIT(7));
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x100, 0x0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x145, 0x1000);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_ANA_CAL_RG6, 0x1);
> +
> +	phy_package_unlock(phydev);
> +
> +	return 0;
> +}
> +
> +static int airoha_cal_sw(struct phy_device *phydev, enum CAL_ITEM cal_item,
> +			 u8 start_pair, u8 end_pair)
> +{
> +	u8 pair_n;
> +	int ret;
> +
> +	for (pair_n = start_pair; pair_n <= end_pair; pair_n++) {
> +		switch (cal_item) {
> +		case REXT:
> +			ret = airoha_rext_cal_sw(phydev);
> +			break;
> +		case TX_OFFSET:
> +			ret = airoha_tx_offset_cal_sw(phydev, pair_n);
> +			break;
> +		case TX_AMP:
> +			ret = airoha_tx_amp_cal_sw(phydev, pair_n);
> +			break;
> +		case TX_R50:
> +			ret = airoha_tx_r50_cal_sw(phydev, pair_n);
> +			break;
> +		case RX_OFFSET:
> +			ret = airoha_rx_offset_cal_sw(phydev);
> +			break;
> +		default:
> +			return -EINVAL;
> +		}
> +		if (ret)
> +			return ret;
> +	}
> +	return 0;
> +}
> +
> +static int airoha_start_cal(struct phy_device *phydev, enum CAL_ITEM cal_item,
> +			    enum CAL_MODE cal_mode, u8 start_pair,
> +			    u8 end_pair, u32 *buf)
> +{
> +	int ret;
> +
> +	switch (cal_mode) {
> +	case SW_M:
> +		ret = airoha_cal_sw(phydev, cal_item, start_pair, end_pair);
> +		break;
> +	default:
> +		return -EINVAL;
> +	}
> +
> +	if (ret) {
> +		phydev_err(phydev, "cal %d failed\n", cal_item);
> +		return -EIO;
> +	}
> +
> +	return 0;
> +}
> +
> +static int airoha_phy_calib(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +	int ret;
> +
> +	/* PreCalibrate Set */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x5c, 0x6666);
> +
> +	phy_package_lock(phydev);
> +
> +	if (!shared->rext_sw_calib_done) {
> +		ret = airoha_start_cal(phydev, REXT, SW_M, NO_PAIR, NO_PAIR, NULL);
> +		if (ret) {
> +			phy_package_unlock(phydev);
> +			return ret;
> +		}
> +
> +		shared->rext_sw_calib_done = true;
> +	}
> +
> +	phy_package_unlock(phydev);
> +
> +	ret = airoha_start_cal(phydev, TX_R50, SW_M, PAIR_A, PAIR_D, NULL);
> +	if (ret)
> +		return ret;
> +
> +	ret = airoha_start_cal(phydev, TX_OFFSET, SW_M, PAIR_A, PAIR_D, NULL);
> +	if (ret)
> +		return ret;
> +
> +	ret = airoha_start_cal(phydev, TX_AMP, SW_M, PAIR_A, PAIR_D, NULL);
> +	if (ret)
> +		return ret;
> +
> +	ret = airoha_start_cal(phydev, RX_OFFSET, SW_M, NO_PAIR, NO_PAIR, NULL);
> +	if (ret)
> +		return ret;
> +
> +	/* Gating, short with other pair */
> +	phy_package_lock(phydev);
> +
> +	phy_lock_mdio_bus(phydev);
> +
> +	__phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x15, 0x0);
> +
> +	__phy_package_write_mmd(phydev, 0, MDIO_MMD_VEND2, 0x100, 0x0);
> +
> +	phy_unlock_mdio_bus(phydev);
> +
> +	phy_package_unlock(phydev);
> +
> +	return 0;
> +}
> +
> +static int airoha_phy_auto_select_transformer(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +	int reg_271, reg_269, reg_26f;
> +	u8 phy_offset;
> +	u16 bmcr_tmp;
> +	int oldpage;
> +	int ret = 0;
> +	int val;
> +	int i;
> +
> +	phy_offset = phy_package_offset(phydev);
> +
> +	/* Serialize transformer detection with the other PHY calibrations */
> +	phy_package_lock(phydev);
> +
> +	reg_271 = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x271);
> +	if (reg_271 < 0)
> +		return reg_271;
> +
> +	reg_269 = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x269);
> +	if (reg_269 < 0)
> +		return reg_269;
> +
> +	reg_26f = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x26f);
> +	if (reg_26f < 0)
> +		return reg_26f;
> +
> +	/* Force 1G full duplex for calibration */
> +	bmcr_tmp = phy_read(phydev, MII_BMCR);
> +	phy_write(phydev, MII_BMCR, BMCR_FULLDPLX | BMCR_SPEED1000);
> +
> +	phy_modify_mmd(phydev, MDIO_MMD_VEND2, 0x271, GENMASK(4, 0),
> +		       FIELD_PREP(GENMASK(4, 0), 0x3));
> +
> +	phy_modify_mmd(phydev, MDIO_MMD_VEND2, 0x269, GENMASK(15, 12),
> +		       FIELD_PREP(GENMASK(15, 12), 0x2));
> +
> +	phy_modify_mmd(phydev, MDIO_MMD_VEND2, 0x26f, GENMASK(14, 12),
> +		       FIELD_PREP(GENMASK(14, 12), 0x0));
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, BIT(12));
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_A,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_A,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_B,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_B,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_C,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_C,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_D,
> +		      0x8000 | 0xf0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_D,
> +		      0x8000 | 0xf0);
> +
> +	/* Force pGA gain */
> +	oldpage = phy_select_page(phydev, MTK_PHY_PAGE_EXTENDED_52B5);
> +	__mtk_tr_modify(phydev, 0x1, 0xf, 0x10,
> +			GENMASK(20, 15),
> +			FIELD_PREP(GENMASK(20, 15), 0x1f));
> +
> +	__mtk_tr_modify(phydev, 0x1, 0xf, 0x11,
> +			GENMASK(23, 18) | GENMASK(15, 10) | GENMASK(7, 2),
> +			FIELD_PREP(GENMASK(23, 18), 0x1f) |
> +			FIELD_PREP(GENMASK(15, 10), 0x1f) |
> +			FIELD_PREP(GENMASK(7, 2), 0x1f));
> +	phy_restore_page(phydev, oldpage, 0);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xc9, 0xffff);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x151, 0x12);
> +
> +	switch (phy_offset) {
> +	case 0:
> +		val = 0x1;
> +		break;
> +	case 1:
> +		val = 0x3;
> +		break;
> +	case 2:
> +		val = 0x5;
> +		break;
> +	case 3:
> +		val = 0x7;
> +		break;
> +	default:
> +		ret = -EINVAL;
> +		goto exit;
> +	}
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x15,
> +		      FIELD_PREP(GENMASK(14, 12), val) | 0x161);
> +	msleep(500);
> +
> +	for (i = 0; i < 3; i++) {
> +		val = phy_read_mmd(phydev, MDIO_MMD_VEND2, 0x1a);
> +		if (val < 0) {
> +			ret = val;
> +			goto exit;
> +		}
> +	}
> +
> +	/* Check the value and report transformer type for later */
> +	shared->transformer_type[phy_offset] = val < 0xe0;
> +
> +exit:
> +	/* Switch to Default */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x15, 0x1000);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xdd, 0x0);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_A,
> +		      0x0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_A,
> +		      0x0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_B,
> +		      0x0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_B,
> +		      0x0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_C,
> +		      0x0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_C,
> +		      0x0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN0_D,
> +		      0x0);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, MTK_PHY_RG_DASN_DAC_IN1_D,
> +		      0x0);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xc9, 0xfff);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x151, 0x0);
> +
> +	oldpage = phy_select_page(phydev, MTK_PHY_PAGE_EXTENDED_52B5);
> +	__mtk_tr_modify(phydev, 0x1, 0xf, 0x10,
> +			GENMASK(20, 15),
> +			FIELD_PREP(GENMASK(20, 15), 0x4));
> +
> +	__mtk_tr_modify(phydev, 0x1, 0xf, 0x11,
> +			GENMASK(23, 18) | GENMASK(15, 10) | GENMASK(7, 2),
> +			FIELD_PREP(GENMASK(23, 18), 0x0) |
> +			FIELD_PREP(GENMASK(15, 10), 0x0) |
> +			FIELD_PREP(GENMASK(7, 2), 0x0));
> +	phy_restore_page(phydev, oldpage, 0);
> +
> +	/* Restore the fields changed for transformer detection. */
> +	phy_modify_mmd(phydev, MDIO_MMD_VEND2, 0x271, GENMASK(4, 0),
> +		       reg_271 & GENMASK(4, 0));
> +	phy_modify_mmd(phydev, MDIO_MMD_VEND2, 0x269, GENMASK(15, 12),
> +		       reg_269 & GENMASK(15, 12));
> +	phy_modify_mmd(phydev, MDIO_MMD_VEND2, 0x26f, GENMASK(14, 12),
> +		       reg_26f & GENMASK(14, 12));
> +
> +	/* Restore BMCR */
> +	phy_write(phydev, MII_BMCR, bmcr_tmp);
> +
> +	phy_package_unlock(phydev);
> +
> +	return ret;
> +}
> +
> +static int airoha_phy_tx_amp_compensation(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +
> +	u16 reg_1e_12_read;
> +	u16 reg_1e_16_read;
> +	u16 reg_1e_17_read;
> +	u16 reg_1e_18_read;
> +	u16 reg_1e_19_read;
> +	u16 reg_1e_20_read;
> +	u16 reg_1e_21_read;
> +	u16 reg_1e_22_read;
> +	u16 reg_1e_174_read;
> +	u16 reg_1e_175_read;
> +
> +	int reg_1e_12_header;
> +	int reg_1e_16_header;
> +	int reg_1e_17_header;
> +	int reg_1e_18_header;
> +	int reg_1e_19_header;
> +	int reg_1e_21_header;
> +	int reg_1e_174_header;
> +	int reg_1e_175_header;
> +
> +	int reg_1e_12_end;
> +	int reg_1e_16_end;
> +	int reg_1e_17_end;
> +	int reg_1e_18_end;
> +	int reg_1e_20_end;
> +	int reg_1e_22_end;
> +	int reg_1e_174_end;
> +	int reg_1e_175_end;
> +
> +	u8 phy_offset;
> +
> +	int txamp_low_limit = -3;
> +	int txamp_high_limit = 0x42;
> +
> +	int r50_low_limit = -8;
> +	int r50_high_limit = 0x88;
> +
> +	bool overflow;
> +	const int (*tx_amp_table)[CALIB_CONST_TYPE_MAX][4];
> +	int transformer_type, mdi_resister_type;
> +
> +	phy_offset = phy_package_offset(phydev);
> +
> +	transformer_type = shared->transformer_type[phy_offset];
> +	mdi_resister_type = shared->mdi_resister_type;
> +	tx_amp_table = &(*shared->tx_amp_compensation_tbl)[transformer_type][mdi_resister_type];
> +
> +	reg_1e_12_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x12);
> +	reg_1e_16_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x16);
> +	reg_1e_17_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x17);
> +	reg_1e_18_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x18);
> +	reg_1e_19_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x19);
> +	reg_1e_20_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x20);
> +	reg_1e_21_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x21);
> +	reg_1e_22_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x22);
> +	reg_1e_174_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x174);
> +	reg_1e_175_read = phy_read_mmd(phydev, MDIO_MMD_VEND1, 0x175);
> +
> +	reg_1e_12_header = ((reg_1e_12_read & 0xfc00) / 1024) +
> +			   (*tx_amp_table)[TX_AMP_1G_A][phy_offset];
> +	reg_1e_17_header = ((reg_1e_17_read & 0x3f00) / 256) +
> +			   (*tx_amp_table)[TX_AMP_1G_B][phy_offset];
> +	reg_1e_19_header = ((reg_1e_19_read & 0x3f00) / 256) +
> +			   (*tx_amp_table)[TX_AMP_1G_C][phy_offset];
> +	reg_1e_21_header = ((reg_1e_21_read & 0x3f00) / 256) +
> +			   (*tx_amp_table)[TX_AMP_1G_D][phy_offset];
> +
> +	overflow = false;
> +	if (reg_1e_12_header < txamp_low_limit ||
> +	    reg_1e_12_header > txamp_high_limit)
> +		overflow = true;
> +	if (reg_1e_17_header < txamp_low_limit ||
> +	    reg_1e_17_header > txamp_high_limit)
> +		overflow = true;
> +	if (reg_1e_19_header < txamp_low_limit ||
> +	    reg_1e_19_header > txamp_high_limit)
> +		overflow = true;
> +	if (reg_1e_21_header < txamp_low_limit ||
> +	    reg_1e_21_header > txamp_high_limit)
> +		overflow = true;
> +
> +	if (overflow) {
> +		reg_1e_12_header = 0x20;
> +		reg_1e_17_header = 0x20;
> +		reg_1e_19_header = 0x20;
> +		reg_1e_21_header = 0x20;
> +	} else {
> +		if (reg_1e_12_header < 0)
> +			reg_1e_12_header = 0;
> +		else if (reg_1e_12_header > 0x3f)
> +			reg_1e_12_header = 0x3f;
> +		if (reg_1e_17_header < 0)
> +			reg_1e_17_header = 0;
> +		else if (reg_1e_17_header > 0x3f)
> +			reg_1e_17_header = 0x3f;
> +		if (reg_1e_19_header < 0)
> +			reg_1e_19_header = 0;
> +		else if (reg_1e_19_header > 0x3f)
> +			reg_1e_19_header = 0x3f;
> +		if (reg_1e_21_header < 0)
> +			reg_1e_21_header = 0;
> +		else if (reg_1e_21_header > 0x3f)
> +			reg_1e_21_header = 0x3f;
> +	}
> +
> +	reg_1e_16_end = (reg_1e_16_read & 0x003f) + (*tx_amp_table)[TX_AMP_TEST_A][phy_offset];
> +	reg_1e_18_end = (reg_1e_18_read & 0x003f) + (*tx_amp_table)[TX_AMP_TEST_B][phy_offset];
> +	reg_1e_20_end = (reg_1e_20_read & 0x003f) + (*tx_amp_table)[TX_AMP_TEST_C][phy_offset];
> +	reg_1e_22_end = (reg_1e_22_read & 0x003f) + (*tx_amp_table)[TX_AMP_TEST_D][phy_offset];
> +
> +	overflow = false;
> +	if (reg_1e_16_end < txamp_low_limit ||
> +	    reg_1e_16_end > txamp_high_limit)
> +		overflow = true;
> +	if (reg_1e_18_end < txamp_low_limit ||
> +	    reg_1e_18_end > txamp_high_limit)
> +		overflow = true;
> +	if (reg_1e_20_end < txamp_low_limit ||
> +	    reg_1e_20_end > txamp_high_limit)
> +		overflow = true;
> +	if (reg_1e_22_end < txamp_low_limit ||
> +	    reg_1e_22_end > txamp_high_limit)
> +		overflow = true;
> +
> +	if (overflow) {
> +		reg_1e_16_end = 0x20;
> +		reg_1e_18_end = 0x20;
> +		reg_1e_20_end = 0x20;
> +		reg_1e_22_end = 0x20;
> +	} else {
> +		if (reg_1e_16_end < 0)
> +			reg_1e_16_end = 0;
> +		else if (reg_1e_16_end > 0x3f)
> +			reg_1e_16_end = 0x3f;
> +		if (reg_1e_18_end < 0)
> +			reg_1e_18_end = 0;
> +		else if (reg_1e_18_end > 0x3f)
> +			reg_1e_18_end = 0x3f;
> +		if (reg_1e_20_end < 0)
> +			reg_1e_20_end = 0;
> +		else if (reg_1e_20_end > 0x3f)
> +			reg_1e_20_end = 0x3f;
> +		if (reg_1e_22_end < 0)
> +			reg_1e_22_end = 0;
> +		else if (reg_1e_22_end > 0x3f)
> +			reg_1e_22_end = 0x3f;
> +	}
> +
> +	reg_1e_16_header = ((reg_1e_16_read & 0xfc00) / 1024) +
> +			   (*tx_amp_table)[TX_AMP_100M_A][phy_offset];
> +	reg_1e_18_header = ((reg_1e_18_read & 0x3f00) / 256) +
> +			   (*tx_amp_table)[TX_AMP_100M_B][phy_offset];
> +
> +	overflow = false;
> +	if (reg_1e_16_header < txamp_low_limit ||
> +	    reg_1e_16_header > txamp_high_limit)
> +		overflow = true;
> +	if (reg_1e_18_header < txamp_low_limit ||
> +	    reg_1e_18_header > txamp_high_limit)
> +		overflow = true;
> +
> +	if (overflow) {
> +		reg_1e_16_header = 0x20;
> +		reg_1e_18_header = 0x20;
> +	} else {
> +		if (reg_1e_16_header < 0)
> +			reg_1e_16_header = 0;
> +		else if (reg_1e_16_header > 0x3f)
> +			reg_1e_16_header = 0x3f;
> +		if (reg_1e_18_header < 0)
> +			reg_1e_18_header = 0;
> +		else if (reg_1e_18_header > 0x3f)
> +			reg_1e_18_header = 0x3f;
> +	}
> +
> +	reg_1e_12_end = (reg_1e_12_read & 0x003f) + (*tx_amp_table)[TX_AMP_10M_A][phy_offset];
> +	reg_1e_17_end = (reg_1e_17_read & 0x003f) + (*tx_amp_table)[TX_AMP_10M_B][phy_offset];
> +
> +	overflow = false;
> +	if (reg_1e_12_end < txamp_low_limit ||
> +	    reg_1e_12_end > txamp_high_limit)
> +		overflow = true;
> +	if (reg_1e_17_end < txamp_low_limit ||
> +	    reg_1e_17_end > txamp_high_limit)
> +		overflow = true;
> +
> +	if (overflow) {
> +		reg_1e_12_end = 0x20;
> +		reg_1e_17_end = 0x20;
> +	} else {
> +		if (reg_1e_12_end < 0)
> +			reg_1e_12_end = 0;
> +		else if (reg_1e_12_end > 0x3f)
> +			reg_1e_12_end = 0x3f;
> +		if (reg_1e_17_end < 0)
> +			reg_1e_17_end = 0;
> +		else if (reg_1e_17_end > 0x3f)
> +			reg_1e_17_end = 0x3f;
> +	}
> +
> +	reg_1e_174_header = ((reg_1e_174_read & 0x7f00) / 256) + (*tx_amp_table)[R50_A][phy_offset];
> +	reg_1e_174_end = (reg_1e_174_read & 0x007f) + (*tx_amp_table)[R50_B][phy_offset];
> +	reg_1e_175_header = ((reg_1e_175_read & 0x7f00) / 256) + (*tx_amp_table)[R50_C][phy_offset];
> +	reg_1e_175_end = (reg_1e_175_read & 0x007f) + (*tx_amp_table)[R50_D][phy_offset];
> +
> +	overflow = false;
> +	if (reg_1e_174_header < r50_low_limit ||
> +	    reg_1e_174_header > r50_high_limit)
> +		overflow = true;
> +	if (reg_1e_174_end < r50_low_limit ||
> +	    reg_1e_174_end > r50_high_limit)
> +		overflow = true;
> +	if (reg_1e_175_header < r50_low_limit ||
> +	    reg_1e_175_header > r50_high_limit)
> +		overflow = true;
> +	if (reg_1e_175_end < r50_low_limit ||
> +	    reg_1e_175_end > r50_high_limit)
> +		overflow = true;
> +
> +	if (overflow) {
> +		reg_1e_174_header = 0x34;
> +		reg_1e_174_end = 0x34;
> +		reg_1e_175_header = 0x34;
> +		reg_1e_175_end = 0x34;
> +	} else {
> +		if (reg_1e_174_header < 0)
> +			reg_1e_174_header = 0;
> +		else if (reg_1e_174_header > 0x7f)
> +			reg_1e_174_header = 0x7f;
> +		if (reg_1e_174_end < 0)
> +			reg_1e_174_end = 0;
> +		else if (reg_1e_174_end > 0x7f)
> +			reg_1e_174_end = 0x7f;
> +		if (reg_1e_175_header < 0)
> +			reg_1e_175_header = 0;
> +		else if (reg_1e_175_header > 0x7f)
> +			reg_1e_175_header = 0x7f;
> +		if (reg_1e_175_end < 0)
> +			reg_1e_175_end = 0;
> +		else if (reg_1e_175_end > 0x7f)
> +			reg_1e_175_end = 0x7f;
> +	}
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x12,
> +		      (reg_1e_12_header * 1024) + reg_1e_12_end);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x16,
> +		      (reg_1e_16_header * 1024) + reg_1e_16_end);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x17,
> +		      (reg_1e_17_header * 256) + reg_1e_17_end);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x18,
> +		      (reg_1e_18_header * 256) + reg_1e_18_end);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x19,
> +		      (reg_1e_19_read & 0x00ff) + (reg_1e_19_header * 256));
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x20,
> +		      (reg_1e_20_read & 0xff00) + reg_1e_20_end);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x21,
> +		      (reg_1e_21_read & 0x00ff) + (reg_1e_21_header * 256));
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x22,
> +		      (reg_1e_22_read & 0xff00) + reg_1e_22_end);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x174,
> +		      0x8080 + (reg_1e_174_header * 256) + reg_1e_174_end);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x175,
> +		      0x8080 + (reg_1e_175_header * 256) + reg_1e_175_end);
> +
> +	return 0;
> +}
> +
> +static int an7581_phy_config_init_eee(struct phy_device *phydev)
> +{
> +	struct mtk_socphy_priv *priv = phydev->priv;
> +	int ret;
> +
> +	/* Default to EEE off on the first initialization */
> +	if (!priv->eee_default_set) {
> +		linkmode_zero(phydev->advertising_eee);
> +		phydev->eee_cfg.eee_enabled = false;
> +		priv->eee_default_set = true;
> +	}
> +
> +	if (!phydev->eee_cfg.eee_enabled)
> +		return 0;
> +
> +	/* Restore the configured EEE advertisement after tuning */
> +	ret = genphy_c45_an_config_eee_aneg(phydev);
> +	if (ret <= 0)
> +		return ret;
> +
> +	return genphy_restart_aneg(phydev);
> +}
> +
> +static int an7581_phy_package_config_init_once(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +
> +	/* FIXME: Read SoC PDIDR if available or default to 2 (latest) */
> +	shared->soc_pdidr = 2;
> +
> +	shared->mdi_resister_type = MDI_5R;
> +	if (shared->soc_pdidr == 2)
> +		shared->tx_amp_compensation_tbl = &an7581_tx_amp_compensation_tbl[1];
> +	else
> +		shared->tx_amp_compensation_tbl = &an7581_tx_amp_compensation_tbl[0];
> +	shared->r50_cal_tbl = an7581_zcal_to_r45ohm;
> +
> +	return 0;
> +}
> +
> +static int an7581_phy_config_init(struct phy_device *phydev)
> +{
> +	struct airoha_socphy_shared *shared = phy_package_get_priv(phydev);
> +	u8 phy_offset;
> +	int oldpage;
> +	int ret;
> +
> +	phy_offset = phy_package_offset(phydev);
> +
> +	if (phy_package_init_once(phydev)) {
> +		ret = an7581_phy_package_config_init_once(phydev);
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
> +	/* RX setting for 5R_TXMR before AN setting */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe6, 0x1111);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe7, 0x5555);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xe9, 0x0001);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0xfe, 0x0000);
> +
> +	/* Long Loop Reach setting */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x11, 0xff00);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x202, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x203, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x204, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x205, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x206, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x207, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x208, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x209, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x20a, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x20b, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x20e, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x20f, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x210, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x211, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x212, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x213, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x214, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x215, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x216, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x217, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21a, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21b, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21c, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21d, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21e, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x21f, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x220, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x221, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x222, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x223, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x226, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x227, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x228, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x229, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22a, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22b, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22c, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22d, 0x0025);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22e, 0x2310);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x22f, 0x0025);
> +
> +	/* RX Setting */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3c, 0xc000);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3d, 0x0000);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x3e, 0xc000);
> +
> +	/* EEE setting */
> +	phy_write_mmd(phydev, MDIO_MMD_AN, MDIO_AN_EEE_ADV, 0);
> +
> +	/* RX */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x41, 0x3333);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x44, 0x00c0);
> +
> +	/* 10M settings */
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x1a3, 0x00d2);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x1a4, 0x010e);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x27b, 0x1177);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x27c, 0x0808);
> +
> +	oldpage = phy_select_page(phydev, MTK_PHY_PAGE_EXTENDED_1);
> +	__phy_write(phydev, 0x14, 0x3a18);
> +	phy_restore_page(phydev, oldpage, 0);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x269, 0x2114);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x26a, 0x1113);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x26f, 0x0000);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x271, 0x2c63);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x272, 0x0c2b);
> +
> +	/* EEE set because power down can't set tokenring */
> +	oldpage = phy_select_page(phydev, MTK_PHY_PAGE_EXTENDED_52B5);
> +	__mtk_tr_write(phydev, 0x0, 0x7, 0x15, 0x0055a0);
> +	__mtk_tr_write(phydev, 0x0, 0x7, 0x17, 0x07ff3f);
> +	__mtk_tr_write(phydev, 0x1, 0xf, 0x0, 0x00001e);
> +	__mtk_tr_write(phydev, 0x1, 0xf, 0x1, 0x6fb90a);
> +	__mtk_tr_write(phydev, 0x1, 0xf, 0x18, 0x0e2f00);
> +	__mtk_tr_write(phydev, 0x1, 0xd, 0x26, 0x444444);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0x3, 0x000004);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0x6, 0x2ebaef);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0x8, 0x00000b);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0xc, 0x00504d);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0xd, 0x02314f);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0xf, 0x003028);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0x10, 0x00000a);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0x11, 0x040001);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0x14, 0x00024a);
> +	__mtk_tr_write(phydev, 0x2, 0xd, 0x1c, 0x003210);
> +	phy_restore_page(phydev, oldpage, 0);
> +
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x120, 0x8014);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x122, 0xffff);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x144, 0x0200);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x14a, 0xee20);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x19b, 0x0111);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x234, 0x1181);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x238, 0x0120);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x239, 0x0117);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x2d1, 0x0733);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x323, 0x0011);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x324, 0x013f);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x326, 0x0037);
> +	phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x268, 0x07f4);
> +
> +	if (shared->transformer_type[phy_offset] == TXMR) {
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00, 0x0187);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x01, 0x01cc);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x02, 0x01c2);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x03, 0x0109);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x04, 0x020b);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0202);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x06, 0x0387);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x07, 0x03c5);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x08, 0x03c2);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x09, 0x0309);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0a, 0x000e);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0b, 0x0002);
> +
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0880);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0880);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0880);
> +		phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0880);
> +	} else {
> +		if (shared->soc_pdidr == 2) {
> +			phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x269, 0x1114);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x26a, 0x1113);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x26f, 0x2000);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x271, 0x4c88);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND2, 0x272, 0x0c2b);
> +
> +			/* 100M sharp */
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00, 0x0190);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x01, 0x01c8);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x02, 0x01c0);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x03, 0x0030);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x04, 0x0208);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0000);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x06, 0x0318);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x07, 0x03c8);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x08, 0x03c0);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x09, 0x0230);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0a, 0x0008);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0b, 0x0200);
> +
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0885);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0885);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0885);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0885);
> +		} else {
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x00, 0x0190);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x01, 0x01cf);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x02, 0x01c0);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x03, 0x0030);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x04, 0x020f);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x05, 0x0000);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x06, 0x0318);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x07, 0x03cf);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x08, 0x03c0);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x09, 0x0230);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0a, 0x000f);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x0b, 0x0200);
> +
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x23, 0x0003);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x24, 0x0003);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x25, 0x0003);
> +			phy_write_mmd(phydev, MDIO_MMD_VEND1, 0x26, 0x0003);
> +		}
> +	}
> +
> +	return an7581_phy_config_init_eee(phydev);
> +}
> +
> +static int airoha_phy_probe(struct phy_device *phydev)
>  {
>  	struct mtk_socphy_priv *priv;
>  	struct pinctrl *pinctrl;
> +	int ret;
>  
>  	/* Toggle pinctrl to enable PHY LED */
>  	pinctrl = devm_pinctrl_get_select(&phydev->mdio.dev, "gbe-led");

[Severity: Medium]
None of the phy_select_page() calls added here check the returned
oldpage. phy_select_page() returns a negative errno if reading the
current page or writing the new one fails. The bus lock is still held
in that case. The PHY is left on whatever page was selected before,
normally the standard page.

The __mtk_tr_modify() calls below then run anyway. They access C22
registers 0x10, 0x11 and 0x12 on that page, which on the standard page
are unrelated vendor registers. The same goes for:

- the restore block later in airoha_phy_auto_select_transformer()
- the __phy_write() of 0x14 meant for MTK_PHY_PAGE_EXTENDED_1
- the sixteen __mtk_tr_write() calls in an7581_phy_config_init()

All four sites also pass 0 to phy_restore_page() and ignore its return
value. If writing the old page back fails, the PHY stays on the
extended page and config_init still returns 0. The phy_write_mmd()
calls that follow, and phylib's own BMCR and BMSR accesses, would then
presumably land on the wrong page.

The usual pattern is:

    oldpage = phy_select_page(phydev, page);
    if (oldpage >= 0) {
        ...
    }
    ret = phy_restore_page(phydev, oldpage, ret);

For the single 0x14 write, phy_write_paged() handles all of this. The
AN7583 patch later in this series already uses it for its paged
writes. Could these sites be converted, with the errors propagated to
the caller?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216065812.1788737-1-ansuelsmth%40gmail.com
