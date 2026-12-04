Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377856;
	b=edZx6jo7e/TfV7DAcKUoOpFOqo8WIk+lkO1UD1+eu25kJYKu4GFokhNJx4KpxHOtd8b2
	 Yq9yLM1aTsvXOkmvXvVYBYUvNuFG0WKeCqilpu2bGEp4hD/yNx/rmC+w+ueTWRs6UDPuR
	 Qbmx6NgvIsJLGbABVIwU3X4cV91k66WETrgD2HmsMSJs2K2pBDRM5k8Nufad8KCOpiKwT
	 i9U83ruc35DDjkr7Se0GeatggVP3W7V2AfhCdNqBwxuTeb6or8QRtk/Y7PBtGCb90qhOQ
	 aR+HJLpzbwus8gsMfrwGTqlA3OZ4/csSBsJz8RuzD3bSrnx2V5YGWPFQXQ8KdIwSdoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=;
	b=PsgAcOrkFyzhsAv3gcRyDCGAoeSUoXocbMpcQxj8liZNLJWnmu1U5tnU4aYZj0WPbIIY
	 hLfh1L2QTLEUnUAMvb7Mu5d1fd7aJwfZoBHIGaWD7uUjMeAeDq0ZEXDV0EpmA8UBRaK1O
	 zISxjMy/vtZcZkY9XWxzwtA7KxGVZOU84hH9eV9SJxJisH7XmOCJfJgK2BzzcftR2inTG
	 jwqJfwMxa+WXP1mE9kBBXFMOvQM+NRayoYI2ccPGp+tdFsNVdXfI61nodlRO8tXYuFzYN
	 vpjwSl8w2UYY4z8WJfppyvsD4vJKDMcGNkWf0YYcbFD/le0nDa17bSG64yQn3E1DsBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5h42lhU;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D3F2606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D3F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t5h42lhU
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4b8587b395aso487311fac.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377855; x=1796982655; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=;
        b=t5h42lhUhBMTKu6Sr0IjWUDMeoOn0PV9D2JVMb+1txJy8YAJhPX1zUDa4VQb+VnEht
         nFdaVUAf2N22TdMTJQlnAP4H/LO+6xkV4us987SKl1UYlRL+9dy3RkBZRcDPdKg0TXfn
         dVdQr81m5Jc8AFPsMSm920d+a5f+G5HRjpJJIdCphoXh5f2VYGhRAaho0DsnQPpo1ypO
         u6/wdC+NNqQmkYoiuno4LZQomqagQI52xew+qAxLtQD3P39L54YsuJuUBffJOlgfuuet
         CfTjUzJas9P3N12Xk8IcWySG7Xgs6FcC6Qgjg6tYf/P1J9kqo0kH/HH2tuqPBnRP5YLH
         /quw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377855; x=1796982655;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M/jL3JvixvPI5lTBQ+1Ft7OuUVXXPOAPmlLhcALw0wo=;
        b=gAievvkdCwqjrnw+voX9kRMaDXro04gziTWskVaaoOBiT/CG4S/FuVo0KhbjYZkJ00
         YXkMQ9hZGMaUlZ8w0BTQuDFGVN9YBetZNFTxZMNcPFnEyTp9OcUZIeXwTBktfp3cfefb
         nqS6HCaZD0EorQjBmGvmNmErDZzR3yIWHuDMDLYAF5+XiztfHmHo0NQro1u5qM/IFTx9
         dz4VNvifsF8qxF48onjOc20U56sTFAmWUVKeDxwGEKPaIFGAJaHg7OEzgI84KTSlLi2A
         Tr0OWTQu0X3e/SfR00lSKTEOzj1pZwlCUkUJsvgWlk192/EEmWpvU6Gd6HfIxIEZsUIf
         he7w==
X-Gm-Message-State: APuU4Z/P+39ouuTd9v1aQgL370muVlhyu6NzK6Y6zvyfv1NcIoVZkvys
	vdrZ/nM2Q3n2DOqr8DzLkDIvxGDLUquJ9O01CfxvmJxB0K0XMeeuBu/T
