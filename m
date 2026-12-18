Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552115;
	b=Oqj/mw2dtbIKUrUuPN8cwoDPT8PIuWn15ZywyaPAhM0UGK4Wdjm6IyjjjxwOn9pUvrUq
	 V+bxRlb8Ax0YHQ7L6hZKEO+WUdGSYAPFEL5utuPRmDGxnlpg7yyK/TjrurYZexgeDglAV
	 KV4rLmrky4xqt9Yye1/ZBlvsx4bQwlBnAImL6/JcRUAjMocs4kI0XksvbsiOfvfpH4cLy
	 cPtfhuimSOPokpSieI/Q7CK6cXG6nbd8yGm72aiGAVCjcss/HXpOL87r2a3gWNHfEfERK
	 DUdb86ATUuJZjY3uRJ4yh98rQ118euqGx07Y0pPxSiywAwpE7MswSV+FNVAW+VtykHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552115;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QuwaMZvDyyCbMENRjLapJs01q3TGAWzYrOqVUD9gcZc=;
	b=HNm3Cdud7gOoDj4D5Ucn2wfE3ezuSeOIbxEJD+n9DvhHskaLWBU4t1jOz9eSoVPWwwvp
	 anW+PG2eespwD7Wl9XNSGnM0oSE7Gik19RPh4+pMRRhVgvY9D/8Wzv+BFhHwNP2p0dRNb
	 OmL8UeV4pVXygjyFC0mbW/ghcMvEgm03VKsMTCnhFV3A0oHokk4+xZnGwBiWAWaoKKEBs
	 O2kBuhNpf+FwU6SXK8GM46WAcJ7Rps5cPF37oiQikiTJYpSMC95Ijp4aPJZ1fuLUVxHYq
	 LySvIVABlCFHwWO4yPdhZwgGtAnyQDID/1/dgvpccnPSM1URIKegSrj3fikBeTrnthA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPmCNzHf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D8FC606A685;
	Fri, 18 Dec 2026 00:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LPmCNzHf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D00D1F000DD;
	Fri, 18 Dec 2026 00:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552115;
	bh=QuwaMZvDyyCbMENRjLapJs01q3TGAWzYrOqVUD9gcZc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LPmCNzHfxPctd2wtrzD0rjcoauk168kd0jmvf/C8iKv6KO0ixwFyNVbiJdL9PiuI6
	 z3c0yPmjQcJcvDwDL/sBE7GaWt17DGfKz8izxkI3NcBntXNb+IMS8qLrdCfbWmCRyQ
	 PmxYgKFLpiLdPrZDxLWHJ1X0cALl0WJ6GHaJ3VdjAdDiRt6AT5fgMvRUaiIZhr1+UP
	 5hYJKJrCGQdM5/58G1UztmS2eEViR49ntkPwDXEk7mYNbZ/b+MguXbUonYNlec29xS
	 4inJNY5fiEHhnfhNPoog+UVL9PmnqcraiDeRAKBvNlIPcC/35T2bQgX9bbEjg/mjyL
	 sYG7/jdqSeAyQ==
Subject: Re: [PATCH net-next 4/6] netxen_nic: coalesce RDS ring locking and
 skip idle ring cleanups
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Fri, 18 Dec 2026 00:01:53 +0000
Message-ID: <179755211390.3147.4041400314169994511@kernel.org>
In-Reply-To: <20261215085913.21936-5-GermanAizek@yandex.ru>
References: <20261215085913.21936-5-GermanAizek@yandex.ru>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message's own step measurements contradict the
  patch's purpose, and the message never addresses this.
- [Low] The test results in this commit message are copied boilerplate,
  not measurements of this patch.
- [Low] The author and sign-off identities do not match.
- [Low] The patch adds two unlocked
  list_empty_careful(&rds_ring->free_list) checks: one in…

--

netxen_nic: coalesce RDS ring locking and skip idle ring cleanups

This patch factors out netxen_post_rx_buffers_locked(). RX buffers are
now posted in the same rds_ring->lock hold as the free list splice in
netxen_process_rcv_ring(). It also skips idle RDS rings with a lockless
list_empty_careful() check, and returns early from
netxen_process_cmd_ring() when there are no TX completions to reap.

>     Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
>     against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
>     192.168.5.1 (10s runs + 40-packet ping):
>     
>       Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-4)
>       ------------------------------ -------------------- --------------------
>       ping -c 40 -i 0.1 min          0.461 ms             0.434 ms
>       iperf3 TX 4 streams -P 4 (10s) 905 Mbps (recv)      922 Mbps (recv)
>       iperf3 RX 4 streams -R -P 4    649 Mbps (recv)      674 Mbps (recv)
>     
>     Back-to-back 6s step measurements in the same test run:
>       Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps

[Severity: Low]
Are these results specific to this patch? The whole test block, both the
headline table and the step measurements, is identical to the one in the
previous patch, "inline P3 MMIO doorbell and status register accesses".
That means the previous patch's message also carries a "Patch 4:" result.

