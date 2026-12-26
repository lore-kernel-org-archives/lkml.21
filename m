Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285660;
	b=tWZylVsoHl40spq0PIb14Uir+Dw9Jtp2Lj1eeqEX/1LD5Y+0Z3UZQKcSeajBdVJjJKyA
	 VP1r5RgCcRjEDA5tQ8u7lxVL/DtqEZc9e1N0CgVzs0VNbBx3vA/h9+wVJyYaDjSHoL3S+
	 9lFXVhQHp3ovMF2ReoBMG268Cjvsc6IB/IALavOJeqD5rNgc+om+cgDGEPIdSRcSbKVkT
	 tKn2fgBEnQW7BtL5XkRNQ9qGPc3YBVujFHZCZrAhdL7zqsS+17SFyYWLMF+o68Ot1FBUs
	 I8sQa4XfTIqaGM/g2mZKqKFMLjkwfH2rVEbX5TP8wioST3x3iyKj7lUghKLIZic01aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8Y4h1RbooDYo9WPlA7eiW0Dhonz5nLyHfkjNoC4GOg=;
	b=AKQ+VZDtHUl2rEnF4n92jKf7Yu4aIxri05Nro1drgOQteXOw8toa3FcXGXnnNwDdyKtX
	 8AQVMZNTqnTTWZa8Zk8G14C6DdcwF4FeVYDAxlO1if2WNAyAhXdFQHnY9AD7iUAyk01w0
	 AehUKXTqURj3iG+aJEOWb+aZahwUOvkZacSNhJKz1CVRwWE3dDpbRVqD9NKIR9QJ+y1Ye
	 WvsGhuBv2eWmTx3JSzzhh2n+O/bZTenzLXqpWAT7odRXqYoGM/OXn0JVhMnrI+gdrq6C3
	 S5DbXb+Ifl4CEYzLo+drgPbzykljH+9p1K915TuvdWjTEWe4NB0CXeYxw0Bcg6FjpfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiVT77x+;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3635606A326
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 11:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3635606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wiVT77x+
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3603413f8f.1
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 03:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798285658; x=1798890458; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8Y4h1RbooDYo9WPlA7eiW0Dhonz5nLyHfkjNoC4GOg=;
        b=wiVT77x+LXXCbmhZ/SRlJH674DB4vRGDPhzGDMLsQVOWR0Xw/MfghXQFDDEygVud2t
         FolZaelUN+0HMbOjcUIzj/DEc3WPJk6+VPkDfPmy+T2ns9fN3PsytF0uaq7KYDBijHH7
         xwrfSDsZigZ9WUULCHMeWihSwK4zDziQ60aivOq/m5vFBwSOtR/gJyu2i0xfdWbbS9NN
         8CSZ2m5+U/WZiChOF6eyRrpj6lFMZd5Ov6N0DC9vFUJ7P+03ZB9MINWfR6p10o03Lxet
         FHnVWCbL5Ul6APx73VUwLg5rp/WupQYfgHfHhbALkBJFKtmsBqOTF2soHIGCVnrTNpKT
         0Jwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285658; x=1798890458;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8Y4h1RbooDYo9WPlA7eiW0Dhonz5nLyHfkjNoC4GOg=;
        b=tspHjZteI1/ZFKoBhOXxjsdZYVemKT8j7A7rcyGoC3MW8iQaJN4/Q/RkrJWts3Hwqm
         5HfzUmsNN//1lEcnkpV+HiOdsA1skYu2QLQoIi5yfvt9fGzhJTyyg/iPxAEmHZca+Y8L
         5KdH1EXut1bSUZqtJPOENYhUHht25juIA02GEYcqxltj/WhsBt5jUMh/88AmP87hnAkG
         aDjUKK6aGluTeENzJxUIFl/pkflMbxY4ZF4QAPDJHibr+eqzyfc0G9B4fGUwZh8FLG3L
         TNucyDD/14qN9bz/4OheT5QmmyNBPHySSo16skmGb1nNotfvdD0+AGWgkQkE1op7GABw
         UKgA==
X-Forwarded-Encrypted: i=1; AL+hErF2CAAo1dDxSd4VIEk+iYhIn5XAGWCptVggPWJRaee3k+rwrnRVS9OyXiEE61/hDXwUUjG+gzRG1wRL+4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWNe0iuv0YvsP9ru42YXtGSyjpO+QytLlae9r4Ng/G0bTydDbG
	Ry+SlvD7xZsrSfV2ix1Of/j7o2+9OebbiNEnhTT0UyBPVQu5NyUhjBDr
