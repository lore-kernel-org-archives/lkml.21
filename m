Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046151;
	b=FT959H6IABAoN6XdVvjz5okpn8C0cxFWpbUV2I2RaquP7K9kQ2TLCX8gSSs3YUPxyrC6
	 GT7p2WfmoMFYuba2DMKDnO1CmAPwDa8Ph6OiGBJhNANlZB7XHXllALMiX1Ok0HBeGa2Z8
	 EZiAF491kH3kjgpv9VDISyiapll6MomsnomQvmrZKXc7ykcKr/wx7Crw6+yEHYQjEXZXi
	 S6IofXYNJQqPjYhOxWTSY0+eJwGqajjAYT8309hRxsE/dT3L6zrj3NJF2nD6D3HK7gQmT
	 ek+0jHPl/zAaHMpCdX11X/FNaqSNVoW7jcQWu6aDzHVA+lLe0r9iJTNKoHDM0WcCkFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=vvOQFrTEP7JsSbeOOj8yDk9e3IwPgYLtkGGdjFlpNLw=;
	b=ArNeLrxpNmlTiVrO6nO8/95F/LRpGOfvNeTtkwaYp5i3Dhy065zEjmz6SQqel25tp93J
	 Jwpqkw5eLEyDj84dFxpkZTyC1WpdpooXUV/sZcKe6+hZ0CvNgKkjse3x2WZeus/d1s8hG
	 TyQ/mL8rZAp7cq9xA+qWOLuXJYZNiJbvcQcx4eGnptu4fgx3BCLo2YS0G8slfyTQNefyD
	 1DTRCrfCsMoeY1CLcuHQLL1LH66Btbl2Q+PZ213mEZqgXLjkLwNQn/g4KGUFrVWm0RjvM
	 Yh2K0xYERPb93iZKPjZYCY0A1NzKIZEyXabkJ2E8hXmf2/eLdDiOyGwwqDPXqkzLxfA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJPVXUN+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69351606A683
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69351606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJPVXUN+
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71ad047710aso6552175eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046150; cv=none;
        d=google.com; s=arc-20260327;
        b=YxVn/E8qOIdozrk3ZNebXJKq4qCQf0xl+gZllhas/FKuiiPjgbjPlTs4saycep27Tq
         4scCsBq68RibvR+lr3Gm92MCt9d0u06dutAFuGsorK3ELaVk/fbG8Su1YSG+RHFYeaYj
         CiHOWm4QMk88zpZXGxh5rXQaMbF9JsiyQy0tpXEOHrHJcB0ual32uVLRvG1lEcQEhU8v
         kyHYezYsq5tR7B8AAmBj0iM7hDl3opALOcwAvvy9Q/3XkAXG6lOiq2OtFxGDSXSWLRA/
         4hOrHV4/LccFMx28HqJG0K9AkWofauiwne1047wBMAUujStgwLlVtZGxIweYZ7YBJlUr
         Ygmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=vvOQFrTEP7JsSbeOOj8yDk9e3IwPgYLtkGGdjFlpNLw=;
        fh=aDXtAOSwBUhVS1kxW4uXNBY5ureuS2WIKWmtP1GWqVM=;
        b=TVcuWWnSxwIx/oKLKn757xswfS6W/JXaRrZCUUPw8lIX8sT0UkXA8JaSmpeXBCUDqe
         B4pI239PuUW7bdyZl6zANw0aJThzv0jHq6WaWUvb4U9rd6Bi2jGyBv73Y9UY/9oOuXT9
         PfFVKkN9X1welNoKVzzY1HsWpy6VKbQ0yCVIEBmVTAjCQCatQsMOXt+MvKjXhoqWvxud
         e2xFdB09jCvdr6bX8BAeBu/Gmly0TFUzF4YPbuujQb1pplbAVtTJiKtREqfXabxuyt0W
         AXf0PcU44h01gJhdyXb+UIzu+OEpmW92K4rJeT8N7ExGnkU8Zo/4WPnTUm2Ta3aC7WvP
         OLQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046150; x=1796650950; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vvOQFrTEP7JsSbeOOj8yDk9e3IwPgYLtkGGdjFlpNLw=;
        b=PJPVXUN+LYi8DFGkYAzPoyaPBSPoxREVoFnIyP+O271VkPukX2+I7zOItf83fNRmWU
         AVfWvVoEaMwuL2hSeab2tW5NFOj+0dUZMWMQpuq0eQ7ErnFDy8XbE1L+dvatZwmYoNYi
         213mYwgtKCeWPb1U0Nl8usqsMb+bMIukg5ApZRLmb6c+e4S6hLY+iHhdBhSD3nyTF7nf
         UV+A0tdn2jhiWktavehHcb/gh2+ObePM6X/nzKStIULBT9/omgNUQq1ploikoj00Uc6s
         U3Lrw4PBnf0y0rZgcY+OypRMS7Ny1zKCvJjlyuZl0XqEIwl3UShPlCZ03wUSrr/RaNHq
         ui0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046150; x=1796650950;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vvOQFrTEP7JsSbeOOj8yDk9e3IwPgYLtkGGdjFlpNLw=;
        b=I51DYBsVh1jEIkFCeaXJPd1sPeW7PGEyUpUSeIdQcrtpv5FMoS/WTZzYEd4LMbplwI
         peSg8ndQeKPrM+JWmBCMhoXptOJ8udv4F1t7LAiDFgwn83+Mb9LMxaQYuswDDJQnL9Av
         rUEwYuRBSq1Gg4Hbo0AG491KwJefZJoOQ0DUP2Zht2HVaoo9PW3TCUTWebeVmPUiI777
         zm6N/o7Qf+3tqoGOYDh0ZNIqdkbbu50EJVdH5uyvVKDIkpQZS0mFyHoxE2z381k7G18G
         D1lj7M1QoTFiRi8NExp1BrD9sgISJfgid31cCX3pryFHiP/iSGlZjJkhM5wz0VoV3krx
         IKxw==
