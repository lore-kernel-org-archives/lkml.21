Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713177;
	b=qhPNW7MvW8IwL4MVXBhGADUA6Mtz8C6H86lRW2nilozNchINCmE0T1KO9WDLHV8XqEYU
	 WFWHsqc9l1Td5tLSRoY1ORfj4e2tf8FRz0noKYagzObBsYD0Yrh7D5oIwIrDy6osP68g/
	 Bg5yZcN4T7GD+qInfJfkW/bJBMEQuCDuS/VBZPPkll9obnOUwwtEbHAbVu76IIJUapHvH
	 yP+esp2sGcUoqloDjH8p7h//k1JI6XLDeCNcO5pz7z8msuT18n7QytEAMb28IYLdMtqyK
	 w3Y0BH+dl6vqu7eGTV07B80HgAh/Z1UaJI6SDc/IA7VRwhRZ8WUk+7CUFoLcbqIh4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=74+5lmrZTKQ+N+uF5XdcnOW+HDxhif3jttIhqktClQM=;
	b=Wq4gq5FathhBYyWbHAeqwWZLFp3dmLWi8mMkYFhRAFa0Wo0sbThpwG6qIOVEEqCderdr
	 EXdfgmHLKjbmDVKPNx+FbTJW9vi+Iw5Gdv/eVTYwEWB5YcAFY1pCBsVQ8TUNohdi6lUf5
	 yCZG2RGUqOvkHipJgc67jN8q13K198Y/jdSfJT0LYfriB4BDf4WFZCovgEmcAaetqiY6Y
	 ctLesloJX3T1Wp5fGngyAFmS76N5YXGnkEuxo5Jy0PWXYIhX1v4hirKRfAcW0ykguW1fM
	 1H6rL9Wru7OYhFDd0X+qHnpyW8k8++l0Phn6IEWSV8CP7EDf4AdHZDep+L++NU4pUbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAyuvrpW;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AE8606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 20:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22AE8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sAyuvrpW
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4eb52069387so215153f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 12:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797713175; x=1798317975; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74+5lmrZTKQ+N+uF5XdcnOW+HDxhif3jttIhqktClQM=;
        b=sAyuvrpWmK7mAaPgmvmwkUScOCRi220muI9t37rY/8hSaQb/W8BcQTsTKlGITIv0uD
         c/8nkd96ILi2LKvDR7E/UMuQ8mww0EC021nvvw9FtAcwl8tZ9j8DA6+SRjmPhoZ8x93V
         tCbdJ2JYqEpZT4gTkVYQPOOAHRxYxVasklZKkP3EiLL8wOc93GdZS0HC1kfSinzc/c7o
         zyJrM+i5dQkk+WtL0EuhfNTIANourTqVkwHhSsgLjjHvqaqn2HGPjysRr9+ZmeMPY+r6
         Gs6YEjiJvZ3RkX3b5CfxT4lZbF5LfM7aw6EDNvVCCrFhbwLEiFuwN0l9CenrIKeJHoiD
         d/HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797713175; x=1798317975;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=74+5lmrZTKQ+N+uF5XdcnOW+HDxhif3jttIhqktClQM=;
        b=Mk4zrN5RSdv/WMVV+zRYVS5RsLQPXHbO/DPfXM+7w3FdJSOT99BuQ6GzGHbXA57Tmb
         wFoJIP63DkaJ8BgpbBnCBGQHfPQnJBUzdadB7YH06KIkCbBp4lUE/MX+tfPY9QFUWDDi
         L1J1B0q6cxB5081M9FCnhcwp3tEaUtj6p7/Q/v4/E2xgEeCeDOLk602zuObcCMC1fs7B
         7NnNAZOZEBRI49/2xab6eUgSthav4/QjoKaIbaGY/dlFB/UkgimmCt0TudBlWH0Xdznn
         f/F+8zglFteaKxs59lyL6bNWrAB113S9hmoKYf3T88PcmIs1FeApss7YOzyqYhFwZiGg
         2uOQ==
X-Forwarded-Encrypted: i=1; AL+hErEp7DA0ZkKcVbtKelDQa2bKJzsxCaWvhR6gLiFs5NO2BiSvHJW7UrqHlq1TFvjPDegiQgJ8YcsrKoqZQ0k=@vger.kernel.org
X-Gm-Message-State: AB4q+uH31+/sOnfyfPHGhJPJJ+8hDlHj0RASqO21uxDuclTn3DChgSv6
	V5qVVXisWENCfnQ5vx7Iqrgj5QGkHeqSHInC7CWhCZeZ+3YxsPGJnyJR
