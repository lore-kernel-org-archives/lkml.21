Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999067;
	b=3LOteLfMeRccXxAU4P3xP3y01h6DjidX9kTgm8bbFnEnPv1YRg9B7yBrt+xKLEgHVzBN
	 n/kG1lFPVLbyJ0qBQpgsG8R3IXXv3/QeaY4CawiHq8qUBj8Vb4evWv9NMEI+7/+Xj3/ul
	 uHAN4z9Etr40HTMeUsvPdqXldSRA3XWaqljeP0dzqilAqR2GSHOyDYkr/NxqTiDa/yPIz
	 gQkuO0bvovBRXTvsTNH2rxIazm/G3eQRwY8mvKptGchtQAc9Gii00ll56vDVyk55ZVNVl
	 VGcJmh5tVy2YdraIaN2/O2707BmN4dHboVpAN92hK1Rx0164D1uFJR7Sghlz9jVw2CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999067;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IbeEf7Q8ixABzY0VYOlpZ98w4qEw3CM9SFc3d10JLBs=;
	b=12AFABcENKJ/dK51krwBO/Uiy17Ozk/kvd5PJKUrLSByAbIrrsu0m6udgR+P7A5M4UVD
	 Ifbu6vl8LASWQ9LLSCFV1awJYuIgMFKvdhIMGVfVvJKYx0ztbdElnhn8y9eIVGd/9IRhW
	 iApMFgT8n/ukV/s46u9Od+JW9nR11oeHGT+NqRxWXR5oIN6mgEw3Th2CSBXKER8PbtFYz
	 gnY7a/8uOkrIh0EpAC7oT6cr32TH1GczVl3LEJTR5jSCbOjNNxrY4SxYAo1bTT3pXc/eG
	 fqdZ1C+O4OUhdN4fc821nU/ibii0hDyf9uNmE91VnwB2DapTZ13QfUS8s4gzTnv04PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0DgPnin;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9136C606A33E;
	Wed, 23 Dec 2026 04:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0DgPnin
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D7741F00ACA;
	Wed, 23 Dec 2026 04:11:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999067;
	bh=IbeEf7Q8ixABzY0VYOlpZ98w4qEw3CM9SFc3d10JLBs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A0DgPnin4Tia6YtKphTJ5x8TR7eWd1pH7mMT6spYdZQtZ5KWS8uvsoh8nYTITI9Sw
	 27h3vuNHwbysp1WhzIEP5HjKY95xezZCGrlL6eDtKOtBMC7fX8PnFdFJD10gIH5qZE
	 VrMMyJY/CqJe+F4h+/Txm2OKM8gB92oP10PhUCWgR57YnOW7aKMrs+hQKm7X6+c3hW
	 cxM6bF52yivZTGfEtxQCs2oFHl3S02FrYlSYUwBA8oIwJBvnlPDLTkVvFc4F1vDXh1
	 nh2amlYA9hDqAlj70PFc56lSk3Kuo1M1o/1S2WomSX3F5YX3/+p8rnaysz2MzvlJaE
	 WSgK2rYQrsfqg==
Subject: Re: [PATCH net-next v19 07/13] dpll: sit9531x: implement input pin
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
Date: Wed, 23 Dec 2026 04:11:05 +0000
Message-ID: <179799906563.179043.17618308478601140636@kernel.org>
In-Reply-To: <20261218225925.63198-8-arouhi@sitime.com>
References: <20261218225925.63198-8-arouhi@sitime.com>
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

Thank you for your contribution! Sashiko AI review found 8 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, sit9531x_prio_activesel_pick() chooses the
  CLK_ACTIVESEL value to latch from the nibble's current value (`cur`).
- [Medium] sit9531x_prio_table_commit() takes ownership of a holdover the
  profile forced, and a later request then releases it.
- [Medium] dpll: sit9531x: stale receiver override flags in
  sit9531x_input_enable()
- [Medium] dpll: sit9531x: premature reselect_armed clear and live_top
  init
- [Low] The commit message says a receiver "is off while no PLL may
  select its input and on again once one may".
- [Low] chan->lane_code and lane_known are never invalidated.
- [Low] sit9531x_input_disable() sets ref->off_here = true even when it
  did not change the hardware.
