Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388021;
	b=Xu4B/xW0LzmXusCS1PDj+0WSeA7OQ7xQ/0cDyuLpck4OAZ2jaWR7Bh7iajTMzSSu1DFw
	 fkM6IWFn4L/fAdi1w4t4My93N15ejVgw8+iGANQZ4EsmWKPgU/MW/FK4U/gvk16dLwSXo
	 NUdtiQAAyZwZ4THJyft8pCoMJzQHYKAVJWMlRUPqIzROWf3y9sVLF8pe4PXDd3cONcBHm
	 0gmaTbbC94t3CI/UjVfDBOkw4L9yCKNxZl+aV27ZjAEqGjq6wic5tMFdUxjrZLXaifLzQ
	 np1LIHv2p+S0KPW/BQ7SGRLj1PXni5Qx3L21rf0CmGxOI52qTxO2aXRa0Vup0BhaHSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
	b=NPJDgiBBp1xJRD7DpaucPRWmc7rrK7cCA6YM1U2vzNhW1xWqbBQbNVVIEvhoIbAdaiUw
	 7xdrW1ZLrhB+V8hNv3kjgPvam8gZfarH/aHL8xso0wr2RTN7q/6N9S1lylA4affXnkfKY
	 ZpVNNqx0AeDG6SkpTCNmpqOwh/0/fsv6gHNEQibR/YYly7uFKJ+/aQcvZ5OHi1NJndYHP
	 7s0B9pmQ/Udu8pXWhPMwjrX+odezQ9eSFek5YyKfxhdvZY9qIKS8gCDCLFjojWubWD2pA
	 GgOj9ve8YyLb7K48Yk2gF/R5tNmvXMnsiQ9UX6R9sWiWCf7hIhVvUHyLEqu/9pHT+8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yV3jQEpn;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8218660A2611
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 02:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8218660A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yV3jQEpn
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86588998470so1004831a34.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388020; x=1797992820; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
        b=yV3jQEpn4iH95uWmChsH80pl5w/Wi6oFIZBbRN/JURn1RCI3wIyIyzLrEcz471FUtw
         xnsbC3Q7lfu//n+bK+sKW554QaN7+VMImvWKWKVsPAftw1b/ocB75MMH4TYy5/jF70TF
         LgcN4JsvoloIXsNMRSQSv7ub4YyK7vPUUzr0Cc1aFLLOijXfsiOIU+WtLgoqWYtjvDkl
         um6QpI09b70zInOurNQOAoZFA9B87XyA7UdVPalwOOQDbHS43P4j84EC2Vks3M/b2zj9
         Ar8QI57ypTRi48C1cgc3BH1iD+yfgm1L0JfJ2qJZxR7IQlQDrEW9ABfTnir97oko2h/R
         Cg9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388020; x=1797992820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
        b=BqD64Cv5o6ibOpYQvDUfitGlJzBxhHiKCSt9no64TICiMk+Mzt11VPjQ+RGjWXfnP6
         fFEQkJItGgL/5HfiAw0WyuHyak3mtQuOdf6h1Z4wRLowxJZjfMQSb2S814tw95MmUAPk
         YTKk42rgzOdw80lzgG3RYriVJ9NO1vBknuQo0Axuh0KaOrFBQi5RHLopXmgVC3eW9ZCG
         dOQi+sAPYVfMLOSpT1WRDVM01wOo4yce8PlwI+bwBepBX/jU2l7k4WTks8NpevSYAF1w
         FBT9tvzBWpF2vZaNoU+Sp1NVivLPgU4zSvD7y3aFJfKBhAV2UrWMKR0y8LKyTWj1ofZT
         PYKA==
X-Forwarded-Encrypted: i=1; AL+hErEm9fusnEBQzFZTlFq5HaQ2/dQBi8ycpkzKPpNwsbuftZafM1qN9dVD/56anHb+elfRgXR/nZzA2zgC50o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv8/AUyhuN1m1jXRpcXMpb77zlN88hefQMnhjVnPy6hQvN6N35
	YWgwlJmCSVDLCv0PuMkNZ+jifjzHm1Sa3jOWpVQKrDvCpXubdwJ4BmFd
