Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229677;
	b=V6nPuVjPE7LHpQ21C7A2jkap86wroxXeDPgOBAfh8nNfwy2UqeH23BawG6Wwk1Jn+PGH
	 09I/UyRpJ3i90IV1R1qwADybRhffkLUa+6jn5f+6r1wMJn0kWZj/WSkfuCDkkCjDIk9Dr
	 8x0FisTqOSjljG8Si2xTnsDQJiGL01r1O80lzwdRNq128UpKq5mh7pS/fIQ12UKimM9ct
	 yStJR9SJnWbjrLv8g0cnhHeslqtkdo4iECd7iuUEIaSz86IibdEunhrwht3UL8QoMx0oB
	 Vowp1U/eIhXh9DldLG4mW/itRsZHjvGqEQciowEucYIpw53ASWDOonug5APK1asFO4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229677;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/G0X0zFKuiRPriEEY7XCtbF8Xe9T4p2uY9ieNzH915k=;
	b=3m5N5faNUxVcLRBN0TYN87GnQktB6LfLazgcWGnBO0sUQbaVgco8EYmzLkieVNN7rG/e
	 jhkH/oj6XO0Wi9XECMIAgpy7Umrjhorzq2OmTZitUCzSEcO67Y8LFVYzqHG4jCPAlt6U0
	 v+sQpkiXkyp9Gxi0JJ9VBpocfW9oyamRk4KvDxTizasOJatfsppWjUqnATWqxvo7xR/of
	 /wktPO+c7Asmv5Xd45bYnB70FxmiyRwq5VzWjG8woWKZWqbmPI21dk7VxIE4MxtZn/k56
	 QuRGywrOtV+mO4uB2q1Zd51kXaWncNpA5jLthRAKPuxgJmnG+E8yzjko0iqqxuxYpdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjldmOPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01AF606A331;
	Mon, 14 Dec 2026 06:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjldmOPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EC981F01564;
	Mon, 14 Dec 2026 06:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229677;
	bh=/G0X0zFKuiRPriEEY7XCtbF8Xe9T4p2uY9ieNzH915k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IjldmOPUIE634FslkrO6NBu662LNBTMwO9boUYCFatWgZtFGJPq2nJ23YE90sZuB4
	 sluRFZyD/Ud1cXh+DXsu6DHkO69HTmX5kVSd6VS0mwiycdIYPdQnhTFBLWathQvGvy
	 /4N59tdYe6Kh2Z7lFq7OHkMA2CO2AoW6UIVuPgWq6Rku6Vzk0zCgSaMPp+amHcw0Vv
	 Y8UZAtk8DRe5Gt3ne1ZePePGtZKzv4WNl6xWRJTpYQOiqvtsMAQT5sHNJdeNvC6axz
	 78ctRaOFqmUQjWrOwCRQiXJUR9qEw6PRg3CRPOBTAQjicjT3oIPW+OwQbwk+CBBQ7U
	 LDOdtkGmBG+nQ==
Subject: Re: [PATCH net] net: phy: avoid synchronous request_module() from
 async probe context
From: netdev-bot+sashiko@kernel.org
To: NicoleBarnes6102@outlook.com
Cc: netdev@vger.kernel.org, pabeni@redhat.com, kuba@kernel.org,
 edumazet@kernel.org, davem@davemloft.net, hkallweit1@gmail.com,
 andrew@lunn.ch, linux-kernel@vger.kernel.org, uwu@icenowy.me,
 linux@armlinux.org.uk
Date: Mon, 14 Dec 2026 06:27:56 +0000
Message-ID: <179722967664.3136.12158394781735363385@kernel.org>
In-Reply-To: <DM5PR20MB2134A252A54520D0D7EC7A77D2542@DM5PR20MB2134.namprd20.prod.outlook.com>
References: <DM5PR20MB2134A252A54520D0D7EC7A77D2542@DM5PR20MB2134.namprd20.prod.outlook.com>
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

Critical: 0 · High: 2 · Medium: 3 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete: the deadlock it claims to close is still
  reachable on the PCI path the commit message uses as its example…
- [High] The patch makes it routine, in async probe, for the PHY module
  to load (and its driver to bind) at the same time as the MAC attaches…
- [Medium] In async probe the vendor PHY driver often ends up permanently
  replaced by genphy, and the commit message does not disclose that the…
