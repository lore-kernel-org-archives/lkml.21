Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321647;
	b=DfgSAHHJV0nWoBFjTbHoTvqNjKItGUxoQDlOLZobJpQHyPOgW9LDKKc9aofZvna1yU7B
	 N3Bq7SEW3j0+32ZO5nAeq1Dh1X/Z4pNzlL2tlTbiX2gbr01i9U+sDn+Ooanoe/79wRKBl
	 yrN1ctR+8BjgxQfTs/weUONVXs2WS6AFodkWAU4FekrV2y9d9zbCe3Rq3m9k0TnkQMn8Q
	 qmI+Fsy8j5zj3Nipsz+jtwnvw60NZcMQ8Tu6ZhbSTNZ8FljwQA7Ikq7tR6I9UoKp4BzYg
	 Bx2ByS2U9I87MQbyZ4iNWa7owoR5kIA0QaIiShB73c3Jmn86y/FKCrsRuoz/GHokyig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=JdExKQ1W2aMqtqVJQ4iHEGR8TROtDHhRtNuglFRY3j0=;
	b=bbBvlwD3iKr8k+zflk8TZk+TDBAnHOUYnwDonBAkvELQtpyzST+GHoimD34eVcjzjDeQ
	 rFeEF/bxJ2ko+S3jKrAMTGzaWELNctZBK72RbuZ5RBPuvpQ1M2NvWxzMHrmRSl/SEFyKJ
	 YJrIyhFJuJgBXWdNFad1VxnCennxgYQOGNi0T/zymfxkbqFjcFL6nL5PWNcz+eu/Cx1+k
	 i9dWz9JFrBCU844wrXSxFTdyyb0GW7cejjjvR+7ob7grVZdcSGKs+Bvayjj1Y2Cm+UOnK
	 PhBkjL7nK9SB5tt+nlUjyeuvhJk6CEFHRJAoVWlcmZGMpn8meVfNYcRYrVX7twNkTHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu5oqrpz;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFFF606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CFFF606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu5oqrpz
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-702fd86d674so387658eaf.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321645; x=1797926445; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdExKQ1W2aMqtqVJQ4iHEGR8TROtDHhRtNuglFRY3j0=;
        b=Gu5oqrpz3LnTKnIJdBvPXJFklRUZVLxNXYtT4gfKN6CMwPVvo/ghaIpuAmfcMVYAlX
         JpGfdHK0Id1vIV3odi2TDtliMJ0Xr8nngXwtkYpCxmgheLCcRxmYPz17fvdk5Jp5lVk4
         r7qJXi22T0qa7qjuDqI/906hi+CcXQgUNgLNO2vyhKfXuSWN0m9pZeszxqwNlaIO9ZKi
         Ej9SVnw8e8MFff5IXNn2Y2JJIIwpeZ44px7ZXMcr3R62y2NiK491yNcheru1aP1uwHKg
         yhcqWZyr8ojoscqYeP15V6PvpJzXpwpZ7l1fILkCiWqUCuti7uPANGdemApUxSszD+EL
         y8Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321645; x=1797926445;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JdExKQ1W2aMqtqVJQ4iHEGR8TROtDHhRtNuglFRY3j0=;
        b=u1II+Wk9Wzj9XmU3d/BLstqe0lpkF8LK29vLPMn7D+6mP2d4pZMW1BBalziOJXpEo7
         aQ50ob0+IS3eRCwI0z1dmxI+TluBxhJ9PzV1JxWopXMqmMrrBbGBOJNx2z1vBbPt5m/a
         rP2XpCZYwCMADp/lWyTFGZ8psg4iNDz4HAS/Y13kBMek9vpgkyjJYMGXEZY15hNUEhjy
         SDDF60vxgxQZM2A7mde8Zx/016DYqCgjtzerMGnCY7qXW1WaGDNyq0R9PrTUCC8HP9h1
         ZsCvbi0Zu0l4xYLsmiYwPA/hKYS6lgm05u1+4+C96PwjoryY0qIf8QVvx2YDurlk1g/k
         c6HA==
X-Forwarded-Encrypted: i=1; AL+hErEL2Mnb4YAWlU3GPxp7OmT8gw6fA6H20MHuBigp1r3Y8YN+OaixPegkjUm9fxREoWYKdNb7sKb5UMfnLY8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8VmomU0VPL8eo2plZER4fPoR6BUuu+MyZ//wKDe1keSsaab8sd
	xr+k91hhat9sqsvOS8SRhFUi7uWJOBK3R5xJPq+LmwFksUHC8xgXQ0h7
X-Gm-Gg: AZFdTZc+wwOCAkKplg9DrU/YbNen+jlSPV2ASYxMT0xt8ZS9Vv6R1xQmi+/8pRBE6KG
	ej7Ll3m01RPw/Vyhv82UWFffSMn6YsEY9RFFWzBuQjGiNNAfhqvOJv6G8qMGZTnqTHw2PHFih8+
	eTE9nyUOhkmcwjg0X6byMVo383jnuSfwSHPYVxXTl9rVGzO2mTlZDwR2LqJTiC01TmESQqyh9wZ
	UOjISsOrfrZVjBQ5WzOJMGcW/LDTkdYnnHxUYT602znCTU3p32p/90bGhrDprxi9Iq7pauO0s2x
	bLiNK7BQSNvf02WAp9tHCMIYDoIWtcwhv4lqlGre3CNlXCn18obJsiQDaJDSiUOu7tDNmKOef9b
	w8uxMFBuHd/hVZxblfGOBufXxLZJLnC4hgIlRPJaoAGZmjm1jqTx7WYVnkhp0T3HRJBUJtxCCdP
	wHNlsQvAHICnUPWdRgH1A254ehsqbr+WskhDUDVRA8zyCtm/7ObKyu2+YZERzuX+K6S/oH0HboZ
	5j0HgSm/qsjlr6Va5K4I6n0gFWCj1VzsFfdjIJWhGdU6zWBEbyuCYu0luXHaxlwGwOc+2EP8MEG
	mVpElFddeJjdqfclB/ssLjFLkf4fC7ndYmhKBs+aiX30CNiCWhd0xnvpJQhPmq0Z/t8OxF+TjW9
	vd8opzpkm1cj7dqkyaZYGFUAaiUU3vBYU5hufxyxmudrt+wuagMpnnymfPf3awbk/bGzHdX/rdy
	kWqpeBN6+jaKgRvnPugQZ53YlHUFyBumOa6VIKu0BCW58e827VHQcDo2L6+3yuDyFc2MDFcS1eQ
	LnL
X-Received: by 2002:a05:6820:16ac:b0:71b:d16e:d91a with SMTP id 006d021491bc7-71c62514eeamr7888770eaf.76.1797321643828;
        Tue, 15 Dec 2026 00:00:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:26 -0700
Subject: [PATCH 01/16] serial: 8250: clear divisor callbacks when removing
 a port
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-1-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

After a driver unregisters its UART, a baud rate change on the
replacement legacy port can still call the removed driver's divisor
callbacks. The driver may already have released its private data or
unloaded its module.

serial8250_unregister_port() keeps the port slot and normally registers
it again as a legacy port. Clear both divisor callbacks after removing
the old port so the legacy port uses the generic divisor operations.

Fixes: 0238d2b4a4c7 ("serial: 8250: introduce get_divisor() and set_divisor() hook")
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index f79306d2f558..b5debc2b8c06 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -948,6 +948,8 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
 	uart->gpios = NULL;
+	uart->port.get_divisor = NULL;
+	uart->port.set_divisor = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

-- 
2.53.0

