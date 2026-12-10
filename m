Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939826;
	b=3GnTO2vZtA9EiABRmMkX4VrdaTigjIl/4Gcx9zjZ38Oigr9p5Asg4sQki8NXwGZPA3XD
	 6ED49VQJOLQT4YP4ycYpEJ+4CK37ng+Dkpt7pMcQZBd1igGLvWPxqMB8lK3KoclJf1iLZ
	 G0L25QEVFJd2QHSgRRGApo3cloV+AiFKxgplC4ZBLxTPKHo+ZlMtUF/hVCDdWfvr0xHsF
	 voqzyxYWggpG+9IXWYN8oJiZQyPIOjf6lEAljygQqlYcikRGlbM2LCScIsgKuALFqFgtP
	 a698fveL+xXaoWWMNDPHFHuOUmfBiFiM3UUnB6uM31LlztBee/W5YSdXOF1jSUv+6Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
	b=Bx19XIrJisoPxTE4kpG4Anafx5rxP2G58VGUMIAp8+tvQP1alD8kQYiBulE/hQ//n4XF
	 vA4dBRvXXdPfYiU5JEoXdT5/O+oz3FqUPv/XOtBWMmCvBNC+fYEaTe4U+hbRcR3+vJnes
	 /6CNdDflROogd4uqtv++Ag9UN8+dmwUFu78Vhz94caDKVQ64QLba3/46euJBUTdU724Ct
	 d2q3mIUk1bkIhpnFDuzTI7UQbdV+tnzRe5NM2gvirBI3k9bFOJ+uWVKcQJ57kMK7iczn5
	 SrP50/bvFgiU4QRZeih+MfHMBnK/qnlq5B3HJsyDI6dXJzjN6Edux2zIDJaMTeoEb5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lX89pF5L;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59966606A336
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59966606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lX89pF5L
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-48df160bb9cso16123f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939825; x=1797544625; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
        b=lX89pF5LJf91DxqKqe1PunPETezeWbospcanfp3r5ecZW7H9Vy1NjXLgPWIITxwQla
         DfDgqAbNIaHgaJLOXPAr9E4jl0sD8tdQFBsw18/Iu0hAbaXVviFMQ4BXw53TErCLoDoe
         d4r1k+tjF9mds1hiMIhd+Y7T/wDxWsFsHDwetR5/uxGnzM/j8OmTv8B6Q7X/qhT2aUkN
         3fayCXu2SSmlcfF3G7QbAzKVDOVRbN8p8u5HAbfJT9BBxjcg440xR6mx+/BGIRHYfSxC
         4LMN7OIclnhZydqwozFVJYKzjHnDc8qDe39iImW4HCj7OWKVLqa0a0fmFUph4UFMRy1l
         xfwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939825; x=1797544625;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gm2fYovsTznW0A0xzJzymCiUb59b7d3KCCmxhf2iz+s=;
        b=T4fyDV6fTMXiQYAyPEAn6QVXYMQ9sb3j8osJ9mmuimHlefql326g+kekAVneiV83wy
         sqp9tlyR42BJ2Lv43pjWi42LpMxwKyItf8Hh3jKFBN3AYnNk/Fewlwf16I3g2vux9Oy4
         kzxamTG7CaRs1evR4DOzHGn5VwUOIG3BylF/6Y/aJlzZbN6xI2F83KA2jx26ogeCUAeo
         uE96JE08ddEmz5isge1vqOK6EdPVCbZY8MwrX1iyVVWsaI8u8ww3RyVspFDcPtmoZwro
         I8N0ZYMNPSXBoE2fdBbBC8iJYvLyo9/nNcRcarnvQs0ebmIr4D+AD9PLs2OSZeZ+gRyK
         liKA==
X-Forwarded-Encrypted: i=1; AL+hErG4/w3gDdY6yTWopW2rgBTiBYhmrDvuvOnok5jhrrcmg/1odzgYaGVjicLXCGzfgInaTNNlEXQ2zDfGe8A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjst0hehudsyqnNSudxGgHNiQo8KsT6CCouJ3yPSPtJygbu7U4
	Wvb8GJrKqaa39HwBlwnCeTGHJCyNBIeUV4NVoLBquUw93cAe8rYm9aLb
X-Gm-Gg: AZFdTZcPaSsq3xZvwAZf3fQtJtFTLR9Dtak/kyWYtf5MOqcPCkarAVZDr8soZQRxuyK
	QjpZrgnMMzGq5FndNGuBqdc13u8rkkrjmThWLyZTLRRMkfBRRpfy4c/BR9wZGsRD+Ev/mrrRrBD
	0l61lQZn0ppLAAJD5y1KLvmDABjVZA6EFEqXdQvSke5QF2/Z8f+gbVE9d3P1S6+7Pb+1FW0h8i4
	f2ssgscr2Jm9ILTevrGUDDrETJZ09Wj1a2eTnEk/EoH4PEdpsbuskTaHR6Xybx226fJjdwdcSiN
	gYxfnTdVPZPTszo/T4mfbXSxk/C2LabV/1rFYHaz7K/tZH2kkdLsL0vmrifISDNzD+1PdOIm8wa
	tDsDbPCD0bR8z3dfKhgLVvVJ/z8dRbmMh04vtlDm5aOapAfRgKSbVqPdrZLStILGnx/j1wCdKo3
	MTjs7ym7//xiD8UKZYxQFWg9idFtSPKS8olrI5KvDSA5wLpbgboCA3ZxZoWXpZA+11jx4/Yw5qy
	no6Fjuy7K31qOVncziCoe5rMc6aKsJTYmGTG+UF4p2cVw5bWgtzG80tcuKbLwJxk0tT67z05u1f
	zq5BEIJ5qnjRFpmCQL5crRzESFnw2OXgW40/bFZo5Drg6H5rl2yrv0jT843Y7fUXgtOKcfq9Aw=
	=
X-Received: by 2002:a05:6000:490e:b0:4a8:eed3:770 with SMTP id ffacd0b85a97d-4e33e0d17b5mr886165f8f.4.1796939824726;
        Thu, 10 Dec 2026 13:57:04 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:04 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 1/2] nfc: nfcmrvl: free skb on nfcmrvl_usb_nci_send() errors
Date: Fri, 11 Dec 2026 00:57:00 +0300
Message-ID: <20261210215701.55858-2-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
References: <20261210215701.55858-1-ahmetbilalyazicioglu@gmail.com>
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
 drivers/nfc/nfcmrvl/usb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..6d4a3cb21d54 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -224,12 +224,16 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 	unsigned int pipe;
 	int err;
 
-	if (!drv_data->bulk_tx_ep)
+	if (!drv_data->bulk_tx_ep) {
+		kfree_skb(skb);
 		return -ENODEV;
+	}
 
 	urb = usb_alloc_urb(0, GFP_ATOMIC);
-	if (!urb)
+	if (!urb) {
+		kfree_skb(skb);
 		return -ENOMEM;
+	}
 
 	pipe = usb_sndbulkpipe(drv_data->udev,
 				drv_data->bulk_tx_ep->bEndpointAddress);
@@ -254,6 +258,7 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		kfree_skb(skb);
 	} else {
 		usb_mark_last_busy(drv_data->udev);
 	}
-- 
2.56.0

