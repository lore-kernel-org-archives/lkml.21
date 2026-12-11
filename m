Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955865;
	b=pvU9QY5pWS2ilAMy1BPVLlNtu+AVzRwTQjeYi1d9MD8Ca6y52NEE+INMLVcXy3l9V3Uo
	 +nvp2ly/OZBO8wrMyv1EIVwtMcpcuxq1jl2LCKybIf2dcilG9QmS5/u7iFKpeKW18E+fo
	 5ZhxhXrjGIwPsQkeKq9JYgDSukoHjJ5MiqLjAoV0fKOy/AkKVamXm6JoWIvTfMVXa3ML1
	 Ebav3k+Tu9yu9gkASHbBQkKNPqVZZ5qkgiZNEjxYvtAgumdtJnuAl/fktrlJ21HUWwLTu
	 WL5cqfKHRev2q9J3nAUrlr6TRWbNiI+8xlHYkYbiDvhfoQWuGr6s2vdAkwY8bzPr0uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955865;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/ep/DAjY1v4l1sshOkN+bBfEuLq7+8ONd3vLBbaI094=;
	b=c4aBn5Y9MXeYG7nFMcylM9p2tlzCLMZxAgNcu+3BkqS/LgTr/K56VvO53bohZnw3kZTO
	 Ui8TglmuzKsn4Ex1ZINO4qXdi/WeNiYNgn2Hvlll5ECkKVGL4TYQTJBzAEU6lrNkBXSAl
	 vsG7OQaS4deAbFTcSJV+SCg7uvXHO4LVAMYfqAMnfMJyHl/FUx+DrTSUiTksvs5XVLM0y
	 2KXDeM2ZKUMp2DYSGL4IHCb0fmzBSksZ3ZqoTc2x54MdtbnfrdeCLw9pcjCyjETQYaM3Z
	 V0aN0VwjX2ONjJ3VxJH45Yk9UQAhJ+Fz1MWls4Ur8EFQdAMzEHG0+gFQRHuJsQ+Nt1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0TQQw7b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C99AF606A31A;
	Fri, 11 Dec 2026 02:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J0TQQw7b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE71F1F0093B;
	Fri, 11 Dec 2026 02:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796955865;
	bh=/ep/DAjY1v4l1sshOkN+bBfEuLq7+8ONd3vLBbaI094=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J0TQQw7buOJXI4TIhaYkpeL0CyJZhdNBBwzwQzVBiGZDnAGQITEAOTu18c+1ZG3YG
	 ya7y4ir4TMySMDhmO2K9XOaIX60+hIqPEWL3Y0TPfAuRJVRRknGn9aqP46V6YmChLo
	 QgzS7P222AujuZ8fUp7bBZUZ8KowtObV3gd0yvJ9PGVM6+wX00cydRj0IC5rLTIXkn
	 WdOamF4e69gE2HNFb0mqjQmgVF2hW3YmY1z5yFAUmm+iro0faoNnQ9hLK2D8XgaF65
	 IcaEmdv6IcEox0a7Y4pfz80ZwXiddETYW8ldyxru9YEmipmPhqv/QNRbVksUPz6GyJ
	 MVizlPb8eBo8g==
Subject: Re: [PATCH net-next] net: dsa: lan9645x: add port statistics
From: netdev-bot+sashiko@kernel.org
To: jensemil.schulzostergaard@microchip.com
Cc: UNGLinuxDriver@microchip.com, andrew@lunn.ch, olteanv@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
Date: Fri, 11 Dec 2026 02:24:24 +0000
Message-ID: <179695586425.3148.1640331466077112637@kernel.org>
In-Reply-To: <20261208-lan9645x-add-port-stats-v1-1-5986379a9777@microchip.com>
References: <20261208-lan9645x-add-port-stats-v1-1-5986379a9777@microchip.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In `__lan9645x_stats_view_idx_hw_read()`
  (drivers/net/dsa/microchip/lan9645x/lan9645x_stats.c:280), the per-…
- [Low] The ordered workqueue allocated in `lan9645x_stats_alloc()`
  (lan9645x_stats.c:781, `alloc_ordered_workqueue("%s-stats", ...)`) is…

--

net: dsa: lan9645x: add port statistics

This adds port counter support to the lan9645x DSA driver. The 32 bit
hardware counters are polled every 3 seconds by a delayed work into a
64 bit software copy. They are reported through the standard ethtool
MAC, PHY, ctrl, pause and RMON stats, through get_stats64, and through
ethtool -S for the counters that have no standard place.

