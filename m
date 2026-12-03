Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258932;
	b=xuv/QH+95W9M//0e6+Fkcvb5L+Rm70Su+qic4RhlogK+Qhy0ixqTqmZlvSW923bFbSrB
	 iYeFynMVsT5GYJUKGrUuUxxqbSmLKbBlYp9jJFrIN6zwlakj8sH+Dhky3WMaOdsEymytR
	 p/7TKnmbgnNxHbxAjpNmYm0M3o3JOyiKR09S2B0uMGCTyrwtfkNC3Lj99J7Q9O33PRfTy
	 sC7ucMRdgBZTG1EjxLe50m7UuorWgrXCgdwwoSZiN08xUqPLFxG2/jEXdMppS4GDweQjp
	 Cqc0MfXGliNLSYb9s5gEzawjtDzt7rn8tnNZ2i3M1IxHOPvzR3IxS9/+y/1Zrmi+kvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258932;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=acsD355jsPdh8TdTQBNiKgt8e1YQHwJi6awBi0snayU=;
	b=wfLpQsgUJxq67jqTwEtKLfOyNWkrMgYhj/VIqnIgBwzM9iG7ycGL0/Hrc2c8irXz8nz3
	 gIfjhcDDP3eOBYoTuN1x2NZC2v/7bKiN0r2D6A0K+MhZ8rYwvzJ4ge+5i+dpmTtkr735D
	 gmiS9q2y0IIBiWMr8/ymoZ941pgXN846Q9utDp6+HDnPz3/UosfF9UdQi34b+RFCE5+cA
	 FIfMRBWFTJJ32aNhzsp+419O1bQjCFNiXvxDHAmuXHQWtK3e7YU9j1mgvho/rt+5OrG6M
	 G2wO8epX0lckXFKvYQxreoghKL0TEMPEpgIUYB0OETun7/GIvH+XINx1FW/r8+FKohg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E301B606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E301B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5adf7eacdso3684441c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:48:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258931; x=1796863731;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acsD355jsPdh8TdTQBNiKgt8e1YQHwJi6awBi0snayU=;
        b=zOyZFLHf9+kkdlmwXTe+1O8GUBsv7k1MTpqbhTARhEM2M/Xqqt+skYDblK6rQQNBg0
         TRfyX4DL48idgDkTQ5Y4EGKd9yLs0z2iYrpsFhZ9MXKUF9gaYDyanubQqIiIJhXgR2Pa
         D7AGJyue4px5p0uOrjZGED1DXV6lJhu5oTg1rHyd5K7TJyYWjZqfCCVElfMriIZ5NS33
         CHPmzOfzpn+vuR2eSw9SCyTch45ezJrCU45jm6IJx6VMGFhRjciMMx9S43JFv6hd+G12
         QodhnU2+WGiQEIEUnJNiTFg/M0AN5qwYBMNf5O/G8OdNKnZfQWOqkoCrLGQlkZ3gXTc5
         se/g==
X-Forwarded-Encrypted: i=1; AL+hErE8QdG9Vla8H6xF1fX29LOUFEygnjI13/a9fn9BDegkCif8jfvXfJsks291tBJEiVcMSpfD+iB+CAMinSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4qNNdcXct0FA3JTysx8zsfKY3z+lGvAtvsZPMXFgA9sGlc1z3
	6ADvFV89t8XRNxAUSuUUDDzwa3rxcBHinGfVbMlMFK1+82d1eL5ob/he
X-Gm-Gg: AZFdTZd6d08mhwd4PU2QwRdS7as7ioBW82GG6cEUhbG+nv/ijFORnlxZonoK0zOgyAS
	quijZO94Abt8x2aC+8v1wTQ1GeB9PGg0/ormJe1U0npfS5cRWS3bSUsYQH9OtVlOrK1FcVmNPk5
	cCdIMp0f6aNYCfmNgw2dwk8Y44quIM+nw0o3iM0CPJ2JBHM+X++b+tQcQjFC0wukTGZr9Q2eIo6
	PreL5c0AzWsHmHPLIchfzAdCsoIdbWWe/zqf5MDyHGqij4jv5J2ll3wbtMKxcxZLFezVJPd5NtL
	oPeWfqIYZb9rhFwpkzm9L3bfTySoEthyxDVAAMTzyJHqbk+y8nA8KRbs/XqCE25X7SFJuSU6JIJ
	HiTWsxu+8isCHePPOzo2XlOiZDtE7vAyn+qfOuw64cydmvFN/27wHGgC/IIgGAJjKWTcEndxImW
	RCTEGZJ7Reoz4n6T1NdKESl4Aabo63K1LH8KBVOeXbLvMBSOulkXtjhwGHi+CGgdO6D4nZu1DXI
	2bx13MIPzW0OSBo1DjRm/1hDLfEdg80kC3+LvvNRejIMfIsgozRwsVqXyYDkluPBvSySYlL2Txc
	TMqRgPhUTKJUO36Tc4MLQceIM9e9bICrqbe1vv1nRAlP9NZ+D5w=
