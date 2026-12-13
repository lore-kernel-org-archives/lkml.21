Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124256;
	b=DjfxzEeGxGc09wVpUoPShTMvaiRHt0v+eqGbRW/WKjcOvO9FgahdVQz5u/48GoLZaYWV
	 t1sHQcYx1S0cE22Ox+CBcw03SSE8gtqrKolSAjK9pJ+g4x2dd6Whn7MSZ/CElYaML/U0x
	 UaSfhoHZyzSIfwM06u8Lq2R1HcUCV8RhOADaAyIXRaI1Cfkotz2ECphKyiNh1ut86A3Pt
	 b/GbWlvJbQrDE42gTimtqVr0KN2SN95wjNGp8ur8F5ND4DIjtzn9epnwW8dUsEJLs1Sf5
	 BgnFS5ouT13wZiLyqGcHadu1U4I0k/Gyz+3dy75T+UJ4p4fpgtZHCEeoCeptAUTEELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124256;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Nyd5L9VfrxJdRe/sfuTs+BoDFmyO0xEw4VtA6C3cNzg=;
	b=sXsd7nuwYFhdBHyBdHHnX2SJeVPRiN5Pw9BbpsNL6YbOLWzkGCB/2y7l9C22N/Ya4oIF
	 DU95bUPkffJXZ0mwAN0BdmptvBfjzRrJblG2KDu7u4Nn5Vp5kP17MHDtH6sP6QM66nstd
	 8z/qNZp5ibuxv8wtDs8q3wrQgTVO7UVOktQujWTfvNZL6od/JfW1NHPOSA7wF3N0QSgj1
	 Hs7ol3zdypF6TvGfMIUGJRurJCUNDTdMeUXsvcZAWVHMQA3x3N9uJl3arLcrzwXiLVqy9
	 bstZeszetFkFI4QTc4PezORL0IfHTQ4uTQxJ0jWtbsKB3Ua4dN4jayuw8BYcWO4TREw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gb0dDhX1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91322606A6A6;
	Sun, 13 Dec 2026 01:10:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gb0dDhX1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EBCD1F0157E;
	Sun, 13 Dec 2026 01:10:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124256;
	bh=Nyd5L9VfrxJdRe/sfuTs+BoDFmyO0xEw4VtA6C3cNzg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Gb0dDhX11WB4VJ5ELjlVWEcORVigmaaG//+od/F4KJybPWz72GBnSVi6yoOg/uvAJ
	 whAxT2hukOmGnWF+OvmE7k4H+QKK30WPYrH/lY8fO0TPtOA66YWDz8ThYF7Ez5O3PG
	 4ayZeMczg7VtPiPSjnlKb3/kGPCNBJOB4x2B1Gnm/ws8+noSSRyzaGDsREQbNMhqFb
	 d5Mx5O8las1X0rv6byrIed3eUFVl0y5yZBjPOsLKfDXuEAZZOsj2AE3AxkWh0CuPtt
	 1ZReSAfe74qHVcAWbv8MLbkcSXbkJIs0qY8aTwAQV+uKT5Z6DjqHAQBiOoIM4w//D7
	 fCU3cptlg8ZHw==
Subject: Re: [PATCH net-next v18 09/13] dpll: sit9531x: add support to get and
 set frequency on pins
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:54 +0000
Message-ID: <179712425495.3136.16458880153854678096@kernel.org>
In-Reply-To: <20261211224841.8862-10-arouhi@sitime.com>
References: <20261211224841.8862-10-arouhi@sitime.com>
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

- [Medium] In sit9531x_output_phase_flush()
  (drivers/dpll/sit9531x/core.c:1545), the GPIO_FUNC_CTRL1 register…
- [Medium] dpll: sit9531x: sit9531x_output_freq_set() commits torn DIVO
  to NVM bank
- [Medium] dpll: sit9531x: sit9531x_output_freq_get() does 18 uncached
  I2C ops per get
- [Low] sit9531x_dpll_output_pin_frequency_get()
  (drivers/dpll/sit9531x/dpll.c:645) turns -ENODATA from…
- [Low] The comment in sit9531x_dpll_output_pin_frequency_set()
  (drivers/dpll/sit9531x/dpll.c:669) says the core overwrites the extack…
- [Low] The driver contradicts itself on the scope of the output-system
  debug key.

--

dpll: sit9531x: add support to get and set frequency on pins

