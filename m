Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797722984;
	b=Wo19XYLoadEuHYTRVn+uhuzGFUVpedUJuWZqCiS+ToJcc96n4sxaRt2vksiwSIyz9Th6
	 FHPWDy4QWvFI0F10WNGe0ohWB7nQC0PtQB3CPnKhnQNWS8f61MQrEZsjrs3U3WjNqoxmI
	 mYAx/52glDylGRpzGfR1zynj+yhmJzZwQIIvD5I/wErrMgUZqhiQGLvugqQGDPLBksB3Z
	 vkOEerXFJUqqTYevR7qEBjFJe2dwYqK5L65x6oQZh2LQyh8HdESzWYdEHIeOZoh+zjJ8s
	 dgP/VFLVkhjBCWIP4YdrfJNwpTz9MWrY89oUjmpexhG22wmMIXCXUFnYMhOfGGUN79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797722984;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lDanqOGdKJkA+mQOU28JKL0KhjDWLLbGCacVoHlf4hw=;
	b=GjAklE/mo1dUcKf7pDMOzwZheK7k10QsoqV3wTFpxdR7gV48g6nyXayOo7TZU1P9cQ/0
	 GiWY0T/Zv1z/4EaGk3sNUZ5LuaUwIY7NcGoou1pGXyvVVgQwiWLO4LgW0x1nMCL7uf9zA
	 /CG5QakZ8LOehLDE1cFA0V03inGL6Fozj9RwerObgXZ81VWfRfIcRKlRJFXaBhBOaG3lJ
	 XGZP1elcdx+SRQWaBPYIuviXxRYpJOWBGAP7zo0YCCdqflHdNyfv89ga7DUbOHW2vVsHp
	 nW+56YQiatGTQXkc7zClbsHcxd4gESB2oanM/6pIs9j+lnn9Zmw4wo430T7c9HyBzBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCwZrgp4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9800E606A337;
	Sat, 19 Dec 2026 23:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCwZrgp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBE911F000D9;
	Sat, 19 Dec 2026 23:29:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797722984;
	bh=lDanqOGdKJkA+mQOU28JKL0KhjDWLLbGCacVoHlf4hw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dCwZrgp4lqhTrdQQlg6W/MBtd7+Y0ORCTBE7ij7jMULX02k8XEZGyzeuO4qO8gr2S
	 t+B7HS32IQSBdAx1xzc7OXFRLv5yjgXaChR6Ppgg8AzqlIWdyX3ycy/QJ+NGdxUTNT
	 xy9gF7r6UObqPaHug4RmCPsPkupva0LedsRaWIqG4IdbK3Og9sBGer32f1liVGmpeK
	 JJba9Z3fzVO1AQU32dOg9ONFbCofQJ+sXiZDNMsiQdvGtvvVB+CUPzbYcq2QcyL5SQ
	 pk30YjeQeJ5b/0fa1nDY24/jznOvwtAA23APzKNUG52z6eBd4ek8Wfuoadf80tWqQG
	 c3AQHw+Y+qFuQ==
Subject: Re: [PATCH net-next v11 2/3] net: ti: icssg-prueth: Add Frame
 Preemption MAC Merge support
From: netdev-bot+sashiko@kernel.org
To: m-malladi@ti.com
Cc: icheng@nvidia.com, marco.crivellari@suse.com, kees+treewide@kernel.org,
 laixiangwu@cmss.chinamobile.com, arnd@arndb.de, horms@kernel.org, afd@ti.com,
 parvathi@couthit.com, haokexin@gmail.com, linux@armlinux.org.uk,
 vladimir.oltean@nxp.com, rogerq@kernel.org, danishanwar@ti.com,
 pabeni@redhat.com, kuba@kernel.org, edumazet@kernel.org, davem@davemloft.net,
 andrew+netdev@lunn.ch, linux-arm-kernel@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, srk@ti.com,
 vigneshr@ti.com
Date: Sat, 19 Dec 2026 23:29:42 +0000
Message-ID: <179772298231.3147.16004380074993175756@kernel.org>
In-Reply-To: <20261216160344.166468-3-m-malladi@ti.com>
References: <20261216160344.166468-3-m-malladi@ti.com>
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

Thank you for your contribution! Sashiko AI review found 19 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 10 · Low: 9

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When FPE is administratively enabled but not active
  (fpe_enabled=true, fpe_active=false), every mqprio offload request re-…
- [Medium] emac_tc_setup_mqprio() drops fpe_lock and retakes it between
  publishing the new config, applying it, and rolling it back.
- [Medium] In icssg_config_ietfpe(), when verification is enabled,
  PRE_EMPTION_ACTIVE_TX is read as soon as icssg_iet_verify_wait() sees…
- [Medium] net: ti: icssg-prueth: unsynchronized link state vs
  icssg_config_ietfpe()
- [Medium] net: ti: icssg-prueth: wrong guard in
  icssg_iet_change_preemptible_tcs()
- [Medium] net: ti: icssg-prueth: long synchronous verify poll under RTNL
  and phylink
- [Medium] net: ti: icssg-prueth: unlocked emac->link check in qos link
  update
- [Medium] net: ti: icssg-prueth: mqprio queue count desyncs from
  emac->tx_ch_num
- [Medium] net: ti: icssg-prueth: prueth_emac_restart() FPE reset races
  phylink_resolve()
- [Medium] net: ti: icssg-prueth: emac_mac_link_down() stalls on fpe_lock
  up to 384 ms
- [Low] The commit message describes a locking contract that the code
  does not follow: "Callers that do not already hold phydev->lock take…
- [Low] The new comment in prueth_emac_restart() misdescribes the code
  around it, and so does the v11 changelog.
- [Low] icssg_iet_verify_wait() sets iet->verify_status =
  ICSSG_IETFPE_STATE_FAILED on -ETIMEDOUT.
- [Low] The SR1 probe error path does not call icssg_qos_exit().
- [Low] A disable request made while the link is down is accepted but
  never sent to the firmware.
- [Low] The rollback path in icssg_config_ietfpe() (disable_tx: then
  fallback:) sends ICSSG_EMAC_PORT_PREMPT_TX_DISABLE while…
- [Low] icssg_config() runs memset_io(config, 0, TAS_GATE_MASK_LIST0)
  (0x100 bytes) and then writes EXPRESS_PRE_EMPTIVE_Q_MASK=0xFF.
- [Low] net: ti: icssg-prueth: emac_tc_setup_mqprio() rejects
  TC_MQPRIO_SHAPER_DCB
- [Low] net: ti: icssg-prueth: wrong verify_status in
  icssg_config_ietfpe()

