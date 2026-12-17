Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517169;
	b=nO0dwUJ3yl743G3dndEcff8roL3JiLEYXjuugoQwNbrjJm6JRhhXXtsgZj/qm11MXWBT
	 Eul7oeWCI29ih7H+vLrMmd4+oXVE+YNSW2bWwlPEJt08yBxb4iTD/T7iUWBRZerAYBu51
	 S2r9MLOTzYArvofqGIIxuMJFuBIt1cOwE8Px8eTyP9eSiUqMHGtMPUGXwPOrtSusJvHi7
	 nbzpCUUznQSZ/K5rmONlClBdmOGqKikILlEKpkA8TWhmrbgF5Fz1Q3PhYoALe6hPo+a+f
	 SnUVm2N1uu6c67RR+mz+aMvvjjlC8sUg1F5bA1MnidoGHJolAVaGGo52W2es1oRBNSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
	b=DJnlcFIsgekNR5c5HMfJVxeC/IRNWKgMNiU9Q4TPjCDr83oOQnS8amo6ojORdz6dPnDc
	 ZOstgqVxJNp72ble5hZC/keqfhrqPy9NqId7em7TdRVm49ZoQVyWJOrI/RrVngTXKoDpB
	 ag0LnEe8em6dCf7ggzMu0157UQTJk+vEzIADF5U3nUlg7q4eUZBSNu/RkL+qxbW8/ONN1
	 8oj/zaxzup95qVgOP1kNMvFJlSoEkt+ET1c1UzKVmnl/R5X057kf7dwZOWbFfkfSbgA8O
	 zNRl8OzjSvz8hsoD8Xq8bxh8FvbuWEuqNPqwKkelIGec6Mns1614R3eyMTfzcPWBF4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmHrmoe;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F7E2606A333
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F7E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PKmHrmoe
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1010907c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797517168; x=1798121968; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
        b=PKmHrmoePiuJZSdjn6qpY8AnP6Pc5Tl8eWysC1N3GOWMQKQ+J2FbEGoeyC0G5xIMuF
         hUEGjF52gpMGKSSR9BxAUzw9HLG5cC2MJQUbBwYSXkzRZ+xaBS3Mhl1engjcBWagJfKg
         Rr5oV4KyEB94RFaJNDPPUTaaGFiIq9wpTQqmEWgnQ9/8sP8hSyb78waFTKW3oyGw9Z2L
         KdSMYywv2Aj6nF2KCmqokkSMz3+rq2F/Zz7ahZbjyjlxXByUgxJio5n58JUwrsr9nu0F
         qpoIC6Ec0ZR7wK6LpmjOpug5I7h+rHNOZkedh239n7toPTSN4+MSPAPsrklwOIjav5qW
         iw+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517168; x=1798121968;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XC626ijmDwxW02jbNV7qend1DEFPEbRiwIiv6/6yY5w=;
        b=t9QMQ6LU9zN7+Fb+j7jp0/Opyl1y8Tr8BZQVRWylg+fPeQUfpQBuElnhmhosEU0hlq
         9NRSeYDYKqVgWWeZZSVRig4xnfHctk3/QrNyZ4mSChiMklDZAs96ObI41UQ0U/xJwuvf
         RFd0bkKVAxwgstKVGW2THHxSebq1M1+dYwj1ToE18NlHO9fL4+J2pIzqPAH1EvISwgZ6
         OLKQF0VOd8FLNqtrod0t415QMtAze3zjING0ENjP0gEeKsYwI9c2Wg5FESBZ7dxUuF4/
         dy8SiVRMUGs2Vf2RHlzQyplXltQs6kp/A+m8DUcXVYsaJNCTQ25V0c5sV046RNLPyuGB
         6zoA==
X-Forwarded-Encrypted: i=1; AL+hErGkjXbdv1ZfDJe8AVUJzpLcuQVbin4AGb3eKxDbMG/R4NMU+X957YY0iM4taLYrpgSJYHabOMeNKi19I30=@vger.kernel.org
X-Gm-Message-State: AB4q+uHclqBOgubcS6UARDrgiex63SuJJIOyIWfIo8QAzNHPPnBEnSnR
	6uAawOmWrhE9M7IcpbAjBnVjv/RFDrtLmFU6YwPXnCbbKbD4VgOU4Rwc