This adds frequency_get for input pins, taking the rate from the firmware
description. Output pins get frequency_get and frequency_set, with the
rate computed as Fvco / DIVO. A set writes a new DIVO in the PRG_CMD
programming state, commits the NVM bank, re-locks the loops, and then
phase-flushes or restarts the PLL to realign the dividers.

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> index 2e7134bd749fc..b6206cc5523ed 100644
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c

[ ... ]

> @@ -1228,6 +1375,525 @@ int sit9531x_input_prio_add(struct sit9531x_dev *sitdev, u8 pll_idx,

[ ... ]

> +static int sit9531x_pll_small_update(struct sit9531x_dev *sitdev, u8 pll_idx)
> +{
> +	return sit9531x_write_pll_u8(sitdev, pll_idx,
> +				     SIT9531X_PLL_REG_SMALL_UPDATE,
> +				     SIT9531X_SMALL_UPDATE_CMD);
> +}

[ ... ]

> +	for (i = 0; i < SIT9531X_NUM_PLLS; i++) {
> +		if (i == pll_idx || !(armed_mask & BIT(i)))
> +			continue;
> +		parked |= BIT(i);
> +		rc = sit9531x_update_pll_u8(sitdev, i,
> +					    SIT9531X_PLL_REG_PHFL_CTRL,
> +					    SIT9531X_PLL_PHFL_ON_DEMAND_EN, 0);
> +		if (rc)
> +			goto unpark;
> +		rc = sit9531x_pll_small_update(sitdev, i);
> +		if (rc)
> +			goto unpark;
> +	}
> +
> +	rc = sit9531x_update_pll_u8(sitdev, pll_idx,
> +				    SIT9531X_PLL_REG_PHFL_CTRL,
> +				    SIT9531X_PLL_PHFL_ON_DEMAND_EN,
> +				    SIT9531X_PLL_PHFL_ON_DEMAND_EN);
> +	if (rc)
> +		goto disarm;
> +
> +	/*
> +	 * Write the update register whole; a read-modify-write skips the write
> +	 * while the bit still reads set from the previous command.
> +	 */
> +	rc = sit9531x_pll_small_update(sitdev, pll_idx);
> +	if (rc)
> +		goto disarm;
> +
> +	/*
> +	 * Select the in-register phase trigger; the register also holds the OEb
> +	 * bits.
> +	 */
> +	rc = sit9531x_read_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1, &ctrl);
> +	if (rc)
> +		goto disarm;
> +
> +	orig = ctrl & ~SIT9531X_DIVO_PHASE_TRIG;
> +	ctrl = orig | SIT9531X_DIVO_PHASE_SEL_REG;
> +	rc = sit9531x_write_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1, ctrl);
> +	if (rc)
> +		goto restore;
> +
> +	/*
> +	 * No delay between set and clear; one I2C transfer is longer than the
> +	 * minimum pulse width.
> +	 */
> +	rc = sit9531x_write_u8(sitdev, SIT9531X_REG_GPIO_FUNC_CTRL1,
> +			       ctrl | SIT9531X_DIVO_PHASE_TRIG);

[Severity: Medium]
What does sit9531x_output_freq_set() commit when
sit9531x_output_divo_write() fails part way? It never looks at the
back flag the write returns. Once sit9531x_prg_enter() succeeds,
sit9531x_prg_commit() is issued on every path.

Suppose a byte write fails and the rollback of an earlier byte also
fails. The volatile divider is then part old and part new, as the
dev_err() in the rollback loop says. sit9531x_prg_commit() writes
SIT9531X_UPDATE_NVM_BANK over it, so the torn value becomes the
running divider.

For example, take a 5 GHz VCO and a change from DIVO 0x14 to 0x102,
which is 250 MHz to about 19.4 MHz:

  - byte 0 (0x02) is written
  - the write of byte 1 fails
  - the rollback of byte 0 fails

The divider is then 2, and the output runs at 2.5 GHz. On an LVCMOS
output that is ten times the 250 MHz limit that
sit9531x_dpll_output_pin_frequency_set() checks for. A torn value can
also be 0.

The bank update can also fail during the same bus fault. In that case
bank_pending is set. sit9531x_prg_retry() then runs from the poll and
from sit9531x_dev_stop(). It commits the torn bytes once the bus
recovers, and no valid divider is written first.

A later patch in the series commits only when the divider landed.
That doesn't cover this case, because a failed rollback clears back
and the commit still goes out.

Elsewhere the driver keeps a torn multi-byte write from taking effect:

  - sit9531x_prio_table_commit() saves table_back for
    sit9531x_table_back_retry()
  - sit9531x_output_phase_adjust_set() skips the small update and
    records retime_pending

