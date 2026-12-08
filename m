Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698675;
	b=jhe3CMl+A84D99AMk8s8wtYy/WugKln+jd0crCOwgrL2PmdzEZrjPXeu4V9bdWtq92Mc
	 zyX0MmiMG9hN1pyCpbChCFHNushIZgj/PPqXFHZsCPmcw7jLUYESdXJB9CJVWQmuRQlxW
	 WQg/ix0zfQJajicwdVp4J59O09W8xzMwk0heK5o09i1B3lLsqV65U4NCYzh7Qnr9m7FuA
	 onge5NqApIWRJaAqi8Ti0eb/Hle10ZEkjbSpdIku5gPqvcxtfpecgA13csgrp7jPTu2+e
	 wSnj0/f9UeZeQsU13G1QM6zYgNTOjnPxa/8lvxWaHH0J/c9gP5iyUwssEWEP0OO8hDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698675;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LsI8rP0L1sRkoXY17D64AtHxpic68N0u+uCD+csVb50=;
	b=hm9vRH2NoZS1HGCiN39nvt00ALw/X+xoFOGMDggoAu5JkdBbIHXf44EvwbDC8T/P5uoN
	 dy3jp0vQBJmNeMOVNhyPKMpqlwWAwGaEWqVt7J7kpsisE3oBucDOR+KwYZl0FmoGbw1z7
	 p1LT45aks8gBi8pSnF4l0iNBF88E7yGnevVmTTFcMEpSJ4ZQ4HC4YZJ1MTgzZQpErjlJ7
	 XFBdKJ3wBkt0zcJD1FTLtU6u6JcQv2L47u/wVFePiHDuGtgDQnkMCBuSFwjegI08AKs6U
	 dMY4WUM7+H4wDKkJWHsd4rzLOPkwNfyjed2aIiXrbJIptiUP6uB3RIQa3BfQpeabUbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGHT+mJ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8781606A32F;
	Tue,  8 Dec 2026 02:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGHT+mJ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200EC1F0092B;
	Tue,  8 Dec 2026 02:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698674;
	bh=LsI8rP0L1sRkoXY17D64AtHxpic68N0u+uCD+csVb50=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mGHT+mJ4Hxsex62leCwdlcdiiivebQ3xR3geV6tnpVCW2TAKw9G2ovtIT6blwbfA7
	 DNS5HHNrGWVHIoUAl/EmR/NGA+4BJsLx336hZMrwUge9ifak45IY8RkOMAShAmTEho
	 lcpSgZdYcF0v30CQJaZTKTnrQCRP4gDnOW4ECXK0T8LZ02MevNI0IGpxGA7Kn73LIU
	 6eUN41p4VBboOBx8E//Uj5wJ2If6W3WVlsY01/DyU5tKmJh/2f4VeusDfkInPYJClb
	 13ojH/n68ubwQvDj3+AHiGO23IIBtfzZLFDRAUXrbDNuByvXjQRuCl+QmdSMYXmupT
	 t7KrkvJGlo0Kg==
Subject:
 Re: [PATCH net-next v4 5/5] net: rnpgbe: Add hardware and queue statistics
From: netdev-bot+sashiko@kernel.org
To: dong100@mucse.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, vadim.fedorenko@linux.dev,
 u.kleine-koenig@baylibre.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, yaojun@mucse.com
Date: Tue, 08 Dec 2026 02:57:53 +0000
Message-ID: <179669867371.3148.9488045886494613859@kernel.org>
In-Reply-To: <4C136E3131AB0607+20261207025148.2204811-1-dong100@mucse.com>
References: <4C136E3131AB0607+20261207025148.2204811-1-dong100@mucse.com>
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

- [Medium] After this patch, ndo_get_stats64 (rnpgbe_get_stats64) no
  longer counts good packets that the driver drops itself in…
- [Low] rnpgbe_update_stats() takes hw_stats.lock with spin_lock_bh() and
  keeps it held through rnpgbe_read_stats().

