Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124255;
	b=XaMozZ2Z9hf68yxFKOG7Tvu+e8B/thgIEXoHJOnNcLVo6uDyCUhj0bYAUXA6gtot2FtP
	 Ac1LQ1+9rcwCRKmGkaG+6Sph9Wr4fdgT2cZQyZ2CjHs2wLcf2ZSEOwhpYi9wOylq32xrJ
	 NkX3Iq1xk7Rwz2tg75m8CLMa/QUhoKxEZOaJFe3SgICIx+ArTgyF6bDTndEfIVE5pCBwg
	 Bl7XsLeftgBr+9LwQ7E4JgrpmlGe70GMNqY/WPCWtYEGlTT1+fM53ZM8S1qECsopbgF3v
	 m1Q7gU9tcEd/orv2/KfFx9uG/zEzSJGpHdhBtjgaFICxZD9urK0NAyoi0vUHcRcXd0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124255;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qrNVO6TVubBnHXVwLSLTyMOXT8q5+Xz2GD9hdI2d2BE=;
	b=Koyts+64jQA7yhEm6jXwdtZiBA//aq3amkznPvxEzIp5mTJqkNzhoeKgB2LYXIJgvf6o
	 4aeG7hETvIWWE1SwzJ+krWTMT7II7/8TGrLxqOFe7RmiI0GZfH1eNi09ILMp2cUxqReh2
	 3JqtoIij1QIcusvekVGV/3xYuQKrrzqnoUp+2EMUcVTcMIj6jIu7cgsUdu5sbCeoUW6/+
	 GgmF7wzaRky4y6fV47u3T01zGLg0ctiQgJ+7xzPGwe25UF1/HcuPG+Ym7vcu00rdyTNz6
	 OLcMaJWU/u7x5w84ZQecpBbeqm1kgSdQPhSPl9mwI2vwmEJ6VYizk+IBZhdJsnZqkEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ8syd4D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F60606A695;
	Sun, 13 Dec 2026 01:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ8syd4D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BADE91F01574;
	Sun, 13 Dec 2026 01:10:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124254;
	bh=qrNVO6TVubBnHXVwLSLTyMOXT8q5+Xz2GD9hdI2d2BE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kZ8syd4DjWuFKBrmYKF8HUB302sUtf2NKJBqQMjQWDSn+bBxRgwQfCh/Gr2GIzbsr
	 7wRp8mauMEJpwrNRvZ6XGLxG7yV8Kv99je1yFgENyIaxOPiC51FTDAFKKrDeD1xdS9
	 59c6Rk5hGhibrdIHDzZJgsx4J/KZkiNioP8nGM5+6ruDQiQJ+ny54m/aa2FyCAEurU
	 sm8rcVActzqZ3kOoMtl2QQvRyUbd0+cKdrJ3d60G4Br3cyNpIpmBYYUvvMQo6gnugl
	 GbW71xsOw5w7BaDgyq2eiklBWg6y6P0sEt2d+t/8dSOBybQI4mzt7R+TZrZQK52s5M
	 jUsHoWRfjKToQ==
