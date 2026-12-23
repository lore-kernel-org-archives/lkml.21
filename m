Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797999073;
	b=FiwHpXWC7XxYFZYD6vVgV4n0eSftNzixMDIueCBIgWlq49b4P+uQ6zFCnbdk4DEcAlIa
	 R4qjUfcSLsk/7GrocK7j4ZHtnzz9NaYUPDnWtCYLSrivB2pCTcO2uP1WKnn+HhRoEiOsO
	 v46PA6mEvfkvJNaveRkicRE0MbBWnlEIgz00i899DiHT7WFvF7Q6ugGf6Hdh7g+iWxzD5
	 luQXJF0DdbMVgzbjGPHbtW/+wj+dmq402dIoA7Ancl0nx3nSOfp0EtQKpZVPlpFaFe/ON
	 XnGFkgeGdqn9kfAfWQ5ZHG/gW1Fww4gh+dfOBOdZDEgkJAXj20xARGkvfFdZTWIRfCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797999073;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UY6D2wJ8bOsyXSlB3EBWsB6tCm+daKcPxaEi08Q+LcU=;
	b=GQ5CRJlBbgxoaM7k2jgmACNJZ/QaUDudL7pjlzZl4dTmakSLrvmoR5UjFxpqOxdAtqzU
	 X0rXeYgV6IjDVSanvQqRpRLehNMJHCRZ7kl8ph0LY/4xsL0wtMLS8LR62fKYu6c/FIXyy
	 UrR5Ft73xBS/WsmE+yW3Bl+iFyNrZUU8LbAw41cQy/k5pV5oF+M+hUbAO/uW/zR7CyjxM
	 pUgeE8MIr2FpGyQm0cZ1ZMIyT9ET19FcjVZkGU834f5f8V6xV7S7qtoazYLauKlnAyNrT
	 4iYZWryqtdwRO1c0/xV2fPyMb5wh58K9eCp+KuweRk9Ky/8VmwPjeOUxDuk2FSJPcGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjzU9doq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4DB2606A684;
	Wed, 23 Dec 2026 04:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjzU9doq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DDEF1F000E4;
	Wed, 23 Dec 2026 04:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797999073;
	bh=UY6D2wJ8bOsyXSlB3EBWsB6tCm+daKcPxaEi08Q+LcU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VjzU9doqBUANKqIUVfc7uwZ0HDAjo6mtFU/jRuXIKImoMYvqS8E10vqF+FZBGiIRX
	 L3bEf3zxROlkRbzEksWO0O+tuQnr9Ijr3zB4lsipvwgZ3FF+GVL8HScz0o8VLn9YgY
	 9X3PPUZb2OgrmtMDBk5u/CyXqrptQ5rBSE3pEQT/ND+qaxCom9ihk5W0TMWuZHfeFm
	 ajNVsEkeWCMQhzB9zn3jm/YYEhmoP2f27zVgeQm75VeaMblmU/B7Xg6Y858NPVvWMC
	 Hffdlt8ue+9mW0MNkBr10KmesVuNYzgbsQikPNvXjKP8K4WhQDVvnctLRAiEu7sSEP
	 XAhwI3g9ACaMQ==
Subject: Re: [PATCH net-next v19 11/13] dpll: sit9531x: add support to adjust
 output phase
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
Date: Wed, 23 Dec 2026 04:11:11 +0000
Message-ID: <179799907166.179043.5147956884311481692@kernel.org>
In-Reply-To: <20261218225925.63198-12-arouhi@sitime.com>
References: <20261218225925.63198-12-arouhi@sitime.com>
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

- [Medium] dpll: sit9531x: sit9531x_output_freq_set() rollback can
  corrupt divo_old
- [Medium] dpll: sit9531x: sit9531x_dev_stop() skips pending flushes
  before flush undo
- [Low] The output pins advertise DPLL_A_PIN_PHASE_ADJUST_GRAN = 1 ps,
  but the hardware does not have a 1 ps grid.

--

dpll: sit9531x: add support to adjust output phase

This adds phase_adjust_get and phase_adjust_set for sit9531x output pins.
The delay is programmed as a count of VCO cycles plus a 3-bit field of
30 ps steps. Pending re-times and flushes after a rate change, and failed
writes, are retried from the poll and at removal.

