Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796110172;
	b=3tH9kpEkjMXl56jYj+V0SYQ6u6emivAf4hVKrX0EoqDw2m4OZIm9SLhn1OBdVi/7lKdv
	 c3HddYacYYzKvQh12jgvT35rbOWF/2a0ehbbDd6yyIie0Zz2UwfIMiH49xo4iAUIWeQuC
	 XkkzOlxtfj6B7KnaEr+aq2/9eWySJRmmRDx30zUgmhcMcoJD39rKWd44B45K3MLXrMzOc
	 GMmcPoF8ump6EooxKJaCjMLSHU6UlyA5xfitpAX3haBOHfMrqSQjRajAgleSErz16CtvM
	 7424EbGeYiIQcC3sJENzJS5hBlgSMrn6NA8Y/c6s54OlG9pdig5iknAg8x6X36n2tLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
	b=jgKnIj5xACBjdX14beZp66I9P8vclBvUsn+rRmWsheycMgKcD2l2R8kqOrgmfU0nS7Xn
	 dvyJ2V7GJ8XzTwwmHxfAZSvuibuW3VR1O+Uy1V48EjgSv0nK5fwQA1YzJ7DEfs5xueZE3
	 LsGcIOUF4vXNKl/Ix1mAkkD1b4WBF8baoQfW1XRGNMMlVabbDvol5aljEnDKaLLPp+lMq
	 aTP52Jo+iRV0Miq+DOC5WwHZ6r3/mQAtbaT4B0Y2OwLZEE5pI/vSNe8GculArpE+Dk/Xa
	 g8KnoXmWL34XVp+IBA5fnz+FrwEk/WEPw4CgPw/8HB+ZcL9y06/RGCxuzRrttkmplxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx0QrCgl;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C48A606A33C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 07:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C48A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fx0QrCgl
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-490b7266f7bso684702f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 23:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796110167; x=1796714967; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
        b=fx0QrCglCXWcxHY4eLiBCmmzAR6smhlRvwWpi8kClfjv16UHbgasaTGNuiuf1IkyOE
         zXs0nllZeQNb5/QiK+qMbWV19hJkleTQxa6m1vOBtorNdhrFrjXKtPE5PwolDRqw/P0Z
         KNFL7LI0/IJjWpxnRS8PvHL0hsCGyD0Dc/koDW2YbZkST8LOtpWCALGx32qc5qsrVOn9
         3PAAV6mG6/p+vV+/wW6nByXvdD4liqbavE4z1MKfogt4IM3EDVCQVMY8ru4g2/LXAPe7
         OwmAvxnuOj+NNPqTKq/1gTsWuoQnnll7qUQ2dJxg8hNdATLFqRcq5iWWXHmnv0rMxHlL
         fdYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796110167; x=1796714967;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cJiLL8+T8tYpHdmt4VSZ1etHw4P4094+RTOZZ+OGXYY=;
        b=UtCZnmAkay3UpSVBKH0HcMZO1xsqc3Paam4NQcatsNo8rWgFVqZ/14p6vXx+0rxm/A
         /Llt1d9GMfoh2uJN3LweKSDZ3YIl7+Rgg9IvdCosMLPg9VBaZlBlksJdgPWLnxiYQBhi
         MahMV1AoQ3ey2pQSdTmG/BxT8l4BvZ9ISCxVmFTRVpVX1QnCRlN9+0io1F9L9uava1Q4
         dz0M3DfHpvwT9ubUtryhfLiG9/sLCwSuLteC2psMvuSj25NMMOqKjPn+/qbJDLrw0j3C
         W6xLxes4H3F5IMWiRhz48LOMqk1MyuuSrgS6J5OCb56ujoSPkQJtbCNVKFtJYbZA09Ku
         At4g==
X-Forwarded-Encrypted: i=1; AL+hErGWPCnf5tpNjt6yzjSsbJwv9+VcIi+LuINOg+LPKl6Q7GjUHQ1xgTfYVet12ysBHd4ezb+XqL8pBMPRZSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+QcYz5M4sBq5tDDbQQwNCZ2gdy2utAx33B84Pl5/oxU2ZDchnO
	7tPgAwElXcY9Tvz+1nGlzRixh8irDxbtgXJkdGtl61bVZtKvdktZtDYL
