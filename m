Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122361;
	b=E9NLBuNhZTQwljGs98zLD5LAqhuHm/3meOKUJUbflWCgHGAiUCYSrt5RsV0qhAdv+z6N
	 ztzP94suNrDKK6/bAPxZ4U6CAUdHC02m6SeIiSrI6dgN2KNm/MduYnvnTQoWW7HaHL5BZ
	 S9WdL4jP4t7UdzQuZ3DriwWWToG/f2h4A+AQBVNtA5IPfh0tP+3xWPCoxf3JTeCD9j5t+
	 B1BHi7CTLGU2JPbowtFkbWAQ2No+VcYAsDNboM2QctR+J1P607NrLUZsZTnVzyvbU943m
	 +9PC4zZR8btiXZNtZxd410IzBjU9Dnjfm0tZw0tFUSo9LY0/PYsscl8LZvUsi8ouaAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122361;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
	b=kbBYd/uw0ziVlgn51MIiSrIUr1113/Mzq9MWZhRIw8GEfJi9FS6HD7UWaYok98FghyZ6
	 66w29too9fSf3D1S7qxL1Rv43WteiikGYzH564UWdtGZWD1mW3pTkmt7rTQh9UvQgbbGO
	 zc4q6MW2o3UHcstFdBx28l0d4wxHE/P3g8AK3sJfjlWbUyZkHFEyO/oF/EEFiECkhxx3v
	 1ULtX3n2JiHFikZK4+kLlJEtsvF96tsHjhbOkt1agwVuT02gQHP7iMVWuParvCy/XX5UE
	 GwyyZlNrWlGCSsK/6PanUUjkwIwM3IRfnPFwVB7O7eYTTYyijaaTpkHhbqswDXKjfeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfla1zW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8198D606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8198D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEfla1zW
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4b5138f0991so5858273fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:52:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122359; cv=none;
        d=google.com; s=arc-20260327;
        b=WxJGtjXFiaViety7mUgXn9edFovoPTGUc8TRPHitlDcV9HnDx0axKjjCbjBRkfucsr
         XoK33C3JjdyRcvhhsyq2dsii75oR8NzVm/L4D5aoh8+hyRi42hNbEkqPVQrdvWl46Po+
         m1Fr8e4Lu+i0jAf07lM19VhxJg33g4bto6aeuEuRPf/W3rxZR0A0nNKm0Jpz3LCKE8tL
         8RPUbMvLw3O82gZhJb12sJUus+5nPNPxTPg1N94IpSnw3pMca6ftQrjtdkVI4EIQXvkJ
         5uYlFoGiNo6woPXXM0/B85hrtSneiimE01xruplyNGUQsSXgd32iyWoQWPxqU6m+F0Yl
         Erjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        fh=/lX6RBsrDbrdAiy+zic+B0wXAs5tJQRQPe9SyB+O7a4=;
        b=Lobkf2Tnmhh90Zj8vgSuzdfrk/dCqV+CKO2Zq9cMMWaoIPl2QC+iMe8WPbrSTpkO/I
         z2R51tC4u1oBbZSyPRkdpH+T221C79gzeFHwQLf/o39Aay9FjP4UCekhPdcfQlx4xcSH
         g68LjBxSfE8lp1fX5Fec75zYQEgxXJaL38kIY93BbzAl/+b6u6HFWsBxLyc4UH5Babq6
         G0zoSjH4cq4o3oSwa8dtfC/wSf0ljDZ+qva7Vtre0iAwYKBwels4ScWPOClzfh56Nkyi
         dFCCqrbUub4OIA202Pewx8hfFB2GXcetl14YyL/lUPLnp/Htn58QKCDFB/C9cfsBi/Fu
         utmQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122359; x=1796727159; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        b=NEfla1zWCYRnjuQiDIGWUeBITPGkXZBmZ+OMTNywgLB6BB//+sXVe8bokP0fu0EHka
         e14krFwuAfPRvH5Jfd48gQs9Fazl0SK4/DWFQ4oap86RMMn+PGVeZd5gvzqf3xPmySGc
         ksyUOtwAXpEtYZOxW1f2az+5Zz0nNKAYp2tfhP3GWPPbCAN+0auZkwOE92BH7sOExv2Y
         G/1RfZKjHo4B6SfZ1QKZ6DMNl98ubp5h2SR4Z8NjvD+SBQpPYiQNuHCxvdAkst/N7+D9
         QQMkLGfxmfeVoBrx4oXAy60u5OPTr/t2OZ/xN3L3m0QCgi3Z+7enLQVRQRLX7CvySIZF
         rj7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122359; x=1796727159;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QptSopVk+6fKBwRk9M7h3sHiwedRXMnhgEESj1AdXUo=;
        b=11tEJhWPdlNG+lmRvwtc2VgL948wYZgsR6jvdmYIe8bcNEqcwZpMFLjV9tTpHd1yJX
         ntpZGf5oNuYB0QxIXq9qq2wWFi0bZ6L+/laN5zoOFdUB8JSPsTU7h7BcOh0oPwvexKzP
         bywpzCkgziIqWA3iUXNcBE0Tcb4NfmFNZw8n+VuL+xNDrZ4U6RcYS3vtUnNWKQKz/3m6
         +mDtDk5PWLFghxEphU6ZnJ5tRL0ls/DG6AMP6JnP/usZrgClmMNqMf3oaYJobhibTxtw
         7SEhzGPqv0wWQOfDLrwWUJnEyA46Ws1wpHkZHc3YM2F6ika3InJLZ6rtCDdACv6qJOyS
         IJyw==
