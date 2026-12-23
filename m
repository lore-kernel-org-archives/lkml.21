Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999075;
	b=F5XPuyONw8B8K3CE5pej/6IsaqLDh7qqidS02uLGq5VtNR7W7qPyXYRlBbLbwAX+umjY
	 F1wxk5ySFMuKg3oFZ6m/nWLdbiUO1/201Ao1J3DhWqbTncQ+clt0rR7449aGiyq0dg/je
	 Txs/U9h/8MS/2E2WVbk0cZPdZ/LzcNDdGsduHvBP6di1IO5hV77kk6o9NZt4Dyx87k6G1
	 BtMIINaWCWrUXA1Y2iGliCZ49uie4yT8Y5pg8kUg8tQvnjhUGUH3A02RgfKfXI7/usz5p
	 xhwmJ1hRZ7hOi7+XpTxwdvDwX//eXWQ2VAKIaTcht62hX/LPDHggn/6nlUZJfur39+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999075;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6xyVkOOPxEJGMSGM5pOxyB47UH9MRg+0MuEuZVJDRiA=;
	b=iPYrBjhFdsUjHNTeDTr12gkTKtBsQhUeYla2lSViu33ip+50yd4tLNUa4Q926uun9c2J
	 LDAL61YCitR50c3yV2cTr+ouVRbIEw4I1yKXjwL0fHLzzNDS68jUgYaK0S6hOYsCVfk3C
	 25njfdFPXJdtQiAyjMdTX/FKM9fhNF/oC3n+FtsGjoCb5839XSHqA1EKbhVg2RW6DOTHm
	 5h4yE/PHWyDYW6EsfBSUqs5Gkd0G2fzKF2yPMnYzGIv8qklc/wQRc7BZFksAAC3E5uEjX
	 xeNFOwc/RIT/E8rkPq8My+ZDAdEQMGiyLv5gZJhVlG+FC/MdGkpfnXpAdDkq/xXB/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLAdfdx5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CA75606A6A6;
	Wed, 23 Dec 2026 04:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jLAdfdx5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28EE61F000DC;
	Wed, 23 Dec 2026 04:11:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999075;
	bh=6xyVkOOPxEJGMSGM5pOxyB47UH9MRg+0MuEuZVJDRiA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jLAdfdx5AnglYtNgqpPYDXNr4xIaTRmYhvcztP8eNBgEqzb1Ny2AnjcX17v4Jxr1k
	 CQtftit1TMDVHvxCjPhnFBt1bgI9RCvGKyKSt0yAYJUhik3taJ+7cNnHXFF0o+Xamt
	 dxC2o/tPgH1gCfTUW1qPOPcNj41j/yRAgmUOLPwmPCyPFbKbbh0KdNPyQEdIC7m6Fx
	 8wWTEDhAmBxXVCpjoU8OEl4NNx+OhbSwKzMJchzGgvPTbswdmDQHYKeDS0gK8evzJc
	 Ct8Fi5NbYQQWhc9NJ8dk74iWXqYb8i0Y+Aw1Wc6WRPKHDkqN2Bp7jpgsh0xByZ8w9e
	 A4IZnDMa0kHwQ==
Subject: Re: [PATCH net-next v19 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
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
Date: Wed, 23 Dec 2026 04:11:13 +0000
Message-ID: <179799907374.179043.7197891274126578866@kernel.org>
In-Reply-To: <20261218225925.63198-13-arouhi@sitime.com>
References: <20261218225925.63198-13-arouhi@sitime.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] sit9531x_dpll_input_pin_phase_offset_get()
  (drivers/dpll/sit9531x/dpll.c:565) decides that the PLL is locked and…
- [Medium] dpll: sit9531x: synchronous I2C bursts under dpll_lock and
  O(N^2) pin fanout
- [Low] Two comments added by this patch read as contradictory about
  whether the PLL debug key gates the tap mux registers…

--

dpll: sit9531x: add support to get phase offset on the connected input

