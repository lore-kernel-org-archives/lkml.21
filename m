Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196198;
	b=psJCHJXI+NdcJbxJB6W8rPAapzY7Xt68NNfYjzWC3ZaU1jsJiklKgEN0asXz6fslS4i9
	 ulaRhu1Oicq07ZpohbefNq7BXyb+TvznybKSG1MuIMBoIXB8fOQKRM5Qo+1IDSBjjrIL2
	 Uv5VB34jgaG0vrnmuL2z2EXnL9irlnAzcEq6ZU3dXo+wTWp38htlrKlPLUsO8IArxXouh
	 HhdqOZDh7ohDJDdFVNlZ6jWA+A0FtV4uONP7FpKJk6TWgXk6f0FOBHxSyOr5vEey/eqaD
	 WdpchCHbyIedGv0RXvgq0RD4pN7tzw3NejxG6vUI2S8REwjokn1frWuKQsJJErSw3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OLjUhVbT0RPfDDtW65rHkDqjiIvIqh2fydBvb/20Ot4=;
	b=JfLS3uZbZZ83jLIP55JTAKVI9ixvoQW1UvXs7s+teHNInp775WJkWw7/BSMPW0mGno3N
	 2ch1dwnKdkuaCQKeGaUcvyBzFCKy/7DRTdI4McD2cAuctUO5vFXq4g8TY5Ry9UFsabHzi
	 huishLH1qFzgkMujw7IwCb7EvUl2jmLjMZenD8Wa9//Etzp4R/+f0lYKMSnVaUGACELYS
	 z57ZIsV8O6OP78b0aNXk0k+PX3U29G9eyVNTSIsBQj2fCPHOMBYBMq/niQ608b5WlzsXS
	 ftN7pgzmFZTi8FWOkoPMk4QurfPYLUCRfjBjU0c0cdjYwpODrIHvlSIp3ROJGgSBlPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4Tsdozh;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2988606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2988606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m4Tsdozh
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1029007b3a.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 13:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196197; x=1797800997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OLjUhVbT0RPfDDtW65rHkDqjiIvIqh2fydBvb/20Ot4=;
        b=m4TsdozhGwdE+omjpEh4ohA3vogLSzVLgnM7qo3lPVIolSNsLfOlcr6g3HK/23R2Dp
         NSl6qvAuFoH/6OUh9Ew3NZqtfGgC/8fB8yxCagY9gzgJjAMNvystNFbna8PLJQ0T3mDD
         HSU/Pepz3U6GeRd7zAGa7c/in7LwgHZ2oydol0AwwJDWDp1kjvaufHfWIP3c4slFqyvT
         cijhR+U75hDOFetO4XNrGcAxXNHEamSNT5ljTLeKj2QQsrsX45o164C7Snoti339SnQa
         2jXJCoKiN2/oFE3jQF8RQf5tQs/sdR8xFvQYT/hi87omi1hThWFTwIAzl5sjQ6C9E1X/
         jskw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196197; x=1797800997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OLjUhVbT0RPfDDtW65rHkDqjiIvIqh2fydBvb/20Ot4=;
        b=egZW/jRCmRjNlxe7k+U26Hasd/RQxxrhmYl0Cs/Zy50Z3MWn2J9kBfdigm24tUe9qK
         Qtjt/KSyiEQkmu5M/nfOcjy3MCIIa+hdro1YttGuFclSRGkyvp+k56buGVgnfCRvS0bw
         CZzox6b3EcRIn/g17SrfzQhRN7b38lFFflh3I4rirx0sGfwBEjnTrDE8MHf/vnNWqACv
         G/EEpRzKFUZlQP9xkS8/hKQCkRjoQNUviBjCaiN+cv4ZlzNTk0RkRAlZ5Y2u54xip0QP
         rcbFH3u59oYSCAxunZ6DstGKEGYffKxckaGReCqLcNzA1ZPrWmbl9iVmHAQ6762frj7y
         dCSQ==
X-Forwarded-Encrypted: i=1; AL+hErHTyAokqT8KJkjPvYfXmqw55Pg58kRH341Ot4Bux7y/SkYA88kJMfJl0uzL/coi44uES8Plvfa39rztFks=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdTVuA8q5L7yVvD6WOUc1j7IiIS7pFj+a23vDIESb/6rduld07
	YoA9E1goBkqVAsWw+2puvpAEtVZb4lwMk4l1I+f5l4hlAieH505+b/Vb