> diff --git a/drivers/dpll/sit9531x/prop.c b/drivers/dpll/sit9531x/prop.c
> index bae64abaea937..9540cc45932c5 100644
> --- a/drivers/dpll/sit9531x/prop.c
> +++ b/drivers/dpll/sit9531x/prop.c

[ ... ]

> @@ -194,6 +195,24 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,
>  		props->dpll_props.capabilities =
>  			DPLL_PIN_CAPABILITIES_STATE_CAN_CHANGE;
>  		curr_freq = 0;
> +
> +		/*
> +		 * A delay fits one output period, which a rate change moves;
> +		 * the core keeps pin limits fixed, so a known running rate and
> +		 * the listed rates give the range below, the longest period,
> +		 * and a request beyond the running period is refused.
> +		 */
> +		props->dpll_props.phase_range.min =
> +			-SIT9531X_OUT_PHASE_ADJ_MAX_PS;
> +		props->dpll_props.phase_range.max =
> +			SIT9531X_OUT_PHASE_ADJ_MAX_PS;
> +		/*
> +		 * The grid is whole VCO cycles plus 30 ps steps. A VCO period
> +		 * is rarely a whole number of ps, so no phase_gran fits; a
> +		 * request within the output period goes to the nearest grid
> +		 * point, and the getter reports what was programmed.
> +		 */
> +		props->dpll_props.phase_gran = 1;

[Severity: Low]
Should phase_gran be left at 0 here instead of 1?

The dpll.yaml spec defines phase-adjust-gran as "Granularity of phase
adjustment, in picoseconds. The value of phase adjustment must be a
multiple of this granularity." The comment just above says no
granularity fits the grid. sit9531x_output_phase_encode() rounds every
request to the nearest coarse/fine point, so a set of X ps can read back
as some other value.

dpll_msg_add_pin_props() only sends the GRAN attribute when phase_gran is
non-zero, and the core skips the multiple check when it is 0. With 0 the
driver would accept exactly the same requests, and the pin would not
advertise 1 ps resolution.

The advertised range has a similar mismatch. When no
supported-frequencies-hz is listed, ranges[0].min is 1 Hz, so max_ps
comes out as 1e12 - 1. That is above S32_MAX, so the pin keeps
advertising +/-S32_MAX ps (about +/-2.1 ms). But
__sit9531x_output_phase_adjust_set() in core.c refuses anything at or
above the running period:

	if (!retime &&
	    abs(phase_ps) >= mul_u64_u64_div_u64(divo, 1000000000000ULL, fvco))
		return -ERANGE;

sit9531x_dpll_output_pin_phase_adjust_set() then turns this into -EINVAL
with "Phase adjust is longer than the output period". At a 10 MHz running
rate, every request above 100000 ps is refused, even though it is inside
the advertised [min, max].

Looking only at the published pin attributes, is there a way for userspace
to tell which values will be accepted, or which can actually be reached?

[ ... ]

> @@ -355,6 +374,21 @@ sit9531x_pin_props_get(struct sit9531x_dev *sitdev,
>  		ranges[j++] = f;
>  	}
>  
> +	/* An unknown running rate leaves a delay read unfolded: no bound */
> +	if (j > 0 && dir == DPLL_PIN_DIRECTION_OUTPUT && !xo &&
> +	    index < sitdev->info->num_outputs && sitdev->out[index].freq) {
> +		u64 lo = sitdev->out[index].freq, max_ps;
> +
> +		for (i = 0; i < j; i++)
> +			lo = min(lo, ranges[i].min);
> +		/* A delay read at any of these rates is within its period */
> +		max_ps = div64_u64(1000000000000ULL, lo) - 1;
> +		if (max_ps < SIT9531X_OUT_PHASE_ADJ_MAX_PS) {
> +			props->dpll_props.phase_range.min = -(s32)max_ps;
> +			props->dpll_props.phase_range.max = max_ps;
> +		}
> +	}