X-Forwarded-Encrypted: i=1; AL+hErEN20KvMo3Os8V+ksiv+iSGjOydlqwCHcwFMcKOr/abGlj7U9NKcxVEcTI7wZA0h7TjRbfFbOcWVsFYJq0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8H2V74wsA1b0uhXG5eqOzGIkF8JLpo73OLUIPwcU1CYVRDJFgZ
	BJrelujK3AW5Jm47YaZbOkDQ7v+HxFsuFAOpgdTpno6Aqqwwlz75v3LQwKhCLdC0uurzls03DIN
	IOL9ybgUOUYlwMWwYjsI4mNeMHdGp7a4=
X-Gm-Gg: AZFdTZfjE0GDyLISyPWim5qkBPw0R9KfB3E4fN+37CjougxJO/1GW9S+QeUdehdalIG
	KEKbibHgywUE0T2KPas412aC5MpuP1uh98I2ocWuXyYfLYfGmWx+WIlQ1ydq1zWvyr1BcJLZpuh
	n/aq/grtaPGCAGQQ0dOhYKvIZNaLQjUlYEvLTwG/Io7TYkUhcG5oLcG2CF2pgjlwJqWSaaYflxH
	q5yGgS1JZ3ijptp9/xSYCQnIKPlB+kxDmRxWdDSlFmHV2afTxM0LmQzFVuQDdpWap/3k8dJgSYr
	YJ8qGUvzyFCRj9U942KvrGGHW3KWDvXix+2i905aQBo3DbIrIRVwPB7lx8fOziqCqIUnK8HDyjW
	FZAJiSBcMZ4PpPVxViAnQiehFW92kszDrA6P1yxUk7sSgBSfA9YQ7rBwf4tkTRgB7RA==
X-Received: by 2002:a05:6820:2088:b0:703:10f3:89e4 with SMTP id
 006d021491bc7-71b3950c467mr27018149eaf.42.1796046150257; Mon, 30 Nov 2026
 05:42:30 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 05:42:28 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 05:42:12 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: getfeus@gmail.com
