Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552116;
	b=EhNh2ArTr6cMKUyTJqVMuQ2qio/mQXZns8osj1Lecs9j4El4zhuk+x3LznemfWh9rulQ
	 gMrSZiiqGrTK27Mpy66jMVmrEPpR3IOBAQrEemo1D4vwe3Vj28Axbp96g0p0Dq3tlS1L3
	 2ZI2KHYV1m4LZgFlPUvvMeU6fqUuNsI2U61nPy0VZePSmOsG1dJ0/eqDjaS4Ehjsyct+/
	 KQwXUW3AQur2fs2guhOogj5c5VB3pB0BgrnguWQE8fH/CSAuo3+oluF5h5VkXm3k8/drc
	 uViwphWW0ILCzDfDv67Gd4CNyaGOs98M4Ln32wTq8N6UPqn3fUgbgYxLsctIAkXp4kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552116;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=RvjrJ5pEGB5P+KMHGmHNw+7xYJmRgvwKIGGdwRyc9ZQ=;
	b=l5APNDXMFPsZiBbMB3uDc5M//LRi7QrLEqkbsTcUzIfx0LEocR00IBAoGqsjqUDWmfRg
	 mXbNYXepcNyXj1MSzWM/0wMO11IIB1lCXbXag43yjzjihUBUj8G49+DbIZjoJEFxDYaxa
	 XmrYxoRUyOPjwv+lM8MOfImhfUzf9TLVWgC3x8JnGYVhmcZwx//X5UGsdQGYBeGCEKejT
	 T2MG4uOLAnj2cnlMd3iUqZluXI9bIwdJ0p1XMAywbnpDEOIMBDgvGUDstWCbBIoIw+E4U
	 wabXeAH13SxVRX6VZzosS3s+h2WR3FGp+CTisYIACWRlkwpMNm9XVu/J+zJk1d6kH4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7IiPquh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9440F606A6AA;
	Fri, 18 Dec 2026 00:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n7IiPquh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B241F000D9;
	Fri, 18 Dec 2026 00:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552116;
	bh=RvjrJ5pEGB5P+KMHGmHNw+7xYJmRgvwKIGGdwRyc9ZQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=n7IiPquhu5f6nP+z0Qal6LuwnDtsrmwW/g8dM7O2jSA3eWy/8LfaohVv6DAruzNb5
	 9zz8P6G1spbwxGOJgLxUfB25ZNPgz2SrV4XA6xndmJTjNU1ZTPpKkLjJGPm/x3SrtS
	 clnaQ5NuH5F4+t9u/JsYIfnP9tMOQV7dTHssiMFleu1/2Zs2fpobHEQP7wngy4kh4y
	 v8icc+X3K1zhQqc07dFNanpwlpRRNSSuiobf5m1Wm4cExC82NhlsArr3eWwwH68/7N
	 MORlW1gVvShXHpwx8vnphL+RRY21NTADcBidM6f85EqxYuSjLxRffdGL3JFY1tYbDy
	 TFQYWvB88OmlA==
Subject: Re: [PATCH net-next 5/6] netxen_nic: fuse TX DMA mapping and
 descriptor fill into a single pass
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Fri, 18 Dec 2026 00:01:55 +0000
Message-ID: <179755211524.3147.7307753763545896724@kernel.org>
In-Reply-To: <20261215085913.21936-6-GermanAizek@yandex.ru>
References: <20261215085913.21936-6-GermanAizek@yandex.ru>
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

- [Low] The benchmark table in the commit message credits this TX-only
  patch with throughput and latency gains that are within the run-to-run…
- [Low] The commit message describes 'cmd_buf->skb alone tracks live TX
  buffers' as if it were already true.
- [Low] The commit author is 'Herman Semenoff <germanaizek0@gmail.com>',
  but the only Signed-off-by is 'Herman Semenoff…