Should the divider get the same treatment? For example, the driver
could re-lock the loops without the bank update and record the
request for the poll to write again.

Separately, the "if (!rc) rc = rb_rc;" in the rollback loop can never
run. The rollback label is only reached with rc already set.

[Severity: Medium]
Does the hardware need time to settle between the small-update commands
above and this trigger pulse in sit9531x_output_phase_flush()? The park
of the other PLLs and the arm of the target are each applied by
sit9531x_pll_small_update(). That helper only writes the command. It
doesn't wait, and it doesn't check that the update completed.

The comment above the target's small update says the bit "still reads
set from the previous command". That suggests the update has not
finished when the I2C write completes.

Elsewhere the driver sleeps after a small update. One example is
sit9531x_prio_prg_commit():

	rc = sit9531x_write_close(sitdev, SIT9531X_REG_GLOBAL_UPDATE,
				  SIT9531X_SMALL_UPDATE_CMD);
	...
	usleep_range(1000, 2000);

It does the same after the INTSYNC global enable.

Suppose the target's arm hasn't taken effect when the pulse arrives.
Would the rewritten DIVO then keep the edge offset the flush is meant to
remove?

Suppose instead that a park hasn't taken effect. Could the pulse then
also flush the outputs of another PLL?

Only about three I2C transfers separate the last small update from the
pulse. The sequence is the same at the end of the series.

> +	if (rc)
> +		goto restore;

[ ... ]

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index abc263914de87..23e3033c15a3c 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -577,8 +619,88 @@ sit9531x_dpll_output_pin_direction_get(const struct dpll_pin *pin,
>  	return 0;
>  }
>  
> +/*
> + * Report Fvco / DIVO, or 0 Hz when the divider chain does not resolve; an
> + * error here fails the whole pin dump. A rate found outside the advertised
> + * ranges is reported as found.
> + */
> +static int
> +sit9531x_dpll_output_pin_frequency_get(const struct dpll_pin *pin,
> +				       void *pin_priv,
> +				       const struct dpll_device *dpll,
> +				       void *dpll_priv, u64 *frequency,
> +				       struct netlink_ext_ack *extack)
> +{
> +	struct sit9531x_dpll_pin *dpin = pin_priv;
> +	struct sit9531x_dpll *sitdpll = dpll_priv;
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +	int rc;
> +
> +	mutex_lock(&sitdev->multiop_lock);
> +	rc = sit9531x_output_freq_get(sitdev, dpin->id, frequency);
> +	if (rc == -ENODATA)
> +		*frequency = 0;
> +	mutex_unlock(&sitdev->multiop_lock);
> +
> +	return rc == -ENODATA ? 0 : rc;
> +}

[Severity: Medium]
Does frequency_get need to read the registers on every call?
sit9531x_output_freq_get() reads:

  - the DIVN integer, numerator and denominator in
    sit9531x_divn_static(), 9 reads on the PLL page
  - the doubler bit, 1 read on page 0
  - the 5 DIVO bytes, on page 3 or 4

With the three page selects that is 18 I2C transfers per call, all
under multiop_lock.

The core calls this for every output pin in a DPLL_CMD_PIN_GET dump,
and dpll_nl_pin_get_dumpit() holds dpll_lock across the whole pin
loop. On a 12-output SiT95316 one dump is 216 transfers. At 100 kHz
that is on the order of 80-100 ms. For that time every other DPLL
device in the system is blocked from netlink requests and
notifications. The INTRB thread and the periodic work also wait on
multiop_lock.

A rejected set costs more. These reads come to about 48 transfers:

  - the core's frequency_get before the set
  - sit9531x_get_fvco() in sit9531x_output_divo_calc()
  - the re-read after the failure

The re-read in sit9531x_dpll_output_pin_frequency_set() runs even
when sit9531x_output_divo_calc() refused the rate before any register
was written.

DIVN and the doubler are profile settings. DIVO is only written by
sit9531x_output_freq_set(). The driver already keeps
sitdev->out[].freq from probe and from a set. Later patches cache the
mute state and phase adjust the same way, with stale flags refreshed
in sit9531x_resume(). zl3073x and ice serve frequency_get from cached
state.

Could frequency_get return the cached rate? It would be refreshed
from the hardware only after a set that failed part way, or after
resume. Or can the divider change outside the driver, so that the
live read the commit message describes is needed?

[Severity: Low]
How can user space tell this 0 Hz apart from a real value?
sit9531x_output_freq_get() returns -ENODATA in several cases:

  - an unrouted output
  - a DIVO that reads 0
  - an unresolved DIVN
  - Fref * DIVN outside the VCO band, for example a PLL fed from another
    PLL

