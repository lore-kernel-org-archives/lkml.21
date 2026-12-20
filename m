Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728031;
	b=ptBvrK8MeVeYN391uKUzEidDMAuFQWPun1A7DQnU/XkHm2rjHIC9Uo9S1JZ829JFIN+k
	 nfs2iDh1fEwKQBxBKljCM+flTXo2/pvfYGFEMCgnuVCVfA9eVoyHQtSX5oJYqt2SfYL1+
	 1jea8G0tO/4Rd0M1kHpjGPlKdorKn/o1Ev2d6/BD8FLrW20UlBJADFagGS5bHQpW98H/N
	 r7jbesh5wgeP+mgt8KnTgIfG5I37c6tjoZJ9K+DJo5mxOL7ON+Wy/WWUIdUFPMZaD1AZg
	 fvbHXOpmQM2rj8Gc+FeNjsz/jngI4TWhV+BtLnf18bx4QEyR7Kqgum8UO62VgFJCbnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728031;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DwyQF6L7P6Mxd7Exy5wsJUByXFGpUMm9KIShKbEKpms=;
	b=wi5N7KtyoIziVTGDskA/4Ch+Z5H6e871e+InS+Jr7lZgOcY5WzkX6Pf+TP3k0tjJUQHD
	 7alcKuCfcvuRvEwls22hLUbHXJjLOUkD28sNbMysgrKAH10Ip9nWelJM1XZXtAQQIFBQ9
	 X9kui/xiUBni+PLzMqn7X0mW53Z6Vn4UEgaigwPk1zrOD5IyqWecO3vI9Kkw9qxzX3rbT
	 e8j1DF513XklN4oDJMHHyikvp0HXHDp96HyIHRtkMrj6xdV0UtUAO8cO2m13AyZGmt3rX
	 9mbqWpZWe/qOnc+vOdu0mMoOz+r8lr/ABJsGEFTm1CfPOCE0o26TbnOsnmwRc7u3URA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhKXjjeM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67670606A68C;
	Sun, 20 Dec 2026 00:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhKXjjeM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E7DA1F000E7;
	Sun, 20 Dec 2026 00:53:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728031;
	bh=DwyQF6L7P6Mxd7Exy5wsJUByXFGpUMm9KIShKbEKpms=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RhKXjjeM3PRv8dc25v6FUUIMN9Wwy7x9NpgKfOmlrCnn8GXOQfxifoju1brObMV56
	 QkmiH+a6VGrM3cWctBW7eD/7JEDjV4uv+8jmgw+PI14qJZNasSzRjmsyxoWgPI9vAq
	 eeLrT3vL4JIwBQJ6g420IPIQbufHxjjUNzSN2Bkgm2LIAsX352igD3ywE0zi6WSzR2
	 JVCGCmpCtvhuanmwj0UXREClS5dDa5oROG8ZAjm4N4jbslS8q/yLLe0dBUWS4EoGnV
	 DJvwrHf7WVOCGLsYxUprPJxW2vn9n3T6WWwASBKtoLxu7vy502Xqf4op2zilj55zaX
	 4zl2bB78pnQCQ==
Subject: Re: [PATCH net-next v2 5/6] netxen_nic: fuse TX DMA mapping and
 descriptor fill into a single pass
From: netdev-bot+sashiko@kernel.org
To: germanaizek0@gmail.com
Cc: netdev@vger.kernel.org, manishc@marvell.com, rahulv@marvell.com,
 GR-Linux-NIC-Dev@marvell.com, willemb@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org, GermanAizek@yandex.ru
Date: Sun, 20 Dec 2026 00:53:50 +0000
Message-ID: <179772803011.3147.13948400558706759008@kernel.org>
In-Reply-To: <20261218032916.44339-6-GermanAizek@yandex.ru>
References: <20261218032916.44339-6-GermanAizek@yandex.ru>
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

- [Low] The commit message presents benchmark numbers as the effect of
  this patch: average ping drops 0.553 -> 0.396 ms (about 28%), TX4…
- [Low] The commit author is 'Herman Semenoff <germanaizek0@gmail.com>',
  but the only Signed-off-by trailer is 'Herman Semenoff…

--

netxen_nic: fuse TX DMA mapping and descriptor fill into a single pass

This patch merges the DMA mapping loop from netxen_map_tx_skb() into the
descriptor fill loop in netxen_nic_xmit_frame(). It also makes
cmd_buf->skb != NULL the only marker of live TX DMA mappings. With that,
netxen_release_tx_buffers() unmaps only when cmd_buf->skb is set, and
netxen_process_cmd_ring() no longer zeroes frag->dma on completion.

> Tested on HP NC375T (NetXen NX3031, PCIe 81:00.0, eth2, 1000Mb/s Full)
> against an OpenWrt 24.10.5 MIR3G (MT7621 MIPS) at 192.168.5.1 (8s):
>   Before: ping min/avg 0.334/0.553 ms, TX4 896 Mbps, RX4 639 Mbps
>   After:  ping min/avg 0.277/0.396 ms, TX4 906 Mbps, RX4 647 Mbps

[Severity: Low]
Do these numbers show an effect of this patch?

The only hot path change is the loop fusion in netxen_nic_xmit_frame().
The dma_map_single() and skb_frag_dma_map() calls, the descriptor writes
and the netxen_nic_update_cmd_producer() doorbell write are the same before
and after.

The other changes are in netxen_process_cmd_ring(), which no longer does
the frag->dma = 0ULL stores, and in netxen_release_tx_buffers(), which now
checks cmd_buf->skb before unmapping.

Can those changes cut the average RTT by about 0.157 ms (0.553 -> 0.396
ms)?

The next patch in the series, "netxen_nic: batch RX free-list removal under
rds_ring lock", starts from a tree that already contains this patch. Its
baseline is:

  Before: ping min/avg 0.408/0.513 ms, TX4 909 Mbps, RX4 664 Mbps

That is about 0.12 ms slower than the "After" ping reported here for the
same code. So the noise between runs is about as large as the gain claimed
here. The data also comes from a single 8 second run, with no repeat count
or variance, and TX4/RX4 are not defined.

Could the commit message describe this as a simplification instead? The
other option is to back the numbers with repeated runs and variance, or
with a cycle level measurement of the xmit path.

> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: Low]
This isn't a bug, but the author address and the sign-off address don't
match:

  Author: Herman Semenoff <germanaizek0@gmail.com>
  Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

checkpatch.pl warns about this From:/Signed-off-by: email address
mismatch. If the patch is applied as is, the recorded author address has
no sign-off. All six patches in the series have the same mismatch.

Could the git author be set to the yandex address, or a Signed-off-by be
added for the gmail address?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218032916.44339-1-GermanAizek%40yandex.ru
