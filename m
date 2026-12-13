Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124259;
	b=BJY77X4eWdmBT6rjQxgSwN2AvI6tRq8Yg/4zFjRVrC8pOVdJyVnxIlmPXJih/8CBL8Pj
	 yGLqsvIZ8SbWBQUHhDH1oNC7chV8YsELIpn8AgzwcZXCnCyRbtODYD49C/0WoSB3reOLr
	 hZHjG2WUIOGVFj+RmBdzH2s9updE/WGjKIsMgGPsY8haxX+xPE32cMiOtkbnkklQg5yte
	 5KQAgSXPt4Qw5DmFnx/N6MTFvz3AH3nMDqGw6m4GhJAIIPHl/7B3ZFDetw3vMfsir7Tye
	 jtC2dz8gNyc8yQb8FICXv6mXgTCu5RG2x4pnbCQuqDoYvI2EnuEEK86/4GALaXrmVZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124259;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dNGv5AJNGWJSAQZfRM0doH5/tRUZrIKzsBLeq4CKSUU=;
	b=XiiVTIwkO/1I7kOfoqSM0eHN0fCp7ktKazzE6or3Wjmn5q/mFMipi/lNaR3Wy1SvY58L
	 SSxxMqWEuHFTPWltelTPDwxF57/kfa7NYtDTFCr4ffNXmO0nwjG9h/9f6saB3YX9eL/Es
	 /bzAoebXge0CFbKmjTa34CKjd/hOfA09D6Q+HDH1DHmjm3B/uBRDjzmXm/CzxXbHh9zSL
	 u/9Ev5hdBgkCNZMssmRJhl9mcVTBGubH/CAgIpuPfODZTS5Z1premjJ6QuqL4jvBve93g
	 vRkg4HKPmNH4o0dQiZRqQ4FVQwi/p0G/f72x6fzz0zB13chFbaF5MRkL8QQPFSh+hhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcEh8WfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D151660A381B;
	Sun, 13 Dec 2026 01:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TcEh8WfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A154E1F01566;
	Sun, 13 Dec 2026 01:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124259;
	bh=dNGv5AJNGWJSAQZfRM0doH5/tRUZrIKzsBLeq4CKSUU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TcEh8WfBxLehRDF6Jk+YqAnxfoGpEtIUAQEe25NvpR0fNWBYkurSd8cU8AliUVLfS
	 Nu4wbOGLnFjxM6G78oCTnyxn5lTjRiugrdmw4AjJCwxn5BW4RWf+C5MvC8u5c2gLJI
	 AniU4RhvCYENkEEVZ7fgu0i6fv5FeEHJdt9dIqeunVTFZSlKzfGkuH4ap0eznVuo8O
	 DpOicKgeRf9/uxc4aMIFDy+IK4/qJwcZV3nb366oWwIr4OwbK9dupJkA9lPPsPq7JM
	 ojyaLRNYPzmJ81mCjdgpWpMyXJizped5ZxRkO1YFiQfAPcQQyyh3BoeEcrlku+NFIF
	 HO8FnnVcUrm5w==
Subject: Re: [PATCH net-next v18 12/13] dpll: sit9531x: add support to get
 phase offset on the connected input
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:58 +0000
Message-ID: <179712425817.3136.12754052964834038638@kernel.org>
In-Reply-To: <20261211224841.8862-13-arouhi@sitime.com>
References: <20261211224841.8862-13-arouhi@sitime.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] This is speculative: it depends on how the hardware behaves,
  and that cannot be checked from the code.
- [Low] dpll: sit9531x: missing break in
  sit9531x_dpll_input_pin_phase_offset_get()

--

dpll: sit9531x: add support to get phase offset on the connected input

This adds a phase_offset_get callback to the sit9531x input pins. The
offset is read from the on-chip TDC through the PLL debug window. It is
only read when the pin is the reference routed to the PLL and the PLL
drives an enabled output. Debug taps moved for a sample are put back,
and a failed restore is retried by the poll, at removal and on the probe
failure path.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 01038088487cc..663ca5f7f0bad 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -2768,6 +2794,176 @@ static int sit9531x_clear_notifications(struct sit9531x_dev *sitdev,
>  	return 0;
>  }
>  

[ ... ]

