Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632148;
	b=mKuS3UZFDG5w0tEGW9kWh9w8JgxcrcEagjQycHCIDp1li0ERKbeuUHB2rAN9aFdvde8H
	 GTjUOm8fb0gWBSQ1aPSnbDiF3Csey8LsKVYQ2h3TlWWnL4B1IMjRP4fRZ2sLFQwow0X+V
	 YuA9VL5UxX+2zUsMMRreWGPo4oCievpnHjI8856QaDTwSy4TPzpKkcGHXFgELeZ6Y/ZTy
	 WlJNgEPB03twlJy5Gs/XkQBRKkzjWlOihS98g/HSLT8EZ+WlGErPzyPGj0CJ4SJxOlyMw
	 Kf77QFMAuYhZRZAn7EUcSuRO5QIPAByXSZo3vvHm7dQX/vwhBdo11PhxtRDx7js75Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632148;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7Sud7zSIWZNeXto6CQf7SD4ifa8QpKIO2xz24m3x8qE=;
	b=hJecHBs7YhIBJB8VRlRKyQmu44cSCO7i8He1LIICCe6UKPjb9RAy44NlUY4u9LZnORL8
	 uWEBPOP1PVqG21D1LT4JMbsA37b5GdbUR3OOMbAHePbIt6XjotLwJ0zQb18xR8iIVkk1P
	 Sll8OLByl6XvxuOiSffhYAdAjWR8y9TfFN7gtSoEYFn/laHBMLGPYudES6lqr/muJuWhm
	 zng6XPbP6/WOuBLzyYpsJFxTwRMYhm7+cAuzRgjNU74qh7zpZwQb7CEI6gQTc2tl0UAOT
	 xN/adyg2TjesBRZBHsSIovP9apYQFS/CxvUgM998A5S/YZatDXpk0ZoQ0/8gJwFst+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UXnkQQ/S";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BA2606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14BA2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UXnkQQ/S
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a35df85cc8so338749f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796632145; x=1797236945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Sud7zSIWZNeXto6CQf7SD4ifa8QpKIO2xz24m3x8qE=;
        b=UXnkQQ/Sqcx/sIImgqPABytcpW29gbT/kcD9R52S/Xhz+GtJczkuMksA4MpwjwDD2y
         QboBp9yC2PmZbPzlClHDL8fUuRsHNc/wOeOx/DLxPwjjj2r5y0Zcr72SQwOaNniw1QDq
         TWEvDKSOv59R7tw1TUEqdNujX0pLKyjdrpk+thBS+lLpcKo7pnSxmuNE5e6t5fqh25B9
         NRM7d++U3GAFybYtt1j2kWlswYGBzJtTk74E/pZJVYEclNBC0x3AEbiN83Nq8gkpXcrr
         CPTz8fW5dT4jJ396BChMlhPcjhlD5N8nAOfb1uW5ebTakdthbsGTqKPcUQTNo7UThiZF
         rQQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632145; x=1797236945;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7Sud7zSIWZNeXto6CQf7SD4ifa8QpKIO2xz24m3x8qE=;
        b=GdnIgMlTaNzy6jq1G55smVtQaD03WaSbXuQh+k63vCgXAQADSrzgSFulBjqEmfzuQ/
         sMtAg+MRO1KCrPqLbwP6vlrngy0Z1ruzxmWmHQ0de6/vCaCBTuX6GdXQDKtWi53rr4k3
         fWLPVu6NepYcLe8ZZDYlSaT/cFKTckJS15FHslJqXsHdW1cSh/VCH0OPQoiLJGJ3kgPq
         guYkQvysYTj8YA1YOpbfsAD98p8tceA5tpc89le687PxcTxZxzKrG6+EgLiJFieqLFzG
         p/NpDJA4eJ/fEMLcGfZOEqklJaG0EiPdCUJ0wte4SAV9+WzRLM/3SXNKu1cPDXvAXlUu
         Raow==
X-Forwarded-Encrypted: i=1; AL+hErHWKTp8ixjTz4W1W6fyx19J9aInkZXz5XH0uyynhUfejWZRpA7BWoBOwb1yW6tUy0L0RoAvJ7XgI4kjliI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RphicTXi7TKgEsrtOmCjiB5PZYOx5oWA6o/u1BaLGBMt1zHqg
	YOMA28heQQu8rgl/wTZczjF+HxAtn87uMXD2Vq+ifFt3YDGEGJhHR3ms