X-Forwarded-Encrypted: i=1; AL+hErHVIu5TU4Y+wyhqpYgJVKyAdWTbNRDBYbT9LmofikAijZWGFxdRJ/KBAz2CZDL5qL/PlG34zfXuuTbRV8s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8530ROGzO6SY1oIOwurA9NGlsz/e3hnL/JkHLxR+dQHNvuCvna
	+l8hdT5pVvHYtWWyHDitDH8YIVBohbvTZTWQq4mfsx8bMjmt55/HVG9B5AKvXzdUY5lm8Tgua8G
	Vmt9/B36xip7mzlWb0s4LosBKFfaUh5I=
X-Gm-Gg: AZFdTZcuoCpNzmdH87bSKXITvb6AQT6Y+kTxIglVzz/3P5VpkX/VCOeCh9n1bVr9YUZ
	j4s3Vzw2XtE7yjt8xue8uaC1reKw/ych7pl4dMRXLWHrU9b7QHYHCCLD31Sl4vPS2MzA8WL9djD
	BsasHGy5+rAPF6XJJ+vkVkX7+6GmlEpAzXF/kxjwxYE2m4KIqyLNLo2AhAWG/S8a6PupPCe+q3S
	yf4CYt27xPNvq+y/6oMrbpeoGAWseKhZOD4d6oPQh50QFRjkluDJcPFaSwqUYq9U0ZJ4VYntH2H
	uexbM/C9l7j7JeR31KdggcishDqeQRsTV8m7d+s1vcP/MhFPhyuDQnBNdiQuSz2M8LeIR9shx2d
	o6hSEJthVQQQrpSK45FxDhxEpwkgyeeCZIKY66OqzEu0KmivFkuyTu9uy90m39r7RaQlVJf6XMi
	F8IOVjA8JIMQs=
X-Received: by 2002:a05:6808:c123:b0:4b3:3e1:499b with SMTP id
 5614622812f47-57a095fcefcmr22212417b6e.6.1796122359565; Tue, 01 Dec 2026
 02:52:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 02:52:39 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 05:52:21 -0500
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Tue, 1 Dec 2026 04:52:09 -0600
From: Lee Youngjoon <getfeus@gmail.com>
In-Reply-To: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
References: <CA+m4KrCh1XOQ7GzVYtUYaZ43TzXbQBf7tzhypxwVi4Mr24qYmA@mail.gmail.com>
Date: Tue, 1 Dec 2026 02:52:39 -0800
X-Gm-Features: Aa3M54omwAYlFMEKwLZpYi1bR3O4EqokubbCr1hrV4Cop-yUBJDcvnNtrMB4PSs
Message-ID: <CA+m4KrAgvrdO6G584aB5MbzA1GssMjTxgNfw3QyW0M+1RyzHvA@mail.gmail.com>
Subject: [PATCH v3 2/2] usb: typec: ucsi: gaokun: Defer missing USB events per connector
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, platform-driver-x86@vger.kernel.org, 
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The EC IRQ thread dispatches both connector and USB events through a
blocking notifier. Waiting in the connector callback holds up the IRQ
thread that would deliver the USB event. The first USB event also
completes every port's wait, and those completions are never rearmed.