> +int sit9531x_phase_offset_read(struct sit9531x_dev *sitdev, u8 pll_idx,
> +			       s64 *phase_offset)
> +{

[ ... ]

> +	rc = sit9531x_write_pll_u8(sitdev, pll_idx,
> +				   SIT9531X_PLL_REG_DBG_READ_CODE,
> +				   SIT9531X_DBG_READ_CODE_TDC);
> +	if (rc)
> +		goto relock;
> +
> +	/*
> +	 * A status data read latches a sample and returns the previous one;
> +	 * read three times as the documented procedure does. The procedure
> +	 * leaves the status address unwritten.
> +	 */
> +	for (i = 0; i < SIT9531X_DBG_STATUS_READS; i++) {
> +		rc = sit9531x_read_pll_u8(sitdev, pll_idx,
> +					  SIT9531X_PLL_REG_DBG_STATUS_DATA,
> +					  &v);
> +		if (rc)
> +			goto relock;
> +	}

[Severity: Medium]
Does the TDC latch in this loop depend on what
SIT9531X_PLL_REG_DBG_STATUS_ADDR selects at the time?

The loop never writes the status address register. The only code in the
driver that writes it is sit9531x_chan_routed_ref_read(), and it always
selects the routed-source block:

drivers/dpll/sit9531x/core.c:sit9531x_chan_routed_ref_read() {
    ...
	rc = sit9531x_write_pll_u8(sitdev, pll_idx,
				   SIT9531X_PLL_REG_DBG_STATUS_ADDR,
				   SIT9531X_DBG_STATUS_ROUTED_SRC);
    ...
}

sit9531x_dpll_input_pin_phase_offset_get() always calls it immediately
before this function:

	rc = sit9531x_chan_routed_ref_read(sitdev, sitdpll->id, &routed);
	if (!rc && routed == dpin->id) {
		rc = sit9531x_phase_offset_read(sitdev, sitdpll->id, &offset);

As a result, every TDC sample is taken with the status address still at
0xB0. The documented procedure probably starts from a different state,
most likely the reset default.

regs.h describes the register this way:

 * The address register selects the block the data register reports. A data read
 * returns what the previous read latched; the documented procedures read it
 * three times.

Suppose the latch into DBG_DATA_0..DBG_DATA_4 follows that selection.
Could these three reads then latch the routed-source block and not the
TDC tap? DBG_DATA_0..DBG_DATA_4 would still hold an old TDC code, or one
that was never latched. That value would then be reported to user space
as a valid phase offset.

This depends on hardware behaviour that the code alone can't confirm.
Could the status address the TDC procedure expects be written before the
latch reads? If the tap latch does not depend on the status address, a
comment saying so, with a datasheet reference, would cover it.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c
> @@ -524,6 +524,112 @@ sit9531x_dpll_input_pin_prio_set(const struct dpll_pin *pin, void *pin_priv,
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
> +					 void *pin_priv,
> +					 const struct dpll_device *dpll,
> +					 void *dpll_priv, s64 *phase_offset,
> +					 struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll_pin *dpin = pin_priv;
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +	bool drives = false;
> +	u8 routed, i;
> +	s64 offset;
> +	int rc;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +
> +	/*
> +	 * Check the cache first: the core calls this for every pin of every
> +	 * DPLL in a dump. Output loops left open by a failed programming
> +	 * sequence give no closed-loop sample.
> +	 */
> +	rc = -ENODATA;
> +	if (sitdev->loops_open ||
> +	    !sit9531x_dpll_selection_active(sitdev, sitdpll, dpin->id))
> +		goto out;
> +
> +	/*
> +	 * The device can change the routed reference, so read it before and
> +	 * after the sample. A PLL with no routed, enabled output has no
> +	 * measurement.
> +	 */
> +	for (i = 0; i < sitdev->info->num_outputs; i++) {
> +		if (!sitdev->out[i].routed ||
> +		    sitdev->out[i].pll_idx != sitdpll->id)
> +			continue;
> +		if (sitdev->out[i].state_stale) {
> +			rc = sit9531x_output_state_refresh(sitdev, i);
> +			if (rc)
> +				goto out;
> +		}
> +		if (sitdev->out[i].enabled)
> +			drives = true;
> +	}
> +	rc = -ENODATA;
> +	if (!drives)
> +		goto out;
> +
> +	/*
> +	 * Read the monitors live: on loss of signal the device falls back
> +	 * without a request.
> +	 */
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
> +out:
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	/*
> +	 * A sample that could not be taken is an absent attribute; any other
> +	 * error from here fails the whole pin dump in the core.
> +	 */
> +	if (rc && rc != -ENODATA) {
> +		dev_warn_ratelimited(sitdev->dev,
> +				     "PLL%c: phase offset not sampled: %d\n",
> +				     'A' + sitdpll->id, rc);
> +		return -ENODATA;
> +	}
> +	if (rc)
> +		return rc;
> +
> +	*phase_offset = offset;
> +	return 0;
> +}
> +
>  static const struct dpll_pin_ops sit9531x_dpll_input_pin_ops = {
>  	.direction_get		= sit9531x_dpll_input_pin_direction_get,
>  	.frequency_get		= sit9531x_dpll_input_pin_frequency_get,

[Severity: Low]
Once one routed output of this PLL is found enabled, drives is set but
the loop keeps going over the remaining outputs. For any later output
routed to the same PLL with state_stale set, this calls
sit9531x_output_state_refresh() and issues I2C reads that cannot change
the outcome. All of this runs under multiop_lock and the dpll core's
lock while a pin message is being built.

There is also a functional effect. If one of those redundant refreshes
fails, rc carries the bus error to out. The sample is then dropped with
the "phase offset not sampled" warning and the callback returns
-ENODATA, even though an enabled output driven by this PLL was already
confirmed.

state_stale is left set by a failed mute or unmute in
sit9531x_output_disable() or sit9531x_output_enable(). So while the
refresh of that one output keeps failing, the phase offset of the
PLL's routed input stays absent.

Would it make sense to break out of the loop as soon as drives is set,
as the scan in sit9531x_pll_states_report() does? Or is refreshing
every stale output here intentional?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
