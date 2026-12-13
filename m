Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124262;
	b=zoKdfBv1RCTwoonaoVUNTjjoDHwCA97T8GVxhUapssNV7wwXNGtnUpSe2EcC/wCVe40K
	 6NXm1lqWt8r0eUnFsXjbzBC+TwM0ipG1+svLPqCu4jF3vp8eQ9vZGJuru2/wNUYJfYfmW
	 rQZuwXBhAPwQ2T8chL8cEY+jcLmoE5d6QAU+jTV1d+s7wVJh1EZdzi/0SSvHd3NZKe7oF
	 CAiLqo3sUNkvAJIw4jxn+/6NlVQN5MYZSevvMGVKl7aHaebG7RYi7+gfinmv/Gp9sfL4W
	 L8krHCvd5eSfgCCR3e/MrXZG2RReDf4QKqGiicFVAFe4sMvVFqTZl6WmVeG2R+iwO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124262;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HXSWynrDOmFUiaPZeh5NFLp+QYlOCiIYgYhtAmGIevI=;
	b=LAryHMBZYOAFU7hUuojLvTwN0JISpe3M8X1GGnzDdGHJ+tmDWSVhUb9UnMR8M5yBJxBd
	 bznhac3Z7ycmo6hHdxmPOcOLVDpRDLiMf2/DcSzw6BR9Y641yhdDGzT9R7YAMYXZK3957
	 PH7g/whNCl6zcdxINhXcVlhj6FSMkvPHSrZoj8XLMna5RF0gA6dBEEsm8SWsY7xL2Hlov
	 NR/mLL6semiRcW2Jn6eUutBoJeK+5wtgMBliXQc4hYkEMiVs075r78epVKzDc/RL9Egaa
	 ggsytDW1DbLdRFFNgHTo29/neTGlQ0imQbJ28iqiiKvFUyM6DoKBAoW8ZMiSGE3Ajhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyuD65Qy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F399A606A6BC;
	Sun, 13 Dec 2026 01:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyuD65Qy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5055E1F01570;
	Sun, 13 Dec 2026 01:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124261;
	bh=HXSWynrDOmFUiaPZeh5NFLp+QYlOCiIYgYhtAmGIevI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AyuD65QyiTtxfm7427nk6RTSmNAh+daWJOvs1dou1I6FiM4zlJZF85wQvkNH7d8h8
	 ikJFPD45UJEpLteuyZp8tE30YD/oPoCLegCYkZdys42xh0NKqAnBAHTNsP+cJSkI9T
	 9DeDeQAZMd6Dwi5tLRpWlHuSUc/1CIwjcZMizBTRk//o5scIb7cE3w646klDgOMpc8
	 Sn/f/sJbEYZVS75AtbrrPer3DVwbDStwzbd5OBAkF9Zq/N+e3w8ieq6W1jarpxmlLK
	 eVbcSXJTDd6U5rIt/KjPhs6l/46eTCqGkU933xvwNgQfFJZO5IWkv09UQOx+I6XA+m
	 enZbog3qptM1A==
Subject: Re: [PATCH net-next v18 13/13] dpll: sit9531x: model the inter-PLL
 sync line as a pair of pins
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:59 +0000
Message-ID: <179712425979.3136.11423013831937105027@kernel.org>
In-Reply-To: <20261211224841.8862-14-arouhi@sitime.com>
References: <20261211224841.8862-14-arouhi@sitime.com>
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

Critical: 0 · High: 0 · Medium: 3 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] sit9531x_dpll_pin_is_registrable() (core.c:4964) returns true
  for SIT9531X_INTSYNC_PIN_ID (input) and SIT9531X_INTSYNC_OUT_PIN_ID…
- [Medium] __sit9531x_intsync_disable() (core.c) can report success even
  though the page-0 small update (SIT9531X_REG_GLOBAL_UPDATE) failed.
- [Medium] sit9531x_intsync_src_detect() counts the line as driven only
  when the global enable (page 0 reg 0x40 bit 6) is set and PLLB's EXT…
- [Low] sit9531x_dev_periodic_work() in drivers/dpll/sit9531x/core.c
  loses one of its two back-to-back calls to…
