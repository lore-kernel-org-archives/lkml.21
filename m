Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668034;
	b=zb+qiY6w2UEuafeb8hrmuNkBXsaWecHtnaSrAW5ZOSj5U9rTbpgOYoqVADwZZvgEGRs3
	 eVf/zd5p9YoVciCrG52wKoflNQYF7K94nRPn07bfD2NK///74oHfE8DDvl/iuHstD1uza
	 VjSoAtvC1TGC77OL/t8MVjMIjvcosnW85dvHSLznlXOv9XAn+617lHt4ydhHLZY7kn8X0
	 zNnkbIU9Kp9vqDzyQr4sx6lVSvsK8phaaN0ss2iFs5MLx64WLlnv9sO9FySyamq+awgEp
	 jr+vUZh7ijlMpZzx0DQnKHYx0R9CJA+ksSQdJNPSMgFExS7C5XlA3Zv5oid1Cb357ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FqVyC5UYxCmNGdB7/tg6ExcYCIvjj1UcnsFVnOqiMOM=;
	b=0SbrQy0YKEAtjDyK9ym5GwFo1mUfnRzpPrYdjVacIvigS7ry4Un6jgUTb8uy8yQ9clNP
	 oZEmzYeEYrZUoUW/pJ4OoLdVeJ1R/6UKWZtrhEyxDewvzWXhCh7L+ZQmrx+IIMLEbbLKq
	 BT4rzsS5abURvEteQzZavgIsze5L45FQYH/MfnGdaUviqAiFyuRX5Yy+/lykzkIPgk7Y0
	 4qPlghsjxNtITx4TN+6VVpTbNmJWsBsD6hgPhvRdx1RMooqdETU6igCACSZwAoVEVw1cY
	 iGuHGLGW+5PJFQrJbs+n4uCS8SmcGcudT/41UJXtE1+gTg0kbR5jxfQsVYjjDxKC9fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APxmCfDn;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F08606A69F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F08606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APxmCfDn
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2470540f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:00:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668032; x=1799272832; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqVyC5UYxCmNGdB7/tg6ExcYCIvjj1UcnsFVnOqiMOM=;
        b=APxmCfDniRmFrkF5FRETpkFI6CF+Z6+EnM04wv7Xg6BlxJ1PBBDEP17TGALbpsQ+/j
         wnDTjBXXZQXZqGtO5NhEFeYe7bsWYpsLao6VhhL66os1ggXSr/N9fKR647mtO5wAefG/
         +J7oDmyMPh61Rsl5GVKQKB7dtPtS0f1x+vq/vBjkagZMySxbMWhJL+fIvO36rW2f5uO/
         d5dZPX54qbSB5uiTREwSRnpuB6SQi/fDLlaLUedef+MaAoIuhVpZuD1Xnw8GrA/f4WwO
         q8mJiFOrfwzypRBtJutsEZbcjCqLWM+d5PdB4NSHUs51pBBQfCOploDjT/XIMQEioMw1
         oCeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668032; x=1799272832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqVyC5UYxCmNGdB7/tg6ExcYCIvjj1UcnsFVnOqiMOM=;
        b=Hai4m/Jl1+asWdPUcgdHbxpTCAQxm8oJ6Obcb4QG2PWZWuPOQSZP49sRHSZ1nl50gw
         GiOP2ksv1Jsg9YSFTMjA2BarRT3/tgkq+I7YOuFu85Y3Kgv10YlHuyGGMo4YIixn98fS
         BAzx6mpDRP7EL4AGRo8djpyF6SrOfNuLTlsKr9DCCrp71owRC9Cl4+WDooYO7ldZEqxC
         8Rq2FwXNTqIxKYSORxopn3UXcYBmoVoNtXIMmV1a6qTDm9BL3040mjWuwalcwH1a4zZg
         vxMcozF/mIYi28iwlOeb2dFJPCMxevwDmEwYbMuq918JI0tN+JcNq0sHbrxUYZ43DgWU
         8UlA==
X-Forwarded-Encrypted: i=1; AL+hErHp8ct3Rr4Q3KIECRtpSyaUgC9IoABy52nYycsrq/tFHXlXqOO8+sP2m2Uk8o+hleNIm0SY2rnAX+owPrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlg19GQVQcmqMa01nH5fsEmWpb3PJq83PiKuE2kVIGuoepg91R
	Zp25cW1LDoGX25HU9J1r9pK1umoiguv3UM6ABA2117YSPS4J2fAdYhFMeG+T67Ed
