Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124258;
	b=S7/rDWwp4FEjUnIVmdZVea9DJgFKjuKnNXTlngksNtXwn+EpgV+bd8qufnxjqZqDnN5o
	 RqH2Rjvy0nkGqgFZ4WhDzlHMzZIsTDM9IxVvrDBi/bH4YwHOJFAA58Z+hj3L3cxfUaPli
	 YFPadcbbZfhRxftIEMt+HYnFfAGxhRcOMhGmnNJl3XvbcsfPVP6q3glt9wa677a73c6H0
	 qXO9lKw0epMWVj42EG3me5zHinn1iZFx0C2lS95Z8ee2Y4u4RCRe4q4QMikG2sN0LMxDr
	 MThMfHuN//XspQC32v6aCa0l8AEgki6i72rnZKa6h/HJOZOtT1E8DSK9rjJHfL3kt4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124258;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=32FOT+5nPwmVGNWvS5JjnHC3Ey5Mm/VQCTu4VCHl0ZE=;
	b=wQB52gcGSJ2bV6zI6HK50l5PcqFJPeDRTjh8A3qpnBUYUN077JJwX2uF00Wdhxqdk2+r
	 VM1JSDb4wwqg+WzHwpdW0VmkQVVI45YPb2WdB8fRgFyGSc3oHnglk0cqrJbq1f0AQShib
	 zg7wnnIivi+swqh/OS8e6CNYA6S8/ow5DPX+Ta/eEf9yuNlml4XGbDQj3Mq8dcYBUAsWc
	 AGJtcQHJtpSDSxV2YXEKzkad/Ch91Lod1azXcCoUHZKeDXLdlvTpTis21K0uQ9SXMod5d
	 bqX4+EYXrplda2dr4CVL7MPUkOa46/h+T8k4SZotnLo1tCVgkxlS91zkKURgDDaPs0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kOkJ9p/j";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B043F60A3815;
	Sun, 13 Dec 2026 01:10:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kOkJ9p/j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19E291F0157D;
	Sun, 13 Dec 2026 01:10:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124258;
	bh=32FOT+5nPwmVGNWvS5JjnHC3Ey5Mm/VQCTu4VCHl0ZE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kOkJ9p/jimAVy4zg3oxe0qkF5xsIlLyog9y3W49DWi/0hcp1vs9m1HZIg53hj37CA
	 Pvga06/VrF9p6vKG2LpIUjOtzs9058zkWr3zw33QER9oRMxaWux52ypDbAQ+9PNjAH
	 4iszxZHlhd+PKlZ7CKsKWFJJXxIeWfwkrOfCwzRdfk3h1yVvRDUurGN4mgIsKHL+Ut
	 7shYlS5mvCxA2Ut39gNNgCoaJhzdEKF5ZD+KjRx5I8OOpGcXBaJNT02Ol8Vg46MVlL
	 T538MLNVfNP6HnIMigbq4YbOuL8HFc9QNbW8ptC5mkaWGuS/uoa6uz699KeDJwHEIL
	 kBZI7gHReCArQ==
Subject: Re: [PATCH net-next v18 11/13] dpll: sit9531x: add support to adjust
 output phase
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:56 +0000
Message-ID: <179712425662.3136.16085947770629842437@kernel.org>
In-Reply-To: <20261211224841.8862-12-arouhi@sitime.com>
References: <20261211224841.8862-12-arouhi@sitime.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In this patch, sit9531x_resume() does not refresh the new delay
  cache: phase_adj, phase_armed and phase_stale.
- [Low] The patch changes the existing frequency_set path, and the commit
  message does not describe the change.
- [Low] sit9531x_dpll_output_pin_phase_adjust_set() calls
  NL_SET_ERR_MSG(extack, "Phase adjust failed") whenever…
- [Low] In sit9531x_dev_chan_states_update(), sit9531x_retime_retry()
  runs for every output even when the poll's own sit9531x_prg_retry()…
- [Low] sit9531x_output_freq_set() clears out->phase_none only inside `if
  ((out->phase_stale || out->phase_none) && !out->retime_pending)`.

--

dpll: sit9531x: add support to adjust output phase

