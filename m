Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791166;
	b=SyS91uvCEKSm7jpsNfyI6/RBigI2KdbeF1LG0SG0yd5co5d1R/HPQwgMVCEhx/4QXtsp
	 oqeIeBB6GfFhbWqA7wo6TI0Gz9BFrHUx45JNc3N9aW7cOty751DMetxKzxaVxj8lIr2eY
	 LhQfB5EpYVBQ1ZNhc76r2NGqA2iUSA0lETZBRNWPbr/kIf99lWuwcpNJZSVK7pBiXyQ1B
	 aEC7glTu3Ymi3JqxqkUg0CrWeNCs8elE4tUKSBGpIdUbdzjItFeGg/NFa4EPMlgyRhG2X
	 rHYqym0uXPYoySZ9MOu2QoXZf867bI3WmRfp14gZWH5ZBW1CD78idOR305+n9rUQ1cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ov6VxXyAnCs42SEtd69Ho9Bt3gGXATwU2lYPkmdlSJk=;
	b=dtlNBu2hdUHdJA4Sa+a5gm9LK0OZFVOKqGObK0siuIaTkY+bmv+sY0guGdBlZkzssNG/
	 ePUqXChaCE1a0eMMfrh9Uhtr4O3G6jxc45CZVK++glTDwvKn6xzagBlcAJIx3flLkCI2i
	 /a5Qc0bIBZbxNRWnWwi5qFJjlNz9hDGIgrrfYzgeAIAdrU3Lry35/kKa/tUOwKWYNfFKU
	 /6s9nNz+HEHe+f1CfqLW6jxsWArAmdJpXOiPYHwEbWW7s/rMIGYpw8j++IrVxMeaO7JZo
	 GgFBUwGj/8GoghG9n5fTDrAOWolXdbhGS3JLJ5zJ3YIAGsxPvj4CS6xlC2zPLeru4Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6+HBiWE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0660E606A333
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0660E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6+HBiWE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21774725e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791164; x=1798395964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ov6VxXyAnCs42SEtd69Ho9Bt3gGXATwU2lYPkmdlSJk=;
        b=z6+HBiWEYKUoZRLSLLdqdckQ27ScsevqRSNywmRB6/+Du/FXoay5SdSxJ14Aj7WgTk
         UxMJk9whA/zxz6+IjYoi9X35DcHZCKf19uC7Q/xBul8PitlKJn0SXQBTJ8+8soirDr6U
         pJfKYEblCsNkxEys+0myHwK2ZKggPwH3SaL8+E+cDCLspO03pgjy5mbX1CF92SbDnxyu
         nkZExaNA8QCUvrUgTaQPKp+Rh87CqWhwcuhKqXwYkVSHx7ywSjgHy8tn8ee7GnVaragL
         XtGzG/FvBudfjhKARnk75TpMUybmnyOT9BFehrwdsnyg6QtwqTY0Wveu0rPdb/8apigM
         Sovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791164; x=1798395964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ov6VxXyAnCs42SEtd69Ho9Bt3gGXATwU2lYPkmdlSJk=;
        b=mrnFzN7CyjNfVjEpE63Xl8GQqScS52MZuy5x8F0jNvQUGYmeWM+y+Eam0UCUDmlFCT
         LYj8EJyBeq3SR5Vv9Bi2NN7tutqQsZNkOnMRfP3+e+svVSQJl3u1QAGyHttCB4fxZvML
         0jP8ElNBc9EziVqa9OalOyNhYNQ8p5vaF/kU24m1c19K5Bmvb+mL3Dbu193Qi5X9l2rx
         20DK1SAaAOiP3MS3ZFaGNsMfr9QGvCLgMMSgxUKzqThioGwoNETjOdPFCjTlYyHf/VoY
         Cw5NnCkxkIEsGtqxU8d4/0BugJWisNXfaOj0tFqGJ5OBVhjjBqbbhStCeTQa5sV+rxnf
         EkxA==