[ ... ]

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -2077,26 +2542,103 @@ int sit9531x_output_freq_set(struct sit9531x_dev *sitdev, u8 out_idx,
>  		return rc;
>  
>  	rc = sit9531x_output_divo_write(sitdev, out_idx, divo, &back);
> -	/* NVM update and loop lock */
> -	ret = sit9531x_prg_commit(sitdev);
> -	if (!rc)
> +	landed = !back && !out->divo_torn;
> +	divo_in = !rc;
> +	if (!rc && retime) {
> +		rc = sit9531x_output_phase_bytes_write(sitdev, out_idx,
> +						       new_bytes, old_bytes,
> +						       &bytes_back);
> +		if (rc) {
> +			divo_back = bytes_back &&
> +				!sit9531x_output_divo_write(sitdev, out_idx,
> +							    old_divo, &back);
> +			landed = !divo_back;
> +		} else {
> +			bytes_in = true;
> +		}
> +	}
> +	/* Leave PRG_CMD; the bank update only for a divider that changed */
> +	ret = landed ? sit9531x_prg_commit(sitdev) :
> +		       sit9531x_prg_relock(sitdev);
> +	if (landed && divo_in)
>  		sit9531x_output_divo_unapplied(sitdev, out_idx, old_divo);
>  	if (ret && !rc)
>  		rc = ret;
> -	if (rc)
> +	if (rc) {
> +		/* A divider written back keeps the delay held for it */
> +		s32 delay = out->divo_torn ? held : phase_adj;
> +
> +		if (bytes_in ||
> +		    (encoded && !retime && divo_in && out->retime_pending)) {
> +			/* The bytes wait for their small-change update */
> +			out->retime_ps = delay;
> +			out->retime_pending = true;
> +			out->phase_stale = true;
> +		} else if (encoded && !retime && divo_in) {
> +			out->phase_adj = delay;
> +			out->phase_armed = delay != 0;
> +			out->phase_stale = false;
> +			out->phase_none = false;
> +		} else if (retime && landed) {
> +			out->retime_ps = held;
> +			out->retime_pending = true;
> +			out->phase_stale = true;
> +		} else if (encoded && landed) {
> +			out->phase_stale = true;
> +		} else if (beyond && landed) {
> +			out->phase_stale = true;
> +		}
> +		if (landed)
> +			chan->flush_pending = true;
>  		return rc;
> +	}
> +
> +	/*
> +	 * The delay bytes take the small-change update, then the flush: bytes
> +	 * written now, or a pending delay whose bytes the part already holds.
> +	 */
> +	if (bytes_in || (out->retime_pending && encoded)) {
> +		ret = sit9531x_outsys_debug_open(sitdev);
> +		if (!ret) {
> +			ret = sit9531x_write_u8(sitdev,
> +						SIT9531X_REG_PRG_DIR_GEN,
> +						SIT9531X_SMALL_UPDATE_CMD);
> +			sit9531x_outsys_debug_close(sitdev);
> +		}
> +		owed = ret != 0;
> +	}
>  
> -	/* Flush the output phase so the new DIVO starts aligned */
>  	rc = sit9531x_output_phase_flush(sitdev, pll_idx);
> -	if (rc) {
> +	if (chan->flush_pending)
>  		dev_warn(sitdev->dev,
> -			 "out%u: rate changed but the divider phase was not realigned (%d)\n",
> +			 "out%u: rate changed but the divider phase was not realigned (%d), the poll retries it\n",
>  			 out_idx, rc);
> -		rc = 0;
> +	else if (rc)
> +		dev_warn(sitdev->dev,
> +			 "out%u: rate changed, the flush left something to put back (%d)\n",
> +			 out_idx, rc);
> +	if (encoded) {
> +		out->phase_adj = phase_adj;
> +		out->phase_armed = phase_adj != 0;
> +		out->phase_stale = false;
> +		out->phase_none = false;
>  	}
>  
> -	sitdev->out[out_idx].freq = div64_u64(fvco + divo / 2, divo);
> -	sitdev->out[out_idx].freq_stale = false;
> +	/*
> +	 * A delay beyond the range was not re-timed and now decodes against the
> +	 * new divider.
> +	 */
> +	if (beyond)
> +		out->phase_stale = true;
> +
> +	out->freq = div64_u64(fvco + divo / 2, divo);
> +	out->freq_stale = false;
> +	/* Not latched: the poll writes the delay again, then the update */
> +	out->retime_pending = owed;
> +	if (owed) {
> +		out->retime_ps = phase_adj;
> +		out->phase_stale = true;
> +	}
>  
>  	return 0;
>  }

[Severity: Medium]
Can the put-back of old_divo here record the wrong divider in
out->divo_old?

By this point the first sit9531x_output_divo_write() has put the new
divo in the DIVO registers and cleared out->divo_torn. No bank update
has been issued yet, so the output still runs old_divo. When the
phase-bytes write then fails and rolls back cleanly, the second
sit9531x_output_divo_write() call reads its old_bytes from the
registers. Those now hold the new divo, not old_divo.

Suppose that second write fails partway and its rollback fails too.
The torn path in sit9531x_output_divo_write() finds divo_torn clear,
stores old_bytes (the rejected divider) in out->divo_old, and sets
divo_torn and bank_pending. divo_back is false, so landed stays true.
sit9531x_prg_commit() then writes out->divo_old back and issues the
bank update. That latches the rate this call is about to report as
failed, instead of the one the output was running.

If sit9531x_prg_commit() fails before it reaches this output, the
wrong value also sticks. sit9531x_output_divo_unapplied() returns
early because divo_torn is already set, so the real old_divo never
replaces it. From then on sit9531x_output_divo_read() reports the
rejected divider, and the next sit9531x_prg_retry() commits it.

Should the put-back path set out->divo_old to old_divo explicitly when
it tears? Or should it take the running divider as an argument rather
than reading it back from the registers?

[ ... ]

> @@ -3433,8 +4194,37 @@ static void sit9531x_dev_stop(struct sit9531x_dev *sitdev)
>  		if (sitdev->loops_open)
>  			dev_warn(sitdev->dev,
>  				 "output loops left unlocked at removal\n");
> -	} else if (sitdev->outsys_key_pending) {
> +	}
> +	for (i = 0; i < sitdev->info->num_outputs; i++) {
> +		if (!sitdev->loops_open && !sitdev->bank_pending)
> +			sit9531x_retime_retry(sitdev, i);
> +		if (sitdev->out[i].retime_pending)
> +			dev_warn(sitdev->dev,
> +				 "out%u: pending delay not applied at removal\n",
> +				 i);
> +	}
> +	/* Last: a re-time opens the debug key again */
> +	if (sitdev->outsys_key_pending)
>  		sit9531x_outsys_debug_close(sitdev);
> +	for (i = 0; i < SIT9531X_NUM_PLLS; i++) {
> +		if (!sitdev->loops_open && !sitdev->bank_pending &&
> +		    !sitdev->flush_ctrl_pending && !sitdev->flush_arm_pending)
> +			sit9531x_flush_retry(sitdev, i);
> +		if (sitdev->chan[i].flush_pending)
> +			dev_warn(sitdev->dev,
> +				 "PLL%c: output dividers left unaligned\n",
> +				 'A' + i);
> +	}
> +	sit9531x_phase_flush_undo_retry(sitdev);
> +	if (sitdev->flush_ctrl_pending)
> +		dev_warn(sitdev->dev,
> +			 "phase flush trigger source select not put back\n");
> +	for (i = 0; i < SIT9531X_NUM_PLLS; i++) {
> +		if (!(sitdev->flush_arm_pending & BIT(i)))
> +			continue;
> +		dev_warn(sitdev->dev, "PLL%c: on-demand phase flush left %s\n",
> +			 'A' + i,
> +			 (sitdev->flush_armed & BIT(i)) ? "parked" : "armed");
>  	}
>  	mutex_unlock(&sitdev->multiop_lock);
>  }

[Severity: Medium]
Is the ordering here the reverse of what the poll does?

The poll in sit9531x_dev_chan_states_update() calls
sit9531x_phase_flush_undo_retry() before its per-PLL loop. Once the
undo goes through, the pending flushes run in the same pass. Here the
loop only calls sit9531x_flush_retry() when flush_ctrl_pending and
flush_arm_pending are clear, but the undo retry runs after the loop
has finished.

Suppose an earlier sit9531x_output_phase_flush() neither fired nor
managed to undo. Then chan->flush_pending is left set together with
flush_ctrl_pending or flush_arm_pending. A pending re-time above may
call sit9531x_output_phase_flush(), which retries the undo first.
Without one, every PLL with flush_pending is skipped here and warned
about as left unaligned. The undo retry right after the loop then
succeeds on the same bus.

Running the flush would have been fine, since
sit9531x_output_phase_flush() retries the undo at its start anyway.

Would calling sit9531x_phase_flush_undo_retry() before this loop too,
and keeping the later call for an undo a flush leaves behind, match
what the poll does?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218225925.63198-1-arouhi%40sitime.com