X-Gm-Gg: AZFdTZcwFmOOnmgddZCX9UiIF+qHg89SQsCxJo21xb4185bhwgRzVKJj9Fzbu5p+m6F
	02Tgsa4zQrpQkSJykELdu/dLQlssAoikq5YdiXMtCroo/Svcy27jtjOMaBrRxoTd7To/ZStIErr
	uDVLFYo65J/PQfCVqeJ0+9ZWXA+V9Q88X0nTq15JtFOZbaZjG4OJnwupP0Q2nuU5YdUHzyL76hw
	lmabUervx0cFVmV7MQiDtDyxSc/RrELNJG43r6wxl/PZsVRi5k+tKHQ5IcMqHJU0phq2/kwJ1l0
	gGCNHw7pFZFftS/l4hyj2gPa5cM3LdeQtvevr0AoS1t4WkW5kjXpa6uDmjwATpiLyktwgROLhU8
	+/wG/BIc+9fv+srqdwlJ3eXpQvnY2KrI/qVdruHKKx75G/Kw5WgrHN9AusUSBx25vzql8NiBkUq
	sbRx0rQp5CcHySBYEMDoWg4cjEjqCSHzOSPrB0Zbu5X1C0hv+a9c91W1E8JII5HrSV8uZzGSiXw
	rPzBFiINuIzX75hJjPG+QGCuODCgPD+D9TaK6n0LuuEu2mNZ8+ZyGKfERqQAQsECsclUNdGpBnG
	BoYzJ1eixTqQuK8Z9myBWV0s/ml68G4ESjA6q53LOQnTlCPaKMA7UBZDpe88tcuHEyXs8EzA+Gr
	iE8GeJycMbtsan+lhjTJp0AF5ktWFDBh3GGLpnmTZa22woOgdG/IA+9YoNIkYA3u2mNzn+e6VQq
	hYDEx+ylHIyeXWfm7mZAWK7A8v4b7/ceacclR29DxHxCJCOeR6gqzY0e0=
X-Received: by 2002:a05:6870:2e05:b0:4a7:4324:1814 with SMTP id 586e51a60fabf-4e3d85a14d6mr1014273fac.59.1796377855262;
        Fri, 04 Dec 2026 01:50:55 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c2005e86sm1010293fac.17.2026.12.04.01.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:50:54 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:50:31 -0700
Subject: [PATCH v2] serial: 8250: prevent DMA callbacks from restarting a
 closing port
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-serial-8250-dma-shutdown-v1-v2-1-ebc7ee4852f1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WPz26EIBDGX8VwLiKiZrOnfY/GA+As0FW0MFo3G
 9+9sCa9N5k5fPPnm9+8SITgIJJr8SIBNhfd7JOoPwqirfQGqBuSJnVVd7yqOY2rmhzSvCZHeqn
 big6TpNGuOMw/nm6ctkKoZuiae9MqkoyWAHe3v4989qdOLl+gMTvnCSUjUBWk1zaXEJ8sJfWwY
 25bF3EOzzfkxrPNv3hScCoGoUFchO54czOTdGOp54n0xwkU4HtNz+NJeQJhALgWFnGJV8aMw/I
 BwcNYzsGwZVUs6omNzq87Oxt5hpkA5mEzf5lk8fdHfxy/VS+lgm4BAAA=
X-Change-ID: 20261021-submit-serial-8250-dma-shutdown-v1-533b4d64f45b
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Disabling UART interrupts does not prevent a DMA completion callback from
running. A TX callback can submit more data or enable THRI after shutdown
has cleared IER. An RX callback can also submit a new receive if data is
still present. A callback already running when terminate_sync() starts
can therefore restart the channel whose buffers are about to be freed.

Mark DMA as shutting down under the port lock when disabling interrupts.
Check that state under the same lock in the completion callbacks and
submission paths, so callbacks either finish before the shutdown boundary
or leave the channel stopped. The DMA provider's synchronization still
has to drain callbacks before release_dma() frees their resources.

Apply the same boundary to OMAP, which has its own shutdown and DMA
callbacks but shares the channel-request and release helpers. Check it
in MediaTek's receive callback after taking the port lock as well: its
earlier private shutdown check cannot serialize a callback that has
already passed that check. Reset the state after requesting channels
on the next open. Leave the Broadcom integrated DMA path, which manages
its own shutdown state, unchanged.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261021-submit-serial-8250-dma-shutdown-v1-v1-1-3d3ce383c614@gmail.com
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_dma.c  | 17 ++++++++++++++---
 drivers/tty/serial/8250/8250_mtk.c  |  3 +++
 drivers/tty/serial/8250/8250_omap.c | 15 ++++++++++++---
 drivers/tty/serial/8250/8250_port.c |  2 ++
 5 files changed, 33 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..457732e941af 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -51,6 +51,8 @@ struct uart_8250_dma {
 	unsigned char		tx_running;
 	unsigned char		tx_err;
 	unsigned char		rx_running;
+	/* Protected by the UART port lock. */
+	bool			shutting_down;
 };
 
 struct old_serial_port {
diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..5f52ed5c14c3 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -19,11 +19,13 @@ static void __dma_tx_complete(void *param)
 	unsigned long	flags;
 	int		ret;
 
+	uart_port_lock_irqsave(&p->port, &flags);
+	if (dma->shutting_down)
+		goto out;
+
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	uart_port_lock_irqsave(&p->port, &flags);
-
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -35,6 +37,7 @@ static void __dma_tx_complete(void *param)
 	if (ret || !dma->tx_running)
 		serial8250_set_THRI(p);
 
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
@@ -71,6 +74,8 @@ static void dma_rx_complete(void *param)
 	unsigned long flags;
 
 	uart_port_lock_irqsave(&p->port, &flags);
+	if (dma->shutting_down)
+		goto out;
 	if (dma->rx_running)
 		__dma_rx_complete(p);
 
@@ -80,6 +85,7 @@ static void dma_rx_complete(void *param)
 	 */
 	if (!dma->rx_running && (serial_lsr_in(p) & UART_LSR_DR))
 		p->dma->rx_dma(p);
+out:
 	uart_port_unlock_irqrestore(&p->port, flags);
 }
 