Subject: Re: [PATCH net-next v18 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:53 +0000
Message-ID: <179712425330.3136.1769778048941599796@kernel.org>
In-Reply-To: <20261211224841.8862-11-arouhi@sitime.com>
References: <20261211224841.8862-11-arouhi@sitime.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Two code paths set struct sit9531x_out::enabled with different
  meanings, and state_on_dpll_get reports that field directly to…
- [Medium] dpll: sit9531x: sit9531x_output_freq_get() holds dpll_lock
  across 18 I2C ops
- [Medium] dpll: sit9531x: sit9531x_dpll_output_pin_frequency_set()
  spuriously notifies
- [Low] The commit message for "dpll: sit9531x: implement output pin
  state on a DPLL" covers the output state callbacks, the Hi-Z record…
- [Low] dpll: sit9531x: duplicate code in output enable/disable and
  refresh helpers
- [Low] dpll: sit9531x: resume overwrites Hi-Z config for part-muted CMOS
  outputs

--

dpll: sit9531x: implement output pin state on a DPLL

This patch adds state_on_dpll_get/set callbacks for output pins. A mute
forces the slot's Hi-Z pairs, and an unmute writes back a per-pair record
taken at probe. It also starts registering output pins, routes every
PRG_CMD exit through sit9531x_prg_relock(), and retries an unclosed
output-system debug key from the poll and at removal.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 23e3033c15a3c..895c4e067eeab 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -679,7 +680,9 @@ sit9531x_dpll_output_pin_frequency_set(const struct dpll_pin *pin,
>  	rc = sit9531x_output_freq_set(sitdev, dpin->id, actual_pll,
>  				      frequency);
>  	if (rc) {
> -		if (!sit9531x_output_freq_get(sitdev, dpin->id, &hz))
> +		if (sit9531x_output_freq_get(sitdev, dpin->id, &hz))
> +			moved = true;
> +		else
>  			moved |= hz != was;
>  	}
>  	mutex_unlock(&sitdev->multiop_lock);
> @@ -690,8 +693,115 @@ sit9531x_dpll_output_pin_frequency_set(const struct dpll_pin *pin,
>  		NL_SET_ERR_MSG(extack, "Output frequency set failed");
>  		/* The core notifies only a request that succeeded */
>  		dpll_pin = READ_ONCE(dpin->dpll_pin);
> -		if (moved && dpll_pin)
> -			__dpll_pin_change_ntf(dpll_pin);
> +		if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {
> +			mutex_lock(&sitdev->multiop_lock);
> +			sitdev->out[dpin->id].ntf_pending = true;
> +			mutex_unlock(&sitdev->multiop_lock);
> +		}
> +	}

[Severity: Medium]
Does this notify a change for a rejected request that wrote nothing?

sit9531x_output_freq_get() returns -ENODATA in three cases: the output
is unrouted, its PLL VCO cannot be resolved, or DIVO reads zero.
sit9531x_dpll_output_pin_frequency_get() reports that as 0 Hz, and
sit9531x_pin_props_get() still registers such pins at probe.

When userspace asks for a rate on one of these pins,
sit9531x_output_divo_calc() rejects it before any register is written.
The read-back in this error path then gets -ENODATA again and sets
moved = true. __dpll_pin_change_ntf() then sends
DPLL_CMD_PIN_CHANGE_NTF, although the rate userspace sees is still
0 Hz.

Should -ENODATA be taken as 0 Hz here, as frequency_get does, and
compared against was? Then only a real read failure would count as a
move.

[Severity: Low]

This isn't a bug, but the commit message leaves out a few behaviour
changes made in this patch.

In sit9531x_dpll_output_pin_frequency_set(), a failed read-back after a
failed rate request now counts as a move and gets notified. Before this
patch it did not.

A failed __dpll_pin_change_ntf() now sets sitdev->out[id].ntf_pending.
The poll picks this up through the new sit9531x_dpll_output_ntf_pending()
in sit9531x_dpll_changes_check(). That is a new notification retry path.

sit9531x_dpll_pin_unregister() now clears pin->dpll_pin with WRITE_ONCE().

The message says:

    Output pins are registered from this patch on.

It doesn't say that this commit is the first to expose the existing
frequency_get and frequency_set ops to userspace. Before this patch,
sit9531x_dpll_pin_is_registrable() returned false for every non-input pin.
frequency_set reprograms the output divider and issues
SIT9531X_UPDATE_NVM_BANK through sit9531x_prg_commit().

Could these changes be described in the commit message, or moved into a
separate patch?

[ ... ]

> +static int
> +sit9531x_dpll_output_pin_state_on_dpll_set(const struct dpll_pin *pin,
> +					   void *pin_priv,
> +					   const struct dpll_device *dpll,
> +					   void *dpll_priv,
> +					   enum dpll_pin_state state,
> +					   struct netlink_ext_ack *extack)
> +{

[ ... ]

> +	mutex_lock(&sitdev->multiop_lock);
> +
> +	/*
> +	 * Skip a request for the current state. One CMOS pad forced and the
> +	 * other not is neither state, unless the configuration forces that pad.
> +	 */
> +	if (!sit9531x_output_state_refresh(sitdev, dpin->id) &&
> +	    sitdev->out[dpin->id].enabled == enable &&
> +	    !sitdev->out[dpin->id].part_muted) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		return 0;
> +	}

[Severity: Medium]

Can this skip path report an unrouted output as CONNECTED?

In sit9531x_out_state_fetch(), enabled depends on routing:

drivers/dpll/sit9531x/core.c:sit9531x_out_state_fetch() {
    ...
	if (!claimed) {
		out->pll_idx = 0;
		out->routed = false;
		out->enabled = false;
		return 0;
	}
    ...
}

sit9531x_output_state_refresh() sets it from the Hi-Z bits only and never
checks out->routed. The read-back in sit9531x_output_enable() and
sit9531x_output_disable() does the same:

	sitdev->out[out_idx].enabled = !muted;

This patch also keeps the pin registered when routing changes over
suspend:

    "out%u: routing changed over suspend; its pin stays on the DPLL it was registered on\n"

So suppose an output loses its routing over suspend:

sit9531x_resume()
  sit9531x_out_state_fetch()
    enabled = false, state_stale = false
    -> sit9531x_dpll_output_pin_state_on_dpll_get() reports DISCONNECTED

Then a CONNECTED request arrives:

sit9531x_dpll_output_pin_state_on_dpll_set()
  sit9531x_output_state_refresh()
    enabled = !muted = true    (pads not forced to Hi-Z)
  enabled == enable -> return 0

The request succeeds without touching hardware. Every later GET then
reports CONNECTED for an output that no PLL drives.

The same flip can also happen whenever sit9531x_output_state_refresh()
runs after state_stale is set. frequency_set rejects this same output with
-ENODEV because it is unrouted.

Should sit9531x_output_state_refresh() and the enable/disable read-back
take out->routed into account, so both paths agree on what enabled means?

[ ... ]

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -3218,20 +3425,33 @@ static void sit9531x_dpll_pins_unregister(struct sit9531x_dpll *sitdpll)
>  	}
>  }
>  
> -/* Check if the pin class has a state callback, which the DPLL core requires */
> +/*
> + * An output is registered when routed to this DPLL, whether or not it is
> + * driving.
> + */
>  static bool sit9531x_dpll_pin_is_registrable(struct sit9531x_dpll *sitdpll,
>  					     enum dpll_pin_direction dir,
>  					     u8 index)
>  {
>  	struct sit9531x_dev *sitdev = sitdpll->dev;
>  
> -	if (dir != DPLL_PIN_DIRECTION_INPUT)
> +	if (dir == DPLL_PIN_DIRECTION_INPUT) {
> +		if (index == SIT9531X_MAX_INPUTS)
> +			return true;
> +		if (index == SIT9531X_INTSYNC_PIN_ID)
> +			return false;
> +
> +		return sit9531x_input_pin_is_registrable(sitdev, index);
> +	}
> +
> +	if (index == SIT9531X_INTSYNC_OUT_PIN_ID)
>  		return false;
>  
> -	if (index == SIT9531X_MAX_INPUTS)
> -		return true;
> +	if (index >= sitdev->info->num_outputs)
> +		return false;
>  
> -	return sit9531x_input_pin_is_registrable(sitdev, index);
> +	return sitdev->out[index].pll_idx == sitdpll->id &&
> +	       sitdev->out[index].routed;
>  }
>  
>  static int sit9531x_dpll_pins_register(struct sit9531x_dpll *sitdpll)

