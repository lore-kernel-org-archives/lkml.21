Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996741;
	b=ShbcWIvEXdRptxSosFGECnn1KtI6ZTX2Ctc/wOea/+/pIBZrVI8aAD2TyDMqYhW26qOT
	 4KcK86yuUOP8oHEpjHuQK47/3Th1/fm0d/ks/B7DzJ4u14njuxBBso3jF8hYfRat/W/+9
	 oX2HEj4aNVVZvz4AejKoC39IRPjwLnmsVD3MgiCMhiXeESfZY2i9RL1xk/RrRiMTsGQc2
	 FXZcMbNlRRUp/OkFRovHb0CdmYzBFP4FqjkTARllcf3L82LUUU/10LfkglrlgHUYXUS5S
	 6niLlESamI47eh5+d4A2/c6U63s27lgeBgMJfhZ8KqZuouLURzMO9osMhIf78HcNl6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=H6GNJgj7ZQQAXPsy+kWEH8eGydCb3nftR8thaHTKM8c=;
	b=MYUK9cEnov9IUneJSeMHqn8aIJlRgfbtAXSc3RDVQsIAP6lJQ6VmSCSBtHorqTbYh/WX
	 564PhFUTZbeULN2IfHYOYLHJyYE5nEIqvMDzVwRW4eZuK6CNVmyvc+vqEsEt6J4lYiO0U
	 16RJwulIlxioA3HnoM8pAGaoY6kJ4R8muU8wU9shrpmw6dPDYUmLhu0DHdgeeAHs8Ouop
	 Y6L4BqNSH3TAK1WvaBaB675M8GCLi/hBeGcXkf9+Do+VGbKx51ZVMtyyCsNsBNVlc2ST1
	 pZwhkS2hAEHg8C4G1adrOS6v7PlX/oQpm8+8nE1rn6LupctCdDCcA8uzpEpCwyfuEhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soG4Vxsu;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12FA460A3810
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12FA460A3810
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=soG4Vxsu
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-730d908d5bdso885660eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:32:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996739; x=1798601539; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6GNJgj7ZQQAXPsy+kWEH8eGydCb3nftR8thaHTKM8c=;
        b=soG4Vxsu2d7MF2PH+nCX8Dnhgp4j192pxgXbD7j/aqqwCeLNOqERv3tDs/WbDIjEDM
         xv3wa5SQtMYRwI0Up5BpWdeP7bNUG1FTGtACQzid0pIzk316vHv/3FBgjqdNXx7iGByO
         jkVuOnd3pNxkYj8pWG6NMAFFewX61kisRw2WPAOAFTMUaEsXWSY2OQqxF6AVLB9pD+8x
         hKMs9QbwvnXknXVUUSPGaN4b2jxhsaBEyLnTuPh81EFbx2GSi4FssRYn9xkCGy6voc0g
         cfqiN7Bp+1+KqBZgSxSu+u9qbBzeLgxQmgy4KbMNRJ8k//iPqPHu6UqsM5ULMTpb5vvx
         64GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996739; x=1798601539;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6GNJgj7ZQQAXPsy+kWEH8eGydCb3nftR8thaHTKM8c=;
        b=nZNsj6FJ5TUSm99qh4liD4kPE1tefzdCN2toKxmv05Xiq8vscgB/3j7jDdmX7RNvZv
         9FoXbpVPqBDo4utMkH3/RAjSSu1vaUTl3SZg7QEn1ISU8tQp+Ak4K3hqci12Voq3lNc1
         boq8nTPO/U8UaC/6NbEgplmckxsLHRIRyeBJqOqg0K+7kopjt6OIDeM10TeIBiGqclE3
         lYoP3IkuPEj2zx+C/v8sYt+1xpvJeiiy2S2y80TlxN4hBgcc67n7b3EYFWI4/vVMttOM
         IWSKErKyzMkB9lZK6XtPPHU3TQ2FPXtPbBTJ19I+84i16CeZ66Msk4SHexJk0gr7tEDe
         f3Xw==
