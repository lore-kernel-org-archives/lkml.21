Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358611;
	b=CcXaou6M9EDqPm0NdMN45HqbzgsvnT9uaYjiIMWxQx5KcsFIJPBvGugZwU6O3vWfSlMy
	 DJf3mcg+EZkMBkOoVtu/cOOH8Ck9DqGqdwzNxTzuzuEwyUXJOdhgw+o9cBZjEweXcfBNn
	 w2Dww0vq/p+br3VAh0+3FvHilwrPN19lzxVQQ4r8SWeKXr8MCnsCmsdFXmrrgbjqGBKYt
	 8G64swItmPsyijPdhpsUM1tTYJREbLN6iubUBeHKbXJs8mOfCTZOcgcxcPL4nq7VtvSjN
	 KZHQqFHx6GkYQ2vn1xvg7QlLsbOk4/LzXAEDAsvJNTCt62dpIQvYDFxjby/4vkFrj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358611;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=A24+FxiImjiO7zqun2u3pnPmztJxJ0WBifgnVCbQoIA=;
	b=xAqh8PPSel3ZXVFHiOvfu/6jsA9+sWH0d4eQJIWkNBhqglVx9cylUnIAg9aG35ta7ceN
	 30Y2M5iYZSOepTwCyOH1HNX1V8OitS/4idfrz6O9lCwQqZZFfoIHCf5zAcZE8+e+/GHFe
	 FR5aXJqqRFhbVNiO2oeMkO0XD0eIie8sT+8TR8zBgftJHO/Q2dOWn2X8ysf71JC1GsSOJ
	 BrMR93YmVw1LbPZwmEoYKi+eAifgydimF9YSxkhfp39oD7FJjHR/AURqGpfDwxsiyvWKi
	 idSvHrP6dlQ8tOsYTc/3zKuXafow8YavLBsQ48FIPVMcHQL5ebDfSu8/qqT0elZD91A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiF7vOfO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3017F606A31A;
	Sun, 27 Dec 2026 08:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kiF7vOfO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A5241F000D9;
	Sun, 27 Dec 2026 08:03:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798358610;
	bh=A24+FxiImjiO7zqun2u3pnPmztJxJ0WBifgnVCbQoIA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=kiF7vOfOkjW2mSt3IsCc2CuSCwk0EiH8p4xx7SujLlf4gcdqvo0JiLlNT650MSpy3
	 PdIzi6MNobZUGQDhKia71Tpq4FDGyp9NCU9KMbv+v1RD2DDGuwK3/WUrYsWSY69DOq
	 sCxYJFKZKvjVv2XEIcX4+SNB71tdWBDAiumyg6nT4CBP4LcIjhgseaPkwBP7MvD76F
	 k5tU68MTyqk6obmA1qGL35AqpIr+inVkYakQSnaglKwHIz3rjRJsOpCGVcOW6bLvRh
	 +B5iar2muanpmCM5rMAa32ZNKVWCtZir1CpXLEVwZYshhFRGqfrNmreQq1U1xOwE9w
	 voV8j4OS6Olqg==
Subject: Re: [PATCH net] net: dsa: sja1105: unregister the PTP clock if the
 PTP reset fails
From: netdev-bot+sashiko@kernel.org
To: alexguo1023@gmail.com
Cc: olteanv@gmail.com, andrew@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Date: Sun, 27 Dec 2026 08:03:29 +0000
Message-ID: <179835860980.179043.10023916136957079237@kernel.org>
In-Reply-To: <179801222589.3130495.14977763803577291865@gmail.com>
References: <179801222589.3130495.14977763803577291865@gmail.com>
X-sashiko-severity: High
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

Critical: 0 · High: 2 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new error path in sja1105_ptp_clock_register()
  (drivers/net/dsa/sja1105/sja1105_ptp.c:920-922) calls…
- [High] sja1105_ptp_clock_register() publishes the PHC with
  ptp_clock_register() at drivers/net/dsa/sja1105/sja1105_ptp.c:911,…

--

net: dsa: sja1105: unregister the PTP clock if the PTP reset fails

This commit makes sja1105_ptp_clock_register() unregister the PHC when
sja1105_ptp_reset() fails. Previously the clock stayed registered on that
path, because sja1105_setup() skips sja1105_ptp_clock_unregister() when it
unwinds from this failure.

> diff --git a/drivers/net/dsa/sja1105/sja1105_ptp.c b/drivers/net/dsa/sja1105/sja1105_ptp.c
> index 62e0563fba259..ba7540026e63c 100644
> --- a/drivers/net/dsa/sja1105/sja1105_ptp.c
> +++ b/drivers/net/dsa/sja1105/sja1105_ptp.c

[ ... ]

> @@ -916,7 +917,11 @@ int sja1105_ptp_clock_register(struct dsa_switch *ds)
>  
>  	timer_setup(&ptp_data->extts_timer, sja1105_ptp_extts_timer, 0);
>  
> -	return sja1105_ptp_reset(ds);
> +	rc = sja1105_ptp_reset(ds);

