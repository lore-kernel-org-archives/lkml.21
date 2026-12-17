Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797541812;
	b=1POwilFigX8PwvBrbdzY4N7gLiVKjLHZ3sru4A+apxRup0ua8CVaHoxhfWEnW4L0Msf8
	 L4oVuV5ByEsOhBx7LfPcogdk2qBrEDZ+0J02qBEeh979ipXRrbzW5XAijID6Hi9g4W9B2
	 2MeGH2wfSgOS50+kR2la+a8grVR6n7i5JT7FIEze4uYM8zH+jIcrmyTiE135BkfmJzXag
	 mEN1KAh3q2BD9qFoArXeRrb0geYhrolTNlfRoCpet7DcD/5RvTQ52Jxo3xjxVKEioEo9X
	 rfSNCcyEq9Un0vwImC8E5zx5+tRzAJdwRApk2gfVe83I0m4aZsLV6TxP8bZuQaQtSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
	b=obC5WVBCmvCb2KqtABB2l1VKnKWk6ALM7QMRg80TbYZETAycXlvTGFhGQtl+FBAe9A0q
	 FE1xrqzPmWfRkg6D0lJJz0qTC1cIenRkuMBC2xS0FABfHureJBLT062sHjHgdmsD8DvHs
	 2szggxClhYawJt9XvN9nKMCHS+TXdt9EvpMOO4nQzDhCtKVFsHXcyT+8nekG6/GS40+oU
	 155GcWaHS7uJjJZvDQzJGKuI5MvaBK9G+g6BpWcscGBvZCxgTBx13EiTP4voNYX+7gyzk
	 1IHxryUfbBll8HX+jSg7cwQ+BN6Ci6gm9AZdjpJYC85gMJBtsVkAv5G1jkybFrBMhrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Dl/vr+b5";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37629606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37629606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dl/vr+b5
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b7839816d1so1660742c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 13:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541811; x=1798146611; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
        b=Dl/vr+b52Wmww+4jn5sNNi4Lfw9Pf60vf2ZdQfdDLCB9QS+yLCsq/WcsLZZBj+N4YK
         DQHm1jQHafXlTyLw+pEPQJLImMIXiTxJYKUEzy378qzdP2K3eUHy6GNE2hHInQWdEOBP
         +vjlgdok5z18VoV2A+uGkGApgkc08s8vHCZwo1xEhfXwnrO2K8YOvhupvow7DvJNCvQG
         GTh1hBg/9nSFJA1M0O1abgutDw2eF6P+0jttGTeK42wz5tiu8OC6uFmCvrvh2kPRhmSa
         n8Jcb8p+VoBECVA1r5zXRJI7Mo0OjdJN3b4WUhqmeC2AtUSxpe1VegbmQNAUhIPHNP+G
         mwZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541811; x=1798146611;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lAXBB7yhRd7qrmAv8GWCIsBYxWKms/hgkfcQi40aPos=;
        b=Z6K70q7ZR/hE95qBn618W8hLkmSLfkjuzUl/WXzyWeJlHeIfZ2QiTL9MklKVS0dFZJ
         KE08iiF+EeY+i2wIWAc8ZZPzQULHxcZu6ypU8sjpccZGqahmWAwDnEnlx4rKwqyq1wC/
         kxSqmq6xU0ztNaO9njNrkgyHbQvW4FdAjyijOx8SjxoIPijRchzmGVRh0W6k58NCawlj
         NyAhJdKF/aspdSRmXssSjvjzmGHygpyXUMDE98Mxs8ZfIw32bT29es8+UXtdaSM28shP
         6Mrea03IYi9futEVUsGG952O2qt4x4sgAl/Verd1N2FL6Qzo/GLr8It8tlK0hazIxCFq
         6tLw==
X-Forwarded-Encrypted: i=1; AL+hErE9uH3dys3G9AySCM1ATRwWnoOZ8JYDePR0vkIxfwwS+jYL3DD2kkvW+qnNUVPLJBoC9nTF5qFFAfJgBr8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHP1v44VaEiGlYtH2SBDbKXL9/rA2XXwPlz4ak/wbjSKyc1v6g
	f9EUsjzb5gtYY8bKnCpz3A4zxrWzqJpEcorC23QrZBP4XT0GFuUJr7e+
X-Gm-Gg: AZFdTZdfKBjBFwEdTwI/OIWpbdMv8P2EeHv5gF9O5n998eVKzqCn1B1jA03zoSQxp35
	AS+UCH9gt2n0o3QpgOsltWXrSY7fQHvxGajMg/uAjb+utS1iTAE7KdfcGwmugk1wAsde1VUpS5p
	LhmEGArBApjjrk7rb/eM1ueJNjyBDlIggBhISHqnlVAqE3bD6CizjrM154r8FiHqzOjv4rUtmc0
	5ly13jCX1v7dcM5Lt8TNEfFt2jmzAEAQ3xGH6jeQpawHohEq+cj2I+t/SCtNePJFitoGEE7+9fL
	SV2JAk5AfuLfparkAizB/Q/dUtkwJChwOuYYt4jm5sgPeOl2UAZ4Mi+nzCdSUooqkr7t37R6PQ5
	gQhNXWhE1u7O/Cu0osFTa4xdEZdQn9lvelMGk492dkF7DMmtA0W681ZCMZaqdlOjvRWhTiRgvU5
	ycGwoObWEhlXwx3HaO5lRNLyIj7T+LtXKM0t/1fGQSNODCu3Om7WpblPlv6KlsWkUvJGcKoaKMF
	rEP61vBH74eoEjbviWtOSGgCNvGibEFcgLiR+0rx5P1XIMHwSZ/mkgPRHSv+M+sJ+ObMhTi7SKR
	SweQpyEjSTIyOo8IwLjb7hT1NMIOweMTGZcAXezZ7fyrLwKn7sKi0hmfb1thGgwpRVMbagQ6LeF
	YExU9V7rc9JvPmKDYyHrspFOznyVZdqU+puiMhzl0rhjpDtWhrix8SSzVm8tFG2lgzwU=