- [Low] The commit message states its baseline and results only in terms
  of unnamed series positions ('back-to-back A/B vs P1-P4', 'Before…

--

netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass

This commit folds netxen_map_tx_skb() into netxen_nic_xmit_frame(). The
linear head and paged fragments are now DMA mapped and written into the TX
descriptors in one loop. It also gates netxen_release_tx_buffers() on
cmd_buf->skb and drops the frag->dma zeroing from netxen_process_cmd_ring().

> Previously netxen_nic_xmit_frame() mapped all SKB fragments into
> pbuf->frag_array[] via netxen_map_tx_skb(), then performed a second loop
> over pbuf->frag_array[] with i % 4 and a switch(k) to populate TX
> hardware descriptors. Meanwhile netxen_process_cmd_ring() zeroed every
> frag->dma field on TX completion even though cmd_buf->skb alone tracks
> live TX buffers.

[Severity: Low]

Was "cmd_buf->skb alone tracks live TX buffers" true before this patch?

In drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c, the old
netxen_release_tx_buffers() decided whether to unmap by checking the dma
field, not the skb:

		buffrag = cmd_buf->frag_array;
		if (buffrag->dma) {
			dma_unmap_single(&adapter->pdev->dev, buffrag->dma,
					 buffrag->length, DMA_TO_DEVICE);
			buffrag->dma = 0ULL;
		}

The rule that a non-NULL cmd_buf->skb means frag_array[0..frag_count-1]
holds live mappings seems to come from this patch. It rests on three
changes that depend on each other:

  - netxen_nic_xmit_frame() now assigns pbuf->skb and pbuf->frag_count
    only after the fused mapping loop succeeds:

	pbuf->skb = skb;
	pbuf->frag_count = frag_count;
	tx_ring->producer = get_next_index(producer, num_txd);

    This means the new unwind -> drop_packet path never leaves a stale
    skb that netxen_release_tx_buffers() would unmap and free again.

  - netxen_release_tx_buffers() no longer checks dma != 0.

  - netxen_process_cmd_ring() no longer does the frag->dma = 0ULL stores.

The message covers the second change. It does not mention moving the
pbuf->skb assignment, or that these hunks have to go together. A backport
that takes only the netxen_process_cmd_ring() hunk would cause double
unmaps on teardown.

The code itself looks correct. The other writers of cmd_buf_arr[].skb all
set it to NULL: the continuation descriptors in netxen_nic_xmit_frame(),
the header descriptors in netxen_tso_check(), and netxen_send_cmd_descs().

Could the commit message, or a short comment near the pbuf->skb
assignment, describe this rule?

[ ... ]

> Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
> against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS, Linux 6.6.119) at
> 192.168.5.1 (8s iperf3 + 40-packet ping, back-to-back A/B vs P1-P4):
>
>   Test (eth2 -> 192.168.5.1)    Before (P1-P4)       After (P1-P5)
>   ------------------------------ -------------------- --------------------
>   ping -c 40 -i 0.1 min/avg      0.334/0.553 ms       0.277/0.396 ms
>   iperf3 TX 1 stream (8s recv)   628 Mbps             722 Mbps (+15.0%)
>   iperf3 RX 1 stream (8s -R)     389 Mbps             615 Mbps
>   iperf3 TX 4 streams (8s recv)  896 Mbps             906 Mbps
>   iperf3 RX 4 streams (8s -R)    639 Mbps             647 Mbps

[Severity: Low]

Are these gains within the run-to-run noise of this setup?

This patch only touches netxen_nic_xmit_frame(),
netxen_release_tx_buffers() and two frag->dma stores in
netxen_process_cmd_ring(). Yet the table shows RX 1 stream going from 389
to 615 Mbps, about +58%.

With iperf3 -R the ACKs do go through netxen_nic_xmit_frame(). For linear
ACK skbs, though, the only change is skipping an empty fragment loop and
one store.

Other messages in the same series show large swings on the same code:

  - "netxen_nic: batch RX free-list removal under rds_ring lock" measures
    the same P1-P5 code twice. RX1 is 607 vs 423 Mbps, and TX1 is 661 vs
    725 Mbps.

  - "netxen_nic: coalesce RDS ring locking and skip idle ring cleanups"
    reports that patch 4 dropped TX1 from 714 to 642 and RX1 from 621
    to 393.

The 722/615 "After" numbers here are close to the patch 1 numbers. That
looks more like the patch 4 swing reversing than an effect of this change.
The stock RX1 baseline also differs between messages (464 vs 389).

Could this be presented as a cleanup or micro-optimization? Repeated
per-patch runs with variance would also work.

>
> Full series (10s): Stock TX4 904 Mbps (391 retr) -> P1-P6 934 Mbps
> (2 retr), RX4 655 (P1-P4) -> 673 Mbps.

[Severity: Low]

This isn't a bug, but the labels in this message ("back-to-back A/B vs
P1-P4", "Before (P1-P4)", "After (P1-P5)", "P1-P6") are positions in the
posted series. Once this commit is merged they won't point to anything.
The full-series line also describes the whole series, not this commit.

Could these labels and the full-series summary move to the cover letter,
or be replaced with references to specific commits?

>
> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]

The author is recorded as Herman Semenoff <germanaizek0@gmail.com>, but
the only Signed-off-by uses GermanAizek@yandex.ru. There is no in-body
From: line to reconcile them, and checkpatch.pl reports this as
FROM_SIGN_OFF_MISMATCH.

Could the author and Signed-off-by addresses be made to match? Other
patches in the series have the same mismatch, for example "netxen_nic: use
RX-only NAPI poll for secondary MSI-X rings" and "netxen_nic: batch RX
free-list removal under rds_ring lock".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215085913.21936-1-GermanAizek%40yandex.ru