[Severity: High]
Could the reset, the ptp_data->cmd initialization and timer_setup() all move
ahead of ptp_clock_register() instead?

The ordering predates this patch, but the patch keeps it and handles the
reset failure by unregistering a clock that is already live:

drivers/net/dsa/sja1105/sja1105_ptp.c:sja1105_ptp_clock_register() {
    ...
	ptp_data->clock = ptp_clock_register(&ptp_data->caps, ds->dev);
	if (IS_ERR_OR_NULL(ptp_data->clock))
		return PTR_ERR(ptp_data->clock);

	ptp_data->cmd.corrclk4ts = true;
	ptp_data->cmd.ptpclkadd = PTP_SET_MODE;

	timer_setup(&ptp_data->extts_timer, sja1105_ptp_extts_timer, 0);
    ...
}

sja1105_ptp_reset() doesn't use ptp_data->clock, so it looks like it could
run before registration. A reset failure could then simply return, with no
unregister call needed.

That would also close some windows where userspace can use the PHC before
setup has finished.

On a first probe, an EXTTS enable that arrives before timer_setup() calls
mod_timer() on a timer with a NULL function. The request reports success, but
does polling ever start?

If ->setup() runs again with the same sja1105_private, for example when
another switch in a multi-switch tree is removed and probed again,
timer->function still holds the old callback. mod_timer() then really queues
the timer, and timer_setup() reinitializes it while it is queued:

kernel/time/timer.c:do_init_timer() {
	timer->entry.pprev = NULL;
	timer->function = func;
    ...
}

Can this corrupt the timer wheel? If the timer fires before ptp_data->clock
is assigned, can ptp_schedule_worker() also be passed a NULL clock?

sja1105_ptp_reset() also copies the command before taking the lock:

	struct sja1105_ptp_cmd cmd = ptp_data->cmd;
	int rc;

	mutex_lock(&ptp_data->lock);

If sja1105_ptp_adjtime() switches to PTP_ADD_MODE in that gap, the reset
writes the stale PTP_SET_MODE to hardware. sja1105_ptp_mode_set() would then
skip the next mode write, so can a later adjtime delta be written as an
absolute time?

Finally, is a clock_settime() that succeeds in this window discarded by the
reset?

> +	if (rc)
> +		sja1105_ptp_clock_unregister(ds);

[Severity: High]
Can extts_timer be re-armed while sja1105_ptp_clock_unregister() is running
here, and outlive the driver's private data?

The PHC is already visible to userspace at this point, and the helper stops
the timer before it removes the user interface:

drivers/net/dsa/sja1105/sja1105_ptp.c:sja1105_ptp_clock_unregister() {
    ...
	timer_delete_sync(&ptp_data->extts_timer);
	ptp_cancel_worker_sync(ptp_data->clock);
	skb_queue_purge(&ptp_data->skb_txtstamp_queue);
	skb_queue_purge(&ptp_data->skb_rxtstamp_queue);
	ptp_clock_unregister(ptp_data->clock);
	ptp_data->clock = NULL;
}

A PTP_EXTTS_REQUEST ioctl, or an extts_enable sysfs write, could arrive in
between:

CPU0
sja1105_ptp_clock_unregister()
   timer_delete_sync(&ptp_data->extts_timer)

CPU1
ptp_extts_request()
   sja1105_ptp_enable()
      sja1105_extts_enable()
         sja1105_ptp_extts_setup_timer()
            mod_timer(&ptp_data->extts_timer, expires)

CPU0
   ptp_clock_unregister(ptp_data->clock)
   ptp_data->clock = NULL

The failing SPI bus may not prevent this. On devices other than SJA1105E/T,
sja1105_change_ptp_clk_pin_func() can return 0 without any SPI access while
cas_master is still false.

ptp_disable_all_events() doesn't seem to stop the timer either, because it
only handles pins that were assigned the EXTTS function:

drivers/ptp/ptp_chardev.c:ptp_disable_all_events() {
    ...
		if (info->pin_config[i].func == PTP_PF_EXTTS)
    ...
}

sja1105_ptp_pin defaults to PTP_PF_NONE, and ptp_extts_request() doesn't
require a pin assignment.

The timer callback then uses the clock without a check and always re-arms
itself:

drivers/net/dsa/sja1105/sja1105_ptp.c:sja1105_ptp_extts_timer() {
    ...
	ptp_schedule_worker(ptp_data->clock, 0);

	sja1105_ptp_extts_setup_timer(ptp_data);
}

Would this dereference a NULL or freed clock in softirq context? The timer
could also still be queued inside sja1105_private when devm frees it after
the probe failure.

The ordering in the helper predates this patch, and normal teardown has the
same race. However, the new error path relies on the helper, and the commit
message says "the later unwind remains safe".

Would timer_shutdown_sync() in sja1105_ptp_clock_unregister() close this?
Later mod_timer() calls would become no-ops, and each registration already
runs timer_setup() again.

> +
> +	return rc;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179801222589.3130495.14977763803577291865%40gmail.com
