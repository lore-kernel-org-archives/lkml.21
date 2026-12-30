Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598378;
	b=XqOzKKwLKqTgodEXDFBrOsQ7BWoU6bjGpZLrefaRS7+uFBmxmhybNl38q5M9dX/XjnMx
	 oG0Wl+u928WjYR0ZoY4YuZZDYFDtbE+dcBPI4IYy8/jiV5dxNEc9AAK3EdlgN1HFkHyRm
	 5eeLf/QMaWvl4NwqSY1qCtzLVyM3WU3zQsfSbcAkrRA0xWqr7Ew57vVpD5egPzlxyOze7
	 St6DPfrG9pN+nrDongZEMyWl+gjhBRNxHrVCO+opLRPzf2nbatDkf1klQI/rVOIbv8B/S
	 X/tzwBFTDKYVOv7FAGWf/X19k8YwRDczOujHKlyFKMrOYdqylYuuLjhXFjZqL28vhcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598378;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ovRhWJ8u1QpYpLcp8dulVzss8hSWnkSR6cn6rAOUFCg=;
	b=CR5Al6PGcfMIrbtwbV10BXsi2TXw5YA9UOOEkudKFNetvORrAb5favlQyDOm062N7NKv
	 nQwjROdSefQLQXY25DPgM/tMRueQ+FUEvL5CUFG+jdZro1FdWHqLXMBz2ea7t6sckcgCK
	 p3TeRdgOEAURHIu6v4PmOCmgCHFy8+r1luWYKPsrCMuadjCCoN2J4teh9+erjw74Ia22w
	 o9zHg0rfGUrEgytRvKvd0VT7Gpf9IgOWGKnEz+azi70ad+ImZ6fETVpZp2ukNllZBII+Z
	 0qZGTvxfaLbBkSM7LQ9+AywN/iJnqFtF6CpOPwiP9kvR/pz/MacNHGuYyr5bcb8zNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDTlDZOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23DBC606A31F;
	Wed, 30 Dec 2026 02:39:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDTlDZOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F6081F000DA;
	Wed, 30 Dec 2026 02:39:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598377;
	bh=ovRhWJ8u1QpYpLcp8dulVzss8hSWnkSR6cn6rAOUFCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iDTlDZOMJFm3jijj5S3pIw8cX+8vUL/uT10uythP73mxjD5XlxMBSLfnyHZqFtX1t
	 PgTQ2Mdsbfywfe32kwdr1gLueVlj8P8P69o0CcXBg+yGYAQQnIZSgK70WxvoKDG/LZ
	 z6L3CWmplYhSeZEKnTgsPpNKCDdO2HrJwTm+8ozr9X82owqn3wOt6FQx2F5xDjc2Bd
	 u5ra1pGU3wdlPHSohS1NIpyb1zK6UUKJbB0lsxyLZ4qk/qYOggDij4roFQKVGea55t
	 qKi+P+NuOfD/cT4MwQOZXykAphz18l+yp+/+UaOJtUAEd3+6jTU83W5noE7MDAwvG6
	 xbczpAO2C9xsw==
From: Jakub Kicinski <kuba@kernel.org>
To: 2024302183046@whu.edu.cn
Cc: Jakub Kicinski <kuba@kernel.org>,
	florian.fainelli@broadcom.com,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	pabeni@redhat.com,
	richardcochran@gmail.com,
	bcm-kernel-feedback-list@broadcom.com,
	linux@armlinux.org.uk,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] net: phy: bcm-phy-ptp: avoid deadlock when cancelling pin_work
Date: Tue, 29 Dec 2026 18:39:34 -0800
Message-ID: <20261230023935.2638142-1-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <179789704100.243262.15951449193832806242@whu.edu.cn>
References: <179789704100.243262.15951449193832806242@whu.edu.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
net: phy: bcm-phy-ptp: avoid deadlock when cancelling pin_work

This commit adds priv->pin_lock to serialize bcm_ptp_enable() and
bcm_ptp_stop(), and drops priv->mutex before cancel_delayed_work_sync() so
that cancelling pin_work no longer deadlocks against the pin workers. It also
moves the pin_work re-arm in both workers under priv->mutex.

> bcm_ptp_perout_work() and bcm_ptp_extts_work() acquire priv->mutex,
> causing a deadlock when cancelling or reconfiguring pin_work. Both
> workers also re-armed priv->pin_work after releasing priv->mutex,
> allowing concurrent cancellation to race with re-arming.

