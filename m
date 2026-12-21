Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817779;
	b=zuzzWzpJmR95MggqbuLpl5ohWUve1/9k6csdOehStyAbe+vNSjP2hjU228hzaEa0E5pj
	 GVtQwHjdprrUwOPQvvKlI3hD6hVhnWdX2PRGRzQsHgzdtjkhii5RM5NWij1xPDdBXrBlR
	 RsR+tFWBNfWjcvl9tiq9gSCZd84j7LEYBm0jHp5W9LFPc5ATT/vmieTXDjxD2MUSaUsCP
	 vVz8ZjaImreGNhbuT1TxWHErscksXJrbOFLPmusp9AGjX2sVX2cGchVTbUhuOc3N3K2i8
	 krXeUwgqHxJFSeQ6owRuHy6trPhUSWksJ/teGRxUxI/w04aHZQWcfU/1q8B0ak/2ncA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817779;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=eraYUz0ZoVAh6p03WymEQeray+A73sR3vAGraO8zfXY=;
	b=xjwcl0n0uBuxQDWBkHjU+6yZTq5B5Q6W3kh8LFCgzV8pcGYyEMl9Roe7Z6bHxirqzDiO
	 iUTWIwXxh8kZ++onCAhxLdRxhXrPCGy/k016tjeKeJaKoYVnRU2eQPrcD1hCM8m1aMeT6
	 dTTMSTm2fuJzLbOIox/e4OpTs5NBKjwhNYrcmLgcYMF3QHiXkLYPcnVBzeAAF1yWrIQm6
	 xb84WFzb/VkTKOJ8fDTATpzjAUEyf2feJHRq3DHh3r4DmGBzCp6IqCBB6BsQV5JSrsdnk
	 Mbq28gPWh69ad70B3okvnrIOd68tkPY58TQfdkNvbka2NDtuzED6/tm4VOUhPpvbNGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=motor-comm.com;
	spf=pass smtp.mailfrom=motor-comm.com;
	arc=none smtp.remote-ip=115.124.28.147
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com [115.124.28.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59DE4606A31A;
	Mon, 21 Dec 2026 01:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59DE4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=motor-comm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=motor-comm.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00192309-0.000340793-0.997736;FP=8282500276096091314|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=kyle.switch@motor-comm.com;NM=1;PH=DS;RN=19;RT=19;SR=0;TI=SMTPD_---.kSL3ttt_1797817766;
Received: from 10.10.26.192(mailfrom:kyle.switch@motor-comm.com fp:SMTPD_---.kSL3ttt_1797817766 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 21 Dec 2026 09:49:27 +0800
Message-ID: <bee22a15-a3dd-40f3-9cbd-bce5e1c3d991@motor-comm.com>
Date: Mon, 21 Dec 2026 09:49:25 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v31 4/4] net: phy: Add driver for Motorcomm Quad
 2.5GbE phy
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, Frank.Sae@motor-comm.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 ming.xu@motor-comm.com, xiaolin.xu@motor-comm.com,
 jianmin.wang@motor-comm.com
References: <20261217084954.2475807-5-kyle.switch@motor-comm.com>
 <179772740234.3147.6991452022669134868@kernel.org>
Content-Language: en-US
From: Kyle Switch <kyle.switch@motor-comm.com>
In-Reply-To: <179772740234.3147.6991452022669134868@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


On 12/20/26 08:43, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 6 potential
> issue(s) to consider.
>
> Critical: 0 · High: 0 · Medium: 4 · Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] The package-wide "init once" flags `priv->sds_initialized` and
>    `priv->utp_shared_initialized[]` are set once and never cleared.
> - [Medium] `yt8824_config_utp_init_paged()` does three things on the UTP
>    without the SerDes-isolate workaround: - sets BMCR_PDOWN; - later…
> - [Medium] The error paths of `yt8824_power_on()` and
>    `yt8824_power_down()` can return with the UTP PMA still in 10GBASE-T…
> - [Medium] `yt8824_sds_isolate_and_softreset_paged()` and
>    `yt8824_extern_sds_softreset()` call `read_poll_timeout(__phy_read,…
> - [Low] The commit message says `phy_package_get_base_addr()` is used to
>    identify the first two and last two UTPs.
> - [Low] net: phy: motorcomm: duplicated PMA/SerDes wrapper in YT8824
>    reset/power paths
>
> --
>
> net: phy: Add driver for Motorcomm Quad 2.5GbE phy
>
> This adds support for the Motorcomm YT8824 quad-port 2.5G PHY to the
> existing motorcomm driver. It uses the phy_package helpers for the shared
> top extended register space. Package-wide SerDes and UTP-pair init is
> guarded by flags in a shared private struct, and the package mode comes
> from a motorcomm,package-mode DT property.
>
>> diff --git a/drivers/net/phy/motorcomm.c b/drivers/net/phy/motorcomm.c
>> index 958ea615678cd..96177645eeb3d 100644
>> --- a/drivers/net/phy/motorcomm.c
>> +++ b/drivers/net/phy/motorcomm.c
> [ ... ]
>
>> @@ -3659,126 +3998,1978 @@ static int yt8821_resume(struct phy_device *phydev)
> [ ... ]
>
>> +static int yt8824_sds_isolate_and_softreset_paged(struct phy_device *phydev)
>> +{
>> +	int old_page = YT8824_RSSR_UTP_SPACE;
>> +	int val = 0;
>> +	int ret = -1;
>> +
>> +	old_page = phy_select_page(phydev, YT8824_RSSR_SERDES_SPACE);
>> +	if (old_page < 0)
>> +		goto err_restore_page;
>> +
>> +	/* sds softreset and disable isolate */
>> +	ret = __phy_modify(phydev, MII_BMCR, BMCR_RESET | BMCR_ISOLATE,
>> +			   BMCR_RESET & ~BMCR_ISOLATE);
>> +	if (ret < 0)
>> +		goto err_restore_page;
>> +
>> +	/* For operations on the SerDes address space, the lock must be held
>> +	 * throughout the entire process to prevent other PHY operations from
>> +	 * mistakenly switching the address space to UTP, since the four PHYs
>> +	 * share the bit that switches the address space.
>> +	 */
>> +	ret = read_poll_timeout(__phy_read, val,
>> +				(val < 0) || !(val & BMCR_RESET), 50000, 600000,
>> +				true, phydev, MII_BMCR);
> [Severity: Medium]
> Does this hold the bus-wide MDIO mutex for at least 50ms on every call?
>
> phy_select_page() takes mdio_bus->mdio_lock through phy_save_page(), and
> only phy_restore_page() releases it:
>
> phy_select_page()
>      phy_save_page()
>          phy_lock_mdio_bus(phydev);
>
> sleep_before_read is true, so each call sleeps at least 50ms, and up to
> 600ms, with mdio_lock held. During that time every other MDIO access on
> the bus is blocked. That covers unrelated PHY state machines, DSA switch
> accesses and MII ioctls.
>
> yt8824_extern_sds_softreset() uses the same read_poll_timeout() pattern
> between phy_select_page() and phy_restore_page().
>
> These run several times per port. In qxgmii mode, config_init calls
> yt8824_extern_sds_softreset() and then yt8824_soft_reset(). Suspend and
> resume also go through these paths, and phy_init_hw() calls
> yt8824_soft_reset() as well.
>
> The comment explains why the lock has to be held across the sequence.
> Could the poll skip the initial sleep, or use a shorter interval, so the
> bus is not stalled for hundreds of milliseconds per package?
>
> [ ... ]

thank you for your review, The bus-wide lock is required here and

cannot be narrowed, because of how the YT8824 address space is selected.

The sequence accesses the SDS address space, not the UTP register space.

On YT8824 the address-space select is shared: the four UTP ports share a

single select bit. So while we are polling in the SDS address space, any

other UTP access that goes through the same select would switch the address

space out from under us and the poll would read from the wrong space

(or the soft reset would be applied to the wrong space).

That is exactly why the lock has to be held across the whole

phy_select_page() ... phy_restore_page() sequence: it is not protecting just

our own register accesses, it is preventing another UTP port from

reprogramming the shared select bit mid-sequence.

Given that, skipping the initial sleep or shortening the interval does not

remove the fundamental requirement to keep the shared select stable for

the duration of the reset/poll. The lock duration is a direct consequence of

the hardware design (shared select bit across 4 UTP ports), not of the

poll parameters.

That said, if there is a way to shorten the worst-case poll time without

weakening the protection (e.g. a shorter interval with the same lock

scope), I'm happy to consider it, but I don't think the current locking 
is wrong.

>> +static int yt8824_utp_shared_group(struct phy_device *phydev, int addr)
>> +{
>> +	struct yt8824_shared_priv *priv = phy_package_get_priv(phydev);
>> +	int base_addr;
>> +
>> +	base_addr = phy_package_get_base_addr(phydev);
>> +	if (priv->package_mode == PHY_INTERFACE_MODE_INTERNAL)
>> +		base_addr = 4;
>> +	else
>> +		base_addr = base_addr - 4;
> [Severity: Low]
> The commit message says:
>
>    Use phy_package_get_base_addr() in phylib.h to get the base_addr to
>    identify the first two UTPs and the last two UTPs of YT8824.
>
> In PHY_INTERFACE_MODE_INTERNAL, though, the value from
> phy_package_get_base_addr() is overwritten with a hard-coded 4. In
> 10g-qxgmii mode the code assumes the package reg equals the first member
> address plus 4.
>
> yt8824_phy_package_probe_once() describes itself as package-wide DT
> validation. It only checks the motorcomm,package-mode string, not the
> package reg or the member addresses.
>
> For 10g-qxgmii the binding only limits member addresses with
> "maximum: 30", which has nothing to do with the package reg. A
> schema-valid layout the driver cannot handle therefore passes probe. It
> fails later in config_init with "invalid UTP addr" from
> yt8824_config_utp_top_ext_init_paged().
>
> Could the address layout be checked in yt8824_phy_package_probe_once(),
> and could the commit message be updated to match what the code does?
>
> [ ... ]
>
>> +static int yt8824_config_utp_init_paged(struct phy_device *phydev)
>> +{
> [ ... ]
>
>> +	ret = phy8824_page_write_with_lock(phydev, YT8824_RSSR_UTP_SPACE);
>> +	if (ret < 0)
>> +		return ret;
>> +
>> +	/*
>> +	 * No SerDes isolate workaround here: this runs only from
>> +	 * yt8824_config_init(), before the shared lane is active, and
>> +	 * yt8824_soft_reset() at the end of config_init applies the full
>> +	 * isolate/softreset sequence. Do not call this outside the
>> +	 * config_init path without adding the workaround.
>> +	 */
>> +	ret = phy_modify(phydev, MII_BMCR, BMCR_PDOWN, BMCR_PDOWN);
>> +	if (ret < 0)
>> +		goto err_restore;
> [Severity: Medium]
> Is the "before the shared lane is active" precondition accurate?
>
> phy_init_hw() always calls soft_reset before config_init:
>
> phy_init_hw()
>      phydev->drv->soft_reset()  -> yt8824_soft_reset()
>          yt8824_sds_isolate_and_softreset_paged()   /* clears BMCR_ISOLATE */
>      phydev->drv->config_init() -> yt8824_config_init()
>          yt8824_config_utp_init_paged()
>              BMCR_PDOWN set/clear, BMCR_RESET | BMCR_ANENABLE, no isolate
>
> In qxgmii mode the SerDes lane is therefore out of isolation by the time
> this runs. For the second to fourth ports, and on re-attach or resume,
> the shared QXGMII lane is already up and sibling ports may be passing
> traffic.
>
> yt8824_soft_reset(), yt8824_power_on() and yt8824_power_down() all wrap
> UTP power or reset changes with TESTMODE_1 plus SerDes isolate. Is it
> safe to skip that here?
>
> Also, yt8824_config_init() drops shared_lock before the corrective reset:
>
>      mutex_unlock(&priv->shared_lock);
>
>      ret = yt8824_soft_reset(phydev);
>
> The "full isolate/softreset sequence at the end of config_init" is
> therefore not atomic with this init step. A sibling port's suspend,
> resume, soft_reset or config_aneg can run in between.
>
> [ ... ]

Agreed on both points.

The "before the shared lane is active" assumption does not hold:

phy_init_hw() runs soft_reset before config_init, and

yt8824_sds_isolate_and_softreset_paged() clears BMCR_ISOLATE, so the

SerDes lane is already out of isolation by the time

yt8824_config_utp_init_paged() runs. For ports 2..4 and on

re-attach/resume the shared QXGMII lane is up with siblings possibly

passing traffic.

I'll wrap the UTP register updates in yt8824_config_utp_init_paged()

with TESTMODE_1 plus SerDes isolate (matching soft_reset/power_on/

power_down), and keep shared_lock held across yt8824_soft_reset() so the

init-then-reset sequence is atomic. I'll also fix the stale comment.

Will respin.

pw-bot: cr
>> +static int yt8824_extern_config_sds_init_paged(struct phy_device *phydev)
>> +{
>> +	struct yt8824_shared_priv *priv = phy_package_get_priv(phydev);
>> +	int old_page = YT8824_RSSR_UTP_SPACE;
>> +	int val_1, val_2, val_3, tmp;
>> +	int ctrl = 0;
>> +	int mask = 0;
>> +	int ret = -1;
>> +
>> +	/* return directly if sds already initialized. */
>> +	if (priv->sds_initialized)
>> +		return 0;
> [Severity: Medium]
> What restores the shared SerDes and UTP-pair registers after the chip
> loses its state?
>
> priv->sds_initialized and priv->utp_shared_initialized[] are only cleared
> in yt8824_phy_package_probe_once(). That runs once per shared priv
> allocation.
>
> phylib runs phy_init_hw() -> soft_reset -> config_init again on every
> attach, through phy_attach_direct(), and on system resume, through
> mdio_bus_phy_resume(). On those later calls this function returns early.
> yt8824_config_utp_top_ext_init_paged() returns early as well:
>
>      if (priv->utp_shared_initialized[grp])
>          return 0;
>
> The chip can lose register state in between. The PHY rail may be powered
> off in system sleep. A reset GPIO may also be asserted by
> phy_detach_internal() or phy_remove() through phy_device_reset(phydev, 1),
> then deasserted in phy_init_hw().
>
> In those cases, would the efuse-derived SerDes trims, the CDR/AFE/DFE
> tuning, the UTP-pair PLL calibration and DAC bias, and the TX reset
> sequencing all stay at reset defaults? Nothing would report an error.
>
> The other Motorcomm PHYs in this file, such as yt8821 and yt8531, redo
> their full init on every config_init. Should these flags be cleared on
> suspend or detach, or should the shared init always be reapplied?
>
> [ ... ]

These two flags indicate whether some shared registers have been

initialized. In this version, can we hold off on adding logic to clear

these two flags in phy_detach and phy_remove, and add that in

the next version? The difference from the other two PHYs is that

they are single-port PHYs and have no shared registers.



>> +static int yt8824_power_on(struct phy_device *phydev)
>> +{
>> +	struct yt8824_shared_priv *priv = phy_package_get_priv(phydev);
>> +	bool in_testmode1 = false;
>> +	bool sds_isolated = false;
>> +	int ret;
>> +	int r;
>> +
>> +	if (!priv)
>> +		return -ENODEV;
>> +
>> +	if (priv->package_mode == PHY_INTERFACE_MODE_INTERNAL) {
>> +		ret = yt8824_utp_set_pma_test_mode(phydev,
>> +						   MDIO_PMA_10GBT_TESTMODE_1);
>> +		if (ret < 0)
>> +			goto retry;
>> +		in_testmode1 = true;
>> +
>> +		ret = yt8824_utp_power_on(phydev);
>> +		if (ret < 0)
>> +			goto retry;
> [Severity: Low]
> yt8824_soft_reset(), yt8824_power_on() and yt8824_power_down() all
> open-code the same sequence: switch the UTP PMA to TESTMODE_1, isolate
> the SerDes when not in internal mode, do one UTP operation, go back to
> TESTMODE_NORMAL, then release isolation with
> yt8824_sds_isolate_and_softreset_paged(). Only the middle step differs
> (yt8824_utp_softreset_paged(), yt8824_utp_power_on() or
> yt8824_utp_power_down()).
>
> Inside each function, the PHY_INTERFACE_MODE_INTERNAL and qxgmii
> branches also repeat the TESTMODE_1, UTP operation and TESTMODE_NORMAL
> steps. Only the two SerDes calls actually depend on
> priv->package_mode.
>
> The copies have already drifted apart. yt8824_soft_reset() always
> goes through yt8824_restore_working_status() on error. In contrast,
> yt8824_power_on() and yt8824_power_down() track in_testmode1 and
> sds_isolated separately, and can return with the PMA still in
> TESTMODE_1 on some error paths.
>
> Could the sequence live in one helper that takes the UTP operation as
> a parameter, with only the isolate and release steps guarded by
> priv->package_mode != PHY_INTERFACE_MODE_INTERNAL? That would remove
> well over a hundred lines and give all three paths the same error
> unwind.
>
> [ ... ]
>
>> +	} else {
>> +		ret = yt8824_utp_set_pma_test_mode(phydev,
>> +						   MDIO_PMA_10GBT_TESTMODE_1);
>> +		if (ret < 0)
>> +			goto retry;
>> +		in_testmode1 = true;
>> +
>> +		ret = yt8824_sds_isolate_paged(phydev);
>> +		if (ret < 0)
>> +			goto retry;
>> +		sds_isolated = true;
> [ ... ]
>
>> +retry:
>> +	/* Only undo BMCR_PDOWN while still inside the TESTMODE_1 window. */
>> +	if (in_testmode1) {
>> +		r = yt8824_utp_power_down(phydev);
>> +		if (ret >= 0 && r < 0)
>> +			ret = r;
>> +	}
>> +
>> +	/* Only release isolation if it was actually established. */
>> +	if (sds_isolated)
>> +		ret = yt8824_restore_working_status(phydev, ret);
>> +
>> +	return ret;
> [Severity: Medium]
> Can this error path return with the UTP PMA still in TESTMODE_1?
>
> >From the retry label, TESTMODE_NORMAL is only written by
> yt8824_restore_working_status(), and that is only called when
> sds_isolated is true.
>
> In internal mode sds_isolated is never set. If yt8824_utp_power_on() or
> the TESTMODE_NORMAL write fails after TESTMODE_1 was entered, the code
> only sets BMCR_PDOWN again and returns. The port is then left powered
> down and in test mode after a failed resume.
>
> In qxgmii mode, if yt8824_sds_isolate_paged() fails after TESTMODE_1
> succeeded, in_testmode1 is true but sds_isolated is false, so NORMAL is
> not restored there either.
>
> yt8824_power_down() has the same retry structure and the same gap.
> yt8824_soft_reset() differs: its retry path always calls
> yt8824_restore_working_status().
>
> [ ... ]

will fix in next patch.

pw-bot: cr