X-Gm-Gg: AZFdTZcEqgsvQDX8IFES8RHQxiV97y0Kp2Z4LgyI0GOI1kCHL7WXWYS0CS5chyI1rGI
	pQw/YAVC5XrIihFbq1ZW7+LuaVe/ROHrGsxoHkEpOIPmdTl4bh0ZhwP51sH3uwp9mB3qlqJwpmA
	8eYvJdO3r3r6y3V8UoG0bW06dI++eqjHP+bqMopePfklN3nkUlzCYnaa1sTDZPiHAU55/pduJlg
	W0YTuSlfVZ1stkeviHWr/FZ1SMtMBHmhI+saa10B6xoxhTsEqaQ5+0RJQ65MpFleV/CwXs2PXEZ
	TxNQpXJsRd18uy8wsFyGiB3V3ADnK8JmIE9sg0Uf3L/VZmYG8ZybpynEjQ4cdRL56A29Dxin8n5
	8CETSMyVI28wypJsD4sBTx8od1hsBvO/jPP6HSB1ipvxjaOH9QC8jGMv3gueQvFKtACFSrx6xGc
	NukGW84pLaAFuFyzWbM2CgJnBXiCBcBJVPkCs8cETlNTFOmFgrsQ70hMmyhPfc6dBIP+mgHUwak
	9Rg6Fx4b3hqc3bvTJpBqg0HbYyOfUpeKbK+ijgzpORknO8iYQnIW0Hz8yROxQEULEu4wG3vhwfq
	q9ZYR53ebjxX+0a60Q4XpWVVtTJc7a6q3Lb9b8LNp3d6YAh41lUZ
X-Received: by 2002:a05:6000:18a5:b0:4f1:5df5:4fa2 with SMTP id ffacd0b85a97d-4f15df55228mr5297137f8f.5.1798285657951;
        Sat, 26 Dec 2026 03:47:37 -0800 (PST)
Received: from fedora ([105.164.155.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm21317702f8f.29.2026.12.26.03.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:47:37 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH v2] printk/nbcon: Touch watchdogs in atomic flush
Date: Sat, 26 Dec 2026 14:46:54 +0300
Message-ID: <20261226114655.53118-1-bramwelbarack89@gmail.com>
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

In emergency context, such as WARN(), nbcon flushes pending records
synchronously via ->write_atomic() with preemption disabled and IRQs
potentially masked for the entire backlog. On slow serial consoles,
busy-waiting for each character while flushing a large backlog can
outlast the hard lockup threshold and trigger a false lockup report
or panic.

Commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs in
write_atomic()") addressed this for pl011 by calling
touch_nmi_watchdog() at the end of write_atomic(). Move the
touch_nmi_watchdog() call into generic nbcon_emit_next_record() right
after ->write_atomic() so all current and future nbcon atomic consoles
are covered automatically, and drop the now-redundant call from
amba-pl011.

Suggested-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
Changes in v2:
- Move touch_nmi_watchdog() into generic nbcon_emit_next_record() instead
  of patching individual serial drivers (suggested by John Ogness).
- Drop the now-redundant touch_nmi_watchdog() call from amba-pl011.c.
- Link to v1: https://lore.kernel.org/all/20261220182422.29287-1-bramwelbarack89@gmail.com/

 drivers/tty/serial/amba-pl011.c | 4 ----
 kernel/printk/nbcon.c           | 7 +++++--
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/serial/amba-pl011.c b/drivers/tty/serial/amba-pl011.c
index cb39186179d8..9e597a836207 100644
--- a/drivers/tty/serial/amba-pl011.c
+++ b/drivers/tty/serial/amba-pl011.c
@@ -41,7 +41,6 @@
 #include <linux/sizes.h>
 #include <linux/io.h>
 #include <linux/acpi.h>
-#include <linux/nmi.h>
 
 #define UART_NR			14
 
@@ -2826,9 +2825,6 @@ pl011_console_write_atomic(struct console *co, struct nbcon_write_context *wctxt
 		pl011_write(old_cr, uap, REG_CR);
 
 	nbcon_exit_unsafe(wctxt);
-
-	/* An atomic flush may print a long backlog with IRQs disabled. */
-	touch_nmi_watchdog();
 }
 
 static void
diff --git a/kernel/printk/nbcon.c b/kernel/printk/nbcon.c
index 5f8afaca8866..a6a4e6ca738d 100644
--- a/kernel/printk/nbcon.c
+++ b/kernel/printk/nbcon.c
@@ -13,6 +13,7 @@
 #include <linux/kdb.h>
 #include <linux/kthread.h>
 #include <linux/minmax.h>
+#include <linux/nmi.h>
 #include <linux/panic.h>
 #include <linux/percpu.h>
 #include <linux/preempt.h>
@@ -1064,10 +1065,12 @@ static bool nbcon_emit_next_record(struct nbcon_write_context *wctxt, bool use_a
 
 	wctxt_load_execution_ctx(wctxt, &pmsg);
 
-	if (use_atomic)
+	if (use_atomic) {
 		con->write_atomic(con, wctxt);
-	else
+		touch_nmi_watchdog();
+	} else {
 		con->write_thread(con, wctxt);
+	}
 
 	if (!wctxt->outbuf) {
 		/*

base-commit: 872dff658024d3f51937dc9936755a66aac1237d
-- 
2.56.1

