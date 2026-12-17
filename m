Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523509;
	b=cqtMh0NsbbAtJrXJXvJHlVtEtb66zPkp/uLZePBa0LTe/8LPBbi1teQO4IYqroVpvqUa
	 ts6uP42731OMXQEYJwJ+o4kTxQXtGkpt5Fqslx2lvL/yIFVLKFoOdzT6cXZK/r5WC+wgK
	 tIzD19V2gG0abmfohV3JJG/wqaghWLsB36JViu7q7Pg5AxBKFVHrUoOWeUfcSXe+y23kI
	 h9L3U3fpR1ZzsJ+snxQLs5VCiLy9T4LpU3UoNA/3eXSPtd8GzHb93He0cRlTN86Kp9ejr
	 B6JUCDb8YBlpJHreIb5s1ct9m0LCPVEMdIp8Z+5p4YwnYf5m2fYc/CbAuNUU6xMEyTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
	b=s3exDyJWNWKIDU/HtPbIHjkssnnl+rb38CImWJIwYKPHVYqGC7rDAPgknluKpg2eFRUE
	 zMV6OROtl92wTR06dyRWG4zWUMYretn/W/EuNQZcZxV4H7sgW7TaKkhVynWuc1gwGR9qF
	 N0xQGLlUYXgjLVxoSPInkw5Okp3TD8YXtBdVAsUEs8pMy1gxt5aZorEBrb3JR1KgPtTZW
	 /J9FEvWKc5BPCAQLKrwzMDKdvr7pR0YJKgcI1dEw2fMoL7vCDEWl7thvq7JualXbWp6ee
	 xEQ5DHW6REBNSWDUQqzLrH6HrvNJaFWv4tSfj0O+gAavxIFbGWSvqJ7kQwqZW51HAuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgjmFTNO;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B2F606B7EA
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:05:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9B2F606B7EA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JgjmFTNO
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ebd4ef7f83so114348f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:05:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523507; x=1798128307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
        b=JgjmFTNOPwEzEKnNG4duQXqfqGGOSJR+T2cWJgQtJL+wjWXM8UZYjaJmqXJX4v0YkG
         RoCSTAgkOCu4c5znMeYu7YpK8jRpp5SvpI2eZWfKlyAQnrXUBWgmIg5GZnuDjQqzGZnv
         vLt+h8rSQll1l8gUM9VHSHulLOwsLZqOc+kjgvse2zEyq/RVlzTefqHMRSgYSm7OqISc
         iSw6+VkTQw2AYiQzrgI94zylzflcz254MjkBh9E8LRmVAj8dD79zjUAcPW5uhdHrr9ga
         +nzvGfi1+NfpwcQuaLql0GhWR8tkdr+sttGPamU+2H2XsEqLK/DGHcI1p/bc/IX8DOl+
         w9+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523507; x=1798128307;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n2ybMu97HFnN7Ue9LU3u0cnkibFfyB9cOZtNQZKsKF4=;
        b=Dq1zQMSfHJC3KSAlafyZKhQsNK8WABZ5JZjbFSf/1O5QxjpA6yLdGhrnNB2389xRiV
         9xqht8TzRpZb2Ts+xhhJhP2S/QsNDjkhsNQ/vLE3tH5H8GlkfLkwWlkNg0pFoui1sVbb
         01AZls8dke+cr/Kop95tRx10RLecl8n1uQiiAzdPGCuIgubnzlsL6oFhTGOAKNs+hOJb
         DH6RrZMNDit/p365CQloqzgC2/bRZzqGx97Ov+9TIjpy00Fz55Clfkhqlj3mE5dQUaKi
         IRxR3XEl3JKYm0n86qAqHMGvj/+XlHEfFTXcIU4T6nN6OYg7DVMUpHRavx2sGr7RqOsR
         oYjQ==
X-Forwarded-Encrypted: i=1; AL+hErEG601vlcFm2vNTubiDTXsUig1CBjlQkDn7ZpT7/M1Yux1MB3PawyuIkGFilC9RJZs30SSy3OXmQaUEc2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmtdLbt7wB2eNJtR6u1Nyy7S3Tvt7eKlLoa8hZmT2zLTttH72Y
	qX200PtZ4FZMhlGfL+V7udLc2Q+2umzvS0UT1g7A1DE4zsdlUoaRbZbL
