Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996755;
	b=TihwOkwNRPFw5iXWo3AKwzg/9m3EUwl5RVnWJNwB6YVebMFMb/WxWWlqWroWcUeAvo2Q
	 GjXt055yC1SG7vDSqra7RwCOg+IjIuOMssvWyo2nlWf+DGXn7URywR2sJuFsTyVMOrbbF
	 rRpAiTIVSihQEK21PTjOSzcw0PGtc3IiQi3A/RP4S4NKtoqZlEwVxxquiFGkwcn3ZS5AP
	 gmmjLhQTUfX6V+otJ9BQLEUE/ky7mOu9K1m/j2fKnA1F5JXmHTeiyAP3JH52Y2Ijdz1ww
	 cQqC5E2m7LczNADDS5rp5pTxwPqCBfZNqIN9bqz1lW0xwBRvIlo1bLn3T+lTa2zkp1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
	b=ElKBfI7ZxlK2MzxTHjxhWKJqdJsfnDFToRXDuVPMlftENLtWW1STUQc6usDx9FXAxiaB
	 z4vzr4evTxxOYON4KNmRv/49K6hPxG9taoWSzFRQxzbIxlwE7vBLuNdBsOeFfxOQOg9ta
	 dt/dZZTSXZ0efv3UW5Tccgc4cEG24FAwhGTzzZ0x1xUDa+UffxtdfORqWEBCqD/rJOjGu
	 PGu7vhliuc1VPO6B5+FS4PTGGmBJ+ts4RhH1HcASpiMiycBslAO8x1CYM355L/Xkq4Yvi
	 85pSVCCh3brL75Z0H9t3q/1wbPdtYPXyFZrUW+awJJ1wN1c+7Zk/NL6YDFCSE8GQnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCGQHkT4;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0643606B92C
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0643606B92C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCGQHkT4
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86652a70a63so895502a34.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996754; x=1798601554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
        b=BCGQHkT4KI9Fta0hz85b4M0Y4pE/aLsf0qCARWWcb5E6j5DNsZ6bimGaaRH34EFTxM
         wboCBcT869moiXuyK2Ipc+Zp8kPT5DUvW/3WGqzV1zZIYwSZdXtsq8+CZOvEGo4ZQW5D
         P9OPvfqKK690mRLC4X6mfs4OzAbJz+9chJ4Zv+MGs66pcdNgC5TTpvesPwK+3UnZqUMf
         4DerTcACZgxOvViX5/1aVnShIbIvbAtMNm79YmXI3aHb40b3gLKu29rrArwEmwgfJIG/
         5PybwIWPo3fO2LqpAcILC3pgSvdyqMo8rgD1ZAKK4fc0VO6Ezn+XM6qyx1OsWUrZHezb
         FrSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996754; x=1798601554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
        b=VceiwM64lm+olJOETIrShRBj8H2TgzsjaUemo02LXM/AF/uXBJII0BuIUW8GLJ/gs9
         tBz9S/DLkF3kcSDDkGM9VIromm5IEbtVnRyF20h/Ldh2wVwq34v5DioXHdUyXk1VRl96
         4G3Jbd3d05CDrGl+Bih0dUotDTXhYDKU21rYPRFDnfDaq+Ow+7VvV0tLlj+eedA2r+if
         8wfg2Ry0Y1qpRYm1DbEgdMhW4WCFV/mrijU4GJDyfq3wJ6A/6EVJ7EQXDsGS7R8FUV24
         HKVq9jAqJi0+bR6S9PV+TInTHqkpF2LljNKIh5tXw2ekK5KYjB+FGLV7y1os7sF6+bPw
         B6kA==
X-Forwarded-Encrypted: i=1; AL+hErHyls6RPF6BwoGa/9s39rygSwnq0G5Vm7HTCl+Jr3+3/RfjlDAPknkahE9hl4t43sqep7YDF5j26jtDwr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeMjCrjbtdT/FiPrqYnUln1ThiCnmyGIAtOMtrlAqnaqYFBRUs
	nYy9oTZUx11OhoQoMXi8dVCEX46llKu8Q+yalLuQv2IDI6DYyn/lyKxqDVFvUIY41iw=
