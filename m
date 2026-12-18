Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593934;
	b=HrH2RXrS35richTNY9Jg5vGMoNlx4HgV40/wEuDSy1Qwa8AMc90rPgWUr4lGkt8sZzqs
	 eitSML7xVFRCIJN7ckBWhoj1SNHMGI1a4RHVsQoxVdMyNQS2zPRnk9tI1AVbTiYzf7vBt
	 eiMQNUfIazmsQzIirCgIBVA56ImOPRknTw8Xu3w5N02W9EIYjFefWWTmCo18PeRfmm0t0
	 DWAro1O5IX11DzZu3OESHTYsEIlfqgFlmI+axXIhkAD+e5NVWa4t0b1g0UgEQDQzo+lXM
	 vJm6skjrdPriMIrp9HSV8qWObLdYPCw9oIMBVL2t6hpoOnQbNuQ7PDcj9e7JG10n3Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593934;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=OUuueZq/r3Z8sEykOimCdAzoolsbVJ4Br9Ms4zW6WF8=;
	b=wnc77qqLD3up/aeBCoUgW0wNiDkQ53OqQ8srIQoeOYay3Xkyyaox8mbbK7zJIzRYHPDN
	 iLIKKgYKCKLp/lvWpTy+L8owatTeSBwLNwN/HWGiTSsncNMu5uovZ6PbsSK8m0/zWpxbD
	 0K0EC7g8kgIr/oTgI1RDkb1TfPv7uXe3+WIbU+kXLLRa1MSTBs8g7Z0auTgksDXJWqitG
	 G06RCeQibCktt1UKG3LuwatMOnAWQB1E5ywMlQocz4ARFKefmOsiWcGkdmaD5rL8XjamF
	 wAd5Zd2RCw6VTVLwdG0D9WtNHuabul4c/Q4qXd+6jt97Ph1oNsT0jBRLAReB50kqpjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpYGs3aL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A61606A682;
	Fri, 18 Dec 2026 11:38:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpYGs3aL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A04D1F000D9;
	Fri, 18 Dec 2026 11:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593933;
	bh=OUuueZq/r3Z8sEykOimCdAzoolsbVJ4Br9Ms4zW6WF8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OpYGs3aLy7Fga8LjeZ0cckloTatFkIckzDw3CFa9nIqlRQswRTUxbXyKaBfdslYNh
	 WRcSjF0inoC6aa2qXXW46HMpP52ITkSb1ZcZyLpqcc7yOCXK5N2hYSveBYIhw+k7xr
	 PzRb/tk0dHDa/ikFl+gnFDvWbE6o6fz9oMal3Jlvi8A6TYWNjr+F/2oeTDYcUTvfPJ
	 Y2mRrnHJXnaqtoSDLYDrSuvpdUb/qptNwG4I9XpFqclZpACXzpvZTti3VXALxLzGBo
	 k4nNx36sBlfLOWNhDGoQ5KjS17D2jlRublqFoUgSH3HcZoqn1961jzUVFc2SF9xGhE
	 22KbJtTwbCeNA==
Subject: Re: [PATCH net-next v14 07/15] net: ethernet: oa_tc6: Support for
 hardware timestamp
From: netdev-bot+sashiko@kernel.org
To: Selvamani.Rajagopal@onsemi.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 parthiban.veerasooran@microchip.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, richardcochran@gmail.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 edumazet@kernel.org, piergiorgio.beruto@gmail.com, willemb@google.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 jerry.ray@microchip.com, ciprian.regus@analog.com
Date: Fri, 18 Dec 2026 11:38:52 +0000
Message-ID: <179759393221.3147.16142344910210251831@kernel.org>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-7-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-7-75475944266b@onsemi.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Once one TX timestamp capture is lost, TX hardware
  timestamping stays broken until the driver is reloaded, and it can…
- [Medium] net: oa_tc6: race and dangling ptp_clock in
  oa_tc6_ptp_unregister()
- [Medium] net: oa_tc6: unsynchronized ERR_PTR publication in
  oa_tc6_ptp_register()
- [Low] The NETDEV_DOWN notifier oa_tc6_netdev_event() is registered
  unconditionally in oa_tc6_init() for every OA TC6 device, including…