X-Forwarded-Encrypted: i=1; AL+hErF5vA7xCx/7NMgFcOCopis77qTAAA/0M6UBizw7Yo8AQXcIz9udWUsIu8GwGOFXPkli4CDoIj7flr2276g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjesIUkCqOnZxl2e1Gy95IgO3tKE/vWcKAe57u8NGICMNKTP1D
	q3FexF2x0If33vMwCt3i1hB3ncpUK2Te0xPT+CSAB5Yz+w5CrXWb0+NX
X-Gm-Gg: AZFdTZd5LVbOQupw0NVrdDhDWYt0+PAXCXrSG6IVEfOxUqC6r5JFIGZXFEZH/DSOH/E
	otSF4U0vTPM2qckBrnT7EyPEIUTkXT+2RH/TrUx/yDudNsogfUUYqeQDV4cbe6NIbZOXF2QbE4L
	xc10fKHYH+G0H44vGQ2iazKgcveCi9/9C9lEgYAK/+xKtLUWf9B4c763Opt3w8nAXBQzZVnLrkx
	0/GDi0qM/FoNkhK1zcx9gVMT+8blzZjG1IBhnJ11V9PJSo6GwtAhDOteHyuV3t3BeennxkzoUd6
	ooyDCRGEP9pvMXNEWUm5sBrejocKatXEOfC/YZkzXimi/KQQj+bzZqUmfmy+P9xAv5a0+3EHJ9R
	epgO6Ekt/YWq1xJ2Vir6mZoF6WonPNKVgSQ1fdu1oHCqc8ySNqoub6dqwYu+fssSits/7yASXAQ
	KZLArdqQZ2FMPzN/WXxcRqlMsTKkI/ktR7NIslfHLgr8KJ5rwbacgT906DCAicy6VuIdwtEIVYU
	3UjU7UeeIpmyC8VZMcOtJAlnYlz3KG9MdOjB5RhdVNcgemWCbMHZQgGsdeyaHIOugipWIn5D1K8
	tl7PneJOJKmDPsX/A99BzDM1Ic+W+Asm+y2b6Tsl6uxWySvEWmX52gzc+Gqc8JNcGZx8kCjiJ37
	FDelIiTv1Dbn7TABvBXgz5ChoWcVSs21e2Zp1Er7hvF8IFYNKMRTty5JPxjjL8AN/9odhssUF/z
	zmcL+AjcSjG+AGYMaa1vk35IpOGM40kAcMAZPWfr/9RJr4EtQjTtdmO6Xv7kunYybz16XoO63UO
	90=
X-Received: by 2002:a05:6820:55cd:20b0:71d:fe7a:6244 with SMTP id 006d021491bc7-73ac4b8dce6mr2607968eaf.40.1797996739052;
        Tue, 22 Dec 2026 19:32:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:31:50 -0700
Subject: [PATCH v19 08/26] serial: max310x: serialize CTS changes with the
 port lock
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
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-8-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Calling uart_handle_cts_change() without the port lock lets a CTS edge
race with writes and termios updates and restart transmission with
stale flow-control state.

Read the modem status over the sleeping bus before taking the port
lock, publish CTS under the port lock and wake waiters after
servicing RX.

Fixes: f65444187a66 ("serial: New serial driver MAX310X")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/max310x.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/max310x.c b/drivers/tty/serial/max310x.c
index f9898e6f7d59..edd44d5069bb 100644
--- a/drivers/tty/serial/max310x.c
+++ b/drivers/tty/serial/max310x.c
@@ -1084,10 +1084,13 @@ static irqreturn_t max310x_port_irq(struct max310x_port *s, int portno)
 
 		if (ists & MAX310X_IRQ_CTS_BIT) {
 			lsr = max310x_port_read(port, MAX310X_LSR_IRQSTS_REG);
-			uart_handle_cts_change(port, lsr & MAX310X_LSR_CTS_BIT);
+			scoped_guard(uart_port_lock_irqsave, port)
+				uart_handle_cts_change(port, lsr & MAX310X_LSR_CTS_BIT);
 		}
 		if (rxlen)
 			max310x_handle_rx(port, rxlen);
+		if (ists & MAX310X_IRQ_CTS_BIT)
+			wake_up_interruptible(&port->state->port.delta_msr_wait);
 		/*
 		 * TXEMPTY latches on the FIFO becoming empty, so a stale
 		 * interrupt cannot pump data during an RTS setup delay.

-- 
2.53.0