X-Gm-Gg: AZFdTZfXyDuj/YUaq4Q2pD5BKri1fFNWnX6+X5p2oRb5i3mqDq09/rBeXzaLP9MD/Xg
	ESJxhign0AILy4ex5kGwDnL9cy2gl6STRKEitmL4QkcDoVMGXAt0Xelkos8oLHKEjV1ctVkALp8
	wcUierqHtanec8tEttMf2qvEi2Tcc0y7EBGQMhMNmJT9wKmexjXubFnuCkdMHhkwgdpM0mtgiEq
	CvSlgtdzR9ltiXTuOuDwBBvUhs963qMUKPwbw1w4rFv68u7lBDW9xUqIbDwcPCSZ2+W5shgJSyE
	kqOjIczp8WlcBzw48m2ra7G48Vq9Br17LqnI9DXpygCDQtHgJ+B/Cp/1iTX0b+ZrZcafshVUHwj
	VYmpmzvvP4Lt6MaM9SuGGfTIr0CC5Z3VUgBuPFCZAyLXLz5D2f7VW4jcAzPSwYNDsqJXZLNJoBT
	5DlxXO2eHRXwpqdP1AMULhVE4YWyS+SAJcCMyLOyx2liAc+Id0Y0R1POBy/Xs7EM/v4TlaI/8jG
	8EDyip1NDNEnN82MMs2arLgrS9elQb9ZeY8tiJGYM8BYqjCu9JNMW5YFOCtH2erTUQQ7Gd0enos
	xEfW/gl8brYV3ioUbmCADrtvyOxLUniNXclCPgP7cMiTXfF1tMJej+Q6pWI1kXtCZB4cEfGuV8T
	wHK9+hSQWKGYHdyG00Xl6joo=
X-Received: by 2002:a05:600c:21d1:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bdb2540cd5mr31275165e9.2.1797713175308;
        Sat, 19 Dec 2026 12:46:15 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:cd1:17a6:27a9:261b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm42739525e9.3.2026.12.19.12.46.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 12:46:15 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] Bluetooth: btusb: restore tx_in_flight on submission failure
Date: Sat, 19 Dec 2026 23:46:10 +0300
Message-ID: <20261219204610.88380-1-ahmetbilalyazicioglu@gmail.com>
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

submit_or_queue_tx_urb() increments tx_in_flight before submitting the
URB. If submission fails, btusb_tx_complete() never runs and the
increment is not undone. The counter remains nonzero, preventing
runtime autosuspend until the device is disconnected.

Undo the increment under txlock when submit_tx_urb() fails. Keep this
in submit_or_queue_tx_urb(), since the isochronous SCO path also calls
submit_tx_urb() but does not increment tx_in_flight.

Sashiko reported the same issue in nfcmrvl, which was derived from
btusb. I then checked btusb with the help of Claude Code and found
the same pattern.

Compile tested with W=1 and sparse. Tested on an Intel adapter
(8087:0a2b) using temporary error injection in submit_tx_urb().
Without the fix, the device no longer enters runtime suspend after a
submission failure. With the fix, runtime suspend continues to work.

Fixes: 7bee549e197c ("Bluetooth: Add USB autosuspend support to btusb driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 3da24026a4c2..59be807ace09 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2410,6 +2410,7 @@ static int submit_or_queue_tx_urb(struct hci_dev *hdev, struct urb *urb)
 	struct btusb_data *data = hci_get_drvdata(hdev);
 	unsigned long flags;
 	bool suspending;
+	int err;
 
 	spin_lock_irqsave(&data->txlock, flags);
 	suspending = test_bit(BTUSB_SUSPENDING, &data->flags);
@@ -2417,8 +2418,15 @@ static int submit_or_queue_tx_urb(struct hci_dev *hdev, struct urb *urb)
 		data->tx_in_flight++;
 	spin_unlock_irqrestore(&data->txlock, flags);
 
-	if (!suspending)
-		return submit_tx_urb(hdev, urb);
+	if (!suspending) {
+		err = submit_tx_urb(hdev, urb);
+		if (err < 0) {
+			spin_lock_irqsave(&data->txlock, flags);
+			data->tx_in_flight--;
+			spin_unlock_irqrestore(&data->txlock, flags);
+		}
+		return err;
+	}
 
 	usb_anchor_urb(urb, &data->deferred);
 	schedule_work(&data->waker);
-- 
2.56.0

