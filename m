Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999077;
	b=sMW8ozS7h77bYwN99lVkuN9OJTePTCnx1hINcdh1JzGr0Eds09Ut/kElZ6GghevsoBIo
	 Qiu/R9r6G3fOeGJSV8Dxe/18ohoRa+i29zDMDXYYAUvGo3am14X8+nCqwd4+oWwX0I1ah
	 wnl/J+DLUoESbBaR95XYxSKKDdOh0VnFOourCUKc020nFA6me6iwQIVEm5SJi2FzB1xoY
	 vUKNYpQshsr/u99kprQg6aOAHy0bOlE4fv1AwJFrjeSDHZZ8aA/MKaOGgVuAnqzz1yQIX
	 K+AdN23anmzEeetEqTIymN0Ns0jNiUNRPlvvJhZbzKDxIK+/3Y7mBq67yjMVAx2kdsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999077;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=V9i6IjJPBkJuijljFj/fdIwh3pru8AUA/bhW4n0DL7M=;
	b=gsMjRPGv5YgSGO2DtFwegOoU7uO0wMoKkgbW3GV+b/nHOqaWhsq1jo1SHtBMbCvRfVCV
	 Y1ft3Dz6WKmauMv/PLg3rNhBmosFW3yHCH+IZyVMwXUP8hx/dtmEDvjqlM+ivj+kFNs9z
	 18DKZAaJeiSzeKx4Hgo1QSuin/teU8mFbHyX+S7p48dbAaI7Ib/9/lNpL7JwyS8+ScphU
	 mrpw/vKUs36WtQNa6YVH+929xD6M0yTBBSmzN08DtVXN6XF5iPE3wEqHU01GPQ3ENGKbY
	 jgT3hYicCzFxY0yggklnwZ+gVSDBeGwvEgkgTraoVk8BNi9rCxIcqTs4wkbzepAuR1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZJ1HCn0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B0360A260F;
	Wed, 23 Dec 2026 04:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZJ1HCn0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21DE91F000E8;
	Wed, 23 Dec 2026 04:11:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999077;
	bh=V9i6IjJPBkJuijljFj/fdIwh3pru8AUA/bhW4n0DL7M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=YZJ1HCn0cCK46cMIM5TNsVCOv5WLMwGDqHhWy6tdM0YhKlnpKQIh3QW0agUNzzV4L
	 +Yd7ipAAURStmxHJkKGYJMU/M+A9wOjwnaIkDem9o8gl1NOUGXpy2Yf7fLTHhZRlHw
	 ZqHxKeij+PTYkFa+Q0Ek19B0tp5yHoGTrFRN4Ni01/wV0DbV3RkpANNMJkCum6OSDG
	 wwfXYR0KkPMKHmZIaGAw6Nchz15K1RAw9y3141moNchRvMQ/1vGd7z1F9MQbYTmdCS
	 KAiOTQcIWMU3I+87UR6KigtUE7pDj8Q3j8GjfTI4uzjVNJyuk+bkol+zu/Em2IfCRe
	 flQcpLiQgeL7g==
