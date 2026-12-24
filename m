Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148240;
	b=NmeqtYQUwxVxdI2Gr+w7WH02wOYKZ0WmjIg9tZuWahDrNGpJQmFO0y9Az9aPLN8U52lw
	 veK0N367sTDK/xEvwA15ZrTUyi65OKp34eJGIuba4Kl2N1TIFSFzjmePFzLsRJ9Mx2IBg
	 RIs41nLPKICinqBiC/waH/Z22Z0Tgv0KTsOHT6PdlR+IQVzWm00EhsRg0UZmPj3bEPEmr
	 KWhHL/G6iI5k5vSpAQrRn+YEJiSIlEp42L5ZPDTu8rOiZbFxXTfJ1xFPzuFNp7Yy/rGII
	 Hc8i+A155gYT4FPM3c/bLeu0WsPdzeYturMWZME9rk6keO/1KWEYD0iap8cfFuWY/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148240;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3I5qHZyodhJmiRK5bCVGl+BgtyIEMIMm8n+iJxuiea0=;
	b=Z38zCfIJhYQ1RkjYu4RD3ex0guctgqwMAvljxAH+FF8Mr3tXEz/Sn+3ix4yE2lId5T/2
	 CZxqFb8AEhWfQckyrnoxZDrQnKwM/KnLBwDHHAZv/c8rudWANFHTvmQ1tBZLwgmAxLJlZ
	 YIbEfz5xobfd8RLHfoWO8p5HT/vRnwLvZebx9I0mB4isKwvOjZQpd3pyRtMDu32KE61dK
	 cPX3+ljDh11QDLTJuSouicsNMEX4wX1eXfbrrhlVpVkzqnGIKpAAm6olbpzhoFF8K2OM6
	 FQbezu+nXWcSejP5S2Z5pbAbktpj4s791QZA245tUdR9bTiQTeSwUK+xFoRpVDzIgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I2d/Gk9Z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E0B3606A326;
	Thu, 24 Dec 2026 21:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I2d/Gk9Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30441F000DD;
	Thu, 24 Dec 2026 21:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798148239;
	bh=3I5qHZyodhJmiRK5bCVGl+BgtyIEMIMm8n+iJxuiea0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=I2d/Gk9ZTaP0ETcvSvlrabk3T2hzr/qe3xwm6ZUE46vDDLrVJDmf/QE6+erhD2zp5
	 nMAmS9uxHr482MYelaKG5X2M6T41jJJ8s/WrFJT5IrjbFMRzZwqgS8Pog+Dhhmsds7
	 hcMjI8SgP/1GSjxq1Nk+wwME42lmHSDPHWChrn/+MqsY+o0g3qlb22Cql5enGlMbaV
	 3YvrjrdYatowO+4QhgdnrREtuY8mj5/iWCIxQl2PZ3dQ/OCNl1D4WZ1YRf6usgT9Ha
	 ifdPvdju8+fiJ1lL2xogvA7AGCiT45iZseBqXakSHJo/3zoFkskVLANkHPDT/lR/2l
	 7nVBBAFIzzq3g==
Subject:
 Re: [PATCH net-next v3 2/2] net: airoha: npu: attach passive devfreq scaling
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, lorenzo@kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Thu, 24 Dec 2026 21:37:18 +0000
Message-ID: <179814823844.179043.2696919689827726622@kernel.org>
In-Reply-To: <20261222153711.369425-3-ansuelsmth@gmail.com>
References: <20261222153711.369425-3-ansuelsmth@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In drivers/net/ethernet/airoha/airoha_npu.c, the documented NPU
  clock has a fixed rate, so devfreq can never change it.
- [Medium] In airoha_npu_devfreq_probe(), the optional frequency-scaling
  feature becomes a hard probe dependency for the whole NPU.
- [Medium] net: airoha: devres_find() returns NULL in devfreq callbacks
  during teardown
- [Medium] net: airoha: use-after-free of devres ctx in
  devfreq_dev_release()
- [Low] The commit message does not explain the design: it gives no
  reason to tie NPU frequency to CPU frequency, and it misdescribes how…
- [Low] net: airoha: duplicate devm_pm_opp_of_add_table() via custom
  devres wrapper

--

net: airoha: npu: attach passive devfreq scaling

This commit adds an optional NPU clock and a passive devfreq device to the
Airoha NPU driver. The passive governor uses a cpufreq parent, so the NPU
frequency follows the CPU frequency through the device OPP table.

> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> index c3dd252b89696..c9f51d629934c 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c

[ ... ]

