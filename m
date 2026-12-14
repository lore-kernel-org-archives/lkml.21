Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237746;
	b=RL7CmNRHyzSOk2v+P4bzOh/pcrYBW+fGjV+TO1pYGEPPYb+cK3IUxORidqjJWDqe8zyJ
	 Nl7UohWwyMJRRjI/YXA6wlIwijclvnr4ctOgXrYzjCaYgnbWLtlHaoBjVQ6A3gPJCxF2o
	 oGGIDqRUZjsyjDsAtwbfNwPu3O54VND+Xcf9tidFOj9KM51Z2Zg240KrBkUYWgtkErmrI
	 pgP8DALRADyOCDJEUkGT7yASqMP1A639IgSIs8pkcYEH/HR3vhxg5ieyo6TxOu1zwG0Ay
	 27SaggzNvK79k8j4IRmIgQ3sniPWVJxNAdenWfNEi/CW79ZOfOXaHwypz3xvR+ohAvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
	b=AT0dCImE11FS89/usK1zq/wT8tJ8or6Gtg0a0+aDhKOtkcQzI9iea+rUb0voxjqF3Qtr
	 rPUJaV4gtTIqSoOU4xYQS/rd8cPsa5nNk2291zL5FUbXeyzJqvwjIT6q8HsuGxu1EM62q
	 EGuOTsFf80/ERx94q0Fvdg8B3NolrhG12z2TwJ3vx3M/XdhXcgrycua2vSc4Wy6UCkfDP
	 Q8Rv24YW4f5H/Y0wtUuRaviqaimA9z10+KWlAY7wpoxZfrTF0Rtx3t32yaBqFCh95ThlH
	 R8xDJtHeGsRKtdN7BG5ETRjcu9iHCJR9ehGmYClbUmkEL/2P8in9IxNchtgGwxLJNuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odmyD4Vz;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194B4606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194B4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odmyD4Vz
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71af0656bedso1832860eaf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237745; x=1797842545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=odmyD4VzFL1N1lCxtlNYdqyVzStVdP+N7JuqZ13lB9sy6xg4meY2AMH6NMaxPo+UFu
         pj1npUuJgbRwR6dNPzoh44eM8vkGf6KakNxFL77eLKTzBSXun+uxkLUyqi+dufd8ZuWN
         ko682OLIlidB49QTJtRl9qEDGp7fxvFeH1tZpmxI+CFbVsciFuu6k98YTuO59UoG8j7t
         nyCHTKUiv0QgS9zpk2k1zpT4niWM9X838xegRJseAsXkG1YycZFG/cEt4quW5d9If+AJ
         eSYNiC0gpz2X8nzRESe97Au8Ex0e/l6ZEHMHT6P9Hevg00eui+ux3YYMopfHz7KSXWCK
         Dk+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237745; x=1797842545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=e0hEirvRU31ngpGSMnJOR1O95ygc1CbQ0BSfNZr2xl/9iBJceqqdxH/OCqMGEzS9iI
         IHgjD+OADsgCRe4Mnrfq6ztxIYzs1vq3ZIPJ6/hilElMSKKDthqZruHUs55mQx2MuIQL
         gqePy1n/quzrF/EasmW3x/S/dLCfoZzAHGYU583Hu28Ex89lAVbyjNXmE2M1JZ4VXieq
         JNtfj2Tdqm8udHFa0Gl8Gzu0gv3JyUtaQjNEjfCM6CP3AB/nnTMf0aXTj2MYUUrPNdB/
         I4FY99Vm6mjQsseVxIkbB2giir9awFzAStf8sOFZo1+aAkhdc8IUWka4qhaOQ2wbKKBo
         caLQ==
X-Gm-Message-State: APuU4Z8Yp6BcpCUv0uBIkzl3kNNCHo28y8KbAXl6/7UQDrItAuWn9lIe
	TDI8ihuWrdeTr74yRFT4QWIaUr9Wo6UGP2e7XjunpaBSTTWnHTKaID7q
X-Gm-Gg: AZFdTZdvnIpmu5EXchzBWKMwDIiDSXVKR6WrpRaToIktI42FOoAuI4PK7Uz/jQfLG4z
	7jexwZfSBp2cDwflHyu3tuO6BV2HyEPocSq/O05Lx2Nqeztt5XQhYVqKh/KD+/yc9xzZqh7ajk6
	eDE9XWiNcx7lBVJ3X3TlNDn5zIRYwRbqv6kp8TLGaNMFg/yrr341BT63XanimXXd3fHD02y0WKr
	hgt8AgXzU8EzW6rVXKt2S7GueZUf3GYL1NmXa1c7h+N7Qy3bQuWYP1TEzmItxNMeoeRJ1tKUeSJ
	YUQcLtWPBpCJN/iouqXAyXsi4kLcFZJ2QwnMrzJFAaKsTGKfV4vInhielqTlI4LtCWDo31Fli8r
	/L9KeNcgN8FgRTogApg3LFOLj4XUJqahcH6Pn+T0VNUIKS0vEHvsOjxY8BlUbuwJRTwzGDft2/l
	JxQd94jgQgHbygPqwuLdy5qrxRwSkXJxwjuvJJMuzj2+qS4ZGkCUEgdc+h3hj9lt9T3K//Zx08O
	OL1tx1dXuENapdwT7R/iuDNbvTv+Pj1wDYmo0qul0amCpXA7yr2Z5UXJD1aSQwF5wSinw+9V9/E
	D8/IrbJYW6PejemU4RVYGJQd/D2StClJFJBUeQrgSBi9iZfpT/gxtqeB9v8IbxdYnQmGxYIMj3l
	2+NlXNeo2sTIrkJf45DPGkDtOTGo4V33BWpMau0KMd7GBt8EOkgMzc68I1Fh6aHrkS10DQQ1yU/
	tBj1BRfOSYj9k1CYzQr8gDeyuqSdGttK/Qx7tVqBoXEJoCFmN9K0xFNKgmRC2hEaQfoLoNT9f3z
	MXA
X-Received: by 2002:a05:6820:1ca9:b0:71b:cfa4:c1c8 with SMTP id 006d021491bc7-71c5fb845c4mr6911301eaf.38.1797237745151;
        Mon, 14 Dec 2026 00:42:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:16 -0700
Subject: [PATCH v13 01/12] serial: 8250: stop at the first unused RX
 trigger entry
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-1-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Writing 4 or more to rx_trig_bytes on an Airoha AN7581 HSUART
succeeds, but reading the value back returns -EOPNOTSUPP.

The HSUART table defines only the 1-byte and 4-byte thresholds. The
search skips over the two trailing zero entries and falls back to
UART_FCR_R_TRIG_11. The getter rejects this encoding because its
table entry is zero.

Stop the search at the first zero entry so requests for 4 bytes or
more select UART_FCR_R_TRIG_01, the 4-byte trigger.

Fixes: 92a8133c44de ("serial: 8250: Add Airoha SoC UART and HSUART support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0d7ffdedf339 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,7 +2993,8 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (!conf_type->rxtrig_bytes[i] ||
+		    bytes < conf_type->rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}

-- 
2.53.0