This adds a phase_offset_get callback to the sit9531x input pin ops. It
reads the PLL's time-to-digital converter through the debug window and
saves and restores the debug tap registers around the sample. If a tap
restore fails, it is retried by the poll, at removal and on the probe
failure path.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index a143ecd49f26f..51b3730d625bd 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -282,6 +282,28 @@ static int sit9531x_update_pll_close(struct sit9531x_dev *sitdev, u8 pll_idx,
>  	return rc;
>  }
>  
> +/*
> + * Restore the debug taps a phase-offset read changed. The PLL page's debug
> + * window must already be open.
> + */
> +static int sit9531x_tap_restore(struct sit9531x_dev *sitdev, u8 pll_idx)

[ ... ]

> @@ -2879,6 +2905,177 @@ static int sit9531x_clear_notifications(struct sit9531x_dev *sitdev,

[ ... ]

> +	rc = sit9531x_write_pll_u8(sitdev, pll_idx,
> +				   SIT9531X_PLL_REG_DEBUG,
> +				   SIT9531X_PLL_DEBUG_UNLOCK);
> +	if (rc)
> +		goto relock;
> +
> +	/* Restore pending taps before saving the selection */
> +	if (chan->tap_pending) {
> +		rc = sit9531x_tap_restore(sitdev, pll_idx);
> +		if (rc)
> +			goto relock;
> +	}
> +
> +	/* Save the tap selection; the debug key does not cover the mux. */

[Severity: Low]
This isn't a bug, but do these two comments contradict each other?

The header of sit9531x_tap_restore() says the debug window must already be
open before the tap registers are written. sit9531x_debug_back_retry()
follows that rule and calls sit9531x_tap_restore() only after the unlock
write succeeds.

"the debug key does not cover the mux" reads as if the key does not gate
Dig_Sys_ReadCode/Dig_Sys_WriteCode at all. Maybe the intent is that
locking the key again does not restore the mux selection, so it has to be
saved here. If so, could the comment say that?

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 24c1b82653837..b3dc9260b9053 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c
> @@ -556,6 +556,114 @@ sit9531x_dpll_input_pin_prio_set(const struct dpll_pin *pin, void *pin_priv,
>  	return 0;
>  }
>  
> +/*
> + * Report the loop's residual phase error, sampled with the loop closed. The TDC
> + * compares against a signal the PLL drives, so a PLL driving no output returns
> + * -ENODATA.
> + */
> +static int
> +sit9531x_dpll_input_pin_phase_offset_get(const struct dpll_pin *pin,

[ ... ]

> +	rc = -ENODATA;
> +	if (sitdev->loops_open ||
> +	    !sit9531x_dpll_selection_active(sitdev, sitdpll, dpin->id))
> +		goto out;

[ ... ]

> +	rc = sit9531x_input_mon_fetch(sitdev);
> +	if (rc)
> +		goto out;
> +	if (!sit9531x_dpll_selection_active(sitdev, sitdpll, dpin->id)) {
> +		rc = -ENODATA;
> +		goto out;
> +	}
> +
> +	rc = sit9531x_chan_routed_ref_read(sitdev, sitdpll->id, &routed);
> +	if (!rc && routed == dpin->id) {
> +		rc = sit9531x_phase_offset_read(sitdev, sitdpll->id, &offset);
> +		if (!rc)
> +			rc = sit9531x_chan_routed_ref_read(sitdev, sitdpll->id,
> +							   &routed);
> +		if (!rc && routed != dpin->id)
> +			rc = -ENODATA;
> +	} else if (!rc) {
> +		rc = -ENODATA;
> +	}
> +	/*
> +	 * A reference lost during the sample can leave the routed reference
> +	 * unchanged while the PLL is in holdover; read the monitors again.
> +	 */
> +	if (!rc) {
> +		rc = sit9531x_input_mon_fetch(sitdev);
> +		if (!rc && dpin->id < sitdev->info->num_inputs &&
> +		    sit9531x_ref_state_get(sitdev, dpin->id)->los)
> +			rc = -ENODATA;
> +	}

[Severity: Medium]
Does this put a long run of synchronous I2C transfers under the global
dpll_lock every time the core builds a pin message?

The other callbacks in these ops tables answer from the cache. This one,
for each PLL that tracks the pin and drives an enabled output, calls
sit9531x_input_mon_fetch(), sit9531x_chan_routed_ref_read(),
sit9531x_phase_offset_read(), a second sit9531x_chan_routed_ref_read()
and a second sit9531x_input_mon_fetch(). Counting the page switches,
that is about 50 transfers per sample, with three separate debug window
unlock/lock cycles. All of it runs with both dpll_lock and
sitdev->multiop_lock held.

dpll_nl_pin_get_dumpit() holds dpll_lock across the whole dump. A pin
dump on a board with this part therefore stalls every other DPLL driver
and netlink client until it finishes. Holding multiop_lock for the same
time also delays sit9531x_irq_thread_fn() and the periodic work.

The four PLLs share the input pins, so dpll_msg_add_pin_dplls() calls
this once per PLL for each message. The number of messages also grows
with the PLL count:

- __dpll_pin_register() sends dpll_pin_create_ntf() on each PLL
  registration, so probe can sample a shared input 1 + 2 + 3 + 4
  times. __dpll_pin_unregister() sends the delete notification before
  it drops the ref, so removal does the same. These messages are
  built whether or not anyone listens.

- On a switchover of a reference all four PLLs use,
  sit9531x_dpll_changes_check() runs for each sitdpll, and each one
  calls dpll_pin_change_ntf() on the same dpll_pin. One poll tick can
  then take 16 samples, several hundred transfers under dpll_lock.

If a transfer fails mid-sample, the relock path in
sit9531x_phase_offset_read() runs sit9531x_tap_restore() and the lock
write through sit9531x_write_pll_close(). Each of these tries up to
SIT9531X_CLOSE_TRIES times with usleep_range(1000, 2000) between
tries, still under dpll_lock. Because the error becomes -ENODATA, the
core then moves on and repeats the same burst on the next PLL.

Some of the burst also looks avoidable. sit9531x_get_fvco() rereads the
DIVN and XO registers on every sample, though the driver never writes
them. sit9531x_update_pll_u8() on DBG_WRITE_CODE reads back the
register that was just read into old_write_code.

The commit message explains why the sample is not taken on every tick,
but not why holding dpll_lock across these bursts is acceptable. Could
the poll take the sample and cache it, so this callback returns the
cached value like the other getters? If it has to stay on demand,
could Fvco be cached, and could the routed source reads and the TDC
sample share one debug window?

The problem still seems to be there at the end of the series.

[Severity: Medium]
Can this report a TDC sample from a PLL that is in holdover or unlocked?

The only lock and holdover check here is sit9531x_dpll_selection_active().
It goes through sit9531x_chan_tracking(), which reads only cached fields:

    return chan->locked && !chan->inner_lol && !chan->mode &&
           !chan->ho_freeze && !chan->stale;

Only sit9531x_chan_lock_fetch() writes those fields. It runs from the
periodic work every SIT9531X_STATUS_POLL_MS (longer while poll_fails
stretches the period) or from a table commit.

This function reads two things live: the clock monitors, which only update
ref->los and ref->qual_fail, and the routed source before and after the
sample. Neither of those shows holdover after a short dropout, as the
comment in sit9531x_reselect() says:

    * A PLL that tracked a reference since its last latch and is frozen now
    * has lost it. The monitors may not show it: after a dropout shorter
    * than the poll period the best live source is the one it was.

Say a reference drops out briefly and comes back between two polls. LOS
then reads clear, the routed source is unchanged and the cache still says
tracking. The sample from the frozen PLL is then reported as
DPLL_A_PIN_PHASE_OFFSET. An outer or inner loss of lock without LOS would
pass the same checks.

The commit message says "a PLL without a reference ... returns -ENODATA",
and the comment above this function says the sample is taken with the
loop closed.

The kernel-doc this patch adds to sit9531x_chan_routed_ref_read() says
"The caller rules out free-run first". sit9531x_chan_lock_fetch() meets
that rule by reading ACTIVE, STATUS, OUTER_LOL and HO_FREEZE live before
it calls sit9531x_chan_routed_ref_read().

Should this path also read the lock and holdover status live, before and
after the sample?

The problem still seems to be there at the end of the series. The final
check only replaces the LOS test with sit9531x_dpll_selection_no_signal().

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
