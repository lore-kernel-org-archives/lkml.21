Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797124251;
	b=SZPl+yEC4vAw47ca3NFgM9lu6pHrt2PiZP0AqiqprFXsqc+6z8VP7e+oPazvDs4B8Kmf
	 +T7Z8UiAEnceKtxpRxObx/poerzbKlf1D2+Qee+od7rEY6NiSzp1u4ly3dXpV8fcf2PzR
	 +JGPYI7H6EWruqHIoJEeGF8Oxpi2r8nuEIxPXEWxv+KcKvpMEMWUNPec+yOHx15CUFPPh
	 gZ7qxm2CyVzsi4ySYspXwHHBPfyx2yhr8wjahZgvR+8Ay2M1C4Hvc39BzbqWgDgEx70Y1
	 rUoFHKlddESrgHox1OK7Z9+9sGjAfxoCGJawT+sNwAZ73XBvLKQtH7sdGmYabrSNMgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797124251;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=x8x9DMX1Iy4+gQY0U/42Uf0PsFYlf48nRANhFDceft0=;
	b=ijtp+EerIz5v9JFoRRLkIhQaR0Jir205kzYixHgtkQpbKAUYMDJSSU8wbCWrKYYiWrr9
	 VqpXE2S7I1PoinIn2k+ZnYY7gR6ruyMvxA3SvrrwkN+J7W0XCl/xtDGBJ4HO1ekbZnxnD
	 q+pT+QH4i2gsBc7EgrtZT+3BuBrv8LF9E4ukzSsZUyNxe9aeVmEww3l8TUL/Iwbm4QZgw
	 UuMxpdmWzxgTrwlne8Jef/PKIrXJIEC9UCD4kHRVS7hphWNAX595iyBkXOgGaxVfm2JDf
	 aBtTBx9hf0bxvC6GPl+TAk7PVH7ti5zp91K05+EUhMP8iXlqlBEiUCSG6MjoCC6Q6/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEvhxSGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44B8606A6BD;
	Sun, 13 Dec 2026 01:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JEvhxSGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960BE1F01573;
	Sun, 13 Dec 2026 01:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797124251;
	bh=x8x9DMX1Iy4+gQY0U/42Uf0PsFYlf48nRANhFDceft0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JEvhxSGioNSgyd1skdgMp9hKyextaFVu2FAEtRiJK8hOVaDFH1RM8Lp1wvJgDxEa8
	 ErmaktjOUS2dGfAtlXRUKhNghCbFJbKe2crtHoAjqEJSj7564giwO+Y0YDEHHMwlpW
	 E1Gl0HDMVwIcr0wHwMMCCrXQoR7vlcFrD5GFr0cEUtiL0arwgzB+CkLQFJfvRY1iiQ
	 8uTTWtUs7IF7XuhVFMowpXGIe8URprnulXtyB7/x+SOWupvoJt2Iv3iN5G07avkK3i
	 t8wc5/nKByAZuv+4mKv+PGYnpjkZYAqWgkLqegkFuhE6yOg31iZq+kEFXHgAhsMAWP
	 iaD2VwPY3bSfg==
Subject: Re: [PATCH net-next v18 08/13] dpll: sit9531x: add support to get and
 set priority on input pins
From: netdev-bot+sashiko@kernel.org
To: arouhi@sitime.com
Cc: jiri@resnulli.us, ivecera@redhat.com, vadim.fedorenko@linux.dev,
 arkadiusz.kubalewski@intel.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 prabhakar.mahadev-lad.rj@bp.renesas.com, cjubran@nvidia.com,
 Oleg.Zadorozhnyi@devoxsoftware.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 13 Dec 2026 01:10:50 +0000
Message-ID: <179712425013.3136.11361322313469489966@kernel.org>
In-Reply-To: <20261211224841.8862-9-arouhi@sitime.com>
References: <20261211224841.8862-9-arouhi@sitime.com>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] dpll: sit9531x: partial channel state not marked stale on
  HO_CTRL read error
- [Low] The commit message and the code comments describe priority
  reporting on a PLL in manual input select in opposite ways, and each…
- [Low] dpll: sit9531x: spurious priority notifications after manual-to-
  auto resume

--

dpll: sit9531x: add support to get and set priority on input pins

This patch adds prio_get and prio_set callbacks for input pins on PLLs
in automatic input select, and a read-only prio_get for the XO pin. The
periodic poll now also notifies priority changes. Before each table
write, the lock state and routed source are sampled so the PLL stays on
the source it tracks.

> diff --git a/drivers/dpll/sit9531x/dpll.c b/drivers/dpll/sit9531x/dpll.c
> index 299aab217405d..abc263914de87 100644
> --- a/drivers/dpll/sit9531x/dpll.c
> +++ b/drivers/dpll/sit9531x/dpll.c

