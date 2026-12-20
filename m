Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797749752;
	b=Dq18Y1QZVxSaUA6oL799ZP7I6fY+ZOOuy0k7Q1PVDDsYy7aa12MRQvjYsqRl9wNsVzpM
	 fmmVXQqo35NS76NhVuOPcye9FNI2iF5icFbphOQTCW+rjn3ex6cUkDC5VUh2jIL2gJwCC
	 tB+0rINwygQjsfyfELN82Ms8pl59w91Ekcvb0u+aAzOJYM5JxNkLf7agMj2ZYH1viSoOY
	 wMGVki+QYkYbmeXHT0TJA8wHz6dzsuD/KcCNyH4o6Wu23nVdh4e7dNggjhQX8IRVVh/5b
	 6g0ZjLgWctxnT8VO/tdm4nEtC/Gq5mfB66kcbvuh5k15Iu9xEnTtZIQjw1qMKcI8Jog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797749752;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xr8e585Vu4VEIH2b4fhgSe0f4gUTrJmldS2qXFtXVBA=;
	b=d/4gUgeXbvjKf+jfuuxEmWe0Rt4XlFSLphTJ1p1+DJF7w+zlhgtqklJVlO9JFcqKQPNo
	 3Xwa30xb1WbWr+U/2JyazH6jBbpfbKvGzLjwVz1oXV6fD2YsVYkE5u3v0duM3vOXf7Ofy
	 0IvqN7uOySXLBPg4/mU9KHjkd+7dx72q4vbaK4nfq2RM0yQJr3WH6hOJemHl6na7jM4KF
	 7vP6WqMx6zJuqpARC4eSrBq8PdttxKaO1fhCAEZ/R6sjxbLv2sXF2NjTaHpu1TAbNk9La
	 DivGsLGcboIlV5dKv2oBEn9tGfcvwJmoCIedKuWM5+pssNBMQlO6f+iUlO9JbS+M1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7D9Mjia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1E6606A31A;
	Sun, 20 Dec 2026 06:55:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A7D9Mjia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CEEF1F000D9;
	Sun, 20 Dec 2026 06:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797749752;
	bh=xr8e585Vu4VEIH2b4fhgSe0f4gUTrJmldS2qXFtXVBA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=A7D9MjiaiHHCW+CuLAEDYxEZzQw4JTxFA4fGNDWqlnZ1IVLdks2mf05QC75UmSaGC
	 XNrx2YyM0gaYhN3gb1HY/aEZVFpE7lVYFoGD6hR7K/9FaS3aslLMsckQCiB9wWLJih
	 UnXnh4Z/oam0OGGXjoVazxeg3jVkCBubhtFPM0XY0FwaHr9dbQaByQ9zAQlkUVU2ra
	 swRBxznUNJHFQ978jS3szmp94dge2jBJi0XpKL8kth0qY3jFLqAWxhmVvZD1iPMTqA
	 Wbdltw7sIYEBELFMFl/ZV/PbXTvoKj/aNuOnzppjHglnA0Fw0jyA+4MycfD0sO+IdX
	 GsgSzrKBg6XFg==
Subject:
 Re: [PATCH net-next v2 2/2] net: airoha: npu: attach passive devfreq scaling
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org,
 conor+dt@kernel.org, lorenzo@kernel.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Sun, 20 Dec 2026 06:55:50 +0000
Message-ID: <179774975086.3147.17406308906679081652@kernel.org>
In-Reply-To: <20261216063717.1771359-3-ansuelsmth@gmail.com>
References: <20261216063717.1771359-3-ansuelsmth@gmail.com>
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

Critical: 0 · High: 2 · Medium: 4 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This patch makes devfreq a hard requirement for the NPU to
  probe.
- [High] airoha_npu_probe() publishes npu with platform_set_drvdata(pdev,
  npu) at line 863.
- [Medium] airoha_npu_devfreq_probe() runs as the last step of
  airoha_npu_probe().
- [Medium] airoha_npu_devfreq_target()
  (drivers/net/ethernet/airoha/airoha_npu.c:670-676) breaks the struct…