X-Gm-Gg: AZFdTZe2GAl2tJQd/anZGu6MswUMZcA8Ob1vUBSlQQwbCfkvsKZGn/a2TQSUIo1X2PB
	d0INi3kSRThnZADT968Hjb+B4H3uixh2Y4s6Bh4Q3VhqQ6OJpigihvXVDgnazQDlM8pmZ40OIAr
	hlNTYP9vaFlChCUMsj/+bbXRlufY1kvMXlZTJGblPlD/vNp2ZoJv4jmIP2AOuDkxgOMNnL7PlS/
	5roHW+JGLeUWdNg07svwFnGAPre+no0NOBC0LuKkrZvewZ0UFh1L4zYxk9Vga0GHIdEEQb43N1r
	5uCFx9XK3Luc16N+jNOOAIawkQNDcMBZSr5/OafoXYHZwaXrHmFzrh2hTQh3P7r+WsNLLCOGhN9
	wQ4MWwfSEk+LQyvkrzllkeoR2fxyr4GE9JaLzxskf3YuyaxLjR0Zf70z/b1QERcDoqVns7dYOmi
	AgshOpDXIFsw/QUUOG1QuB0NV18aw2OrCynIZY5Lk6FHmBbA2m3oX5+Ioj9qhE8ru5KVHPknDaF
	E494v4I9sQ7s2F2x0w3Xw+CrNRkxZ4RjTINIAQa47Tmu7tbwl/YTl66KkYqQ7T/fNZlKIkKP+CC
	SFodKBDcnpd0NqpYi8rMeUHzga8TdFkYf40aMQoAqbs5kDVMTQwfXdV95u1rN0SZXHA=
X-Received: by 2002:a05:6000:2f87:b0:48f:bb47:3d68 with SMTP id ffacd0b85a97d-4abaae41e22mr71023730f8f.1.1796110166637;
        Mon, 30 Nov 2026 23:29:26 -0800 (PST)
Received: from localhost.localdomain ([193.255.169.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3c4dsm58213438f8f.46.2026.11.30.23.29.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:29:26 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Kyle Pepper <cochcoder@proton.me>,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net] nfc: nfcmrvl: free skb of deferred TX URBs
Date: Tue,  1 Dec 2026 10:29:22 +0300
Message-ID: <20261201072922.16127-1-ahmetbilalyazicioglu@gmail.com>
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
nfcmrvl_play_deferred().

Compile tested only, with W=1 and sparse; I do not have the hardware.
The same fix in btusb was verified on a ThinkPad T480 with kmemleak.

Claude Code pointed out that this driver shares the btusb leak. I wrote
the fix.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Fixes: 8a4d480702b7 ("nfc: nfcmrvl: Fix memory leak in nfcmrvl_play_deferred")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 22 ++++++++++++++++------
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c7f2afe00..3944f0307 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -162,6 +162,18 @@ static void nfcmrvl_tx_complete(struct urb *urb)
 	kfree_skb(skb);
 }
 
+static void nfcmrvl_free_deferred(struct nfcmrvl_usb_drv_data *drv_data)
+{
+	struct urb *urb;
+
+	/* Deferred URBs were never submitted, so their completion won't run. */
+	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
+		kfree(urb->setup_packet);
+		kfree_skb(urb->context);
+		usb_free_urb(urb);
+	}
+}
+
 static int nfcmrvl_usb_nci_open(struct nfcmrvl_private *priv)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
@@ -212,7 +224,7 @@ static int nfcmrvl_usb_nci_close(struct nfcmrvl_private *priv)
 	usb_autopm_put_interface(drv_data->intf);
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 	return 0;
 }
 
@@ -380,6 +392,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 		err = usb_submit_urb(urb, GFP_ATOMIC);
 		if (err) {
 			kfree(urb->setup_packet);
+			kfree_skb(urb->context);
 			usb_unanchor_urb(urb);
 			usb_free_urb(urb);
 			break;
@@ -390,10 +403,7 @@ static void nfcmrvl_play_deferred(struct nfcmrvl_usb_drv_data *drv_data)
 	}
 
 	/* Cleanup the rest deferred urbs. */
-	while ((urb = usb_get_from_anchor(&drv_data->deferred))) {
-		kfree(urb->setup_packet);
-		usb_free_urb(urb);
-	}
+	nfcmrvl_free_deferred(drv_data);
 }
 
 static int nfcmrvl_resume(struct usb_interface *intf)
@@ -427,7 +437,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	return 0;
 
 failed:
-	usb_scuttle_anchored_urbs(&drv_data->deferred);
+	nfcmrvl_free_deferred(drv_data);
 done:
 	spin_lock_irq(&drv_data->txlock);
 	clear_bit(NFCMRVL_USB_SUSPENDING, &drv_data->flags);
-- 
2.56.0