X-Gm-Gg: AZFdTZfZ/OAKka+WNfmSNwhxW9VGtBpqwrj2bUqipzTWuHgIrPxPC1metv/wXr3YJEj
	0jmmF634fonT50rFLZr+RhTkx9Yro0V/p7RN1oZEUt1w0I5hwhLM3v9TFgaLXCtM2iY1+IxLyBm
	ku+MJELJO5TkB8mSxYX/3qyfkLpHlfqqxXs8sI0JAVFmlAHxaMZ/FVneVObhfKEhOcBw1m1Zj90
	GwDgJRwHRnjr2J5l9W/DL7jWLedWabrltuKaSWVCP7+BqTm9wJf4fi3GlSy0Mpd7qe48XHIS7DB
	kVsAJm6jRNj5p+ukAGbtgIZjfin5B0i03T6A6QyLwZGBw+y9MULunTlqfrr8HcMDJuEOLLucUXh
	ItXS6fKAZeB5yhEYCx7lofGlX8X0z0LSsJ6F4kxvdhNRn7jalEo5HZfLGRXraLSQVxRaMq4ssIw
	SB5nkNmjuUw+syJOEqHpEwXzspnNA3zIDfMWT2A7Z7URC04+92zsqeHATpHvdnY8HfmxmA57Ss3
	BWt6ZLJy0W+InwkCYz/jMkgEc3XIR4SijHnP3E/fnCBTS5bcruQygvx7BJf4nyP+sSNXcpRY1Zl
	n/NnhJQcmbwjRCrRXJ2C58CMJxK6Z/Nyy4pyr1/fgKsfR+AHcfrfpej0LHk=
X-Received: by 2002:a05:7023:c9d2:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1bc0c4e658emr1776055c88.31.1797517167674;
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm18051671c88.5.2026.12.17.06.19.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: =?UTF-8?q?Tomasz=20Paku=C5=82a?= <tomasz.pakula.oficjalny@gmail.com>,
	Oleg Makarenko <oleg@makarenk.ooo>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: [PATCH] HID: universal-pidff: reject non-USB HID devices
Date: Thu, 17 Dec 2026 22:19:19 +0800
Message-Id: <20261217141919.3926208-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

A /dev/uhid device advertising BUS_USB can match universal_pidff_devices[]
and bind hid-pidff without being backed by usbhid.

hid-pidff relies on usbhid's non-sleeping ll_driver->request callback when
pidff_playback() is called under spin_lock_irq(&dev->event_lock). With
uhid, ll_driver->request is NULL and hid_hw_request() falls back to
__hid_request() -> uhid_hid_raw_request(), which sleeps in atomic context:

  BUG: scheduling while atomic: repro_uhid_pidf/93/0x00000002
  Call Trace:
   __schedule_bug+0x58/0x70
   schedule_timeout+0x7a/0x110
   __uhid_report_queue_and_wait+0x152/0x1c0
   uhid_hid_raw_request+0xcd/0x280
   __hid_request+0xbd/0x140
   pidff_playback+0x71/0xb0 [usbhid]
   erase_effect+0x77/0xf0
   input_ff_erase+0x41/0x60

Reject non-USB devices with -EINVAL in universal_pidff_probe() and
hid_pidff_init_with_quirks().

Fixes: f06bf8d94fff ("HID: Add hid-universal-pidff driver and supported device ids")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 drivers/hid/hid-universal-pidff.c | 3 +++
 drivers/hid/usbhid/hid-pidff.c    | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/drivers/hid/hid-universal-pidff.c b/drivers/hid/hid-universal-pidff.c
index f1854cfe42d0d9..c471a693b0dc66 100644
--- a/drivers/hid/hid-universal-pidff.c
+++ b/drivers/hid/hid-universal-pidff.c
@@ -60,6 +60,9 @@ static int universal_pidff_probe(struct hid_device *hdev,
 {
 	int i, error;
 
+	if (!hid_is_usb(hdev))
+		return -EINVAL;
+
 	error = hid_parse(hdev);
 	if (error) {
 		hid_err(hdev, "HID parse failed\n");
diff --git a/drivers/hid/usbhid/hid-pidff.c b/drivers/hid/usbhid/hid-pidff.c
index 22951b7ecd174b..dab02a7c6a790d 100644
--- a/drivers/hid/usbhid/hid-pidff.c
+++ b/drivers/hid/usbhid/hid-pidff.c
@@ -1545,6 +1545,9 @@ int hid_pidff_init_with_quirks(struct hid_device *hid, u32 initial_quirks)
 	int max_effects;
 	int error;
 
+	if (!hid_is_usb(hid))
+		return -EINVAL;
+
 	if (list_empty(&hid->inputs)) {
 		hid_err(hid, "no inputs found\n");
 		return -ENODEV;
-- 
2.34.1