In-Reply-To: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
References: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
Date: Mon, 30 Nov 2026 05:42:28 -0800
X-Gm-Features: Aa3M54pOPQGHSoLWs4yCMQdh7G4covKqg50jjNUM_hvMpVKm-Cz7PLsq9dA1Rsg
Message-ID: <CA+m4KrC3o4oaxYxm_BAhBoRmb8n6bfaub7+W5stkYBX1-3N70g@mail.gmail.com>
Subject: [PATCH v2 1/2] usb: typec: ucsi: gaokun: Distinguish empty updates
 from EC errors
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A failed port-register read returns the same sentinel as an empty update
mask. The USB notification handler then acknowledges an update even
though it has no valid register contents. Refresh also overwrites the
port count that bounds the array allocated at probe.

Check the initial port count against the register layout and retain that
count for the lifetime of the device. Reject inconsistent counts and
out-of-range mask bits before updating a port. Return a connector number
for a valid update, zero for an empty mask, or a negative error.

Keep the empty acknowledgment for a genuine USB event. When handling a
connector timeout, consume an update only if it belongs to that connector.

Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
---
Changes in v2:
- Add Cc: stable@vger.kernel.org, as requested by Heikki Krogerus.

 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 55 +++++++++++++--------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index 56f8bbab9..d4c66de48 100644
--- a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
+++ b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
@@ -273,23 +273,29 @@ static void gaokun_ucsi_port_update(struct
gaokun_ucsi_port *port,
 	spin_unlock_irqrestore(&port->lock, flags);
 }

-static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec)
+/* Return a one-based connector number, zero for an empty mask, or an errno. */
+static int gaokun_ucsi_refresh(struct gaokun_ucsi *uec, int expected)
 {
-	struct gaokun_ucsi_reg ureg;
+	struct gaokun_ucsi_reg reg;
 	int ret, idx;

-	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	ret = gaokun_ec_ucsi_get_reg(uec->ec, &reg);
 	if (ret)
-		return GAOKUN_UCSI_NO_PORT_UPDATE;
+		return ret < 0 ? ret : -EIO;
+	if (reg.num_ports != uec->num_ports)
+		return -EIO;

-	uec->num_ports = ureg.num_ports;
-	idx = GET_IDX(ureg.port_updt);
+	if (!reg.port_updt)
+		return 0;
+	if (reg.port_updt & ~(BIT(reg.num_ports) - 1))
+		return -EPROTO;

-	if (idx < 0 || idx >= ureg.num_ports)
-		return GAOKUN_UCSI_NO_PORT_UPDATE;
+	idx = expected >= 0 ? expected : GET_IDX(reg.port_updt);
+	if (idx < 0 || idx >= uec->num_ports || !(reg.port_updt & BIT(idx)))
+		return -ENODATA;

-	gaokun_ucsi_port_update(&uec->ports[idx], ureg.port_data);
-	return idx;
+	gaokun_ucsi_port_update(&uec->ports[idx], reg.port_data);
+	return idx + 1;
 }

 static void gaokun_ucsi_handle_usb_mode(struct gaokun_ucsi_port *port)
@@ -324,20 +330,20 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
 }

