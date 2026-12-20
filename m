Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797727631;
	b=qGvgMw1jNnVTsXdHpmVNXxPTWwy9OPsOR6bmqLXGaqYlOnhqmmz+M8CUAmrrqEkf6Dhl
	 qhIzZ1S+SqgstnFMagZkN7mXfhGMzp3vZcVFyxvyj4Rvt3w7084CT/PPvWkrM+J35T0KH
	 sRBIIpqeUinJjpjevIi53CpSZ1bPLcB3F7F1pmvb5qvNd5wnG3GEa1/09kEpXCRXsloIj
	 RGU7nfmM7grveLnq/QjHZ3ivXhG6+o60zW1DJT2kHVxIWAAvuF1RYT/Chy3KIkuInS7mv
	 d9huGyYtWvRYR0XV1S9TJfeOBHG6BFHji6QYex1RquUugGG0a64Vrjkl+oXxeaFOeqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797727631;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Mn9QvUcAIycBDvAjkqJiqSnI1nHTu/7ZN0v5NdPSK+c=;
	b=Oe2j3L6+jYrGbt7+MnKv4l1i0JG8DhE2nZ49sZaFQMxIYPzn2DJJ3VY8HFtV4xbjuOmQ
	 oOZika12J8qrRWVpzjqtlxn0p2tERIMT8UgQRTf1bgvf7KgGGGwhoipaalMT8qwQhRYhQ
	 fo2HhXLMOIpzfvqgjLsq3qJEHzx/7Ov7zB3Ffxb6NtgFaOww3hUoinAibWBkXk+4mdxx0
	 eu1O7MmncO+wyo8UfXYly1HwiL0zaxGFNk8Vj+2sXb64bDuuyjkHj+3wR5PPf6a3Jokfe
	 cnRsxW2Cz0Y66wahAJ6Yn80Nu1RKqVtd/9DW2r9mGfeblWiD1379rmI+ZpIvr4tlkWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY9GPg2z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699EF606A332;
	Sun, 20 Dec 2026 00:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VY9GPg2z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 871671F000D9;
	Sun, 20 Dec 2026 00:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797727631;
	bh=Mn9QvUcAIycBDvAjkqJiqSnI1nHTu/7ZN0v5NdPSK+c=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VY9GPg2zsdHsM/AzbtbVv+1zsYajjpmgXHlJgKMaAOEQuqDnrKKBcsHaJw3w7QPSr
	 1GB67w/FoOe5yL1eSzQhqkQS3dWLeJ5EWcBu9wpqFXtgvzAIiFUd1Ed81dIw1DV+f3
	 zH22UFAbnYxgdbDsz2KHZhO4TLN/GsBXXK7i3+WnyfQ1ZB0/LNU6QYM5QE3Ff8IDc0
	 3JsQBXuJgyDxzzPQXf+mtUo4bpklQk5qgCX2doi1OCWU7CX46Vr1gCBgmSrqnd8wbr
	 y9CMsO8qKYxSpnfBLy8UHKchET1vdbwpZSKcaVzBPjxrWJLseSza+ATEE9Crx143br
	 BUC4fHWKlHLbg==
Subject: Re: [PATCH net-next 2/6] gve: create and initialize mailbox queues
From: netdev-bot+sashiko@kernel.org
To: hramamurthy@google.com
Cc: netdev@vger.kernel.org, joshwash@google.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ziweixiao@google.com, willemb@google.com, jordanrhee@google.com,
 przemyslaw.kitszel@intel.com, maolson@google.com,
 linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:47:10 +0000
Message-ID: <179772763010.3147.14822429917497923284@kernel.org>
In-Reply-To: <20261217222336.3587200-3-hramamurthy@google.com>
References: <20261217222336.3587200-3-hramamurthy@google.com>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] gve: coherent DMA leak in gve_mbx_teardown() on PCI disconnect
- [Medium] gve: missing BAR0 length validation before mailbox MMIO
  register accesses

--