Schedule the existing two-second fallback on a freezable workqueue and
return from the notifier. Track each connector independently. A USB
update cancels only the matching fallback. A newer connector change
moves its deadline even if the older worker is already running.

Serialize mode updates and acknowledgments from the two paths. Stop
notifications and drain per-port work before unregistering UCSI.

Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 99 ++++++++++++---------
 1 file changed, 58 insertions(+), 41 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index ebb58d4f4..f60f3c299 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -8,9 +8,10 @@
 #include <drm/bridge/aux-bridge.h>
 #include <linux/auxiliary_bus.h>
 #include <linux/bitops.h>
-#include <linux/completion.h>
 #include <linux/container_of.h>
+#include <linux/jiffies.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/notifier.h>
 #include <linux/of.h>
 #include <linux/platform_data/huawei-gaokun-ec.h>
@@ -19,13 +20,15 @@
 #include <linux/usb/typec_altmode.h>
 #include <linux/usb/typec_dp.h>
 #include <linux/usb/typec_mux.h>
-#include <linux/workqueue_types.h>
+#include <linux/workqueue.h>

 #include "ucsi.h"

 #define EC_EVENT_UCSI	0x21
 #define EC_EVENT_USB	0x22

+#define USB_EVENT_TIMEOUT	(2 * HZ)
+
 #define GAOKUN_CCX_MASK		GENMASK(1, 0)
 #define GAOKUN_MUX_MASK		GENMASK(3, 2)

