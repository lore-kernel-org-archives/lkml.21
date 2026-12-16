Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412732;
	b=1PVgR8emovKP4cegHPTyqEFn+LrHtNuwSFxUaGBFGqVSfuXjU7KeWM0PO9AtqgBNXx67
	 9g/6QDclLT2uETPk+yjGAnXBXCwUiuHX+2ZbXgopzPZw4r7kngoQY4B7m7EMVUidHmp33
	 +iWiPlbS+g8YxKnSucnqjczvIbRgViDgWbFSbX1eDd3Mo5z8GNDkspRlEIRSlxSyaA+UQ
	 eOA8avcBoRIOQ9ytAqGBB87SEjrBdSeO3O6ilimGOrAKuSlXw2C/mP6hILciy4ovNC/Pk
	 XSxL9PD5Mlk1a4Gf53IMfLLZemJBBHz3Ieu5FTu6Z1uAkHgsPlBoxe1Safq9tg2Zqjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=sYQaism1A0TaYdDEstsid5jkoyso+6UmNIR70pvWVTA=;
	b=YYpZEX32cXwKPEG70G5gF1TlT4O80k0LEi9a2zy+uNUjbvh2OBvSYT0PjBebWQmFWAuD
	 TmG5n/SSsqAoHCW4qBi6poSXC1RYFbUdRbU7OvWz+XtaEiq6MtDt/ja/GTJUAHQsrUWxt
	 tdKmoGqmXJhltfCsbLHW7V2lZwOS2eGgGGIzF6i+HSdSMtiXqz7hJLl0CtrqI7ohIyxJs
	 lGKmwzvVDXigOMnnK8Wb4l59jH9ruWulcPfL5ZcK7leCgxb3Szwmt88RfOX9Zs0i++GV5
	 XfLuJgOhtHVyLgHSxkoVgXnTDYeHovTdwAhYAjEbbv6+zDrrTAH2b6wcSzqgFfsky4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.net;
	spf=pass smtp.mailfrom=posteo.net;
	dkim=pass header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=dGKkiD8R;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA17606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFA17606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.net header.i=@posteo.net header.a=rsa-sha256 header.s=1984.8680eb header.b=dGKkiD8R
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 6D39F240103
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:18:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.net;
	s=1984.8680eb; t=1797412723;
	bh=sYQaism1A0TaYdDEstsid5jkoyso+6UmNIR70pvWVTA=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=dGKkiD8RZ62JqtGJMEOFTt3J5L1IfMAlJTfpKnzVCUcoR/Xz0tUsNQ9A9OSKxj27u
	 h33K2fER40tdAMuGua0Tes56LvulBCWHnyCx6DqnBSZIqJOTRuTKUQGV3XevwJlzdl
	 OuVJx4hj8S1k90SzGvf+pccoR1dzuD8SGIdQ9R2dWyCGDjjBWXfv+3lAe2CVFVEEgW
	 0l5gFyvXwbK1g941Aqdp96z8gwngKpilIazkaOzOLGT0JciLOuWUQsrxO5u8o4a83m
	 xBDtItpFhazsWQWmuAMKwidn0oLPe8QGhdtm2oZ95bOFA4pkdoS5UySd+QatB9U4xM
	 oqUWxFTfybuiw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jq7dG3wZTz6txs;
	Wed, 16 Dec 2026 10:18:42 +0100 (CET)
From: Joscha Loos <j.loos@posteo.net>
To: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joscha Loos <j.loos@posteo.net>
Subject: [PATCH] iio: buffer-dma: reset next_dequeue when buffer is enabled
Date: Wed, 16 Dec 2026 09:18:43 +0000
Message-ID: <20261216091838.1713731-1-j.loos@posteo.net>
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

When a DMA buffer is enabled, queue->fileio.next_dequeue indicates
which of the fileio blocks will be read next. The DMA controller on
the other side (e.g. an FPGA DMAC), however, always (re-)starts
writing into the first allocated block whenever it is reinitialized.

If userspace has previously done an odd number of refill() calls on
the buffer, queue->fileio.next_dequeue is left pointing at the second
block. If the IIO buffer is then destroyed and recreated -- which
reinitializes the DMA controller but not queue->fileio, since the
queue itself persists -- fileio ends up reading starting from the
second block while the DMA controller starts writing into the first
one. Userspace then reads stale/incorrect samples with no indication
anything went wrong.

Reproduce:
 1. Open an IIO buffer, call refill() an odd number of times
    (e.g. 5), then close the buffer without an even-numbered refill.
 2. Recreate the IIO buffer. This reinitializes the DMA controller,
    which starts writing to block 0 again, but queue->fileio.next_dequeue
    is still 1 from the previous session.
 3. Read from the buffer: fileio returns block 1 first, which the DMA
    controller has not yet written for this session -- buffers are
    effectively swapped.

Fix this by resetting queue->fileio.next_dequeue to 0 in
iio_dma_buffer_enable(), matching the DMA controller's own behavior
of always starting at the first block.

Fixes: ee9ec4904695 ("iio: buffer-dma: Get rid of outgoing queue")
Signed-off-by: Joscha Loos <j.loos@posteo.net>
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

