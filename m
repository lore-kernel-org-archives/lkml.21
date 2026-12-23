Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999063;
	b=DUT1GT/KelAVmiMJo63dPvjAilMnkXhFti2uphc28qs7fIRbxhYIMX3zFC22V0qTxkgz
	 EuonfiXfT0CrN0bWiggrhdrs+m4Q3FxHt79BEdxonNh5dBitrE4DyIXBBqnbV3P2ZezQU
	 wjkg73+S1zLH8wL2kdEeCVGNruKaZ3tf3pcF7IgYlqJqr8g9iOt+j5eMS5pzzYA6bzjzI
	 odYO8B/j+jBnODDmfHIH9ESSJUknYGewaQ95fts+hDnAZ/KfzIlFxfp1IbKyr60UWUQxO
	 KNit30PR0PcpVf8kwhXNoCynJC3Dprmv37y9+5Iv6AwRAWqGbzD4RE6Ozme6XMJMC6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999063;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=L+sNuhINen7wwxC89Wana018k3dz/sBuYcQ1fBOKl3M=;
	b=kBnL6wgQPLZvezTRuWoEEG6AzSYKI0jMWgwu1ehvABq5xqEsDwHJLV8rWMjKUdJM84Qq
	 op7hqXIHvrvzwcZkFLCChWoOpP+h28D2KlNOaUnQrbwAT0kbltPDykMGI+NxnTyjaMR1G
	 u3SWa4S0vLzJgQwD+dVBakU4gVaDL2d4sO/cOuVLPOmHjs2s66PfrJR5fcxlFDQoXK6ya
	 UrlJN3aJuk1oGHBs1qN3SYExrW+5FQD7UukLA1I0hTjqIGLOzm1j1rnuMeXeSJVpC8SB/
	 6jyWjETZDuJw4/YY9B3CZ46gCTnHZ+/7nXkm2p4pCVvcpX7wcouxDQmiS114ora9Lug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkVJlmlE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7BC606A685;
	Wed, 23 Dec 2026 04:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkVJlmlE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D204F1F000DB;
	Wed, 23 Dec 2026 04:11:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999063;
	bh=L+sNuhINen7wwxC89Wana018k3dz/sBuYcQ1fBOKl3M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hkVJlmlE1lVStCXrMxistucceaVLBLfypolt7l5TkGz6R0feOEMh0kpJCQj6ZVubI
	 QSZOOlpDiBn8VMVntNhq2TD124QyiSSOPzY9+xg8nok+HhzVIJ+HFtngx6oQZH/Bk0
	 yuW6AoN6AT5WFdGumA09DLBIRKUx7bgPgfXN939u8FUk3o1/3d8pOt5HJecCwMQcc9
	 7f0ItqmlEkS0D+0Zx37Fnd+n2JpV5bvh4yM5sVg34uox+ukZTcw28daFUFfy2c27ed
	 Bpyqf0maGMYhnO6o8cfcg4G/lcJ5rRaG6B1QVdHKNc+9N6HuAoyJDRm+Qmq5dXHESS
	 wrQPy0XlO49+A==
Subject:
 Re: [PATCH net-next v19 06/13] dpll: sit9531x: register DPLL devices and pins
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 davem@davemloft.net, edumazet@kernel.org, horms@kernel.org,
 willemb@google.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 donald.hunter@gmail.com, lgirdwood@gmail.com, broonie@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 04:11:01 +0000
Message-ID: <179799906142.179043.9952901105084991069@kernel.org>
In-Reply-To: <20261218225925.63198-7-arouhi@sitime.com>
References: <20261218225925.63198-7-arouhi@sitime.com>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In sit9531x_resume() (drivers/dpll/sit9531x/core.c), a failed
  read of CLKINx_INPUT_MODE (sit9531x_input_mode_fetch(), line 1958) or…
- [Medium] sit9531x_suspend() (drivers/dpll/sit9531x/core.c, line 1905)
  only disables the IRQ and cancels the poll.
- [Medium] Every INTRB interrupt that finds a set latch makes
  sit9531x_irq_thread_fn() (drivers/dpll/sit9531x/core.c) do up to…
- [Medium] dpll: sit9531x: unbalanced disable_irq_nosync() in
  sit9531x_irq_thread_fn()

--

dpll: sit9531x: register DPLL devices and pins