X-Gm-Gg: AZFdTZeFeAgcXVCXu3C4XjZWaw3tzjO117F7cXiRNkYcKkxk6h3qDeuXRWVgBehrHaC
	ZUlgSz83JzvGsGJO1wDTN+AvlCmeaXklhOHgXGNuI2Vi2+3+qAJUf5ktxcnluyyG2bXxPpPdzoa
	npPxbhBYjANSPBu8RV0cEqLZFdgrS0rl3lZLEUMxKbzxXL2huXI/wPnvoEiTKQrXYb8Ix7dU87P
	KRmkU1TVOucxeSdr1uKU/tS7geD5UYxG/ei2aOcMgmfnxyGZ9SxHzjZYfV7mGIicSKO3eqf/DEK
	ITcUZElr2aD6WW/4uh6UV+L+HTTLarafmcyZhsgm/HyYGLKgycOjwn51wbyMUkxl6vBB4Co8WQv
	PR68HSsF2+tknfb4GaxOPnDMFW2/UK3PrH1FAbCM1lgKA6l2sJidqSjskeMOfLlgs6v/yU2czp2
	NP16CvM6SboL/ddAVtPc/f2anRJ0lYv0Ov1Y5QMdM3Qnqe+0uuMJVSG829qWRc2vdqG8TdlOxQ5
	LidchV+wFlyQrZij5QUzMuvS+PYUKqDiDfW6wVqV7IaYXr7SEu+JnmRH6ZecmXO26VeUs1qb1jF
	E6aArrMuV0gZ+8ZWsfcRmDpRSkJduLmj81rtwHY1vca5YmYokwk8/BfGAgxrTh2GQHDk/XpXQPv
	6heme//+ljQ==
X-Received: by 2002:a05:6000:2410:b0:4eb:f2c0:1d49 with SMTP id ffacd0b85a97d-4ec1b02ec9bmr4379104f8f.2.1797523506511;
        Thu, 17 Dec 2026 08:05:06 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:06 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
Subject: [PATCH net-next v2 1/2] nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
Date: Thu, 17 Dec 2026 19:04:59 +0300
Message-ID: <20261217160500.27476-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
References: <20261217160500.27476-1-ahmetbilalyazicioglu@gmail.com>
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

The NCI core hands the skb to the driver's send callback and does not
touch it again, also when the callback fails. nfcmrvl_i2c_nci_send()
frees the skb on its error paths for this reason.

nfcmrvl_usb_nci_send() returns an error without freeing the skb in
three places: when there is no bulk TX endpoint, when usb_alloc_urb()
fails, and when usb_submit_urb() fails. In the last case the URB never
completes, so nfcmrvl_tx_complete(), which normally frees the skb,
does not run either. The skb is leaked in all three cases.

Free the skb with kfree_skb() on these paths. The function is only
called from the NCI TX and command work and from the firmware download
work, so it runs in process context.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..3a1aba39c592 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -224,12 +224,16 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	unsigned int pipe;
 	int err;
 
-	if (!drv_data->bulk_tx_ep)
-		return -ENODEV;
+	if (!drv_data->bulk_tx_ep) {
+		err = -ENODEV;
+		goto err_kfree_skb;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
-		return -ENOMEM;
+	if (!urb) {
+		err = -ENOMEM;
+		goto err_kfree_skb;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -241,7 +245,6 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	if (err) {
 		usb_anchor_urb(urb, &drv_data->deferred);
 		schedule_work(&drv_data->waker);
-		err = 0;
 		goto done;
 	}
 
@@ -254,12 +257,19 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
-	} else {
-		usb_mark_last_busy(drv_data->udev);
+		goto err_usb_free_urb;
 	}
 
+	usb_mark_last_busy(drv_data->udev);
+
 done:
 	usb_free_urb(urb);
+	return 0;
+
+err_usb_free_urb:
+	usb_free_urb(urb);
+err_kfree_skb:
+	kfree_skb(skb);
 	return err;
 }
 
-- 
2.56.0

