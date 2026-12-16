Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431827;
	b=nVWzN88yBl4LbsSiVO/fweVR2kYWvYd8pPlDqj1WPZiA8I032+XZeJzoMqs/rHMP102n
	 RclxA2Zcg8F9feDFGhaiu6w2hGOorphmzmVVoR9HX9ijsRfLasVZbNqSi883s+PaS15HP
	 PMrkQ7Dz8gF7C/QiVT+2egw4tAEjl/7fnLZcOgA29Wq0IApdXjWvijc0H+Qm2SPzdkkCd
	 NKQ1kyBsOuWd8tMXhCF0Lps7vCyeIFSCfTrFOkgnrwuEYq6NZ2Ek92J/cU3W/wX8d76Xx
	 Gh5Dzt1XaskIjK1ZwMC/+UF/o37krOjBhPu0zFQBfjPAcv+GtafyACFBZ6rrDWnCiPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9QaaPxxRh4Or3t8F5JyZuX6EW8szFnbS+KdHNQCG/WY=;
	b=fumZFnDwTU4SrSZJgKjCPLYSmx+DI93oiP29To9G+uu6HaLznRQpOiQ9WwE50jJ6WxRd
	 GFpDngu3vOOfd5pUH7ySVe4ZyPbZHVmKw3TOe03vb+KUCenEQm+VohA3xu58dVZMloTSf
	 OMRmqudznnZ1KCCUZ3SRwvJNZG8CPXmY2aUvZnifDnqvAUxXuAOoA/AKsxVvV3ZWTpyiS
	 6MzVUxROwjubUkXT8LIt1F55Esb/Wkh+G64VhaxCEmXD4seP+8CrJ/rLs4oMmd9hmYOal
	 4ARvzuiAHd3MRt1wir0zGThIe14Umks8UafoBQZoO6OB+DPCWvCmr2zLlQQt0JQW0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=iaDOIoG9;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336BA606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336BA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=iaDOIoG9
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 0E566240101
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:37:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1797431824;
	bh=9QaaPxxRh4Or3t8F5JyZuX6EW8szFnbS+KdHNQCG/WY=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=iaDOIoG98rthluORNFOWcSVB613xkyUMH2KH+2Hx32Hrb07OE/LB/vBJBfYbpWxek
	 lhQBw4lrwiayxN9PPuW1rTxhIxBNmBXD3RBsM9ay9CXrXzHVvGHf2bVOeIbwja6UBN
	 BPQtxKjReWuQhEwG+FBYf89t8etkohMwZCWnDHKF3MtF/VyluJlfxkGp2OY0RU5T0Y
	 O6gN0nT2bFa4sAAsiVd+kXmV8KLhcup0h+RmJxyYbRorbZY+8kHmFKGU4ohovK7ZEg
	 HPCyLmPmUHiKrfXQ1OqOu/npIHmaAHb9PSIpELuUjeyFN5v8VX5R58Gg+M6BtJRNmw
	 FuRvg69aDmAQA==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jqGhZ5jfhz9rxM;
	Wed, 16 Dec 2026 15:37:02 +0100 (CET)
From: Joscha Loos <j.loos@posteo.net>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Paul Cercueil <paul@crapouillou.net>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Joscha Loos <j.loos@posteo.net>
Subject: [PATCH v2] iio: buffer-dma: reset next_dequeue when buffer is enabled
Date: Wed, 16 Dec 2026 14:37:03 +0000
Message-ID: <20261216143620.2048119-1-j.loos@posteo.net>
In-Reply-To: <ayKEBPAfe88btQHq@ashevche-desk.local>
References: <ayKEBPAfe88btQHq@ashevche-desk.local>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Reading an odd number of times from a DMA buffer can lead to a
desynchronization between which buffer is submitted and which is
marked as next dequeue.

When the buffer is created or reconfigured,
`iio_dma_buffer_request_update()` appends each block to
`queue->incoming` starting from block 0.
Later when the buffer is disabled and re-enabled,
`iio_dma_buffer_enable()` submits block 0 first, regardless of which
block was read last. The value in `queue->fileio.next_dequeue`,
however, is not reset and therefore depends on which buffer
was read last.

As a result, if userspace disables the buffer while `next_dequeue` is on
any block other than the first, userspace reads stale data for one
block-read after the next enable.

The fix resets the `next_dequeue` to 0 before the buffer block is
submitted.

Fixes: ee9ec4904695 ("iio: buffer-dma: Get rid of outgoing queue")
Signed-off-by: Joscha Loos <j.loos@posteo.net>

---

> So, do I understand correctly that this is the limitation of the certain
> DMA engine?

No, as far as I understand this is a core IIO DMA buffer issue,
independent of the hardware underneath.

Changes in v2:
- Reworded my explanation to hopefully make the problem clearer.
- Moved the reproduction notes below the --- marker.

Reproduce:
 1. Open an IIO buffer, call refill() an odd number of times
    (e.g. 5), then close the buffer without an even-numbered refill.
 2. Recreate the IIO buffer. This reinitializes the DMA controller,
    which starts writing to block 0 again, but queue->fileio.next_dequeue
    is still 1 from the previous session.
 3. Read from the buffer: fileio returns block 1 first, which the DMA
    controller has not yet written for this session -- buffers are
    effectively swapped.
---
 drivers/iio/buffer/industrialio-buffer-dma.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/iio/buffer/industrialio-buffer-dma.c b/drivers/iio/buffer/industrialio-buffer-dma.c
index 1daac23087a7..d634251268bd 100644
--- a/drivers/iio/buffer/industrialio-buffer-dma.c
+++ b/drivers/iio/buffer/industrialio-buffer-dma.c
@@ -486,6 +486,14 @@ int iio_dma_buffer_enable(struct iio_buffer *buffer, struct iio_dev *indio_dev)
 
 	guard(mutex)(&queue->lock);
 	queue->active = true;
+
+	/*
+	 * The DMA controller always (re-)starts writing into the first
+	 * block, so make sure fileio starts reading from there as well,
+	 * even if it was left pointing elsewhere by a previous session.
+	 */
+	queue->fileio.next_dequeue = 0;
+
 	list_for_each_entry_safe(block, _block, &queue->incoming, head) {
 		list_del(&block->head);
 		iio_dma_buffer_submit_block(queue, block);
-- 
2.54.0