X-Gm-Gg: AZFdTZdNyf/yzC8ZhGpAbfdvJIQrsX2Fym9IA6yf/98pippT7L1M0dABm8CC3bfnL9L
	mfiRt6qRbCXnMZEV1dTzceMQGbjIGTV0V7B5YsPOYRqg5dVLEF/wuJ/Sat20tUQxmE/MbTk6jro
	eK2pqX5luOyVswQDDIgpcaruyxEIx5OZU+ymy1rrnjCPZx0MczXWXd9bYxuqLbt6EZfRwUJigk8
	+YnLcBU3uXOdPnlGUlpG9yidUmzCVH5jXb0zg6NGsneA6XyLWrUIoMI5Tl+oBFVJM/M6NpdIIRl
	GoWfoOsovaaUF2Lj18Zp2gr2LMz3ZK8cbsiZeVU9rzgXkLbrw2RkpEFYYXhDlIAVpBrBQOifpM1
	JM/k1SlvXDXZnsJeTfEoDHYM/ZXlpIvQN4kNv/rgwsOl4IfJ7BhL1/IVsfNBMzeMGmIKol0xVxG
	Of+9dr3AUJa1eacwQLwtKBJXgK4U6GnE1g+5pSljLZmkVVjuEXasxqEawaNHlnLpMF893f6iNmN
	m/CiaKlSmOcE5cnhEZH5AwSJ5AoWG6MkbyNTrYFFAdRHxIQ++WKgj7Ta1D6oTRjTn3rygB9AVxG
	ryKHKMJ+GlhoLH0KMRF1ZPngESWiT6kvYIBF/5lsOza44g694me6ghHqIl+VK57NMbNfC0Ew
X-Received: by 2002:a05:6a00:1f04:b0:8e0:196e:9cbd with SMTP id d2e1a72fcca58-8e984bdcddemr3399855b3a.9.1797196197016;
        Sun, 13 Dec 2026 13:09:57 -0800 (PST)
Received: from penguine-hp-laptop15 ([103.6.186.223])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea89b082bbsm1447697b3a.29.2026.12.13.13.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:09:56 -0800 (PST)
From: Swapnil Shinde <shindeswapnil028@gmail.com>
To: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Swapnil Shinde <shindeswapnil028@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bluetooth-next v6] Bluetooth: btusb: Fix RTL8723DE warm reboot
Date: Mon, 14 Dec 2026 02:39:26 +0530
Message-ID: <20261213210926.10751-1-shindeswapnil028@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211183646.15826-1-shindeswapnil028@gmail.com>
References: <20261211183646.15826-1-shindeswapnil028@gmail.com>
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
firmware active across kernel_restart().

Disable USB autosuspend per-device for 0x0bda:0xb009 during probe (and
skip the generic enable_autosuspend call at the end of probe), set
HCI_QUIRK_NON_PERSISTENT_SETUP so turning Bluetooth off and back on
mid-session reloads firmware cleanly, and add a .shutdown callback for
0x0bda:0xb009 to clear driver remote-wakeup state, reset the controller,
and cancel pending USB work and URBs on reboot.

Cc: stable@vger.kernel.org
Signed-off-by: Swapnil Shinde <shindeswapnil028@gmail.com>
---
Changes in v6:
- Serialize hdev->shutdown() with hci_req_sync_lock() and temporarily
  clear HCI_USER_CHANNEL, matching hci_dev_shutdown().
- Cancel data->work, data->waker, and data->rx_work and clear
  BTUSB_*_RUNNING flags around btusb_stop_traffic() and
  usb_kill_anchored_urbs() in btusb_shutdown().
- Clarify commit message wording and note that S3/s2idle suspend/resume
  triggers a USB full-speed reset on wake and resumes cleanly.

Changes in v5:
- Rebase onto current bluetooth-next master.

Changes in v4:
- Scope btusb_shutdown() to 0x0bda:0xb009 so Intel, MediaTek, QCA, and
  Broadcom controllers are unaffected; leave untested 2ff8:b011 unchanged.
