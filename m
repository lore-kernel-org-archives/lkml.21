Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046170;
	b=xihX0GUrSBeBKaNhVH/EbXpQ9+dHD4qwa/I24ZCHuK3jDqwz+Nxu9+pe2Bn1+Y9dWWP/
	 WD5/rKDGvtJmjuaSeajPOn5yysT3I1UeDhKSqmbgBsTeM7jeTlpuMN3Xx4YK38jqXUwYg
	 DelmCejQjwb0Gp98FH8xZNdCF5wIRi1JTOwl4EtxESEyT+7eG4n02r3/NdYgBAceX3xvs
	 hIl2uFHJrKmMCE5t0KN7SeP17p+6FYHAn4898GOq3I8116gfSpMnrlpP3Cg6QSKLazTno
	 A2TuLpfyE2zTsDimIinvhtBmSxMXTNdPn5On4qGgKpFhGW/44iMyDvj/gXMkBQUkpZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046170;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MX5E/9bWsZfoqJXCXSlPpNeywDuCRLNSzZBxH6PE+C0=;
	b=IaMQtLFk/F42nJ72pWTVz4EWR/SHa837s+wA9I9G5wCw8d7I1hyVAIVZDlWKTfY00b4f
	 yFK+T7oA+UMeExiEVoZ09RpitO1k2Fdsn+6QiIWa5OdQMFaBMO/Q+daIni7NB0hGbCL6E
	 FzVsRdKrua+xvBqcR6ipuEjL4fSBjU8Q++81Y/273fUpxQaJz8u42CYpqrWnT4HWFU7mO
	 G+wpVK2s1FA5YzVOAx0rgQjExTH314CM2nRkBdEiHpjOiONtuvhaVnElE7/uz/0EhaRG8
	 Fnd9gxeevzAsKLpLXyLS9JXnRmWVZU79vvAK8wu/fea6kQRJ5qZaGWf9P1NIy6adoVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKodOL8f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B7E2606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B7E2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKodOL8f
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71b945cc4a6so2113649eaf.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:42:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796046169; cv=none;
        d=google.com; s=arc-20260327;
        b=phWLPY2rKn5UpMGiBnifkJsYLJJ0xC4nOGo/qVvj+d1w57nAN57jKKoQtpyUDXKeAI
         +ZFcuEVglK0Q+zAj0Cpwg4r0ZBzibusmf85hP7UGk4pfvxUAsqOJyYogDi4iBwplMIaz
         KjGIzJigctQ+NIkM8qB/4PCiSz4Cc2soCuqZbu3L/3CY/TIgsMGuwzdUoz74Vs/B8/dK
         CVSR8U8RRxPP+1Nw3m2zHfLV0g/Guf8Dd4LSNtTzxWraMkWMyLX76WR/3ytxO3x9e6Sj
         NIXW2M/ByHRdOhJpJVSkzsz2T4E4U7Kqs3tUNO6wL7exlkvdASkHTqx2BmOula7dEnnP
         j01A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=MX5E/9bWsZfoqJXCXSlPpNeywDuCRLNSzZBxH6PE+C0=;
        fh=QoFOZQuV1jXuaiAcWa9+6MTZtSHq7a2hgmF29geVRPw=;
        b=k9U2CMKURNKwscDqwoEsdEP0R2+DSBE9cZWb+127cTuHeOjRPIcmqrEcdryotQIjlY
         WVK7KqyWOpeTGpqVNFRiKbYK7/oO8QuAdcpclT/AYvuogR/ZO4wGznlCU4WEiCut9QRr
         7MZmsSOQV6LUPH1GB9RQU6xYzigr5Lt2WiUR5bEB3KupOZlksuH5D/tOywcIxfM02lAx
         CdnGoeSpRGTqBlKHTJ1g60dnkN1oskVGqE7d7te2Mc1gQocdwJV+DWn7mZvCVOxbmVtS
         I4/teEnopB7No5Ep+GzVdpG5ySTLDABoIb66Pea8a42WVI13KHhReTQgG4R8/0EkRfUk
         Aaww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046169; x=1796650969; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MX5E/9bWsZfoqJXCXSlPpNeywDuCRLNSzZBxH6PE+C0=;
        b=aKodOL8fixsMohOxlkY5yJ8RHCdYY7FIj45zRIAI0aFK4yot2E7gz3AZLtqGS/2yeq
         8Z7dZIlwCzP3Npoa84hXaa5kmsLmLUuTRCjew/o8x/KNDPPo68tMSRLuYG6e3kGCbzBf
         8in0+q1Q0mB+Qy8dPGaygVv8jiVst6QVKIpi227oXUluJtB2JfW3D3ph97aTyZonVUCP
         Whv/Y6YEjHV/yoXNDqGX0Y1pXoavj+0KBcCqlaIj8IgjOYf18iG1F+7LawZHY96DQTDg
         QkMNw5dMkXIJlDWNgQlpGgIp13ZuSYkLkeECY5mo3Px4SQbNTDCB+fomnq5rL+N5umkk
         NDhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046169; x=1796650969;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MX5E/9bWsZfoqJXCXSlPpNeywDuCRLNSzZBxH6PE+C0=;
        b=U1Qv4UcGbhaLgUm2oLsMaqPSC7MFNPwHj5N/xzJWfqHOK0gLM1OPZom96nln9dik0m
         GJtJj0FoPViNHmRKV57k8CPzA6RAFKN529NwuvMcdpURRYsfJo94EkZB76a5qCAT7Fom
         X1VGBoqlHPraLnvOALVD7xt4FYNaqpvUgJjwK8qRy6JuXp6i8fTN+NwXCNSRtNPlPhLS
         jTpMYexnYOcHXliDH3UTgPeW7osTNNXW+ysbRZ+ZvxibI2hbGbLwov12EM1nao2gaGKc
         l8O8GZKO4C8Otu9nWafD7VlkY3IwcekyrsbnNOP4cRbXC+MfZURwmvY3/52mqourdaip
         f3wQ==
