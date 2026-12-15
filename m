Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326775;
	b=W+lChkYofEXzO03sMtK0AgilEArLVzHcIee3TXm6f4t0he6uVfzfv5EA/4lCjSJolQG7
	 +PFFJC1z96Sxt6y0Zq/Fa05Glo9MKe6uVjb9PyfY4HWZjEBYMr9a7vUb/1AyvIIlVjujX
	 gDMPgrY94dOh4jK0t6Q/ZDZmNWxhYxQRkFLaNNV5VJzQlom+JPlQCRGngzE9PINVtjdHk
	 NRABtX1ImJV9ef4nKdxLAEiVeaMp6EgO4RUrthR6+W7/BK7VR34hSMW1EC04uWzlyW/Zr
	 WG1FmjxUEFb5y0CW5oWqOpvb+xK3s63YzsxICsGcS2fnt/adcvRqOu5dB628DvT6BVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326775;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JrTyEqCyQYIGiU8T8RWDaNSxcDcXi6msloNfXfmDP+M=;
	b=K0Wo2+kWT/F48Aw8i2oaBc2YIhfaNn1WrlSKa8nRyu0CEn1WY9NuWgcplFEUSGWq3JyE
	 qMvXd3wh0l+z8Vg+N66Hv22CzGwbb+znBTPZJrf2v6hkkZZkmCriuYnFuhVWx0cnXwqSR
	 vOl9xHEOYLGS38YvfYD8f8N94TFpp+Z+P7oPeqCMdEQROwvNI3dYpgq8lC0bzXgssOZYO
	 aC/aHd4VTfRN3PPWYIFE27K35v+Zpfg5KumjEAyPKkNfDvzdfmhU3QrceR6b6QnNKfLAe
	 ehmezKa+u0eJI1kmo0H0TjLPS9OOH9hfNX4+CsmMJtoy6pRqAZtbEKcp/ZAwtlkr5pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdGA0kH5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEC7F606A32F;
	Tue, 15 Dec 2026 09:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdGA0kH5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B48A1F01566;
	Tue, 15 Dec 2026 09:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797326775;
	bh=JrTyEqCyQYIGiU8T8RWDaNSxcDcXi6msloNfXfmDP+M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CdGA0kH58HAdOUmUHhx0Gyq6x88OBpOAh3Noi83RTvijsmYB3JoSQQqMTWborvHFR
	 F3zYEtdNaiLPrL4Y8+uSHm73pJ2NqjUUtbAro2MbRWCPVLhv0qyhGpZEQEPRAfF3U4
	 XVuf5tZw2BTKS6Klile/QUPZmDYTxZuv1YuHoJ+ySwYiVe9CYVd0KhMDJB/BGskAdE
	 2etMEjRrMRt55IWzU5EH9IA8aiEMCVufzqHK1wlZzHQi+sEiQ8YftuwHqc9UAESfUK
	 9HuvPyHIFys10PUFtu4b8KlIf/JTCEZgGu06kitJEQRzrl2XvNaKdI1BQAo5wpRhEn
	 hvtMoN9Qm2ylw==
Subject: Re: [PATCH net-next v21 3/4] hinic3: Add per-queue netdev-genl stats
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
Date: Tue, 15 Dec 2026 09:26:13 +0000
Message-ID: <179732677394.3136.14378876902983002558@kernel.org>
In-Reply-To: <1c90741bbe9276aa0a6b9b6f2499a64804c6ee7a.1796977631.git.gongfan1@huawei.com>
References: <1c90741bbe9276aa0a6b9b6f2499a64804c6ee7a.1796977631.git.gongfan1@huawei.com>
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

- [Low] The comment in hinic3_get_base_stats()
  (drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c, lines…

--

hinic3: Add per-queue netdev-genl stats

This commit adds netdev_stat_ops to the hinic3 driver. It implements
get_queue_stats_rx, get_queue_stats_tx and get_base_stats, so per-queue
and device-level counters are exported through the netdev-genl qstats
interface.

> diff --git a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
> index bc7b733e308ba..9925c13371195 100644
> --- a/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c
> +++ b/drivers/net/ethernet/huawei/hinic3/hinic3_netdev_ops.c

[ ... ]

> +static void hinic3_get_base_stats(struct net_device *netdev,
> +				  struct netdev_queue_stats_rx *stats_rx,
> +				  struct netdev_queue_stats_tx *stats_tx)
> +{
> +	struct hinic3_nic_dev *nic_dev = netdev_priv(netdev);
> +

[ ... ]

> +	/* Match the core: the base range starts at the active queue
> +	 * count, not at q_params.num_qps, which can lag behind.
> +	 */

[Severity: Low]
This isn't a bug, but is this comment backwards about which value lags?

In this driver nic_dev->q_params.num_qps is always written first. At probe
it is set in decide_num_qps():

    nic_dev->q_params.num_qps = min(dev_cpus, nic_dev->max_qps);

It is also set by the RSS fallback path in hinic3_rss.c. Early in
hinic3_open() it can be changed again through
hinic3_setup_num_qps()->hinic3_config_num_qps():

    q_params->num_qps = alloc_num_irq;

netdev->real_num_{rx,tx}_queues only catches up later, near the end of a
successful open, in hinic3_vport_up():

    err = netif_set_real_num_queues(netdev, nic_dev->q_params.num_qps,
                                    nic_dev->q_params.num_qps);

So before the first open, real_num_* is still max_qps from
alloc_etherdev_mq() while q_params.num_qps is min(cpus, max_qps). The two
values also disagree after an open that fails between
hinic3_setup_num_qps() and hinic3_vport_up(). In both cases real_num_* is
the one lagging behind.

Starting the range at real_num_* is correct, because the core already sums
[0, real_num_*) itself. Only the reason given in the comment looks
inverted.

Could the comment be reworded? If someone trusted it and switched the
start to q_params.num_qps, queues [q_params.num_qps, real_num_*) would be
counted twice in the device-level qstats.

> +	netdev_stat_queue_sum(netdev,
> +			      netdev->real_num_rx_queues, nic_dev->max_qps,
> +			      stats_rx,
> +			      netdev->real_num_tx_queues, nic_dev->max_qps,
> +			      stats_tx);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796977631.git.gongfan1%40huawei.com
