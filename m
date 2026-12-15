Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326774;
	b=ZczvFEfpLbL9VaQ1uj7GmZIM/J+YrFX6EFH9TZ6cPXcVi++zC9TDR3b+kvvJy2r9JQDR
	 OibB406/anSDCwmacQXBOTpI0iA2+9RQLZUoB9TVAP0AVcHgBujDNK7De0y86imV8AieJ
	 9kwYvHfA1UeDNyPj/JKOsm3Zwau4qZTWPZeWbbVNIChHN1SHxzyHfTBMj7IULTRo2R/na
	 KzJrp/jCN4KbVz7bRXzdAZZMNXOhF5erz5qX0TPRFqeyXXutYjqn5flTLGrj8CE5ehYKM
	 WR96BqzYE/IM0M+7fgaTeTS3oxz7qNJd8t1rfzmP5H53NZKbBovxlImBptlp0tP5/Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326774;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Wf+2fwofjrbh5uAoyjgBbcpO7P1UhIywGSgdBTHmLYo=;
	b=Pt0A/M7ijkYggf6DaV7ssMQbEA3QEOlnI7+ki3vyyOe2+/xh81+N+42Owalsq/zKwrHc
	 XGH4auU0ocd6ttVDqrYyPEtMymeNEztwMAFdVj8zosUjTupnUxheq4kmfvPq7QFy2GdWO
	 275DZ82fX2dWNgUo80WLO+iEIxDocaLc9QH06ExWnw7qxJK67AZC6ASkEYKWqyIYRHP7F
	 brHUkjg318ZVl1WuFcBMjNJTIxMIkMH01c4iuLvC5cjmxcGdKNqxP61A1bvd6oqRr9SwX
	 ca2nq7LYi0CTyH+9yc+Udn6oMktFn1URGtL8zukx4bTWQGUWcjqFEQrMaY6rgPdv/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AahtTFyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13DBE606A682;
	Tue, 15 Dec 2026 09:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AahtTFyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A26131F00936;
	Tue, 15 Dec 2026 09:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326773;
	bh=Wf+2fwofjrbh5uAoyjgBbcpO7P1UhIywGSgdBTHmLYo=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AahtTFyMpGn0y6a95W2l7qyMqtn6o2mCuaEJ5EpXCiBxwuG6ZMfOvkXIL8UpGahCc
	 rakebL2OIYCgWp3GUhw/of+XKpZIovnKzg/7l5hRdEX7bQpgiKCZtw8vy3oWo78NwF
	 MMRaGCuiLzjeQzgGINzLP8dMKk90eZ3DHn2Az7a7u1J+erHfSHZKDJsFU0gnUA8Hu8
	 7ObpdWxHKcid0ZGhl5RVjbrmqgD6FxgLQKvs0CWOfs9KcEGv1r7LnN4tYQuNTsA3nb
	 EBuEyVL7aykmvpy33JDGKakLepGbJjUaG+CCeGbgLYSjkxaz0LHY9WtZQyU1iUQ7DU
	 4Dfg1VcqU6qrg==
Subject:
 Re: [PATCH net-next v21 2/4] hinic3: Add ethtool statistic ops part(2/2)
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
Date: Tue, 15 Dec 2026 09:26:12 +0000
Message-ID: <179732677220.3136.17406346030825112711@kernel.org>
In-Reply-To: <4435814ef95f351f1305bab68b6b14777cd20a1e.1796977631.git.gongfan1@huawei.com>
References: <4435814ef95f351f1305bab68b6b14777cd20a1e.1796977631.git.gongfan1@huawei.com>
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

- [Low] hinic3: duplicated port stats fetch logic in
  hinic3_get_port_stats()