[ ... ]

> @@ -182,7 +190,7 @@ const struct dpll_device_ops sit9531x_dpll_device_ops = {
>   * CONNECTED: the one the PLL tracks or last tracked, set to the one the select
>   * register names at probe and resume; on the select pins or the indirect
>   * choice, none until the PLL first tracks one. A state request is refused. The
> - * XO pin is always CONNECTED.
> + * XO pin is always CONNECTED and reports its priority read-only.
>   */

[ ... ]

> @@ -462,6 +556,13 @@ sit9531x_dpll_xo_pin_state_on_dpll_get(const struct dpll_pin *pin,
>  static const struct dpll_pin_ops sit9531x_dpll_xo_pin_ops = {
>  	.direction_get		= sit9531x_dpll_input_pin_direction_get,
>  	.state_on_dpll_get	= sit9531x_dpll_xo_pin_state_on_dpll_get,
> +	.prio_get		= sit9531x_dpll_input_pin_prio_get,
> +};
> +
> +/* For a PLL on manual input select, which uses no priority table */
> +static const struct dpll_pin_ops sit9531x_dpll_xo_pin_manual_ops = {
> +	.direction_get		= sit9531x_dpll_input_pin_direction_get,
> +	.state_on_dpll_get	= sit9531x_dpll_xo_pin_state_on_dpll_get,
>  };

[ ... ]

> @@ -484,19 +585,82 @@ const struct dpll_pin_ops *
>  sit9531x_dpll_pin_ops_get(const struct sit9531x_dpll_pin *pin)
>  {
>  	const struct sit9531x_dev *sitdev = pin->dpll->dev;
> +	bool manual;
>  
>  	if (!sit9531x_dpll_is_input_pin(pin))
>  		return &sit9531x_dpll_output_pin_ops;
> -	if (sit9531x_dpll_is_xo_pin(pin))
> -		return &sit9531x_dpll_xo_pin_ops;
>  	/* As read at probe, before any pin is registered */
> -	if (sit9531x_chan_state_get(sitdev, pin->dpll->id)->manual_input)
> -		return &sit9531x_dpll_input_pin_manual_ops;
> -	return &sit9531x_dpll_input_pin_ops;
> +	manual = sit9531x_chan_state_get(sitdev, pin->dpll->id)->manual_input;
> +	if (sit9531x_dpll_is_xo_pin(pin))
> +		return manual ? &sit9531x_dpll_xo_pin_manual_ops :
> +				&sit9531x_dpll_xo_pin_ops;
> +	return manual ? &sit9531x_dpll_input_pin_manual_ops :
> +			&sit9531x_dpll_input_pin_ops;
> +}
> +
> +/* Caller must hold sitdev->multiop_lock. */
> +static void sit9531x_dpll_pin_snapshot(struct sit9531x_dpll *sitdpll,
> +				       const struct sit9531x_dpll_pin *pin,
> +				       enum dpll_pin_state *state,
> +				       enum dpll_pin_operstate *operstate,
> +				       u8 *prio)
> +{
> +	struct sit9531x_dev *sitdev = sitdpll->dev;
> +	u8 id = pin->id;
> +
> +	sit9531x_dpll_selection_state_get(sitdev, sitdpll, id, state);
> +	sit9531x_dpll_selection_operstate_get(sitdev, sitdpll, id, operstate);
> +	/* A PLL on manual input select reports no priority */
> +	if (sit9531x_chan_state_get(sitdev, sitdpll->id)->manual_input ||
> +	    sit9531x_input_prio_get(sitdev, sitdpll->id,
> +				    sit9531x_input_hw_src(id), prio))
> +		*prio = pin->prio;
> +}

[Severity: Low]
For a PLL on manual input select at probe, sit9531x_dpll_pin_ops_get()
registers its input pins with sit9531x_dpll_input_pin_manual_ops and
its XO pin with sit9531x_dpll_xo_pin_manual_ops, neither of which has
a .prio_get. sit9531x_dpll_pin_baseline() sees chan->manual_input at
registration and never fills in pin->prio, so it stays at 0.

Suppose a profile reload over suspend moves that PLL to automatic
select. sit9531x_resume() warns and keeps the callbacks registered at
probe, so dpll_msg_add_pin_prio() still leaves DPLL_A_PIN_PRIO out for
these pins. However, sit9531x_dpll_pin_snapshot() and
sit9531x_dpll_xo_prio_update() only test chan->manual_input. That is
now false, so they start taking the priority from
sit9531x_input_prio_get().

On the first poll after resume, sit9531x_dpll_changes_check() then
sees a priority change on each such pin, for instance 0 -> 10 for an
unlisted source or the OCXO. It logs the change, sets pin->ntf_pending
and sends dpll_pin_change_ntf(). Any later rewrite of the table from
outside the driver does the same. Userspace gets change notifications
for pins whose replies carry no priority at all.

This needs the mode flip that resume already asks the admin to fix by
rebinding, so it is minor. Would it make sense to key the priority
tracking off the callbacks the pin was registered with? For example,
skip it when pin->ops has no prio_get, rather than relying on the
current value of chan->manual_input.

[Severity: Low]
The commit message says:

  A PLL on manual input select reports the kept priority.

Does that hold for a PLL that is already on manual input select at
probe? For that PLL, sit9531x_dpll_pin_ops_get() returns
sit9531x_dpll_input_pin_manual_ops or sit9531x_dpll_xo_pin_manual_ops.
Neither table has a .prio_get, so dpll_msg_add_pin_prio() returns early:

drivers/dpll/dpll_netlink.c:dpll_msg_add_pin_prio() {
    ...
	if (!ops->prio_get)
		return 0;
    ...
}

As a result, no DPLL_A_PIN_PRIO is reported for those pins.

The kept priority is reported only for a PLL that was automatic at probe
and is found on manual select later, for example after resume. That
happens through the manual_input branch of
sit9531x_dpll_input_pin_prio_get(), which returns dpin->prio.

The comments are wrong in the other direction.

In sit9531x_dpll_pin_snapshot(), the comment says a manual PLL "reports
no priority". For automatic-registered pins, though, prio_get does
report the pin->prio kept here.

The block comment above sit9531x_dpll_selection_state_get() now says
the XO pin "reports its priority read-only", without qualification. The
XO pin on a PLL that was manual at probe gets
sit9531x_dpll_xo_pin_manual_ops, which has no prio_get.

Could the commit message and these two comments be reworded to match
the ops chosen per probe mode? The comment above
sit9531x_prop_input_caps() in prop.c already describes this:

  An input pin is registered with all four PLLs and takes a state or
  priority request on those found on automatic input selection at probe.

[ ... ]

> diff --git a/drivers/dpll/sit9531x/core.c b/drivers/dpll/sit9531x/core.c
> --- a/drivers/dpll/sit9531x/core.c
> +++ b/drivers/dpll/sit9531x/core.c
> @@ -847,6 +882,16 @@ static int sit9531x_prio_table_commit(struct sit9531x_dev *sitdev, u8 pll_idx,
>  	memcpy(back, chan->table_pending ? chan->table_back : chan->prio_srcs,
>  	       sizeof(back));
>  
> +	/*
> +	 * Sample the lock state and the routed source for the pick before the
> +	 * forced holdover changes them.
> +	 */
> +	if (!empty) {
> +		rc = sit9531x_chan_lock_fetch(sitdev, pll_idx);
> +		if (rc)
> +			return rc;
> +	}
> +
>  	/*
>  	 * Treat a forced holdover as set by this driver only when the table is
>  	 * empty, when the driver kept it for an empty table, or when a release

[Severity: Medium]
sit9531x_chan_lock_fetch() stores its sample straight into the channel:
chan->active, chan->locked, chan->mode, chan->routed_ref,
chan->inner_lol and chan->ho_freeze, and chan->manual_ref on a manual
PLL. It does not touch chan->ho_valid or chan->stale. Only
sit9531x_chan_state_fetch() fills in ho_valid and clears stale, after
its own further reads succeed.

In sit9531x_prio_table_commit() this sample is taken and then
SIT9531X_PLL_REG_HO_CTRL is read. If that read fails, the function
returns rc directly rather than going through the out: label, which
re-reads the state and sets chan->stale if that fails. The channel is
left with a new lock, freeze and routed-source sample next to the
ho_valid of the previous one. chan->stale is still false from the
last good fetch. The callers do not mark the channel stale on error
either: sit9531x_prio_table_apply() (used by
sit9531x_input_prio_set(), _add() and _remove()) and
sit9531x_reselect().

Until the next poll succeeds, sit9531x_dpll_lock_status_get() can then
report a status mixed from the two samples, for example LOCKED versus
LOCKED_HO_ACQ, or HOLDOVER versus UNLOCKED. ho_valid no longer
belongs to the same moment as locked and ho_freeze. The new @stale
kernel-doc in core.h says such a partial sample is not reported.

Could this error path set chan->stale? Alternatively, the lock sample
could be taken after the HO_CTRL read, which does not force holdover
yet. Sampling into locals and storing them together with ho_valid
would also keep the fields consistent. Which would you prefer?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211224841.8862-1-arouhi%40sitime.com