- Skip usb_enable_autosuspend() at the end of btusb_probe() for
  0x0bda:0xb009 so probe does not undo usb_disable_autosuspend().
- Drop usb_enable_autosuspend() from btusb_disconnect() so unbinding
  does not switch the device into runtime "auto" mode.
- Drop udev->do_remote_wakeup = 0 from btusb_shutdown() to avoid
  unlocked bitfield writes and USB-core wakeup bookkeeping drift.
- Keep calling hdev->shutdown() via BTUSB_NEEDS_SHUTDOWN_RESET even after
  userspace closes hci0: gating on HCI_UP or omitting the late reset
  reproduced the -71 / -EBUSY warm-reboot failure on 0x0bda:0xb009.
- Verified system suspend/resume (S3/s2idle) alongside cold boots and
  consecutive warm reboots on 7.3.6.
- Add Cc: stable@vger.kernel.org.

Changes in v3:
- Shorten commit title to satisfy the 80-character gitlint limit.

Changes in v2:
- Use per-device usb_disable_autosuspend() in btusb_probe() instead of
  mutating module-global enable_autosuspend.
- Set HCI_QUIRK_NON_PERSISTENT_SETUP for 0x0bda:0xb009 so firmware is
  reloaded cleanly across userspace Bluetooth off -> on toggles.
- Guard hdev->shutdown() with if (!err) after usb_autopm_get_interface()
  in btusb_shutdown().
- Confirmed across cold boots, consecutive warm reboots, and runtime
  radio toggles on RTL8723DE with stock rtw88 (no rtw88 changes needed).

Full dmesg logs and reboot state test matrix:
https://github.com/sudo-WearTherinG/linux-rtl8723de-driver-patch

diff --git i/drivers/bluetooth/btusb_main.c w/drivers/bluetooth/btusb_main.c
index c18844e..8c8b0cc 100644
--- i/drivers/bluetooth/btusb_main.c
+++ w/drivers/bluetooth/btusb_main.c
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
@@ -4740,8 +4742,14 @@ static int btusb_probe(struct usb_interface *intf,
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
 
@@ -4829,7 +4837,9 @@ static int btusb_probe(struct usb_interface *intf,
 			data->diag = NULL;
 	}
 
-	if (enable_autosuspend)
+	if (enable_autosuspend &&
+	    !(le16_to_cpu(data->udev->descriptor.idVendor) == 0x0bda &&
+	      le16_to_cpu(data->udev->descriptor.idProduct) == 0xb009))
 		usb_enable_autosuspend(data->udev);
 
 	if (data->proto == BTUSB_PROTO_LEGACY)
@@ -5110,10 +5120,55 @@ static void btusb_coredump(struct device *dev)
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
+	if (le16_to_cpu(data->udev->descriptor.idVendor) != 0x0bda ||
+	    le16_to_cpu(data->udev->descriptor.idProduct) != 0xb009)
+		return;
+
+	hdev = data->hdev;
+	data->intf->needs_remote_wakeup = 0;
+
+	if (test_and_clear_bit(BTUSB_NEEDS_SHUTDOWN_RESET, &data->flags) &&
+	    hdev->shutdown) {
+		bool user_chan;
+
+		hci_req_sync_lock(hdev);
+		user_chan = hci_dev_test_and_clear_flag(hdev, HCI_USER_CHANNEL);
+		err = usb_autopm_get_interface(data->intf);
+		if (!err)
+			hdev->shutdown(hdev);
+		if (user_chan)
+			hci_dev_set_flag(hdev, HCI_USER_CHANNEL);
+		hci_req_sync_unlock(hdev);
+	}
+
+	cancel_work_sync(&data->work);
+	cancel_work_sync(&data->waker);
+	clear_bit(BTUSB_ISOC_RUNNING, &data->flags);
+	clear_bit(BTUSB_BULK_RUNNING, &data->flags);
+	clear_bit(BTUSB_INTR_RUNNING, &data->flags);
+	clear_bit(BTUSB_DIAG_RUNNING, &data->flags);
+	btusb_stop_traffic(data);
+	usb_kill_anchored_urbs(&data->tx_anchor);
+	cancel_delayed_work_sync(&data->rx_work);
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