All of these become a successful DPLL_A_PIN_FREQUENCY of 0 Hz.

The pin's own properties advertise a minimum of 1 Hz in
sit9531x_pin_props_get():

	ranges[j].min = 1;

The DPLL uAPI also has no "unknown" value for the frequency attribute.

The workaround is needed because dpll_msg_add_pin_freq() in
drivers/dpll/dpll_netlink.c passes any frequency_get error straight back:

	ret = ops->frequency_get(...);
	if (ret)
		return ret;

The first patch of this series ("dpll: omit pin phase attributes the
driver has no value for") already adds -ENODATA omission for
phase_offset and phase_adjust. Its argument is that a zero can't be told
apart from a real value.

Would the same core change for frequency make the 0 Hz sentinel
unnecessary?

It would also make outputs consistent with inputs. An input with no rate
leaves the attribute out via the *_norate_ops tables. This is unchanged at
the end of the series.

> +
> +static int
> +sit9531x_dpll_output_pin_frequency_set(const struct dpll_pin *pin,
> +				       void *pin_priv,
> +				       const struct dpll_device *dpll,
> +				       void *dpll_priv, u64 frequency,
> +				       struct netlink_ext_ack *extack)
> +{

[ ... ]

> +	mutex_lock(&sitdev->multiop_lock);
> +	/*
> +	 * The advertised rates come from the mode read at probe; a rate listed
> +	 * in the firmware node or a mode changed over suspend is refused here.
> +	 * The core then overwrites this message.
> +	 */

[Severity: Low]
Is the last sentence of this comment accurate? dpll_pin_freq_set() in
drivers/dpll/dpll_netlink.c reports a frequency_set failure with:

	NL_SET_ERR_MSG_FMT_WEAK(extack,
				"frequency set failed for dpll_id:%u",
				dpll->id);

The _WEAK variant writes only when extack->_msg is still NULL. User space
therefore sees the driver's own messages: "Frequency above the 250 MHz
limit of an LVCMOS output" and "Output frequency set failed". The comment
is still there at the end of the series.

> +	if (sitdev->out[dpin->id].cmos &&
> +	    frequency > SIT9531X_OUT_FREQ_CMOS_MAX_HZ) {
> +		mutex_unlock(&sitdev->multiop_lock);
> +		NL_SET_ERR_MSG(extack,
> +			       "Frequency above the 250 MHz limit of an LVCMOS output");
> +		return -EINVAL;
> +	}

[ ... ]

> diff --git a/drivers/dpll/sit9531x/regs.h b/drivers/dpll/sit9531x/regs.h
> index 8f0e9593022a0..04723097d2b22 100644
> --- a/drivers/dpll/sit9531x/regs.h
> +++ b/drivers/dpll/sit9531x/regs.h

[ ... ]

> @@ -139,6 +141,40 @@
>   */
>  #define SIT9531X_PAGE_OUTSYS0_SLOT_MAX	5   /* slots 0-5 on Page 0x03 */
>  
> +#define SIT9531X_REG_PRG_DIR_GEN		SIT9531X_REG(0x03, 0x0F)
> +#define SIT9531X_PRG_CMD_STATE		0x01
> +#define SIT9531X_UPDATE_NVM_BANK	0x10
> +#define SIT9531X_LOOP_LOCK			0x40
> +
> +/* Debug register (same offset, per-page) */
> +#define SIT9531X_REG_OUTSYS_DEBUG		SIT9531X_REG(0x03, 0xBD)

[Severity: Low]
Which description of the debug key's scope is correct? This comment says
the debug register is per page. sit9531x_prg_relock() says the opposite:

	 * The debug key register unlocks every debug register while it holds
	 * the unlock value.

sit9531x_prg_enter() unlocks only page 3 (0x03/0xBD). However,
sit9531x_output_divo_write() writes the divider bytes for slots 6-11 on
page 4 (SIT9531X_PAGE_OUTSYS1).

If the key really is per page, would the page-4 writes be dropped?

The set path doesn't read the divider back. sit9531x_output_freq_set()
only caches the new rate:

	sitdev->out[out_idx].freq = div64_u64(fvco, divo);

It then returns 0, so the core would report success and send a
notification while the hardware keeps the old divider.

A later patch in the series says Dely_program_output.py writes "the bytes
on page 3 or 4 under the Page 3 debug key". That suggests the code is
right and the regs.h comment is wrong.

Could the regs.h comment be corrected? It is still there at the end of
the series.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