X-Gm-Gg: AZFdTZdzb5USurhBT+9pH9NBRiGf+QH/4ReHU9AoezerMqO9HQkl/FaIWoAPLdhqRrL
	XSWUupzfzTYKS+ed55nCbdiXOMX7YRMGxsf7vOJKQH/jex136S65anUZkowzDZB7CnbUDKh/f6K
	KmkTkQqbg4x9KGlXUIeFa32ljnskZtKWBHhKjrqozijly0ZLAo/Y0fIKanSzwUaAQ9zTyptiXw2
	2/hf66IQWpF4efm7tBtJolJWQvVxP85rgj+ZXKtY9gVwZ0ZtB4gp37DbyWxiBHfFawcsmr7HegM
	ODHMuq8ofQgdExbPm6IZuDTH57HVOZfyiD+kZVq6iQTY0OEa9Uitd5/rIBnU6GGV3FIptttrIFT
	YHampVkxgq2aroR8yq5ngDK0jCFIgeqCgcX2TcFjjGhpjmsWQyfsXk1iHGg9iKwKSDLJBYgNCam
	vyitzq/7AUtGf9T9SPL4GewyiwG3oytVXi4ea73jiwv7K/0ZsbdPeyVj2UOaSPf7fiv/PBwccnb
	7lLjyQ1XvIiwBkrGrzkirqprzlB1KSBeOLmok+qpAYnW6CukOBGyxfLUvb+LIpAf9gTZSPkvhLe
	u12hszsn5GaS+t3/zFPD8b1dRYjUloTIBGXznxoeF5nlxeMkkAvBYj7IB77Iv8kMnCurziIEeY7
	G4MBPlQPXlrKVEHO5jpB6gIa/4C7KXaeNRnWmme8dXIma6FRYOHuL/Kntnd/qGoUd4HgpMSaXLi
	Y3yJsmxkcMilV74mSK4xiZQ3v5pTMSuc1kzw3UawWlf0Bkr+Qb+JZupDZqXJqoSnq3gybgQfwpC
	uTf
X-Received: by 2002:a05:6830:a213:10b0:866:70d1:b937 with SMTP id 46e09a7af769-8668407a074mr2424827a34.31.1797996753868;
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:05 -0700
Subject: [PATCH v19 23/26] serial: 8250_mtk: compact retained TX FIFO bytes
 on startup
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-23-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev

mtk8250_startup() resets xmit_fifo unconditionally so APDMA sees
offset zero as the first TX address. On resume or in-place restart
that silently discards unsent bytes retained in xmit_fifo and races
with concurrent writers if done without port.lock.

Take port.lock in mtk8250_startup() and compact any retained TX bytes
to offset zero in place (using memmove() when contiguous or three
reversals when wrapped) via public kfifo helpers while resetting empty
FIFOs to offset zero.

Fixes: 85b5c1dd0456 ("serial: 8250-mtk: add uart DMA support")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mtk.c | 39 ++++++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 83dc1db1b602..3997af4eecfd 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -295,6 +295,12 @@ static void mtk8250_dma_enable(struct uart_8250_port *up)
 	data->retry_armed = false;
 	data->retry_ms = 0;
 }
+
+static void mtk8250_reverse(u8 *buf, unsigned int start, unsigned int end)
+{
+	for (; start < end; start++, end--)
+		swap(buf[start], buf[end]);
+}
 #endif
 
 static int mtk8250_startup(struct uart_port *port)
@@ -308,10 +314,35 @@ static int mtk8250_startup(struct uart_port *port)
 		up->dma = NULL;
 
 	if (up->dma) {
-		up->dma->rx_ring = false;
-		up->dma->rx_ier_mask = 0;
-		data->rx_status = DMA_RX_START;
-		kfifo_reset(&port->state->port.xmit_fifo);
+		struct tty_port *tport = &port->state->port;
+
+		scoped_guard(uart_port_lock_irqsave, port) {
+			unsigned int count = kfifo_len(&tport->xmit_fifo);
+			unsigned int off = 0;
+			unsigned int linear = count ?
+				kfifo_out_linear(&tport->xmit_fifo, &off, count) : 0;
+
+			up->dma->rx_ring = false;
+			up->dma->rx_ier_mask = 0;
+			data->rx_status = DMA_RX_START;
+			/* APDMA anchors VFF_ADDR at the first TX address; start at offset 0. */
+			if (!count) {
+				kfifo_reset(&tport->xmit_fifo);
+			} else if (off) {
+				unsigned int size = kfifo_size(&tport->xmit_fifo);
+				u8 *buf = tport->xmit_buf;
+
+				if (linear == count) {
+					memmove(buf, buf + off, count);
+				} else {
+					mtk8250_reverse(buf, 0, off - 1);
+					mtk8250_reverse(buf, off, size - 1);
+					mtk8250_reverse(buf, 0, size - 1);
+				}
+				kfifo_reset(&tport->xmit_fifo);
+				kfifo_dma_in_finish(&tport->xmit_fifo, count);
+			}
+		}
 	}
 #endif
 	memset(&port->icount, 0, sizeof(port->icount));

-- 
2.53.0