X-Forwarded-Encrypted: i=1; AL+hErFjJhX+uF+MdsXvNW/1k3203xuKj4CT+qivny8d9fc28FJrFqOi6NNvfM/pdVfmWeogCtqGdrbwlbVfvFA=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AwiSArfZzGFs9bmQ6CNjU2J1d3xf+uHJ81Ue3LOXuXdaJ50Ko
	gB+bU0HqlcX2Csf+mmpxUhVav7+VsqHGnlnvYfR6rvRhNYgXShlWqyUsm+QBnEAR/WbTk+UM4ns
	mDQAA5c9VZWw7oq1Glgrr3pY+7FbfLuA=
X-Gm-Gg: AZFdTZfGnQEuSC+PvDI5dSmYZNZmuNsZtBEDH5oTPlgWc0QhDvnlujhsYd0ExoOdHVD
	NJ/q3EBsQ7WaznAvFM9AYnZegzSJ+0j7s0mScRfXr5o72sNpAXt1BmU73wQWk/RSEIOfZBMOp52
	EpZajfmYJGVi7QwePEhBmnkZR0h483ItOsJdjUcK8Yy3K25SWoSqt7EyL8vRH3+uPMd3qiIaNKm
	nDVg0YIF4VlfxI1quWak63HeS/3bzfQVk4tqGA1NfpsTubeq2BGk/8gkhvmjA+RkThgalBDSLlE
	jCSkNX3aiKB2JgGeb+foBlqvHyIEwq39L8FhVddqRr7l+h0ByjmrrOQxgqKPv1t7p1RxEpex2J3
	GBtTGmTxSAGSEFWJPU2lz+TE9moSwO6blynH0DzP4H0rxomgnY/MbJb6eF/+z0K3qeQ==
