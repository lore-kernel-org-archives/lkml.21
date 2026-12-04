Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380154;
	b=G2uUx97VAKrGHP1qLyW7NmEDVj85mrAiA3CGGSAmiMbKdSsNV3vOTyGKhlJCqmqXZdH4
	 8EDTsifuTQe0JGD/zK4TJ3/HkkN3aQyd3z7/3CC43mmhNOh/asK2cLsefjUEsnTLigyvg
	 i/5L9Nw+Y9rN9SJruOH7b3IsxZIjdtRBpXfT6wrewOdQnvduFkK+ez3HJ0N5axn3uqRWw
	 bYmpHybKGfwKg24jkazmDJLOpxmPWknkNg04QSGT2O5iOTbUIKn4KoBZ7YRLFOt6YNs+b
	 OBBofi3jOa2quxDXrJ1fnywu+0jgv9kOMCj5cC9uwgIOr1Frjl/I1Y3t+glHwY1BRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
	b=BuJq4ximB+3fApP7/bAGjqqE1Mr++G1Q0xNQLWDz30Wys/7Wl4iaPfg59vg5qgoDRfCF
	 84VcWxatxEb9IoyNDlSHRU5JkbhhM/8Y2HdSKNCLyo+tn65N5SqNyn+hw2RERFyiJQMYg
	 P8Ek+5N1a3hUkr159lduKTVY9sN08d+Hd1Rjcs9XxUeIFkSLyLp0vwiNjHfwLHdBAQT5V
	 2UWrfFENQTv1fhci+x58GutTxejTtn4fQs5Gy9aKeAu8i9q6D8QwaDkkZOBAukrmkdqvr
	 8Fp1woy6e0jXZuybNcaLhln3lqa0+nvPiQodCKvivcjjIGTyx0Bh9Zq1OBiuFABM7lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXBKru4X;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B05E606A69D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:29:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B05E606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cXBKru4X
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862b3938d98so420056a34.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:29:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380153; x=1796984953; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=cXBKru4XlmldNbX34y7dOQbPTMPdpTfQAHT20gM2Bs9lE9oxnf4M7Wg1Dv5AjrXC3H
         APl7McLGbcaLtawMWMBqCRuC8+NLFJI+wSh6nsqbZ7pJiVpyzQrZQUWuoaXOolVqXY3c
         TsAOgUjPhDxE7KVFRtqSd26PB8psf3cDm2YPlKG1/C3lzBUR5gZ39KAJUKHoWKQlZtk4
         U7AdGfll3A4ZHd3CsEUgqsD9Sde4mhojoIiVf4GXnAo51SEdD0J3R1iy6oRUoU+NyhtC
         I5Fzo3wI3vsT9+gi0cgbs4FcmBjAqVvGUUNvx8EcIp+Qw11OefPts/12/lPS+/JObeX+
         mGbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380153; x=1796984953;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9v6fhE64vJST/e4wIKc/qZZ4G1qcfWVja1/2g7y5JFA=;
        b=SG4H06Mf6mEweOUiERxpzABspHq+RPp4dcpwhd6eQgyuxWcmEuaMVHdVICrbLloELH
         luBIk1WTr5jvw8xkXUgJt7IeKug33vzpht/7d3b2y2Lvm3UWNcVUA6Kp8YS0H4F2syZC
         /6+iwZIhtoNmY4yM9XHgiYHRyQtWdHt/lelZ7J2PM0l5KO7SNfl8/tmkyDau8++mAd3Z
         dB1iUdvAsMrUDTMBxoGxLZ+t/U3IczUYA4s51XnON0+e9gZgPe+zgqN6orrfqRGYDN+w
         IEAhX8/uQrwFMfDUQzK3nxNXjsxxkb531tXzjl+OTT6oW7xJdFNZg+ZRYjIUrvK2neIW
         0M1w==
X-Gm-Message-State: APuU4Z+/x1vMRY9B5McUW6pVZmplyq2nZp3wGfg1e9TlSN1POForu1EZ
	oYrO5+3VcGyY+TvCc4c5Mu4bnZQx6xG+hYyWsmMWYUfckAfuRb2dWoAw
X-Gm-Gg: AZFdTZfsI0MWnESEyFmeR4ZRlfG+kJctXr02HyIDD4xS2PoyAWElVQ38F7O+Vrq+1jC
	4WdwJjpLi+2XiZPwIkCt8R1TFvT7g3m2LgOA+WCBG95wXdMvct+DMdLpcPEDjvNNq3D37jewNso
	T9L7HD6/zkB4A2HE822tZ7bwqLN4qMec1ruV6y8EXs1D/TkaOvRRx9fOTR4X3NqGQLvOdjE+/y9
	4Trr6iPHZwQi5ZftipsULZttwhEN/5SWr+s9193VZeIN+odnVrErmE4qYE9pk14I5d8OZgcRRO+
	cB3+UP8Atr50v747JT7Ywbq8mP0xjxxTnXf9nmqxGLuTmoGb5Hq0OHgjT5KkePhah14Sf54qUBC
	RzDxZLnpdTVKQJky0Q63ySfBH9y4fopXAm726AR4EQpThYWIs/qZLa7P6tzehxqziwOkS3l1VrR
	o7eYWY3E9chaamtxZOvzbsnQo6Tbh3kr6c6qZ+TxhhxIRwB0Wg2T9JzMa/8t0HNb5p0oYIlleV/
	b11eijT/lB8z7PRoE+4vSAnLm5FN5RARrXnJF/yxOW56GH15ZzwE/giXDSE4X5YqHs4aNBzakxm
	Z7ZlK9G+9sqhD9TlO4Aa5Rs/iCXkeOwgV/Y4BCEYzDNIE94sxMJ+xLmFv2UR7rWJO77p1og2FDO
	up6OVvVAd/Xf5ECR/X2ghhYOt08qU2/18afke9Q2mXN2fn1Lsu276Zacww6cLQNvGXuwocPgCII
	xPWa+6DYS07HSu3Zo9SPsyobUd2YjPvp3sKrxLb858/ytV9NO9iEa6Vg==
X-Received: by 2002:a05:6830:a8b:b0:863:6af3:7c32 with SMTP id 46e09a7af769-863f89fb776mr1540834a34.29.1796380152723;
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:12 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:50 -0700
Subject: [PATCH v10 05/11] serial: 8250: expose RX trigger controls for
 custom callbacks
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-5-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The rx_trig_bytes attribute dispatches to a port's get_rxtrig and
set_rxtrig callbacks when present, but the attribute group is registered
only when the port type has a static receive-trigger table.

Allow a port that supplies both callbacks to expose the attribute without
a static table. This lets integrations such as Octeon provide their
FIFO-relative thresholds through callbacks while retaining their existing
port type. Require both callbacks because the attribute is read/write;
ports with a static table continue to use the existing fallback handlers.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 73bc9e7ab703..d87e2b852c3c 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -3152,7 +3152,8 @@ static void register_dev_spec_attr_grp(struct uart_8250_port *up)
 {
 	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 
-	if (conf_type->rxtrig_bytes[0])
+	if (conf_type->rxtrig_bytes[0] ||
+	    (up->port.get_rxtrig && up->port.set_rxtrig))
 		up->port.attr_group = &serial8250_dev_attr_group;
 }
 

-- 
2.53.0