This patch adds output phase adjust support to the sit9531x driver. Each
delay is programmed into the per-output PRG_RST_DELAY registers as a
coarse VCO cycle count plus a 3-bit fine field in 30 ps steps. It is then
applied by a small-change update followed by a PLL phase flush or
restart. The rate change path now re-times a programmed delay, and the
poll and removal paths retry delays, flushes and flush undo state that
failed writes left pending.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index d0654c1fbf605..01038088487cc 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -2005,28 +2430,120 @@ int sit9531x_output_freq_set(struct sit9531x_dev *sitdev, u8 out_idx,
>  	if (rc)
>  		return rc;
>  
> +	/* The rate resolved, so a record of no delay value is out of date */
> +	if ((out->phase_stale || out->phase_none) && !out->retime_pending) {
> +		s64 phase_ps;
> +
> +		rc = sit9531x_output_phase_read(sitdev, out_idx, &phase_ps,
> +						&beyond);
> +		if (rc)
> +			return rc;
> +		out->phase_adj = phase_ps;
> +		out->phase_armed = !beyond && phase_ps;
> +		out->phase_stale = false;
> +		out->phase_none = false;
> +	}

[Severity: Low]
Can phase_none stay set after sit9531x_output_freq_set() has programmed
a valid delay? When phase_none and retime_pending are both set, this
block is skipped, and nothing later in the function clears phase_none.
The success path ends with:

	if (encoded) {
		out->phase_adj = phase_adj;
		out->phase_armed = phase_adj != 0;
		out->phase_stale = false;
	}
	...
	out->retime_pending = false;

The bytes_in branch of the error path does the same thing.

After that, sit9531x_dpll_output_pin_phase_adjust_get() sees both
retime_pending and phase_stale clear. It still returns -ENODATA because
of:

	if (none || phase_adj > S32_MAX)
		return -ENODATA;

sit9531x_dpll_output_ntf_pending() only re-reads when phase_stale is
set. So the attribute stays out of pin messages until the next phase or
rate request.

One sequence that leads here:

1. A read that found Fref * DIVN invalid sets phase_none.
2. An external DIVN or doubler change makes Fvco valid.
3. sit9531x_output_phase_adjust_set() fails its delay write and sets
   retime_pending.
4. The rate is changed before the poll's re-time succeeds.

sit9531x_output_phase_adjust_set() clears phase_none at its cache label.
Should the rate path also clear it when it caches the encoded delay?

> +
> +	/*
> +	 * The reset delay counts VCO cycles: encode the pending delay, or

[ ... ]

>  	rc = sit9531x_output_divo_write(sitdev, out_idx, divo, &back);
> -	/* NVM update and loop lock */
> -	ret = sit9531x_prg_commit(sitdev);
> +	landed = !back;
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

[Severity: Low]
The commit message doesn't seem to describe these changes to the
existing rate change path. Every frequency_set on an output now goes
through sit9531x_output_freq_set(), which reads, re-encodes and rewrites
the PRG_RST_DELAY bytes inside the divider programming window.

The rate change can now also fail for delay-related reasons before any
divider write:

- sit9531x_output_phase_read()
- sit9531x_output_phase_bytes_read()
- -EINVAL or -ERANGE from sit9531x_output_phase_encode()
- sit9531x_output_divo_read()

The bank update changed as well. Before this patch sit9531x_prg_commit()
always ran. Now a divider that did not land only gets
sit9531x_prg_relock(), with no UPDATE_NVM_BANK. Related to this,
sit9531x_output_divo_write() now starts with *back = true instead of
false.

The commit message only hints at this:

  "The poll and removal apply a delay waiting for its re-time or update"

Could it say that a plain rate change now touches the delay registers,
can fail for delay-related reasons, and skips the bank update when the
divider is rolled back?

>  	if (ret && !rc)
>  		rc = ret;

[ ... ]

> @@ -2641,6 +3292,24 @@ static int sit9531x_dev_state_fetch(struct sit9531x_dev *sitdev)
>  				"Failed to fetch output %u state: %d\n", i, rc);
>  			return rc;
>  		}
> +
> +		/*
> +		 * The profile can set a delay; read it so a request of 0 ps can
> +		 * clear it.
> +		 */
> +		mutex_lock(&sitdev->multiop_lock);
> +		rc = sit9531x_output_phase_read(sitdev, i, &phase_ps, &beyond);
> +		mutex_unlock(&sitdev->multiop_lock);
> +		sitdev->out[i].phase_none = rc == -ENODATA;
> +		if (!rc) {
> +			sitdev->out[i].phase_adj = phase_ps;
> +			sitdev->out[i].phase_armed = !beyond && phase_ps;
> +		} else if (rc != -ENODATA) {
> +			dev_err(sitdev->dev,
> +				"Failed to read output %u delay: %d\n",
> +				i, rc);
> +			return rc;
> +		}
>  	}

[Severity: Low]
Probe reads the profile's delay here. In this patch, sit9531x_resume()
only refreshes the output state:

	for (i = 0; i < sitdev->info->num_outputs; i++) {
		...
		rc = sit9531x_out_state_fetch(sitdev, i);
		...
	}