- [Medium] The commit message gives the wrong reason why PHY modules call
  async_synchronize_full().
- [Medium] net: phy: async PHY probe overwrites DT mii_timestamper and
  leaks its ref
- [Low] The reasons given for the new Clause-45 ID dedup in
  phy_device_create() are inaccurate.

--

net: phy: avoid synchronous request_module() from async probe context

When current_is_async() is true, this patch makes
phy_request_driver_module() call request_module_nowait() instead of
request_module(). The goal is to avoid the __request_module() WARN and the
deadlock against async_synchronize_full() in do_init_module(). It also
skips duplicate Clause-45 device IDs in phy_device_create() before
requesting modules.

> Calling synchronous request_module() (wait = true / UMH_WAIT_PROC) from
> an async worker triggers WARN_ON_ONCE(wait && current_is_async()) in
> __request_module() and causes a deterministic deadlock when loading PHY
> drivers: at the end of do_init_module(), modules without
> async_probe_requested (including all PHY drivers, because
> phy_driver_register() forces PROBE_FORCE_SYNCHRONOUS) call
> async_synchronize_full(), which waits for the calling
> async_run_entry_fn() worker to return.

[Severity: Medium]
Is PROBE_FORCE_SYNCHRONOUS the right reason here? As far as I can tell,
mod->async_probe_requested does not come from driver.probe_type. It comes
from the module.async_probe parameter or a per-module async_probe= option:

kernel/module/main.c:load_module() {
    ...
	mod->async_probe_requested = async_probe;
    ...
}

kernel/module/main.c:unknown_module_param_cb() {
    ...
	if (strcmp(param, "async_probe") == 0) {
		if (kstrtobool(val, &mod->async_probe_requested))
			mod->async_probe_requested = true;
		return 0;
	}
    ...
}

phy_driver_register() setting PROBE_FORCE_SYNCHRONOUS only affects how the
driver core schedules probes.

With module.async_probe=1, do_init_module() skips async_synchronize_full().
In that setup the old synchronous request_module() from an async worker
only hit the WARN_ON_ONCE. It still loaded the vendor PHY driver before
phy_device_register().

With this patch those systems also go through request_module_nowait(), so
timing now decides whether the vendor driver or genphy binds.

Should the commit message correct the PROBE_FORCE_SYNCHRONOUS reasoning and
mention this behaviour change?

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index b39e945cebd73..83e43e2437f4d 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c

[ ... ]