X-Received: by 2002:a05:7022:b051:20b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b556912ca9mr45889424c88.40.1796258930682;
        Wed, 02 Dec 2026 16:48:50 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2602:feda:f390:d9f:513b:a385:56d0:4afb])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm95288870c88.1.2026.12.02.16.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:50 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To:
 Greg KH <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oneukum@suse.com>, oliver@neukum.org,
 Hans de Goede <hansg@kernel.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/3] usb: core: Close anchor capture-to-increment race in
 URB giveback
Date: Thu, 03 Dec 2026 08:48:47 +0800
Message-ID: <179625892787.5518.125698105951512215@kylinos.cn>
In-Reply-To: <179625891568.5518.7782041808979544421@kylinos.cn>
References: <179625891568.5518.7782041808979544421@kylinos.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

__usb_hcd_giveback_urb() reads urb->anchor at entry but only calls
usb_anchor_suspend_wakeups() after DMA unmapping and usbmon hooks.
If another thread unanchors the URB during that window, the anchor
can become empty with suspend_wakeups =3D=3D 0, allowing a waiter to
return and free the anchor before the giveback increments
suspend_wakeups and later calls usb_anchor_resume_wakeups().

Add usb_unanchor_urb_and_suspend_wakeups() to re-check urb->anchor,
increment suspend_wakeups, and unanchor the URB under a single
anchor->lock critical section. If a concurrent unanchor won the race,
return NULL so the giveback does not touch the anchor.

Fixes: 6ec4147e7bdb ("usb-anchor: Delay usb_wait_anchor_empty_timeout wake up=
 till completion is done")
Cc: stable@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oliver@neukum.org>
Cc: Hans de Goede <hansg@kernel.org>
Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 drivers/usb/core/hcd.c |  5 ++---
 drivers/usb/core/urb.c | 25 +++++++++++++++++++++++++
 drivers/usb/core/usb.h |  1 +
 3 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/core/hcd.c b/drivers/usb/core/hcd.c
index 8e8a5f59b319..0d7ee6b625bc 100644
--- a/drivers/usb/core/hcd.c
+++ b/drivers/usb/core/hcd.c
@@ -1630,7 +1630,7 @@ int usb_hcd_unlink_urb (struct urb *urb, int status)
 static void __usb_hcd_giveback_urb(struct urb *urb)
 {
 	struct usb_hcd *hcd =3D bus_to_hcd(urb->dev->bus);
-	struct usb_anchor *anchor =3D urb->anchor;
+	struct usb_anchor *anchor;
 	int status =3D urb->unlinked;
=20
 	urb->hcpriv =3D NULL;
@@ -1641,8 +1641,7 @@ static void __usb_hcd_giveback_urb(struct urb *urb)
=20
 	unmap_urb_for_dma(hcd, urb);
 	usbmon_urb_complete(&hcd->self, urb, status);
-	usb_anchor_suspend_wakeups(anchor);
-	usb_unanchor_urb(urb);
+	anchor =3D usb_unanchor_urb_and_suspend_wakeups(urb);
 	if (likely(status =3D=3D 0))
 		usb_led_activity(USB_LED_EVENT_HOST);
=20
diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index 5ecde5dc613e..d1d7ed6e9950 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -15,6 +15,8 @@
 #include <linux/usb/hcd.h>
 #include <linux/scatterlist.h>
=20
+#include "usb.h"
+
 #define to_urb(d) container_of(d, struct urb, kref)
=20
=20
@@ -197,6 +199,29 @@ void usb_unanchor_urb(struct urb *urb)
 }
 EXPORT_SYMBOL_GPL(usb_unanchor_urb);
=20
+/*
+ * Atomically unanchor @urb and increment anchor->suspend_wakeups.
+ * Returns the anchor to pass to usb_anchor_resume_wakeups(), or NULL
+ * if @urb was already unanchored concurrently.
+ */
+struct usb_anchor *usb_unanchor_urb_and_suspend_wakeups(struct urb *urb)
+{
+	struct usb_anchor *anchor;
+
+	anchor =3D urb->anchor;
+	if (!anchor)
+		return NULL;
+
+	guard(spinlock_irqsave)(&anchor->lock);
+	if (likely(anchor =3D=3D urb->anchor)) {
+		atomic_inc(&anchor->suspend_wakeups);
+		__usb_unanchor_urb(urb, anchor);
+		return anchor;
+	}
+
+	return NULL;
+}
+
 /*-------------------------------------------------------------------*/
=20
 static const int pipetypes[4] =3D {
diff --git a/drivers/usb/core/usb.h b/drivers/usb/core/usb.h
index a9b37aeb515b..362bfda497cc 100644
--- a/drivers/usb/core/usb.h
+++ b/drivers/usb/core/usb.h
@@ -20,6 +20,7 @@ extern int usb_create_ep_devs(struct device *parent,
 				struct usb_host_endpoint *endpoint,
 				struct usb_device *udev);
 extern void usb_remove_ep_devs(struct usb_host_endpoint *endpoint);
+extern struct usb_anchor *usb_unanchor_urb_and_suspend_wakeups(struct urb *u=
rb);
=20
 extern void usb_enable_endpoint(struct usb_device *dev,
 		struct usb_host_endpoint *ep, bool reset_toggle);
--=20
2.32.0