Subject: Re: [PATCH net-next v19 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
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
Date: Wed, 23 Dec 2026 04:11:15 +0000
Message-ID: <179799907565.179043.3078665100776371331@kernel.org>
In-Reply-To: <20261218225925.63198-14-arouhi@sitime.com>
References: <20261218225925.63198-14-arouhi@sitime.com>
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

Critical: 0 · High: 0 · Medium: 4 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This patch registers the INTSYNC destination pin on PLLA/C/D
  and the SYNCOUT source pin on PLLB.
- [Medium] When PLLB's priority table lists INTSYNC, the driver logs a
  warning in sit9531x_dev_state_fetch() ("that slot is not used") and…
- [Medium] This patch filters INTSYNC out of PLLB's prio_mask in
  sit9531x_prio_mask_build(), so every table built from the mask by…
- [Medium] dpll: sit9531x: sit9531x_dpll_intsync_dst_state_on_dpll_set()
  fails on HO error
- [Low] dpll: sit9531x: INTSYNC dst pin capabilities include unregistered
  PLLB

--

dpll: sit9531x: model the inter-PLL sync line as a pair of pins

This commit models the internal inter-PLL sync line (INTSYNC) of the
SiT9531x as a pair of pins. PLLB gets a source pin and the other PLLs get
a destination input pin, and both pins are typed INT_OSCILLATOR. It adds
the enable and disable sequences for the line (page-0 global enable plus
the PLLB EXT page divider) and drops INTSYNC from PLLB's priority mask. It
also extends resume to re-read the line owner, output rates and delays.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 51b3730d625bd..934f2a949d3a9 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -981,6 +981,8 @@ static bool sit9531x_prio_src_live(const struct sit9531x_dev *sitdev, u8 src)
>  {
>  	u8 index = sit9531x_hw_src_input(src);
>  
> +	if (index == SIT9531X_INTSYNC_PIN_ID)
> +		return sit9531x_intsync_driven(sitdev);
>  	if (index >= sitdev->info->num_inputs)
>  		return true;
>  
> @@ -1147,7 +1149,10 @@ static void sit9531x_prio_mask_build(struct sit9531x_dev *sitdev, u8 pll_idx,
>  		src &= SIT9531X_PRIO_NIBBLE_MASK;
>  		chan->prio_srcs[slot] = src;
>  		src_canon = sit9531x_prio_src_canon(sitdev, src);
> -		if (!sit9531x_prio_src_usable(src))
> +		/* INTSYNC in the table of PLLB, which generates it: not used */
> +		if (!sit9531x_prio_src_usable(src) ||
> +		    (pll_idx == SIT9531X_INTSYNC_SRC_PLL &&
> +		     src == SIT9531X_PRIO_SRC_INTSYNC))
>  			continue;
>  
>  		mask |= BIT(src_canon);

[Severity: Medium]
This removes INTSYNC from PLLB's prio_mask. The raw code is still stored
in chan->prio_srcs[] just above. Can that make
sit9531x_prio_activesel_pick() switch PLLB's reference when nobody asked
for it?

sit9531x_prio_table_commit() passes the unfiltered table as old and the
mask-built table as new:

	sel = sit9531x_prio_activesel_pick(sitdev, chan->prio_srcs,
					   srcs, sel, routed, idle);

and the pick does:

	top = sit9531x_prio_top_live(sitdev, srcs);
	if (top != SIT9531X_PRIO_SRC_NONE &&
	    (idle || top != sit9531x_prio_top_live(sitdev, old)))
		return sit9531x_prio_table_code(sitdev, srcs, top);

After the sit9531x_prio_src_live() change above, INTSYNC counts as live
whenever the record shows PLLB driving the line. Suppose PLLB's table lists
INTSYNC above its best live input Y. Then top_live(old) is INTSYNC and
top_live(new) is Y, so the pick latches Y even when idle is false.

The selector only switches on loss of signal, so PLLB may be tracking a
lower live input X. A prio or state request on an unrelated PLLB input
then goes through sit9531x_prio_table_apply()->sit9531x_prio_table_commit()
and moves PLLB from X to Y.

This breaks the behaviour from the earlier commit "dpll: sit9531x: add
support to get and set priority on input pins": while the best live source
stays the same, the PLL is not moved. Before this patch INTSYNC was in
both tables, so the two tops matched and the routed source was kept.

[ ... ]

> @@ -3667,6 +4239,12 @@ static int sit9531x_dev_state_fetch(struct sit9531x_dev *sitdev)
>  		return rc;
>  	}
>  
> +	/* A profile error: the next table write drops the slot */
> +	b_srcs = sitdev->chan[SIT9531X_INTSYNC_SRC_PLL].prio_srcs;
> +	if (sit9531x_prio_table_lists_intsync(b_srcs))
> +		dev_warn(sitdev->dev,
> +			 "PLLB's priority table lists INTSYNC, which PLLB generates; that slot is not used\n");
> +

[Severity: Medium]
The warning and the commit message ("PLLB's table listing INTSYNC is
logged as a profile error; the next write drops it") say the slot is not
used. Is the INTSYNC slot ever actually removed from the table latched in
the part?

sit9531x_prio_mask_build() keeps the raw INTSYNC code in
chan->prio_srcs[]. Only a later successful table write on PLLB drops it.
On a failed write, sit9531x_prio_table_commit() rolls back to (or keeps
pending) a table that still lists INTSYNC:

	memcpy(back, chan->table_pending ? chan->table_back : chan->prio_srcs,
	       sizeof(back));

If INTSYNC is PLLB's only listed source, prio_mask is 0 and
sit9531x_reselect() returns early:

	if (chan->manual_input || !chan->active || !chan->prio_mask ||

PLLB has no destination pin through which a rewrite could be requested, so
the slot stays. Resume re-reads the table through
sit9531x_chan_state_fetch() but neither warns again nor clears the slot.

Meanwhile, sit9531x_dpll_intsync_src_state_on_dpll_set() in dpll.c only
checks table_pending before enabling the line:

	case DPLL_PIN_STATE_CONNECTED:
		if (was_connected)
			break;
		rc = sit9531x_dpll_table_write_pending(sitdev, extack);
		if (rc)
			break;
		...
		rc = sit9531x_intsync_enable(sitdev, sitdpll->id, &owner_kept,
					     &changed);

If the part's selector uses the latched table as written, could PLLB fall
back to INTSYNC once its real references lose signal, and so lock to its
own output?

sit9531x_intsync_driven() also loops over every PLL, PLLB included:

	for (pll = 0; pll < SIT9531X_NUM_PLLS; pll++) {
		chan = sit9531x_chan_state_get(sitdev, pll);
		if (chan->routed_ref == SIT9531X_INTSYNC_PIN_ID &&
		    chan->locked && !chan->ho_freeze &&
		    !chan->stale && !chan->intsync_dropped)
			return true;
	}

A PLLB lock to INTSYNC would then count as the line being driven, so the
record would keep itself alive.

Should the slot be cleared from PLLB's latched table before the line is
enabled?

[ ... ]

> @@ -4608,14 +5206,16 @@ static bool sit9531x_dpll_pin_is_registrable(struct sit9531x_dpll *sitdpll,
>  		if (index == SIT9531X_MAX_INPUTS)
>  			return sitdev->ocxo_feed[sitdpll->id] !=
>  			       SIT9531X_OCXO_NONE;
> +		/* PLLB generates the line */
>  		if (index == SIT9531X_INTSYNC_PIN_ID)
> -			return false;
> +			return sitdpll->id != SIT9531X_INTSYNC_SRC_PLL;
>  
>  		return sit9531x_input_pin_is_registrable(sitdev, index);
>  	}
>  
> +	/* As any output, only on the PLL that drives it */
>  	if (index == SIT9531X_INTSYNC_OUT_PIN_ID)
> -		return false;
> +		return sitdpll->id == SIT9531X_INTSYNC_SRC_PLL;
>  
>  	if (index >= sitdev->info->num_outputs)
>  		return false;

[Severity: Low]
The INTSYNC destination pin is now registered only on PLLA, PLLC and
PLLD. sit9531x_pin_props_get() in prop.c takes its capabilities from
sit9531x_prop_input_caps(). That helper loops over all four PLLs,
PLLB included. It returns PRIORITY_CAN_CHANGE | STATE_CAN_CHANGE as
soon as any of them is on automatic input select.

Take a profile where PLLB is on automatic select and PLLA, PLLC and
PLLD are all on manual select. The pin advertises both capabilities.
Yet sit9531x_dpll_pin_ops_get() gives it
sit9531x_dpll_intsync_dst_pin_manual_ops on every DPLL it is
registered with. Those ops have no prio_get, and they refuse state
and priority requests with -EOPNOTSUPP.

Nothing breaks, since such a request fails cleanly. But the
capabilities are uAPI, and here they tell userspace the pin can be
changed when it cannot.

Could the capability computation for the destination pin skip
SIT9531X_INTSYNC_SRC_PLL, the way sit9531x_dpll_pin_is_registrable()
now does?

[Severity: Medium]
With these changes the INTSYNC destination pin on PLLA, PLLC and PLLD and
the SYNCOUT source pin on PLLB are now visible to userspace. Both get
DPLL_PIN_TYPE_INT_OSCILLATOR from sit9531x_pin_props_get() in prop.c:

	if (sync_in) {
		/*
		 * INTSYNC destination: a reference the PLL can lock to. No pin
		 * type names an inter-PLL line; int-oscillator, a clock made
		 * inside the device, is the nearest.
		 */
		props->dpll_props.type = DPLL_PIN_TYPE_INT_OSCILLATOR;

The dpll uAPI spec defines int-oscillator as "device internal oscillator".
The commit message gives it a different meaning:

    Both are INT_OSCILLATOR, the uAPI type for a clock made inside the
    device other than an NCO.

Is int-oscillator the right type for a line driven from PLLB's output?

The XO pin on the same PLLs is also DPLL_PIN_TYPE_INT_OSCILLATOR. So
PLLA, PLLC and PLLD each now show two int-oscillator input pins, and only
the label tells them apart. Userspace that finds the internal oscillator
by type and makes it selectable could add INTSYNC to the table instead.
The PLL would then track PLLB.

Nothing in the uAPI links SYNCOUT on PLLB to INTSYNC on the other PLLs
either. The core keeps ops per registration and direction_get takes the
dpll, so one shared pin with a per-DPLL direction looks possible, and so
does a new pin type. Were these options considered? Pin type and layout
become uAPI once released.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c
> @@ -733,6 +762,320 @@ static const struct dpll_pin_ops sit9531x_dpll_input_pin_norate_manual_ops = {
>  	.phase_offset_get	= sit9531x_dpll_input_pin_phase_offset_get,
>  };
>  
> +/*
> + * INTSYNC is the inter-PLL sync line: PLLB, the only PLL that generates it,
> + * registers a source pin to drive it, and the other PLLs a destination pin to
> + * lock to it.
> + */
> +
> +static int
> +sit9531x_dpll_output_pin_direction_get(const struct dpll_pin *pin,
> +				       void *pin_priv,
> +				       const struct dpll_device *dpll,
> +				       void *dpll_priv,
> +				       enum dpll_pin_direction *direction,
> +				       struct netlink_ext_ack *extack);
> +
> +/* Caller must hold sitdev->multiop_lock. */
> +static bool
> +sit9531x_dpll_intsync_src_connected(const struct sit9531x_dev *sitdev,
> +				    const struct sit9531x_dpll *sitdpll)
> +{
> +	return sitdev->intsync_src == sitdpll->id && !sitdev->intsync_partial;
> +}
> +
> +/* Caller must hold sitdev->multiop_lock. */
> +static int sit9531x_dpll_intsync_refresh(struct sit9531x_dev *sitdev,
> +					 struct netlink_ext_ack *extack)
> +{
> +	int rc;
> +
> +	rc = sit9531x_intsync_refresh(sitdev);
> +	if (rc)
> +		NL_SET_ERR_MSG(extack, "INTSYNC source could not be read back");
> +
> +	return rc;
> +}
> +
> +/*
> + * The INTSYNC getters report the source record as it is: the poll re-reads a
> + * stale record and notifies a change, so no bus access runs under dpll_lock.
> + */
> +static int
> +sit9531x_dpll_intsync_src_state_on_dpll_get(const struct dpll_pin *pin,
> +					    void *pin_priv,
> +					    const struct dpll_device *dpll,
> +					    void *dpll_priv,
> +					    enum dpll_pin_state *state,
> +					    struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	if (sit9531x_dpll_intsync_src_connected(sitdev, sitdpll))
> +		*state = DPLL_PIN_STATE_CONNECTED;
> +	else
> +		*state = DPLL_PIN_STATE_DISCONNECTED;
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	return 0;
> +}
> +
> +/* A page-0 update would latch a table that waits for its write-back */
> +static int sit9531x_dpll_table_write_pending(struct sit9531x_dev *sitdev,
> +					     struct netlink_ext_ack *extack)
> +{
> +	u8 i;
> +
> +	for (i = 0; i < SIT9531X_NUM_PLLS; i++) {
> +		if (!sit9531x_chan_state_get(sitdev, i)->table_pending)
> +			continue;
> +		NL_SET_ERR_MSG(extack,
> +			       "A priority table write is pending; try again");
> +		return -EBUSY;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Driving the line is an explicit routing, not a selection candidate, so
> + * SELECTABLE is refused.
> + */
> +static int
> +sit9531x_dpll_intsync_src_state_on_dpll_set(const struct dpll_pin *pin,
> +					    void *pin_priv,
> +					    const struct dpll_device *dpll,
> +					    void *dpll_priv,
> +					    enum dpll_pin_state state,
> +					    struct netlink_ext_ack *extack)
> +{
> +	bool was_connected, moved, owner_kept = false;
> +	struct sit9531x_dpll_pin *dpin = pin_priv;
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +	int rc = 0, detect_rc = 0;
> +	bool changed = false;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +
> +	rc = sit9531x_dpll_intsync_refresh(sitdev, extack);
> +	if (rc) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		return rc;
> +	}
> +	was_connected = sit9531x_dpll_intsync_src_connected(sitdev, sitdpll);
> +
> +	switch (state) {
> +	case DPLL_PIN_STATE_CONNECTED:
> +		if (was_connected)
> +			break;
> +		rc = sit9531x_dpll_table_write_pending(sitdev, extack);
> +		if (rc)
> +			break;
> +		/*
> +		 * A failed rollback leaves PLLB with part of the pattern, as a
> +		 * failed disable does: both are recorded as a partial source.
> +		 */
> +		rc = sit9531x_intsync_enable(sitdev, sitdpll->id, &owner_kept,
> +					     &changed);
> +		break;
> +	case DPLL_PIN_STATE_DISCONNECTED:
> +		if (sitdev->intsync_src != sitdpll->id)
> +			break;
> +		rc = sit9531x_dpll_table_write_pending(sitdev, extack);
> +		if (rc)
> +			break;
> +		rc = sit9531x_intsync_disable(sitdev, sitdpll->id,
> +					      &owner_kept, &changed);
> +		break;
> +	default:
> +		NL_SET_ERR_MSG(extack,
> +			       "A PLL drives INTSYNC or not; use connected or disconnected");
> +		rc = -EINVAL;
> +		break;
> +	}
> +
> +	if (changed && !rc) {
> +		sitdev->intsync_src = state == DPLL_PIN_STATE_CONNECTED ?
> +				      sitdpll->id : -1;
> +		sitdev->intsync_partial = false;
> +	}
> +
> +	/* A disconnect reads back through the partial record */
> +	if (changed)
> +		detect_rc = state == DPLL_PIN_STATE_DISCONNECTED ?
> +			    sit9531x_intsync_readback(sitdev) :
> +			    sit9531x_intsync_src_detect(sitdev);
> +	if (changed && rc) {
> +		if (owner_kept ||
> +		    (state == DPLL_PIN_STATE_CONNECTED &&
> +		     (detect_rc || sitdev->intsync_src == sitdpll->id))) {
> +			sitdev->intsync_src = sitdpll->id;
> +			sitdev->intsync_partial = true;
> +		} else if (detect_rc) {
> +			sitdev->intsync_stale = true;
> +		}
> +	}
> +	if (detect_rc)
> +		dev_warn(sitdev->dev,
> +			 "INTSYNC source cache not refreshed: %d\n",
> +			 detect_rc);
> +
> +	/* The core notifies only a request that succeeded */
> +	moved = sit9531x_dpll_intsync_src_connected(sitdev, sitdpll) !=
> +		was_connected;
> +
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	if (rc) {
> +		struct dpll_pin *dpll_pin;
> +
> +		if (rc != -EBUSY && rc != -EINVAL && rc != -EOPNOTSUPP)
> +			NL_SET_ERR_MSG(extack,
> +				       "Failed to set INTSYNC source state");
> +		/*
> +		 * Runs under the core's lock, as __dpll_pin_change_ntf()
> +		 * requires.
> +		 */
> +		dpll_pin = READ_ONCE(dpin->dpll_pin);
> +		if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {
> +			mutex_lock(&sitdev->multiop_lock);
> +			sitdev->intsync_ntf_pending = true;
> +			mutex_unlock(&sitdev->multiop_lock);
> +		}
> +	}
> +
> +	return rc;
> +}
> +
> +static const struct dpll_pin_ops sit9531x_dpll_intsync_src_pin_ops = {
> +	.direction_get		= sit9531x_dpll_output_pin_direction_get,
> +	.state_on_dpll_get	= sit9531x_dpll_intsync_src_state_on_dpll_get,
> +	.state_on_dpll_set	= sit9531x_dpll_intsync_src_state_on_dpll_set,
> +};
> +
> +static int
> +sit9531x_dpll_intsync_dst_state_on_dpll_get(const struct dpll_pin *pin,
> +					    void *pin_priv,
> +					    const struct dpll_device *dpll,
> +					    void *dpll_priv,
> +					    enum dpll_pin_state *state,
> +					    struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	sit9531x_dpll_selection_state_get(sitdev, sitdpll,
> +					  SIT9531X_INTSYNC_PIN_ID, state);
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	return 0;
> +}
> +
> +/* INTSYNC is an internal line; only the per-PLL priority table is touched. */
> +static int
> +sit9531x_dpll_intsync_dst_state_on_dpll_set(const struct dpll_pin *pin,
> +					    void *pin_priv,
> +					    const struct dpll_device *dpll,
> +					    void *dpll_priv,
> +					    enum dpll_pin_state state,
> +					    struct netlink_ext_ack *extack)
> +{
> +	u8 hw_src = sit9531x_input_hw_src(SIT9531X_INTSYNC_PIN_ID);
> +	struct sit9531x_dpll_pin *dpin = pin_priv;
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +	int rc;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +
> +	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		return sit9531x_dpll_manual_select_refuse(extack);
> +	}
> +	rc = sit9531x_dpll_intsync_refresh(sitdev, extack);
> +	if (rc) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		return rc;
> +	}
> +	switch (state) {
> +	case DPLL_PIN_STATE_DISCONNECTED:
> +		rc = sit9531x_input_prio_remove(sitdev, sitdpll->id, hw_src);
> +		break;
> +	case DPLL_PIN_STATE_CONNECTED:
> +		NL_SET_ERR_MSG(extack,
> +			       "Device selects its reference by priority; use selectable");
> +		rc = -EOPNOTSUPP;
> +		break;
> +	case DPLL_PIN_STATE_SELECTABLE:
> +		rc = sit9531x_input_prio_add(sitdev, sitdpll->id, hw_src);
> +		break;
> +	default:
> +		rc = -EINVAL;
> +		break;
> +	}
> +
> +	/* As for an input pin: the core notifies this request */
> +	if (!rc)
> +		sit9531x_dpll_pin_baseline(dpin);
> +
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	if (rc == -ENOSPC)
> +		NL_SET_ERR_MSG(extack,
> +			       "Priority table is full of unique sources on this PLL");
> +	else if (rc && rc != -EINVAL && rc != -EOPNOTSUPP)
> +		NL_SET_ERR_MSG(extack, "Failed to set INTSYNC input state");
> +
> +	return rc;
> +}
> +
> +static int
> +sit9531x_dpll_intsync_dst_operstate_on_dpll_get(const struct dpll_pin *pin,
> +						void *pin_priv,
> +						const struct dpll_device *dpll,
> +						void *dpll_priv,
> +						enum dpll_pin_operstate *state,
> +						struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	sit9531x_dpll_selection_operstate_get(sitdev, sitdpll,
> +					      SIT9531X_INTSYNC_PIN_ID,
> +					      state);
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	return 0;
> +}
> +
> +/*
> + * The destination pin id SIT9531X_INTSYNC_PIN_ID is one past the end of ref[];
> + * do not add ops that index ref[id].
> + */
> +static const struct dpll_pin_ops sit9531x_dpll_intsync_dst_pin_ops = {
> +	.direction_get		= sit9531x_dpll_input_pin_direction_get,
> +	.state_on_dpll_get	= sit9531x_dpll_intsync_dst_state_on_dpll_get,
> +	.state_on_dpll_set	= sit9531x_dpll_intsync_dst_state_on_dpll_set,
> +	.operstate_on_dpll_get	=
> +		sit9531x_dpll_intsync_dst_operstate_on_dpll_get,
> +	.prio_get		= sit9531x_dpll_input_pin_prio_get,
> +	.prio_set		= sit9531x_dpll_input_pin_prio_set,
> +};
> +
> +static const struct dpll_pin_ops sit9531x_dpll_intsync_dst_pin_manual_ops = {
> +	.direction_get		= sit9531x_dpll_input_pin_direction_get,
> +	.state_on_dpll_get	= sit9531x_dpll_intsync_dst_state_on_dpll_get,
> +	.state_on_dpll_set	= sit9531x_dpll_manual_pin_state_on_dpll_set,
> +	.prio_set		= sit9531x_dpll_manual_pin_prio_set,
> +	.operstate_on_dpll_get	=
> +		sit9531x_dpll_intsync_dst_operstate_on_dpll_get,
> +};
> +
>  /*
>   * The XO is the OCXO source of the PLL's table and reads as any input does;
>   * its priority is the one the table sorts that source by. It has no setter.

[Severity: Medium]
Suppose the table write and latch succeed, but the forced-holdover
release fails. By then sit9531x_prio_table_commit() has already rebuilt
chan->prio_mask and chan->prio_srcs from the new table. It sets
chan->ho_release_pending for the poll and still returns ho_rc. Does
this setter then report a failure for a change that already took
effect?

The input pin setter, sit9531x_dpll_input_pin_state_on_dpll_set(),
handles this partial success, and so does sit9531x_input_prio_set():

		rc = sit9531x_input_prio_remove(sitdev, sitdpll->id, hw_src);
		if (rc && sit9531x_input_prio_present(sitdev, sitdpll->id,
						      hw_src))
			break;
		/* The table took; the poll retries a failed holdover release */
		rc = 0;

Here the return of sit9531x_input_prio_remove() or
sit9531x_input_prio_add() goes straight out, which has three effects:

- sit9531x_dpll_pin_baseline() is skipped.
- extack says "Failed to set INTSYNC input state".
- dpll_pin_state_set() in the core returns the error without calling
  __dpll_pin_change_ntf().

Userspace is told the request failed, yet the part's table and the
driver's cache already have the new INTSYNC state on that PLL. The
poll later sees the stale baseline differ and notifies, but the
request itself was reported as failed.

Should this use the same sit9531x_input_prio_present() check as the
input pin setter? The request would then be reported as done, and the
poll would retry the holdover release.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