This registers each SiT9531x PLL as a DPLL device with lock status and
mode callbacks. It also registers the XO, or the PLLA/PLLD feed, as an
input pin. A kthread worker polls the status registers twice a second
into a cache the callbacks read from, and INTRB schedules an early tick.
The sleep PM ops stop and restart the poll, and resume re-reads the
configuration.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 5d19d9746ac46..2ff5a927788a1 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> +/* Queue an immediate poll tick; polling continues as a fallback. */
> +static irqreturn_t sit9531x_irq_thread_fn(int irq, void *data)
> +{
> +	struct sit9531x_dev *sitdev = data;
> +	bool latched, again;
> +	int rc;
> +	u8 pass;
> +
> +	/*
> +	 * Acknowledge here: IRQF_ONESHOT unmasks the line on return, and a
> +	 * still-asserted INTRB would fire again at once. A latch set during a
> +	 * pass keeps INTRB low, which an edge-triggered line does not report.
> +	 */
> +	mutex_lock(&sitdev->multiop_lock);
> +	rc = sit9531x_clear_notifications(sitdev, &latched);
> +	again = latched;
> +	for (pass = 1; !rc && again && pass < SIT9531X_IRQ_CLEAR_PASSES; pass++)
> +		if (sit9531x_clear_notifications(sitdev, &again))
> +			break;
> +	mutex_unlock(&sitdev->multiop_lock);

[ ... ]

> +	sitdev->irq_ack_fails = 0;
> +	/* No latch set: the core counts the interrupt as unhandled */
> +	if (!latched)
> +		return IRQ_NONE;
> +
> +	kthread_mod_delayed_work(sitdev->kworker, &sitdev->work, 0);
> +	return IRQ_HANDLED;
> +}

[Severity: Medium]
Can this path call disable_irq_nosync() twice for a single
enable_irq()? sit9531x_irq_thread_fn() disables the line whenever
++sitdev->irq_ack_fails reaches SIT9531X_IRQ_ACK_TRIES. It does not
check whether sitdev->irq_off is already set.

The line is not always kept masked while the thread sleeps on I2C or
multiop_lock:

- On an edge-triggered line, handle_edge_irq() only acks.
- On an IRQCHIP_ONESHOT_SAFE controller, __setup_irq() drops
  IRQF_ONESHOT.

So a second interrupt during the eighth failed acknowledgement sets
IRQTF_RUNTHREAD. irq_wait_for_interrupt() then runs the handler again
as soon as it returns. If the bus is still failing, irq_ack_fails is
nine, the test passes again, and disable_irq_nosync() runs a second
time. That leaves desc->depth at two.

When the bus recovers, sit9531x_dev_periodic_work() clears irq_off and
calls enable_irq() once. That only brings the depth back to one, so
INTRB stays disabled for good. The driver silently stays on the 500 ms
poll, even though it logs that the IRQ was enabled again.

There is also a data race on irq_ack_fails itself. The handler
increments it, and resets it on success, outside multiop_lock. The poll
resets it under the lock. A reset from the poll can be lost between the
handler's read and its write.

Would it work to do the increment, the irq_off test and the disable
all under multiop_lock? disable_irq_nosync() would then only be called
when irq_off is not yet set and sitdev->irq is still non-zero, the same
condition sit9531x_irq_keep_off() relies on at unbind. The end of the
series behaves the same way.

[Severity: Medium]
Does anything limit how often this path can run? The driver never
programs INTR_MASK_1..9, so the loaded profile decides which latches
assert INTRB. That includes the CLKMON_P/N latches for every input lane.

A latch can keep setting, for example with a flapping input, or a latch
that sets again while its condition persists. In that case each interrupt
in sit9531x_irq_thread_fn() does up to SIT9531X_IRQ_CLEAR_PASSES sweeps of
the ten notification registers. It then pulls the full poll forward with
a zero delay.

The poll would then run back to back instead of at 2 Hz. Each tick is
roughly a hundred paged I2C transfers.

Every such interrupt returns IRQ_HANDLED, so the spurious IRQ detection
never disables the line either. Could this keep the adapter busy enough
to starve other devices on the same I2C bus?

This is still the case later in the series: the handler still calls
kthread_mod_delayed_work(..., 0) unconditionally, and the poll_fails
back-off only applies to the periodic re-queue. Would a rate limit or
debounce on the early tick make sense here?