Suppose the part lost power over suspend and reloaded its profile. Would
sit9531x_dpll_output_pin_phase_adjust_get() then keep reporting the
phase_adj cached before suspend? A later sit9531x_output_freq_set()
would also re-time that cached delay based on phase_armed.

The flush and re-time bookkeeping also carries over resume unchanged:
flush_ctrl_pending, flush_arm_pending, chan->flush_pending and
retime_pending.

The last patch in the series, "dpll: sit9531x: model the inter-PLL sync
line as a pair of pins", adds this to sit9531x_resume(). It calls
sit9531x_output_phase_read() for every output without a pending re-time,
refreshes phase_none, phase_adj and phase_armed, clears phase_stale and
notifies the pins that changed.

That commit message also says pending writes stay pending on purpose,
since the driver cannot tell whether the part kept its power. The
GPIO_FUNC_CTRL1 snapshot looks fine, since the driver never changes the
OEb bits.

Could the delay re-read on resume move into this patch, so the
intermediate commits don't report a stale cache?

[ ... ]

> @@ -2946,12 +3646,21 @@ sit9531x_dev_chan_states_update(struct sit9531x_dev *sitdev)
>  	} else if (sitdev->outsys_key_pending) {
>  		sit9531x_outsys_debug_close(sitdev);
>  	}
> +	sit9531x_phase_flush_undo_retry(sitdev);
> +	for (i = 0; i < sitdev->info->num_outputs; i++)
> +		sit9531x_retime_retry(sitdev, i);
>  
>  	sit9531x_input_off_retry(sitdev);
>  	for (i = 0; i < SIT9531X_NUM_PLLS; i++) {
>  		sit9531x_table_back_retry(sitdev, i);
>  		sit9531x_ho_release_retry(sitdev, i);
>  		sit9531x_debug_back_retry(sitdev, i);
> +		/*
> +		 * A flush pulse sent into open loops may be lost when they
> +		 * re-lock; a bank update after it changes the dividers again.
> +		 */
> +		if (!sitdev->loops_open && !sitdev->bank_pending)
> +			sit9531x_flush_retry(sitdev, i);

[Severity: Low]
Should the re-time retry be gated like sit9531x_flush_retry() just
below it?

Suppose the poll's own sit9531x_prg_retry() has just failed and
bank_pending or loops_open is still set. Each output with retime_pending
still goes through
sit9531x_retime_retry()->sit9531x_output_phase_adjust_set().

phase_stale is set together with retime_pending, so same is false there,
and the call reaches:

	if (sitdev->bank_pending || sitdev->loops_open) {
		rc = sit9531x_prg_retry(sitdev);
		if (rc)
			return rc;
	}

When bank_pending is set, each of these calls re-enters PRG_CMD_STATE.
Each one ends in sit9531x_prg_relock(), which retries LOOP_LOCK and then
always does msleep(100) under multiop_lock.

Take N outputs waiting for a re-time and a bank update or loop lock that
keeps failing. Could one poll tick then run N + 1 full programming-state
retries? That would hold multiop_lock for N * 100 ms or more and block
the netlink callbacks.

sit9531x_dev_stop() has the same pattern. It calls
sit9531x_retime_retry() for every output right after its own failed
sit9531x_prg_retry().

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 895c4e067eeab..6535634b3063d 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> +/* Program the per-output PRG_RST_DELAY registers */
> +static int
> +sit9531x_dpll_output_pin_phase_adjust_set(const struct dpll_pin *pin,
> +					  void *pin_priv,
> +					  const struct dpll_device *dpll,
> +					  void *dpll_priv, s32 phase_adjust,
> +					  struct netlink_ext_ack *extack)
> +{

[ ... ]

> +	if (rc) {
> +		struct dpll_pin *dpll_pin;
> +
> +		NL_SET_ERR_MSG(extack, "Phase adjust failed");

[Severity: Low]
Does this message hide the more specific one from the core?
dpll_pin_phase_adj_set() in dpll_netlink.c reports driver failures with:

	NL_SET_ERR_MSG_FMT_WEAK(extack,
				"phase adjust set failed for dpll_id:%u",
				dpll->id);

That only fills extack when the driver left it empty.

With "Phase adjust failed" set here, all of these reach userspace with
the same text and without the dpll_id:

- -ENODEV (no valid Fvco or DIVO)
- -ERANGE
- -EINVAL
- I2C errors

The errno already explains the failure, so could the message be dropped
here?

> +		/* The core notifies only a request that succeeded */
> +		dpll_pin = READ_ONCE(dpin->dpll_pin);
> +		if (moved && dpll_pin && __dpll_pin_change_ntf(dpll_pin)) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
