Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124250;
	b=Mh2zqPZo914jwjYmivLSOFSIXMNI00Z2XojTYDVYsjqfh5t6yUUR80itTQ2nQB8MQ2r+
	 tHUdYY5tM26hP7MPV0UqDM68bUS0+qdeOAWCItqMOSaY0o9nejnxhXXTC9dHTnuBtFwmM
	 eWTFpkrsUBsK/Vp7WoZOhhlHcUAzxf8yFd7wgLNNxj6awPvetgEsOBWcVLOqG8cMx5sls
	 q7Huj27m+AsTr4kWPtqNeehjw+XA+ZmpiTMG2FI1tYpUgKDw0aF/sG8hUzi2Pby78uZjb
	 a5Jp5vpfLJmEnlIWGytz54wgLjKvKK+7IZBr8G8BBcSetNfLkqfzEbWrw24f0IvCIzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124250;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=kalOIkRmMI7nPtgRc3unZmEhPdtt7jkKrHz7H1hAc10=;
	b=Sb7kLuLcJ5jbrA7jZDHXk248s5pMNECRDkHhr7ZnSFHQEJEjjzIAmaY8Hzj0qfb4N7/k
	 K0p9E0HMLlKdMB9QM+Hsj4mTl12JP9pWVYshDaHmME1rVHb9lkf/6M555H/RRwMEI90BA
	 IfvmeBIK9MSG1nLfaOO+GUZR+nrsxBlIVa88Xvm3ilT69nk99OCh0DXoBjzvw7gogm0b9
	 E3eAO+V9NSV4XeIEY654xRZAUyuLPzYplARMQEc7RtJLv8kruToq6FGVJDJmXs2w9gnQG
	 TQIcYp7AlaabyNTKCiiceg1pLoktF3+KxyDpcssMCeO4AAG0vh3g7rM7R9kw2FMlQlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyeoAoBf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AD4E606A331;
	Sun, 13 Dec 2026 01:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VyeoAoBf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062CD1F00936;
	Sun, 13 Dec 2026 01:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124249;
	bh=kalOIkRmMI7nPtgRc3unZmEhPdtt7jkKrHz7H1hAc10=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VyeoAoBfgBWQG1ny0BUhvC/WwqIcMV3vCWzc0ic5mMZEV85ryDlcPiq+u5JE+CJKp
	 qNRH0zS/owbt83NeLiiW7FN4V0VNF04athRJKlZmeFI7lm63oRaXSSofE5mPRT+39q
	 kYheieWFkwv7HljYzHt6/fpPRJrqtwsrbAA7Lj5cHAsJG3riv4RLnS6rssJkMV1/Oz
	 demRn8YElxXErjSKdymHzRvnrBFtIIAoPle1SC1sCocqnao8eCSjmr6LoH6SBNdsjq
	 q1r2Fee0otqKEqP0SILAWgCLWbX+FhPMRNl/y7bNm/HKwIwYQLGxB7VNd6/9jYfwIp
	 C9GAVcTsvRp2Q==
Subject:
 Re: [PATCH net-next v18 06/13] dpll: sit9531x: register DPLL devices and pins
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:48 +0000
Message-ID: <179712424857.3136.16547765891626593639@kernel.org>
In-Reply-To: <20261211224841.8862-7-arouhi@sitime.com>
References: <20261211224841.8862-7-arouhi@sitime.com>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The INTRB handler sit9531x_irq_thread_fn()
  (drivers/dpll/sit9531x/core.c) acknowledges only the fixed set of…
- [Low] One transient I2C read failure is reported to user space as a
  loss of lock, and a change notification is sent for it.
- [Low] The status cache does not decouple DPLL netlink requests from I2C
  traffic.
- [Low] sit9531x_dpll_device_register() (drivers/dpll/sit9531x/core.c)
  copies the const sit9531x_dpll_device_ops table into the writable,…
- [Low] sit9531x_prio_table_read() (drivers/dpll/sit9531x/core.c) issues
  one I2C read per slot, 11 reads, although sit9531x_prio_reg() maps…

--

dpll: sit9531x: register DPLL devices and pins