@@ -94,6 +100,9 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	int i;
 	int ret;
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (dma->tx_running) {
 		if (up->x_char) {
 			dmaengine_pause(dma->txchan);
@@ -185,7 +194,7 @@ int serial8250_rx_dma(struct uart_8250_port *p)
 	struct uart_8250_dma		*dma = p->dma;
 	struct dma_async_tx_descriptor	*desc;
 
-	if (dma->rx_running)
+	if (dma->shutting_down || dma->rx_running)
 		return 0;
 
 	serial8250_do_prepare_rx_dma(p);
@@ -308,6 +317,8 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
+	scoped_guard(uart_port_lock_irqsave, &p->port)
+		dma->shutting_down = false;
 	dev_dbg_ratelimited(p->port.dev, "got both dma channels\n");
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 4e16cfb05a85..cb0b4598ad07 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -106,6 +106,8 @@ static void mtk8250_dma_rx_complete(void *param)
 		return;
 
 	uart_port_lock_irqsave(&up->port, &flags);
+	if (dma->shutting_down)
+		goto out;
 
 	dmaengine_tx_status(dma->rxchan, dma->rx_cookie, &state);
 	total = dma->rx_size - state.residue;
@@ -131,6 +133,7 @@ static void mtk8250_dma_rx_complete(void *param)
 
 	mtk8250_rx_dma(up);
 
+out:
 	uart_port_unlock_irqrestore(&up->port, flags);
 }
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index ed0b8f125332..665f1f692f83 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -780,6 +780,8 @@ static void omap_8250_shutdown(struct uart_port *port)
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
+		if (up->dma)
+			up->dma->shutting_down = true;
 		up->ier = 0;
 		serial_out(up, UART_IER, 0);
 	}
@@ -963,6 +965,8 @@ static void __dma_rx_complete(void *param)
 
 	/* Synchronize UART_IER access against the console. */
 	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
 
 	/*
 	 * If the tx status is not DMA_COMPLETE, then this is a delayed
@@ -1019,6 +1023,9 @@ static int omap_8250_rx_dma(struct uart_8250_port *p)
 	/* Port locked to synchronize UART_IER access against the console. */
 	lockdep_assert_held_once(&p->port.lock);
 
+	if (dma->shutting_down)
+		return 0;
+
 	if (priv->rx_dma_broken)
 		return -EINVAL;
 
@@ -1080,11 +1087,13 @@ static void omap_8250_dma_tx_complete(void *param)
 	bool			en_thri = false;
 	struct omap8250_priv	*priv = p->port.private_data;
 
+	guard(uart_port_lock_irqsave)(&p->port);
+	if (dma->shutting_down)
+		return;
+
 	dma_sync_single_for_cpu(dmaengine_get_dma_device(dma->txchan), dma->tx_addr,
 				UART_XMIT_SIZE, DMA_TO_DEVICE);
 
-	guard(uart_port_lock_irqsave)(&p->port);
-
 	dma->tx_running = 0;
 
 	uart_xmit_advance(&p->port, dma->tx_size);
@@ -1123,7 +1132,7 @@ static int omap_8250_tx_dma(struct uart_8250_port *p)
 	int skip_byte = -1;
 	int ret;
 
-	if (dma->tx_running)
+	if (dma->shutting_down || dma->tx_running)
 		return 0;
 	if (uart_tx_stopped(&p->port) || kfifo_is_empty(&tport->xmit_fifo)) {
 
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..a6b8de8f2e1f 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2446,6 +2446,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 * Synchronize UART_IER access against the console.
 	 */
 	scoped_guard(uart_port_lock_irqsave, port) {
+		if (up->dma)
+			up->dma->shutting_down = true;
 		up->ier = 0;
 		serial_port_out(port, UART_IER, 0);
 	}

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261021-submit-serial-8250-dma-shutdown-v1-533b4d64f45b

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