- [Medium] The NPU clock is obtained and enabled with
  devm_clk_get_optional_enabled() in airoha_npu_devfreq_probe() (line…
- [Medium] airoha_npu_devfreq_target() returns whatever clk_set_rate()
  returns as success.

--

net: airoha: npu: attach passive devfreq scaling

This commit adds a passive devfreq device to the Airoha NPU driver. The
NPU clock is meant to follow the CPU through an OPP table with
required-opps. A new helper, airoha_npu_devfreq_probe(), gets the clock,
registers the OPP table and adds the devfreq device, and airoha_npu_probe()
now returns its result.

> diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
> index edec6b1118956..533c97b74dfdf 100644
> --- a/drivers/net/ethernet/airoha/airoha_npu.c
> +++ b/drivers/net/ethernet/airoha/airoha_npu.c

[ ... ]

> @@ -656,6 +658,62 @@ void airoha_npu_put(struct airoha_npu *npu)

[ ... ]

> +static int airoha_npu_devfreq_target(struct device *dev, unsigned long *freq,
> +				     u32 flags)
> +{
> +	struct airoha_npu *npu = dev_get_drvdata(dev);
> +
> +	return clk_set_rate(npu->clk, *freq);
> +}

[Severity: Medium]
Does this callback meet the target() contract in include/linux/devfreq.h?

 * @target:		The device should set its operating frequency at
 *			freq or lowest-upper-than-freq value. If freq is
 *			higher than any operable frequency, set maximum.
 *			Before returning, target function should set
 *			freq at the current frequency.

Here the raw *freq goes straight to clk_set_rate() without rounding
through devfreq_recommended_opp(). The flags argument is ignored. *freq is
never updated with the rate that was actually applied.

Frequencies that are not OPPs can reach this callback. When the CPU OPPs
have no required-opps entry for the NPU, get_target_freq_with_cpufreq()
in the passive governor interpolates:

		freq = dev_min + mult_frac(dev_max - dev_min, cpu_percent, 100);

devfreq_update_target() can also clamp to arbitrary QoS or sysfs min/max
values. devfreq_set_target() then stores the unrounded value in
previous_freq and in the transition stats. devfreq_update_status() can
then warn because the value matches no level.

An OPP table was just registered with devm_pm_opp_of_add_table(). Would
dev_pm_opp_set_rate() be a better fit here? As written, OPP voltage,
regulator, required-opps and power-domain settings are never applied on
transitions.

[Severity: Medium]
Does this change the NPU frequency at all with the in-tree clock provider?

On EN7581, en7581_register_clocks() in drivers/clk/clk-en7523.c registers
the NPU clock (EN7523_CLK_NPU) as a fixed-rate clock:

		hw = clk_hw_register_fixed_rate(dev, desc->name, NULL, 0, rate);

The rate is read once from REG_NPU_CLK_DIV_SEL. The clock has no
set_rate, round_rate or determine_rate ops. For such a clock,
clk_core_round_rate_nolock() returns the current rate for any request, so
clk_set_rate() returns 0 without programming anything.

Because *freq is not written back, devfreq records the requested OPP
frequency as applied, but the divider never changes.

If the DT has no clocks property, npu->clk is NULL. Both
clk_set_rate(NULL) and clk_get_rate(NULL) return 0. devfreq would then
report transitions that never happened and a current frequency of 0 Hz.

Can the idle/normal/turbo scaling described in the commit message reach
the hardware with the current clock driver?

[ ... ]

> +static int airoha_npu_devfreq_probe(struct device *dev)
> +{
> +	struct airoha_npu *npu = dev_get_drvdata(dev);
> +	struct devfreq *devfreq;
> +	int ret;
> +
> +	npu->clk = devm_clk_get_optional_enabled(dev, NULL);

[Severity: Medium]
Is this clock enabled too late? airoha_npu_devfreq_probe() runs at the
very end of airoha_npu_probe(), after all hardware access is done:

- the regmap writes to REG_CR_NPU_MIB, REG_CR_BOOT_BASE,
  REG_CR_BOOT_CONFIG and REG_CR_BOOT_TRIGGER
- the memcpy_toio() of the firmware into NPU SRAM in
  airoha_npu_run_firmware()
- the mailbox transaction

If this clock gates the NPU, all of that MMIO runs before the clock is
known to be on. One example is a modular driver loaded after
clk_disable_unused has run.

Also, if devm_pm_opp_of_add_table() or devm_devfreq_add_device() fails
below, devres calls clk_disable_unprepare(). That could gate the clock
under NPU cores that were started a few lines earlier.

The in-tree EN7581 provider registers the npu clock as fixed-rate with no
gate ops, so enable and disable do nothing today. Should the clock still
be acquired before the first register access?

> +	if (IS_ERR(npu->clk))
> +		return dev_err_probe(dev, PTR_ERR(npu->clk), "failed to get clk\n");
> +
> +	ret = devm_pm_opp_of_add_table(dev);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to parse NPU freq thresholds\n");
> +
> +	npu->gov_data.parent_type = CPUFREQ_PARENT_DEV;
> +	devfreq = devm_devfreq_add_device(dev, &airoha_npu_devfreq_profile,
> +					  DEVFREQ_GOV_PASSIVE, &npu->gov_data);
> +
> +	return PTR_ERR_OR_ZERO(devfreq);
> +}

[Severity: High]
Can this break NPU probe on setups that worked before? Before this patch,
airoha_npu_probe() always returned 0 at the end. Now any of these makes
the whole NPU probe fail:

- A DT without an OPP table, so devm_pm_opp_of_add_table() fails. The
  airoha,en7581-npu.yaml binding only requires compatible, reg,
  interrupts and memory-region. Both clocks and operating-points-v2 are
  optional, and the binding example has no OPP table.

- CONFIG_PM_OPP=n. The devm_pm_opp_of_add_table() stub returns
  -EOPNOTSUPP.

- CONFIG_PM_DEVFREQ=n. The devm_devfreq_add_device() stub returns
  ERR_PTR(-ENOSYS).

- DEVFREQ_GOV_PASSIVE not built, so the governor lookup in
  devfreq_add_device() fails.

- CPU_FREQ=n, or any possible CPU without a cpufreq policy. With
  CPUFREQ_PARENT_DEV, cpufreq_passive_register_notifier() does:

		policy = cpufreq_cpu_get(cpu);
		if (!policy) {
			ret = -EPROBE_DEFER;
			goto err;
		}

  so the NPU would defer forever.

NET_AIROHA_NPU in drivers/net/ethernet/airoha/Kconfig neither depends on
nor selects PM_OPP, PM_DEVFREQ, DEVFREQ_GOV_PASSIVE or CPU_FREQ, and
NET_AIROHA selects NET_AIROHA_NPU.

When the NPU fails to bind, airoha_npu_get() returns -ENODEV.
airoha_ppe_npu_get() and mt76_npu_init() then lose PPE flow offload and
WLAN offload.

The clock is requested as optional, but the OPP table, the governor and
the cpufreq parent are all mandatory. Should devfreq setup failures be
non-fatal, for example by skipping devfreq when there is no OPP table?

The commit message describes an added feature and doesn't mention this
compatibility change.

[ ... ]

> @@ -804,7 +862,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
>  
>  	platform_set_drvdata(pdev, npu);
>  
> -	return 0;
> +	return airoha_npu_devfreq_probe(dev);
>  }

