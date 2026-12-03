Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796275999;
	b=dLoiBd91aEU3NhvD3ZZIBefNt7ByKMv3CeeA9NAtvCF1zbhRb2cT68PcAE+oTZMkFdFV
	 /utotES+234JgraO/u90R9VMDD5A1JUPbVdeyXG9FlQtUZsbNjG0+lsPpYvVtgYq/sntb
	 kwnrN6ovQW2GcJi+YETZbYGi+heGVekCS92Vj8fTTsLpx1aTBekZpgLSX1XQ2grxmpNB6
	 xxUxEttcQBxFVe2qPz+fta8IfVVxRjVMCGwpr/k1WqW8EthKZSxQiCkHdltFGY+9m+lVJ
	 PB+FZdS1Bosq26MoAEy0518hP13z1jjNQOws0cI45wtrfcRKWSHfyUxsdxHRu2k+FcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796275999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pFcyskzrwzAD2Sn9LqUTCzZ4cDg8afGKLxPky0fxFbM=;
	b=pSQkKezdkfG/ekm7v3QEieBRZjfNPu1rN6Cwp1zuW/R+VvvpIMiSlnxDrmmo1rBH8Hfs
	 LCO41n1OwLYCoVjCrDvvz6Bs++/SxvapHyuejdjIsDjz72JXDIpCweiGx2u5JouvKLeNa
	 9oI5rW5QtTYYzKC49SBnAgP/ZMr9SdSQ3jp9DrwZYpceY/NRRdTJkAQN66b8xfQuvX3o/
	 sWezMvlmZwWUqkDDwkD96FVp8fJOf/5/0UMO19iSgL31Wzm99Tu1EfG9byVZkU0+YaJ81
	 To2+RcOBfxCgDanMuOuJq0Y5boIaq/ZwX6EO5MlBEUYMEL1PBh0sWuxtVqPnmSwlyAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=insCfDZ7;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D251606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 05:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D251606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=insCfDZ7
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5adf7eacdso4071595c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 21:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796275998; x=1796880798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFcyskzrwzAD2Sn9LqUTCzZ4cDg8afGKLxPky0fxFbM=;
        b=insCfDZ76POfmb8zETwQxBrkd1nB2tVDy0HQD48bFmOVkRRZ532bcR2wEEohhGc8Aq
         CND8L1OuKC8WC0YdDaxfXHLwv7QBxadluWhRDXzflHhati3YSRY5tVnQ6DlyXArM6OeF
         E6WUXoTOLAD7cAkqs5XF99JOUQWvCLzFemzAxuqGn4iNeIb1VTzw1pUa8siYeEklvO00
         SPNqwAd1MGsgQJynqquqztLu9Fuyk1Gk3cIx08r+ARP62KJLmpsoj39HjeVi573P4xh2
         fgjOzQSVJYCrqMFwdeByjKVyWiD67HY3BScxamP5TJo7mIbuDSMPL1oQV9k9KCUIMWSX
         9uPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796275998; x=1796880798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFcyskzrwzAD2Sn9LqUTCzZ4cDg8afGKLxPky0fxFbM=;
        b=CN/BdeWhVHBtKhJKa679Ut8ATOYCcKsN0AO4tJ2HU2UZa7O90fUVcOj/reHdhtbUQE
         9XbSQncQFRMKoaGX397Rw1HsztPx57SgOLVxwzU5HtrllnjkX+OWBlRtDQD5yiEnPK8y
         XkwExos1d+r2nztPRltqATuA5QnoTxyI8Jb3BWt/tbAFYEnV/n/i1RCU7FLw/kygCwnH
         IZdY2avMHPZ/mw2UnFoRh8uu1jjw/i3USULYeOjW0kPcJIgVK5v3d3BbWTbyqbikORD0
         R2L7jRZxVJ6WIA18Sb5MqM8GvQVTMnPeRwqYlVNzJE6sI7WpX0g/YwTdSRxjUskQtEe6
         2P+g==