X-Gm-Gg: AZFdTZfB/cQ45jE+3p5vstUK4kZNA+clmtVN3uyKatOCrrfc0E4aszd95nfw/H/a9nZ
	Dp5z50OqMYZAj/r9cfd54VuhVmqdyAo3i4AlCk6Pt+wO4pPNyRXXnmvaZBI+N6/nS5uAj9OzNS1
	kUejPdSi7Gf+HEnfH8KW6/2iOSzUo3nyt1lNKRbWuGUi7S4xi435iYjMA3+SRFQ5ZBiZOv+qIbT
	1XpfaXtJETRt25g0hOUGj/upbElSlddZU7UUgzgSylHqhtFtDhFRAf6DB2WHYNI45cr8DdsAQl2
	0TjigsRJMctN6oCw1RCeiD1oAYFZM9bMt/1BgVyuwFGzep0zBBjJHngAOsykgj6HD6FPZRjO8P+
	irasKWc5CfNREBg/8N58Di5TSWb6SXNKYpxWDEJaOJbnTepjNdiRt8erNNKBBlU55J72t8ax5bO
	hvMbvTmOjqqyWYS6gVDLxg1Sb2+sw6tduQEbfG5QOXcM7ZKGBLrbOGg12ng6Skm2xWKtzmwhQY9
	5TmF4m5/9Bxyo3yaU+ruI8rN7J17dUWPvHqRu8vDfoQyR5AQEruOp/hZkc+epq1maj4stfxswNO
	r5xktP/hNj/6kkUtudXtoNmYGCuOco6yB8lM+yUSlAhNezkCVCD3a82PC5vyyR6ME887he6cvGI
	8CF6+w7F69LcNyy61cw==
X-Received: by 2002:a7b:ce82:0:b0:4bb:a9f6:8bbe with SMTP id 5b1f17b1804b1-4bbf101fabamr93250145e9.0.1796632145496;
        Mon, 07 Dec 2026 00:29:05 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm278104335e9.11.2026.12.07.00.29.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:29:05 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net v2] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Mon,  7 Dec 2026 11:29:01 +0300
Message-ID: <20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the device is suspended, nfcmrvl_usb_nci_send() does not submit
TX URBs but anchors them on drv_data->deferred, so that
nfcmrvl_play_deferred() submits them on resume. Until then the driver
owns the skb in urb->context, which is normally freed by
nfcmrvl_tx_complete().

When these URBs are dropped instead of submitted, only the URB itself
is freed:

 - nfcmrvl_usb_nci_close() and the failed path of nfcmrvl_resume()
   discard them with usb_scuttle_anchored_urbs(), leaking the skb.
 - nfcmrvl_play_deferred() frees the setup packet but not the skb,
   both when usb_submit_urb() fails and for the URBs left on the
   anchor after that.

This driver was based on btusb and has the same leak that was fixed
there by "Bluetooth: btusb: free skb and setup packet of deferred TX
URBs" (in bluetooth-next). Commit 8a4d480702b7 ("nfc: nfcmrvl: Fix
memory leak in nfcmrvl_play_deferred") already ported the earlier btusb
play_deferred() fix to this driver, without the skb.

Add nfcmrvl_free_deferred(), which frees the setup packet, the skb and
the URB of every URB on the deferred anchor, and use it in
nfcmrvl_usb_nci_close(), nfcmrvl_resume() and nfcmrvl_play_deferred().
Also free the skb when usb_submit_urb() fails in
nfcmrvl_play_deferred(). nfcmrvl_resume() calls nfcmrvl_play_deferred()
with interrupts disabled, so free the skbs with dev_kfree_skb_any().

Compile tested only, with W=1 and sparse; I do not have the hardware.
The same fix in btusb was verified on a ThinkPad T480 with kmemleak.

Claude Code pointed out that this driver shares the btusb leak. I wrote
the fix.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Fixes: 8a4d480702b7 ("nfc: nfcmrvl: Fix memory leak in nfcmrvl_play_deferred")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
v2:
- Use dev_kfree_skb_any() instead of kfree_skb(), as nfcmrvl_resume()
  calls nfcmrvl_play_deferred() with interrupts disabled (Sashiko review).
- v1: https://lore.kernel.org/netdev/20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com/

 drivers/nfc/nfcmrvl/usb.c | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c7f2afe00..279601c66 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -6,6 +6,7 @@
  */
 
 #include <linux/module.h>
+#include <linux/netdevice.h>
 #include <linux/usb.h>
 #include <linux/nfc.h>
 #include <net/nfc/nci.h>
@@ -162,6 +163,18 @@ static void nfcmrvl_tx_complete(struct urb *urb)
 	kfree_skb(skb);
 }
 
+static void nfcmrvl_free_deferred(struct nfcmrvl_usb_drv_data *drv_data)
+{
+	struct urb *urb;
+
+	/* Deferred URBs were never submitted, so their completion won't run. */
+	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
+		kfree(urb->setup_packet);
+		dev_kfree_skb_any(urb->context);
+		usb_free_urb(urb);
+	}
+}
+
 static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
@@ -212,7 +225,7 @@ static int nfcmrvl_usb_nci_close(struct nfcmrvl_private *priv)
 	usb_autopm_put_interface(drv_data->intf);
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 	return 0;
 }
 
@@ -380,6 +393,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 		err = usb_submit_urb(urb, GFP_ATOMIC);
 		if (err) {
 			kfree(urb->setup_packet);
+			dev_kfree_skb_any(urb->context);
 			usb_unanchor_urb(urb);
 			usb_free_urb(urb);
 			break;
@@ -390,10 +404,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 	}
 
 	/* Cleanup the rest deferred urbs. */
-	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
-		kfree(urb->setup_packet);
-		usb_free_urb(urb);
-	}
+	nfcmrvl_free_deferred(drv_data);
 }
 
 static int nfcmrvl_resume(struct usb_interface *intf)
@@ -427,7 +438,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	return 0;
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 done:
 	spin_lock_irq(&drv_data->txlock);
 	clear_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags);
-- 
2.56.0