> @@ -639,8 +640,16 @@ static int phy_request_driver_module(struct phy_device *dev, u32 phy_id)
>  {
>  	int ret;
>  
> -	ret = request_module(MDIO_MODULE_PREFIX MDIO_ID_FMT,
> -			     MDIO_ID_ARGS(phy_id));
> +	/* Synchronous request_module() from an async probe worker triggers
> +	 * WARN_ON_ONCE(wait && current_is_async()) and can deadlock against
> +	 * do_init_module()'s async_synchronize_full().
> +	 */
> +	if (current_is_async())
> +		ret = request_module_nowait(MDIO_MODULE_PREFIX MDIO_ID_FMT,
> +					    MDIO_ID_ARGS(phy_id));
> +	else
> +		ret = request_module(MDIO_MODULE_PREFIX MDIO_ID_FMT,
> +				     MDIO_ID_ARGS(phy_id));

[Severity: Medium]
Does this break the ordering that fwnode_mdiobus_register_phy() relies
on for device-tree timestampers?

fwnode_mdiobus_register_phy() calls fwnode_find_mii_timestamper()
before get_phy_device(). register_mii_timestamper() probes a channel,
sets mii_ts->device = desc->device and takes get_device(desc->device).
After phy_device_register() it then does:

drivers/net/mdio/fwnode_mdio.c:fwnode_mdiobus_register_phy() {
    ...
	/* phy->mii_ts may already be defined by the PHY driver. A
	 * mii_timestamper probed via the device tree will still have
	 * precedence.
	 */
	if (mii_ts)
		phy->mii_ts = mii_ts;
    ...
}

That only gives the DT timestamper precedence if the PHY driver has
already probed by this point. With the synchronous request_module(),
the module was loaded before phy_device_register(). The vendor driver
therefore bound during device_add(), and the assignment above
overwrote the driver's own mii_ts as intended.

With request_module_nowait() from an async worker, a modular
PTP-capable PHY driver can finish loading after this assignment. Its
probe then overwrites the pointer unconditionally, for example:

drivers/net/phy/dp83640.c:dp83640_probe() {
    ...
	phydev->mii_ts = &dp83640->mii_ts;
    ...
}

bcm-phy-ptp, micrel, microchip_rds_ptp, nxp-c45-tja11xx and mscc_ptp
do the same thing in their probe paths.

The embedded mii_ts has device == NULL. When phy_device_remove() calls
unregister_mii_timestamper(phydev->mii_ts), it returns early:

drivers/net/phy/mii_timestamper.c:unregister_mii_timestamper() {
    ...
	if (!mii_ts->device)
		return;
    ...
}

So desc->ctrl->release_channel() is never called for the DT
timestamper channel, and the reference taken on desc->device is never
dropped. The documented precedence is also reversed: the PHY's
internal timestamper is used instead of the one the board describes.

The trigger needs an async-probed DT MDIO bus, a timestamper property
on the PHY node, and a PTP PHY driver built as a module. That is not
common, but it leaks one channel and one device reference per
affected PHY, and timestamping silently uses the wrong hardware.

How do you intend to keep this ordering? One option would be to
reapply the DT timestamper after the PHY driver probes. Another would
be to stop PHY drivers from overwriting a phydev->mii_ts that is
already set. Or is falling back to the synchronous path required when
the PHY node has a timestamper property?

[Severity: High]
Does this cover every case of the r8169 path in the commit message?
pci_call_probe() does not always probe inline. If the device has a valid,
online NUMA node, it moves the probe to a pci_probe_wq worker and waits
for it:

drivers/pci/pci-driver.c:pci_call_probe() {
    ...
	if (node < 0 || node >= MAX_NUMNODES || !node_online(node) ||
	    pci_physfn_is_probed(dev)) {
		error = local_pci_probe(&ddi);
	} else {
		...
			queue_work_on(cpu, wq, &arg.work);
			rcu_read_unlock();
			flush_work(&arg.work);
    ...
}

In that case rtl_init_one()->...->phy_request_driver_module() runs in a
kworker whose current_func is local_pci_probe_callback.
current_is_async() returns false there, so the synchronous
request_module() is still used. That gives this cycle:

async_run_entry_fn() worker
  host bridge probe
    pci_call_probe()
      flush_work()                <- waits for pci_probe_wq worker

pci_probe_wq worker
  rtl_init_one()
    ...
      request_module()            <- waits for modprobe to exit

modprobe
  do_init_module()
    async_synchronize_full()      <- waits for the async entry above

Can this still hang boot? The conditions would be an async-probed host
bridge driver (pcie-spacemit-k1, pcie-qcom, pci-imx6, pci-hyperv and
others), CONFIG_NUMA with a valid node on the PCI device, and a modular
PHY driver that is not loaded yet.

The WARN_ON_ONCE in __request_module() would not fire here either, because
the task calling request_module() is not the async worker.

current_is_async() seems to catch only the case where the async entry is
the current task. It misses an async entry that is waiting on the current
task.

[Severity: High]
With request_module_nowait(), can the PHY driver bind at the same moment
the MAC attaches the PHY?

Before this patch, request_module() returned only after modprobe exited.
module_init() and driver_attach() had therefore finished before
phy_device_register(). Now the vendor module's driver_attach() can overlap
with phy_connect()->phy_attach_direct().

The driver core binds under device_lock() and sets dev->driver before it
calls probe:

drivers/base/dd.c:really_probe() {
    ...
re_probe:
	device_set_driver(dev, drv);
    ...
	ret = call_driver_probe(dev, drv);
    ...
}

phy_attach_direct() checks and assigns d->driver without device_lock():

drivers/net/phy/phy_device.c:phy_attach_direct() {
    ...
	if (!d->driver) {
		if (phydev->is_c45)
			d->driver = &genphy_c45_driver.mdiodrv.driver;
		else
			d->driver = &genphy_driver.mdiodrv.driver;

		phydev->is_genphy_driven = 1;
    ...
	if (!phy_drv_supports_irq(phydev->drv) && phy_interrupt_is_valid(phydev))
		phydev->irq = PHY_POLL;
    ...
}

Suppose really_probe() has set dev->driver but phy_probe() has not yet set
phydev->drv. phy_attach_direct() then skips genphy and calls
phy_drv_supports_irq(NULL). Would that oops?

If both sides see d->driver == NULL, could genphy and the vendor driver
both run phy_probe() on the same phydev at once? The error paths
(error_module_put clearing d->driver, or device_unbind_cleanup()) could
then leave the binding state inconsistent.

[ ... ]

> @@ -721,18 +730,35 @@ struct phy_device *phy_device_create(struct mii_bus *bus, int addr, u32 phy_id,
>  	 * -- because it relies on the device staying around for long
>  	 * enough for the driver to get loaded. With MDIO, the NIC
>  	 * driver will get bored and give up as soon as it finds that
> -	 * there's no driver _already_ loaded.
> +	 * there's no driver _already_ loaded. When called from async
> +	 * probe context, phy_request_driver_module() falls back to
> +	 * request_module_nowait() because waiting for modprobe there
> +	 * can deadlock against async_synchronize_full(), so drivers
> +	 * probed asynchronously must ensure any required PHY driver is
> +	 * built-in or preloaded.
>  	 */

[Severity: Medium]
If the vendor PHY module finishes loading after the MAC has attached the
PHY, does the vendor driver ever get to bind?

MAC drivers that attach in probe right after mdiobus_register() will
usually reach phy_attach_direct() first and bind genphy_driver or
genphy_c45_driver. The vendor module's later driver_attach() then gets
-EBUSY in __driver_probe_device(), because dev->driver is already set.

On detach, phy_detach_internal() only releases genphy:

drivers/net/phy/phy_device.c:phy_detach_internal() {
    ...
	if (phydev->is_genphy_driven) {
		/* The release below lets phy_probe() write this field. */
		phydev->irq = phydev->mdio.bus->irq[phydev->mdio.addr];
		device_release_driver(&phydev->mdio.dev);
		phydev->is_genphy_driven = 0;
	}
    ...
}

Nothing triggers a reprobe, so the next phy_attach_direct() sees
d->driver == NULL and binds genphy again. The fallback then lasts until a
manual unbind/bind or a reboot. During that time vendor setup such as
RGMII delays, errata writes and C45 firmware/SerDes init never runs.

The commit message says phy_attach_direct() "may fall back to
genphy_driver". It does not say that the fallback is permanent or that
nothing warns about it.

Should this be documented, or warned about at runtime? Clause-45 PHYs are
also listed as untested.

>  	if (is_c45 && c45_ids) {
>  		const int num_ids = ARRAY_SIZE(c45_ids->device_ids);
> -		int i;
> +		int i, j;
>  
>  		for (i = 1; i < num_ids; i++) {
> -			if (c45_ids->device_ids[i] == 0xffffffff)
> +			u32 id = c45_ids->device_ids[i];
> +
> +			if (id == 0xffffffff)
> +				continue;
> +
> +			/* Skip duplicate MMD IDs so request_module_nowait()
> +			 * does not spawn redundant concurrent modprobes when
> +			 * kmod duplicate tracking is bypassed.
> +			 */
> +			for (j = 1; j < i; j++) {
> +				if (c45_ids->device_ids[j] == id)
> +					break;
> +			}
> +			if (j < i)
>  				continue;

[Severity: Low]
This isn't a bug, but are this comment and the commit message accurate?
The commit message says:

  kmod_dup_request_exists_wait() skips duplicate suppression when !wait.

Without CONFIG_MODULE_DEBUG_AUTOLOAD_DUPS, which is a debug option,
kmod_dup_request_exists_wait() is a stub that always returns false:

kernel/module/internal.h:
static inline bool kmod_dup_request_exists_wait(char *module_name, bool wait, int *dup_ret)
{
	return false;
}

So normal kernels never suppress duplicate requests, whether wait is set
or not. The !wait bypass exists only in kernel/module/dups.c. What nowait
actually changes is that the per-MMD requests now run concurrently instead
of one after another.

The dedup also only looks at one PHY's device_ids[]. mdiobus_scan() can
walk a multi-port package where every address reports the same ID, and
the async worker would still start several modprobes for the same alias.

Could the comment and changelog be reworded to reflect this?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/DM5PR20MB2134A252A54520D0D7EC7A77D2542%40DM5PR20MB2134.namprd20.prod.outlook.com
