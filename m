Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807080;
	b=R3mE6StbS64Z3lyI6VTp8JDpgtJLl2ewK7oLZ64WYpmmn8/COGiq/2w0M8BaKf2+5dGq
	 vlBpk6DrT53KtVNPubHBy6fqiq3X+R3GOwHI47MWC7qhwkloxq6obDNDL5WP5uWdhD2/I
	 AkRwLhujKGek+4WhXqhSy2VFTqdPw0+Xn3q6imT8qGcxBSpA+u84nX1CgNo44NBq82g8I
	 bAPQx0wIRIhkMHIhZ8jt0oWMAUCwMWL0LggzFMc3049S+mjyRI15+Oqwhjx3o4pmE5qpd
	 2e1Ui902/5DBP15y7nQIp9aAqzHKh/NoBSW6PGkrnguxB5ziHvaVV1OhaKRYVVR4OGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807080;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=eOgfNK88ve5JifGm5NQdIRcvBBGYoxU3d9CSta1Vdlo=;
	b=QPcL+ATCYsvCrMpvFFSroYUZVl4YRsfMgXCYfzowW8VPkW7K9Mj7anjO8ns3CMfVlR9M
	 4yemDDSOe04RF1R/5bVxH62EdCKRramoxF/NpVQ/DJT2R+D/fCzwVOQ3nIJgewVD2E7I3
	 X4hH2vt5OPR15J4bICWfu1nt19Tdejnxx0GjXN1a3YX2XDPD69X5GVJYYZ2uplun8KQ7k
	 Z9FQjjuUu0rIeF62SluVFZYjkz7CBjgs6VskQGKtEPJ8QLeRtQc9xOT/5kR9VwxRQTc+3
	 360AOAjkqt7sxYoGaTdMz5ncm8r0Alwpu3wpQ3f6JvUltHAsSUriJKI4KsXy+ohX2rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ5U0IqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE725606A684;
	Wed,  9 Dec 2026 09:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MZ5U0IqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A06F41F00936;
	Wed,  9 Dec 2026 09:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807080;
	bh=eOgfNK88ve5JifGm5NQdIRcvBBGYoxU3d9CSta1Vdlo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MZ5U0IqIid0ESoqKqCs1SeyFiPvtpMNQxbLnY/p5ycON9ZA6RhReX6Ndrpvz5QOr0
	 rI7kg/Jsw5NTFZQks2MCOCa2kiVeE5zOcYejON0SNM/SQ9+jM4e3opa5Gh6XZI9Ai+
	 Ufbv7MsRzMG5HEoInYEytrD6VXAXUYmJSeqDO1vj0a4nktHrDeUzY91QQLQqalc2az
	 kcf20yY3tslQFa/p5CKphvRY9EfdYdPOjwLZR0gAv/SvOZfJ0UHjnLy5OitSyA/Dmk
	 GBqUzgbA9dVucbWBg4q+qf8kc9RG9BQVZ6FO64Y3NWT4CAdfIrKhBn3IIsemS5MG2o
	 BMc6XZKvzaLig==
Subject:
 Re: [PATCH net-next v20 2/4] hinic3: Add ethtool statistic ops part(2/2)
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
Date: Wed, 09 Dec 2026 09:04:39 +0000
Message-ID: <179680707920.3148.12804808983867924828@kernel.org>
In-Reply-To: <4005faa1eb635bc68a77d697039de3ed93d63f18.1796460256.git.gongfan1@huawei.com>
References: <4005faa1eb635bc68a77d697039de3ed93d63f18.1796460256.git.gongfan1@huawei.com>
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

- [Low] At this commit ("hinic3: Add ethtool statistic ops part(2/2)"),
  user space cannot reach hinic3_get_pause_stats().
- [Low] hinic3_get_pause_stats() does not use the hinic3_get_port_stats()
  helper that this same patch adds.
- [Low] hinic3_get_rmon_stats() mixes goto-based error handling with
  scope-based cleanup in one function.

--

hinic3: Add ethtool statistic ops part(2/2)

This commit adds five standard ethtool statistics callbacks to the hinic3
driver: get_eth_phy_stats, get_eth_mac_stats, get_eth_ctrl_stats,
get_rmon_stats and get_pause_stats. The PF ops table gets the new callbacks.
VFs get a separate hinic3vf_ethtool_ops without the physical port stats.

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> index 1be97ab670c88..2d9caf859935e 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c

[ ... ]

