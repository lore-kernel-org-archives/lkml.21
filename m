Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946576;
	b=gq+4cID92N+pYH6Rugb5SyjjBXGXI5cbGmn4AMs1eh8UmM4bJU52vmxt/wGAAOxjclAv
	 xVLbTrVgsVyi9jLgfj+c96dSV9x8vYcf2jkeVQMHZFvGBeNeIaFlenUTakBzdg6zRQdP/
	 WVXfuwFtXvBJ5wAO9EItasYMXY5HUPixEj4jMTWzDrVV+oXGQP9CuHmTu72eKg7n8tDks
	 3DD7Nv6Bxd+CrRsw6Tqy7ca1cs73oul1pGvdRRuHuJhjUE1056PNSKXAFUiVR7OyF6TkY
	 v1SGlOMIKezKyQ07Y++iXnf7nL4QbDZg1HARfmfwySifMJjB0sMpjnjma2FQtihZ6HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
	b=lAPfthpvn7hxC34txxqr5A5umOEwWxYS8ek++0ENlGfs/NY7AUed4WAsiuOpEZtkDjlY
	 P7LY76W8agNXDbEpLTsWBRKd9BrJIk974xXH0sA3ukQLkn7nxVjnU07w9Yn9AFxFnUUEh
	 HZV1zEaI0SC8KYfVtxSoWkX71ZBBkYYnSmXz1kvesLyPhtFv8oGKVOWe8V1ZjnZ9PiMjq
	 IT2HKWivrdQSGmubL3HovsylKziY8WFdcaBMwxUmgH4NocnaQs2ofbHiSOMw441/oFV5r
	 csQOCb+VAiWegUhk4DiezoMe2mAatk2ynthLiSrbithFOmD3h+cWuk64Tf+CDqM48Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiO+infS;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20CCF606A334
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20CCF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiO+infS
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-862aca1ed4dso167534a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796946575; x=1797551375; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=HiO+infSiNFU/D/iyf4lehXRk7wWqGqo2NelxtuZSJhVKBkLehhAUTXMutGHJi5Ob2
         BWGcmtBzzkLsy5Leg3bz1kOTBvI8JL/TQ/TmpaMF66u34h8kc7wSEaZK6xxCmcrAXui1
         nLmew+OtzS+15ecvEjw24d89F1wgpUqG8ou3UtjyodTQbImpxbtczBPx+p0jkwtL3Qzr
         z9X1b1YKjPOpOJROUWFgFqJsrmomoNOr4Jquub/Yaekk7kiiBNPdYIlouB+QjEM7oECh
         eOHJAhQxZItrb1Xdi5zX+fJR8t5nPHkqtAikY/F0elaJUEFZQ3AJLWfAUosqNqlvdnGF
         0vBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946575; x=1797551375;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d9Kxe6AJochZ+/AhQtKNZVEfDQQoX0FLANtkiCOmNII=;
        b=q9X3oA48tmHe22x0zGE1650g4yrlvTms/8vBy7ZFEHreNfAGut8BBX3iBzS1tr3i2j
         wSse2sLPzk7AffKOWan976hu1XP2juIH+OBj5Qw+aXRxKvHxU4anpCYoc0FsBZ7hSzGV
         Jfmdo/Zh9YoJ1xRQRJtD6TTlRC/Jap5xN+88GXxEpcWcLTaxQv6/rgzdsrcOxbNrLPRw
         S1J6kAhK/bUbWnMRM/zvwlnzsV+CgC0AJeewxYmNN1QxA7WmwxsMPrm6PzhsoHx8NchI
         dfRHPKwwDe9mr5ySUure0AnYWV95VcWm64v9johaiPOqLXuipwGGo5qlH2T2H4FpuS+Z
         ReUQ==
X-Gm-Message-State: APuU4Z+29LHKuBQimHaHvt7IyUWYGrky2ewGFwFHmnQM5rLIeNkZFa38
	hFcmoieYMa5YBvki0AynSBDvY8c3xehpphIem1eSR63xdOq5qAPGWDGC
X-Gm-Gg: AZFdTZcjN499SKJZG5WjRHntezaL+OSTTjlBp2Cpr5J5m/2G8HAbeNUjn85ImRNaMCh
	e0ZR3KKxqZe1SUOROC+iCq5uebPk+r36mO+3jMrvj6/ufbCDc3JjpB1WZyftvAIaXm41/sHcjQy
	cE3uMpvRMlqwYij4Y0e0ttrA/zOtEe8s5WL3IrXPxRVNKur+J5fMWI4jtaADBYx5EDePRvCuQyp
	GmBn1GmyDtCUs1hPrAM5tVY5JomR9ocEDpO6BARh11gmqhwlZVZvFZWaMQ85QwTH4vPf1QFET2d
	pLQBqdVSWB7GbjvHHSTwlCPx04fyXF2t9ULmS5ZxvYIoslRTN/ia760rUZyEB9wRW1Ntgcu17qn
	lhxYFtWk7jcQ9p1bQZ0+z+husTWsSpXdhvYvY34TKWAIykrrNwkmrkLWGkHVYCsfqP59dzdVRSk
	79SMTysOg7Cn6Ut109MkxgxADoOvr8yZS/1+vndJ8F8XeMqBHS8u/1q38N2D5NBDezZ+uALTDhZ
	uTCWGoKYBCkRkGqgOc49zFhDngWHQQAeXXt2Ez4pjvfu8/XNNNejhVT+Lno7ga8d8ytHW9CAl2m
	+iShFV0UiKgACT4YxIFrXuz4cCWHY4dVfx9XOyr4ztdsr9tJiC5/HrrWcEJSRPFEx5GWO/tl9UQ
	pKdWQkW5oT1NwZLe0hNdn2W2z0F5yna5yH8gORloRW0iJ1zcNCRG3jd/k48R+8SUwl1Qmeo2Rp6
	Q0mCfrygsJ7GTDg3/l4XemoK+HlaNWJBt9xEyKro+Uc17KAMqtSuja0Qd5G6OsSozXOneEleaQY
	Ypf
X-Received: by 2002:a05:6830:4424:b0:864:440e:dd47 with SMTP id 46e09a7af769-8645bfdc592mr1249536a34.22.1796946575130;
        Thu, 10 Dec 2026 15:49:35 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8645db2932dsm356619a34.12.2026.12.10.15.49.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:49:34 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 16:49:05 -0700
Subject: [PATCH v4 1/2] serial: 8250: calculate TX length before preparing
 DMA flow control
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
Message-Id: <20261210-submit-serial-8250-dma-tx-length-v1-v4-1-e955a693166c@gmail.com>
References: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
In-Reply-To: <20261210-submit-serial-8250-dma-tx-length-v1-v4-0-e955a693166c@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 preparation hook programs the UART DMA block size from
dma->tx_size. The generic TX path calls that hook before calculating the
length of the new transfer, so it programs zero on the first transfer and
the previous length on subsequent transfers.

Calculate the scatterlist length before calling the preparation hook so
the UART flow controller and DMA descriptor use the same transfer size.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..2dc47adafec0 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -110,8 +110,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -122,6 +120,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

-- 
2.53.0