The series also has two stock baselines that disagree. The messages for
"use RX-only NAPI poll for secondary MSI-X rings" and "allocate ring
structures and buffer arrays on device NUMA node" share a block labelled
"After (Patches 1-5)" with "Stock: ... RX1 389 Mbps". This message reports
"RX1 464 Mbps" for the same hardware and link partner.

The later "fuse TX DMA mapping and descriptor fill into a single pass"
message gives 389 Mbps as the P1-P4 value.

The run-to-run noise is as large as the claimed gains, so the stock vs
"After (Patches 1-4)" table can't be attributed to this patch alone.
Could per-patch A/B numbers be added for the RDS lock coalescing, the
list_empty_careful() skip and the TX early return?

>       Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954 (1 retr), RX4 626
>       Patch 2: PING avg 0.426 ms (-35.3%), RX1 620, RX4 613 Mbps
>       Patch 3: PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps
>       Patch 4: TX1 642, RX1 393, RX4 635 Mbps

[Severity: Medium]
Do these step numbers support the change? Earlier steps in the same run
show TX1 714 after patch 1 and RX1 620-621 after patches 1-2, with stock
RX1 at 464. By these numbers, single-stream RX drops from about 620 to
393, which is below stock. Single-stream TX drops from 714 to 642.

The following patch, "fuse TX DMA mapping and descriptor fill into a
single pass", independently measures "Before (P1-P4) RX1 389 Mbps", which
matches this lower value.

The headline table only compares stock against the cumulative patches 1-4
result, so the per-patch effect doesn't show there.

This patch also changes the refill in netxen_process_rcv_ring(). It used
to be an opportunistic spin_trylock() post after unlocking. It is now
done under the blocking lock together with the splice:

    spin_lock(&rds_ring->lock);
    netxen_merge_rx_buffers(&sds_ring->free_list[ring],
                            &rds_ring->free_list);
    netxen_post_rx_buffers_locked(adapter, rds_ring);
    spin_unlock(&rds_ring->lock);

Is there data showing that the longer rds_ring->lock critical section
helps? If the TX1/RX1 drop is noise, could the commit message say so?

>     Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
This isn't a bug, but the Signed-off-by address doesn't match the author
address (Herman Semenoff <germanaizek0@gmail.com>). checkpatch reports
this as FROM_SIGN_OFF_MISMATCH. Every patch in the series has the same
mismatch.

> diff --git a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> index 006793d8d72b5..c8b383be18974 100644
> --- a/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c
> +++ b/drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c

[ ... ]

> @@ -1718,10 +1721,11 @@ netxen_process_rcv_ring(struct nx_host_sds_ring *sds_ring, int max)
>  			spin_lock(&rds_ring->lock);
>  			netxen_merge_rx_buffers(&sds_ring->free_list[ring],
>  						&rds_ring->free_list);
> +			netxen_post_rx_buffers_locked(adapter, rds_ring);
>  			spin_unlock(&rds_ring->lock);
> +		} else if (!list_empty_careful(&rds_ring->free_list)) {
> +			netxen_post_rx_buffers_nodb(adapter, rds_ring);
>  		}
> -
> -		netxen_post_rx_buffers_nodb(adapter, rds_ring);
>  	}

[ ... ]

> @@ -1903,6 +1907,19 @@ netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
>  		NXWRIO(adapter, rds_ring->crb_rcv_producer,
>  				(producer - 1) & (rds_ring->num_desc - 1));
>  	}
> +}
> +
> +static void
> +netxen_post_rx_buffers_nodb(struct netxen_adapter *adapter,
> +			    struct nx_host_rds_ring *rds_ring)
> +{
> +	if (list_empty_careful(&rds_ring->free_list))
> +		return;

[Severity: Low]
Is list_empty_careful() the right helper for this check and for the new
one in netxen_process_rcv_ring()? Its kernel-doc in include/linux/list.h
says:

 * NOTE: using list_empty_careful() without synchronization
 * can only be safe if the only activity that can happen
 * to the list entry is list_del_init(). Eg. it cannot be used
 * if another CPU could re-list_add() it.

All SDS rings share rds_ring->free_list. Their NAPI instances on other
CPUs modify it with list_splice_tail_init(), through
netxen_merge_rx_buffers(), and with list_del() in
netxen_post_rx_buffers_locked(). Both run under rds_ring->lock, which
neither of these checks holds.

In practice the result is only a hint. A stale non-empty result gets
rechecked under the lock. A stale empty result only skips a post that the
concurrent lock holder does anyway. Would a plain list_empty() hint state
the intent more accurately?

This check also duplicates the one the caller, netxen_process_rcv_ring(),
makes before calling netxen_post_rx_buffers_nodb(). Is it needed in both
places?

> +
> +	if (!spin_trylock(&rds_ring->lock))
> +		return;
> +
> +	netxen_post_rx_buffers_locked(adapter, rds_ring);
>  	spin_unlock(&rds_ring->lock);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215085913.21936-1-GermanAizek%40yandex.ru
