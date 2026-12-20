Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728030;
	b=HJK02HHO1HeG/0N5jm0XcglJofPeKTRfZgXDw/f9UYGKXAPiaJWk/g4Wsooh8YHweZoN
	 080sClopSXzpRiCRwNhWpB05TWbk8xtVShlS94alE0MicxSwonztGBZcGKLsoogi0WZxp
	 Kjov78IWAb0VI4gOdgyL81xUPDL1lIFgVNNWJOyQ7tpVwpGiOZcEwNcK483cDyo2tEACU
	 ieo6v9VyMVSdL5cK9LG/DHuC3WfIWHise5R0F/6oTaxGZAW5ch6/NNVQ6VvEj1+CcX0qp
	 tT+8kFYlOI7pVeFO2EQ4PmFBzqtYZ0yj1vvGotabT3z1Vb1mMFqaqM0OyUWmX6dMBgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728030;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LdH+kwOkOUXwg9VsX1Ueu6WjGQIU2aISKR/ps6FvSJg=;
	b=a4Wz8tSZpbd8hQKGEOz2g1KiZUzF5L04edeshmHfS6sjpOaxLxagyVZFCyfcj5mJZXoX
	 GzjFLbcQq95Q/xVgt1KQM4USVU8oq4UUPEcFemhmN9F7C00rg5j6y5Awd/SOwqPx9k8Uz
	 B5Ovi0PT3z6PDw4GABwSfqvliFUx/7SUfzIo13IuBm/NOfjAUzQQ7F0z2XVDgRjMvPZoj
	 fup7s9HF1nhVm8rwvcu+fZP+V9oZukpJ3cJSN9zXLCFgZ3zI9US9LzkuAioiDP5sjDPxv
	 8Ve59ZGjGDkibTNn6fZRjFjl5VG4zhAnzXPMZTopzKrThwg+ylzVYBkjGEC40415tKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCokWCzI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5776C606A69D;
	Sun, 20 Dec 2026 00:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCokWCzI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D4B81F000D9;
	Sun, 20 Dec 2026 00:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728029;
	bh=LdH+kwOkOUXwg9VsX1Ueu6WjGQIU2aISKR/ps6FvSJg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jCokWCzIT6q1tO+hj+g/0XG+A6e0cEr2bq1XyK9Y0vci0BnrEwE2DaXBs15Dw3Tsv
	 7rA2XrNGC1iIBmFwOFBX8nH0rr8A1Qi5OgtJI7I2eMvUIFuCvckCrO4p+mTRm8GzGs
	 NyKaaWThEgioPQ4/DtrOruNAPp4c05fjF/XIk4MMnkHCz0sYjs5hGHbXEPZ0Rk05Wg
	 Xe3VRsz2Zcqr7NGJRBU5x1bKmm55+RlyVAX9MuBi4kHjbdj/iGfFLN757Em1oLcRCi
	 fKYgb2PlzfaO7OR0BviGDseKhKzp/UjVzQxOMgILeNnfuo/fPhQvBk6BwOjb2R8d0c
	 lsm3pCvkKFzYg==
Subject: Re: [PATCH net-next v2 4/6] netxen_nic: coalesce RDS ring locking and
 skip idle ring cleanups
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Sun, 20 Dec 2026 00:53:48 +0000
Message-ID: <179772802878.3147.4400718579941870088@kernel.org>
In-Reply-To: <20261218032916.44339-5-GermanAizek@yandex.ru>
References: <20261218032916.44339-5-GermanAizek@yandex.ru>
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

- [Low] The commit author and the Signed-off-by identity are different
  addresses.
- [Low] This patch changes no functionality and is justified only by a
  performance claim (4-stream RX 649->674 Mbps, TX 905->922 Mbps), which…

--

netxen_nic: coalesce RDS ring locking and skip idle ring cleanups

This patch factors out netxen_post_rx_buffers_locked(), so
netxen_process_rcv_ring() can post RX buffers while it still holds
rds_ring->lock. It also adds a lockless list_empty() check in
netxen_post_rx_buffers_nodb() to skip idle RDS rings. Finally, it adds a
lockless early return in netxen_process_cmd_ring(), taken before
tx_clean_lock when sw_consumer already matches hw_consumer.

> Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
> against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1:
>   10s 4-stream: Stock RX4 649 Mbps -> After 674 Mbps (TX4 905 -> 922)
>   6s 1-stream:  TX1 642, RX1 393, RX4 635 Mbps (single-stream swing on
>   the 2-core MT7621 peer is within run-to-run noise).

[Severity: Low]
This patch only changes performance, and the benchmark above is its only
justification. Are these numbers stable enough to support the change?

Each result looks like a single 6-10 second run against a 2-core MT7621
peer. No repeat count or variance is given. The message also says the
single-stream swing is within run-to-run noise.

Elsewhere in the series the noise looks larger than the claimed gain. The
next patch, "netxen_nic: fuse TX DMA mapping and descriptor fill into a
single pass", starts from this patch's code. Its Before numbers are TX4
896 / RX4 639 Mbps, not the 922 / 674 reported as After here.

RX4 results across the series range from about 613 to 674 Mbps. That
spread is wider than the 25 Mbps gain claimed here.

The RX1 figure of 393 Mbps in this run is also low. It is well below the
620-621 Mbps reported after "netxen_nic: use RX-only NAPI poll for
secondary MSI-X rings" and "netxen_nic: allocate ring structures and
buffer arrays on device NUMA node". It is also below the 464 Mbps stock
baseline.

The patch adds two lockless pre-checks in
drivers/net/ethernet/qlogic/netxen/netxen_nic_init.c:

netxen_post_rx_buffers_nodb():
	if (list_empty(&rds_ring->free_list))
		return;

netxen_process_cmd_ring():
	if (tx_ring->sw_consumer == le32_to_cpu(*tx_ring->hw_consumer))
		return 1;

Could the commit message include repeated runs with variance, so the
benefit of these lockless checks can be evaluated?

> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
The author is Herman Semenoff <germanaizek0@gmail.com>, but the only
Signed-off-by line uses <GermanAizek@yandex.ru>. These are two different
mailboxes, not a difference in case.

Could a Signed-off-by for the author address be added, or the From:
address be changed to match? Documentation/process/submitting-patches.rst
asks for the author to sign off, and checkpatch.pl reports this as
FROM_SIGN_OFF_MTCH.

The other patches in the series have the same mismatch, including
"netxen_nic: use RX-only NAPI poll for secondary MSI-X rings" and
"netxen_nic: batch RX free-list removal under rds_ring lock".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218032916.44339-1-GermanAizek%40yandex.ru