--

net: ti: icssg-prueth: Add Frame Preemption MAC Merge support

This patch adds QoS infrastructure for IET Frame Preemption to the ICSSG
driver. It adds firmware configuration through icssg_config_ietfpe(),
polling of the verify state machine, and mapping of preemptible mqprio
traffic classes through ndo_setup_tc. FPE state is re-applied on phylink
link up/down and after firmware restarts, with fpe_lock serializing state
changes.

> Callers that
> do not already hold phydev->lock take it before fpe_lock to maintain
> the phydev->lock -> fpe_lock ordering established by emac_adjust_link().

[Severity: Low]
Is this paragraph still accurate? Nothing in the patch takes phydev->lock,
and emac_adjust_link() no longer exists on SR2. The only remaining match
is emac_adjust_link_sr1() in icssg_prueth_sr1.c, and it never calls into
the QoS code.

On SR2 the FPE code is entered from emac_mac_link_up(),
emac_mac_link_down(), emac_tc_setup_mqprio() and prueth_emac_restart().
None of them takes phydev->lock. The v11 changelog says phydev->lock was
removed from emac_tc_setup_mqprio(), but this paragraph wasn't updated.

Could the message describe the real model, phylink callbacks plus
fpe_lock?

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_config.c b/drivers/net/ethernet/ti/icssg/icssg_config.c
> index 3f8237c17d099..6202355b5a3d6 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_config.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_config.c

[ ... ]