- [Low] dpll: sit9531x: duplicate
  sit9531x_dpll_xo_pin_state_on_dpll_get()

--

dpll: sit9531x: implement input pin state on a DPLL

This commit lets userspace add an input to, or remove it from, a PLL's
priority table through the selectable and disconnected pin states. Each
table rewrite happens under a forced holdover. It also turns off input
receivers that no PLL claims, adds a poll that re-latches PLLs left in
holdover, and reports input operstate from the clock monitors.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 2ff5a927788a1..bbe27afffd62d 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -205,6 +281,99 @@ static void sit9531x_input_get_regs(const struct sit9531x_dev *sitdev,
>  	}
>  }
>  
> +/* Caller must hold sitdev->multiop_lock. */
> +int sit9531x_input_disable(struct sit9531x_dev *sitdev, u8 index)
> +{

[ ... ]

> +	rc = sit9531x_read_u8(sitdev, force_reg, &force);
> +	if (!rc)
> +		rc = sit9531x_read_u8(sitdev, state_reg, &val);
> +	if (rc) {
> +		ref->off_pending = true;
> +		return rc;
> +	}
> +	if (ref->enabled)
> +		ref->forced_on = force & val & BIT(pair);
> +	rc = sit9531x_write_u8(sitdev, state_reg, val & ~BIT(pair));
> +	if (!rc)
> +		rc = sit9531x_write_u8(sitdev, force_reg, force | BIT(pair));
> +
> +	ref->off_force_reg = force_reg;
> +	ref->off_state_reg = state_reg;
> +	ref->enabled = false;
> +	ref->off_pending = rc != 0;
> +	ref->off_here = true;

[Severity: Medium]
Can a failed re-select lose its retry here?

sit9531x_reselect() returns early when sit9531x_prio_table_commit()
fails, before it clears chan->reselect_armed. It seems to expect the
next poll to try again. This block, however, clears reselect_armed,
stall_polls and tracked whenever the latch itself succeeds, even when
rc is already set.

Suppose one of these fails:

- a slot write
- the read of last_old
- sit9531x_input_mon_fetch()
- the write of the register that holds CLK_ACTIVESEL

The rollback restores the old registers, and sit9531x_prio_prg_commit()
then latches them with the old selection. prg_rc is 0, so
reselect_armed is cleared. rc is non-zero, so chan->live_top is not
updated either.

On the next poll sit9531x_reselect() takes the unarmed branch. After a
short dropout, or a stall re-select, the best live source is usually
unchanged. top then equals chan->live_top and the function returns.
The PLL stays in holdover until the stall count runs out: 10 s, or
longer if stall_shift was already raised. It does not retry on the
next 500 ms poll.

Should reselect_armed and stall_polls be cleared only when rc is 0?

Related: chan->live_top starts at 0 from devm_kzalloc(), which is the
IN0P code rather than SIT9531X_PRIO_SRC_NONE, and
sit9531x_reselect_arm() does not set it. When IN0P is the best live
source, the case above can hit the very first re-select after probe.
Should live_top start out as SIT9531X_PRIO_SRC_NONE?

[Severity: Low]
Suppose the loaded profile already forces the receiver off (FORCE set,
STATE clear, so ref->enabled is false). This function then writes back the
same values and still sets ref->off_here = true. Is that intended?

sit9531x_input_off_retry() treats off_here as meaning the driver turned
the receiver off:

    if (ref->pll_mask) {
        /* Only a receiver this driver turned off */
        if (!ref->enabled &&
            (ref->off_here || ref->off_pending))
            sit9531x_input_enable(sitdev, i);

A PLL can later claim the input again, for example through a table
rewritten outside the driver or a manual_any PLL that claims every input.
sit9531x_input_enable() then runs with forced_on false and clears FORCE:

    rc = sit9531x_write_u8(sitdev, force_reg,
                           val & ~BIT(pair));

Could the poll turn on a receiver the profile forced off, with no user
request? Would it be better to set off_here only when ref->enabled was
true on entry?

[ ... ]

> @@ -363,20 +532,534 @@ static u8 sit9531x_prio_slot_get(u8 val, u8 slot)

[ ... ]

> +/* Order the members by configured priority */
> +static void sit9531x_prio_table_build(struct sit9531x_dev *sitdev, u8 pll_idx,
> +				      u16 members, u8 *srcs)
> +{

[ ... ]

> +	/* A source keeps the lane code the table last listed it by. */
> +	for (i = 0; i < SIT9531X_PRIO_MAX_SLOTS; i++) {
> +		if (i >= n)
> +			srcs[i] = SIT9531X_PRIO_SRC_NONE;
> +		else if (chan->lane_known & BIT(order[i]))
> +			srcs[i] = chan->lane_code[order[i]];
> +		else
> +			srcs[i] = order[i];
> +	}
> +}

[Severity: Low]
Can chan->lane_code[] go stale here? sit9531x_prio_mask_build() only sets
lane_code[] and lane_known for listed sources, and nothing clears them:

    if (!first[src_canon]) {
        first[src_canon] = slot + 1;
        chan->lane_code[src_canon] = src;
        chan->lane_known |= BIT(src_canon);
    }

While pair k is differential, a table that lists it by its N-lane code
(7 + k) records lane_code[k] = 7 + k. The pair's sig_mode can change to
single-ended over suspend; sit9531x_resume() only warns "its pins stay as
they were registered". After that, sit9531x_prio_src_canon(7 + k) returns
7 + k, but lane_code[k] still holds 7 + k.

A later selectable request on IN(2k) then goes through
sit9531x_input_prio_add()->sit9531x_prio_table_apply()->
sit9531x_prio_table_build(), which writes the N-lane code. The new
prio_mask has no BIT(k), so the P-lane pin still reads disconnected. Even
so, sit9531x_dpll_input_pin_state_on_dpll_set() returns 0. A retry builds
the same table, matches the memcmp() in sit9531x_prio_table_apply(), and
changes nothing.

Should lane_code[x] be used only while sit9531x_prio_src_canon() of it
still maps back to x?

[ ... ]

> +static u8 sit9531x_prio_activesel_pick(struct sit9531x_dev *sitdev,
> +				       const u8 *old, const u8 *srcs, u8 cur,
> +				       bool idle)
> +{
> +	u8 top, code, i;
> +
> +	top = sit9531x_prio_top_live(sitdev, srcs);
> +	if (top != SIT9531X_PRIO_SRC_NONE &&
> +	    (idle || top != sit9531x_prio_top_live(sitdev, old)))
> +		return sit9531x_prio_table_code(sitdev, srcs, top);
> +
> +	cur = sit9531x_prio_src_canon(sitdev, cur & SIT9531X_PRIO_NIBBLE_MASK);
> +
> +	if (sit9531x_prio_src_usable(cur) &&
> +	    sit9531x_prio_src_live(sitdev, cur)) {
> +		code = sit9531x_prio_table_code(sitdev, srcs, cur);
> +		if (code != SIT9531X_PRIO_SRC_NONE)
> +			return code;
> +	}

[Severity: Medium]
Here cur is the CLK_ACTIVESEL nibble. The comment on
sit9531x_chan_routed_ref_read() in this same patch says "the active
selection does not change on a fallback".

Suppose the device has fallen back from source A to source B. An
unrelated selectable or disconnected request then rewrites the table.
Would this pick re-latch A (if A has signal again) or the top live source,
and move the PLL off B?

chan->routed_ref is available, but sit9531x_prio_table_commit() does not
pass it to the pick:

    sel = sit9531x_prio_activesel_pick(sitdev, chan->prio_srcs,
                                       srcs, sel, idle);

A later patch in the series seems to fix this. There the pick takes a
routed argument and prefers it over cur, and the routed source is sampled
before the forced holdover. Could that change be folded into this patch,
so this commit does not carry the regression on its own?

[ ... ]

> +static int sit9531x_prio_table_commit(struct sit9531x_dev *sitdev, u8 pll_idx,
> +				      const u8 *srcs, bool reselect)
> +{

[ ... ]

> +	/*
> +	 * Treat a forced holdover as set by this driver only when the table is
> +	 * empty, when the driver kept it for an empty table, or when a release
> +	 * is pending; leave any other in place.
> +	 */
> +	rc = sit9531x_read_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_HO_CTRL,
> +				  &val);
> +	if (rc)
> +		return rc;
> +
> +	if (!(val & BIT(SIT9531X_PLL_HO_FORCE_BIT)))
> +		chan->ho_kept = false;
> +	ho_foreign = (val & BIT(SIT9531X_PLL_HO_FORCE_BIT)) &&
> +		     chan->prio_mask && !chan->ho_kept &&
> +		     !chan->ho_release_pending;

[ ... ]

> +release:
> +	/*
> +	 * An empty table keeps the forced holdover; the PLL uses the source in
> +	 * the selection nibble, which still names the old one.
> +	 */
> +	if (!chan->prio_mask && !ho_undo) {
> +		dev_dbg(sitdev->dev,
> +			"PLL%c: no source listed, holdover kept\n",
> +			'A' + pll_idx);
> +		chan->ho_release_pending = false;
> +		chan->ho_kept = true;
> +		goto out;
> +	}
> +
> +	if (ho_foreign) {
> +		dev_dbg(sitdev->dev,
> +			"PLL%c: holdover was forced before the write, left in place\n",
> +			'A' + pll_idx);
> +		goto out;
> +	}

[Severity: Medium]
Does the empty-table branch take ownership of a holdover the profile
forced? Take a PLL whose table lists only IN0 and whose profile sets
HO_CTRL bit 4.

First, IN0 is set to disconnected. FORCE is set, prio_mask is non-zero and
ho_kept is false, so ho_foreign is true. After the empty table is written,
prio_mask is 0. The first test under release: then sets
chan->ho_kept = true before ho_foreign is ever checked.

Next, IN0 is set to selectable. FORCE is still set, so ho_kept stays true.
ho_foreign is now false, because chan->prio_mask is 0 when it is computed.
After the write prio_mask is non-zero again, so the release loop clears
HO_FORCE through sit9531x_update_pll_u8().

So two requests that should cancel out leave the PLL out of the holdover
its profile forced. That seems to contradict "leave any other in place"
above, and the "A holdover the profile forces over a listed table is the
profile's" check in sit9531x_reselect().

Should ho_foreign be tested before the empty-table branch? Alternatively,
should ho_kept be set only when the force was not foreign?

[ ... ]

> @@ -874,43 +1710,313 @@ static int sit9531x_dev_state_fetch(struct sit9531x_dev *sitdev)

[ ... ]

> +static void sit9531x_input_off_retry(struct sit9531x_dev *sitdev)
> +{

[ ... ]

> +		if (ref->pll_mask) {
> +			/* Only a receiver this driver turned off */
> +			if (!ref->enabled &&
> +			    (ref->off_here || ref->off_pending))
> +				sit9531x_input_enable(sitdev, i);
> +			else
> +				ref->off_pending = false;
> +		} else if (ref->off_pending) {
> +			sit9531x_input_disable(sitdev, i);
> +		}
> +	}
> +}

[Severity: Medium]
Can off_here and the saved off_force_reg/off_state_reg outlive the
pair mode they were recorded for?

Say sit9531x_input_disable() turns off IN(2k) while pair k is
differential. off_force_reg and off_state_reg then name the DE
registers, and off_here is set. Over suspend the pair becomes
single-ended. sit9531x_resume() refreshes ref->sig_mode but leaves
off_here, forced_on and the saved registers alone.

If the SE receiver now reads forced off, sit9531x_ref_state_fetch()
reports ref->enabled false from the new mode's registers. When a PLL
claims the input, sit9531x_input_off_retry() or the selectable request
calls sit9531x_input_enable(), which follows off_here back to the old
DE registers. The write lands on the inactive mode and the SE receiver
stays forced off. The function still sets enabled and clears off_here.

The next poll reads enabled false again. With off_here and off_pending
both clear, sit9531x_input_off_retry() never tries again. The input
stays dark while its pin reads selectable.

The stale fields also linger when a claimed receiver already reads
enabled, because the else branch in sit9531x_input_off_retry() only
clears off_pending.

Should off_here, forced_on and the saved registers be dropped once
ref->enabled reads true, or when resume sees the pair mode change? Or
should sit9531x_input_enable() release the force in the registers of
the current mode as well?

A smaller related case: if sit9531x_input_disable() fails on its
register reads, off_pending is set while enabled stays true. A later
selectable request on that pin skips sit9531x_input_enable() and adds
the PLL to pll_mask, but leaves off_pending set. The poll would clear
it. However, if any PLL is stale at removal, sit9531x_input_off_retry()
returns early. sit9531x_dev_stop() then warns that a gate-off was not
applied to a receiver that is in fact claimed. Should the selectable
case clear off_pending once it has claimed the input?

[Severity: Low]
The commit message says:

  A receiver, shared by PLLs and both lanes, is off while no PLL may
  select its input and on again once one may, with the profile's setting.

Does the code match this? Here a receiver is turned off only when
off_pending is set, and only a failed sit9531x_input_disable() sets that.
The only other caller is sit9531x_dpll_input_pin_state_on_dpll_set(): its
disconnected case when ref->pll_mask becomes 0, and its selectable
rollback.

As a result, these receivers are never turned off:

- one that no PLL lists at probe, since sit9531x_dev_state_fetch() only
  rebuilds pll_mask
- one left unclaimed by a table rewritten outside the driver
- one left unclaimed after a PLL changes select mode

Only turning a receiver back on happens without a request. Could the
commit message or the code be changed so that they agree?

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c
> @@ -177,14 +308,165 @@ sit9531x_dpll_input_pin_direction_get(const struct dpll_pin *pin,
>  	return 0;
>  }
>  
> +static int
> +sit9531x_dpll_input_pin_state_on_dpll_get(const struct dpll_pin *pin,
> +					  void *pin_priv,
> +					  const struct dpll_device *dpll,
> +					  void *dpll_priv,
> +					  enum dpll_pin_state *state,
> +					  struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll_pin *dpin = pin_priv;
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	sit9531x_dpll_selection_state_get(sitdev, sitdpll, dpin->id, state);
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	return 0;
> +}
> +
> +/* A PLL on manual input select takes no state or priority request */
> +static int sit9531x_dpll_manual_select_refuse(struct netlink_ext_ack *extack)
> +{
> +	NL_SET_ERR_MSG(extack,
> +		       "PLL on manual input select; the select pins or register choose its input");
> +
> +	return -EOPNOTSUPP;
> +}
> +
> +/*
> + * The input receiver is shared by all DPLLs and is switched off when
> + * ref->pll_mask becomes empty.
> + */
> +static int
> +sit9531x_dpll_input_pin_state_on_dpll_set(const struct dpll_pin *pin,
> +					  void *pin_priv,
> +					  const struct dpll_device *dpll,
> +					  void *dpll_priv,
> +					  enum dpll_pin_state state,
> +					  struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll_pin *dpin = pin_priv;
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +	struct sit9531x_ref *ref = &sitdev->ref[dpin->id];
> +	u8 hw_src = sit9531x_input_hw_src(dpin->id);
> +	u8 pll_bit = BIT(sitdpll->id);
> +	bool enabled_here = false;
> +	int rc;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +
> +	/* Resume can find the PLL on manual select with these callbacks */
> +	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		return sit9531x_dpll_manual_select_refuse(extack);
> +	}
> +	/* Or this lane's pair differential, which its P lane stands for */
> +	if (sit9531x_input_is_n(dpin->id) &&
> +	    ref->sig_mode == SIT9531X_MODE_DE) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		NL_SET_ERR_MSG(extack,
> +			       "Input pair is differential; use its P-lane pin");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	switch (state) {
> +	case DPLL_PIN_STATE_DISCONNECTED:
> +		if (!sit9531x_input_prio_present(sitdev, sitdpll->id, hw_src) &&
> +		    !ref->off_pending) {
> +			rc = 0;
> +			break;
> +		}
> +		rc = sit9531x_input_prio_remove(sitdev, sitdpll->id, hw_src);
> +		if (rc && sit9531x_input_prio_present(sitdev, sitdpll->id,
> +						      hw_src))
> +			break;
> +		/* The table took; the poll retries a failed holdover release */
> +		rc = 0;
> +		ref->pll_mask &= ~pll_bit;
> +		if (!ref->pll_mask) {
> +			int off_rc = sit9531x_input_disable(sitdev, dpin->id);
> +
> +			if (off_rc && !rc)
> +				rc = off_rc;
> +		}
> +		break;
> +	case DPLL_PIN_STATE_CONNECTED:
> +		NL_SET_ERR_MSG(extack,
> +			       "Device selects its reference by priority; use selectable");
> +		rc = -EOPNOTSUPP;
> +		break;
> +	case DPLL_PIN_STATE_SELECTABLE:
> +		/*
> +		 * The receiver can be off even when this PLL already lists the
> +		 * input. One just turned on may show no signal yet at the pick,
> +		 * which takes it as any source without signal.
> +		 */
> +		if (!ref->enabled) {
> +			rc = sit9531x_input_enable(sitdev, dpin->id);
> +			if (rc)
> +				break;
> +			enabled_here = true;
> +		}
> +		rc = sit9531x_input_prio_add(sitdev, sitdpll->id, hw_src);
> +		if (rc && !sit9531x_input_prio_present(sitdev, sitdpll->id,
> +						       hw_src)) {
> +			if (enabled_here && !ref->pll_mask)
> +				sit9531x_input_disable(sitdev, dpin->id);
> +			break;
> +		}
> +		rc = 0;
> +		ref->pll_mask |= pll_bit;
> +		break;
> +	default:
> +		rc = -EINVAL;
> +		break;
> +	}
> +
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	if (rc == -ENOSPC)
> +		NL_SET_ERR_MSG(extack,
> +			       "Priority table is full of unique sources on this PLL");
> +	else if (rc && rc != -EOPNOTSUPP && rc != -EINVAL)
> +		NL_SET_ERR_MSG(extack, "Failed to set input pin state");
> +
> +	return rc;
> +}
> +
>  static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops = {
>  	.direction_get		= sit9531x_dpll_input_pin_direction_get,
> +	.state_on_dpll_get	= sit9531x_dpll_input_pin_state_on_dpll_get,
> +	.state_on_dpll_set	= sit9531x_dpll_input_pin_state_on_dpll_set,
> +	.operstate_on_dpll_get	= sit9531x_dpll_input_pin_operstate_on_dpll_get,
>  };
>  
>  /*
> - * The XO feeds every PLL. With no reference selection until the next patch,
> - * it is the PLL's one pin and reads CONNECTED.
> + * For a PLL on manual input select: the select pins or register choose the
> + * reference, so a state request is refused and the pin has no priority.
>   */
> +static int
> +sit9531x_dpll_manual_pin_state_on_dpll_set(const struct dpll_pin *pin,
> +					   void *pin_priv,
> +					   const struct dpll_device *dpll,
> +					   void *dpll_priv,
> +					   enum dpll_pin_state state,
> +					   struct netlink_ext_ack *extack)
> +{
> +	return sit9531x_dpll_manual_select_refuse(extack);
> +}
> +
> +static const struct dpll_pin_ops sit9531x_dpll_input_pin_manual_ops = {
> +	.direction_get		= sit9531x_dpll_input_pin_direction_get,
> +	.state_on_dpll_get	= sit9531x_dpll_input_pin_state_on_dpll_get,
> +	.state_on_dpll_set	= sit9531x_dpll_manual_pin_state_on_dpll_set,
> +	.operstate_on_dpll_get	= sit9531x_dpll_input_pin_operstate_on_dpll_get,
> +};
> +
> +/* The XO is the OCXO source of the PLL's table, reported as any input */
>  
>  static int
>  sit9531x_dpll_xo_pin_state_on_dpll_get(const struct dpll_pin *pin,

[Severity: Low]
sit9531x_dpll_xo_pin_state_on_dpll_get() is now line for line the
same as sit9531x_dpll_input_pin_state_on_dpll_get(). Both take
multiop_lock, call sit9531x_dpll_selection_state_get() and return 0.

sit9531x_dpll_xo_pin_ops already shares direction_get and
operstate_on_dpll_get with the input pin ops. Could its
state_on_dpll_get point at sit9531x_dpll_input_pin_state_on_dpll_get()
as well, so the copy can go?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