--

net: rnpgbe: Add hardware and queue statistics

This commit adds hardware RX CRC-error and multicast counters to
ndo_get_stats64, sampled from the service task and retained across
down/up cycles. It also reports per-queue RX/TX packet and byte counters
through netdev queue stats and exposes TX DMA mapping failures via
ethtool. RX packet and byte accounting on the driver drop paths is removed
so that only packets delivered to the stack are counted.

> diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> index b7b0c45a0f664..43f3d6c0b851a 100644
> --- a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c
> +++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_lib.c

[ ... ]

> @@ -536,23 +537,17 @@ static int rnpgbe_clean_rx_irq(struct mucse_q_vector *q_vector,
>  
>  		if (unlikely(rx_ring->drop_reason != MUCSE_RX_DROP_NONE)) {
>  			cleaned_count++;
> -			if (rx_ring->drop_reason == MUCSE_RX_DROP_RESOURCE)
> -				rx_ring->drop_bytes += size;
>  
>  			/* Count the packet once at EOP, using its final drop
>  			 * reason even across NAPI polls.
>  			 */
>  			if (rnpgbe_test_staterr(rx_desc, M_RXD_STAT_EOP)) {
>  				if (rx_ring->drop_reason ==
> -				    MUCSE_RX_DROP_LENGTH) {
> +				    MUCSE_RX_DROP_LENGTH)
>  					total_rx_length_errors++;
> -				} else {
> -					total_rx_bytes += rx_ring->drop_bytes;
> -					total_rx_packets++;
> +				else
>  					total_rx_dropped++;
> -				}

[Severity: Medium]
Does this change the meaning of rx_packets and rx_bytes reported by
rnpgbe_get_stats64()?

Before this patch, rnpgbe_clean_rx_irq() counted good packets that the
driver dropped itself in total_rx_packets and total_rx_bytes, as well as
in total_rx_dropped. That happened on three paths:

  - resource drops at EOP (too many frags via rnpgbe_is_non_eop(), or a
    mid-frame skb failure), using drop_bytes
  - an rnpgbe_build_skb() / rnpgbe_add_rx_frag() failure on the EOP
    descriptor
  - an rnpgbe_cleanup_headers() failure with size >= ETH_HLEN

This patch removes the increment on all three paths, so rx_stats[].packets
and rx_stats[].bytes now count only packets passed to napi_gro_receive().
rnpgbe_get_stats64() still reports those values as the rtnl rx_packets and
rx_bytes.

The uAPI kernel-doc for struct rtnl_link_stats64 in
include/uapi/linux/if_link.h says:

 * @rx_packets: Number of good packets received by the interface.
 *   For hardware interfaces counts all good packets received from the device
 *   by the host, including packets which host had to drop at various stages
 *   of processing (even in the driver).

The new behavior matches the qstats rx-packets definition in
Documentation/netlink/specs/netdev.yaml ("successfully received and passed
to the stack"). It also matches the stats.py selftest, which expects the
rtnl and qstats values to be equal. However, it conflicts with the
if_link.h definition, and users see the change in ip -s link and
/proc/net/dev.

The commit message says:

  Count only RX packets delivered to the networking stack in
  both ndo_get_stats64 and queue statistics, so the totals remain
  consistent after driver-side drops.

Should the commit message at least mention that this departs from the
documented rtnl_link_stats64 semantics? Maintainers may also want to
decide which of the two definitions should apply here.

>  				rx_ring->drop_reason = MUCSE_RX_DROP_NONE;
> -				rx_ring->drop_bytes = 0;
>  				work_done++;
>  			}
>  
> @@ -571,16 +566,14 @@ static int rnpgbe_clean_rx_irq(struct mucse_q_vector *q_vector,
>  			skb = rnpgbe_build_skb(rx_buffer, size);
>  
>  		if (!skb) {
> +			atomic64_inc(&rx_ring->stats->skb_alloc_failures);
>  			cleaned_count++;
>  
>  			/* drop until eop if multiple descriptors */
>  			if (rnpgbe_test_staterr(rx_desc, M_RXD_STAT_EOP)) {
> -				total_rx_bytes += size;
> -				total_rx_packets++;
>  				total_rx_dropped++;
>  				work_done++;
>  			} else {
> -				rx_ring->drop_bytes = size;
>  				rx_ring->drop_reason = MUCSE_RX_DROP_RESOURCE;
>  			}
>  
> @@ -600,12 +593,7 @@ static int rnpgbe_clean_rx_irq(struct mucse_q_vector *q_vector,
>  			continue;
>  
>  		/* verify the packet layout is correct */
> -		size = skb->len;
>  		if (rnpgbe_cleanup_headers(skb)) {
> -			if (size >= ETH_HLEN) {
> -				total_rx_bytes += size;
> -				total_rx_packets++;
> -			}
>  			/* we should clean it since we used all info in it */
>  			total_rx_dropped++;
>  			rx_desc->wb.cmd = 0;

[ ... ]

> diff --git a/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c
> new file mode 100644
> index 0000000000000..350dfad256dad
> --- /dev/null
> +++ b/drivers/net/ethernet/mucse/rnpgbe/rnpgbe_stats.c

[ ... ]

> +static bool rnpgbe_read_counter(struct mucse_hw *hw, u32 reg, u32 *value)
> +{
> +	*value = mucse_hw_rd32(hw, reg);
> +	/* A counter may legitimately be all ones. Check MMIO access using
> +	 * the DMA version register before accepting such a value.
> +	 */
> +	return *value != U32_MAX ||
> +	       mucse_hw_rd32(hw, RNPGBE_DMA_VERSION) != U32_MAX;
> +}

[ ... ]

> +void rnpgbe_update_stats(struct mucse *mucse)
> +{
> +	struct mucse_hw_stats *stats = &mucse->hw_stats;
> +	u32 multicast[RNPGBE_MAX_QUEUES];
> +	u32 crc_errors;
> +	int i;
> +
> +	spin_lock_bh(&stats->lock);
> +	if (rnpgbe_read_stats(mucse, &crc_errors, multicast))
> +		goto unlock;

[Severity: Low]
Does hw_stats.lock need to be held across rnpgbe_read_stats()?

rnpgbe_read_stats() does all of the MMIO reads: the FCS error counter plus
one multicast counter per RX queue. rnpgbe_read_counter() also reads
RNPGBE_DMA_VERSION whenever a value comes back as all ones, so one sample
can be up to 18 readl() calls with the lock held and BH disabled.

The device might be surprise-removed, or its link might die before
error_state is updated. pci_channel_offline() does not catch either case,
so each readl() could stall for a PCIe completion timeout. Meanwhile,
rnpgbe_get_stats64()->rnpgbe_get_hw_stats() spins on the same lock with BH
disabled.

The writers already do not overlap. rnpgbe_down() clears
link_event_ready and calls cancel_delayed_work_sync() before its own
rnpgbe_update_stats() call.

Could the registers be read into the local crc_errors and multicast[]
first? The lock would then only cover the snapshot and total update below.

> +
> +	/* These counters do not clear on read or FLR. Unsigned differences
> +	 * extend them across wraparound; RESET_HW clears them during probe.
> +	 */
> +	stats->rx_crc_errors += (u32)(crc_errors - stats->rx_crc_errors_prev);
> +	stats->rx_crc_errors_prev = crc_errors;
> +	for (i = 0; i < mucse->num_rx_queues; i++) {
> +		stats->multicast += (u32)(multicast[i] -
> +					stats->multicast_prev[i]);
> +		stats->multicast_prev[i] = multicast[i];
> +	}
> +
> +unlock:
> +	spin_unlock_bh(&stats->lock);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/25EA837B857E65F1%2B20261207024924.2204574-1-dong100%40mucse.com