X-Forwarded-Encrypted: i=1; AL+hErE3iy7n2PaO9sCWhxlH5cEcnpZWznsYqhdaqL1vOQavs1sPauZLMh04hqwiJzcoqu3UJZX9qVFhPYBSNWE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+SZd/ZZLMi6CbmSuSvMxgYicMAZK6BSx6bfZ5O6jpB9ZZfAbTi
	BsXh6K6R+iotiu5QzXWRf6tDpwHZkhNTzRgQF4o5xOGL3Hu83dZjX3LG
X-Gm-Gg: AZFdTZdemjqn1CRcyEqY362hsbTowEbqXEhZ8FY3OvkRfpS+CwJRthXm+ZAfk3Thhqw
	uEzs1mBaTCucyYMFMXPQo6ZDLcYax3dyjNZSW7Owx0Okvjk1dZhErt6MX/t6KLiqJh6Xj/g1Und
	dxMfhza0Ov0aJZNmwtAf5awLnBuQfuc2xTqz51NKVVzQzUUcdAeE/rVyV03NbxfFuUbF2t6FQYF
	rPtV9v8VQzqQt6Vdokbfzi33HzwR1sstlt8qqqmif8TBOPGQNhVzIBY+uMh8mPPpw7ZS0pFuyjR
	zqmAilufqyX+ouCc8PVQPw0eILO558LkW9nTcdNgz+ElAPjOyknsBwSVC+1ve6Zr79K0oEaJa7S
	BR/X34H8H7LSUy5NnyorGH0WPyCE23Q7HvwhrqackYIv8FkUcZC1AhHt1Hn/ip7hi/JtsGXSj/v
	GEvSCzl9tOI//d4Vqu9AG3al+QixKd8SxOO915tDHO2qamHvaz9ASOMSojy4Vs+mJv9FHURShdp
	7eJizdV3iXuoSzB0vBTc091+qw2cJ+4bzZ5tuC1sTvYMauBBNf1aSAJETH99Gv2c+QRfJQOR/nB
	r5QymM2IPY0gSzeO6dYUU+Z0zqis80Q=
X-Received: by 2002:a05:7022:ea54:b0:193:9aa3:474c with SMTP id a92af1059eb24-1b56d7cf637mr33588410c88.21.1796275998121;
        Wed, 02 Dec 2026 21:33:18 -0800 (PST)