X-Forwarded-Encrypted: i=1; AL+hErHhtnMu4tv6iyIrVHc4Clz92hTafyrNDqlyiu11hT7gRuEPq2l2Zl1tIUzq+xmX0AkZJKtByUTQQ+MKVaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg+2O/JJRHwcV4FUnxvEOfoHBq4TIjFLBtSpB4TWrttWMOJMeZ
	wYWekkoPCgcSys14K8YiFFhzmUzxiH0+5bBWWbg36lnaNCWG/5cSqmli
X-Gm-Gg: AZFdTZdlw2jX9S43LYh0EXXGaZLi2iC1/6AX++mSK+WEwnoMTxJjdGkVoPegXXXL5DG
	3uODCSyDrkvoddDOZufZ4BC7OW+EBQTyDG+X+pAE0sxaLtmLD3WqUZZnMAxHSCdDm5B8zxgmNGK
	xs0zyv3/wIWKcoxS7mGILTc5IWcxrIhoQR+P3Vubdd/Zn+eI3+7BlUSWk2fe4OdtWkZusb8FGz0
	wTQzv9+97vwOcLKY5J2E3YAs4SiG6Cgq5fEfNhXUDcdh9mMYma+Cxu4+ZPPoMJ1VyCYRXn8Ji0S
	pOAzub4Zupp1TmPYhWX+MnWAI5+3r9bav+1oa0CqGhSC8/FZ4gXgxRhZhVgvIodpd64siaLSWth
	VxZ+TPkN0OWi6N9S9nIv/xs5j7mP3nk5wo9CreOpspbtSp2oJzw1gX1CleSNlNHsVvt8kIwOW6w
	5DRFH9V3uDHQBGhVc+q31+EO+xWFgiwuFig0XxautmG2tH/QeLGEeRl8hHwR0cik7SXV+2fz8Pd
	k5gAtOj0/MYxcov7UUuyeZOoQTtg9VJC/yxh3sarf5rMf5BzBe4jTWCcj1RXR2+uhBbSkgFWFu5
	aTiYCy2wswrydC4f+Q4PrPOdY1V5hRwupBqbawKt4bMFWurftg==
X-Received: by 2002:a05:600c:8284:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bdb28d35a8mr69801205e9.35.1797791164492;
        Sun, 20 Dec 2026 10:26:04 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:26:04 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Subject: [PATCH 3/4] serial: tegra-utc: touch the watchdogs in write_atomic()
Date: Sun, 20 Dec 2026 21:24:17 +0300
Message-ID: <20261220182422.29287-4-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220182422.29287-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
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

In emergency context, such as WARN(), nbcon prints pending records
through write_atomic() with preemption disabled, and on arm64
potentially with IRQs masked for the entire backlog.

tegra_utc_console_write_atomic() busy-waits on the UART FIFO while
transmitting characters, so flushing a large backlog over a slow
serial console can outlast the hard lockup threshold and trigger a
false hard lockup report or panic.

Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
in write_atomic()") and call touch_nmi_watchdog() at the end of
tegra_utc_console_write_atomic().

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/tegra-utc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/tegra-utc.c b/drivers/tty/serial/tegra-utc.c
index 8b38f4f18554..9e6ea57d2fb9 100644
--- a/drivers/tty/serial/tegra-utc.c
+++ b/drivers/tty/serial/tegra-utc.c
@@ -10,6 +10,7 @@
 #include <linux/iopoll.h>
 #include <linux/kfifo.h>
 #include <linux/module.h>
+#include <linux/nmi.h>
 #include <linux/property.h>
 #include <linux/platform_device.h>
 #include <linux/serial.h>
@@ -436,6 +437,8 @@ static void tegra_utc_console_write_atomic(struct console *cons, struct nbcon_wr
 	}
 
 	nbcon_exit_unsafe(wctxt);
+
+	touch_nmi_watchdog();
 }
 
 static void tegra_utc_console_write_thread(struct console *cons, struct nbcon_write_context *wctxt)
-- 
2.56.1

