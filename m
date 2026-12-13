Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124253;
	b=lmj4wBpkWPPbsnnH/MvhG7p///DgPsMWdmLHDZJ88sTM+5f35VL1QBzw5PYkQBkj84/H
	 ZulOAtAAfto/Tkd0CfkYNW4SjFJ0gSchN+3bcyj1GAClyIhhvv0Bwi+1fwMG5n/1T6Vy8
	 zaxi+9FmMAlHcI46W0BRFW+Uf1vFuh2ZkS6x3NrNcvvYCIMeYs78plWSvh+GoELZINjQ1
	 +vT6jee8JL9wvGb8/ISRjfbL4bqpkLjUz5F+YWLCu+An3blI0AnQxs3vLJUSw12YdnSDN
	 FEk2TZlLMUGE6MLRRSV/NAxZ9auz+sBb/TogXtkunD1cqX1U8v/Lym6MrsCR4IbJx2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124253;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=6RVoQD4wL9RA2YJ3QxbiJkinPAFtY76TpfNPcQ5RvBo=;
	b=k/COSmFEtfRAgJOUQbqDNmNBoNv0xw+d41XkD1oZwS1uskdFKl/IJph7XkPgbvXWuM9R
	 7rKESFVr7qUorLDGsoRvAMloKwKWNWe1j6SGo0PlXRrTQk4MvuNVgD4+gWJb4VREE9EpW
	 K0vMxDlL46B7n+Hld9NN/gUkA5nHtPPKogKy6t05tY9KA4elg/PFqGQqTAkTqb387du+h
	 zacuH3KMApXechaJ2Cfvj+NaeUY1tO1nPIGrBqp+p4mnb08lOxaPaG8phJF4ke5kMBYRA
	 PyVh2d0Iwmj2eTVF0R/z/tXsmEJRb+zKoSk3j3iElkCHYv2EBZKSRvqjC11QGcZn8aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRAVobrD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F64D606A68E;
	Sun, 13 Dec 2026 01:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RRAVobrD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B10C1F01570;
	Sun, 13 Dec 2026 01:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124253;
	bh=6RVoQD4wL9RA2YJ3QxbiJkinPAFtY76TpfNPcQ5RvBo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RRAVobrD8ndnVwmWvZmYybNRmXiFnIH28r1nWd8MOcsmTLstFKkUhMNRjENL5+exh
	 Epq35G6zozeAl5kpL8ZGD+69JXibXMI2qmEHdv7mot2eLMmkAX7fJWuPqojlWQ8BOS
	 eDn5DudC39tvpoAnC2ve3gcr5fq3S1OA2uBdZVh8ztB+fBGelt/NmyNkY56ZfpLyqP
	 x9iDJ7bGSV/bSePMHzcomDBixyOQtJNviMSWBiL7b+BXBUFOB1qrgTkLc2522qjQpt
	 4PB2vcy9r5MC5feRGPi+XWH6ha2O+IXn03hMe7S/UPkQBjvt+yod2YciTSRpx1uK5f
	 vc9nGHoF7fXUQ==
Subject: Re: [PATCH net-next v18 07/13] dpll: sit9531x: implement input pin
 state on a DPLL
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:51 +0000
Message-ID: <179712425170.3136.6093443973665786992@kernel.org>
In-Reply-To: <20261211224841.8862-8-arouhi@sitime.com>
References: <20261211224841.8862-8-arouhi@sitime.com>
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

Thank you for your contribution! Sashiko AI review found 12 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 9 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message covers only pin state
  (SELECTABLE/DISCONNECTED/CONNECTED), table writes, receiver gating and…
- [Medium] The commit message says a receiver "is powered down while no
  PLL may select its input", but the code only enforces the power-down…
- [Medium] In sit9531x_reselect(), the stall counter can get stuck once
  stall_shift reaches SIT9531X_RESELECT_STALL_SHIFT_MAX (6).
- [Medium] Every priority-table write and every poll-driven re-select
  latches through sit9531x_prio_prg_commit().
- [Medium] sit9531x_input_disable() overwrites the lane's Page 0x02
  FORCE/STATE override (clears STATE, sets FORCE) without saving the…
- [Medium] dpll: sit9531x: sit9531x_dpll_frozen_status() checks unused
  prio_mask in manual mode
- [Medium] dpll: sit9531x: stale N-lane pin can disable shared DE
  receiver after resume
- [Medium] dpll: sit9531x: sit9531x_prio_table_commit() leaves
  reselect_armed set
- [Medium] dpll: sit9531x: sit9531x_input_off_retry() uses stale pll_mask
  in poll