--

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_ethtool.c
> @@ -661,6 +661,157 @@ static void hinic3_get_ethtool_stats(struct net_device *netdev,
>  	hinic3_get_drv_queue_stats(netdev, data + i);
>  }
>  
> +static struct mag_cmd_port_stats *
> +hinic3_get_port_stats(struct net_device *netdev)
> +{
> +	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
> +	struct mag_cmd_port_stats *ps = kmalloc_obj(*ps);
> +	int err;
> +
> +	if (!ps)
> +		return NULL;
> +
> +	err = hinic3_get_phy_port_stats(nic_dev->hwdev, ps);
> +	if (err) {
> +		kfree(ps);
> +		netdev_err_once(netdev, "Failed to get port stats from fw\n");
> +		return NULL;
> +	}
> +
> +	return ps;
> +}
> +
> +static void hinic3_get_eth_phy_stats(struct net_device *netdev,
> +				     struct ethtool_eth_phy_stats *phy_stats)
> +{
> +	struct mag_cmd_port_stats *ps __free(kfree) =
> +		hinic3_get_port_stats(netdev);
> +
> +	if (!ps)
> +		return;
> +
> +	phy_stats->SymbolErrorDuringCarrier =
> +		le64_to_cpu(ps->mac_rx_sym_err_pkts);
> +}
> +
> +static void hinic3_get_eth_mac_stats(struct net_device *netdev,
> +				     struct ethtool_eth_mac_stats *mac_stats)
> +{
> +	struct mag_cmd_port_stats *ps __free(kfree) =
> +		hinic3_get_port_stats(netdev);
> +
> +	if (!ps)
> +		return;
> +
> +	mac_stats->FramesTransmittedOK =
> +		le64_to_cpu(ps->mac_tx_good_pkts);
> +	mac_stats->FramesReceivedOK =
> +		le64_to_cpu(ps->mac_rx_good_pkts);
> +	mac_stats->FrameCheckSequenceErrors =
> +		le64_to_cpu(ps->mac_rx_fcs_err_pkts);
> +	mac_stats->OctetsTransmittedOK =
> +		le64_to_cpu(ps->mac_tx_good_octs);
> +	mac_stats->OctetsReceivedOK =
> +		le64_to_cpu(ps->mac_rx_good_octs);
> +	mac_stats->MulticastFramesXmittedOK =
> +		le64_to_cpu(ps->mac_tx_multi_pkts);
> +	mac_stats->BroadcastFramesXmittedOK =
> +		le64_to_cpu(ps->mac_tx_broad_pkts);
> +	mac_stats->MulticastFramesReceivedOK =
> +		le64_to_cpu(ps->mac_rx_multi_pkts);
> +	mac_stats->BroadcastFramesReceivedOK =
> +		le64_to_cpu(ps->mac_rx_broad_pkts);
> +}
> +
> +static void hinic3_get_eth_ctrl_stats(struct net_device *netdev,
> +				      struct ethtool_eth_ctrl_stats *ctrl_stats)
> +{
> +	struct mag_cmd_port_stats *ps __free(kfree) =
> +		hinic3_get_port_stats(netdev);
> +
> +	if (!ps)
> +		return;
> +
> +	ctrl_stats->MACControlFramesTransmitted =
> +		le64_to_cpu(ps->mac_tx_control_pkts);
> +	ctrl_stats->MACControlFramesReceived =
> +		le64_to_cpu(ps->mac_rx_control_pkts);
> +}
> +
> +static const struct ethtool_rmon_hist_range hinic3_rmon_ranges[] = {
> +	{     0,    64 },
> +	{    65,   127 },
> +	{   128,   255 },
> +	{   256,   511 },
> +	{   512,  1023 },
> +	{  1024,  1518 },
> +	{  1519,  2047 },
> +	{  2048,  4095 },
> +	{  4096,  8191 },
> +	{  8192,  9216 },
> +	{  9217, 16383 },
> +	{}
> +};
> +
> +static void hinic3_get_rmon_stats(struct net_device *netdev,
> +				  struct ethtool_rmon_stats *rmon_stats,
> +				  const struct ethtool_rmon_hist_range **ranges)
> +{
> +	struct mag_cmd_port_stats *ps __free(kfree) =
> +		hinic3_get_port_stats(netdev);
> +
> +	if (!ps) {
> +		*ranges = NULL;
> +		return;
> +	}
> +
> +	rmon_stats->undersize_pkts = le64_to_cpu(ps->mac_rx_undersize_pkts);
> +	rmon_stats->oversize_pkts  = le64_to_cpu(ps->mac_rx_oversize_pkts);
> +	rmon_stats->fragments      = le64_to_cpu(ps->mac_rx_fragment_pkts);
> +	rmon_stats->jabbers        = le64_to_cpu(ps->mac_rx_jabber_bad_pkts);
> +
> +	rmon_stats->hist[0]  = le64_to_cpu(ps->mac_rx_64_oct_pkts);
> +	rmon_stats->hist[1]  = le64_to_cpu(ps->mac_rx_65_127_oct_pkts);
> +	rmon_stats->hist[2]  = le64_to_cpu(ps->mac_rx_128_255_oct_pkts);
> +	rmon_stats->hist[3]  = le64_to_cpu(ps->mac_rx_256_511_oct_pkts);
> +	rmon_stats->hist[4]  = le64_to_cpu(ps->mac_rx_512_1023_oct_pkts);
> +	rmon_stats->hist[5]  = le64_to_cpu(ps->mac_rx_1024_1518_oct_pkts);
> +	rmon_stats->hist[6]  = le64_to_cpu(ps->mac_rx_1519_2047_oct_pkts);
> +	rmon_stats->hist[7]  = le64_to_cpu(ps->mac_rx_2048_4095_oct_pkts);
> +	rmon_stats->hist[8]  = le64_to_cpu(ps->mac_rx_4096_8191_oct_pkts);
> +	rmon_stats->hist[9]  = le64_to_cpu(ps->mac_rx_8192_9216_oct_pkts);
> +	rmon_stats->hist[10] = le64_to_cpu(ps->mac_rx_9217_12287_oct_pkts);
> +	rmon_stats->hist[10] += le64_to_cpu(ps->mac_rx_12288_16383_oct_pkts);
> +
> +	rmon_stats->hist_tx[0]  = le64_to_cpu(ps->mac_tx_64_oct_pkts);
> +	rmon_stats->hist_tx[1]  = le64_to_cpu(ps->mac_tx_65_127_oct_pkts);
> +	rmon_stats->hist_tx[2]  = le64_to_cpu(ps->mac_tx_128_255_oct_pkts);
> +	rmon_stats->hist_tx[3]  = le64_to_cpu(ps->mac_tx_256_511_oct_pkts);
> +	rmon_stats->hist_tx[4]  = le64_to_cpu(ps->mac_tx_512_1023_oct_pkts);
> +	rmon_stats->hist_tx[5]  = le64_to_cpu(ps->mac_tx_1024_1518_oct_pkts);
> +	rmon_stats->hist_tx[6]  = le64_to_cpu(ps->mac_tx_1519_2047_oct_pkts);
> +	rmon_stats->hist_tx[7]  = le64_to_cpu(ps->mac_tx_2048_4095_oct_pkts);
> +	rmon_stats->hist_tx[8]  = le64_to_cpu(ps->mac_tx_4096_8191_oct_pkts);
> +	rmon_stats->hist_tx[9]  = le64_to_cpu(ps->mac_tx_8192_9216_oct_pkts);
> +	rmon_stats->hist_tx[10] = le64_to_cpu(ps->mac_tx_9217_12287_oct_pkts);
> +	rmon_stats->hist_tx[10] += le64_to_cpu(ps->mac_tx_12288_16383_oct_pkts);
> +
> +	*ranges = hinic3_rmon_ranges;
> +}
> +
> +static void hinic3_get_pause_stats(struct net_device *netdev,
> +				   struct ethtool_pause_stats *pause_stats)
> +{
> +	struct mag_cmd_port_stats *ps __free(kfree) =
> +		hinic3_get_port_stats(netdev);
> +
> +	if (!ps)
> +		return;
> +
> +	pause_stats->tx_pause_frames = le64_to_cpu(ps->mac_tx_pause_pkts);
> +	pause_stats->rx_pause_frames = le64_to_cpu(ps->mac_rx_pause_pkts);
> +}
> +
>  static const struct ethtool_ops hinic3_ethtool_ops = {
>  	.supported_coalesce_params      = ETHTOOL_COALESCE_USECS |
>  					  ETHTOOL_COALESCE_PKT_RATE_RX_USECS,

[Severity: Low]
hinic3_get_port_stats() repeats a sequence that
hinic3_get_ethtool_port_stats() already open-codes a little higher up
in this file. Both kmalloc_obj() a struct mag_cmd_port_stats, call
hinic3_get_phy_port_stats() on nic_dev->hwdev, and on failure kfree()
the buffer and print the same "Failed to get port stats from fw"
netdev_err_once().

There is no runtime problem here. But with two copies, any later
change to how the port stats are fetched or how failures are reported
has to be made in both places, and the two are likely to drift apart.

Could you move hinic3_get_port_stats() above
hinic3_get_ethtool_port_stats() and have the ethtool -S path use it as
well? Then the private stats and the new standard stats callbacks
would share one fetch path. The ethtool -S caller would still keep its
own zero-fill on failure.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796977631.git.gongfan1%40huawei.com