[Severity: Medium]
What happens to the NPU cores when airoha_npu_devfreq_probe() fails here?
By this point airoha_npu_run_firmware() has copied the firmware into the
reserved region and NPU SRAM, and the cores have been started:

	regmap_write(npu->regmap, REG_CR_BOOT_CONFIG, 0xff);
	regmap_write(npu->regmap, REG_CR_BOOT_TRIGGER, 0x1);

Before this patch, nothing after the boot trigger could fail probe. Now a
devfreq or OPP error fails probe while the cores keep running firmware.
Nothing stops or resets them, and EN7581_NPU_RST is never asserted.

On failure, devres frees the IRQF_SHARED mailbox and watchdog handlers
and unmaps the firmware region while the cores are still running.

-EPROBE_DEFER can come from the passive governor when cpufreq is not
ready yet. The retried probe then calls airoha_npu_run_firmware() again.
memcpy_toio() overwrites the image and SRAM the live cores are executing
from. REG_CR_BOOT_BASE is then rewritten and the cores are triggered
again.

Could the cores end up running a partly written image?

[Severity: High]
Does this open a use-after-free window for NPU consumers?
platform_set_drvdata() now publishes npu before a step that can fail.

airoha_npu_get() hands out npu whenever drvdata is non-NULL. It does not
take device_lock and does not check that the driver is bound:

	npu = platform_get_drvdata(pdev);
	if (!npu) {
		npu = ERR_PTR(-ENODEV);
		goto error_module_put;
	}

A possible sequence:

CPU0 (NPU probe, e.g. a deferred-probe retry)
airoha_npu_probe()
  platform_set_drvdata(pdev, npu);
  airoha_npu_devfreq_probe()       <- still running

CPU1 (airoha_ppe_offload_setup() from a tc/flowtable offload request,
      or mt76_npu_init())
airoha_npu_get()                   <- returns the non-NULL npu
npu->ops.ppe_init(npu) ...

CPU0
  airoha_npu_devfreq_probe() fails
really_probe()
  device_unbind_cleanup()
    devres_release_all(dev);       <- frees npu
    ...
    dev_set_drvdata(dev, NULL);

CPU1 then keeps using freed memory: the npu->ops function pointers,
npu->cores[i].lock and npu->regmap, and later put_device(npu->dev) in
airoha_npu_put().

airoha_npu_get() creates its device link while the supplier is still
probing. The link stays dormant, so the consumer is not unbound when the
supplier's probe fails.

Before this patch, platform_set_drvdata() was immediately followed by
return 0, so this window did not exist. Each -EPROBE_DEFER retry opens it
again.

Should npu be published only after the last step that can fail?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216063717.1771359-1-ansuelsmth%40gmail.com
