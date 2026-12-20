Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727633;
	b=GstzyAUyiEOPID5DAkNWnsw3Fh3mFJLBXUiyVxw2bViuwRR6RbBI27CaKCpkd0OHMuZp
	 wiVMxNQvANJMlLGq78vPW3HezVaRoY0VYqTXNZEouvO880JzUmK4KJ8iv0S3Di9HYbYU7
	 Z7dRdGS58GNXD3Sj1dgKlf4UR82zGghmbbnTUTrt+6K9WA1cZMrOJiW7zNhCeV7/croNF
	 /NL4eNb2oMo0p6O0mYsOXSaYVY/gH01+cvDKZAw8FBoaRkjqCx7Y2K7HI5K6AuXWW5yWd
	 sXHjgUwAw668cg3Zla6ISXMiSXae8TGhuZ6byln1Otqoba9EykwgYwbNbD+fPaLrGrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727633;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Hj6nWKkOxzjSE5+yyd6DlG0njfnRoTQ6krpKWtFTZEk=;
	b=DF+Bo0NjHJmK4vU177eBWInANO3XVf8lmTPmzwAwDkdEfVBreUAXNZ2Hjnm98tyTQl+T
	 jMfH76fHyUtHEYZpD/T5nwyRZmzL0UQiTZWONtN0D1uJY+sphChqzJXPrz1qaO4FjBb1b
	 SFStwVm9/IDnJ43kaH9Zv3vShoNnrAup5bDAg9plSTVBcU3B57X6aSLjqrG0ULA7SuU2T
	 Q+dnmJH3SwdixpTLV7NhNonbTO0UEQNXYxCiLhawp1n90JHXZ9FYR8Er/OA8ExD0wgSRp
	 SRE6mcGHclUif+wMYOXit5P3//lB3wQYF56wzWYH+KBpfiX4MPkJYhZZbZyBEFmrBkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQ07Xe7A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063B1606A680;
	Sun, 20 Dec 2026 00:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TQ07Xe7A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D559C1F000DC;
	Sun, 20 Dec 2026 00:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727632;
	bh=Hj6nWKkOxzjSE5+yyd6DlG0njfnRoTQ6krpKWtFTZEk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TQ07Xe7A/3XBZqPR2uQd/HqOG9p0NP9A58LNf/4t2aV/2ms/OWob61BcvtpdipXK5
	 egF39mKY5LWyv0d56o/sbbWTYoP1/j8c8N2ckehQEcFDD5tedHg/FeVEPV7MJHHuAH
	 0z5unaDlGRl3UaUGAJk8PDf2e540lTiiocyKwYsWooT4TYQIMut2vc9hH37gS3m7BE
	 I1PXk+7yPAPYJ4havJrFijzCxPIrQlMrfZhiIqpTfH+gCGOd5SfcddqrsfyIyi0/Gz
	 fCUH9bjVVTn/IpCoqVZhKrVGQeKn2JBNCFzDK2TnppSBaXlvH69rNF6hAEXqd2CShN
	 XVyaDuqxjt6Ww==
Subject:
 Re: [PATCH net-next 3/6] gve: allocate mailbox receive buffers and post them
From: netdev-bot+sashiko@kernel.org
To: hramamurthy@google.com
Cc: netdev@vger.kernel.org, joshwash@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ziweixiao@google.com, willemb@google.com, jordanrhee@google.com,
 przemyslaw.kitszel@intel.com, maolson@google.com,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:47:11 +0000
Message-ID: <179772763144.3147.17230321184244685439@kernel.org>
In-Reply-To: <20261217222336.3587200-4-hramamurthy@google.com>
References: <20261217222336.3587200-4-hramamurthy@google.com>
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

- [Medium] gve: gve_mbx_teardown() leaks rx_bufs and buf_pool when
  gve_mbx_stop() fails
- [Low] Out-of-date kernel-doc for gve_mbx_init() in
  drivers/net/ethernet/google/gve/gve_mailbox.c.

--

gve: allocate mailbox receive buffers and post them

This commit creates a DMA pool that lives as long as the mailbox. It
allocates 4k receive buffers from that pool once in gve_mbx_init(), and
gve_mbx_start() posts them to the mailbox RX queue.

> diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
> index 1f153f732f327..bb95e11810ebd 100644
> --- a/drivers/net/ethernet/google/gve/gve_mailbox.c
> +++ b/drivers/net/ethernet/google/gve/gve_mailbox.c

[ ... ]

> @@ -166,10 +260,16 @@ int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
>  	mailbox->pdev = pdev;
>  	mailbox->reg_bar0 = reg_bar0;
>  
> +	mailbox->buf_pool = dma_pool_create("gve_mbx", &pdev->dev,
> +					    GVE_MBX_BUF_SIZE, GVE_MBX_BUF_SIZE,
> +					    0);
> +	if (!mailbox->buf_pool)
> +		return -ENOMEM;
> +
>  	err = gve_mbx_alloc_rings(mailbox);

[Severity: Medium]
When gve_mbx_stop() fails, gve_mbx_teardown() takes the WARN_ON()
early return before it reaches gve_mbx_free_rings() and the new
dma_pool_destroy(mailbox->buf_pool). Both callers, gve_remove() and the
abort_with_mailbox unwind in gve_probe(), then kfree(mailbox). After
that the pointers to mailbox->rx_bufs and mailbox->buf_pool are gone.

Leaking the DMA memory itself looks intentional, since the device
failed to reset and may still write into the buffers. Two other things
leak with it, though:

- mailbox->rx_bufs is a kcalloc() array of struct gve_dma_mem that
  only the CPU touches.

- Skipping dma_pool_destroy() leaves the gve_mbx pool linked on
  pdev->dev.dma_pools, with the pools sysfs attribute still present
  after unbind or a failed probe.

Each later bind and unbind of the same device that hits this path adds
another stale gve_mbx entry. The pools attribute is never removed,
because pdev->dev.dma_pools never becomes empty again.

This path is not hard to hit. gve_pf_reset_done() rejects a status of
U32_MAX, so surprise removal or a hung device makes gve_pf_reset(),
and therefore gve_mbx_stop(), return -ETIMEDOUT.

dma_pool_destroy() already copes with outstanding allocations. When
pool->nr_active is non-zero, it unlinks the pool from the device and
logs a busy error. It then skips dma_free_coherent() on the pages and
frees only the host-side metadata. So the device-visible memory stays
allocated either way.

Could the failure path still kfree() the rx_bufs array and call
dma_pool_destroy() on buf_pool, without calling dma_pool_free() on the
individual buffers?

This is still the case at the end of the series. destroy_workqueue()
is moved above the early return, but the rx_bufs and tx_bufs arrays
and buf_pool are still skipped.

[Severity: Low]
This isn't a bug, but the kernel-doc above gve_mbx_init() wasn't updated
here and still says:

 * Allocates the descriptor rings for the lifetime of the mailbox, resets
 * the device and brings the mailbox up.

With this patch, gve_mbx_init() also creates the DMA pool. Through
gve_mbx_alloc_rings()->gve_mbx_alloc_bufs() it also allocates the RX
buffers, and both last as long as the mailbox.

Could the kernel-doc mention the buffer pool and RX buffers, as the commit
message does?

The comment is still the same at the end of the series, where
gve_mbx_init() also allocates the TX buffers and a workqueue.

The "Re-initializes the existing rings" wording for gve_mbx_start()
already seems to cover re-posting the RX buffers.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217222336.3587200-1-hramamurthy%40google.com