Received: from penguine ([157.15.89.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38747a7067asm572502eec.12.2026.12.02.21.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:33:17 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>
Subject: [PATCH bluetooth-next v3] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Thu,  3 Dec 2026 11:03:10 +0530
Message-ID: <20261203053310.7542-1-shindeswapnil028@gmail.com>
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
Content-Transfer-Encoding: 8bit

On Realtek RTL8723DE combo adapters (0bda:b009 / 10ec:d723), enabling
USB runtime autosuspend puts the USB Bluetooth interface into L2/D2
suspend while the PCIe Wi-Fi MAC remains active, wedging the shared
power rail across a warm reboot when Bluetooth is toggled off mid-session.
Additionally, btusb_driver omits a .shutdown callback, leaving Realtek
firmware active across kernel_restart() when Bluetooth remains active.

Disable USB autosuspend per-device for 0x0bda:0xb009 during probe (and
re-enable it on disconnect), set HCI_QUIRK_NON_PERSISTENT_SETUP so
turning Bluetooth off and back on mid-session reloads firmware cleanly,
and add a .shutdown callback to clear remote wakeup, reset active
controllers, and stop USB URBs cleanly on reboot.

Signed-off-by: Swapnil Shinde <shindeswapnil028@gmail.com>
---
Changes in v3:
- Shorten commit title to satisfy the 80-character gitlint limit.

Changes in v2:
- Use per-device usb_disable_autosuspend() in btusb_probe() paired with
  usb_enable_autosuspend() in btusb_disconnect() instead of mutating
  module-global enable_autosuspend.
- Set HCI_QUIRK_NON_PERSISTENT_SETUP for 0x0bda:0xb009 so firmware is
  reloaded cleanly across userspace Bluetooth off -> on toggles.
- Guard hdev->shutdown() with if (!err) after usb_autopm_get_interface()
  in btusb_shutdown().
- Confirmed across cold boots, consecutive warm reboots, and runtime
  radio toggles on RTL8723DE with stock rtw88 (no rtw88 changes needed).

Full dmesg logs and reboot state test matrix:
https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch

 drivers/bluetooth/btusb_main.c | 44 ++++++++++++++++++++++++++++++++--
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7d510c3..6be87d2 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -1018,6 +1018,7 @@ struct btqca_data {
 #define BTUSB_HW_SSR_ACTIVE	17
 #define BTUSB_WAKEUP_BROKEN	18
 #define BTUSB_RESET		19
+#define BTUSB_NEEDS_SHUTDOWN_RESET	20
 
 #define BTUSB_PROTO_LEGACY	0x00
 #define BTUSB_PROTO_H4		0x01
@@ -2157,6 +2158,7 @@ static int btusb_open(struct hci_dev *hdev)
 	}
 
 	data->intf->needs_remote_wakeup = 1;
+	set_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags);
 
 	if (data->proto == BTUSB_PROTO_LEGACY) {
 		if (test_and_set_bit(BTUSB_INTR_RUNNING, &data->flags))
@@ -4735,8 +4737,14 @@ static int btusb_probe(struct usb_interface *intf,
 		hdev->reset = btusb_rtl_reset;
 		hdev->hw_error = btusb_rtl_hw_error;
 
-		/* Realtek devices need to set remote wakeup on auto-suspend */
-		set_bit(BTUSB_WAKEUP_AUTOSUSPEND, &data->flags);
+		if (le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+		    le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009) {
+			usb_disable_autosuspend(data->udev);
+			hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
+		} else {
+			/* Realtek devices need to set remote wakeup on auto-suspend */
+			set_bit(BTUSB_WAKEUP_AUTOSUSPEND, &data->flags);
+		}
 		set_bit(BTUSB_USE_ALT3_FOR_WBS, &data->flags);
 	}
 
@@ -4879,6 +4887,10 @@ static void btusb_disconnect(struct usb_interface *intf)
 	if (!data)
 		return;
 
+	if (le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+	    le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009)
+		usb_enable_autosuspend(data->udev);
+
 	debugfs_remove(data->force_poll_sync_dentry);
 	data->force_poll_sync_dentry = NULL;
 
@@ -5105,10 +5117,38 @@ static void btusb_coredump(struct device *dev)
 }
 #endif
 
+static void btusb_shutdown(struct usb_interface *intf)
+{
+	struct btusb_data *data = usb_get_intfdata(intf);
+	struct hci_dev *hdev;
+	int err = -1;
+
+	if (!data || intf != data->intf)
+		return;
+
+	hdev = data->hdev;
+	data->intf->needs_remote_wakeup = 0;
+	data->udev->do_remote_wakeup = 0;
+
+	if (test_and_clear_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags) &&
+	    hdev->shutdown) {
+		err = usb_autopm_get_interface(data->intf);
+		if (!err)
+			hdev->shutdown(hdev);
+	}
+
+	btusb_stop_traffic(data);
+	usb_kill_anchored_urbs(&data->tx_anchor);
+
+	if (!err)
+		usb_autopm_put_interface(data->intf);
+}
+
 static struct usb_driver btusb_driver = {
 	.name		= "btusb",
 	.probe		= btusb_probe,
 	.disconnect	= btusb_disconnect,
+	.shutdown	= btusb_shutdown,
 	.suspend	= pm_ptr(btusb_suspend),
 	.resume		= pm_ptr(btusb_resume),
 	.id_table	= btusb_table,
-- 
2.56.0