- [Low] Two comments in drivers/net/ethernet/oa_tc6/oa_tc6_tstamp.c say
  'the ioctl' waits for and cancels the timestamp config request.
- [Low] In oa_tc6_set_hwtstamp_settings()
  (drivers/net/ethernet/oa_tc6/oa_tc6_tstamp.c), INT_MASK0 is written…
- [Low] net: oa_tc6: plain writes to ts_cfg_req race with READ_ONCE()

--

net: ethernet: oa_tc6: Support for hardware timestamp

This adds hardware timestamping support to the OA TC6 framework, with PTP
clock registration and ndo_hwtstamp/ethtool helpers exported for vendor
drivers. TX timestamps use the three TTSC capture registers and are
delivered through skb_tstamp_tx() when the MAC-PHY signals a capture, while
RX timestamps are parsed from the 8-byte prefix. A NETDEV_DOWN notifier
releases skbs waiting for TX timestamps, and the timestamp configuration is
applied by the threaded IRQ handler.

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> index 341d13c97f91f..3bb274d0f647d 100644
> --- a/drivers/net/ethernet/oa_tc6/oa_tc6_main.c
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_main.c

[ ... ]

> +static void oa_tc6_cleanup_tx_tstamp_skbs(struct oa_tc6 *tc6, bool hold)
> +{
> +	struct sk_buff *skb, *tmp;
> +

[ ... ]

> +	/* A frame still being sent can also produce a capture after close. */
> +	if (hold)
> +		tc6->ttsc_held |= tc6->ttsc_pending;
> +	tc6->ttsc_pending = 0;
> +	spin_unlock_bh(&tc6->tx_skb_lock);
> +}

[Severity: Medium]
What frees a capture register claim if the MAC-PHY never raises the TTSC
event for it?

As far as I can tell, the only place a bit in ttsc_held gets cleared is in
oa_tc6_events_handle():

	tc6->ttsc_held &= ~ttsc_held;

That needs a TTSC status bit for that register. There is no timeout, reset
or other fallback. The same is true for ttsc_pending while the link is up.

The comment here assumes the capture will still arrive after close. With
the S2500 driver later in this series, s2500_stop()->s2500_shutdown()
clears MAC TXEN. A timestamped frame that is still ongoing or buffered in
the MAC-PHY might then never reach the wire. The MAC-PHY could also drop
such a frame while the link is up.

If that happens, oa_tc6_req_tx_hwtstamp() returns early on the stuck
register and does not advance ttsc_current_id:

	tsc = tc6->ttsc_current_id;
	if ((tc6->ttsc_pending | tc6->ttsc_held) &
	    BIT(tsc - OA_TC6_TTSCA_REG_ID)) {
		tc6->tx_hwtstamp_err++;
		return;
	}

So every later TX timestamp request lands on the same register and goes
out without a timestamp.