- [Low] sit9531x_resume() also changes how non-INTSYNC output pins are
  handled, which fixes earlier patches in the series.
- [Low] This patch exposes the INTSYNC destination (input) and SYNCOUT
  source (output) pins to userspace with pin-type…
- [Low] The comment on sit9531x_intsync_stale_retry() (core.c:3323-3327)
  says it will 'return true when a source pin notification is pending'.
- [Low] The INTSYNC enable/disable paths write every register in
  intsync_config (core.c:2848-2857) as a whole byte (en_val/dis_val)…

--

dpll: sit9531x: model the inter-PLL sync line as a pair of pins

This patch registers an INTSYNC source pin and an INTSYNC destination pin
on every sit9531x DPLL. It adds the PLLB EXT-page enable and disable
sequences, plus detection of the current line owner. Resume now re-reads
the INTSYNC owner and the output delays, and notifies what changed.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 663ca5f7f0bad..f087cb88e3450 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -2794,6 +2813,529 @@ static int sit9531x_clear_notifications(struct sit9531x_dev *sitdev,

[ ... ]

> +/*
> + * The bytes Intsync_enable_disable.py writes, each register whole, to the EXT
> + * page of PLLB, the only PLL that generates INTSYNC: en_val to drive the line,
> + * dis_val to stop. They set the line's divider, which the eFuse does not hold,
> + * so a reset clears them; writing them does not change how PLLB runs.
> + */
> +struct sit9531x_intsync_reg {
> +	u8 offset;
> +	u8 en_val;
> +	u8 dis_val;
> +};
> +
> +static const struct sit9531x_intsync_reg intsync_config[] = {
> +	{ 0x2D, 0x02, 0x00 },
> +	{ 0x50, 0x08, 0x00 },
> +	{ 0x51, 0x04, 0x00 },
> +	{ 0x54, 0x02, 0x00 },
> +	{ 0x55, 0x28, 0x20 },
> +	{ 0x5C, 0x0F, 0x00 },
> +	{ 0x5D, 0xFF, 0x00 },
> +	{ 0x6C, 0xDD, 0x00 },
> +};

[Severity: Low]
Register 0x55 is 0x28 when enabled and 0x20 when disabled. Bit 5 is
therefore forced to 1 in both states and only bit 3 toggles. Do 0x55, or
any of the other listed registers, hold fields besides the INTSYNC divider?

sit9531x_intsync_enable() and __sit9531x_intsync_disable() write en_val and
dis_val as whole bytes, with no read-modify-write. A connect or disconnect
would then overwrite any other bits that the eFuse/NVM profile or another
host left in those registers.

sit9531x_intsync_page_state() also compares whole bytes:

    if (val != intsync_config[i].dis_val)
        *off = false;
    if (val != intsync_config[i].en_val)
        *on = false;

If a profile-owned bit differs, a fully configured source with the global
enable set reads as partial.

The comment says "a reset clears them", but 0x55 has a non-zero disable
value of 0x20. Nothing in the code backs up "writing them does not change
how PLLB runs" either.

The bytes come from the vendor script, so this may be fine. Could the
comment say which bits of each register belong to INTSYNC?

[ ... ]

> +/*
> + * PLLB drives the line with the enable set over the whole enable pattern. The
> + * enable set over other page content, or clear over the whole pattern, is a
> + * partial source, not reported as the source. With neither, as after a reset,
> + * no PLL drives it. Caller must hold sitdev->multiop_lock.
> + */
> +int sit9531x_intsync_src_detect(struct sit9531x_dev *sitdev)
> +{

[ ... ]

> +	sitdev->intsync_src = pll;
> +	sitdev->intsync_partial = !enabled || !on;

[Severity: Medium]
Suppose a pre-probe blob or another I2C host programs INTSYNC from PLLB
with a valid divider other than the script bytes. The part drives the line,
but this code records it as partial. Does that affect only reporting?

For a partial record, sit9531x_intsync_driven() returns false unless a PLL
is already locked to INTSYNC. sit9531x_prio_src_live() uses that result:

    if (index == SIT9531X_INTSYNC_PIN_ID)
        return sit9531x_intsync_driven(sitdev);

That result feeds sit9531x_prio_top_live(), sit9531x_prio_activesel_pick()
and sit9531x_reselect(). Consider a destination PLL that lists INTSYNC at
top priority but is not yet locked to it. When its table is committed or
reselected, could a lower-priority live source be latched as its active
selection? The part only switches on loss of signal, so the PLL would then
stay off INTSYNC.

The PLLB source pin would also read DISCONNECTED, and every destination pin
would report NO_SIGNAL. The only recovery is a DISCONNECTED request on the
source pin, which overwrites the profile's divider with the disable pattern.

The commit message documents the partial classification. It does not
mention the effect on the active selection written to the part.

[ ... ]

> +static int __sit9531x_intsync_disable(struct sit9531x_dev *sitdev,
> +				      u8 src_pll_idx, bool restore,
> +				      bool *owner_kept, bool *touched)
> +{

[ ... ]

> +	/* A sample taken before this write can still show a lock. */
> +	for (i = 0; i < SIT9531X_NUM_PLLS; i++)
> +		if (sitdev->chan[i].routed_ref == SIT9531X_INTSYNC_PIN_ID)
> +			sitdev->chan[i].intsync_dropped = true;
> +
> +	rc = sit9531x_write_u8(sitdev, SIT9531X_REG_GLOBAL_UPDATE,
> +			       SIT9531X_SMALL_UPDATE_CMD);
> +	usleep_range(1000, 2000);
> +	if (rc)
> +		goto restore_global;

[ ... ]

> +restore_global:
> +	/*
> +	 * Finish the disable if the page holds the disable pattern; restore
> +	 * the global enable only if it still holds the enable pattern. Set
> +	 * over part of the pattern, the enable may drive the line, so it stays
> +	 * clear.
> +	 */
> +	if (restore) {
> +		bool off, on;
> +
> +		if (!in_window &&
> +		    sit9531x_write_u8(sitdev,
> +				      SIT9531X_REG(ext_page,
> +						   SIT9531X_PLL_REG_DEBUG),
> +				      SIT9531X_PLL_DEBUG_UNLOCK)) {
> +			if (owner_kept)
> +				*owner_kept = true;
> +			goto relock;
> +		}
> +		if (sit9531x_intsync_page_state(sitdev, ext_page, &off, &on) ||
> +		    (!off && !on)) {
> +			if (owner_kept)
> +				*owner_kept = true;
> +			goto relock;
> +		}
> +		if (off) {
> +			rc = sit9531x_pll_small_update(sitdev, src_pll_idx);
> +			if (rc && owner_kept)
> +				*owner_kept = true;
> +			goto relock;
> +		}
> +	}

[Severity: Medium]
Can this return 0 when the page-0 small update failed? Take PLLB in the
partial state "global enable set over the whole disable pattern", and a
DISCONNECTED request on its source pin:

  write SIT9531X_REG_INTSYNC_GLOBAL with the enable cleared  -> ok
  write SIT9531X_REG_GLOBAL_UPDATE                           -> fails
  goto restore_global (in_window is false)
  reopen the debug window, sit9531x_intsync_page_state()     -> off
  if (off): rc = sit9531x_pll_small_update()                 -> 0

The original GLOBAL_UPDATE error is overwritten here. The page-0 small
update, which the code's own comment says "applies the global enable", is
not reissued in this branch. The restore && was_enabled branch does reissue
it.

sit9531x_dpll_intsync_src_state_on_dpll_set() then takes this path:

    if (changed && !rc) {
        sitdev->intsync_src = state == DPLL_PIN_STATE_CONNECTED ?
                              sitdpll->id : -1;
        sitdev->intsync_partial = false;
    }

sit9531x_intsync_readback() reads SIT9531X_REG_INTSYNC_GLOBAL, which holds
the written but unapplied clear, and so confirms there is no source.
Userspace sees a successful disconnect, but the old enable stays applied
until some unrelated page-0 small update. With the partial record gone,
PLLB's destination pin can also be made SELECTABLE.

Overwriting rc seems right only when GLOBAL_UPDATE succeeded and a later
step failed. Should the off branch reissue GLOBAL_UPDATE, or keep the
original error when GLOBAL_UPDATE was the step that failed?

[ ... ]

> +/*
> + * Re-read a stale sync source record; return true when a source pin
> + * notification is pending. Caller must hold sitdev->multiop_lock.
> + */
> +static bool sit9531x_intsync_stale_retry(struct sit9531x_dev *sitdev)
> +{
> +	if (sit9531x_intsync_refresh(sitdev))
> +		return false;
> +
> +	if (!sitdev->intsync_ntf_pending)
> +		return false;
> +	sitdev->intsync_ntf_pending = false;
> +
> +	return true;
> +}

[Severity: Low]
The comment says this returns true when a source pin notification is
pending. The core.h kernel-doc for @intsync_ntf_pending says "the poll must
send a source pin notification".

The function returns false on any sit9531x_intsync_refresh() failure,
before it looks at intsync_ntf_pending. Some notifications are owed because
dpll_pin_change_ntf() failed, in sit9531x_drive_pins_ntf() or in the error
path of sit9531x_dpll_intsync_src_state_on_dpll_set(). While intsync_stale
stays set and the EXT-page scan keeps failing, those are held back.

The flag is not cleared, so the notification is delayed rather than lost.
Should the code or the two comments change so they agree?

[ ... ]

> @@ -3910,26 +4465,19 @@ static void sit9531x_dev_periodic_work(struct kthread_work *work)
>  	 * by the reads or asserts INTRB again, and the IRQ queues a tick.
>  	 */
>  	rc = sit9531x_clear_notifications(sitdev, &latched);
> -	if (rc)
> -		dev_warn_ratelimited(sitdev->dev,
> -				     "Failed to clear notifications: %d\n",
> -				     rc);
> -	/*
> -	 * The latches are W1C; left set, they keep INTRB asserted. Clear them
> -	 * before the state reads: a latch set after the clear is either seen
> -	 * by the reads or asserts INTRB again, and the IRQ queues a tick.
> -	 */
> -	rc = sit9531x_clear_notifications(sitdev, &latched);
>  	if (rc)
>  		dev_warn_ratelimited(sitdev->dev,
>  				     "Failed to clear notifications: %d\n",
>  				     rc);

[Severity: Low]
This isn't a bug, but it removes the duplicated
sit9531x_clear_notifications() call and its copied comment. The duplicate
was already present after "dpll: sit9531x: add support to adjust output
phase". The commit message doesn't mention the removal, and it is unrelated
to INTSYNC.

Could this be squashed into the patch that introduced the duplicate, or at
least noted in the commit message?

[ ... ]

> @@ -4417,13 +4971,13 @@ static bool sit9531x_dpll_pin_is_registrable(struct sit9531x_dpll *sitdpll,
>  		if (index == SIT9531X_MAX_INPUTS)
>  			return true;
>  		if (index == SIT9531X_INTSYNC_PIN_ID)
> -			return false;
> +			return true;

[Severity: Medium]
Both INTSYNC pins are now registered on all four DPLLs, with no check of
sitdpll->id. Is that intended for the destination pin?

The commit message says the input pin goes "on each destination". The
comment above SIT9531X_INTSYNC_PIN_ID in core.h says:

 * INTSYNC, the inter-PLL sync line, is two pins: an input pin on the PLL that
 * locks to it, numbered after the inputs and the xtal, and an output pin on the
 * PLL that drives it, numbered after the outputs.

Only PLLB can generate the line (SIT9531X_INTSYNC_SRC_PLL), so PLLB's
destination pin never has a usable signal. It is DISCONNECTED while PLLB
drives the line, and when PLLB isn't driving it nothing is.

sit9531x_dpll_intsync_dst_state_on_dpll_set() still accepts SELECTABLE on
PLLB when no source is recorded. That puts a never-driven source into
PLLB's priority table. A later CONNECTED request on PLLB's source pin then
fails with -EBUSY.

The shared source pin advertises DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE in
sit9531x_pin_props_get(). Yet sit9531x_dpll_intsync_src_state_on_dpll_set()
always returns -EOPNOTSUPP for CONNECTED on PLLA, PLLC and PLLD.

Registered pins become uAPI, so removing them later would make them vanish
for userspace. Would it be better to skip the destination pin on PLLB, and
possibly to register the source pin only on PLLB?

>  
>  		return sit9531x_input_pin_is_registrable(sitdev, index);
>  	}
>  
>  	if (index == SIT9531X_INTSYNC_OUT_PIN_ID)
> -		return false;
> +		return true;

[Severity: Low]
This makes both pins visible to userspace. sit9531x_pin_props_get() in
prop.c gives both the DPLL_PIN_TYPE_INT_OSCILLATOR type:

    if (sync_in) {
        /* INTSYNC destination: a reference the PLL can lock to. */
        props->dpll_props.type = DPLL_PIN_TYPE_INT_OSCILLATOR;
    ...
    } else if (sync_out) {
        /* INTSYNC source: driving it is not a reference selection */
        props->dpll_props.type = DPLL_PIN_TYPE_INT_OSCILLATOR;

Documentation/netlink/specs/dpll.yaml documents int-oscillator as "device
internal oscillator". INTSYNC is a divided clock from PLLB, and it has a
signal only while PLLB drives it or a PLL is locked to it. The commit
message describes the type as "a clock made inside the device other than an
NCO", which the spec does not say.

Each DPLL also ends up with two INT_OSCILLATOR inputs, the XO and INTSYNC,
which only their labels tell apart. No other in-tree driver gives an output
pin the oscillator type.

The ice driver already uses INT_OSCILLATOR loosely, and no existing type
fits better. The pin type can't change once it is released, though. Would
it be worth proposing a documented type for an internal PLL-derived line?

[ ... ]

> @@ -5082,13 +5663,21 @@ static int sit9531x_resume(struct device *dev)
>  	for (i = 0; i < sitdev->info->num_outputs; i++) {
>  		struct sit9531x_out *out = &sitdev->out[i];
>  		u8 hiz_mask = out->hiz_mask, hiz_state = out->hiz_state;
> -		bool enabled = out->enabled;
>  		bool routed = out->routed;
>  		u8 pll_idx = out->pll_idx;
>  
> +		if (out->enabled)
> +			outs_was |= BIT(i);
> +		/* The mute state of a request left unconfirmed is unknown */
> +		if (out->state_stale)
> +			outs_unread |= BIT(i);
>  		rc = sit9531x_out_state_fetch(sitdev, i);
> -		/* A muted output keeps the Hi-Z record taken before the mute */
> -		if (rc || (!enabled && !out->enabled)) {
> +		/*
> +		 * A muted output keeps the Hi-Z record taken before the mute,
> +		 * also one whose state before the suspend was not confirmed
> +		 */
> +		if (rc || (((outs_unread & BIT(i)) || !(outs_was & BIT(i))) &&
> +			   !out->enabled)) {
>  			out->hiz_mask = hiz_mask;
>  			out->hiz_state = hiz_state;
>  		}

[Severity: Low]
This isn't a bug, but resume also changes how regular output pins are
handled. These changes look like fixes to earlier patches in the series:

- The Hi-Z record is now also kept for an output that had state_stale set
  before suspend and reads muted after resume. The old condition was
  rc || (!enabled && !out->enabled). This changes which pads a later unmute
  drives.

- sit9531x_drive_pins_ntf() now notifies output pins in
  (outs_was ^ outs_now) | outs_unread | outs_moved. The old resume sent no
  output notifications, so a mute change over suspend went unreported. That
  gap dates from "dpll: sit9531x: implement output pin state on a DPLL".

- Output delays are now re-read on resume. "dpll: sit9531x: add support to
  adjust output phase" never did that.

The commit message partly covers this ("Resume reads the line owner and
output delays again and notifies what changed"). It does not mention the
Hi-Z rule change, and none of these changes is described as a fix. Could
they be split out, or folded into the patches they fix?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