> @@ -513,6 +514,7 @@ int icssg_config(struct prueth *prueth, struct prueth_emac *emac, int slice)
>  	int ret;
>  
>  	memset_io(config, 0, TAS_GATE_MASK_LIST0);
> +	writeb(ICSSG_EXPRESS_Q_MASK_ALL, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
>  	icssg_miig_queues_init(prueth, slice);

[Severity: Low]
The memset_io() here clears only the first TAS_GATE_MASK_LIST0 (0x100)
bytes of the config area. The PRE_EMPTION_* bytes this patch now drives
(ENABLE_TX, ACTIVE_TX, ENABLE_VERIFY, VERIFY_STATUS, ADD_FRAG_SIZE,
VERIFY_TIME) sit around 0x5A0, outside that range.
prueth_emac_common_start() doesn't clear the per-slice DRAM either.

Suppose prueth_emac_restart() reloads the firmware for a switch/HSR mode
change while the link is up and FPE is active. The link-down path that
zeroes ENABLE_TX/ENABLE_VERIFY never runs. The new firmware starts with
leftover ENABLE_TX=1, ENABLE_VERIFY=1 and ACTIVE_TX=1, and it receives
ICSSG_EMAC_PORT_FORWARD before the driver re-applies FPE.

If the firmware acts on those bytes at boot or on FORWARD, does the
driver's later PREMPT_TX_ENABLE become a repeated command? The
emac_set_mm() comment later in the series warns that a repeated
PREMPT_TX_ENABLE may be ignored, so the verify handshake would time out.
Should icssg_config() also reset the PRE_EMPTION_* block?

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth.c b/drivers/net/ethernet/ti/icssg/icssg_prueth.c
> index 3786eb8c9e417..c4c44d45c924f 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_prueth.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_prueth.c

[ ... ]

> @@ -1883,6 +1889,33 @@ static int prueth_emac_restart(struct prueth *prueth)
>  	ret = icssg_set_port_state(emac0, ICSSG_EMAC_PORT_FORWARD);
>  	ret |= icssg_set_port_state(emac1, ICSSG_EMAC_PORT_FORWARD);
>  
> +	/* Clear fpe_active before restarting firmware. prueth_emac_common_start()
> +	 * calls mac_link_up() while the link is physically up, so it takes the
> +	 * link-up path and hits the fpe_active shortcut in
> +	 * icssg_iet_change_preemptible_tcs() without sending any R30 command.
> +	 * Clearing fpe_active here forces the post-boot re-apply below to go
> +	 * through icssg_config_ietfpe() on the freshly loaded firmware.
> +	 */
> +	if (emac0) {
> +		mutex_lock(&emac0->qos.iet.fpe_lock);
> +		emac0->qos.iet.fpe_active = false;
> +		mutex_unlock(&emac0->qos.iet.fpe_lock);
> +	}
> +	if (emac1) {
> +		mutex_lock(&emac1->qos.iet.fpe_lock);
> +		emac1->qos.iet.fpe_active = false;
> +		mutex_unlock(&emac1->qos.iet.fpe_lock);
> +	}
> +
> +	/* Re-apply FPE state on the rebooted firmware. The link state does not
> +	 * change after boot, so phylink will not fire mac_link_up() again.
> +	 * Explicitly call icssg_qos_link_state_update() for any port that is up.
> +	 */
> +	if (READ_ONCE(emac0->link))
> +		icssg_qos_link_state_update(emac0->ndev);
> +	if (READ_ONCE(emac1->link))
> +		icssg_qos_link_state_update(emac1->ndev);

[Severity: Medium]
This clears fpe_active and re-applies FPE while phylink is still
running. prueth_emac_restart() is called from the NETDEV_CHANGEUPPER
handlers under rtnl, and phylink_resolve() doesn't take rtnl. The
restart neither stops phylink nor holds fpe_lock across
prueth_emac_common_stop(), prueth_emac_common_start() and the
FORWARD commands. What happens if a link event lands in the middle of
the reload?

The link change may come while the PRUs are halted. It may also come
while icssg_config() is resetting the config area with memset_io()
and the new EXPRESS_PRE_EMPTIVE_Q_MASK write. Either way,
icssg_config_ietfpe() can send R30 commands to stopped firmware, and
icssg_iet_set_preempt_mask() can race with icssg_config() on
EXPRESS_PRE_EMPTIVE_Q_MAP and Q_MASK.

A link-up right after prueth_emac_common_start() is also a problem:

CPU1 (prueth_emac_restart)        CPU2 (phylink_resolve)
prueth_emac_common_start()
                                  emac_mac_link_up()
                                    icssg_config_ietfpe(true)
                                      PREMPT_TX_ENABLE
                                      fpe_active = true
fpe_active = false
icssg_qos_link_state_update()
  icssg_config_ietfpe(true)
    PREMPT_TX_ENABLE

The second PREMPT_TX_ENABLE arrives without a PREMPT_TX_DISABLE in
between. The emac_set_mm() comment later in the series says the
firmware may ignore a repeated enable. The verify wait can then time
out and tear down an FPE setup that had just come up correctly.

Should the restart hold fpe_lock across the whole stop/start/re-apply
sequence, using an unlocked variant of the re-apply? Or should it
quiesce phylink around the firmware reload?

[Severity: Medium]
How long can this poll hold the locks above it? delay_us is the full
verify_time_ms, 128ms by default, and readx_poll_timeout() sleeps
with usleep_range((delay_us >> 2) + 1, delay_us) between reads. A
partner that answers in well under a millisecond still costs 32-128ms
after the first read, and a silent partner costs the full 384ms.

This wait runs synchronously from:

- emac_tc_setup_mqprio(), and emac_set_mm() later in the series, both
  under rtnl
- prueth_emac_restart(), under rtnl and once per port, so up to about
  768ms while both netdevs are detached
- emac_mac_link_up(), from phylink_resolve() with pl->state_mutex,
  pl->phydev_mutex and phydev->lock held, before
  netif_tx_wake_all_queues()

The v11 changelog removes phydev->lock from the mqprio path because of
the phylink conversion. However, phylink itself holds the PHY lock
around mac_link_up(), so the link-up verify still runs under it.

Could the poll use a much finer interval, say 1ms or a fraction of
verify_time_ms, and keep 3 * verify_time_ms only as the overall
timeout? Sleeps of tens of milliseconds are also outside the range
usleep_range() is meant for. Longer term, would it make sense to run
the handshake from delayed work instead of the rtnl and phylink
paths? The ethtool_mmsv helpers drive verification from a timer.

[Severity: Low]
Does this comment match the code? The clear runs after
prueth_emac_common_start() and after both ICSSG_EMAC_PORT_FORWARD
commands, not before the firmware restart.

prueth_emac_common_start() calls icssg_config(), re-applies
speed/RGMII/IPG when emac->link is set, and then calls
prueth_emac_start() and icss_iep_init(). It never calls
emac_mac_link_up() or icssg_qos_link_state_update(). The second comment
in this hunk says "phylink will not fire mac_link_up() again", which
contradicts the first.

The clear seems to be needed because fpe_active is stale once the
firmware has been reloaded while the link stays up. Could the comment,
and the v11 changelog entry, say that instead?

The if (emac0) / if (emac1) guards are also inconsistent. emac0->link and
emac1->link are dereferenced without checks right after them, and the
function already dereferences both pointers unconditionally earlier.

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
> index 21a14b3bc889b..2325a9914a48e 100644
> --- a/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
> +++ b/drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c
> @@ -785,6 +785,7 @@ static int prueth_netdev_init(struct prueth *prueth,
>  	emac->port_id = port;
>  
>  	INIT_DELAYED_WORK(&emac->stats_work, icssg_stats_work_handler);
> +	icssg_qos_init(ndev);

[ ... ]

> @@ -1197,6 +1199,8 @@ static void prueth_remove(struct platform_device *pdev)
>  		if (!eth_node)
>  			continue;
>  
> +		if (prueth->emac[i])
> +			icssg_qos_exit(prueth->emac[i]->ndev);
>  		prueth_netdev_exit(prueth, eth_node);
>  	}

[Severity: Low]
The SR2 prueth_probe() error path gets a matching icssg_qos_exit(), but
does the SR1 prueth_probe() netdev_exit loop still lack one?

drivers/net/ethernet/ti/icssg/icssg_prueth_sr1.c:prueth_probe() {
    ...
netdev_exit:
	for (i = 0; i < PRUETH_NUM_MACS; i++) {
		eth_node = prueth->eth_node[i];
		if (!eth_node)
			continue;

		prueth_netdev_exit(prueth, eth_node);
	}
    ...
}

If register_netdev() fails for the second port, the netdev and its
embedded fpe_lock are freed without mutex_destroy(). This is the only
init/exit pair in the patch that is left unbalanced.

> diff --git a/drivers/net/ethernet/ti/icssg/icssg_qos.c b/drivers/net/ethernet/ti/icssg/icssg_qos.c
> new file mode 100644
> index 0000000000000..e2ce9f6eca8b9
> --- /dev/null
> +++ b/drivers/net/ethernet/ti/icssg/icssg_qos.c
> @@ -0,0 +1,360 @@

[ ... ]

> +static int icssg_iet_verify_wait(struct prueth_emac *emac)
> +{

[ ... ]

> +	ret = readb_poll_timeout(config + PRE_EMPTION_VERIFY_STATUS,
> +				 status,
> +				 status == ICSSG_IETFPE_STATE_SUCCEEDED ||
> +				 status == ICSSG_IETFPE_STATE_FAILED,
> +				 delay_us,
> +				 timeout_us);
> +
> +	/* On timeout, status is still VERIFYING (condition never met).
> +	 * Report FAILED — the handshake did not succeed.
> +	 */
> +	if (ret == -ETIMEDOUT)
> +		iet->verify_status = ICSSG_IETFPE_STATE_FAILED;
> +	else
> +		iet->verify_status = status;
> +	if (!ret && status == ICSSG_IETFPE_STATE_FAILED)
> +		return -EIO;
> +	return ret;
> +}

[Severity: Low]
readb_poll_timeout() returns only 0 or -ETIMEDOUT, so every non-zero
return from this helper leaves verify_status set to
ICSSG_IETFPE_STATE_FAILED. The caller in icssg_config_ietfpe() then does:

	netdev_err(ndev, "MAC Merge verification failed: %s\n",
		   iet->verify_status == ICSSG_IETFPE_STATE_FAILED ?
		   "link partner rejected" : "timeout");

Can the "timeout" branch ever be taken? A partner that never answers
would be logged as "link partner rejected".

The comment above says the status is still VERIFYING on timeout. But
icssg_config_ietfpe() writes ICSSG_IETFPE_STATE_UNKNOWN to
PRE_EMPTION_VERIFY_STATUS before arming, so silent firmware would leave
UNKNOWN there.

Also, the kernel-doc for enum icssg_ietfpe_verify_states in icssg_qos.h
says FAILED and INITIAL are returned by the firmware. The driver now sets
both itself: FAILED on timeout and INITIAL on link-down.

[ ... ]

> +	if (enable && iet->mac_verify_configure) {
> +		ret = icssg_iet_verify_wait(emac);
> +		if (ret) {

[ ... ]

> +			goto disable_tx;
> +		}
> +	} else if (enable) {
> +		/* Give firmware some time to update
> +		 * PRE_EMPTION_ACTIVE_TX state
> +		 */
> +		usleep_range(100, 200);
> +	}
> +
> +	if (enable) {
> +		val = readb(config + PRE_EMPTION_ACTIVE_TX);
> +		if (val != 1) {
> +			netdev_err(ndev,
> +				   "Firmware fails to activate IET/FPE\n");
> +			ret = -EIO;
> +			goto disable_tx;
> +		}
> +		iet->fpe_active = true;

[Severity: Medium]
With verification enabled, PRE_EMPTION_ACTIVE_TX is read as soon as
icssg_iet_verify_wait() sees VERIFY_STATUS == SUCCEEDED. The non-verify
branch first waits 100-200us so the firmware can update ACTIVE_TX, and
ACTIVE_TX was cleared to 0 before arming.

What if the firmware writes VERIFY_STATUS before it sets ACTIVE_TX?
Would a successful handshake then be reported as "Firmware fails to
activate IET/FPE", followed by PREMPT_TX_DISABLE and -EIO? Should the
verify path also wait for, or poll, ACTIVE_TX?

[ ... ]

> +disable_tx:
> +	icssg_set_port_state(emac, ICSSG_EMAC_PORT_PREMPT_TX_DISABLE);
> +fallback:
> +	writeb(0, config + PRE_EMPTION_ENABLE_TX);
> +	writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
> +	if (iet->verify_status != ICSSG_IETFPE_STATE_FAILED)
> +		iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
> +	iet->fpe_active = false;
> +	icssg_iet_set_preempt_mask(emac);
> +	return ret;
> +}

[Severity: Low]
Is DISABLED the right verify_status for these paths when verification
is configured? icssg_qos_link_state_update() reports
ICSSG_IETFPE_STATE_INITIAL while mac_verify_configure is set, and its
comment says DISABLED "would misleadingly imply verify is turned off
by the user". The ethtool_mmsv helpers in net/ethtool/mm.c also only
report DISABLED when verification itself is off.

icssg_config_ietfpe() doesn't follow that. Take enable == false with
mac_verify_configure == true, for example tx-enabled off with
verify-enabled on once emac_set_mm() is wired up. The else branch
above then sets ICSSG_IETFPE_STATE_DISABLED. The fallback path here
does the same in two cases: when the R30 command fails while
verify_status is VERIFYING, and when PRE_EMPTION_ACTIVE_TX is not 1
after a SUCCEEDED handshake.

get_mm() would then report verification as disabled while
verify_enabled is true. Should both places choose INITIAL or DISABLED
based on iet->mac_verify_configure, as the link-down path does?

[Severity: Low]
Is this ordering intended? The normal disable path writes
PRE_EMPTION_ENABLE_TX=0 and PRE_EMPTION_ENABLE_VERIFY=0 before it sends
ICSSG_EMAC_PORT_PREMPT_TX_DISABLE. This rollback sends the DISABLE
command while both bytes are still 1 and clears them afterwards.
PRE_EMPTION_ACTIVE_TX is never reset here either.

On a verify timeout, the firmware's verify state machine may still be
running when the DISABLE arrives, and the config block still asks for
preemption and verify. Would it be safer to clear these bytes before
sending the command?

[ ... ]

> +static int icssg_iet_change_preemptible_tcs(struct prueth_emac *emac)
> +{
> +	struct prueth_qos_iet *iet = &emac->qos.iet;
> +	int ret;
> +
> +	mutex_lock(&iet->fpe_lock);
> +	if (!iet->fpe_enabled && !iet->preemptible_tcs) {
> +		if (iet->fpe_active)
> +			ret = icssg_config_ietfpe(emac->ndev, false);
> +		else
> +			ret = 0;
> +		mutex_unlock(&iet->fpe_lock);
> +		return ret;
> +	}
> +
> +	/* If FPE is already active, only the queue mask needs updating.
> +	 * Skip the full enable/verify handshake to avoid unnecessary
> +	 * verify cycles and to prevent mqprio from failing on a partner
> +	 * that rejects verify.
> +	 */
> +	if (iet->fpe_active) {
> +		icssg_iet_set_preempt_mask(emac);
> +		mutex_unlock(&iet->fpe_lock);
> +		return 0;
> +	}
> +
> +	ret = icssg_config_ietfpe(emac->ndev, iet->fpe_enabled);
> +	mutex_unlock(&iet->fpe_lock);
> +	return ret;
> +}

[Severity: Medium]
Is the early-return condition right when fpe_enabled is false but a
qdisc has preemptible TCs? That is a normal state. It happens when
mqprio is configured before MAC Merge TX is turned on with ethtool,
or when tx-enabled is switched off while the qdisc stays attached.

Take fpe_enabled == false, preemptible_tcs != 0 and fpe_active ==
false. The first test fails because of preemptible_tcs and the
fpe_active shortcut doesn't apply, so the function falls through to
icssg_config_ietfpe(emac->ndev, false). That sends a
PREMPT_TX_DISABLE R30 command to firmware that is already inactive,
on every mqprio change and on every link-up. If the command times
out, emac_tc_setup_mqprio() rejects the qdisc. The call also rewrites
verify_status to ICSSG_IETFPE_STATE_DISABLED, overwriting the INITIAL
value that icssg_qos_link_state_update() set on link-down.

The v11 changelog says this early return exists to avoid exactly this
spurious PREMPT_TX_DISABLE for non-FPE users, but it only covers
preemptible_tcs == 0.

The reverse case looks wrong too. Suppose fpe_active is ever true
while fpe_enabled is false and preemptible_tcs is set. The shortcut
below would then only rewrite the queue mask and leave TX preemption
enabled.

Since preemptible_tcs only matters while FPE is enabled, should the
test simply be !iet->fpe_enabled?

[Severity: Medium]
What happens here when fpe_enabled is true but fpe_active is false?

That state is reachable later in the series. emac_set_mm() stores
iet->fpe_enabled = cfg->tx_enabled before it calls icssg_config_ietfpe().
If verify then fails, fpe_enabled stays set and the fallback leaves
fpe_active false.

In that state, a plain mqprio offload with preemptible_tcs == 0 goes
through:

emac_tc_setup_mqprio()
  icssg_iet_change_preemptible_tcs()
    icssg_config_ietfpe(ndev, true)
      icssg_iet_verify_wait()   <- blocks up to 3 * verify_time_ms

The early return needs !fpe_enabled and the shortcut needs fpe_active, so
neither applies. The full enable/verify handshake runs again under rtnl,
taking up to about 384ms with the default verify time.

If it fails again, emac_tc_setup_mqprio() calls netdev_reset_tc() and the
qdisc is rejected, even though no TC is marked preemptible. The same
retry also runs on mqprio teardown (num_tc == 0).

The comment above says the shortcut exists to keep mqprio from failing on
a partner that rejects verify. Should the not-active case be covered too?

[ ... ]

> +static int emac_tc_setup_mqprio(struct net_device *ndev, void *type_data)
> +{

[ ... ]

> +	mutex_lock(&iet->fpe_lock);
> +	if (!qopt->num_tc) {
> +		iet->preemptible_tcs = 0;
> +	} else {
> +		memcpy(&p_mqprio->qopt, qopt, sizeof(*qopt));
> +		iet->preemptible_tcs = mqprio->preemptible_tcs;
> +	}
> +	mutex_unlock(&iet->fpe_lock);
> +
> +	ret = icssg_iet_change_preemptible_tcs(emac);
> +	if (ret) {
> +		mutex_lock(&iet->fpe_lock);
> +		iet->preemptible_tcs = 0;
> +		memset(&p_mqprio->qopt, 0, sizeof(p_mqprio->qopt));
> +		mutex_unlock(&iet->fpe_lock);
> +		netdev_reset_tc(ndev);
> +	}

[Severity: Medium]
This puts a potentially long wait between disabling the port and
stopping the TX queues. An rtnl caller inside icssg_iet_verify_wait(),
emac_tc_setup_mqprio() here or emac_set_mm() later in the series,
holds fpe_lock for up to 3 * verify_time_ms, 384ms by default.
emac_mac_link_down() sends ICSSG_EMAC_PORT_DISABLE and then blocks on
fpe_lock in icssg_qos_link_state_update(). It is still inside
phylink_resolve() with the phylink and PHY locks held.

Until that wait ends, netif_tx_stop_all_queues() and
prueth_cleanup_tx_ts() don't run. netif_carrier_off() only schedules
the linkwatch qdisc deactivation. The stack can keep queueing frames
to a port the firmware has already disabled, and pending TX timestamp
skbs are held longer.

Nothing shortens the wait either. The poll condition in
icssg_iet_verify_wait() only looks for SUCCEEDED or FAILED, so
emac->link going to 0 doesn't end it.

Could emac_mac_link_down() stop the queues and clean up TX timestamps
before the QoS update? Could icssg_iet_verify_wait() also bail out
once !READ_ONCE(emac->link)?

[Severity: Medium]
fpe_lock is dropped between publishing the new qopt/preemptible_tcs,
applying them, and rolling them back. Phylink link callbacks run from
phylink_resolve() without rtnl. Can a link flap land in that window?

CPU1 (tc)                       CPU2 (phylink)
emac_tc_setup_mqprio()
  icssg_iet_change_preemptible_tcs()
  returns error
                                emac_mac_link_down()
                                emac_mac_link_up()
                                  icssg_qos_link_state_update()
                                    icssg_iet_change_preemptible_tcs()
                                      icssg_config_ietfpe(fpe_enabled)
                                        fpe_active = true
                                        icssg_iet_set_preempt_mask()
  mutex_lock(&iet->fpe_lock)
  iet->preemptible_tcs = 0
  memset(&p_mqprio->qopt, 0, ...)

If the configure on CPU2 succeeds, EXPRESS_PRE_EMPTIVE_Q_MAP/Q_MASK is
programmed for the rejected TC mapping. The rollback then zeroes the
software state but never calls icssg_iet_set_preempt_mask(). The queues
stay marked preemptible for a qdisc that was never installed.

Could the failure decision and the rollback happen in one fpe_lock
critical section? Alternatively, the mask could be re-synced after the
rollback.

[ ... ]

> +void icssg_qos_link_state_update(struct net_device *ndev)
> +{

[ ... ]

> +	if (!READ_ONCE(emac->link)) {
> +		void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
> +

[Severity: Medium]
The link state is sampled before fpe_lock is taken and isn't
re-checked under it. The phylink callbacks are serialized against
each other, but prueth_emac_restart() calls this function under rtnl
while phylink_resolve() can run at the same time. Can a stale
link-down decision undo a fresh enable?

CPU1 (prueth_emac_restart)        CPU2 (phylink_resolve)
READ_ONCE(emac0->link) == 1
icssg_qos_link_state_update()
                                  emac_mac_link_down()
                                    WRITE_ONCE(emac->link, 0)
  !READ_ONCE(emac->link) is true
                                  emac_mac_link_up()
                                    WRITE_ONCE(emac->link, 1)
                                    icssg_qos_link_state_update()
                                      icssg_config_ietfpe(true)
                                        fpe_active = true
  mutex_lock(&iet->fpe_lock)
  ENABLE_TX = 0, ENABLE_VERIFY = 0
  fpe_active = false
  icssg_iet_set_preempt_mask()

At that point the link is up and the firmware has just accepted
PREMPT_TX_ENABLE. CPU1 still zeroes PRE_EMPTION_ENABLE_TX and
PRE_EMPTION_ENABLE_VERIFY, clears fpe_active, sets verify_status to
INITIAL or DISABLED, and resets every queue to express. Nothing
re-applies the configuration until the next link change, and the
firmware is never sent PREMPT_TX_DISABLE.

Should emac->link be read only after fpe_lock is held, so the branch
reflects the link state at the time the registers are written?

[Severity: Medium]
Does checking emac->link under fpe_lock actually serialize against
the phylink callbacks? emac_mac_link_down() and emac_mac_link_up()
write emac->link and send ICSSG_EMAC_PORT_DISABLE or
ICSSG_EMAC_PORT_FORWARD before they take fpe_lock, and
phylink_resolve() runs them without rtnl. The rtnl callers of
icssg_config_ietfpe(), emac_tc_setup_mqprio() here and emac_set_mm()
later in the series, can interleave like this:

CPU1 (rtnl)                       CPU2 (phylink_resolve)
icssg_config_ietfpe()
  READ_ONCE(emac->link) == 1
                                  emac_mac_link_down()
                                    WRITE_ONCE(emac->link, 0)
                                    icssg_set_port_state(DISABLE)
                                    icssg_qos_link_state_update()
                                      mutex_lock(&iet->fpe_lock)
  icssg_set_port_state(PREMPT_TX_ENABLE)
  icssg_iet_verify_wait()

The PREMPT_TX_ENABLE command reaches a port that was just disabled.
Suppose the enable completes, for example without verification. CPU2
then gets fpe_lock, and the link-down branch only zeroes
PRE_EMPTION_ENABLE_TX and PRE_EMPTION_ENABLE_VERIFY. It never sends
PREMPT_TX_DISABLE, so the firmware keeps TX preemption enabled while
the driver reports it inactive. With verification on,
phylink_resolve() also stays blocked on fpe_lock for the whole verify
wait.

The link-up side has a similar window. emac_mac_link_up() publishes
emac->link = 1 before half duplex, RGMII, IPG, speed and
ICSSG_EMAC_PORT_FORWARD are programmed, so an rtnl caller that sees
link == 1 there can send PREMPT_TX_ENABLE before the port is set up.

Should emac->link and the port state commands be updated under
fpe_lock, or should icssg_config_ietfpe() re-check the link after the
R30 command? Does the firmware accept PREMPT_TX_ENABLE after
PORT_DISABLE, or before PORT_FORWARD?

[ ... ]

> +		mutex_lock(&iet->fpe_lock);
> +		writeb(0, config + PRE_EMPTION_ENABLE_TX);
> +		writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
> +		iet->fpe_active = false;

[Severity: Low]
On link-down this only zeroes ENABLE_TX/ENABLE_VERIFY and clears
fpe_active. No ICSSG_EMAC_PORT_PREMPT_TX_DISABLE command is sent. Can the
firmware be left with TX preemption enabled?

Take this sequence with the ethtool ops added later in the series:

1. FPE is enabled and active, then the link goes down.
2. ethtool --set-mm tx-enabled off runs while the link is down.
   icssg_config_ietfpe() returns 0 early because !emac->link.
3. The link comes back up with preemptible_tcs == 0.
   icssg_iet_change_preemptible_tcs() takes its early return because
   fpe_active is already false.

The last preemption command the firmware received is then
PREMPT_TX_ENABLE, while the driver reports FPE inactive.
PRE_EMPTION_ACTIVE_TX is also left at 1. Elsewhere the driver treats the
R30 command as the on/off switch for firmware TX preemption.

In this state the queue mask is reset to all-express, so the visible
effect may be limited, but the firmware and driver state no longer agree.

[ ... ]

> @@ -0,0 +1,360 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Texas Instruments ICSSG PRUETH QoS submodule
> + * Copyright (C) 2023 Texas Instruments Incorporated - http://www.ti.com/
> + */
> +
> +#include "icssg_prueth.h"
> +#include "icssg_switch_map.h"
> +
> +static void icssg_iet_set_preempt_mask(struct prueth_emac *emac)
> +{
> +	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
> +	struct prueth_qos_mqprio *p_mqprio = &emac->qos.mqprio;
> +	struct tc_mqprio_qopt *qopt = &p_mqprio->qopt;
> +	struct prueth_qos_iet *iet = &emac->qos.iet;
> +	int prempt_mask = 0, i;
> +	u8 tc, num_tc;
> +
> +	if (!iet->preemptible_tcs)
> +		goto reset_hw;
> +
> +	if (iet->fpe_active) {
> +		/* Reset all Q_MAP entries first to clear any stale preemptible
> +		 * entries from a prior wider TC mapping.
> +		 */
> +		for (i = 0; i < ICSSG_MAX_TC_QUEUES; i++)
> +			writeb(0, config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
> +
> +		/* Start with all queues express. Only clear bits for queues
> +		 * that are explicitly mapped to a preemptible TC. Queues not
> +		 * covered by any TC (untagged, XDP, special priority) remain
> +		 * express by default.
> +		 */
> +		prempt_mask = ICSSG_EXPRESS_Q_MASK_ALL;
> +		num_tc = p_mqprio->qopt.num_tc;
> +		for (tc = 0; tc < num_tc; tc++) {
> +			if (iet->preemptible_tcs & BIT(tc)) {
> +				for (i = qopt->offset[tc]; i < qopt->offset[tc] + qopt->count[tc]; i++) {
> +					writeb(ICSSG_PREEMPTIBLE_Q_MARK,
> +					       config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
> +					prempt_mask &= ~BIT(i);
> +				}
> +			}
> +		}
> +		writeb(prempt_mask, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
> +		return;
> +	}
> +
> +reset_hw:
> +	/* Reset to default: all queues as express */
> +	for (i = 0; i < ICSSG_MAX_TC_QUEUES; i++)
> +		writeb(0, config + EXPRESS_PRE_EMPTIVE_Q_MAP + i);
> +	writeb(ICSSG_EXPRESS_Q_MASK_ALL, config + EXPRESS_PRE_EMPTIVE_Q_MASK);
> +}
> +
> +static int icssg_iet_verify_wait(struct prueth_emac *emac)
> +{
> +	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
> +	struct prueth_qos_iet *iet = &emac->qos.iet;
> +	unsigned long delay_us, timeout_us;
> +	u32 status;
> +	int ret;
> +
> +	delay_us = iet->verify_time_ms * 1000;
> +	timeout_us = delay_us * ICSSG_IET_VERIFY_ATTEMPTS;
> +
> +	ret = readb_poll_timeout(config + PRE_EMPTION_VERIFY_STATUS,
> +				 status,
> +				 status == ICSSG_IETFPE_STATE_SUCCEEDED ||
> +				 status == ICSSG_IETFPE_STATE_FAILED,
> +				 delay_us,
> +				 timeout_us);
> +
> +	/* On timeout, status is still VERIFYING (condition never met).
> +	 * Report FAILED — the handshake did not succeed.
> +	 */
> +	if (ret == -ETIMEDOUT)
> +		iet->verify_status = ICSSG_IETFPE_STATE_FAILED;
> +	else
> +		iet->verify_status = status;
> +	if (!ret && status == ICSSG_IETFPE_STATE_FAILED)
> +		return -EIO;
> +	return ret;
> +}
> +
> +/* Direct synchronous configuration of IET FPE.
> + * Caller must hold iet->fpe_lock.
> + */
> +int icssg_config_ietfpe(struct net_device *ndev, bool enable)
> +{
> +	struct prueth_emac *emac = netdev_priv(ndev);
> +	void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
> +	struct prueth_qos_iet *iet = &emac->qos.iet;
> +	int ret;
> +	u8 val;
> +
> +	lockdep_assert_held(&iet->fpe_lock);
> +
> +	if (!READ_ONCE(emac->link)) {
> +		netdev_dbg(ndev, "cannot change IET/FPE state when interface is down\n");
> +		return 0;
> +	}
> +
> +	/* Update FPE Tx enable bit (PRE_EMPTION_ENABLE_TX) if
> +	 * fpe_enabled is set to enable MM in Tx direction
> +	 */
> +	writeb(enable ? 1 : 0, config + PRE_EMPTION_ENABLE_TX);
> +	writew(iet->tx_min_frag_size + ETH_FCS_LEN,
> +	       config + PRE_EMPTION_ADD_FRAG_SIZE_LOCAL);
> +
> +	/* If FPE is to be enabled, first configure MAC Verify state
> +	 * machine in firmware as firmware kicks the Verify process
> +	 * as soon as ICSSG_EMAC_PORT_PREMPT_TX_ENABLE command is
> +	 * received.
> +	 */
> +	if (enable && iet->mac_verify_configure) {
> +		writeb(0, config + PRE_EMPTION_ACTIVE_TX);
> +		writeb(ICSSG_IETFPE_STATE_UNKNOWN, config + PRE_EMPTION_VERIFY_STATUS);
> +		writeb(1, config + PRE_EMPTION_ENABLE_VERIFY);
> +		writel(iet->verify_time_ms, config + PRE_EMPTION_VERIFY_TIME);
> +		iet->verify_status = ICSSG_IETFPE_STATE_VERIFYING;
> +	} else {
> +		if (enable)
> +			writeb(0, config + PRE_EMPTION_ACTIVE_TX);
> +		writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
> +		iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
> +	}
> +
> +	/* Send command to enable FPE Tx side. Rx is always enabled */
> +	ret = icssg_set_port_state(emac,
> +				   enable ? ICSSG_EMAC_PORT_PREMPT_TX_ENABLE :
> +					    ICSSG_EMAC_PORT_PREMPT_TX_DISABLE);
> +	if (ret) {
> +		netdev_err(ndev, "TX preempt %s command failed\n",
> +			   str_enable_disable(enable));
> +		goto fallback;
> +	}
> +
> +	if (enable && iet->mac_verify_configure) {
> +		ret = icssg_iet_verify_wait(emac);
> +		if (ret) {
> +			netdev_err(ndev, "MAC Merge verification failed: %s\n",
> +				   iet->verify_status == ICSSG_IETFPE_STATE_FAILED ?
> +				   "link partner rejected" : "timeout");
> +			goto disable_tx;
> +		}
> +	} else if (enable) {
> +		/* Give firmware some time to update
> +		 * PRE_EMPTION_ACTIVE_TX state
> +		 */
> +		usleep_range(100, 200);
> +	}
> +
> +	if (enable) {
> +		val = readb(config + PRE_EMPTION_ACTIVE_TX);
> +		if (val != 1) {
> +			netdev_err(ndev,
> +				   "Firmware fails to activate IET/FPE\n");
> +			ret = -EIO;
> +			goto disable_tx;
> +		}
> +		iet->fpe_active = true;
> +	} else {
> +		iet->fpe_active = false;
> +	}
> +
> +	icssg_iet_set_preempt_mask(emac);
> +	netdev_dbg(ndev, "IET FPE %s successfully\n",
> +		   str_enable_disable(enable));
> +	return 0;
> +
> +disable_tx:
> +	icssg_set_port_state(emac, ICSSG_EMAC_PORT_PREMPT_TX_DISABLE);
> +fallback:
> +	writeb(0, config + PRE_EMPTION_ENABLE_TX);
> +	writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
> +	if (iet->verify_status != ICSSG_IETFPE_STATE_FAILED)
> +		iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
> +	iet->fpe_active = false;
> +	icssg_iet_set_preempt_mask(emac);
> +	return ret;
> +}
> +
> +void icssg_qos_init(struct net_device *ndev)
> +{
> +	struct prueth_emac *emac = netdev_priv(ndev);
> +	struct prueth_qos_iet *iet = &emac->qos.iet;
> +
> +	mutex_init(&iet->fpe_lock);
> +	/* Set default values to prevent garbage values during .get_mm() */
> +	iet->verify_time_ms = ICSSG_IET_MAX_VERIFY_TIME;
> +	iet->tx_min_frag_size = ETH_ZLEN;
> +	iet->verify_status = ICSSG_IETFPE_STATE_DISABLED;
> +}
> +EXPORT_SYMBOL_GPL(icssg_qos_init);
> +
> +void icssg_qos_exit(struct net_device *ndev)
> +{
> +	struct prueth_emac *emac = netdev_priv(ndev);
> +
> +	mutex_destroy(&emac->qos.iet.fpe_lock);
> +}
> +EXPORT_SYMBOL_GPL(icssg_qos_exit);
> +
> +static int icssg_iet_change_preemptible_tcs(struct prueth_emac *emac)
> +{
> +	struct prueth_qos_iet *iet = &emac->qos.iet;
> +	int ret;
> +
> +	mutex_lock(&iet->fpe_lock);
> +	if (!iet->fpe_enabled && !iet->preemptible_tcs) {
> +		if (iet->fpe_active)
> +			ret = icssg_config_ietfpe(emac->ndev, false);
> +		else
> +			ret = 0;
> +		mutex_unlock(&iet->fpe_lock);
> +		return ret;
> +	}
> +
> +	/* If FPE is already active, only the queue mask needs updating.
> +	 * Skip the full enable/verify handshake to avoid unnecessary
> +	 * verify cycles and to prevent mqprio from failing on a partner
> +	 * that rejects verify.
> +	 */
> +	if (iet->fpe_active) {
> +		icssg_iet_set_preempt_mask(emac);
> +		mutex_unlock(&iet->fpe_lock);
> +		return 0;
> +	}
> +
> +	ret = icssg_config_ietfpe(emac->ndev, iet->fpe_enabled);
> +	mutex_unlock(&iet->fpe_lock);
> +	return ret;
> +}
> +
> +static int emac_tc_query_caps(struct net_device *ndev, void *type_data)
> +{
> +	struct tc_query_caps_base *base = type_data;
> +
> +	switch (base->type) {
> +	case TC_SETUP_QDISC_MQPRIO: {
> +		struct tc_mqprio_caps *caps = base->caps;
> +
> +		caps->validate_queue_counts = true;
> +		return 0;
> +	}
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +}
> +
> +static int emac_tc_setup_mqprio(struct net_device *ndev, void *type_data)
> +{
> +	struct prueth_emac *emac = netdev_priv(ndev);
> +	struct prueth_qos_mqprio *p_mqprio = &emac->qos.mqprio;
> +	struct tc_mqprio_qopt_offload *mqprio = type_data;
> +	struct prueth_qos_iet *iet = &emac->qos.iet;
> +	struct tc_mqprio_qopt *qopt = &mqprio->qopt;
> +	int tc, offset, count, ret;
> +
> +	/* Validate parameters */
> +	if (qopt->num_tc > ICSSG_MAX_TC_QUEUES) {

[Severity: Medium]
Is mqprio validated against the right queue count?
validate_queue_counts makes sch_mqprio check offsets and counts
against ndev->real_num_tx_queues, and emac_tc_setup_mqprio() only
checks num_tc against ICSSG_MAX_TC_QUEUES. On this driver,
real_num_tx_queues only follows emac->tx_ch_num once emac_ndo_open()
calls netif_set_real_num_tx_queues():

- prueth_netdev_init() allocates PRUETH_MAX_TX_QUEUES (4) TX queues
  but sets emac->tx_ch_num = 1
- emac_set_channels() only runs while the interface is down and only
  updates emac->tx_ch_num

That breaks two sequences. First, after an open/close cycle and
ethtool -L tx 4, a 4-queue mqprio is rejected while the device is
down, because real_num_tx_queues is still 1.

Second, a 4-queue mqprio installed before the first open, or after
ethtool -L lowers the channel count, is accepted. emac_ndo_open()
then shrinks real_num_tx_queues. netif_setup_tc() warns, drops the
stack's TC mapping and sets num_tc to 0 without calling ndo_setup_tc.

The driver's copy in emac->qos.mqprio.qopt and iet->preemptible_tcs
still describes queues that are no longer active. On the next FPE
enable or link-up, icssg_iet_set_preempt_mask() programs
EXPRESS_PRE_EMPTIVE_Q_MAP and EXPRESS_PRE_EMPTIVE_Q_MASK from that
stale copy.

Should emac_tc_setup_mqprio() validate against emac->tx_ch_num? Or
should emac_set_channels() keep real_num_tx_queues in sync, or refuse
channel changes while an mqprio offload is installed?

> +		NL_SET_ERR_MSG_MOD(mqprio->extack,
> +				   "number of traffic classes exceeds hardware limit");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (mqprio->flags & TC_MQPRIO_F_SHAPER) {
> +		NL_SET_ERR_MSG_MOD(mqprio->extack, "traffic shaping is not supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (mqprio->flags & (TC_MQPRIO_F_MIN_RATE | TC_MQPRIO_F_MAX_RATE)) {
> +		NL_SET_ERR_MSG_MOD(mqprio->extack, "per-queue rate limiting is not supported");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (!qopt->num_tc) {
> +		netdev_reset_tc(ndev);
> +	} else {
> +		netdev_set_num_tc(ndev, qopt->num_tc);
> +
> +		for (tc = 0; tc < qopt->num_tc; tc++) {
> +			count = qopt->count[tc];
> +			offset = qopt->offset[tc];
> +			netdev_set_tc_queue(ndev, tc, count, offset);
> +		}
> +	}
> +
> +	netdev_dbg(ndev, "dev->num_tc %u dev->real_num_tx_queues %u\n",
> +		   ndev->num_tc, ndev->real_num_tx_queues);
> +
> +	mutex_lock(&iet->fpe_lock);
> +	if (!qopt->num_tc) {
> +		iet->preemptible_tcs = 0;
> +	} else {
> +		memcpy(&p_mqprio->qopt, qopt, sizeof(*qopt));
> +		iet->preemptible_tcs = mqprio->preemptible_tcs;
> +	}
> +	mutex_unlock(&iet->fpe_lock);
> +
> +	ret = icssg_iet_change_preemptible_tcs(emac);
> +	if (ret) {
> +		mutex_lock(&iet->fpe_lock);
> +		iet->preemptible_tcs = 0;
> +		memset(&p_mqprio->qopt, 0, sizeof(p_mqprio->qopt));
> +		mutex_unlock(&iet->fpe_lock);
> +		netdev_reset_tc(ndev);
> +	}
> +
> +	return ret;
> +}
> +
> +int icssg_qos_ndo_setup_tc(struct net_device *ndev, enum tc_setup_type type,
> +			   void *type_data)
> +{
> +	switch (type) {
> +	case TC_QUERY_CAPS:
> +		return emac_tc_query_caps(ndev, type_data);
> +	case TC_SETUP_QDISC_MQPRIO:
> +		return emac_tc_setup_mqprio(ndev, type_data);
> +	default:
> +		return -EOPNOTSUPP;
> +	}
> +}
> +EXPORT_SYMBOL_GPL(icssg_qos_ndo_setup_tc);
> +
> +void icssg_qos_link_state_update(struct net_device *ndev)
> +{
> +	struct prueth_emac *emac = netdev_priv(ndev);
> +	struct prueth_qos_iet *iet = &emac->qos.iet;
> +	int ret;
> +
> +	if (!READ_ONCE(emac->link)) {
> +		void __iomem *config = emac->dram.va + ICSSG_CONFIG_OFFSET;
> +
> +		/* Clear FPE active state on link-down so get_mm() reports
> +		 * accurate tx_active and verify_status while link is down.
> +		 * Also zero the FW preemption registers to prevent divergence
> +		 * if a concurrent enable was interrupted by link-down.
> +		 */
> +		mutex_lock(&iet->fpe_lock);
> +		writeb(0, config + PRE_EMPTION_ENABLE_TX);
> +		writeb(0, config + PRE_EMPTION_ENABLE_VERIFY);
> +		iet->fpe_active = false;
> +		/* INITIAL: verify is configured but link is down; it will
> +		 * restart when the link comes back up. DISABLED would
> +		 * misleadingly imply verify is turned off by the user.
> +		 */
> +		iet->verify_status = iet->mac_verify_configure ?
> +			ICSSG_IETFPE_STATE_INITIAL : ICSSG_IETFPE_STATE_DISABLED;
> +		icssg_iet_set_preempt_mask(emac);
> +		mutex_unlock(&iet->fpe_lock);
> +		return;
> +	}
> +
> +	ret = icssg_iet_change_preemptible_tcs(emac);
> +	if (ret)
> +		netdev_dbg(ndev, "IET FPE configuration failed\n");
> +}
> +EXPORT_SYMBOL_GPL(icssg_qos_link_state_update);

[Severity: Low]
sch_mqprio sets TC_MQPRIO_F_SHAPER whenever TCA_MQPRIO_SHAPER is
present, including TC_MQPRIO_SHAPER_DCB, which means no shaping. In
channel mode mqprio_enable_offload() passes those flags to the driver,
so a command like

  tc qdisc add dev eth0 root mqprio ... hw 1 mode channel shaper dcb

is rejected with -EOPNOTSUPP and "traffic shaping is not supported".
That happens even though it asks for no shaping. The same command
without the shaper argument is accepted.

Should this test mqprio->shaper != TC_MQPRIO_SHAPER_DCB instead?
am65-cpsw-qos.c also looks at mqprio->shaper rather than at the flag.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216160344.166468-1-m-malladi%40ti.com