> +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
> +				     u32 flags)
> +{

[ ... ]

> +	rounded_rate = clk_round_rate(ctx->clk, rate);
> +	if (rounded_rate < 0)
> +		return rounded_rate;
> +	if (rounded_rate != rate)
> +		return -EINVAL;

[Severity: High]
Can this clock ever be rescaled? The binding example added by "dt-bindings:
net: airoha: npu: add clock and OPP property" uses:

    clocks = <&scuclk EN7523_CLK_NPU>;
    ...
    operating-points-v2 = <&npu_opp_table>;

with OPPs at 400/600/720 MHz.

In drivers/clk/clk-en7523.c, en7581_register_clocks() and
en7523_register_clocks() both register EN7523_CLK_NPU as a fixed-rate
clock:

    hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);

The rate is read once from REG_NPU_CLK_DIV_SEL. On EN7581 it is one of
npu7581_base[] = {800, 750, 720, 600} MHz divided by a divider.

clk_fixed_rate_ops has no determine_rate and the flags are 0, so
clk_core_round_rate_nolock() ends with:

    req->rate = core->rate;
    return 0;

That means clk_round_rate() always returns the boot rate. The
rounded_rate != rate check then rejects every OPP except the boot rate, and
clk_set_rate() is never reached. The ctx->profile.initial_freq value set in
airoha_npu_devfreq_probe() is also this fixed boot rate. It may not match
any OPP entry: 800 or 750 MHz is not in the example table.

This also looks fatal for probe, because passive governor START calls the
target callback:

airoha_npu_probe()
  airoha_npu_devfreq_probe()
    devm_devfreq_add_device()
      devfreq_add_device()
        devfreq_passive_event_handler(DEVFREQ_GOV_START)
          cpufreq_passive_register_notifier()
            devfreq_update_target(devfreq, 0L)
              airoha_npu_devfreq_target() -> -EINVAL

