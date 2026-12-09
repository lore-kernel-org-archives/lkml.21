Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807084;
	b=aJllunFe7dk/VN7Rrf7xa3ZFCmr0caplDT9ma3Crx/KX/Z1jlGMIxQmi90Lbv9x5ds1K
	 7tXq4QfiBIpTt4eSwO/qflnsY7rKBhe+SuQ+Z+A7rrLN1PYzvHJDOBVpuLwP58nLSsc2P
	 NmkY1nKKrNpoCl/5LOPlfL444vvtFGKleYvleio3p5jLnjGI/WEfFSvmCzqWKgud4tVyB
	 fRNmewbLe0wHe6Sr/hmZGO54otDDa0W0p8pf+LrXwazriSD1A61r8vMOEdfsXwDgyMO66
	 xqb7vWcHa7DBh4PBAXPNfnwqy+HlUh17xNwthLiR0o3a5ntCOB0GWHwmd8B5o8ndr6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807084;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fiqCSjiUsdTjsXjLgTO7xyW77KoPlWHx35LTIrEuRSk=;
	b=yLsxDw2u2GHXqr72TLNQoDbj1CvgIcT/f+QXapj/R6a2WLufdq/ZfWLV0m7IJT8oWDC6
	 XXFEAcSS6LpExuiCCJLBK7jPVi6WC2F2/QsBLqMjVSE05DBPeC2BVDRoCjB+xLGF6POP4
	 JJ+sHYL8nFJVI5zW9uBzucZOBzQtdAR8zNGn6hHPPAZEswQ4TIfKJG+OWAO6LrvxB1TF3
	 k/Ip681fcw3Ek5qBBRW7zrvj92NUvguuU+QepHVDscFq4/Y5YkWDWpGzWHsD8h/U37nEU
	 pqGL99n3ojr3yo1SmaPL7JxsKJqwkHhCEyTJB0ltzvb027qya3xczxNHNgQN/WhuFaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzfgCmu+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B6C606A695;
	Wed,  9 Dec 2026 09:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IzfgCmu+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9791F00A04;
	Wed,  9 Dec 2026 09:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807084;
	bh=fiqCSjiUsdTjsXjLgTO7xyW77KoPlWHx35LTIrEuRSk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IzfgCmu+1/j3/OcaxxzYOrPSF1+/mgapk0jdl380SsLLorPOAWCR+c7wFiH1KW3r/
	 DRHFUne7awqSMwiXtDGPNDGcT1523IBLsyA4vip8g8a3KAQN2WzJz2FFSZNxXygxtI
	 Qh7waPxM8TSMm5GiYQ8R0wpGD12nHeaJM6iae8pSRXdTfuhrCAhy/FWfahWODoCq3R
	 DSJ91jQM01I8Qa5iafs+Otd6ZVEgPNlqHyuRHPNPJayz2LyPO8lQPNrpDbb6YZHd6l
	 s/wo7XjfP0q9+lIxFf4Cse1gczWM35riWAJOpgb4TrAR49rqHSzLatY7tVzALRx/bz
	 giJwM2P+qTp6A==
Subject: Re: [PATCH net-next v20 4/4] hinic3: Add ethtool pause param ops
From: netdev-bot+sashiko@kernel.org
To: gongfan1@huawei.com
Cc: wudi234@huawei.com, tengpeisen@huawei.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, andrew+netdev@lunn.ch, ioana.ciornei@nxp.com,
 maxime.chevallier@bootlin.com, mohsin.bashr@gmail.com,
 dimitri.daskalakis1@gmail.com, hramamurthy@google.com,
 larysa.zaremba@intel.com, vadim.fedorenko@linux.dev,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 zhoushuai28@huawei.com, wulike1@huawei.com
Date: Wed, 09 Dec 2026 09:04:42 +0000
Message-ID: <179680708260.3148.14766864431670840290@kernel.org>
In-Reply-To: <679cdc9272a748fafa4a7023247e9611a9e6ed3f.1796460256.git.gongfan1@huawei.com>
References: <679cdc9272a748fafa4a7023247e9611a9e6ed3f.1796460256.git.gongfan1@huawei.com>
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

- [Medium] hinic3_set_pauseparam() and hinic3_get_pauseparam() take pause
  autoneg from the pause-config auto_neg byte returned by…
- [Medium] hinic3_get_pauseparam() reports whatever rx_pause/tx_pause the
  firmware returns for L2NIC_CMD_CFG_PAUSE_INFO GET on every successful…
- [Low] hinic3_set_pauseparam() passes the result of
  hinic3_get_pause_info()/hinic3_set_pause_info() straight back to the…

--

hinic3: Add ethtool pause param ops

