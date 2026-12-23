Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999071;
	b=Q68jcoZ9XXKe+COE/VlAPdXgZpBAYzV6pevsCtKDWiNI5g9u9uaJUDyv1M0s0ouJs+2l
	 uRMuQs3AzqhgXdaWKEdL4iM9G2m587+du5JhRVAOGQ5tISyqvl4XV1PNU58QxMPUvrMET
	 kHkdu2IxAsX0FczTGKZJmM8pkSA1HLTbZWl5KI8z4dcgG8qM05HGdHkEBzTPAff9KylPy
	 TBlGU+F0q/trjDbulx9gUevHamfc1bY8gMAl3gfHgMCHWjHGRn+NRogviUO7uPez1jX3r
	 LnUdaONfEatPz43XBnpFnj4oTwK7CLUNzrvg8HX8CEnUquo9PwkzphgXG4pm4vLXyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999071;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4DIFNslKu5oHM7LDzjDagsMxItWe1XSle6ouefnpHUs=;
	b=YesizVizlJT/BaE/3xCkCDi6hGMk939dpGYax9REC+3fgpLiblCFwWkZ3FNcpA5PbQ8X
	 xjwYS7iD58omN9ah3mpoYggrKhIzmlA/E7p1gI2JEhnwy6EjxGDbdlrRum+3Q93u/GDgm
	 KMBR0E/QFIM/E545itOPwvH4kybLTMZklKRdsGBfLHmWWuyGjxXuAa3N5tB3lz84RbnHg
	 5uMUXmpBau8CoDJ9H/0t5kjfK2y6SYQlvy8SM1LxqFvP6IXtTvI/tOGvcOuUxRjqvxsq4
	 VX7gAYZ3GVbRYEbavf0+Xh7JIwMwmY9W9SC2RJC16Trv/hssYLfm7Ux5+czNqXVw+kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK4825yV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C85606A692;
	Wed, 23 Dec 2026 04:11:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OK4825yV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E5641F00AE7;
	Wed, 23 Dec 2026 04:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999071;
	bh=4DIFNslKu5oHM7LDzjDagsMxItWe1XSle6ouefnpHUs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=OK4825yVlJohJz6p+Y53rSMmWsPNAdDAj7KdCaVnb3FJuENfJHzi2pRbtZrgw/XKo
	 z9A4V5jCKeLZTyqi4jZ06Kx/kWPJqMPhVwNpwjJXgIYcoo4uhUbpnwTjCs7jyo8Oe2
	 HNsNvkIu5WpogrPtseML2ur/fCoembLyPgFB7IVLakuo+ZeigWy58XpCXtYBPegS78
	 IOK3QVzVehf+xVArD24d5iyYAOjC6fRy8lCObdq6QhDs1RHI+3iZcSMITx7Ma/gsAO
	 /J2dooN/mu0MJi/MbEaqPufuGnbWN3C9alq2JeBj5IiPnxDlgnSoiyBN0fJk7KI5U5
	 k0+6j+qMPGHMg==
Subject: Re: [PATCH net-next v19 10/13] dpll: sit9531x: implement output pin
 state on a DPLL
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
Date: Wed, 23 Dec 2026 04:11:09 +0000
Message-ID: <179799906976.179043.4087790362836317116@kernel.org>
In-Reply-To: <20261218225925.63198-11-arouhi@sitime.com>
References: <20261218225925.63198-11-arouhi@sitime.com>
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

- [Medium] An output whose routing moves to a different PLL over suspend
  is reported CONNECTED on a DPLL that no longer drives it, and its…
- [Low] The @hiz_mask kernel-doc in core.h does not match
  sit9531x_resume().
- [Low] sit9531x_prg_enter() now cleans up a failed PRG_CMD_STATE write
  by calling sit9531x_prg_relock(), which replaces the removed…
- [Low] Hi-Z forces that the existing configuration placed on an output's
  pairs are lost across an unbind/rebind if the driver muted the output.
- [Low] dpll: sit9531x: late was_enabled read drops error-path state
  notification

--

dpll: sit9531x: implement output pin state on a DPLL

