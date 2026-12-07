Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633284;
	b=n8B73yxOfB09A9ABDtaNfZnj/mDRQJbxjfOQxUUZrDVDodSqZGy6cVij08mxpK5fr72T
	 ExHFCXUoi3wr6sg9AO7vAH9x9DD9kfm19//xGGXT+uvHzf0j5izAEf6oI/Nnyzk8xV5mK
	 PWH7V/5n3R8RLBB5cnwKAsKuyKr1YM/qyK8rjd1Q+GFulqOjt6KvzyBKCf5PjJnDRADDt
	 z6oHMenR4vBS4WFaxHT2tDIfZwmWH0/qKfaZjQrKRC5VaVwiidKp1+7YKeQGny/862qjf
	 Kg/Ro7id9yTksL4bB27mIkh7TBRZdn2Xh368p8lRF5ZDsxED7yPw4fTn6h+8s/OluPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lYOJ2ttjynOvVIjFzqsPkoK9b6K2BGrh+vdchokrERw=;
	b=ydSx95DVZGWZG/Mgfi4yiyJP5VHh0/6lPxWfzlsrRP1Kxpth1ueUHv1rfb3JLplsNgBj
	 /+d8+m1RkjuGAqvSlRW49IS2SGVp67RdzBJrbl2iGHFeewR1VeXuazkNtfoYBRWLKD+cC
	 0tedMmj1/kxOKCyGOVDf+4akirfTtkTjvIKseTneOwXV8i7O74WELK4b8P8RwJFfGO1KG
	 GpFzpr3YA7MTuVYswUfsxrJ/jizXEXyKyw5I1y3MtPAmnQzpdwP4/voz5+jbgtiPBbuKV
	 m3YE7Bjni5PjBpdTcTFYDh3RNTY4+UsoF2fsbQLAQMelXEGsoRh/UrAx2HbOqmhFAuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BA/ViB4x";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDF6606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:48:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFDF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BA/ViB4x
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb76bb36c7so2384225e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:48:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796633282; x=1797238082; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lYOJ2ttjynOvVIjFzqsPkoK9b6K2BGrh+vdchokrERw=;
        b=BA/ViB4xOmEDM8TV+cPsQP9bwzvZAVSlbU6Rk/OIjZvGweFLgrKJW4b4bgHbe2D7ED
         MrBoPOzEJ2w/RdcRCsP3aFcCCqQZFPy0kKPqZa+b9+rz2Oyu6gwWOepzZQBupT/WAsGR
         mnKyIkmffGOTO0aC2xinHIBhC24s3DnugMBaUXROSWB+s014U0XeUWiosqadRMen+qLM
         W5kXDFiPtW0Nsx/SrNV8E8KXPIyHVRS/tKkKqe/zEDblWptwkLkJZOWNpRyFK2Y9cnNb
         wMs8uV5TMg4Rt0MlQWlszxRtgND7TuZmUplHf/AqFa2Qapmy2WyAmjt2q/ew1GRcRo0k
         IUAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796633282; x=1797238082;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lYOJ2ttjynOvVIjFzqsPkoK9b6K2BGrh+vdchokrERw=;
        b=TVqJymSW63ubx97QuPWc7dr+jhO4qDdHHwfvTRAitigdhleEOmDr35Xo7F48D5dy8N
         gsPbEyRqc6zWZh6z5s43wqAzUULaQF5AOKGFbpa3yGyj5Ravk2Sc4iGmaziHkvNcWip7
         Fh/h9bPvpvUM1Tn+8OwP4iOCMPOSYRhXs539txeuzQcFF12GgI4GxhHi/qYv7kr2p1Wy
         D8ejOEHXjMDy0X4qIeEmY9O+RG6QGRf0Jz9c4tlZ8UHEuFj1pio2jEMLqB09JKn6HB6W
         oSlr0g7165OpuhpR0rKwnXEKDobzcQbnMPQjqs1rU/igdi5/WSrXrkCrBxdYhBiU24uP
         GpDA==
X-Forwarded-Encrypted: i=1; AL+hErH1icFmMwhVhuWHTRR3e2KoNtk4kRkMdO4ydnA5Few/ESApCjk21sqjeHYxoU9iUJ8gmIl7nXBs9Kyfcn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z93CFeSBdl8Q+tcMFMtVjperDmoxi6X7ULtkGtNkt5niimV7d8z
	88uXJnPgvV0csLFZrlXEQoOrAs9hIgrI4luKHafFg+Fy7XTS1NmZSayp