@@ -80,7 +83,9 @@ struct gaokun_ucsi_reg {
 } __packed;

 struct gaokun_ucsi_port {
-	struct completion usb_ack;
+	struct delayed_work usb_fallback;
+	unsigned long usb_fallback_deadline;
+	bool usb_fallback_pending;
 	spinlock_t lock; /* serializing port resource access */

 	struct gaokun_ucsi *ucsi;
@@ -105,6 +110,7 @@ struct gaokun_ucsi {
 	struct gaokun_ucsi_port *ports;
 	struct device *dev;
 	struct delayed_work work;
+	struct mutex usb_lock; /* serialize EC mode and PAN operations */
 	struct notifier_block nb;
 	u16 version;
 	u8 num_ports;
@@ -333,56 +339,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	gaokun_ec_ucsi_write_pan_ack(uec->ec, BIT(idx));
 }

-static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
+static void gaokun_ucsi_usb_event(struct gaokun_ucsi *uec)
 {
+	struct gaokun_ucsi_port *port;
 	int num;

-	if (!uec->ucsi->connector) { /* slow to register */
-		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
+	guard(mutex)(&uec->usb_lock);
+	if (!READ_ONCE(uec->ucsi->connector))
 		return;
-	}

-	num = gaokun_ucsi_refresh(uec, expected);
-	if (!num && expected == GAOKUN_UCSI_ANY_PORT)
+	num = gaokun_ucsi_refresh(uec, GAOKUN_UCSI_ANY_PORT);
+	if (!num)
 		gaokun_ec_ucsi_write_pan_ack(uec->ec, 0);
-	else if (num > 0)
-		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
+	if (num <= 0)
+		return;
+
+	port = &uec->ports[num - 1];
+	gaokun_ucsi_handle_usb_mode(port);
+	port->usb_fallback_pending = false;
+	cancel_delayed_work(&port->usb_fallback);
 }

-/*
- * When inserting, 2 UCSI events(connector change) are followed by USB events.
- * If we received one USB event, that means USB events are not blocked, so we
- * can complelte for all ports, and we should signal all events.
- */
-static void gaokun_ucsi_complete_usb_ack(struct gaokun_ucsi *uec)
+static void gaokun_ucsi_usb_fallback(struct work_struct *work)
 {
-	struct gaokun_ucsi_port *port;
-	int idx = 0;
+	struct gaokun_ucsi_port *port =
+		container_of(to_delayed_work(work), struct gaokun_ucsi_port, usb_fallback);
+	struct gaokun_ucsi *uec = port->ucsi;
+	unsigned long now;

-	while (idx < uec->num_ports) {
-		port = &uec->ports[idx++];
-		if (!completion_done(&port->usb_ack))
-			complete_all(&port->usb_ack);
+	guard(mutex)(&uec->usb_lock);
+	if (!port->usb_fallback_pending || !READ_ONCE(uec->ucsi->connector))
+		return;
+
+	/* A newer connector notification may have moved the deadline. */
+	now = jiffies;
+	if (time_before(now, port->usb_fallback_deadline)) {
+		mod_delayed_work(system_freezable_wq, &port->usb_fallback,
+				 port->usb_fallback_deadline - now);
+		return;
 	}
+
+	port->usb_fallback_pending = false;
+	if (gaokun_ucsi_refresh(uec, port->idx) > 0)
+		gaokun_ucsi_handle_usb_mode(port);
 }

-/*
- * USB event is necessary for enabling altmode, the event should follow
- * UCSI event, if not after timeout(this notify may be disabled somehow),
- * then force to enable altmode.
- */
-static void gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
+static void gaokun_ucsi_queue_usb_fallback(struct gaokun_ucsi *uec,
unsigned int num)
 {
 	struct gaokun_ucsi_port *port;

-	if (idx < 0 || idx >= uec->num_ports)
+	if (!num || num > uec->num_ports || !READ_ONCE(uec->ucsi->connector))
 		return;

-	port = &uec->ports[idx];
-	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
-		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
-		gaokun_ucsi_usb_notify_ind(uec, idx);
-	}
+	guard(mutex)(&uec->usb_lock);
+	port = &uec->ports[num - 1];
+	port->usb_fallback_deadline = jiffies + USB_EVENT_TIMEOUT;
+	port->usb_fallback_pending = true;
+	mod_delayed_work(system_freezable_wq, &port->usb_fallback, USB_EVENT_TIMEOUT);
 }

 static int gaokun_ucsi_notify(struct notifier_block *nb,
@@ -394,8 +407,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 	switch (action) {
 	case EC_EVENT_USB:
-		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_ANY_PORT);
+		gaokun_ucsi_usb_event(uec);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -405,7 +417,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 		ucsi_notify_common(uec->ucsi, cci);
 		if (UCSI_CCI_CONNECTOR(cci))
-			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
+			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));

 		return NOTIFY_OK;

@@ -440,7 +452,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 		ucsi_port->ccx = USBC_CCX_NONE;
 		ucsi_port->idx = i;
 		ucsi_port->ucsi = uec;
-		init_completion(&ucsi_port->usb_ack);
+		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
 		spin_lock_init(&ucsi_port->lock);
 	}

@@ -526,6 +538,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
 	uec->version = UCSI_VERSION_1_0;
 	uec->nb.notifier_call = gaokun_ucsi_notify;

+	mutex_init(&uec->usb_lock);
 	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);

 	ret = gaokun_ucsi_ports_init(uec);
@@ -551,10 +564,14 @@ static void gaokun_ucsi_remove(struct
auxiliary_device *adev)
 	int i;

 	disable_delayed_work_sync(&uec->work);
-	if (uec->registered) {
+	if (uec->registered)
 		gaokun_ec_unregister_notify(uec->ec, &uec->nb);
+
+	for (i = 0; i < uec->num_ports; i++)
+		disable_delayed_work_sync(&uec->ports[i].usb_fallback);
+
+	if (uec->registered)
 		ucsi_unregister(uec->ucsi);
-	}

 	for (i = 0; i < uec->num_ports; ++i)
 		typec_mux_put(uec->ports[i].typec_mux);