-static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec)
+static void gaokun_ucsi_usb_notify_ind(struct gaokun_ucsi *uec, int expected)
 {
-	int idx;
+	int num;

 	if (!uec->ucsi->connector) { /* slow to register */
 		dev_err_ratelimited(uec->dev, "ucsi connector is not initialized yet\n");
 		return;
 	}

-	idx = gaokun_ucsi_refresh(uec);
-	if (idx == GAOKUN_UCSI_NO_PORT_UPDATE)
-		gaokun_ec_ucsi_pan_ack(uec->ec, idx); /* ack directly if no update */
-	else
-		gaokun_ucsi_handle_usb_mode(&uec->ports[idx]);
+	num = gaokun_ucsi_refresh(uec, expected);
+	if (!num && expected == GAOKUN_UCSI_NO_PORT_UPDATE)
+		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
+	else if (num > 0)
+		gaokun_ucsi_handle_usb_mode(&uec->ports[num - 1]);
 }

 /*
@@ -366,10 +372,13 @@ static void
gaokun_ucsi_handle_no_usb_event(struct gaokun_ucsi *uec, int idx)
 {
 	struct gaokun_ucsi_port *port;

+	if (idx < 0 || idx >= uec->num_ports)
+		return;
+
 	port = &uec->ports[idx];
 	if (!wait_for_completion_timeout(&port->usb_ack, 2 * HZ)) {
 		dev_warn(uec->dev, "No USB EVENT, triggered by UCSI EVENT");
-		gaokun_ucsi_usb_notify_ind(uec);
+		gaokun_ucsi_usb_notify_ind(uec, idx);
 	}
 }

@@ -383,7 +392,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,
 	switch (action) {
 	case EC_EVENT_USB:
 		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec);
+		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_NO_PORT_UPDATE);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -411,8 +420,14 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 	int i, ret, num_ports;
 	u32 port;

-	gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	ret = gaokun_ec_ucsi_get_reg(uec->ec, &ureg);
+	if (ret)
+		return ret < 0 ? ret : -EIO;
 	num_ports = ureg.num_ports;
+	if (!num_ports || num_ports > ARRAY_SIZE(ureg.port_data) / 2)
+		return -EINVAL;
+	uec->num_ports = num_ports;
+
 	uec->ports = devm_kzalloc_objs(dev, *uec->ports, num_ports);
 	if (!uec->ports)
 		return -ENOMEM;


On Mon, 30 Nov 2026 07:41:58 -0600, getfeus@gmail.com wrote:
> Hi,
>
> Changes in v2:
> - Add Cc: stable@vger.kernel.org to both patches, as requested by
>   Heikki Krogerus. No code changes.
>
>
> On the Huawei MateBook E Go the EC reports UCSI connector changes (0x21)
> and USB port updates (0x22) on the same threaded IRQ. The connector
> callback currently waits up to two seconds for an event that this IRQ
> thread would dispatch. Also, a failed port-register read is handled like
> a valid empty mask and can generate a PAN acknowledgment.
>
> Patch 1 validates the EC reply before selecting a port or sending an
> acknowledgment. Patch 2 moves the missing-event recheck to per-connector
> delayed work. A real USB update retires only the matching recheck. The
> existing two-second interval and the first-set-bit policy for a real USB
> event are preserved.
>
> The IRQ wait and the mutable port-count bound were also raised in this
> earlier review:
> https://lore.kernel.org/r/20260607214621.9586A1F00893@smtp.kernel.org
>
> Testing was done against usb-next, building an arm64 Image and modules
> at each commit. To exercise the firmware-facing behavior without moving
> cables, substitute the D3 register reply at gaokun_ec_ucsi_get_reg()
> and capture the connector argument to gaokun_ec_ucsi_pan_ack(). For a
> two-port reply, use update mask 01 and port data 04 00 02 00. Queue a
> right-port connector change and let the timeout expire: there should be
> one D3 read and no D2 write. Next deliver a real 0x22 with update mask
> 02 and port data 04 00 09 19: the driver should process the right port
> and request an ACK for port index 1. A valid zero mask on a real 0x22
> retains the no-port ACK. These cases replay EC outputs on the host and
> observe the resulting firmware inputs. They do not emulate the EC's
> decision to generate a new interrupt.
>
> The two patches use the existing EC API. The separate EC transport fix
> is needed for the parent to report all short I2C transfers reliably.
> This series does not add speculative firmware ACKs or change DP training.
> The isolated series has been tested in host-side replay. System suspend
> and resume on hardware remain unverified.
>
> OpenAI Codex assisted with source inspection, the fixes, regression tests
> and drafting this series.
>
> Thanks,
> Lee Youngjoon
>
> Lee Youngjoon (2):
>   usb: typec: ucsi: gaokun: Distinguish empty updates from EC errors
>   usb: typec: ucsi: gaokun: Defer missing USB events per connector
>
>  drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 138 ++++++++++++--------
>  1 file changed, 85 insertions(+), 53 deletions(-)
>
>
> base-commit: 90d6263e867be7089b3d3323bef8d2accd327c77