This patch adds state_on_dpll_get/set callbacks for output pins. An output
is CONNECTED while it drives and DISCONNECTED while muted through the Page
3 Hi-Z force registers or routed to no PLL. Output pins are now registered
on the DPLL they are routed to, and a failed PRG_CMD entry now leaves
through the same exit path as normal programming.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 47983962b33d2..679a55138c87e 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -649,30 +691,21 @@ static int sit9531x_prg_commit(struct sit9531x_dev *sitdev)
>  }
>  
>  /*
> - * Unlock the Page 3 debug registers and enter PRG_CMD; output-system writes
> - * take effect only in this state.
> + * Open the Page 3 debug window and enter PRG_CMD; the output divider takes
> + * effect only in this state.
>   */
>  static int sit9531x_prg_enter(struct sit9531x_dev *sitdev)
>  {

[ ... ]

>  	rc = sit9531x_write_u8(sitdev, SIT9531X_REG_PRG_DIR_GEN,
>  			       SIT9531X_PRG_CMD_STATE);
>  	if (rc) {
> -		sit9531x_prg_abort(sitdev);
> +		sit9531x_prg_relock(sitdev);
>  		return rc;
>  	}

[Severity: Low]
This isn't a bug, but the failed-entry path now goes through
sit9531x_prg_relock(). That function's header says "Leave PRG_CMD", and
it logs this when the loop lock fails:

sit9531x_prg_relock() {
    ...
	if (rc)
		dev_err(sitdev->dev,
			"output loops left unlocked after programming: %d\n",
			rc);
    ...
}

On this path the PRG_CMD_STATE write failed and nothing was programmed.
The removed sit9531x_prg_abort() logged "after a failed entry" instead.

Could the message or the comment be changed so the log doesn't suggest
that programming took place?

[ ... ]

> @@ -2373,11 +2522,44 @@ static int sit9531x_out_state_fetch(struct sit9531x_dev *sitdev, u8 index)
>  	if (rc)
>  		return rc;
>  
> +	out->hiz_mask = 0;
> +	out->hiz_state = 0;
>  	rc = sit9531x_output_forced_hiz(sitdev, index, &muted, &part);
>  	if (rc)
>  		return rc;
>  
> -	sitdev->out[index].part_muted = part;
> +	sit9531x_output_get_hiz_regs(slot, p);
> +	for (i = 0; i < SIT9531X_HIZ_PAIRS; i++) {

[Severity: Low]
Is was_enabled sampled too late here?

The skip check above calls sit9531x_output_state_refresh() first. When
that read succeeds, it overwrites sitdev->out[dpin->id].enabled with the
live pad state and clears state_stale. So was_enabled holds the
refreshed value, not the state userspace last saw.

Take an output whose cached state is stale and DISCONNECTED. That can
happen after sit9531x_out_state_fetch() fails in sit9531x_resume() while
a power loss brought the output back up driving. On that path
state_stale is set but ntf_pending is not. A DISCONNECTED request then
runs as follows:

sit9531x_output_state_refresh()
    succeeds: enabled goes false -> true, state_stale cleared
was_enabled = true
sit9531x_output_mute_set()
    fails, e.g. in sit9531x_outsys_debug_open(), or the Hi-Z
    write rolls back and the readback finds the output driving
changed = (true != true) || false, which is false

The request returns an error, so dpll_pin_state_set() does not notify.
Because changed is false, this callback does not call
__dpll_pin_change_ntf() and does not set ntf_pending either.
sit9531x_dpll_output_ntf_pending() only acts on ntf_pending, so the poll
does not catch it.

Userspace keeps reporting DISCONNECTED while the output drives, until
some other change notifies the pin.

Would taking was_enabled before the refresh fix this? Then a transition
the refresh discovers would still be notified when the mute fails.

[ ... ]

> +	}
> +	all_forced = muted && forced == GENMASK(SIT9531X_HIZ_PAIRS - 1, 0);
> +
> +	/*
> +	 * Record what an unmute puts back on each Hi-Z pair: the bits found
> +	 * here. A muted output with every pair forced, as a mute leaves it,
> +	 * records no force; a muted one keeps the forces of pairs its mute is
> +	 * not read from. The pad forced on a part-muted output is kept.
> +	 */
> +	for (i = 0; i < SIT9531X_HIZ_PAIRS; i++) {
> +		if (state_val[i] & BIT(p[i].bit))
> +			out->hiz_state |= BIT(i);
> +		else if (all_forced ||
> +			 (muted && sit9531x_hiz_pair_used(out, i)))
> +			continue;
> +		if (mask_val[i] & BIT(p[i].bit))
> +			out->hiz_mask |= BIT(i);
> +	}

[Severity: Low]
Can the loaded configuration's own Hi-Z forces be lost if the driver
mutes an output and is then unbound and rebound?

The sequence would be:

sit9531x_output_hiz_write(mute=true)
    forces all three pairs (MASK=1, STATE=0); the configuration's forces
    are now kept only in out->hiz_mask/hiz_state
sit9531x_dev_stop()
    neither unmutes nor writes the record back
rebind -> sit9531x_out_state_fetch()
    all_forced is true, so no MASK bit is recorded for any pair
state_on_dpll_set(CONNECTED) -> sit9531x_output_hiz_write(mute=false)
    writes hiz_mask=0 and releases every pair

Within one binding, sit9531x_output_forced_hiz() keeps such a pad forced
through keep, and the unmute writes the recorded forces back. After a
rebind, a pad the configuration held tri-stated is driven instead, for
example the second pad of a dual-pad CMOS output.

The commit message describes this ("A rebind takes an output with every
pair forced as the driver's mute, so an unmute drives every pad").
sit9531x_dev_stop() still holds the record at that point. Could it write
the record back, so the rebind doesn't have to treat every forced pair as
the driver's mute?

[ ... ]

> @@ -4119,13 +4321,27 @@ static int sit9531x_resume(struct device *dev)
>  		 */
>  		out->freq_stale = true;
>  		rc = sit9531x_out_state_fetch(sitdev, i);
> -		if (rc)
> +		/*
> +		 * Muted and part-muted outputs keep the record taken before.
> +		 * A mute a power loss undid is not written again: the outputs
> +		 * run as the loaded configuration sets them.
> +		 */
> +		if (rc || part ||
> +		    (routed && !enabled && out->routed && !out->enabled)) {
> +			out->hiz_mask = hiz_mask;
> +			out->hiz_state = hiz_state;
> +			/* Read the mute again against the restored record */
> +			out->state_stale = true;
> +		}

[Severity: Low]
This isn't a bug, but this condition doesn't match the new @hiz_mask
kernel-doc in core.h. The doc says the old record is kept for an output
"muted before it and not driven after it".

The code also requires out->routed after resume. The driver itself counts
an unrouted output as not driven, in sit9531x_output_state_refresh():

	/* An output no PLL drives is not driven, whatever its pads */
	sitdev->out[out_idx].enabled = sitdev->out[out_idx].routed && !muted;

An output that was muted before suspend and comes back unrouted fits the
documented rule. It still gets the fresh record from
sit9531x_out_state_fetch() rather than the old one.

Should the doc or the condition be changed so the two agree?

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index fd7fce94d5e59..f2e0f7f54c6a4 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -760,8 +770,121 @@ sit9531x_dpll_output_pin_frequency_set(const struct dpll_pin *pin,

[ ... ]

> +/*
> + * DISCONNECTED while the output is forced to Hi-Z, by a mute request or by the
> + * loaded profile, or routed to no PLL.
> + */
> +static int
> +sit9531x_dpll_output_pin_state_on_dpll_get(const struct dpll_pin *pin,
> +					   void *pin_priv,
> +					   const struct dpll_device *dpll,
> +					   void *dpll_priv,
> +					   enum dpll_pin_state *state,
> +					   struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll_pin *dpin = pin_priv;
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +	const struct sit9531x_out *out;
> +

[ ... ]

> +	mutex_lock(&sitdev->multiop_lock);
> +	out = sit9531x_out_state_get(sitdev, dpin->id);
> +	if (out->state_stale)
> +		sit9531x_output_state_refresh(sitdev, dpin->id);
> +	*state = out->enabled ? DPLL_PIN_STATE_CONNECTED
> +			      : DPLL_PIN_STATE_DISCONNECTED;

[Severity: Medium]
What does this report when a suspend moves the output's routing to a
different PLL?

sit9531x_dpll_pin_is_registrable() registers the pin only on the DPLL
where out->pll_idx == sitdpll->id. When routing changes,
sit9531x_resume() leaves the pin on that DPLL ("its pin stays on the DPLL
it was registered on").

After resume, sit9531x_output_state_refresh() computes enabled as
routed && !muted, without checking which PLL the output is routed to.
This callback also never compares sitdpll->id with out->pll_idx.

So this reports CONNECTED on the old parent DPLL while another PLL drives
the output, doesn't it?

sit9531x_dpll_output_pin_state_on_dpll_set() has the same gap. Its
-ENODEV check covers only an unrouted output. A CONNECTED or DISCONNECTED
request through the old parent would therefore mute or unmute an output
that DPLL no longer drives.

Should an output routed to another PLL be handled like an unrouted one,
reported DISCONNECTED with CONNECTED refused?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