> diff --git a/drivers/net/dsa/microchip/lan9645x/lan9645x_stats.c b/drivers/net/dsa/microchip/lan9645x/lan9645x_stats.c
> new file mode 100644
> index 0000000000000..a21afb4d98532
> --- /dev/null
> +++ b/drivers/net/dsa/microchip/lan9645x/lan9645x_stats.c
> @@ -0,0 +1,854 @@

[ ... ]

> +static int __lan9645x_stats_view_idx_hw_read(struct lan9645x *lan9645x,
> +					     enum lan9645x_view_stat_type vtype,
> +					     int idx)
> +{
> +	struct lan9645x_stat_region region;
> +	struct lan9645x_view_stats *vstats;
> +	int err;
> +
> +	lockdep_assert_held(&lan9645x->stats->hw_lock);
> +
> +	vstats = lan9645x_get_vstats(lan9645x, vtype);
> +	if (idx < 0 || idx >= vstats->num_indexes)
> +		return -EINVAL;
> +
> +	lan_wr(SYS_STAT_CFG_STAT_VIEW_SET(idx), lan9645x, SYS_STAT_CFG);

[Severity: Medium]
What happens here if the STAT_VIEW write fails but the bulk reads after
it succeed?

lan_wr() returns void and only does this:

    WARN_ON_ONCE(regmap_write(lan_tgt2rmap(lan9645x, t, tinst), addr, val));

In that case __lan9645x_stats_view_idx_hw_read() returns 0, but
vstats->buf holds the counters of the port that was selected before.
That is usually the last port polled.

__lan9645x_stats_view_idx_update() then copies those values into the
shadow counters for port idx through lan9645x_stats_update_counter():

    if (hw < (*sw & U32_MAX))
        *sw += (u64)1 << 32; /* value has wrapped */

    *sw = (*sw & ~(u64)U32_MAX) + hw;

The other port's low half replaces this port's. The next correct read of
port idx is likely lower than it, so it looks like a wrap and adds 2^32.

The software counters only move forward, so wouldn't this permanently
inflate rx_bytes, tx_bytes and the frame counters? That affects
get_stats64 and all of the ethtool paths.

A bulk read error already skips the transfer. Could the view select call
regmap_write() directly and return its error the same way?

> +
> +	/* Each region for this index contains counters which are at sequential
> +	 * addresses, so we can use bulk reads to ease lock pressure a bit.
> +	 */
> +	for (int r = 0; r < vstats->num_regions; r++) {
> +		region = vstats->regions[r];
> +		err = lan_bulk_rd(&vstats->buf[region.cnts_base_idx],
> +				  region.cnt, lan9645x,
> +				  SYS_CNT(region.base_offset));
> +		if (err) {
> +			dev_err_ratelimited(lan9645x->dev,
> +					    "stats bulk read err vtype=%d idx=%d err=%d\n",
> +					    vtype, idx, err);
> +			return err;
> +		}
> +	}
> +
> +	return 0;
> +}

[ ... ]

> +int lan9645x_stats_alloc(struct lan9645x *lan9645x)
> +{

[ ... ]

> +	stats->queue = alloc_ordered_workqueue("%s-stats", 0,
> +					       dev_name(lan9645x->dev));
> +	if (!stats->queue)
> +		return -ENOMEM;

[Severity: Low]
Can this workqueue leak after shutdown?

The queue is not devm managed. The only destroy_workqueue() call is in
lan9645x_stats_free(), which runs from the probe error path and from
lan9645x_remove().

lan9645x_shutdown() only cancels the work and then clears drvdata:

    lan9645x_stats_deinit(lan9645x);

    dsa_switch_shutdown(lan9645x->ds);

    dev_set_drvdata(&pdev->dev, NULL);

DSA allows .remove to be called after .shutdown, for example when a
parent bus driver unregisters its children at shutdown. In that case
lan9645x_remove() sees NULL drvdata and returns early, so
destroy_workqueue() never runs.

Would devm_alloc_ordered_workqueue(), or destroying the queue on the
shutdown path, avoid this?

> +
> +	mutex_init(&stats->hw_lock);
> +	spin_lock_init(&stats->sw_lock);
> +	INIT_DELAYED_WORK(&stats->work, lan9645x_check_stats_work);
> +
> +	return 0;
> +}
> +
> +void lan9645x_stats_free(struct lan9645x *lan9645x)
> +{
> +	cancel_delayed_work_sync(&lan9645x->stats->work);
> +	destroy_workqueue(lan9645x->stats->queue);
> +	mutex_destroy(&lan9645x->stats->hw_lock);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208-lan9645x-add-port-stats-v1-1-5986379a9777%40microchip.com