[ ... ]

> @@ -381,10 +1898,130 @@ static const struct i2c_device_id sit9531x_i2c_id[] = {
>  };
>  MODULE_DEVICE_TABLE(i2c, sit9531x_i2c_id);
>  
> +/*
> + * Stop the poll and the IRQ across suspend so no paged I2C sequence reaches a
> + * suspended adapter; the poll worker is not freezable.
> + */
> +static int sit9531x_suspend(struct device *dev)
> +{
> +	struct sit9531x_dev *sitdev = dev_get_drvdata(dev);
> +
> +	if (sitdev->irq > 0)
> +		disable_irq(sitdev->irq);
> +	kthread_cancel_delayed_work_sync(&sitdev->work);
> +
> +	return 0;
> +}

[Severity: Medium]
Should the reset line also be given back here? sit9531x_dev_probe() drives
it with gpiod_direction_output(sitdev->reset_gpio, 0), and the comment
there says:

	 * Keep reset deasserted, never pulse it: a reset discards the efuse or
	 * pre-probe blob configuration. Drive it before the first access and
	 * give it back before the rails go off: RSTB has an internal pull-up,
	 * and a driven line could feed an unpowered part.

Only sit9531x_reset_release() follows this, and it runs at removal:

	if (gpiod_direction_input(sitdev->reset_gpio))
		dev_warn(sitdev->dev, "reset line left driven at removal\n");

sit9531x_resume() assumes the part may have lost power over suspend.
Some boards cut the part's rails in suspend while the GPIO bank keeps
driving its output. On such a board, can the driven RSTB back-power the
unpowered part?

The line would then need to be driven again in resume before the first
access. The end of the series behaves the same way.

[ ... ]

> +static int sit9531x_resume(struct device *dev)
> +{

[ ... ]

> +	/* Read again the configuration probe read */
> +	for (i = 0; i < sitdev->info->num_inputs / 2; i++) {
> +		enum sit9531x_signal_mode mode = sitdev->ref[i * 2].sig_mode;
> +
> +		rc = sit9531x_input_mode_fetch(sitdev, i);
> +		if (rc)
> +			dev_warn(sitdev->dev,
> +				 "CLKIN%u: mode not read on resume: %d\n",
> +				 i, rc);
> +		else if (sitdev->ref[i * 2].sig_mode != mode)
> +			dev_warn(sitdev->dev,
> +				 "CLKIN%u: signal mode changed over suspend\n",
> +				 i);
> +	}
> +	for (i = 0; i < SIT9531X_NUM_PLLS; i++) {
> +		struct sit9531x_chan *chan = &sitdev->chan[i];
> +		bool manual = chan->manual_input;
> +
> +		rc = sit9531x_chan_select_fetch(sitdev, i);
> +		if (!rc && chan->manual_input != manual) {
> +			dev_warn(sitdev->dev,
> +				 "PLL%c: select mode changed over suspend\n",
> +				 'A' + i);
> +			modes_moved |= BIT(i);
> +		}
> +		if (!rc)
> +			rc = sit9531x_chan_state_fetch(sitdev, i);
> +		if (rc) {
> +			dev_warn(sitdev->dev,
> +				 "PLL%c: state not read on resume: %d\n",
> +				 'A' + i, rc);
> +			chan->stale = true;
> +		}
> +	}

[Severity: Medium]
What happens when one of these reads fails? The pre-suspend
ref[].sig_mode and chan->manual_input stay cached, and nothing reads them
again. sit9531x_input_mode_fetch() and sit9531x_chan_select_fetch() are
only called from sit9531x_dev_state_fetch() at probe and from here.

The next poll tick runs:

sit9531x_dev_periodic_work()
  sit9531x_dev_chan_states_update()
    sit9531x_chan_state_fetch()
      chan->stale = false;

This clears the stale marker without re-reading the select mode.

Suppose the reloaded profile differs from the pre-suspend one. Could
mode_get and supported_modes_get then keep reporting the old AUTOMATIC or
MANUAL value with no change notification? modes_moved is only set when
the read succeeds.

The stale sig_mode also keeps sit9531x_input_get_regs() choosing the
DE or SE force/state registers of the old mode. That affects every later
receiver read.

The end of the series behaves the same way. Could a pending flag let the
poll retry these reads?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