This patch registers each PLL of the SiT9531x as a DPLL device with lock
status and mode callbacks, and registers the XO as a pin on each. A kthread
worker polls the status registers into a cache twice a second, INTRB can
schedule a tick early, and the sleep PM ops stop the poll and restart it.
The clock_id comes from the die ID, or from the OUI plus I2C bus and
address when the die ID is blank or already in use.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index dd3f8930f2e11..d95e4b5024426 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -16,113 +18,1369 @@

[ ... ]

> +/* Caller must hold sitdev->multiop_lock. */
> +static int sit9531x_prio_table_read(struct sit9531x_dev *sitdev, u8 pll_idx,
> +				    u8 *srcs)
> +{
> +	u8 val, slot;
> +	int rc;
> +
> +	for (slot = 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {
> +		rc = sit9531x_read_u8(sitdev,
> +				      sit9531x_prio_reg(pll_idx, slot), &val);
> +		if (rc)
> +			return rc;
> +
> +		srcs[slot] = sit9531x_prio_slot_get(val, slot);
> +	}

[Severity: Low]
sit9531x_prio_reg() maps slots 2n and 2n + 1 to the same register
(slot / SIT9531X_PRIO_SLOTS_PER_REG). Doesn't that mean each of the first
five priority registers is read twice here, with its two nibbles coming
from separate bus transactions?

sit9531x_chan_state_fetch() also reads the sixth register of the block,
the CLK_ACTIVESEL_PLL nibble at base + 5, in a separate read. Its access
order (PLL page, page 0, page 1, page 0, PLL page, page 1) adds several
page select writes per PLL.

Over 4 PLLs that comes to about 20 redundant reads, plus extra page
switches, in every 500 ms tick, and all of it happens under multiop_lock.
Could each register be read once with both nibbles decoded, and the
accesses grouped by page? The pattern is the same at the end of the
series.

[ ... ]

> +static void sit9531x_dev_periodic_work(struct kthread_work *work)
> +{

[ ... ]

> +	mutex_lock(&sitdev->multiop_lock);
> +	/*
> +	 * The latches are W1C; left set, they keep INTRB asserted. Clear them
> +	 * before the state reads: a latch set after the clear is either seen
> +	 * by the reads or asserts INTRB again, and the IRQ queues a tick.
> +	 */
> +	rc = sit9531x_clear_notifications(sitdev, &latched);
> +	if (rc)
> +		dev_warn_ratelimited(sitdev->dev,
> +				     "Failed to clear notifications: %d\n",
> +				     rc);
> +	sit9531x_dev_ref_states_update(sitdev);
> +	sit9531x_dev_chan_states_update(sitdev);
> +	mutex_unlock(&sitdev->multiop_lock);

[Severity: Low]
multiop_lock is held here for the whole tick. That covers
sit9531x_clear_notifications() (10 reads plus W1C writes),
sit9531x_dev_ref_states_update() (2 reads per input) and
sit9531x_dev_chan_states_update() (about 18 reads per PLL), so roughly
100 paged I2C transfers.

sit9531x_dpll_lock_status_get() only reads cached fields, but it takes
the same lock, and the DPLL core calls it with the global dpll_lock held:

dpll_device_change_ntf()
    mutex_lock(&dpll_lock);
    __dpll_device_change_ntf()
        ...
            ops->lock_status_get()
                mutex_lock(&sitdev->multiop_lock);

The netlink doit and dump handlers also run under dpll_lock.

Won't every DPLL device GET or dump on the system, and every
dpll_device_change_ntf() from other DPLL drivers, then wait on dpll_lock
for as long as this tick holds multiop_lock?

At 100 kHz that is tens of milliseconds every 500 ms. On a stuck bus,
where each transfer runs into the adapter timeout, it could be several
seconds per tick. At the end of the series the tick also runs retries
under this lock that can msleep(100) in sit9531x_prg_relock().

The commit message says the cache exists so that "a netlink call does not
become a burst of I2C transfers", but the call still waits for the poll's
burst. Could the fetched values be published under a separate small lock,
or as a snapshot, so that lock_status_get does not wait on I2C?

> +
> +	list_for_each_entry(sitdpll, &sitdev->dplls, list)
> +		sit9531x_dpll_changes_check(sitdpll);
> +
> +	kthread_queue_delayed_work(sitdev->kworker, &sitdev->work,
> +				   msecs_to_jiffies(SIT9531X_STATUS_POLL_MS));
> +}
> +
> +/* Queue an immediate poll tick; polling continues as a fallback. */
> +static irqreturn_t sit9531x_irq_thread_fn(int irq, void *data)
> +{

[ ... ]

> +	sitdev->irq_ack_fails = 0;
> +	/* No latch set: the core counts the interrupt as unhandled */
> +	if (!latched)
> +		return IRQ_NONE;

[Severity: Medium]
What clears INTRB if a source outside sit9531x_notifs[] holds it
asserted? That could be a notify register that isn't listed, or a bit the
table treats as reserved.

The driver never programs the INTRB source enables, so the loaded profile
decides which sources drive the pin. sit9531x_clear_notifications() only
writes back the listed bits:

	val &= sit9531x_notifs[i].bits;
	if (!val)
		continue;

The poll uses the same routine, and irq_ack_fails only counts I2C errors.
Nothing tracks an interrupt that is asserted while no listed latch is set.

On a level-triggered line with IRQF_ONESHOT, wouldn't the line be
unmasked on return and fire again at once? Each pass would do about 10
paged reads under multiop_lock, until the spurious IRQ detector disables
the line.

On an edge-triggered line, INTRB would stay asserted with no new edge, and
interrupt-driven updates would stop without any message.

Is the list guaranteed to cover every INTRB source on these parts, or
should INTRB be masked to the listed sources at probe? The handler is the
same at the end of the series.

[ ... ]

> +static int sit9531x_dpll_device_register(struct sit9531x_dpll *sitdpll)
> +{
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +	int rc;
> +
> +	sitdpll->ops = sit9531x_dpll_device_ops;

[Severity: Low]
This isn't a bug, but is the per-instance copy of the ops needed?

Nothing changes sitdpll->ops after this assignment, here or later in the
series. Its only users are this assignment, dpll_device_register() and
dpll_device_unregister(). Meanwhile, the function pointers the core calls
on every request live in the writable kzalloc'd struct sit9531x_dpll:

	struct dpll_device_ops		ops;	/* per-instance copy */

dpll_device_register() is keyed on (ops, priv). Could
&sit9531x_dpll_device_ops be passed directly for all four PLLs, and the
ops field dropped?

> +
> +	sitdpll->dpll_dev = dpll_device_get(sitdev->clock_id, sitdpll->id,
> +					    THIS_MODULE, &sitdpll->tracker);

[ ... ]

> +	rc = dpll_device_register(sitdpll->dpll_dev,
> +				  sit9531x_prop_dpll_type_get(sitdev,
> +							      sitdpll->id),
> +				  &sitdpll->ops, sitdpll);

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> new file mode 100644
> index 0000000000000..e9952e578face
> --- /dev/null
> +++ b/drivers/dpll/sit9531x/dpll.c
> @@ -0,0 +1,279 @@

[ ... ]

> +	chan = sit9531x_chan_state_get(sitdev, sitdpll->id);
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +
> +	if (chan->stale) {
> +		*status = DPLL_LOCK_STATUS_UNLOCKED;
> +		if (status_error)
> +			*status_error = DPLL_LOCK_STATUS_ERROR_UNDEFINED;

[Severity: Low]
Can one transient I2C error be reported to user space as a loss of lock
here?

sit9531x_chan_state_fetch() does about 18 reads per PLL and gives up on
the first error. When it fails, sit9531x_dev_chan_states_update() sets:

	sitdev->chan[i].stale = true;

This branch then reports UNLOCKED with ERROR_UNDEFINED.
sit9531x_dpll_changes_check() sees that this differs from
sitdpll->lock_status and calls dpll_device_change_ntf(). The next good
tick clears stale and sends a second notification. A PLL that stayed
locked would then appear as LOCKED -> UNLOCKED -> LOCKED. A failed read
on resume sets stale in the same way.

The commit message says the poll "notifies the core of what changed", but
on this path it reports a change the hardware didn't make.

Would keeping the previous sample for a bounded number of failed ticks,
or reporting stale only after several consecutive failures, avoid the
flap? The behaviour is the same at the end of the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