X-Gm-Gg: AZFdTZe8WA1uiTY9pxO6Clq+aQbxH98wQWIAKRsvtS7Ww945K0BN5QnYU0pLg1llQK0
	v/ny+F24w9U4Esm9DoYzXm58D/+zsCHLL52kJinVEx+bK3z7JoGtnLHIH+EFk5m36z2qyG4DW4P
	94SqmqaXsaayZKg1j+YlAM6xzmGBXMne49vz1BtyGpgA9q3eJ8XLJ9fQxXprs5D7VD6Rnncppcm
	/1k+tadu1ruDN6k5vRSR4zAOuUBc5RFGj4iX/A+l4sPdmMhsPOmwJNZhi8WlKFsxmC3c4r8yWho
	ks22RD4H0XA2w8SZTXZ7tQmzObUUp4PdJ0NTvIaEvT+6c5rYDL3tNr5FWiFZ/dmv4FSrNsBo0K1
	wBc55Jf5i/KzewK66dBwZp8Xjtm5gEfoxiUkp3L92TVx3wFRkJRNeDIp/57L3AvLRuQbRkyRpXR
	KaLINzkQLhu6Ve8Eu+1WQ7rrhNgKKEPyuR18MjEoL5q7LNF8LJbMGVeNEQlJoqCJ22z/RgUzjLJ
	5y4ozNhP45xVaWP/DXv8qhQk1hehFNPxb7bIa0Cdo25RViL/2Pxu5gK2NOut0YUE7EDgDXl/8rE
	86MgSU7IrhIRWnwkQ+avSL/5399koTL/YsvBy+uhhZJG8tcKnvJizQ4r
X-Received: by 2002:a05:6000:4510:b0:4f1:53c1:2c8f with SMTP id ffacd0b85a97d-4f153c13119mr21122204f8f.8.1798668032298;
        Wed, 30 Dec 2026 14:00:32 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm73525805f8f.9.2026.12.30.14.00.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:00:31 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: Brooke Basile <brookebasile@gmail.com>,
	Kalle Valo <kvalo@kernel.org>,
	"John W . Linville" <linville@tuxdriver.com>,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH ath-next 3/3] wifi: ath9k: hif_usb: do not leave the device with half a TX frame
Date: Wed, 30 Dec 2026 23:00:24 +0100
Message-ID: <20261230220024.3867650-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261230220024.3867650-1-mehmet.fide@gmail.com>
References: <20261230220024.3867650-1-mehmet.fide@gmail.com>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

hif_usb_stop() kills the TX URB in flight in the middle of a frame of
the stream. The device takes the first bytes of the next transfer as
the rest of that frame, so the first frame after a channel change is
lost without a TX status, its skb is held for the three seconds of the
TX timeout and a TCP flow pauses for two to three seconds.

Let the URBs in flight finish before they are killed and send the rest
of a frame that was cut all the same before TX is started again.

Fixes: ff8f59b5bbdf ("ath9k_htc: Handle pending URBs properly")
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---

Notes:
    Same test: with 1/3 and 2/3 the flow paused for 2 to 2.5 s after 5 of
    70 channel switches, with this patch after none of 70.

 drivers/net/wireless/ath/ath9k/hif_usb.c | 47 ++++++++++++++++++++++--
 drivers/net/wireless/ath/ath9k/hif_usb.h |  3 ++
 2 files changed, 47 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.c b/drivers/net/wireless/ath/ath9k/hif_usb.c
index e71a9d2aac1a..e01ef1df5c0d 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.c
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.c
@@ -258,6 +258,25 @@ static inline void ath9k_skb_queue_complete(struct hif_device_usb *hif_dev,
 	}
 }
 
+/* The device still waits for the rest of the frame this transfer ends in */
+static void hif_usb_tx_cut(struct hif_device_usb *hif_dev,
+			   struct tx_buf *tx_buf, u32 sent)
+{
+	struct sk_buff *skb;
+	u32 start = 0, end;
+
+	skb_queue_walk(&tx_buf->skb_queue, skb) {
+		end = min_t(u32, start + round_up(skb->len + 4, 4),
+			    tx_buf->len);
+		if (sent > start && sent < end) {
+			hif_dev->tx.cut_buf = tx_buf->buf + sent;
+			hif_dev->tx.cut_len = end - sent;
+			return;
+		}
+		start += round_up(skb->len + 4, 4);
+	}
+}
+
 static void hif_usb_tx_cb(struct urb *urb)
 {
 	struct tx_buf *tx_buf = urb->context;
@@ -288,6 +307,8 @@ static void hif_usb_tx_cb(struct urb *urb)
 			ath9k_skb_queue_purge(hif_dev, &tx_buf->skb_queue);
 			return;
 		}