- [Low] The block comment describing the table-write procedure
  ('Procedure: 1.
- [Low] The kernel-doc for @prio_mask in struct sit9531x_chan still says
  'bit per canonical source in the priority table read back from…
- [Low] dpll: sit9531x: sit9531x_dev_state_fetch() duplicates pll_mask
  rebuild

--

dpll: sit9531x: implement input pin state on a DPLL

This adds state_on_dpll get/set for the sit9531x input pins.
SELECTABLE/DISCONNECTED map to membership in each PLL's priority table,
and an input receiver is gated off when no PLL may select it. Table writes
force holdover, latch with a small change update and release it; the poll
re-latches the selection of PLLs left in holdover while a listed source
has signal.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index d95e4b5024426..64308e7ded350 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -205,6 +280,75 @@ static void sit9531x_input_get_regs(const struct sit9531x_dev *sitdev,
>  	}
>  }
>  
> +/* Caller must hold sitdev->multiop_lock. */
> +int sit9531x_input_disable(struct sit9531x_dev *sitdev, u8 index)
> +{

[ ... ]

> +	/*
> +	 * STATE before FORCE: the override applies the STATE bit as it is, so
> +	 * FORCE is written only once STATE is clear.
> +	 */
> +	rc = sit9531x_read_u8(sitdev, state_reg, &val);
> +	if (!rc)
> +		rc = sit9531x_write_u8(sitdev, state_reg, val & ~BIT(pair));
> +	if (!rc)
> +		rc = sit9531x_read_u8(sitdev, force_reg, &val);
> +	if (!rc)
> +		rc = sit9531x_write_u8(sitdev, force_reg, val | BIT(pair));
> +
> +	ref->enabled = false;
> +	ref->off_pending = rc != 0;
> +
> +	return rc;
> +}
> +
> +/*
> + * Release the force so the lane uses the loaded configuration, as the
> + * input_enable() of input_dsable_control.py does; a receiver the configuration
> + * keeps off stays off. Caller must hold sitdev->multiop_lock.
> + */
> +int sit9531x_input_enable(struct sit9531x_dev *sitdev, u8 index)
> +{

[ ... ]

> +	rc = sit9531x_read_u8(sitdev, force_reg, &val);
> +	if (rc)
> +		return rc;
> +	rc = sit9531x_write_u8(sitdev, force_reg, val & ~BIT(pair));
> +	if (rc)
> +		return rc;
> +
> +	ref->enabled = true;
> +	ref->off_pending = false;

[Severity: Medium]
Can a DISCONNECTED then SELECTABLE cycle leave a receiver powered down
when the loaded profile had forced it on?

sit9531x_ref_state_fetch() treats FORCE=1/STATE=1 as an enabled,
forced-on lane, so a profile can force a receiver on over a base
configuration that keeps it off.

sit9531x_input_disable() clears STATE and sets FORCE, and the original
bits are not saved. sit9531x_input_enable() then clears only FORCE,
leaves STATE at 0, and sets ref->enabled = true unconditionally. The lane
then follows the base configuration, which is off, but the request still
returns success.

The poll also reads FORCE=0 as enabled. So the if (!ref->enabled) check in
the SELECTABLE branch of sit9531x_dpll_input_pin_state_on_dpll_set() never
retries, and the pin stays SELECTABLE on an unpowered receiver.

The output Hi-Z path records the profile's override in hiz_mask/hiz_state
and restores it. Could the input path save and restore the original
FORCE/STATE bits in the same way?

> @@ -346,6 +490,16 @@ static int sit9531x_output_forced_hiz(struct sit9531x_dev *sitdev,
>  	return 0;
>  }
>  
> +/*
> + * Procedure:
> + *   1. Force PLL into holdover (PLL page reg 0x6F bit 4)
> + *   2. Write priority slots on Page 1
> + *   3. Small change update (Page 0 reg 0x0F bit 1)
> + *   4. Release holdover, unless something other than this driver forced it
> + *
> + * Caller must hold sitdev->multiop_lock.
> + */
> +
>  static u16 sit9531x_prio_reg(u8 pll_idx, u8 slot)
>  {
>  	return SIT9531X_REG(SIT9531X_PAGE_PRIOSYS,

[Severity: Low]
This isn't a bug, but this procedure comment and its locking rule sit
above sit9531x_prio_reg(), which is a pure address calculation.
sit9531x_prio_table_commit() implements the procedure and has no header
comment. Should the comment move there?

> @@ -363,20 +517,521 @@ static u8 sit9531x_prio_slot_get(u8 val, u8 slot)

[ ... ]

> +/*
> + * Latch a priority table with a small change update, as in the documented
> + * input_priority_sel() procedure.
> + */
> +static int sit9531x_prio_prg_commit(struct sit9531x_dev *sitdev)
> +{
> +	int rc;
> +
> +	rc = sit9531x_write_close(sitdev, SIT9531X_REG_GLOBAL_UPDATE,
> +				  SIT9531X_SMALL_UPDATE_CMD);

[ ... ]

> +	/*
> +	 * Latch unconditionally: the PLL uses the register contents only after
> +	 * a latch.
> +	 */
> +	prg_rc = sit9531x_prio_prg_commit(sitdev);
> +	if (prg_rc && !rc) {
> +		pending = true;
> +		rc = prg_rc;
> +	}
> +	/* A latch starts a new acquisition; see sit9531x_reselect(). */
> +	if (!prg_rc) {
> +		chan->tracked = false;
> +		chan->stall_polls = 0;
> +	}

[Severity: Medium]
SIT9531X_REG_GLOBAL_UPDATE is the page-0 copy of PRG_Directives, which is
not scoped to one PLL. The priority blocks and CLK_ACTIVESEL nibbles of
all four PLLs share Page 1. Does a latch issued for one PLL also re-apply
the tables and active selections of the other three?

sit9531x_prio_table_commit() forces holdover only on pll_idx, and resets
tracked/stall_polls only for pll_idx.

The comments in the driver say "A latch starts a new acquisition", and
that the selection register does not change on a fallback. Under that
model, a latch for PLL A could restart acquisition on PLL B, or move it
back to the source its nibble still names, with no forced holdover around
it.

This latch is not limited to user requests. sit9531x_reselect() issues it:

- after probe and resume
- when a PLL is found frozen after tracking
- every 10 s (doubling to 640 s) while one PLL stays frozen with a live
  listed source

Could one stalled PLL disturb the outputs of the other PLLs again and
again this way?

[ ... ]

> @@ -824,34 +1670,296 @@ static int sit9531x_dev_state_fetch(struct sit9531x_dev *sitdev)

[ ... ]

> +/*
> + * Retry turning off a receiver unless a PLL has claimed the input since. Caller
> + * must hold sitdev->multiop_lock.
> + */
> +static void sit9531x_input_off_retry(struct sit9531x_dev *sitdev)
> +{
> +	u8 i;
> +
> +	for (i = 0; i < sitdev->info->num_inputs; i++) {
> +		struct sit9531x_ref *ref = &sitdev->ref[i];
> +
> +		if (!ref->off_pending)
> +			continue;
> +		if (ref->pll_mask)
> +			ref->off_pending = false;
> +		else
> +			sit9531x_input_disable(sitdev, i);
> +	}
> +}

[Severity: Medium]
Does sit9531x_input_off_retry() run too early here?

It uses ref->pll_mask to decide whether to drop off_pending or force
the receiver off. In sit9531x_dev_chan_states_update() it runs before
sit9531x_table_back_retry(), sit9531x_chan_state_fetch() and
sit9531x_ref_pll_mask_rebuild(), so it sees the claims from the
previous poll or from resume.

sit9531x_dev_stop() does it the other way round. It rebuilds first
and retries after, with a comment saying the tables give the receiver
claims.

One way to hit it:

- a DISCONNECTED request drops the last claim on an input and
  sit9531x_input_disable() fails, leaving off_pending set
- over suspend the part reloads a profile that lists the input
- on resume sit9531x_chan_state_fetch() fails for that PLL, so its
  prio_mask is stale and sit9531x_ref_pll_mask_rebuild() leaves
  pll_mask at 0
- the poll queued from resume forces the receiver off, and only
  afterwards reads the reloaded table and rebuilds the claim

The same ordering problem shows up with a table rewritten outside the
driver, or with a manual PLL whose manual_ref moves to the input in
sit9531x_chan_state_fetch().

Nothing turns the receiver back on after that, so the input is
reported SELECTABLE on a receiver that is off. Could the retry move
after sit9531x_ref_pll_mask_rebuild()? Should it also be skipped on a
poll where any PLL's state read failed?

[Severity: Medium]
What happens to the N-lane pin of a pair that resume finds switched
from single-ended to differential?

If CLKINk is single-ended at probe, both the P lane (index 2k) and
the N lane (index 2k + 1) are registered with
sit9531x_dpll_input_pin_ops. On resume sit9531x_input_mode_fetch()
sets sig_mode to SIT9531X_MODE_DE on both lanes. The warning says the
pins stay as registered, so the N-lane pin keeps taking requests.

For that pin hw_src is the N-lane code, but
sit9531x_input_prio_present() and sit9531x_input_prio_remove()
canonicalize it to the P lane. A DISCONNECTED request on the N pin
therefore removes the pair's P-lane entry from this PLL's table.

ref, however, is &sitdev->ref[2k + 1]. sit9531x_ref_pll_mask_rebuild()
records the claims of a DE pair on ref[2k] only, so
ref[2k + 1].pll_mask is empty whatever the other PLLs list.
sit9531x_input_disable(sitdev, 2k + 1) then runs, and
sit9531x_input_get_regs() resolves it to the DE FORCE/STATE bits of
the pair. That powers down the shared receiver under every other PLL
that still lists the input.

SELECTABLE has the mirror problem:

- the P-lane entry is added, but the claim goes into
  ref[2k + 1].pll_mask
- if off_pending is set on ref[2k + 1], sit9531x_input_off_retry()
  turns the pair off on the next poll for the same reason

On top of that, sit9531x_dpll_selection_state_get() tests the
uncanonicalized N-lane bit. The getter reports DISCONNECTED while the
setter acts on the P-lane entry.

The manual_input change across resume is refused here explicitly.
Could an N-lane pin whose pair is now differential be refused in the
same way? Or should ref be taken from the canonical lane?

[Severity: Medium]
A PLL can gain a claim on an input whose receiver this driver already
forced off. In that case only off_pending is dropped here. Is anything
re-enabling the receiver?

sit9531x_input_enable() is called only from the SELECTABLE branch of
sit9531x_dpll_input_pin_state_on_dpll_set(), and that function refuses
PLLs on manual input select.

sit9531x_ref_pll_mask_rebuild() adds claims from the cached tables and
from sit9531x_manual_claims_add() on every poll, on resume and at removal.
For example:

  DISCONNECTED on the only PLL listing input X
    sit9531x_input_disable()          FORCE=1, STATE=0

  the table is then rewritten outside the driver to list X, or resume
  finds a PLL on manual select (manual_any claims every input)
    sit9531x_ref_pll_mask_rebuild()   X gets a pll_mask bit
    sit9531x_input_off_retry()        off_pending = false only

The pin is then reported SELECTABLE, or the manual PLL can switch to it,
while its receiver stays forced off. Rebinding does not recover it, since
probe reads FORCE=1/STATE=0 as disabled.

The commit message says a receiver "is powered down while no PLL may
select its input". Should the receiver also be re-enabled when a claim
comes back?

[ ... ]

> +	stall = SIT9531X_RESELECT_STALL_POLLS << chan->stall_shift;
> +	if (top != chan->live_top) {
> +		chan->stall_polls = 0;
> +		chan->stall_shift = 0;
> +	} else if (chan->ho_freeze && top != SIT9531X_PRIO_SRC_NONE &&
> +		   chan->stall_polls < stall && ++chan->stall_polls == stall) {
> +		chan->reselect_armed = true;
> +		repeat = chan->stall_shift > 0;
> +		if (chan->stall_shift < SIT9531X_RESELECT_STALL_SHIFT_MAX)
> +			chan->stall_shift++;
> +	}

[ ... ]

> +	if (!chan->ho_kept) {
> +		u8 ho;
> +
> +		if (sit9531x_read_pll_u8(sitdev, pll_idx,
> +					 SIT9531X_PLL_REG_HO_CTRL, &ho))
> +			return;
> +		if (ho & BIT(SIT9531X_PLL_HO_FORCE_BIT)) {
> +			chan->reselect_armed = false;
> +			chan->live_top = top;
> +			return;
> +		}
> +	}

[Severity: Medium]
Can the stall re-select get stuck for good once stall_shift reaches
SIT9531X_RESELECT_STALL_SHIFT_MAX?

While something other than the driver holds the HO_CTRL force bit, each
armed re-select ends here without a latch, so stall_polls is not reset.
Below the max shift this is harmless, because stall doubles and counting
resumes.

At shift 6, though, stall stays at 20 << 6 = 1280. Once stall_polls
reaches 1280, this guard is false on every later poll:

    chan->stall_polls < stall && ++chan->stall_polls == stall

That takes about 640 s under a foreign forced holdover.

Suppose the foreign holdover is then released and the PLL stays frozen
with the same best live source. The not-armed branch also returns early:

    if (top == chan->live_top)
        return;

Does that leave the PLL in holdover with a live listed source until
live_top changes, the PLL is seen tracking, the table changes or the
system resumes?

> diff --git a/drivers/dpll/sit9531x/core.h b/drivers/dpll/sit9531x/core.h
> index 0604da17da61f..a0d0b273c6203 100644
> --- a/drivers/dpll/sit9531x/core.h
> +++ b/drivers/dpll/sit9531x/core.h

[ ... ]

> @@ -124,28 +136,89 @@ struct sit9531x_out {

[ ... ]

> + * @prio_srcs: cached priority table, a source code per slot
> + * @prio_last: first slot of each source plus one, 0 if absent
>   * @prio_mask: bit per canonical source in the priority table read back
>   *   from hardware

[Severity: Low]
This isn't a bug, but is the @prio_mask description still accurate?

After this patch, sit9531x_prio_table_commit() builds prio_mask from the
requested table on success, with no read-back. While table_pending is set
it builds it from table_back, and sit9531x_chan_state_fetch() skips the
hardware read. The SELECTABLE/DISCONNECTED state reported from it can
therefore differ from what the hardware holds.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index e9952e578face..299aab217405d 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -168,8 +299,150 @@ sit9531x_dpll_input_pin_direction_get(const struct dpll_pin *pin,

[ ... ]

>  static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops = {
>  	.direction_get		= sit9531x_dpll_input_pin_direction_get,
> +	.state_on_dpll_get	= sit9531x_dpll_input_pin_state_on_dpll_get,
> +	.state_on_dpll_set	= sit9531x_dpll_input_pin_state_on_dpll_set,
> +	.operstate_on_dpll_get	= sit9531x_dpll_input_pin_operstate_on_dpll_get,

[Severity: Medium]
The commit message covers pin state, table writes, receiver gating and
re-selection. This patch also makes several user-visible changes that it
does not mention:

- operstate_on_dpll_get is added to both input pin ops tables. It reports
  ACTIVE/NO_SIGNAL/QUAL_FAILED/STANDBY from the newly read clock monitors
  (sit9531x_input_mon_fetch()), and sit9531x_dpll_changes_check() now
  notifies on operstate changes. Together this exposes
  DPLL_A_PIN_OPERSTATE on every input pin.

- sit9531x_dpll_frozen_status() now reports DPLL_LOCK_STATUS_UNLOCKED
  instead of DPLL_LOCK_STATUS_HOLDOVER for a frozen PLL whose table is
  empty and whose holdover memory is invalid. This includes a profile
  that ships an empty table, not only a table the driver emptied.

- sit9531x_dev_periodic_work() stretches the poll period up to 4 s via
  poll_fails after polls that get no answer.

- sit9531x_precious_reg() marks offset 0xD0 precious on every page of
  the regmap window.

- sit9531x_pin_nodes_check() adds probe warnings for firmware pin nodes
  that are ignored.

Could the commit message describe these? Alternatively, could the
uAPI-visible ones, operstate and the lock status change, go in their own
patches?

[ ... ]

> @@ -34,10 +34,23 @@ sit9531x_dpll_is_xo_pin(const struct sit9531x_dpll_pin *pin)
>  	       pin->id == SIT9531X_MAX_INPUTS;
>  }
>  
> +/*
> + * A frozen PLL with an empty table is in forced holdover; report holdover only
> + * while its holdover memory is valid.
> + */
> +static enum dpll_lock_status
> +sit9531x_dpll_frozen_status(const struct sit9531x_chan *chan)
> +{
> +	if (!chan->prio_mask && !chan->ho_valid)
> +		return DPLL_LOCK_STATUS_UNLOCKED;
> +
> +	return DPLL_LOCK_STATUS_HOLDOVER;
> +}
> +
>  /*
>   * Report the lock status from the last poll: outer LOL (page 0 reg 0x06), PLL
> - * mode (PLL page reg 0x31), inner LOL (reg 0x92), holdover freeze (reg 0x0A)
> - * and holdover-valid (PLL page reg 0x06).
> + * mode (PLL page reg 0x31), inner LOL (reg 0x92), holdover freeze (reg 0x0A),
> + * holdover-valid (PLL page reg 0x06) and priority table.
>   */
>  static int
>  sit9531x_dpll_lock_status_get(const struct dpll_device *dpll, void *dpll_priv,

[Severity: Medium]
Should this test be limited to PLLs that select by priority?

A PLL with chan->manual_input set does not use its table.
sit9531x_ref_pll_mask_rebuild(), sit9531x_reselect() and
sit9531x_dpll_selection_state_get() all skip it. The driver also never
writes that table or keeps forced holdover for it.

sit9531x_dpll_frozen_status() checks prio_mask regardless, and both
frozen branches of sit9531x_dpll_lock_status_get() call it. Take a
manual PLL with ho_freeze set and ho_valid clear:

- if its unused Page 1 table happens to be empty, it reports
  DPLL_LOCK_STATUS_UNLOCKED
- if that table happens to list anything, it reports
  DPLL_LOCK_STATUS_HOLDOVER

The reported lock status then depends on registers that PLL never
reads.

Would gating this on !chan->manual_input be enough? Or is
chan->ho_kept, which records the driver's own forced holdover for an
empty table, the condition this is meant to express?

[ ... ]

> @@ -363,20 +517,521 @@ static u8 sit9531x_prio_slot_get(u8 val, u8 slot)
>  	return val >> SIT9531X_PRIO_HI_SHIFT;
>  }
>  
> +static u8 sit9531x_prio_slot_set(u8 val, u8 slot, u8 src)
> +{
> +	if (slot & 1)
> +		return (val & (SIT9531X_PRIO_NIBBLE_MASK <<
> +			       SIT9531X_PRIO_HI_SHIFT)) |
> +		       (src & SIT9531X_PRIO_NIBBLE_MASK);
> +
> +	return (val & SIT9531X_PRIO_NIBBLE_MASK) |
> +	       ((src & SIT9531X_PRIO_NIBBLE_MASK) <<
> +		SIT9531X_PRIO_HI_SHIFT);
> +}
> +
> +/*
> + * Latch a priority table with a small change update, as in the documented
> + * input_priority_sel() procedure.
> + */
> +static int sit9531x_prio_prg_commit(struct sit9531x_dev *sitdev)
> +{
> +	int rc;
> +
> +	rc = sit9531x_write_close(sitdev, SIT9531X_REG_GLOBAL_UPDATE,
> +				  SIT9531X_SMALL_UPDATE_CMD);
> +	if (rc)
> +		return rc;
> +
> +	usleep_range(1000, 2000);
> +
> +	return 0;
> +}
> +
> +/*
> + * Four registers carry a nibble per lane: loss of signal and the fine and
> + * coarse frequency-drift flags. Caller must hold sitdev->multiop_lock, or run
> + * before registration.
> + */
> +static int sit9531x_input_mon_fetch(struct sit9531x_dev *sitdev)
> +{
> +	static const unsigned int regs[] = {
> +		SIT9531X_CLKMON_P_STATUS_01, SIT9531X_CLKMON_P_STATUS_23,
> +		SIT9531X_CLKMON_N_STATUS_01, SIT9531X_CLKMON_N_STATUS_23,
> +	};
> +	u8 val[ARRAY_SIZE(regs)], i, pair, nib;
> +	int rc;
> +
> +	for (i = 0; i < ARRAY_SIZE(regs); i++) {
> +		rc = sit9531x_read_u8(sitdev, regs[i], &val[i]);
> +		if (rc)
> +			return rc;
> +	}
> +
> +	for (i = 0; i < sitdev->info->num_inputs && i < SIT9531X_MAX_INPUTS;
> +	     i++) {
> +		struct sit9531x_ref *ref = &sitdev->ref[i];
> +
> +		/* Lane 2k is INkP, 2k + 1 INkN; a register holds two pairs. */
> +		pair = sit9531x_input_pair(i);
> +		nib = val[(sit9531x_input_is_n(i) ? 2 : 0) + pair / 2];
> +		nib = (pair & 1) ? nib >> 4 : nib & 0x0F;
> +
> +		ref->los = !!(nib & SIT9531X_CLKMON_LOSS);
> +		ref->qual_fail = !ref->los &&
> +				 !!(nib & (SIT9531X_CLKMON_FINE_DRIFT |
> +					   SIT9531X_CLKMON_COARSE_DRIFT));
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Check if the device can lock to @src now; a differential pair is watched
> + * through its P lane. Loss of signal only: the input selector switches on
> + * clock loss, and a drifting input stays selected until the PLL's correction
> + * range saturates, which then shows as loss.
> + */
> +static bool sit9531x_prio_src_live(const struct sit9531x_dev *sitdev, u8 src)
> +{
> +	u8 index = sit9531x_hw_src_input(src);
> +
> +	if (index >= sitdev->info->num_inputs)
> +		return true;
> +
> +	return !sitdev->ref[index].los;
> +}
> +
> +/*
> + * Map an N-lane source of a differential pair to its P lane, the lane its DPLL
> + * pin represents.
> + */
> +static u8 sit9531x_prio_src_canon(const struct sit9531x_dev *sitdev, u8 src)
> +{
> +	u8 index = sit9531x_hw_src_input(src);
> +
> +	if (index >= sitdev->info->num_inputs)
> +		return src;
> +
> +	if (sit9531x_input_is_n(index) &&
> +	    sitdev->ref[index].sig_mode == SIT9531X_MODE_DE)
> +		return sit9531x_input_hw_src(index - 1);
> +
> +	return src;
> +}
> +
> +/*
> + * @input_idx is in hardware encoding (see sit9531x_input_hw_src()). Caller must
> + * hold sitdev->multiop_lock.
> + */
> +bool sit9531x_input_prio_present(struct sit9531x_dev *sitdev, u8 pll_idx,
> +				 u8 input_idx)
> +{
> +	lockdep_assert_held(&sitdev->multiop_lock);
> +
> +	if (pll_idx >= SIT9531X_NUM_PLLS)
> +		return false;
> +
> +	input_idx = sit9531x_prio_src_canon(sitdev, input_idx);
> +	if (input_idx >= SIT9531X_PRIO_NUM_SRC)
> +		return false;
> +
> +	return !!(sitdev->chan[pll_idx].prio_mask & BIT(input_idx));
> +}
> +
> +/*
> + * Take the configured priorities from the hardware table: a listed source gets
> + * the first slot it occupies.
> + */
> +static void sit9531x_prio_cfg_seed(struct sit9531x_dev *sitdev, u8 pll_idx,
> +				   const u8 *srcs)
> +{
> +	struct sit9531x_chan *chan = &sitdev->chan[pll_idx];
> +	u16 seeded = 0;
> +	u8 slot, src;
> +
> +	for (slot = 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {
> +		src = srcs[slot] & SIT9531X_PRIO_NIBBLE_MASK;
> +		if (!sit9531x_prio_src_usable(src))
> +			continue;
> +		src = sit9531x_prio_src_canon(sitdev, src);
> +		if (seeded & BIT(src))
> +			continue;
> +		seeded |= BIT(src);
> +		chan->cfg_prio[src] = slot;
> +		chan->cfg_known |= BIT(src);
> +	}
> +
> +	for (src = 0; src < SIT9531X_PRIO_NUM_SRC; src++) {
> +		if (chan->cfg_known & BIT(src))
> +			continue;
> +		chan->cfg_prio[src] = SIT9531X_PRIO_MAX_SLOTS - 1;
> +		chan->cfg_known |= BIT(src);
> +	}
> +
> +	memcpy(chan->seen_srcs, srcs, sizeof(chan->seen_srcs));
> +	chan->seen_valid = true;
> +}
> +
> +/* Order the members by configured priority */
> +static void sit9531x_prio_table_build(struct sit9531x_dev *sitdev, u8 pll_idx,
> +				      u16 members, u8 *srcs)
> +{
> +	const struct sit9531x_chan *chan = &sitdev->chan[pll_idx];
> +	u8 order[SIT9531X_PRIO_NUM_SRC], n = 0, i, j, src;
> +
> +	for (src = 0; src < SIT9531X_PRIO_NUM_SRC; src++)
> +		if (members & BIT(src))
> +			order[n++] = src;
> +
> +	for (i = 1; i < n; i++) {
> +		u8 cur = order[i];
> +
> +		for (j = i; j > 0; j--) {
> +			u8 prev = order[j - 1];
> +			u16 kc, kp;
> +
> +			kc = (chan->cfg_known & BIT(cur)) ?
> +			     chan->cfg_prio[cur] : U8_MAX;
> +			kp = (chan->cfg_known & BIT(prev)) ?
> +			     chan->cfg_prio[prev] : U8_MAX;
> +			if (kc == kp) {
> +				/* Keep the hardware order among equals. */
> +				kc = chan->prio_last[cur] ?: U8_MAX;
> +				kp = chan->prio_last[prev] ?: U8_MAX;
> +			}
> +			if (kp <= kc)
> +				break;
> +			order[j] = prev;
> +		}
> +		order[j] = cur;
> +	}
> +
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
> +
> +/*
> + * Refresh the cached membership mask, per-slot copy and first-slot array of a
> + * PLL's priority table.
> + */
>  static void sit9531x_prio_mask_build(struct sit9531x_dev *sitdev, u8 pll_idx,
>  				     const u8 *srcs)
>  {
> +	struct sit9531x_chan *chan = &sitdev->chan[pll_idx];
> +	u8 first[SIT9531X_PRIO_NUM_SRC] = { 0 };
> +	u8 slot, src, src_canon;
>  	u16 mask = 0;
> -	u8 slot;
>  
>  	for (slot = 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++) {
> -		u8 src = srcs[slot] & SIT9531X_PRIO_NIBBLE_MASK;
> +		src = srcs[slot];
> +		src &= SIT9531X_PRIO_NIBBLE_MASK;
> +		chan->prio_srcs[slot] = src;
> +		src_canon = sit9531x_prio_src_canon(sitdev, src);
> +		if (!sit9531x_prio_src_usable(src))
> +			continue;
> +
> +		mask |= BIT(src_canon);
> +		if (!first[src_canon]) {
> +			first[src_canon] = slot + 1;
> +			chan->lane_code[src_canon] = src;
> +			chan->lane_known |= BIT(src_canon);
> +		}
> +	}
> +
> +	for (src = 0; src < SIT9531X_PRIO_NUM_SRC; src++)
> +		chan->prio_last[src] = first[src];
> +
> +	chan->prio_mask = mask;
> +}
>  
> -		if (sit9531x_prio_src_usable(src))
> -			mask |= BIT(src);
> +#define SIT9531X_HO_CLEAR_TRIES		3
> +
> +static int sit9531x_prio_table_read(struct sit9531x_dev *sitdev, u8 pll_idx,
> +				    u8 *srcs);
> +static int sit9531x_chan_state_fetch(struct sit9531x_dev *sitdev, u8 pll_idx);
> +
> +static u8 sit9531x_prio_top_live(const struct sit9531x_dev *sitdev,
> +				 const u8 *srcs)
> +{
> +	u8 i, src;
> +
> +	for (i = 0; i < SIT9531X_PRIO_MAX_SLOTS; i++) {
> +		src = srcs[i] & SIT9531X_PRIO_NIBBLE_MASK;
> +		src = sit9531x_prio_src_canon(sitdev, src);
> +		if (sit9531x_prio_src_usable(src) &&
> +		    sit9531x_prio_src_live(sitdev, src))
> +			return src;
>  	}
>  
> -	sitdev->chan[pll_idx].prio_mask = mask;
> +	return SIT9531X_PRIO_SRC_NONE;
> +}
> +
> +/*
> + * Return the code by which a table lists a canonical source, or
> + * SIT9531X_PRIO_SRC_NONE. A differential pair may be listed by its N-lane code.
> + */
> +static u8 sit9531x_prio_table_code(const struct sit9531x_dev *sitdev,
> +				   const u8 *srcs, u8 canon)
> +{
> +	u8 i, src;
> +
> +	for (i = 0; i < SIT9531X_PRIO_MAX_SLOTS; i++) {
> +		src = srcs[i] & SIT9531X_PRIO_NIBBLE_MASK;
> +		if (sit9531x_prio_src_usable(src) &&
> +		    sit9531x_prio_src_canon(sitdev, src) == canon)
> +			return src;
> +	}
> +
> +	return SIT9531X_PRIO_SRC_NONE;
> +}
> +
> +/*
> + * Pick the active selection to latch. The PLL keeps the selected source
> + * unless the best live source changed; an @idle PLL, found without a
> + * reference by the poll, takes the best live source. The pick is the code
> + * the table lists the source by.
> + */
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
> +
> +	if (top != SIT9531X_PRIO_SRC_NONE)
> +		return sit9531x_prio_table_code(sitdev, srcs, top);
> +
> +	for (i = 0; i < SIT9531X_PRIO_MAX_SLOTS; i++)
> +		if (sit9531x_prio_src_usable(srcs[i]))
> +			return srcs[i];
> +
> +	return srcs[0];
> +}
> +
> +static int sit9531x_prio_table_commit(struct sit9531x_dev *sitdev, u8 pll_idx,
> +				      const u8 *srcs, bool reselect)
> +{
> +	u8 now[SIT9531X_PRIO_MAX_SLOTS], back[SIT9531X_PRIO_MAX_SLOTS];
> +	u8 val, last_old, slot, attempt, top, written = 0, restored = 0;
> +	struct sit9531x_chan *chan = &sitdev->chan[pll_idx];
> +	bool pending_before = chan->table_pending;
> +	bool empty, ho_foreign, ho_undo = false, pending = false;
> +	int rc = 0, prg_rc, ho_rc = 0;
> +	u16 reg;
> +
> +	empty = true;
> +	for (slot = 0; slot < SIT9531X_PRIO_MAX_SLOTS; slot++)
> +		if (sit9531x_prio_src_usable(srcs[slot]))
> +			empty = false;
> +
> +	memcpy(back, chan->table_pending ? chan->table_back : chan->prio_srcs,
> +	       sizeof(back));
> +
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
> +
> +	rc = sit9531x_write_pll_u8(sitdev, pll_idx, SIT9531X_PLL_REG_HO_CTRL,
> +				   val | BIT(SIT9531X_PLL_HO_FORCE_BIT));
> +	if (rc) {

[Severity: Low]
This isn't a bug, but is sit9531x_ref_pll_mask_fetch() still needed
at probe?

By the time sit9531x_dev_state_fetch() calls it,
sit9531x_chan_state_fetch() has already read every PLL's table.
sit9531x_prio_mask_build() has filled prio_mask, with the N lanes of
differential pairs folded onto the P lane.

sit9531x_ref_pll_mask_fetch() then reads the same 44 slots over I2C
again and repeats the folding. After that, multiop_lock is taken a
second time just for sit9531x_manual_claims_add().

This patch adds sit9531x_ref_pll_mask_rebuild(), which builds
pll_mask from the cached prio_mask and adds the manual claims. Poll,
resume and removal already use it. Could probe call it in a single
multiop_lock section and drop sit9531x_ref_pll_mask_fetch()?

> +		/*
> +		 * The write may have reached the part; the release decides the
> +		 * bit as after a table write, from its value before this write.
> +		 */
> +		ho_undo = !(val & BIT(SIT9531X_PLL_HO_FORCE_BIT));
> +		goto release;
> +	}
> +
> +	usleep_range(10000, 12000);
> +
> +	for (slot = 0; slot + 1 < SIT9531X_PRIO_MAX_SLOTS; slot += 2) {
> +		reg = sit9531x_prio_reg(pll_idx, slot);
> +
> +		val = sit9531x_prio_slot_set(0, slot, srcs[slot]);
> +		val = sit9531x_prio_slot_set(val, slot + 1, srcs[slot + 1]);
> +
> +		written = slot + 2;
> +		rc = sit9531x_write_u8(sitdev, reg, val);
> +		if (rc)
> +			goto rollback;
> +	}
> +
> +	/*
> +	 * The last register holds slot 10 in [7:4] and the device's active
> +	 * selection in [3:0], addressed as the slot past the last.
> +	 */
> +	reg = sit9531x_prio_reg(pll_idx, slot);
> +
> +	rc = sit9531x_read_u8(sitdev, reg, &last_old);
> +	if (rc)
> +		goto rollback;
> +
> +	val = sit9531x_prio_slot_set(last_old, slot, srcs[slot]);
> +
> +	if (!empty) {
> +		u8 sel = sit9531x_prio_slot_get(val, slot + 1);
> +		bool idle;
> +
> +		rc = sit9531x_input_mon_fetch(sitdev);
> +		if (rc)
> +			goto rollback;
> +		idle = reselect && (!chan->locked || chan->inner_lol ||
> +				    chan->mode || chan->ho_freeze);
> +		sel = sit9531x_prio_activesel_pick(sitdev, chan->prio_srcs,
> +						   srcs, sel, idle);
> +		val = sit9531x_prio_slot_set(val, slot + 1, sel);
> +	}
> +
> +	written = SIT9531X_PRIO_MAX_SLOTS;
> +	rc = sit9531x_write_u8(sitdev, reg, val);
> +	if (rc)
> +		goto rollback;
> +
> +rollback:
> +	if (rc && written) {
> +		for (slot = 0; slot < written; slot += 2) {
> +			const u8 *prev = &chan->prio_srcs[slot];
> +			u8 old;
> +
> +			if (slot + 1 < SIT9531X_PRIO_MAX_SLOTS) {
> +				old = sit9531x_prio_slot_set(0, slot, prev[0]);
> +				old = sit9531x_prio_slot_set(old, slot + 1,
> +							     prev[1]);
> +			} else {
> +				old = last_old;
> +			}
> +			if (sit9531x_write_u8(sitdev,
> +					      sit9531x_prio_reg(pll_idx, slot),
> +					      old))
> +				break;
> +
> +			restored = slot + 2;
> +		}
> +		pending = restored < written;
> +		written = restored;
> +	}
> +
> +	/*
> +	 * Latch unconditionally: the PLL uses the register contents only after
> +	 * a latch.
> +	 */
> +	prg_rc = sit9531x_prio_prg_commit(sitdev);
> +	if (prg_rc && !rc) {
> +		pending = true;
> +		rc = prg_rc;
> +	}
> +	/* A latch starts a new acquisition; see sit9531x_reselect(). */
> +	if (!prg_rc) {
> +		chan->tracked = false;
> +		chan->stall_polls = 0;
> +	}
> +
> +	if (!rc) {
> +		sit9531x_prio_mask_build(sitdev, pll_idx, srcs);
> +		/* Re-select compares against this table's best live source */
> +		top = sit9531x_prio_top_live(sitdev, srcs);
> +		if (top != chan->live_top)
> +			chan->stall_shift = 0;
> +		chan->live_top = top;
> +		memcpy(chan->seen_srcs, srcs, sizeof(chan->seen_srcs));
> +		chan->seen_valid = true;
> +		chan->table_pending = false;
> +	} else if (pending || pending_before) {
> +		sit9531x_prio_mask_build(sitdev, pll_idx, back);
> +		memcpy(chan->table_back, back, sizeof(chan->table_back));
> +		chan->table_pending = true;
> +	} else if (!sit9531x_prio_table_read(sitdev, pll_idx, now)) {
> +		sit9531x_prio_mask_build(sitdev, pll_idx, now);
> +		memcpy(chan->seen_srcs, now, sizeof(chan->seen_srcs));
> +		chan->seen_valid = true;
> +	}
> +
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
> +
> +	if (chan->table_pending) {
> +		dev_dbg(sitdev->dev,
> +			"PLL%c: priority table restore pending, holdover kept\n",
> +			'A' + pll_idx);
> +		chan->ho_release_pending = true;
> +		goto out;
> +	}
> +
> +	for (attempt = 0; attempt < SIT9531X_HO_CLEAR_TRIES; attempt++) {
> +		ho_rc = sit9531x_update_pll_u8(sitdev, pll_idx,
> +					       SIT9531X_PLL_REG_HO_CTRL,
> +					       BIT(SIT9531X_PLL_HO_FORCE_BIT),
> +					       0);
> +		if (!ho_rc)
> +			break;
> +		usleep_range(1000, 2000);
> +	}
> +	if (ho_rc) {
> +		dev_err(sitdev->dev, "PLL%c left in forced holdover: %d\n",
> +			'A' + pll_idx, ho_rc);
> +		if (!rc)
> +			rc = ho_rc;
> +	}
> +	chan->ho_release_pending = !!ho_rc;
> +	if (!ho_rc)
> +		chan->ho_kept = false;
> +
> +out:
> +	/* The core reads the pin getters as soon as the setter returns. */
> +	if (sit9531x_chan_state_fetch(sitdev, pll_idx))
> +		chan->stale = true;
> +
> +	return rc;
>  }
>  
>  /* Caller must hold sitdev->multiop_lock. */

[Severity: Medium]
Is reselect_armed meant to survive a latch made for another reason?

sit9531x_reselect_arm() arms every PLL at probe and on resume.
sit9531x_reselect() returns before it looks at reselect_armed for a
PLL that is inactive, in free-run, has an empty table, or has a
write-back or release pending. Such a PLL stays armed.

Suppose userspace then makes an input SELECTABLE on it.
sit9531x_prio_table_commit() forces holdover, writes the table and
the active selection, latches, and resets tracked, stall_polls and
live_top. It leaves reselect_armed set.

On the next poll the PLL can still be frozen while it acquires the
new source. sit9531x_reselect() then sees it armed with a live top
and calls sit9531x_prio_table_commit() again on the same table. That
results in:

- a second 10 ms forced holdover under multiop_lock
- a second latch that restarts the acquisition the request just
  started
- a "re-selecting, a source is back" message for a source that never
  went away

A successful latch already does the re-select. Should
sit9531x_prio_table_commit() clear reselect_armed when the latch
succeeds?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