> diff --git a/drivers/net/ethernet/google/gve/gve_mailbox.c b/drivers/net/ethernet/google/gve/gve_mailbox.c
> --- /dev/null
> +++ b/drivers/net/ethernet/google/gve/gve_mailbox.c
> @@ -0,0 +1,204 @@
> +// SPDX-License-Identifier: GPL-2.0 OR MIT
> +/* Google virtual Ethernet (gve) driver
> + *
> + * Copyright (C) 2026 Google LLC
> + */
> +
> +#include <linux/etherdevice.h>
> +#include <linux/iopoll.h>
> +#include "gve.h"
> +#include "gve_mailbox.h"
> +
> +static void gve_mbx_enable_queue(struct gve_mbx_queue *mbx_q, u32 tail)
> +{
> +	iowrite32(tail, &mbx_q->reg->queue_tail);
> +	iowrite32(0, &mbx_q->reg->queue_head);
> +	iowrite32(lower_32_bits(mbx_q->desc_ring.pa),
> +		  &mbx_q->reg->base_addr_low);
> +	iowrite32(upper_32_bits(mbx_q->desc_ring.pa),
> +		  &mbx_q->reg->base_addr_high);
> +
> +	/* Enabling the queue must be the last write */
> +	iowrite32((mbx_q->ring_size | GVE_MBX_Q_ENABLE_M),
> +		  &mbx_q->reg->queue_len);
> +}
> +
> +static int gve_mbx_alloc_desc_ring(struct gve_mailbox *mailbox,
> +				   struct gve_mbx_queue *mbx_q,
> +				   u32 reg_offset)
> +{
> +	struct gve_dma_mem *desc_ring = &mbx_q->desc_ring;
> +	size_t size;
> +
> +	mbx_q->ring_size = GVE_MBX_RING_SIZE;
> +	mbx_q->reg = mailbox->reg_bar0 + reg_offset;
> +
> +	size = GVE_MBX_RING_SIZE * sizeof(struct gve_mbx_desc);
> +	desc_ring->va = dma_alloc_coherent(&mailbox->pdev->dev, size,
> +					   &desc_ring->pa, GFP_KERNEL);
> +	if (!desc_ring->va)
> +		return -ENOMEM;
> +
> +	desc_ring->size = size;
> +	return 0;
> +}
> +
> +static void gve_mbx_free_desc_ring(struct gve_mailbox *mailbox,
> +				   struct gve_mbx_queue *mbx_q)
> +{
> +	struct gve_dma_mem *desc_ring = &mbx_q->desc_ring;
> +
> +	dma_free_coherent(&mailbox->pdev->dev, desc_ring->size, desc_ring->va,
> +			  desc_ring->pa);
> +	desc_ring->size = 0;
> +	desc_ring->va = NULL;
> +	desc_ring->pa = 0;
> +}
> +
> +static void gve_mbx_free_rings(struct gve_mailbox *mailbox)
> +{
> +	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_rx);
> +	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
> +}
> +
> +static void gve_mbx_reset_queue(struct gve_mbx_queue *mbx_q)
> +{
> +	memset(mbx_q->desc_ring.va, 0, mbx_q->desc_ring.size);
> +	mbx_q->next_to_use = 0;
> +	mbx_q->next_to_clean = 0;
> +	mbx_q->next_to_post = 0;
> +}
> +
> +static int gve_mbx_alloc_rings(struct gve_mailbox *mailbox)
> +{
> +	int err;
> +
> +	err = gve_mbx_alloc_desc_ring(mailbox, &mailbox->mbx_tx,
> +				      GVE_PF_MBX_TX_BASE);
> +	if (err)
> +		return err;
> +
> +	err = gve_mbx_alloc_desc_ring(mailbox, &mailbox->mbx_rx,
> +				      GVE_PF_MBX_RX_BASE);
> +	if (err)
> +		goto free_mbx_tx_desc_ring;
> +
> +	return 0;
> +
> +free_mbx_tx_desc_ring:
> +	gve_mbx_free_desc_ring(mailbox, &mailbox->mbx_tx);
> +	return err;
> +}
> +
> +static bool gve_pf_reset_done(u32 status)
> +{
> +	return status != U32_MAX && (status & GVE_PF_MBX_RESET_COMPLETE);
> +}
> +
> +/* HW reset of the entire device, which also stops the mailbox queues. */
> +static int gve_pf_reset(struct pci_dev *pdev, void __iomem *reg_bar0)
> +{
> +	void __iomem *status_reg = reg_bar0 + GVE_PF_MBX_RESET_STATUS;
> +	void __iomem *reset_reg = reg_bar0 + GVE_PF_MBX_RESET_CTRL;
> +	u32 status;
> +	int err;
> +
> +	iowrite32(ioread32(reset_reg) | GVE_PF_MBX_RESET_TRIGGER, reset_reg);

[Severity: Medium]
gve_probe() maps BAR0 with pci_iomap(pdev, GVE_REGISTER_BAR, 0), which
only ioremaps pci_resource_len() bytes. The legacy struct gve_registers
sits at offset 0, but the mailbox registers range from
GVE_PF_MBX_RX_BASE (0x08400000) up to GVE_PF_MBX_RESET_CTRL
(0x0840700C). BAR0 has to be at least 0x08407010 bytes long.

Nothing in gve_probe() or gve_mbx_init() checks that. A device (or a
misbehaving hypervisor) could advertise a smaller BAR0. In that case
several accesses land past the end of the mapping:
the read-modify-write of GVE_PF_MBX_RESET_CTRL here, the poll on
GVE_PF_MBX_RESET_STATUS, and the queue register writes in
gve_mbx_enable_queue(). They either oops or scribble over whatever
else happens to be mapped there.

This is unreachable today since gve_check_mailbox_mode() returns false,
but it goes live once that helper keys off the new device ID. Could
gve_mbx_init() verify that pci_resource_len(pdev, GVE_REGISTER_BAR)
covers GVE_PF_MBX_RESET_CTRL + sizeof(u32) and fail the probe
otherwise? libie's __libie_pci_map_mmio_region() does a similar check
before touching its control queue registers.

> +
> +	err = readx_poll_timeout(ioread32, status_reg, status,
> +				 gve_pf_reset_done(status),
> +				 GVE_MBX_RESET_POLL_US,
> +				 GVE_MBX_RESET_TIMEOUT_US);
> +	if (err)
> +		dev_warn(&pdev->dev, "Device reset timeout!\n");
> +
> +	return err;
> +}
> +
> +/**
> + * gve_mbx_stop - stop the mailbox and reset the device
> + * @mailbox: mailbox to stop
> + *
> + * Resets the device so that it no longer accesses the rings. Safe to call
> + * on an already stopped mailbox.
> + *
> + * Return: 0, or the error from the device reset.
> + */
> +int gve_mbx_stop(struct gve_mailbox *mailbox)
> +{
> +	return gve_pf_reset(mailbox->pdev, mailbox->reg_bar0);
> +}
> +
> +/**
> + * gve_mbx_start - bring the mailbox up after gve_mbx_stop()
> + * @mailbox: mailbox to start
> + *
> + * Re-initializes the existing rings and enables the queues. Must only
> + * be called on a stopped mailbox.
> + *
> + * Return: 0.
> + */
> +int gve_mbx_start(struct gve_mailbox *mailbox)
> +{
> +	gve_mbx_reset_queue(&mailbox->mbx_tx);
> +	gve_mbx_reset_queue(&mailbox->mbx_rx);
> +
> +	gve_mbx_enable_queue(&mailbox->mbx_tx, 0);
> +	return 0;
> +}
> +
> +/**
> + * gve_mbx_init - initialize a mailbox in caller-provided zeroed memory
> + * @mailbox: zeroed mailbox memory
> + * @pdev: PCI device the mailbox belongs to
> + * @reg_bar0: mapped register BAR of @pdev
> + *
> + * Allocates the descriptor rings for the lifetime of the mailbox, resets
> + * the device and brings the mailbox up.
> + *
> + * Return: 0 on success, negative errno on failure.
> + */
> +int gve_mbx_init(struct gve_mailbox *mailbox, struct pci_dev *pdev,
> +		 void __iomem *reg_bar0)
> +{
> +	int err;
> +
> +	mailbox->pdev = pdev;
> +	mailbox->reg_bar0 = reg_bar0;
> +
> +	err = gve_mbx_alloc_rings(mailbox);
> +	if (err) {
> +		dev_err(&pdev->dev, "Failed to alloc mailbox queues\n");
> +		return err;
> +	}
> +
> +	/* The device must be reset before the mailbox is started */
> +	err = gve_pf_reset(pdev, reg_bar0);
> +	if (err)
> +		goto free_rings;
> +
> +	err = gve_mbx_start(mailbox);
> +	if (err)
> +		goto free_rings;
> +
> +	return 0;
> +
> +free_rings:
> +	gve_mbx_free_rings(mailbox);
> +	return err;
> +}
> +
> +/**
> + * gve_mbx_teardown - stop the mailbox and free ring memory
> + * @mailbox: mailbox to tear down
> + *
> + * The caller frees the gve_mailbox memory. Must be called once per
> + * successful gve_mbx_init().
> + */
> +void gve_mbx_teardown(struct gve_mailbox *mailbox)
> +{
> +	if (WARN_ON(gve_mbx_stop(mailbox)))
> +		return;
> +
> +	gve_mbx_free_rings(mailbox);
> +}

[Severity: Medium]
If the device has been surprise-removed or the link is down when we get
here, every MMIO read returns all-ones. gve_pf_reset_done() treats
U32_MAX as not done, so gve_pf_reset() sits in readx_poll_timeout() for
the full GVE_MBX_RESET_TIMEOUT_US (10 seconds) and returns -ETIMEDOUT.
gve_mbx_teardown() then hits the WARN_ON() and returns without calling
gve_mbx_free_rings().

Both callers, gve_remove() and the abort_with_mailbox unwind in
gve_probe(), go straight on to kfree(mailbox). That loses the va/pa of
the mbx_tx and mbx_rx coherent rings for good, and the device is
unbound with DMA allocations still attached to it. CONFIG_DMA_API_DEBUG
will complain about pending allocations on unbind.

Leaking on a live device that failed to reset makes sense to avoid DMA
use-after-free, but a device that is no longer present cannot DMA into
the rings. Would it make sense to check pci_device_is_present() when
gve_mbx_stop() fails and free the rings in that case? Checking it up
front in gve_pf_reset() would also avoid the WARN splat and the 10
second stall on an ordinary hot-unplug.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217222336.3587200-1-hramamurthy%40google.com