X-Gm-Gg: AZFdTZd4jhkAo7w0RWaGEEd+rW/xrGrcUhpZz3lXPq23ZgMFnoAadsMzxFH0uOM5Mli
	Lb7R1GFIKJ5DPTfth4Ty7b4h+H6HdrT6tt1kSQP+/wfoX/lN1N4NKbkqlquT0MuAw4GzZD2bj+b
	GYSmAdYjMCZ+qxnPNAy+S1PfTk3174qpnGCo8p73NzqyeGppAIVeMeOU1D2Kw/F7k12Sm0+fFyE
	xj/yTcHwvg6N8+0nqC44cKEZJO0RedbJOxkiYlGabCWLAJy00SR755eWLbgZXH88HREyeBwaD3O
	xaQWaa2FPv3PvEBufeJULLOseJGrNn9f5JOaN8tmlOPH+zPTjhtNi/owLLnXP/ncA19gJJUGhxw
	d/KfLuuSi256+OjFD26OqpViTAtaM1+jpelo4LrZUZ5/oZ0Ghx8unc6E4ZHqF4xUSvOW5AJomdH
	s6zbxXAtD8esyJHdmQQrdWPd9kp1pu1ftw0ZdeCT2nZ3gBze7X4o++5trUgt5Gvb6rXWhMEU5/A
	yQq5feUhZHrdWOvOjBJl2yojpGTCtcNZnMkOiqycd1Q+wWRm07o7c0mfahv4K4VNzEfX0MLGQ9N
	aAK7siOW3SAnUrwR+GcZSB9dti1NtPqz1grR4PjLNBa3DLtyoPRXKDWAueFh/QWrgh55qX1f+q7
	5lq+HoBm1J2uppxjctfwWGE1hktJZMAZOon9lA3iYF19qCDpaq3qTDMhlmt/qw5oz33QSmNnzYg
	tTjg/bgVjtpvDgeXy0pR34BuB19E1G/A8nH/ioQoYXw7G0O3XSLRoFvbclnZ7yg+y3ZBLjZDRY0
	OA=
X-Received: by 2002:a05:6830:6685:b0:866:1c15:a463 with SMTP id 46e09a7af769-8661c15a5a7mr712933a34.17.1797388020507;
        Tue, 15 Dec 2026 18:27:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:27:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:50 -0700
Subject: [PATCH v2 13/16] serial: 8250: ignore stale RS-485 timer expiries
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-13-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

A delayed RS-485 timer callback can start transmission or switch back
to receive before the programmed delay expires. While the callback
waits for the port lock, another transmission can rearm the same
timer. Comparing the timer pointer alone then accepts the old expiry.

Check under the port lock that the timer is still active and has not
been queued again. Clear the active pointer before acting on the
expiry. The TXEN workaround can call __stop_tx() synchronously from
__start_tx() and arm the stop timer. Clearing the pointer afterwards
would discard that new timer.

Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Cc: "Matwey V. Kornilov" <matwey@sai.msu.ru>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 326554739ef1..0cbeb417acb6 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1325,6 +1325,19 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_stop_tx);
 
+static bool serial8250_em485_consume_timer(struct uart_8250_em485 *em485,
+					   struct hrtimer *timer)
+{
+	lockdep_assert_held_once(&em485->port->port.lock);
+
+	/* The same timer may have been rearmed while we waited for the lock. */
+	if (em485->active_timer != timer || hrtimer_is_queued(timer))
+		return false;
+
+	em485->active_timer = NULL;
+	return true;
+}
+
 static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 {
 	struct uart_8250_em485 *em485 = container_of(t, struct uart_8250_em485,
@@ -1334,9 +1347,8 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (em485->active_timer == &em485->stop_tx_timer) {
+	if (serial8250_em485_consume_timer(em485, t)) {
 		p->rs485_stop_tx(p, true);
-		em485->active_timer = NULL;
 		em485->tx_stopped = true;
 	}
 
@@ -1482,15 +1494,6 @@ static bool start_tx_rs485(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct uart_8250_em485 *em485 = up->em485;
 
-	/*
-	 * While serial8250_em485_handle_stop_tx() is a noop if
-	 * em485->active_timer != &em485->stop_tx_timer, it might happen that
-	 * the timer is still armed and triggers only after the current bunch of
-	 * chars is send and em485->active_timer == &em485->stop_tx_timer again.
-	 * So cancel the timer. There is still a theoretical race condition if
-	 * the timer is already running and only comes around to check for
-	 * em485->active_timer when &em485->stop_tx_timer is armed again.
-	 */
 	if (em485->active_timer == &em485->stop_tx_timer)
 		hrtimer_try_to_cancel(&em485->stop_tx_timer);
 
@@ -1520,10 +1523,9 @@ static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t)
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (em485->active_timer == &em485->start_tx_timer) {
+	/* The TXEN workaround can call __stop_tx() from __start_tx(). */
+	if (serial8250_em485_consume_timer(em485, t))
 		__start_tx(&p->port);
-		em485->active_timer = NULL;
-	}
 
 	return HRTIMER_NORESTART;
 }

-- 
2.53.0