+		if (hif_dev->tx.flags & HIF_USB_TX_STOP)
+			hif_usb_tx_cut(hif_dev, tx_buf, urb->actual_length);
 		spin_unlock(&hif_dev->tx.tx_lock);
 
 		break;
@@ -434,6 +455,14 @@ static void hif_usb_start(void *hif_handle)
 
 	hif_dev->flags |= HIF_USB_START;
 
+	if (hif_dev->tx.cut_len) {
+		usb_bulk_msg(hif_dev->udev,
+			     usb_sndbulkpipe(hif_dev->udev, USB_WLAN_TX_PIPE),
+			     hif_dev->tx.cut_buf, hif_dev->tx.cut_len, NULL,
+			     100);
+		hif_dev->tx.cut_len = 0;
+	}
+
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	hif_dev->tx.flags &= ~HIF_USB_TX_STOP;
 	spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
@@ -441,10 +470,12 @@ static void hif_usb_start(void *hif_handle)
 
 static void hif_usb_stop(void *hif_handle)
 {
+	unsigned long end = jiffies + msecs_to_jiffies(HIF_USB_TX_STOP_WAIT);
 	struct hif_device_usb *hif_dev = hif_handle;
 	struct tx_buf *tx_buf;
 	unsigned long flags;
 	struct urb *urb;
+	bool pending;
 
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	ath9k_skb_queue_complete(hif_dev, &hif_dev->tx.tx_skb_queue, false);
@@ -452,11 +483,20 @@ static void hif_usb_stop(void *hif_handle)
 	hif_dev->tx.flags |= HIF_USB_TX_STOP;
 	spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
 
-	/* The pending URBs have to be canceled. */
+	/* A URB that is killed in flight ends in the middle of a frame. */
+	do {
+		spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
+		pending = !list_empty(&hif_dev->tx.tx_pending);
+		spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
+		if (pending)
+			usleep_range(500, 1000);
+	} while (pending && time_before(jiffies, end));
+
+	/* The pending URBs have to be canceled, the one in flight last. */
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	while (!list_empty(&hif_dev->tx.tx_pending)) {
-		tx_buf = list_first_entry(&hif_dev->tx.tx_pending,
-					  struct tx_buf, list);
+		tx_buf = list_last_entry(&hif_dev->tx.tx_pending,
+					 struct tx_buf, list);
 		urb = usb_get_urb(tx_buf->urb);
 		spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
 		usb_kill_urb(urb);
@@ -822,6 +862,7 @@ static void ath9k_hif_usb_dealloc_tx_urbs(struct hif_device_usb *hif_dev)
 
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
 	hif_dev->tx.flags |= HIF_USB_TX_FLUSH;
+	hif_dev->tx.cut_len = 0;
 	spin_unlock_irqrestore(&hif_dev->tx.tx_lock, flags);
 
 	spin_lock_irqsave(&hif_dev->tx.tx_lock, flags);
diff --git a/drivers/net/wireless/ath/ath9k/hif_usb.h b/drivers/net/wireless/ath/ath9k/hif_usb.h
index b3e7b0fb54b8..7b75172f8dc5 100644
--- a/drivers/net/wireless/ath/ath9k/hif_usb.h
+++ b/drivers/net/wireless/ath/ath9k/hif_usb.h
@@ -55,6 +55,7 @@ extern int htc_use_dev_fw;
 #define MAX_TX_BUF_NUM  256
 #define MAX_TX_BUF_SIZE 32768
 #define MAX_TX_AGGR_NUM 20
+#define HIF_USB_TX_STOP_WAIT 200 /* ms */
 
 #define MAX_RX_URB_NUM  8
 #define MAX_RX_BUF_SIZE 16384
@@ -102,6 +103,8 @@ struct hif_usb_tx {
 	struct list_head tx_buf;
 	struct list_head tx_pending;
 	spinlock_t tx_lock;
+	u8 *cut_buf;
+	u32 cut_len;
 };
 
 struct cmd_buf {
-- 
2.56.0

