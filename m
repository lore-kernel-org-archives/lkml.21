Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552114;
	b=n8ReP2gL3y/pxigKjm+duyRh0u/00mRNY6cPGiq913miSrPeaKbDO0VuT/1uxO8JdJP+
	 w9yCDJge/l1yuwzXKKnYR2kgV9y03rgi1zh8pK2Udw5IkE30L0X339Je0FD8OTLGyD/bX
	 JA/OPVQBHY14CePndpJOSCVGNBZzjgqAQd/KFaoNR1HBZ/WFzio/yc9ku05nAKUxqCAx1
	 atw3/UUgJmQWCqTHm5lgz69I78VNGw3jT5JgcWcFeMTxR3zh47R9sGKfP5wXcwfMYYYpE
	 7nfq5tgAPLltXWHikLtSPRBrjb0gYr9kyOML6nPBSZeP+Om+ppRmUjZf9AsNMso4deA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552114;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5HystP4RYyuYHsSMulRoCrAdgX8aiUTRV8nwp+Msulg=;
	b=Ay2WqliwlWmj9xKaqfrGJ6GH/Jetl0gxHfzMTVCicPJX98tpaIwOTGRgQXr+Cz7Jnr8T
	 yJ1rFzP+I3CLo4lhYf07JV9ExLD9ZoVBxlVAHm61PRqaVKTwx/fQFtJ2dIcIE/PouCUc/
	 Rg4w/yICAGEAkWoz6T76HPxBmC95C4q3hCnZ28ur4AqYDNGJN0Tno/k29XYLkMTJ4eS/X
	 WtI07V5GXj/lokPMWA0pILXiZVyvsB14nFtuo3JCgh+80HChIr+PzkYrf0D3fj/A9UAJ3
	 z60nhd8J75Mmm7vbYon/K8CovZPeLhRzZiwtmdD2aCoBftlbc7Wb7yZp2uAU+GLbmNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKZn0BUp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF4A606A32D;
	Fri, 18 Dec 2026 00:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKZn0BUp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A231F000E7;
	Fri, 18 Dec 2026 00:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552113;
	bh=5HystP4RYyuYHsSMulRoCrAdgX8aiUTRV8nwp+Msulg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=HKZn0BUpqUi9MVRYUbseOG5BCoX+Wc5CPjMPuHXlyYr2I0mUEa6QNiG6Cs7BXUtJB
	 PA2dbQYDbzSTdJl7RNSMkpiwOdcwUG3n9wtkfFdrIvEXYm7ogUA3jJybmk80/nm+7K
	 NRV/xaNU2jx1qEbPfQf+iEnuGiEIkb2tpUP27/TIcDrXhrKq6EKlSHRsOhgUWp5+CW
	 I1NYjlkik/BV1lGKQSIP56iCCvUQb9YgY8H9uFgOegSgd5Z15oZgl92DEABepo3ROk
	 gCvRsdT+v21NdHLRCjK2hcsiQo1IcqiCuDid6RtfEW+EZQZlEXugwa66caVB4qu3UY
	 RDi0jSgX6v+pA==
Subject: Re: [PATCH net-next 3/6] netxen_nic: inline P3 MMIO doorbell and
 status register accesses
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Fri, 18 Dec 2026 00:01:52 +0000
Message-ID: <179755211257.3147.1035773782904340697@kernel.org>
In-Reply-To: <20261215085913.21936-4-GermanAizek@yandex.ru>
References: <20261215085913.21936-4-GermanAizek@yandex.ru>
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

- [Low] The commit message's performance data does not show what this
  patch does on its own.
- [Low] The commit message says NXRDIO()/NXWRIO() go through the indirect
  pointers "on every TX doorbell, RX buffer post, status consumer…
- [Low] The commit author is "Herman Semenoff <germanaizek0@gmail.com>",
  but the only sign-off is "Signed-off-by: Herman Semenoff…

--

netxen_nic: inline P3 MMIO doorbell and status register accesses