This commit adds .get_pauseparam and .set_pauseparam callbacks for the
hinic3 PF, backed by the L2NIC_CMD_CFG_PAUSE_INFO firmware command. It
replaces the pause_set flag with a cfg_mutex that protects the cached
pause state. PFs now query the initial pause state in hinic3_sw_init().

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> index 2d9caf859935e..edb662059e14e 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> @@ -825,6 +825,70 @@ static void hinic3_get_pause_stats(struct net_device *netdev,
>  	kfree(ps);
>  }
>  
> +static void hinic3_get_pauseparam(struct net_device *netdev,
> +				  struct ethtool_pauseparam *pause)
> +{
> +	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
> +	struct hinic3_nic_pause_config nic_pause = {};
> +	int err;
> +
> +	err = hinic3_get_pause_info(nic_dev, &nic_pause);
> +	if (!err) {
> +		mutex_lock(&nic_dev->nic_cfg.cfg_mutex);
> +		nic_dev->nic_cfg.nic_pause = nic_pause;
> +		mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
> +		pause->autoneg  = !!nic_pause.auto_neg;
> +		pause->rx_pause = nic_pause.rx_pause;
> +		pause->tx_pause = nic_pause.tx_pause;

[Severity: Medium]
Can this report and cache rx/tx values that differ from the ones the last
ethtool -A programmed?

Each successful firmware GET goes straight to userspace. It also
overwrites the cached configured state in nic_dev->nic_cfg.nic_pause.

The older hinic driver for the same firmware family does not trust the
firmware GET rx/tx values after an explicit set, or when pause autoneg is
off:

drivers/net/ethernet/huawei/hinic/hinic_ethtool.c:hinic_get_pauseparam() {
    ...
	if (!err) {
		pause->autoneg = pause_info.auto_neg;
		if (nic_cfg->pause_set || !pause_info.auto_neg) {
			pause->rx_pause = nic_cfg->rx_pause;
			pause->tx_pause = nic_cfg->tx_pause;
    ...
}

That driver also pushes the cached values back to firmware on link up in
hinic_refresh_nic_cfg(). This patch removes the hinic3 pause_set field
(commented "Valid when pfc is disabled") and adds no matching logic.

ethnl_set_pause() fills params from get_pauseparam() before it applies
the user attributes. If hinic3 firmware behaves like its predecessor,
would a partial change like "ethtool -A ethX rx off" write the tx value
reported by firmware back to hardware, instead of the configured one?

> +	} else {

[ ... ]

> +static int hinic3_set_pauseparam(struct net_device *netdev,
> +				 struct ethtool_pauseparam *pause)
> +{

[ ... ]

> +	err = hinic3_get_pause_info(nic_dev, &cur);
> +	if (err) {
> +		mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
> +		return err;
> +	}
> +	nic_pause.auto_neg = cur.auto_neg;
> +	/* Pause autoneg is not user-configurable.  Reject an explicit
> +	 * change instead of silently ignoring it.
> +	 */
> +	if (!!pause->autoneg != !!nic_pause.auto_neg) {
> +		mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
> +		return -EOPNOTSUPP;
> +	}

[Severity: Medium]
Should this check compare against the link autoneg state instead of the
auto_neg byte in the pause config?

The kernel-doc for struct ethtool_pauseparam in
include/uapi/linux/ethtool.h says:

  Drivers should reject a non-zero setting of @autoneg when
  autoneogotiation is disabled (or not supported) for the link.

hinic3_get_pauseparam() and this setter both use only the auto_neg value
returned by L2NIC_CMD_CFG_PAUSE_INFO. hinic3_get_link_settings() takes
link autoneg from a different firmware field:

	link_settings->autoneg = port_info.autoneg_state == PORT_CFG_AN_ON ?
				 AUTONEG_ENABLE : AUTONEG_DISABLE;

Suppose firmware reports pause auto_neg=1 while autoneg_state is not
PORT_CFG_AN_ON. Then ethtool -a shows pause autoneg on, this setter
accepts autoneg on, and ethtool shows link autoneg off for the same port.

The older hinic driver compares against the link state:

drivers/net/ethernet/huawei/hinic/hinic_ethtool.c:hinic_set_pauseparam() {
    ...
	if (pause->autoneg != port_cap.autoneg_state)
		return -EOPNOTSUPP;
    ...
}

On link up, hinic_refresh_nic_cfg() also copies the link state into the
pause byte:

	if (nic_cfg->pause_set || !port_cap.autoneg_state) {
		nic_cfg->auto_neg = port_cap.autoneg_state;
		pause_info.auto_neg = nic_cfg->auto_neg;

This suggests the firmware does not keep the two values in sync on its
own.

This setter writes cur.auto_neg back unchanged. How would pause autoneg
follow a change of link autoneg?

> +
> +	err = hinic3_set_pause_info(nic_dev, &nic_pause);
> +	if (err) {
> +		netdev_err_once(netdev, "Failed to set pauseparam\n");
> +	} else {
> +		nic_dev->nic_cfg.nic_pause.auto_neg = nic_pause.auto_neg;
> +		nic_dev->nic_cfg.nic_pause.rx_pause = nic_pause.rx_pause;
> +		nic_dev->nic_cfg.nic_pause.tx_pause = nic_pause.tx_pause;
> +	}
> +	mutex_unlock(&nic_dev->nic_cfg.cfg_mutex);
> +
> +	return err;

[Severity: Low]
Does this return -EFAULT to userspace when the firmware fails?

hinic3_set_pause_info() and hinic3_get_pause_info() both go through
hinic3_cfg_hw_pause(). That function turns any mailbox error or non-zero
firmware status into -EFAULT:

	if (err || pause_info.msg_head.status) {
		dev_err(hwdev->dev, "Failed to %s pause info, err: %d, status: 0x%x\n",
		...
		return -EFAULT;
	}

ethnl_set_pause() passes the value through unchanged. A mailbox timeout
on ethtool -A would therefore show up as "Bad address". The early return
in this function when hinic3_get_pause_info() fails has the same problem.

Would -EIO, or passing the mailbox error through, fit better here?

> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796460256.git.gongfan1%40huawei.com