X-Received: by 2002:a05:7022:b153:10b0:1b5:87bb:e4d0 with SMTP id a92af1059eb24-1bc0b86433fmr3120843c88.23.1797541811058;
        Thu, 17 Dec 2026 13:10:11 -0800 (PST)
Received: from elsa.tail30d8f3.ts.net ([2804:22a0:6629:3c00:b73a:1c88:ebf3:2484])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm20190371c88.1.2026.12.17.13.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:10:09 -0800 (PST)
From: =?UTF-8?q?Guilherme=20=C2=B4Elsa=C2=B4=20Coelho?= <gocoelho@gmail.com>
To: marcel@holtmann.org,
	luiz.dentz@gmail.com
Cc: linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ernesto.salvetti@tambosi.tn.it,
	=?UTF-8?q?Guilherme=20=C2=B4Elsa=C2=B4=20Coelho?= <gocoelho@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] Bluetooth: btusb: Don't use LE Coded PHY on Barrot 33fa:0010
Date: Thu, 17 Dec 2026 18:09:57 -0300
Message-ID: <20261217210957.1804194-1-gocoelho@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Barrot based USB dongle with ID 33fa:0010 (product string
"USB2.0-BT", bcdDevice 88.91) reports the LE Coded PHY feature, so the
default PHYs include it and extended scanning is set up on both LE 1M
and LE Coded. The controller never answers that command:

  < HCI Command: LE Set Extended Scan Parameters (0x08|0x0041) plen 13
          Own address type: Public (0x00)
          Filter policy: Ignore not in accept list (0x01)
          PHYs: 0x05
          Entry 0: LE 1M
            Type: Passive (0x00)
            Interval: 60.000 msec (0x0060)
            Window: 30.000 msec (0x0030)
          Entry 1: LE Coded
            Type: Passive (0x00)
            Interval: 180.000 msec (0x0120)
            Window: 90.000 msec (0x0090)

About a second after the command times out the device drops off the USB
bus and enumerates again. The adapter is powered on, scanning is
started and the controller hangs again, every 4 seconds or so, which
makes the dongle unusable as soon as bluetoothd starts background
scanning:

  Bluetooth: hci0: command 0x2041 tx timeout
  Bluetooth: hci0: Opcode 0x2041 failed: -110
  Bluetooth: hci0: start background scanning failed: -110
  usb 1-5: USB disconnect, device number 22
  usb 1-5: new full-speed USB device number 23 using xhci_hcd
  usb 1-5: New USB device found, idVendor=33fa, idProduct=0010

Set HCI_QUIRK_BROKEN_LE_CODED for this device so the LE Coded PHY is not
used. Extended scanning is then set up on LE 1M only, which the
controller accepts:

  < HCI Command: LE Set Extended Scan Parameters (0x08|0x0041) plen 8
          Own address type: Public (0x00)
          Filter policy: Ignore not in accept list (0x01)
          PHYs: 0x01
          Entry 0: LE 1M
            Type: Passive (0x00)
            Interval: 60.000 msec (0x0060)
            Window: 30.000 msec (0x0030)
  > HCI Event: Command Complete (0x0e) plen 4
        LE Set Extended Scan Parameters (0x08|0x0041) ncmd 1
          Status: Success (0x00)

The quirk is limited to 33fa:0010. 33fa:0012 shares the BTUSB_BARROT
flag but was not tested, so it is left as it is.

The hang with both PHYs and the effect of this quirk were first reported
for the same device and firmware revision in the Home Assistant
discussion linked below. The analysis of the logs, this patch and its
changelog were produced with an AI coding assistant (Claude).

Fixes: 7722d6fb54e4 ("Bluetooth: btusb: Check for unexpected bytes when defragmenting HCI frames")
Link: https://github.com/orgs/home-assistant/discussions/3759
Cc: stable@vger.kernel.org
Signed-off-by: Guilherme ´Elsa´ Coelho <gocoelho@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index df20d2d96..47d11db3b 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -4784,6 +4784,12 @@ static int btusb_probe(struct usb_interface *intf,
 	if (id->driver_info & BTUSB_INVALID_LE_STATES)
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_STATES);
 
+	/* Barrot 33fa:0010 stops answering HCI commands when extended
+	 * scanning is set up on the LE Coded PHY.
+	 */
+	if ((id->driver_info & BTUSB_BARROT) && id->idProduct == 0x0010)
+		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_CODED);
+
 	if (id->driver_info & BTUSB_BROKEN_HCI_TU_SIZE)
 		hci_set_quirk(hdev, HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE);
 

base-commit: eaf13bbb92d946ef0958202fdddc44febbfafd17
-- 
2.43.0