X-Gm-Gg: AZFdTZfduUIB7ftpo1BlGc515zK9kDDzP1SbAivhdy/uMovJJVP+soAZ8neyrVCrzYG
	2aNCUqY2v/hik+Bp/w81d1HeE1PDwNxl1Ag8gXagZWDFSGbBxchIC4eTqMEewJvOEf+m92jqcoM
	bsJCd5EWZABCgr0ecznACDp2EyYc6ng2wpOMZa/IsJ2imXLoaZV8eQ8BpBqL/IKRF1oBqj3hRS/
	hd5UOM1YLPNc0RrumB/oXiFv7O3HU248VuYmhVhIjV6LmFT/JMo9apD+KCKjaJ0c7cyypnKzIdj
	n2PJEI6eDCTbWg++6MzT6Ahoj2z/aFAJ8VvaW9/So8/UXA+bYX8aPuxEV4n4eUPsyqZctHm9vta
	CFJC3L/aBKjPg4lEBFQPvUBWQRDJRsRG0m6qGUy4n0eIMx9LW/wmci0m0TPCdU/xU1sginQDN3a
	s+Fw90ASHhtKeqkIHg/HajlPFw4VMuhq6/TfUTHg2ErCEKDDE7KLBWaYkSVxX0xN+hzozqMu0Da
	t5IPGRsZ0GURC2gxtsVWnbPjg7G1Wpi59zYECEpGVtQHXiwpxbIyLcRPs7+Alp6p7z6KkC7BP2k
	VWzE45IZZZjMAstW5SKHQmuekhtcYJGe24VA3vAEbEcx+be6ZSveaHfZGY5WEkvWr6qAjevzdPJ
	PEg9ad9SLAFIoakAHtw==
X-Received: by 2002:a05:600c:502a:b0:4bb:bec2:33ee with SMTP id 5b1f17b1804b1-4bbf109d05amr151682365e9.1.1796633280815;
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac245sm247032445e9.13.2026.12.07.00.47.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 00:48:00 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-bluetooth@vger.kernel.org
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH] Bluetooth: btusb: use dev_kfree_skb_any() for deferred TX URBs
Date: Mon,  7 Dec 2026 11:47:57 +0300
Message-ID: <20261207084757.80347-1-ahmetbilalyazicioglu@gmail.com>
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

btusb_resume() calls play_deferred() under spin_lock_irq(&data->txlock).
Commit 0aed540213bb ("Bluetooth: btusb: free skb and setup packet of
deferred TX URBs") added kfree_skb() calls on that path: in
play_deferred() when usb_submit_urb() fails, and in
btusb_free_deferred() for the URBs left on the anchor. kfree_skb() must
not be called with hardware interrupts disabled.

Use dev_kfree_skb_any() instead. btusb_free_deferred() is also called
from process context, in btusb_close() and on the failed path of
btusb_resume(), and dev_kfree_skb_any() is safe in both.

I noticed this while handling a Sashiko review of the same fix in
nfcmrvl, which was derived from btusb. Compile tested only, with W=1
and sparse.

Fixes: 0aed540213bb ("Bluetooth: btusb: free skb and setup packet of deferred TX URBs")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/bluetooth/btusb_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
index 7d510c399..a3a5751c3 100644
--- a/drivers/bluetooth/btusb_main.c
+++ b/drivers/bluetooth/btusb_main.c
@@ -2131,7 +2131,7 @@ static void btusb_free_deferred(struct btusb_data *data)
 	/* Deferred URBs were never submitted, so their completion won't run. */
 	while ((urb = usb_get_from_anchor(&data->deferred))) {
 		kfree(urb->setup_packet);
-		kfree_skb(urb->context);
+		dev_kfree_skb_any(urb->context);
 		usb_free_urb(urb);
 	}
 }
@@ -5014,7 +5014,7 @@ static void play_deferred(struct btusb_data *data)
 				BT_ERR("%s urb %p submission failed (%d)",
 				       data->hdev->name, urb, -err);
 			kfree(urb->setup_packet);
-			kfree_skb(urb->context);
+			dev_kfree_skb_any(urb->context);
 			usb_unanchor_urb(urb);
 			usb_free_urb(urb);
 			break;
-- 
2.56.0