This commit turns the NXRDIO() and NXWRIO() macros into static inline
helpers. On P3 adapters the helpers call readl()/writel() directly. P2
adapters still use the adapter->io_read/io_write function pointers.

> On P3 adapters (such as NX3031), netxen_nic_io_read_2M() and
> netxen_nic_io_write_2M() are trivial wrappers around readl()/writel(),
> yet NXRDIO()/NXWRIO() dispatched through adapter->io_read/io_write
> indirect function pointers on every TX doorbell, RX buffer post, status
> consumer update, and IRQ rearm.

[Severity: Low]
Is this description accurate for NXRDIO()?

The TX doorbell, RX buffer post, status consumer update and IRQ rearm
sites in netxen_nic_main.c and netxen_nic_init.c all use NXWRIO(). None
of them uses NXRDIO().

NXRDIO() is only called from netxen_nic_get_regs() in
netxen_nic_ethtool.c, which is the ethtool register dump:

netxen_nic_get_regs() {
    ...
    regs_buff[i++] = NXRDIO(adapter, adapter->crb_int_state_reg);
    ...
    regs_buff[i++] = NXRDIO(adapter, adapter->tx_ring->crb_cmd_producer);
    ...
}

Could the message describe the NXRDIO() change as a consistency cleanup,
rather than as part of the hot path change?

> Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
> against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
> 192.168.5.1 (10s runs + 40-packet ping):
>
>   Test (eth2 -> 192.168.5.1)    Stock                After (Patches 1-4)
>   ------------------------------ -------------------- --------------------
>   ping -c 40 -i 0.1 min          0.461 ms             0.434 ms
>   iperf3 TX 4 streams -P 4 (10s) 905 Mbps (recv)      922 Mbps (recv)
>   iperf3 RX 4 streams -R -P 4    649 Mbps (recv)      674 Mbps (recv)
>
> Back-to-back 6s step measurements in the same test run:
>   Stock:   PING avg 0.658 ms, TX1 638, RX1 464, TX4 934, RX4 558 Mbps
>   Patch 1: TX1 714 (+11.9%), RX1 621 (+33.8%), TX4 954 (1 retr), RX4 626
>   Patch 2: PING avg 0.426 ms (-35.3%), RX1 620, RX4 613 Mbps
>   Patch 3: PING avg 0.411 ms (max 0.740 ms), TX4 935 Mbps
>   Patch 4: TX1 642, RX1 393, RX4 635 Mbps

[Severity: Low]
Do these numbers show what this patch does on its own?

netxen_nic_io_read_2M() and netxen_nic_io_write_2M() already just call
readl() and writel(). That makes the P3 path functionally the same as
before, so performance is the only reason for the change.

The table compares Stock with "After (Patches 1-4)", but this is patch 3
of the series. The benchmark text is the same as in the next patch,
"netxen_nic: coalesce RDS ring locking and skip idle ring cleanups".
Earlier patches in the series label the same table "Patches 1-5".

In the step block, the Patch 3 row moves ping avg from 0.426 ms to
0.411 ms. Its TX4 of 935 Mbps is lower than the 954 Mbps reported after
Patch 1.

The data also looks noisy:

- The two Stock baselines disagree: ping 0.461 vs 0.658 ms, and RX4 649
  vs 558 Mbps.
- RX1 drops from 620 to 393 Mbps in the Patch 4 step.
- TX4 is already near line rate on the 1 GbE link to the MT7621 router.

Could the message include numbers that isolate this patch, or drop the
performance claim for it?

> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
This isn't a bug, but the author address (germanaizek0@gmail.com) does
not match the Signed-off-by address (GermanAizek@yandex.ru). checkpatch
reports this as a From:/Signed-off-by: email address mismatch. The other
patches in the series have the same mismatch.

Could the series be resent with matching addresses, or with an in-body
From: line?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215085913.21936-1-GermanAizek%40yandex.ru