[Severity: Low]
Is the re-arming race described here real? The deadlock is, but
cancel_delayed_work_sync() already handles work that re-queues itself.

In kernel/workqueue.c, __cancel_work_sync() disables the work before flushing
it:

	ret = __cancel_work(work, cflags | WORK_CANCEL_DISABLE);
	...
		__flush_work(work, true);

and queue_delayed_work_on() does not queue the work when
clear_pending_if_disabled() returns true. A re-arm from bcm_ptp_perout_work()
or bcm_ptp_extts_work() before the disable is cancelled, and one after it is
a no-op.

Moving schedule_delayed_work() under priv->mutex looks harmless, but could
the re-arm claim be dropped or corrected?

The changelog also doesn't describe the hazard that pin_lock does close.
bcm_ptp_stop() previously ran unserialized against bcm_ptp_enable(), so
enable could see pin_active == false and run INIT_DELAYED_WORK() on a work
item that stop was still cancelling. Could that be given as the reason for
serializing the two?

> diff --git a/drivers/net/phy/bcm-phy-ptp.c b/drivers/net/phy/bcm-phy-ptp.c
> index 443917c9d1bc3..58df41674fefa 100644
> --- a/drivers/net/phy/bcm-phy-ptp.c
> +++ b/drivers/net/phy/bcm-phy-ptp.c
> @@ -133,6 +133,7 @@ struct bcm_ptp_private {
>  	struct ptp_clock_info ptp_info;
>  	struct ptp_pin_desc pin;
>  	struct mutex mutex;
> +	struct mutex pin_lock; /* Serializes pin config and pin_work cancel */

[Severity: Low]
This isn't a runtime bug, but is the pin_lock comment in struct
bcm_ptp_private accurate about "pin config"?

The structure the PTP core calls pin_config is priv->pin, and it is written
by ptp_set_pinfunc() in drivers/ptp/ptp_chardev.c under
ptp_clock::pincfg_mux, not under pin_lock:

	ptp_disable_pinfunc(info, pin2->func, pin2->chan);
	pin2->func = func;
	pin2->chan = chan;

bcm_ptp_enable() reads priv->pin.func under pin_lock, so the comment suggests
protection for that field that isn't there.

Could it say instead that the lock serializes bcm_ptp_enable() and
bcm_ptp_stop() (pin_work setup and cancel), and is taken before priv->mutex?

>  	struct sk_buff_head tx_queue;
>  	int tx_type;
>  	bool hwts_rx;
> @@ -519,16 +520,21 @@ static long bcm_ptp_do_aux_work(struct ptp_clock_info *info)
>  
>  static int bcm_ptp_cancel_func(struct bcm_ptp_private *priv)
>  {

[ ... ]

> +	mutex_lock(&priv->mutex);
> +	active = priv->pin_active;
> +	if (active) {
> +		priv->pin_active = false;
>  

[ ... ]

> +		priv->nse_ctrl &= ~(NSE_SYNC_OUT_MASK | NSE_SYNC1_FRAMESYNC |
> +				    NSE_CAPTURE_EN);
> +		bcm_phy_write_exp(priv->phydev, NSE_CTRL, priv->nse_ctrl);

[Severity: Medium]
This is a pre-existing issue, but what happens in bcm_ptp_cancel_func() if
this NSE_CTRL write fails?

__bcm_phy_write_exp() in drivers/net/phy/bcm-phy-lib.c can return an MDIO
error from either the register select or the data write. The result is
discarded here, pin_active is already false, and the function returns 0.

The PHY could then keep its one-shot output or external capture armed while
userspace is told the disable succeeded. A repeated disable would skip the
write, because pin_active is false.

> +	}
> +	mutex_unlock(&priv->mutex);

[ ... ]

> @@ -575,14 +581,14 @@ static void bcm_ptp_perout_work(struct work_struct *pin_work)
>  	priv->nse_ctrl |= NSE_ONESHOT_EN;
>  	bcm_ptp_framesync_restore(phydev, priv->nse_ctrl);
>  
> -	mutex_unlock(&priv->mutex);
> -
>  	next = next + NSEC_PER_MSEC;
>  	schedule_delayed_work(&priv->pin_work, nsecs_to_jiffies(next));

[Severity: Medium]
This isn't a bug introduced by this patch, but can next be computed from an
uninitialized timestamp here?

Earlier in bcm_ptp_perout_work(), the return value of bcm_ptp_framesync_ts()
is ignored:

	struct timespec64 ts;
	...
	bcm_ptp_framesync_ts(phydev, NULL, &ts, priv->nse_ctrl);

	/* this is 1PPS only */
	next = NSEC_PER_SEC - ts.tv_nsec;

If INTC_FSYNC is not seen within the 10 polls, bcm_ptp_framesync_ts() returns
-ETIMEDOUT without writing *ts. The stale stack contents are then used to
program SYNOUT_TS_0/1/2 and to compute the re-arm delay.

next is a u64, so it wraps if the stale tv_nsec is larger than NSEC_PER_SEC.
Could that push the next run far into the future, so that the 1PPS output
stops while pin_active stays true?

> +
> +	mutex_unlock(&priv->mutex);
>  }
>  

[ ... ]

> @@ -608,6 +614,10 @@ static int bcm_ptp_perout_locked(struct bcm_ptp_private *priv,
>  	if (!pulse || pulse > period || pulse > BCM_MAX_PULSE_8NS)
>  		return -EINVAL;

[Severity: Medium]
This is a pre-existing issue, but should bcm_ptp_perout() honour or reject a
nonzero req->start?

The validation covers period, flags and on, but req->start is never read.
include/uapi/linux/ptp_clock.h defines start as the absolute start time
whenever PTP_PEROUT_PHASE is unset. The driver only advertises
PTP_PEROUT_DUTY_CYCLE, so that applies to every accepted request.

bcm_ptp_perout_work() always programs an upcoming whole second:

	ts.tv_sec += next < NSEC_PER_MSEC ? 2 : 1;
	ts.tv_nsec = 0;

A PTP_PEROUT_REQUEST ioctl or a write to the sysfs period attribute asking
for a future or sub-second start then returns success with the start time
dropped.

>  
> +	bcm_ptp_cancel_func(priv);
> +

[Severity: Low]
Is the change to the hardware programming sequence intended here? If so,
could the commit message mention it?

When the pin was already active, the enable paths in bcm_ptp_perout() and
bcm_ptp_extts() previously only did:

	if (priv->pin_active)
		cancel_delayed_work_sync(&priv->pin_work);

Both now call bcm_ptp_cancel_func(), which also clears NSE_SYNC_OUT_MASK,
NSE_SYNC1_FRAMESYNC and NSE_CAPTURE_EN from priv->nse_ctrl and writes
NSE_CTRL. Reconfiguring an active pin therefore disables an armed 1PPS
one-shot or external capture earlier than before.

No functional breakage was found from this, but the changelog describes only
locking changes.

> +	mutex_lock(&priv->mutex);
> +
>  	bcm_phy_write_exp(phydev, SYNC_OUT_0, period);
>  
>  	val = ((pulse & 0x3) << 14) | ((period >> 16) & 0x3fff);
> @@ -616,13 +626,12 @@ static int bcm_ptp_perout_locked(struct bcm_ptp_private *priv,
>  	val = ((pulse >> 2) & 0x7f) | (pulse << 7);
>  	bcm_phy_write_exp(phydev, SYNC_OUT_2, val);
>  
> -	if (priv->pin_active)
> -		cancel_delayed_work_sync(&priv->pin_work);
> -
>  	priv->pin_active = true;
>  	INIT_DELAYED_WORK(&priv->pin_work, bcm_ptp_perout_work);
>  	schedule_delayed_work(&priv->pin_work, 0);

[Severity: Medium]
This isn't a bug introduced by this patch, but should the enable paths check
their register writes before setting pin_active and returning 0?

In bcm_ptp_perout(), an MDIO error on any of the SYNC_OUT_0/1/2 writes is
ignored. bcm_ptp_perout_work() then loads whatever mix of old and new pulse
settings is present:

	bcm_phy_write_exp(phydev, SHADOW_LOAD, SYNC_OUT_LOAD);

bcm_ptp_extts() has a similar problem. It enables capture through
bcm_ptp_framesync_restore(), which returns void and discards the result of
the NSE_CTRL write. If that write fails, can capture stay disabled while
userspace is told that external timestamps are enabled?

>  
> +	mutex_unlock(&priv->mutex);
> +
>  	return 0;
>  }
>  
> @@ -655,19 +664,20 @@ static void bcm_ptp_extts_work(struct work_struct *pin_work)
>  	ptp_clock_event(priv->ptp_clock, &event);

[Severity: Medium]
This is a pre-existing issue, but can bcm_ptp_extts_work() deliver a bogus
PTP_CLOCK_EXTTS event here after a failed MDIO read?

The int result of bcm_phy_read_exp() is stored in a u16 and tested without an
error check:

	u16 reg;
	...
	reg = bcm_phy_read_exp(phydev, INTR_STATUS);
	if ((reg & INTC_FSYNC) == 0)
		goto out;

INTC_FSYNC is bit 0. Errors such as -EIO (0xfffb) and -ENODEV (0xffed) have
that bit set after truncation, so the failed read looks like a completed
capture. Not every errno does this, for example -ETIMEDOUT (0xff92) has the
bit clear.

bcm_ptp_framesync_ts() uses the same pattern and can return success with a
fabricated timestamp, which bcm_ptp_adjtime_locked() may then use as the base
for setting the clock. The HB_REG_* reads in bcm_ptp_get_framesync_ts() are
also stored unchecked in u16 variables.

>  
>  out:
> -	mutex_unlock(&priv->mutex);
>  	schedule_delayed_work(&priv->pin_work, HZ / 4);
> +	mutex_unlock(&priv->mutex);
>  }

[ ... ]

> @@ -688,23 +700,23 @@ static int bcm_ptp_enable(struct ptp_clock_info *info,
>  	struct bcm_ptp_private *priv = ptp2priv(info);
>  	int err = -EBUSY;
>  
> -	mutex_lock(&priv->mutex);
> +	mutex_lock(&priv->pin_lock);
>  
>  	switch (rq->type) {
>  	case PTP_CLK_REQ_PEROUT:
>  		if (priv->pin.func == PTP_PF_PEROUT)

[Severity: Medium]
This isn't a bug introduced by this patch, but can this priv->pin.func check
in bcm_ptp_enable() race with the PTP core reassigning the pin?

ptp_set_pinfunc() changes the field under ptp->pincfg_mux, while
extts_enable_store() and period_store() in drivers/ptp/ptp_sysfs.c call
ops->enable() without that mutex:

CPU0
ptp_set_pinfunc()
  ptp_disable_pinfunc()
    bcm_ptp_enable(..., 0)      /* pin_lock released on return */

CPU1
period_store()
  bcm_ptp_enable(..., 1)        /* still sees PTP_PF_PEROUT, arms pin_work */

CPU0
  pin2->func = PTP_PF_NONE

Would pin_work then keep running for a pin that has been reassigned, with a
later disable of the old function returning -EBUSY? The root cause looks to
be in the PTP core sysfs handlers.

> -			err = bcm_ptp_perout_locked(priv, &rq->perout, on);
> +			err = bcm_ptp_perout(priv, &rq->perout, on);
>  		break;

[ ... ]

> @@ -876,7 +888,9 @@ static int bcm_ptp_ts_info(struct mii_timestamper *mii_ts,
>  void bcm_ptp_stop(struct bcm_ptp_private *priv)
>  {
>  	ptp_cancel_worker_sync(priv->ptp_clock);
> +	mutex_lock(&priv->pin_lock);
>  	bcm_ptp_cancel_func(priv);
> +	mutex_unlock(&priv->pin_lock);

[Severity: Medium]
This is a pre-existing issue, but what prevents bcm_ptp_enable() from
re-arming pin_work once bcm_ptp_stop() drops pin_lock?

The new lock makes stop and enable mutually exclusive, but no stopped state
is recorded. An enable request that was waiting on pin_lock, or that arrives
later, still sets pin_active and schedules pin_work while bcm54xx_suspend()
is powering the PHY down, or after it has done so:

	bcm54xx_ptp_stop(phydev);
	...
	ret = phy_write(phydev, MII_BMCR, BMCR_PDOWN);

A comment in bcm54xx_resume() says writes to registers other than BMCR are
ignored while PDOWN is set, yet priv->nse_ctrl and priv->pin_active are
updated as if the writes had worked.

On resume, bcm_ptp_config_init() writes a fixed NSE_CTRL value and does not
restore priv->nse_ctrl. Can external timestamping then be recorded as active
while capture is disabled in hardware?

[Severity: Medium]
This is also a pre-existing issue, but should bcm_ptp_config_init(), just
below bcm_ptp_stop() in drivers/net/phy/bcm-phy-ptp.c, hold priv->mutex?

	/* init network sync engine */
	bcm_phy_write_exp(phydev, NSE_CTRL, NSE_GMODE_EN | NSE_INIT);

It is reached at runtime while the PTP clock is still registered:

bcm54xx_resume() or phy_init_hw()
  bcm54xx_config_init()
    bcm54xx_ptp_config_init()
      bcm_ptp_config_init()

bcm_ptp_gettimex(), bcm_ptp_settime(), bcm_ptp_adjfine() and both pin workers
hold priv->mutex across multi-step NSE_CTRL sequences. The MDIO bus lock only
covers individual accesses, so can this write land in the middle of one of
those sequences?

It also clears the framesync, capture and sync-out bits in hardware while
priv->nse_ctrl and priv->pin_active may still describe an active function.

[Severity: Critical]
This isn't a bug introduced by this patch, but is there a use-after-free of
struct bcm_ptp_private on driver unbind, PHY removal or probe failure?

bcm_ptp_probe() allocates priv with devm and registers a clock that points
into it:

	priv = devm_kzalloc_obj(&phydev->mdio.dev, *priv);
	...
	clock = ptp_clock_register(&priv->ptp_info, &phydev->mdio.dev);

Neither bcm-phy-ptp.c nor broadcom.c calls ptp_clock_unregister(), and
bcm_ptp_stop() is only reached from bcm54xx_suspend().

On unbind or removal, phy_remove() only calls drv->remove, which the BCM54210E
entry does not set. devres then frees priv with the clock still registered.
If a pin function was active, pin_work is still queued inside the freed
structure and can fire with no further userspace action.

On probe failure, bcm54xx_phy_probe() can return an error after
bcm_ptp_probe() has succeeded:

	wakeup_gpio = devm_gpiod_get(&phydev->mdio.dev, "wakeup", GPIOD_IN);
	if (PTR_ERR(wakeup_gpio) == -EPROBE_DEFER)
		return PTR_ERR(wakeup_gpio);

Errors from devm_request_irq() and device_init_wakeup() behave the same way,
and each deferred retry registers another clock.

In all of these cases /dev/ptpN stays usable with ptp->info pointing at freed
memory, so an ioctl would call ops->enable() or gettimex64() through it. The
new pin_lock is part of the same freed structure.

Could teardown unregister the clock first, then cancel pin_work and purge
tx_queue, for example through a devm action so that both removal and probe
failure are covered?

>  }
>  EXPORT_SYMBOL_GPL(bcm_ptp_stop);
>  
> @@ -906,6 +920,7 @@ static void bcm_ptp_init(struct bcm_ptp_private *priv)
>  	priv->nse_ctrl = NSE_GMODE_EN;
>  
>  	mutex_init(&priv->mutex);
> +	mutex_init(&priv->pin_lock);

[Severity: High]
This is a pre-existing issue, but can userspace reach the PTP callbacks
before bcm_ptp_init() has initialized these mutexes?

bcm_ptp_probe() registers the clock first and sets up the private state
afterwards:

	clock = ptp_clock_register(&priv->ptp_info, &phydev->mdio.dev);
	...
	priv->phydev = phydev;
	bcm_ptp_init(priv);

ptp_clock_register() calls posix_clock_register()->cdev_device_add(), and the
cdev_device_add() documentation says callers must assume userspace can open
the cdev from that point on.

If udev or a PTP daemon reads the clock in that window:

bcm_ptp_gettimex()
  mutex_lock(&priv->mutex)              /* not initialized yet */
  bcm_ptp_framesync_ts(priv->phydev)    /* phydev is NULL */
    bcm_phy_write_exp()
      phy_lock_mdio_bus()               /* NULL pointer dereference */

bcm_ptp_enable() is reachable in the same window and would take the new
pin_lock before its mutex_init() has run.

Would assigning priv->phydev and calling bcm_ptp_init() before
ptp_clock_register() close the window for these fields?

>  	skb_queue_head_init(&priv->tx_queue);
>  
>  	priv->mii_ts.rxtstamp = bcm_ptp_rxtstamp;
-- 
pw-bot: cr