Also, oa_tc6_hwtstamp_req_process() only claims a TX_OFF request when
nothing is pending or held:

	if (tc6->ts_cfg_new.tx_type == HWTSTAMP_TX_ON ||
	    !(tc6->ttsc_pending | tc6->ttsc_held)) {

Would every hwtstamp_set() with HWTSTAMP_TX_OFF then wait 100 ms under
RTNL and return -ETIMEDOUT, leaving FTSE and the TTSC interrupts enabled?

An ifdown/ifup cycle doesn't seem to help either, because NETDEV_DOWN
moves the stuck pending bit into ttsc_held. Is a driver reload the only
way to recover here?

[ ... ]

> @@ -649,6 +893,26 @@ static void oa_tc6_free_pending_skbs(struct oa_tc6 *tc6)
>  {
>  	oa_tc6_free_ongoing_skbs(tc6);
>  	oa_tc6_cleanup_waiting_tx_skb(tc6);
> +	oa_tc6_cleanup_tx_tstamp_skbs(tc6, false);
> +}
> +
> +/* Drop the queued frame and release timestamp skbs on down, but keep the
> + * capture registers unavailable until the corresponding TTSC events are
> + * acknowledged. Dropping the queued frame first ensures no new capture
> + * register is claimed after the cleanup.
> + */
> +static int oa_tc6_netdev_event(struct notifier_block *nb, unsigned long event,
> +			       void *ptr)
> +{
> +	struct oa_tc6 *tc6 = container_of(nb, struct oa_tc6, netdev_nb);
> +
> +	if (event == NETDEV_DOWN &&
> +	    netdev_notifier_info_to_dev(ptr) == tc6->netdev) {
> +		oa_tc6_cleanup_waiting_tx_skb(tc6);
> +		oa_tc6_cleanup_tx_tstamp_skbs(tc6, true);
> +	}

[Severity: Low]
oa_tc6_init() registers this notifier for every device, with no check of
ftsc_capable or ptp_clock. That means it also runs for lan865x and
adin1140, which don't use timestamping.

Besides releasing the timestamp skbs, oa_tc6_cleanup_waiting_tx_skb()
drops the queued but unsent waiting_tx_skb and increments tx_dropped on
every ifdown. Before this patch, the IRQ thread could still send that
frame.

The commit message only says:

    A netdevice notifier registered in oa_tc6_init() releases the skbs
    waiting for a TX timestamp when the interface goes down.

The change to the plain TX path is described only in the v13 changelog
below the "---" line, which git history won't keep. Could the commit
message say that the queued TX frame is now dropped on NETDEV_DOWN for all
OA TC6 devices?

[ ... ]

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_tstamp.c b/drivers/net/ethernet/oa_tc6/oa_tc6_tstamp.c
> new file mode 100644
> index 0000000000000..8ad9767df87e1
> --- /dev/null
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_tstamp.c
> @@ -0,0 +1,320 @@

[ ... ]

> +/* Duration in milliseconds the ioctl waits for the IRQ thread to claim
> + * a config request before it times out.
> + */
> +#define OA_TC6_TS_CFG_WAIT_MS	100

[Severity: Low]
This isn't a bug, but the framework no longer has an ioctl. The wait and
the cancel happen in oa_tc6_hwtstamp_post(), which oa_tc6_hwtstamp_set()
(the ndo_hwtstamp_set helper) calls.

The comment above oa_tc6_hwtstamp_req_process() uses the same wording:

    applying the config. The ioctl cancels an unclaimed request if the
    wait expires.

Should both comments refer to oa_tc6_hwtstamp_set() instead?

[ ... ]

> +	ret = oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0, irqm);
> +	if (!ret) {
> +		ret = oa_tc6_write_register(tc6, OA_TC6_REG_CONFIG0, cfg0);
> +		if (!ret) {

[ ... ]

> +		dev_err(&tc6->spi->dev, "Failed to write CONFIG0\n");
> +
> +		cfg0 = regs[OA_TC6_CFG0_VAL_OFFSET];
> +		restore_ret = oa_tc6_write_register(tc6, OA_TC6_REG_CONFIG0,
> +						    cfg0);
> +		if (restore_ret) {
> +			dev_err(&tc6->spi->dev,
> +				"Failed to restore CONFIG0: %d\n",
> +				restore_ret);
> +			return ret;
> +		}
> +	} else {
> +		dev_err(&tc6->spi->dev, "Failed to write INT_MASK0\n");
> +	}
> +
> +	irqm = regs[OA_TC6_IRQM_VAL_OFFSET];
> +	restore_ret = oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0,
> +					    irqm);

[Severity: Low]
In oa_tc6_set_hwtstamp_settings(), if the CONFIG0 write and the CONFIG0
restore both fail, the early return skips the INT_MASK0 restore below. By
then INT_MASK0 already holds the new TTSC mask, but tc6->ts_cfg still
holds the old config.

When TX timestamping is being turned off, the TTSC interrupts end up
masked while ts_cfg.tx_type is still HWTSTAMP_TX_ON. oa_tc6_req_tx_hwtstamp()
would then keep claiming capture registers whose events may no longer
raise an interrupt. When it is being turned on, TTSC stays unmasked while
TX timestamping is off.

Should this path still fall through to the INT_MASK0 restore, the way the
INT_MASK0 write failure branch does?

[ ... ]

> diff --git a/drivers/net/ethernet/oa_tc6/oa_tc6_ptp.c b/drivers/net/ethernet/oa_tc6/oa_tc6_ptp.c
> --- /dev/null
> +++ b/drivers/net/ethernet/oa_tc6/oa_tc6_ptp.c
> @@ -0,0 +1,67 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Support for hardware timestamping feature for OPEN Alliance
> + * 10BASE-T1x MAC-PHY Serial Interface framework
> + *
> + * Author: Selvamani Rajagopal <selvamani.rajagopal@onsemi.com>
> + */
> +
> +#include <linux/kernel.h>
> +#include <linux/spi/spi.h>
> +#include <linux/ptp_clock_kernel.h>
> +#include <linux/ethtool.h>
> +#include <linux/phy.h>
> +
> +#include "oa_tc6_std_def.h"
> +
> +/**
> + * oa_tc6_ptp_register - Registers the PTP clock
> + * @tc6: oa_tc6 struct.
> + * @info: Describes a PTP hardware clock
> + *
> + * Description: Vendors are expected to set the PTP clock operations
> + * in @info before calling this function. This function returns
> + * immediately if the MAC-PHY does not support hardware timestamp.
> + * Otherwise it sets @info->name and registers the clock.
> + *
> + * Return: 0 on success or when hardware timestamp is not supported,
> + * otherwise a negative error code.
> + */
> +int oa_tc6_ptp_register(struct oa_tc6 *tc6, struct ptp_clock_info *info)
> +{
> +	int ret;
> +
> +	/* Not supporting hardware timestamp isn't an error */
> +	if (!tc6->ftsc_capable)
> +		return 0;
> +
> +	snprintf(info->name, sizeof(info->name), "OA TC6 PTP %s",
> +		 dev_name(&tc6->spi->dev));
> +	tc6->ptp_clock = ptp_clock_register(info, &tc6->spi->dev);
> +	if (IS_ERR(tc6->ptp_clock)) {
> +		ret = PTR_ERR(tc6->ptp_clock);
> +		tc6->ptp_clock = NULL;
> +		dev_err(&tc6->spi->dev, "Registration of %s failed\n",
> +			info->name);
> +		return ret;
> +	}
> +
> +	if (tc6->ptp_clock)
> +		dev_info(&tc6->spi->dev, "%s registered. index %d\n",
> +			 info->name, ptp_clock_index(tc6->ptp_clock));
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(oa_tc6_ptp_register);
> +
> +/**
> + * oa_tc6_ptp_unregister - Unregisters the PTP clock
> + * @tc6: oa_tc6 struct.
> + */
> +void oa_tc6_ptp_unregister(struct oa_tc6 *tc6)
> +{
> +	if (tc6->ptp_clock) {
> +		ptp_clock_unregister(tc6->ptp_clock);
> +		tc6->ptp_clock = NULL;
> +	}
> +}
> +EXPORT_SYMBOL_GPL(oa_tc6_ptp_unregister);

[Severity: Medium]
oa_tc6_ptp_register() stores the return value of ptp_clock_register()
straight into tc6->ptp_clock and checks IS_ERR() only afterwards. By
the time a vendor driver calls this helper, oa_tc6_init() has already
requested the threaded IRQ and woken it with irq_wake_thread(). The
S2500 probe later in this series calls it after oa_tc6_init().

If registration fails, tc6->ptp_clock briefly holds an ERR_PTR.
oa_tc6_process_extended_status() treats any non-NULL value as a
registered clock. In that window it would read the whole block from
STATUS0 to TTSCC_LOW instead of STATUS0 alone. It could also call
oa_tc6_events_handle() even though no PHC exists. On success, the plain
store also races with the plain load in the IRQ thread.

The worse case is a caller that registers the netdev before calling
this helper. oa_tc6_get_ts_info() and oa_tc6_hwtstamp_set() only check
for NULL. An ethtool -T in that window would therefore pass the ERR_PTR
to ptp_clock_index(). The in-tree caller registers the netdev
afterwards, but the kernel-doc doesn't say that this order is
required.

Would it work to keep the result in a local variable, return on
IS_ERR() without touching tc6->ptp_clock, and publish the clock with
WRITE_ONCE() only once it is valid, with READ_ONCE() on the IRQ side?
Could the kernel-doc also say this must be called before
register_netdev()?

[Severity: Medium]
oa_tc6_ptp_unregister() calls ptp_clock_unregister() first and only
then clears tc6->ptp_clock with a plain store. The threaded IRQ handler
is still live at this point. Later in this series, s2500_remove() and
the register_netdev() error path in s2500_probe() call this helper
before oa_tc6_exit(). Only oa_tc6_exit() calls disable_irq().

That means oa_tc6_process_extended_status() can run at the same time
and read tc6->ptp_clock with a plain load while the clock is being
freed. Until the store, the pointer stays non-NULL, so ts_valid remains
true. The IRQ thread then keeps reading the TTSC registers and handling
capture events for a PHC that is already gone. The IRQ path never
dereferences the clock, so there this is a data race that KCSAN will
report, not a use-after-free.

A use-after-free is possible through oa_tc6_get_ts_info(), which passes
tc6->ptp_clock to ptp_clock_index(). The in-tree caller runs
unregister_netdev() first, so ethtool can't reach it. However, the
kernel-doc of this exported helper doesn't say how it must be ordered
against unregister_netdev() or oa_tc6_exit().

Would it be better to detach the pointer into a local, clear
tc6->ptp_clock with WRITE_ONCE() before calling
ptp_clock_unregister(), and use READ_ONCE() in
oa_tc6_process_extended_status()? Or should the PHC only be torn down
after oa_tc6_exit() has disabled the IRQ? Either way, could the
required ordering against unregister_netdev() and oa_tc6_exit() be
documented here?

[ ... ]

> @@ -0,0 +1,320 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * OPEN Alliance 10BASE-T1x MAC-PHY Serial Interface framework
> + *
> + * Author: Selvamani Rajagopal <selvamani.rajagopal@onsemi.com>
> + */
> +
> +#include <linux/interrupt.h>
> +
> +#include "oa_tc6_std_def.h"
> +
> +/* Duration in milliseconds the ioctl waits for the IRQ thread to claim
> + * a config request before it times out.
> + */
> +#define OA_TC6_TS_CFG_WAIT_MS	100
> +
> +static int oa_tc6_set_hwtstamp_settings(struct oa_tc6 *tc6,
> +					const struct hwtstamp_config *ts_cfg)
> +{
> +	u32 regs[OA_TC6_CFG0_TO_IMASK0_REG_COUNT];
> +	u32 cfg0, irqm, status0;
> +	int ret, restore_ret;
> +
> +	/* CONFIG0, STATUS0 and INT_MASK0 span one register block, so a
> +	 * single control transaction covers all three.
> +	 */
> +	ret = oa_tc6_read_registers(tc6, OA_TC6_REG_CONFIG0, regs,
> +				    ARRAY_SIZE(regs));
> +	if (ret) {
> +		dev_err(&tc6->spi->dev, "Failed to read CFG0 block\n");
> +		return ret;
> +	}
> +
> +	cfg0 = regs[OA_TC6_CFG0_VAL_OFFSET];
> +	status0 = regs[OA_TC6_STATUS0_VAL_OFFSET];
> +	irqm = regs[OA_TC6_IRQM_VAL_OFFSET];
> +
> +	/* Hardware timestamp feature supports 64-bit timestamp only */
> +	if (ts_cfg->tx_type == HWTSTAMP_TX_ON ||
> +	    ts_cfg->rx_filter == HWTSTAMP_FILTER_ALL)
> +		cfg0 |= (OA_TC6_CONFIG0_FTSE_ENABLE |
> +			 OA_TC6_CONFIG0_FTSS_64BIT_TSTAMP);
> +	else
> +		cfg0 &= ~OA_TC6_CONFIG0_FTSE_ENABLE;
> +
> +	if (ts_cfg->tx_type == HWTSTAMP_TX_ON)
> +		irqm &= ~OA_TC6_INT_MASK0_TTSCA_MASK;
> +	else
> +		irqm |= OA_TC6_INT_MASK0_TTSCA_MASK;
> +
> +	/* STATUS0 is write-one-to-clear, so this acknowledges a capture
> +	 * without delivering its timestamp. Skip it while TX timestamping
> +	 * stays enabled, where a capture may still be outstanding.
> +	 */
> +	status0 &= OA_TC6_STATUS0_TTSCA_MASK;
> +	if (status0 && (tc6->ts_cfg.tx_type != HWTSTAMP_TX_ON ||
> +			ts_cfg->tx_type != HWTSTAMP_TX_ON)) {
> +		ret = oa_tc6_write_register(tc6, OA_TC6_REG_STATUS0,
> +					    status0);
> +		if (ret) {
> +			dev_err(&tc6->spi->dev,
> +				"failed to write STATUS0 register\n");
> +			return ret;
> +		}
> +	}
> +
> +	ret = oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0, irqm);
> +	if (!ret) {
> +		ret = oa_tc6_write_register(tc6, OA_TC6_REG_CONFIG0, cfg0);
> +		if (!ret) {
> +			spin_lock_bh(&tc6->tx_skb_lock);
> +			tc6->ts_cfg = *ts_cfg;
> +			spin_unlock_bh(&tc6->tx_skb_lock);
> +
> +			return 0;
> +		}
> +
> +		dev_err(&tc6->spi->dev, "Failed to write CONFIG0\n");
> +
> +		cfg0 = regs[OA_TC6_CFG0_VAL_OFFSET];
> +		restore_ret = oa_tc6_write_register(tc6, OA_TC6_REG_CONFIG0,
> +						    cfg0);
> +		if (restore_ret) {
> +			dev_err(&tc6->spi->dev,
> +				"Failed to restore CONFIG0: %d\n",
> +				restore_ret);
> +			return ret;
> +		}
> +	} else {
> +		dev_err(&tc6->spi->dev, "Failed to write INT_MASK0\n");
> +	}
> +
> +	irqm = regs[OA_TC6_IRQM_VAL_OFFSET];
> +	restore_ret = oa_tc6_write_register(tc6, OA_TC6_REG_INT_MASK0,
> +					    irqm);
> +	if (restore_ret)
> +		dev_err(&tc6->spi->dev, "Failed to restore INT_MASK0: %d\n",
> +			restore_ret);
> +
> +	return ret;
> +}
> +
> +/* Called by the threaded IRQ handler. New TX timestamp requests are
> + * suppressed while TX timestamping is being turned off. Wait for TTSC
> + * events for pending and abandoned requests to be acknowledged before
> + * applying the config. The ioctl cancels an unclaimed request if the
> + * wait expires.
> + */
> +void oa_tc6_hwtstamp_req_process(struct oa_tc6 *tc6)
> +{
> +	struct hwtstamp_config cfg;
> +	bool ready = false;
> +
> +	if (!READ_ONCE(tc6->ts_cfg_req))
> +		return;
> +
> +	spin_lock_bh(&tc6->tx_skb_lock);
> +	if (tc6->ts_cfg_req) {
> +		if (tc6->ts_cfg_new.tx_type == HWTSTAMP_TX_ON ||
> +		    !(tc6->ttsc_pending | tc6->ttsc_held)) {
> +			cfg = tc6->ts_cfg_new;
> +			tc6->ts_cfg_req = false;
> +			ready = true;
> +		}
> +	}
> +	spin_unlock_bh(&tc6->tx_skb_lock);
> +
> +	if (ready) {
> +		tc6->ts_cfg_ret = oa_tc6_set_hwtstamp_settings(tc6, &cfg);
> +		complete(&tc6->ts_cfg_done);
> +	}
> +}
> +
> +/* Called with tx_skb_lock held, right after disable_traffic is set, when the
> + * threaded IRQ handler stops handling requests.
> + */
> +void oa_tc6_hwtstamp_req_abort(struct oa_tc6 *tc6)
> +{
> +	lockdep_assert_held(&tc6->tx_skb_lock);
> +
> +	if (!tc6->ts_cfg_req)
> +		return;
> +
> +	tc6->ts_cfg_req = false;
> +	tc6->ts_cfg_ret = -EIO;
> +	complete(&tc6->ts_cfg_done);
> +}
> +
> +/* Post the config to the threaded IRQ handler and wait for the result.
> + * The caller holds RTNL, so there is one request at a time.
> + */
> +static int oa_tc6_hwtstamp_post(struct oa_tc6 *tc6,
> +				const struct hwtstamp_config *ts_cfg)
> +{
> +	unsigned long wait = msecs_to_jiffies(OA_TC6_TS_CFG_WAIT_MS);
> +
> +	spin_lock_bh(&tc6->tx_skb_lock);
> +	if (tc6->disable_traffic) {
> +		spin_unlock_bh(&tc6->tx_skb_lock);
> +		return -EIO;
> +	}
> +
> +	tc6->ts_cfg_new = *ts_cfg;
> +	tc6->ts_cfg_req = true;
> +	spin_unlock_bh(&tc6->tx_skb_lock);
> +	irq_wake_thread(tc6->spi->irq, tc6);
> +
> +	if (!wait_for_completion_timeout(&tc6->ts_cfg_done, wait)) {
> +		spin_lock_bh(&tc6->tx_skb_lock);
> +		if (tc6->ts_cfg_req) {
> +			tc6->ts_cfg_req = false;
> +			spin_unlock_bh(&tc6->tx_skb_lock);
> +			return -ETIMEDOUT;
> +		}
> +		spin_unlock_bh(&tc6->tx_skb_lock);
> +
> +		/* Already claimed or request aborted. */
> +		wait_for_completion(&tc6->ts_cfg_done);
> +	}
> +
> +	return tc6->ts_cfg_ret;
> +}
> +
> +/**
> + * oa_tc6_hwtstamp_get - gets hardware timestamp config
> + * @tc6: oa_tc6 struct.
> + * @cfg: kernel copy of hardware timestamp config
> + *
> + * Returns the last successfully applied configuration, or the initial
> + * default.
> + */
> +void oa_tc6_hwtstamp_get(struct oa_tc6 *tc6,
> +			 struct kernel_hwtstamp_config *cfg)
> +{
> +	hwtstamp_config_to_kernel(cfg, &tc6->ts_cfg);
> +}
> +EXPORT_SYMBOL_GPL(oa_tc6_hwtstamp_get);
> +
> +/**
> + * oa_tc6_hwtstamp_set - sets hardware timestamp config
> + * @tc6: oa_tc6 struct.
> + * @cfg: kernel copy of hardware timestamp config. Its rx_filter is updated
> + *	with the filter that was programmed.
> + *
> + * All received frames are timestamped, so any @cfg->rx_filter other than
> + * HWTSTAMP_FILTER_NONE, or @cfg->tx_type HWTSTAMP_TX_ON, results in
> + * HWTSTAMP_FILTER_ALL. Setting TX timestamping to off may wait for
> + * outstanding TX timestamps.
> + *
> + * Return: 0 on success, -EOPNOTSUPP if no PTP clock is registered, -EIO if
> + * the interface is down or traffic handling has stopped, -ERANGE if
> + * @cfg->tx_type or @cfg->rx_filter is not supported, -ETIMEDOUT if the
> + * request is not picked up within 100 ms, otherwise a negative error code
> + * from the register access.
> + */
> +int oa_tc6_hwtstamp_set(struct oa_tc6 *tc6,
> +			struct kernel_hwtstamp_config *cfg)
> +{
> +	struct hwtstamp_config ts_cfg;
> +	int ret;
> +
> +	/* Set only when STDCAP advertised the capability and the PHC
> +	 * registered, which is what ethtool -T reports.
> +	 */
> +	if (!tc6->ptp_clock)
> +		return -EOPNOTSUPP;
> +
> +	if (!netif_running(tc6->netdev))
> +		return -EIO;
> +
> +	switch (cfg->tx_type) {
> +	case HWTSTAMP_TX_OFF:
> +	case HWTSTAMP_TX_ON:
> +		break;
> +	default:
> +		return -ERANGE;
> +	}
> +
> +	switch (cfg->rx_filter) {
> +	case HWTSTAMP_FILTER_NONE:
> +	case HWTSTAMP_FILTER_ALL:
> +	case HWTSTAMP_FILTER_SOME:
> +	case HWTSTAMP_FILTER_PTP_V1_L4_EVENT:
> +	case HWTSTAMP_FILTER_PTP_V1_L4_SYNC:
> +	case HWTSTAMP_FILTER_PTP_V1_L4_DELAY_REQ:
> +	case HWTSTAMP_FILTER_PTP_V2_L4_EVENT:
> +	case HWTSTAMP_FILTER_PTP_V2_L4_SYNC:
> +	case HWTSTAMP_FILTER_PTP_V2_L4_DELAY_REQ:
> +	case HWTSTAMP_FILTER_PTP_V2_L2_EVENT:
> +	case HWTSTAMP_FILTER_PTP_V2_L2_SYNC:
> +	case HWTSTAMP_FILTER_PTP_V2_L2_DELAY_REQ:
> +	case HWTSTAMP_FILTER_PTP_V2_EVENT:
> +	case HWTSTAMP_FILTER_PTP_V2_SYNC:
> +	case HWTSTAMP_FILTER_PTP_V2_DELAY_REQ:
> +	case HWTSTAMP_FILTER_NTP_ALL:
> +		break;
> +	default:
> +		return -ERANGE;
> +	}
> +
> +	hwtstamp_config_from_kernel(&ts_cfg, cfg);
> +
> +	/* Supports timestamping all traffic */
> +	if (cfg->rx_filter != HWTSTAMP_FILTER_NONE ||
> +	    cfg->tx_type == HWTSTAMP_TX_ON)
> +		ts_cfg.rx_filter = HWTSTAMP_FILTER_ALL;
> +
> +	ret = oa_tc6_hwtstamp_post(tc6, &ts_cfg);
> +	if (ret)
> +		return ret;
> +
> +	/* Report what was programmed, not what was requested */
> +	cfg->rx_filter = ts_cfg.rx_filter;
> +
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(oa_tc6_hwtstamp_set);
> +
> +/**
> + * oa_tc6_get_ts_stats - Provides timestamping stats
> + * @tc6: oa_tc6 struct.
> + * @stats: ethtool data structure to fill in
> + */
> +void oa_tc6_get_ts_stats(struct oa_tc6 *tc6,
> +			 struct ethtool_ts_stats *stats)
> +{
> +	spin_lock_bh(&tc6->tx_skb_lock);
> +	stats->pkts = tc6->tx_hwtstamp_pkts;
> +	stats->err = tc6->tx_hwtstamp_err;
> +	stats->lost = tc6->tx_hwtstamp_lost;
> +	spin_unlock_bh(&tc6->tx_skb_lock);
> +}
> +EXPORT_SYMBOL_GPL(oa_tc6_get_ts_stats);
> +
> +/**
> + * oa_tc6_get_ts_info - Provides timestamp info for ethtool
> + * @tc6: oa_tc6 struct.
> + * @info: ethtool timestamping info structure
> + *
> + * Reports the timestamping capabilities and PHC index to ethtool when the
> + * PTP clock is registered. Otherwise, leaves @info unchanged.
> + *
> + * Return: 0 (success).
> + */
> +int oa_tc6_get_ts_info(struct oa_tc6 *tc6,
> +		       struct kernel_ethtool_ts_info *info)
> +{
> +	if (!tc6->ptp_clock)
> +		return 0;
> +
> +	info->so_timestamping = SOF_TIMESTAMPING_RAW_HARDWARE |
> +				SOF_TIMESTAMPING_TX_HARDWARE |
> +				SOF_TIMESTAMPING_RX_HARDWARE;
> +	info->phc_index = ptp_clock_index(tc6->ptp_clock);
> +	info->tx_types = BIT(HWTSTAMP_TX_OFF) | BIT(HWTSTAMP_TX_ON);
> +	info->rx_filters = BIT(HWTSTAMP_FILTER_NONE) |
> +			   BIT(HWTSTAMP_FILTER_ALL);
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(oa_tc6_get_ts_info);

[Severity: Low]
oa_tc6_hwtstamp_req_process() checks tc6->ts_cfg_req locklessly with
READ_ONCE() before it takes tx_skb_lock. Every writer, though, uses a
plain store:

- oa_tc6_hwtstamp_post(), when it posts the request
- oa_tc6_hwtstamp_post(), when it cancels the request on timeout
- oa_tc6_hwtstamp_req_process(), when it claims the request
- oa_tc6_hwtstamp_req_abort()

The writers hold tx_skb_lock, but the reader doesn't take it, so the
lock orders nothing against that read. This is still a data race, and
KCSAN will flag it when the config changes while traffic is running.
The re-check under the lock and the irq_wake_thread() after posting
mean no request is actually missed, so the practical impact is small.

Could the stores to ts_cfg_req use WRITE_ONCE() to pair with the
READ_ONCE()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-s2500-mac-phy-support-v14-0-75475944266b%40onsemi.com