X-Received: by 2002:a05:6820:616:b0:71b:85a5:c1af with SMTP id
 006d021491bc7-71b85a5cc50mr14306191eaf.85.1796046169099; Mon, 30 Nov 2026
 05:42:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 05:42:48 -0800
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 08:42:35 -0500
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
Date: Mon, 30 Nov 2026 05:42:48 -0800
X-Gm-Features: Aa3M54rUDgPgS3OInMD3m__KoJRVrsY7TKHYEX_Rr-gr11v-kxWGRKEoxWW86CM
Message-ID: <CA+m4KrCZuQg5s==m8C5HPOJcT9ZzB0LhnEkbWBgP2+1NeunXSw@mail.gmail.com>
Subject: [PATCH v2 2/2] usb: typec: ucsi: gaokun: Defer missing USB events per connector
To: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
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
Changes in v2:
- Add Cc: stable@vger.kernel.org, as requested by Heikki Krogerus.

 drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c | 99 ++++++++++++---------
 1 file changed, 58 insertions(+), 41 deletions(-)

diff --git a/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
b/drivers/usb/typec/ucsi/ucsi_huawei_gaokun.c
index d4c66de48..9b51b60b2 100644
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

@@ -77,7 +80,9 @@ struct gaokun_ucsi_reg {
 } __packed;

 struct gaokun_ucsi_port {
-	struct completion usb_ack;
+	struct delayed_work usb_fallback;
+	unsigned long usb_fallback_deadline;
+	bool usb_fallback_pending;
 	spinlock_t lock; /* serializing port resource access */

 	struct gaokun_ucsi *ucsi;
@@ -102,6 +107,7 @@ struct gaokun_ucsi {
 	struct gaokun_ucsi_port *ports;
 	struct device *dev;
 	struct delayed_work work;
+	struct mutex usb_lock; /* serialize EC mode and PAN operations */
 	struct notifier_block nb;
 	u16 version;
 	u8 num_ports;
@@ -330,56 +336,63 @@ static void gaokun_ucsi_handle_usb_mode(struct
gaokun_ucsi_port *port)
 	gaokun_ec_ucsi_pan_ack(uec->ec, port->idx);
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
-	if (!num && expected == GAOKUN_UCSI_NO_PORT_UPDATE)
+	num = gaokun_ucsi_refresh(uec, GAOKUN_UCSI_NO_PORT_UPDATE);
+	if (!num)
 		gaokun_ec_ucsi_pan_ack(uec->ec, GAOKUN_UCSI_NO_PORT_UPDATE);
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
@@ -391,8 +404,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 	switch (action) {
 	case EC_EVENT_USB:
-		gaokun_ucsi_complete_usb_ack(uec);
-		gaokun_ucsi_usb_notify_ind(uec, GAOKUN_UCSI_NO_PORT_UPDATE);
+		gaokun_ucsi_usb_event(uec);
 		return NOTIFY_OK;

 	case EC_EVENT_UCSI:
@@ -402,7 +414,7 @@ static int gaokun_ucsi_notify(struct notifier_block *nb,

 		ucsi_notify_common(uec->ucsi, cci);
 		if (UCSI_CCI_CONNECTOR(cci))
-			gaokun_ucsi_handle_no_usb_event(uec, UCSI_CCI_CONNECTOR(cci) - 1);
+			gaokun_ucsi_queue_usb_fallback(uec, UCSI_CCI_CONNECTOR(cci));

 		return NOTIFY_OK;

@@ -437,7 +449,7 @@ static int gaokun_ucsi_ports_init(struct gaokun_ucsi *uec)
 		ucsi_port->ccx = USBC_CCX_NONE;
 		ucsi_port->idx = i;
 		ucsi_port->ucsi = uec;
-		init_completion(&ucsi_port->usb_ack);
+		INIT_DELAYED_WORK(&ucsi_port->usb_fallback, gaokun_ucsi_usb_fallback);
 		spin_lock_init(&ucsi_port->lock);
 	}

@@ -523,6 +535,7 @@ static int gaokun_ucsi_probe(struct auxiliary_device *adev,
 	uec->version = UCSI_VERSION_1_0;
 	uec->nb.notifier_call = gaokun_ucsi_notify;

+	mutex_init(&uec->usb_lock);
 	INIT_DELAYED_WORK(&uec->work, gaokun_ucsi_register_worker);

 	ret = gaokun_ucsi_ports_init(uec);
@@ -548,10 +561,14 @@ static void gaokun_ucsi_remove(struct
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