[Severity: Medium]
This patch is the first to register output pins. From here on,
sit9531x_dpll_output_pin_frequency_get() runs for every routed output
pin in a DPLL_CMD_PIN_GET dump and in every pin change notification.

dpll_nl_pin_get_dumpit() holds the global dpll_lock across the whole
dump. For each pin, sit9531x_output_freq_get() reads:

- the DIVN bytes from the PLL page
- the XO doubler bit from page 0
- the DIVO bytes from page 3 or 4

The regmap has no cache, and every pin walks those pages again. That
makes about 18 I2C transfers per output pin, including the page
selects.

A SiT95316 has up to 12 routed outputs, so one dump costs a couple of
hundred transfers per chip. All of them run under dpll_lock and
multiop_lock. That stalls netlink requests and notifications for every
other DPLL device in the system, not only this one. It also holds
multiop_lock against this driver's own poll work.

zl3073x had the same problem with dpll_lock and moved its getters to
cached state.

struct sit9531x_out already caches freq, and sit9531x_output_freq_set()
updates it. Could frequency_get return out->freq and only read the
hardware when a stale flag is set? state_on_dpll_get already does this
with state_stale. The flag would be set on resume and after a failed
rate change.

[ ... ]

> @@ -637,6 +660,159 @@ static int sit9531x_prg_retry(struct sit9531x_dev *sitdev)
>  	return sit9531x_prg_commit(sitdev);
>  }
>  
> +/*
> + * Set one Hi-Z pair to @mask/@state from @cur_mask/@cur_state, writing only the
> + * bits that differ. STATE goes first while the override stays on and last when
> + * it goes off, so the pad holds no other value for one I2C transfer.
> + */
> +static int sit9531x_hiz_pair_put(struct sit9531x_dev *sitdev,
> +				 const struct sit9531x_hiz_pair *p, bool mask,
> +				 bool state, bool cur_mask, bool cur_state)
> +{
> +	int rc = 0;
> +
> +	if (mask && state != cur_state)
> +		rc = sit9531x_hiz_set_bit(sitdev, p->state, p->bit, state);
> +	if (!rc && mask != cur_mask)
> +		rc = sit9531x_hiz_set_bit(sitdev, p->mask, p->bit, mask);
> +	if (!rc && !mask && state != cur_state)
> +		rc = sit9531x_hiz_set_bit(sitdev, p->state, p->bit, state);
> +
> +	return rc;
> +}
> +
> +/*
> + * Mute every Hi-Z pair of a slot, or unmute it: put back on each pair the
> + * MASK and STATE bits in @out->hiz_mask and @out->hiz_state. The force
> + * registers are outside the NVM, so no directive is written, as in
> + * Output_Disable_Control_HiZ.py. Caller must hold the debug window open.
> + */
> +static int sit9531x_output_hiz_write(struct sit9531x_dev *sitdev, u8 slot,
> +				     bool mute, const struct sit9531x_out *out)
> +{
> +	u8 mask[SIT9531X_HIZ_PAIRS], state[SIT9531X_HIZ_PAIRS];
> +	struct sit9531x_hiz_pair p[SIT9531X_HIZ_PAIRS];
> +	int i, rc, undo_rc;
> +
> +	sit9531x_output_get_hiz_regs(slot, p);
> +
> +	for (i = 0; i < SIT9531X_HIZ_PAIRS; i++) {

[Severity: Low]
Can a failed mute on a two-pad CMOS output lose the Hi-Z record over
suspend?

Suppose sit9531x_output_disable() fails part way through, and the undo
in sit9531x_output_hiz_write() also fails. One CMOS pad is left forced
and the other is driven.

The read-back in sit9531x_output_forced_hiz() then gives muted = false
and part = true. So out->enabled stays true and out->part_muted is set.
out->hiz_mask and out->hiz_state still hold the configuration's record,
so a later CONNECTED request would put both pads back.

Now suppose the system suspends and resumes without the chip losing
power:

sit9531x_resume()
  sit9531x_out_state_fetch()
    hiz_mask = hiz_state = 0
    sit9531x_output_forced_hiz() -> muted = false
    loop records the leftover forced pad in out->hiz_mask
    part_muted = false
  enabled && out->enabled -> old record not restored

After this, the leftover pad looks like one the configuration forces.
sit9531x_output_forced_hiz() treats it as kept, so part_muted stays
false. A CONNECTED request is then skipped as already in that state.
A mute followed by an unmute writes the pad back to Hi-Z. The pad
stays off until the driver is rebound.

This needs I2C failures on both the write and the undo, so it is
unlikely. Should sit9531x_resume() also keep the old record when the
output was part muted before the suspend?

> +		rc = sit9531x_read_u8(sitdev, p[i].state, &state[i]);
> +		if (rc)
> +			return rc;
> +		rc = sit9531x_read_u8(sitdev, p[i].mask, &mask[i]);
> +		if (rc)
> +			return rc;
> +	}
> +
> +	for (i = 0; i < SIT9531X_HIZ_PAIRS; i++) {
> +		bool cur_mask = mask[i] & BIT(p[i].bit);
> +		bool cur_state = state[i] & BIT(p[i].bit);
> +
> +		/* A mute writes both bits, whatever they hold */
> +		if (mute)
> +			rc = sit9531x_hiz_pair_put(sitdev, &p[i], true, false,
> +						   false, true);
> +		else
> +			rc = sit9531x_hiz_pair_put(sitdev, &p[i],
> +						   out->hiz_mask & BIT(i),
> +						   out->hiz_state & BIT(i),
> +						   cur_mask, cur_state);
> +		if (rc)
> +			break;
> +	}
> +	if (!rc)
> +		return 0;
> +
> +	/* Put back what the pairs held, both bits of each */
> +	for (; i >= 0; i--) {
> +		bool old_mask = mask[i] & BIT(p[i].bit);
> +		bool old_state = state[i] & BIT(p[i].bit);
> +
> +		undo_rc = sit9531x_hiz_pair_put(sitdev, &p[i], old_mask,
> +						old_state, !old_mask,
> +						!old_state);
> +		if (undo_rc)
> +			dev_err(sitdev->dev,
> +				"slot%u: Hi-Z override left part applied (%d)\n",
> +				slot, undo_rc);
> +	}
> +
> +	return rc;
> +}
> +
> +/* Caller must hold sitdev->multiop_lock. */
> +int sit9531x_output_disable(struct sit9531x_dev *sitdev, u8 index)
> +{
> +	const struct sit9531x_chip_info *info = sitdev->info;
> +	int rc, state_rc;
> +	bool muted, part;
> +	u8 slot;
> +
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	if (index >= info->num_outputs)
> +		return -EINVAL;
> +
> +	slot = info->clkout_map[index];
> +	rc = sit9531x_outsys_debug_open(sitdev);
> +	if (rc)
> +		return rc;
> +
> +	rc = sit9531x_output_hiz_write(sitdev, slot, true, &sitdev->out[index]);
> +	sit9531x_outsys_debug_close(sitdev);
> +
> +	/* Read back the Hi-Z state */
> +	state_rc = sit9531x_output_forced_hiz(sitdev, index, &muted, &part);
> +	if (!state_rc) {
> +		sitdev->out[index].enabled = !muted;
> +		sitdev->out[index].part_muted = part;
> +		sitdev->out[index].state_stale = false;
> +	} else {
> +		sitdev->out[index].state_stale = true;
> +		if (!rc)
> +			rc = state_rc;
> +	}
> +
> +	return rc;
> +}
> +
> +/* Caller must hold sitdev->multiop_lock. */
> +int sit9531x_output_enable(struct sit9531x_dev *sitdev, u8 index)
> +{
> +	const struct sit9531x_chip_info *info = sitdev->info;
> +	int rc, state_rc;
> +	bool muted, part;
> +	u8 slot;
> +
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	if (index >= info->num_outputs)
> +		return -EINVAL;
> +
> +	slot = info->clkout_map[index];
> +	rc = sit9531x_outsys_debug_open(sitdev);
> +	if (rc)
> +		return rc;
> +
> +	rc = sit9531x_output_hiz_write(sitdev, slot, false,
> +				       &sitdev->out[index]);
> +	sit9531x_outsys_debug_close(sitdev);
> +
> +	state_rc = sit9531x_output_forced_hiz(sitdev, index, &muted, &part);
> +	if (!state_rc) {
> +		sitdev->out[index].enabled = !muted;
> +		sitdev->out[index].part_muted = part;
> +		sitdev->out[index].state_stale = false;
> +	} else {
> +		sitdev->out[index].state_stale = true;
> +		if (!rc)
> +			rc = state_rc;
> +	}
> +
> +	return rc;
> +}
> +
>  /*
>   * Procedure:
>   *   1. Force PLL into holdover (PLL page reg 0x6F bit 4)

[Severity: Low]
This isn't a bug, but sit9531x_output_disable() and
sit9531x_output_enable() are the same function. They differ only in
the mute argument passed to sit9531x_output_hiz_write().

Both also open-code the Hi-Z read-back that
sit9531x_output_state_refresh() already does: call
sit9531x_output_forced_hiz(), then update enabled, part_muted and
state_stale. The one difference is that these two set state_stale when
the read fails.

The only caller, sit9531x_dpll_output_pin_state_on_dpll_set(), already
holds a bool enable. It branches only to pick one of the two.

Could these be folded into one helper that takes the mute flag? It
could use sit9531x_output_state_refresh() for the read-back and set
state_stale when that fails. Then a change to what the read-back means,
such as taking out->routed into account, would need fixing in one place
instead of three.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