> +static void hinic3_get_rmon_stats(struct net_device *netdev,
> +				  struct ethtool_rmon_stats *rmon_stats,
> +				  const struct ethtool_rmon_hist_range **ranges)
> +{
> +	struct mag_cmd_port_stats *ps __free(kfree) =
> +		hinic3_get_port_stats(netdev);
> +
> +	if (!ps)
> +		goto get_rmon_stats_err;

[Severity: Low]
This isn't a bug, but hinic3_get_rmon_stats() uses both a goto label and a
__free(kfree) variable. include/linux/cleanup.h says goto and cleanup
helpers should not be mixed in the same routine.

Nothing goes wrong at the moment. The goto jumps forward past the
initialized ps, and kfree(NULL) does nothing.

Could this use an early return, the same way the sibling callbacks do?

	if (!ps) {
		*ranges = NULL;
		return;
	}

> +
> +	rmon_stats->undersize_pkts = le64_to_cpu(ps->mac_rx_undersize_pkts);

[ ... ]

> +	*ranges = hinic3_rmon_ranges;
> +
> +	return;
> +
> +get_rmon_stats_err:
> +	*ranges = NULL;
> +}
> +
> +static void hinic3_get_pause_stats(struct net_device *netdev,
> +				   struct ethtool_pause_stats *pause_stats)
> +{
> +	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
> +	struct mag_cmd_port_stats *ps;
> +	int err;
> +
> +	ps = kmalloc_obj(*ps);
> +	if (!ps)
> +		return;
> +
> +	err = hinic3_get_phy_port_stats(nic_dev->hwdev, ps);
> +	if (err) {
> +		kfree(ps);
> +		netdev_err_once(netdev,
> +				"Failed to get eth pause stats from fw\n");
> +		return;
> +	}
> +
> +	pause_stats->tx_pause_frames = le64_to_cpu(ps->mac_tx_pause_pkts);
> +	pause_stats->rx_pause_frames = le64_to_cpu(ps->mac_rx_pause_pkts);
> +
> +	kfree(ps);
> +}

[Severity: Low]
This isn't a bug, but why does hinic3_get_pause_stats() repeat the body of
hinic3_get_port_stats() instead of calling it? The helper is added in this
same patch, and the other four new callbacks use it.

Both exit paths free ps today, so nothing leaks. Still, this is the only one
of the five callbacks that frees by hand. Any early return added later after
the firmware query would leak the mag_cmd_port_stats buffer.

Would this be simpler?

	struct mag_cmd_port_stats *ps __free(kfree) =
		hinic3_get_port_stats(netdev);

	if (!ps)
		return;

The duplicated code is still there at the end of the series.

> +
>  static const struct ethtool_ops hinic3_ethtool_ops = {
>  	.supported_coalesce_params      = ETHTOOL_COALESCE_USECS |
>  					  ETHTOOL_COALESCE_PKT_RATE_RX_USECS,
> @@ -670,9 +836,32 @@ static const struct ethtool_ops hinic3_ethtool_ops = {
>  	.get_strings                    = hinic3_get_strings,
>  	.get_sset_count                 = hinic3_get_sset_count,
>  	.get_ethtool_stats              = hinic3_get_ethtool_stats,
> +	.get_eth_phy_stats              = hinic3_get_eth_phy_stats,
> +	.get_eth_mac_stats              = hinic3_get_eth_mac_stats,
> +	.get_eth_ctrl_stats             = hinic3_get_eth_ctrl_stats,
> +	.get_rmon_stats                 = hinic3_get_rmon_stats,
> +	.get_pause_stats                = hinic3_get_pause_stats,

[Severity: Low]
Can user space reach hinic3_get_pause_stats() at this commit? Neither ops
table sets .get_pauseparam. The only core caller is pause_prepare_data(),
and it returns before it gets to the stats callback:

net/ethtool/pause.c:pause_prepare_data() {
    ...
	if (!dev->ethtool_ops->get_pauseparam)
		return -EOPNOTSUPP;
    ...
	dev->ethtool_ops->get_pauseparam(dev, &data->pauseparam);
	if (req_base->flags & ETHTOOL_FLAG_STATS &&
	    dev->ethtool_ops->get_pause_stats)
		dev->ethtool_ops->get_pause_stats(dev, &data->pausestat);
    ...
}

So "ethtool -I -a <dev>" gets EOPNOTSUPP at this point in the series. That
makes the commit message's description of five working callbacks not quite
accurate yet.

The later patch in this series, "hinic3: Add ethtool pause param ops", adds
.get_pauseparam and .set_pauseparam to hinic3_ethtool_ops. That makes the
callback reachable once the whole series is applied.

Would it make sense to move get_pause_stats into that patch, or to note the
dependency in this commit message?

> +};
> +
> +static const struct ethtool_ops hinic3vf_ethtool_ops = {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796460256.git.gongfan1%40huawei.com