devfreq_add_device() returns that -EINVAL ("Unable to start governor for
the device"). airoha_npu_probe() then aborts before airoha_npu_run_firmware()
and platform_set_drvdata().

If START does succeed, every later cpufreq transition to a different NPU OPP
would fail. cpufreq_passive_notifier_call() would log "failed to update the
frequency." each time.

Does the NPU clock in clk-en7523 need rate-setting ops first (it has
base-select and divider fields)? Or does the devfreq design need to change?

> +static int airoha_npu_devfreq_probe(struct device *dev, struct clk *clk)
> +{

[ ... ]

> +	ret = dev_pm_opp_of_add_table(dev);
> +	if (ret) {
> +		devres_free(ctx);
> +		if (ret == -ENODEV)
> +			return 0;
> +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
> +	}
> +
> +	ctx->clk = clk;
> +	ctx->profile = airoha_npu_devfreq_profile;
> +	ctx->profile.initial_freq = clk_get_rate(clk);
> +	ctx->gov_data.parent_type = CPUFREQ_PARENT_DEV;

[Severity: Low]
The commit message says the NPU scales with the CPU "with the use of OPP
table and opp-required properties". Is that accurate?

The binding example OPP entries have only opp-hz, for example:

    opp-400000000 {
        opp-hz = /bits/ 64 <400000000>;
    };

Without required-opps, get_target_freq_with_cpufreq() in
drivers/devfreq/governor_passive.c falls back to linear interpolation over
the CPU min..max range:

    /* Use interpolation if required opps is not available */
    devfreq_get_freq_range(devfreq, &dev_min, &dev_max);

With CPUFREQ_PARENT_DEV, the NPU target comes only from the current CPU
frequency.

The NPU does PPE and WLAN flow offload, which moves traffic off the host
CPU. If the CPU frequency drops, could the NPU be pushed to its lowest OPP
while it is busiest?

Is there a hardware reason for tying the NPU frequency to the CPU, such as
a shared rail or bus constraint? If so, could the commit message describe
it?

> +	/* The governor can invoke the callbacks during registration. */
> +	devres_add(dev, ctx);
> +	devfreq = devm_devfreq_add_device(dev, &ctx->profile, DEVFREQ_GOV_PASSIVE,
> +					  &ctx->gov_data);
> +	if (IS_ERR(devfreq))
> +		return dev_err_probe(dev, PTR_ERR(devfreq), "failed to add devfreq\n");

[Severity: Medium]
Can this lead to a use-after-free of ctx when the devfreq device is
released late?

ctx->profile and ctx->gov_data are embedded in a devres allocation, and
the devfreq device keeps raw pointers to both in devfreq->profile and
devfreq->data. The devfreq device is refcounted, so it can outlive the
devres entry.

On unbind, or when probe fails after this point (for example with
-EPROBE_DEFER from airoha_npu_run_firmware()), the sequence is:

devres_release_all()
  release_nodes()
    devm_devfreq_dev_release()
      devfreq_remove_device()
        device_unregister(&devfreq->dev)   <- drops one reference
    airoha_npu_devfreq_release()
    free_node()                            <- frees ctx

device_unregister() doesn't wait for the last reference to go away. If
something else still holds &devfreq->dev, or if
CONFIG_DEBUG_KOBJECT_RELEASE delays the cleanup, devfreq_dev_release()
runs after ctx has been freed and does:

    if (devfreq->profile->exit)
        devfreq->profile->exit(devfreq->dev.parent);

This reads a function pointer from freed memory and may call it.

The PM QoS notifiers and the devfreq_list entry are also only removed in
devfreq_dev_release(). Until then, qos_notifier_call() and
devfreq_summary_show() can still reach the freed profile and governor
data.

Moving ctx to devm_kzalloc() would not help, since it has the same
lifetime. Would static storage for the profile and governor data work
here, or does the devfreq core need to stop using devfreq->profile after
devfreq_remove_device() returns? How do you think this should be
handled?

[Severity: Medium]
Should a devfreq failure here make the whole NPU fail to probe?

A missing OPP table (-ENODEV) is treated as optional above. Any error from
devm_devfreq_add_device(), however, is returned from airoha_npu_probe()
before airoha_npu_run_firmware() and platform_set_drvdata().

cpufreq_passive_register_notifier() walks for_each_possible_cpu(). It
returns -EPROBE_DEFER if any possible CPU has no cpufreq policy:

    policy = cpufreq_cpu_get(cpu);
    if (!policy) {
        ret = -EPROBE_DEFER;
        goto err;
    }

This can happen in these cases:

  - no cpufreq driver is bound (ARM_AIROHA_SOC_CPUFREQ disabled, the module
    not loaded, or its probe failed)
  - some possible CPU is not online (maxcpus=, nosmp)

The IS_ENABLED(CONFIG_CPU_FREQ) check is compile-time only, so it can't
catch either case.

START also returns the error from the first devfreq_update_target() call.
Any -EINVAL or -EIO from airoha_npu_devfreq_target() therefore ends up here
as well.

In all of these cases the NPU either defers forever or fails to probe.
Callers of airoha_npu_get() then lose PPE flow offload and WLAN offload.

The commit message doesn't mention this new dependency. It also doesn't say
that probe now gets and enables the NPU clock with
devm_clk_get_optional_enabled(), which makes NPU probe depend on the clock
provider.

[ ... ]

> @@ -656,6 +665,104 @@ void airoha_npu_put(struct airoha_npu *npu)
>  }
>  EXPORT_SYMBOL_GPL(airoha_npu_put);
>  
> +static void airoha_npu_devfreq_release(struct device *dev, void *res)
> +{
> +	dev_pm_opp_of_remove_table(dev);
> +}
> +
> +static int airoha_npu_devfreq_get_cur_freq(struct device *dev, unsigned long *freq)
> +{
> +	struct airoha_npu_devfreq *ctx;
> +
> +	ctx = devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
> +	*freq = ctx ? clk_get_rate(ctx->clk) : 0;
> +
> +	return ctx ? 0 : -ENODEV;
> +}
> +
> +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
> +				     u32 flags)
> +{
> +	struct airoha_npu_devfreq *ctx;
> +	unsigned long rate = *freq;
> +	struct dev_pm_opp *opp;
> +	long rounded_rate;
> +	int ret;
> +
> +	ctx = devres_find(dev, airoha_npu_devfreq_release, NULL, NULL);
> +	if (!ctx)
> +		return -ENODEV;
> +
> +	opp = devfreq_recommended_opp(dev, &rate, flags);
> +	if (IS_ERR(opp))
> +		return PTR_ERR(opp);
> +	dev_pm_opp_put(opp);
> +
> +	rounded_rate = clk_round_rate(ctx->clk, rate);
> +	if (rounded_rate < 0)
> +		return rounded_rate;
> +	if (rounded_rate != rate)
> +		return -EINVAL;
> +
> +	ret = clk_set_rate(ctx->clk, rate);
> +	if (ret)
> +		return ret;
> +
> +	*freq = clk_get_rate(ctx->clk);
> +	return *freq == rate ? 0 : -EIO;
> +}
> +
> +static int airoha_npu_devfreq_get_dev_status(struct device *dev,
> +					     struct devfreq_dev_status *stat)
> +{
> +	stat->busy_time = 0;
> +	stat->total_time = 0;
> +
> +	return airoha_npu_devfreq_get_cur_freq(dev, &stat->current_frequency);
> +}
> +
> +static const struct devfreq_dev_profile airoha_npu_devfreq_profile = {
> +	.target = airoha_npu_devfreq_target,
> +	.get_dev_status = airoha_npu_devfreq_get_dev_status,
> +	.get_cur_freq = airoha_npu_devfreq_get_cur_freq,
> +};
> +
> +static int airoha_npu_devfreq_probe(struct device *dev, struct clk *clk)
> +{
> +	struct airoha_npu_devfreq *ctx;
> +	struct devfreq *devfreq;
> +	int ret;
> +
> +	if (!clk || !IS_ENABLED(CONFIG_DEVFREQ_GOV_PASSIVE) ||
> +	    !IS_ENABLED(CONFIG_CPU_FREQ))
> +		return 0;
> +
> +	ctx = devres_alloc(airoha_npu_devfreq_release, sizeof(*ctx), GFP_KERNEL);
> +	if (!ctx)
> +		return -ENOMEM;
> +
> +	ret = dev_pm_opp_of_add_table(dev);
> +	if (ret) {
> +		devres_free(ctx);
> +		if (ret == -ENODEV)
> +			return 0;
> +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
> +	}
> +
> +	ctx->clk = clk;
> +	ctx->profile = airoha_npu_devfreq_profile;
> +	ctx->profile.initial_freq = clk_get_rate(clk);
> +	ctx->gov_data.parent_type = CPUFREQ_PARENT_DEV;
> +	/* The governor can invoke the callbacks during registration. */
> +	devres_add(dev, ctx);
> +	devfreq = devm_devfreq_add_device(dev, &ctx->profile, DEVFREQ_GOV_PASSIVE,
> +					  &ctx->gov_data);
> +	if (IS_ERR(devfreq))
> +		return dev_err_probe(dev, PTR_ERR(devfreq), "failed to add devfreq\n");
> +
> +	return 0;
> +}
> +
>  static const struct airoha_npu_soc_data en7581_npu_soc_data = {
>  	.fw_rv32 = {
>  		.name = NPU_EN7581_FIRMWARE_RV32,

[Severity: Low]
This isn't a bug, but is the custom devres node needed here?

airoha_npu_devfreq_release() only calls dev_pm_opp_of_remove_table().
The OPP core already has devm_pm_opp_of_add_table() in drivers/opp/of.c,
which adds the table and registers the matching removal. Using it would
let you drop airoha_npu_devfreq_release(), the devres_alloc() and
devres_add() pair, and the devres_free() error path. The -ENODEV case
can still be checked on its return value.

The custom node is also what the callbacks use to find ctx. Each call to
airoha_npu_devfreq_get_cur_freq() or airoha_npu_devfreq_target() takes
dev->devres_lock and walks the device's devres list through
devres_find(). Drivers normally get their context with
dev_get_drvdata().

Could the devfreq state be reached through struct airoha_npu and driver
data instead? platform_set_drvdata() is currently called at the very end
of airoha_npu_probe(), and the governor can invoke the callbacks during
registration, so it would have to be set earlier. Would that be safe
against airoha_npu_get() callers seeing an NPU that isn't fully set up
yet?

[Severity: Medium]
Can these callbacks lose their context while devfreq is still active?

Both airoha_npu_devfreq_get_cur_freq() and airoha_npu_devfreq_target()
look up ctx with devres_find(). On driver unbind, or when probe fails
after airoha_npu_devfreq_probe() has succeeded (for example with
-EPROBE_DEFER from airoha_npu_run_firmware()), devres_release_all()
first empties dev->devres_head and only then runs the release
callbacks:

    cnt = remove_nodes(dev, dev->devres_head.next,
                       &dev->devres_head, &todo);
    ...
    release_nodes(dev, &todo);

The cpufreq notifier and the sysfs files are still registered at that
point. They only go away once release_nodes() reaches
devm_devfreq_dev_release() and calls devfreq_remove_device().

In that window ctx is still allocated, but devres_find() returns NULL.
A concurrent cpufreq transition, PM QoS update or cur_freq read then
sees:

  - airoha_npu_devfreq_target() returning -ENODEV, which gets logged as
    a failed frequency update
  - airoha_npu_devfreq_get_cur_freq() setting *freq to 0 and returning
    -ENODEV

devfreq_set_target() ignores the get_cur_freq() return value, so it
sends DEVFREQ_PRECHANGE and DEVFREQ_POSTCHANGE with freqs.old = 0.

The NULL checks prevent a crash, but the callbacks shouldn't depend on
the devres list to find their own state. Could the context be reached
in a way that stays valid until devfreq_remove_device() has finished,
for example through driver data?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222153711.369425-1-ansuelsmth%40gmail.com
