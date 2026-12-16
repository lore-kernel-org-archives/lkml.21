Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435102;
	b=VE3JO/y0FGOTxJ7Z4r9ga3kQhI1DlN0m5Ih26hQ4WJ4hJStRco3e80UhaaP6+3RwHYeD
	 zYehtMdTPagZg8Gg4CD/5EM59C7iQnQ7BFbaEHnmtkE0+9kdoxColh4kMIDkFZEzSHo/5
	 BZHV53zY5JEZz0m7uvFjZckPubSSN8gPXhMseWm4Tk9KE3wlCvSyNv/hEJSf2erwrLpM0
	 yp2FwHXxNseeR9NVeEnMNQs/0lpDgktv1a29WF1T2Es0fDUwDHonIxT5vzXiwwepI0F8+
	 Uy3Eee2M+oFFIvKSOCkddkAgWR6bliQL/sW9QjVf1i7egKHutdpo7r7oIczzBDVRIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
	b=vfYv7diDAmYuIwqJLT/J+D88pFYkfqzQzji3CV+gmYGJ0lGuuXbAa6781cWnit0QQPnL
	 Ag5ivPevBcQAy+T7icnOURU2zdlmuxhaURH+eZnx5BLxTMAA3slw8FHUMhFlprb8CZ1dy
	 pSUhMCzZ0K/aMl/9+85f/uApxlQVTTDlfgVxzqbEiNW542YuOOSkwFVMY0PGMuvK8dZdc
	 EugHcraG6i/Blsa/ZtMIBPKTs/goeUmwgemCR1lcOL/CAeGhT/AL4AOJJbmzpHTj1j49V
	 jy0ffBDki266k8GR4crta7CN8IW5JfQI/+QvONVcOegCht2SZ9Y04guuTBILs4vQa6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cA2dIeR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E1D606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E1D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0cA2dIeR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2ab0e6f9so664445e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435099; x=1798039899; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
        b=0cA2dIeRj6ULRFqTRZxTmdwjK/32iXqrCY8KbsTVfkvREDJAK7W0omabS0ZBWI4tVs
         /RnCsOb2A+1Nb3x7c//IE9K/n/stkZErwlmvM7CMK3TNOq093lwkuW4+xuGax8j3kz6B
         5v6PPJc4WP1VgTzTuR/hTg4E7ZCB6QJri5HuAFIgH3Z0qWYEnt9AWmNKt3qe05MQ3ZYG
         YgzCIfAIJPySNtnOeW3mK3ht+GorGyWbdadqlyP7j+mwC0mCovuZUo3WTbdYIKZFStxA
         390gNc9jCgRbvRaWP4P5ksg/zlKuYcHy2hsgOADSlJjdzKTHoK/jwIkBJwKMVQA1Z7Ef
         dK0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435099; x=1798039899;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g3OGgRzBDx2lf2d4A9AAM/sEmUTGiYNqMrDpHh3/MVs=;
        b=ZaquD5XoAc31//JeQwEyy2BF5fu/A4PKFY6mw60AgNds9jGxlACIh67aTg0QLiJzJx
         tAVXvpSa+xlPkvjRHGVaAptIJGEfHdRotXRkK+1lRscqbK0f3adUt6Zut1ltxEMIjdIH
         6QyT/ij0rno9iJEbob+evehwQ38Twa13wMXwpoalnd42A0MYcWRzLBg/LD9IjIi4MUVH
         5Y2q3PQzCscSFmpOSn9mtyJLdvReDShYemYRBbToLpW00gmPmljFVkYqBMbFf2v0Bhha
         FgdID1vu5JC/hITp7p5kCK2dh8/Ww/AeTA4C96Z8pS93hhu65A9nPc974xRjqx73x2Di
         qkQA==
X-Forwarded-Encrypted: i=1; AL+hErH2Hlp9/diuz06kp5KC7WSqnZkObzuhvhKPFQ5iiXEhq40rNcGOj+tg5RanUTGu12nf/ogAW+sdUUNnF6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqW++HtUfQDpX6j+gfvDOrErq+pLDIQbjgORx2s3a6G8pZGiin
	+DbYbWB44URY6hQy8W45pplf9WY46+qrag+2d6A8btcRJ+ycMOo2aMad
X-Gm-Gg: AZFdTZet1NIhmz8eSJvV1WxG/CMA/PymcuFyCRcOFqQMHTe3DJKTQZCsiPCY/9Lyb5S
	/2tY9ppLb8ovixo4gdt+HyZJh0//MMnM+FRJdGqnypsmdd8kAYagHWkSGSlU1nla1LJhU/SPPjj
	RsJ3vnS7kc2Ecaz25+09YJG40wfIcztdRirJYxFVkjt5gSBAah1xmo8msSfLfeqDsgF0jaNvsYf
	BPxzpUBizdGw9WnJpQ+zNrzalRUuRlKrICxH/mSw8M8CCjFQ6AZ8K+gBKCmRQu6du8nGPv94kzW
	ek0nmEGyswlirMotO+Y3QjmTaKdlxsjYKeTYmrOrhXwbydIVtzdMLoHCoNDbFWyAWADASmXGEwZ
	jSNmFCWWRrFWKtpyLHxa2C2pyqVPjAoyDcDlZ/9jVq/QU3/Pxrn2b9T8GBO4Pz5DQ9JQYV1HR0I
	asx8zwnj7s9Q4mK3ILdCYdNhMBzaAllKBxz+SoGwC1o/5cwRuiq5y7VRJeDgw5Vhr7Z5nGLLJri
	EKvsa+rMiWl10P7seCPLSL9mcD/P/S44lDk2C3mtO0GHRDLsLLi4pIK2cnrjWwp/pLjOLGcYnEY
	VvsXcO/FM/lDXekEQyjQdblcoRAiqLEcqLL11Ij6HFQ34V80jkukr6M9XMAtbL7I+48pn9CQ7cB
	/aSVDjfAjIfC3ZSYbBYlfQbRs
X-Received: by 2002:a05:600c:4f0e:b0:4bd:857f:c20e with SMTP id 5b1f17b1804b1-4bd92cffd46mr55020535e9.2.1797435099249;
        Wed, 16 Dec 2026 07:31:39 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:21ce:a87c:f7a1:3d77])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm48385365e9.4.2026.12.16.07.31.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:31:39 -0800 (PST)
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
Subject: [PATCH net v3 2/2] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Wed, 16 Dec 2026 18:31:26 +0300
Message-ID: <20261216153126.53277-3-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
References: <20261216153126.53277-1-ahmetbilalyazicioglu@gmail.com>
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

Both nfcmrvl_bulk_complete() and nfcmrvl_resume() check
NFCMRVL_NCI_RUNNING in drv_data->flags instead of priv->flags.
Since bit 1 in drv_data->flags is NFCMRVL_USB_BULK_RUNNING,
these checks currently test the bulk URB state rather than
the NCI device state.

Check NFCMRVL_NCI_RUNNING in drv_data->priv->flags, similar to
how btusb checks HCI_RUNNING in hdev->flags. The previous patch
initializes drv_data->priv before submitting any bulk URBs,
and probe sets it before usb_set_intfdata().

If bulk URB submission fails during resume, RX remains stopped
until the device is reopened. This is a separate issue that
also exists in btusb and is not addressed by this patch.

Sashiko pointed out the incorrect flags checks while reviewing
one of my earlier nfcmrvl patches.

Compile-tested with W=1 and sparse. No hardware testing was done.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 42e878df0c1d..f847c9943fd9 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
 	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
 		urb, urb->status, urb->actual_length);
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		return;
 
 	if (!urb->status) {
@@ -408,7 +408,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	if (--drv_data->suspend_count)
 		return 0;
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		goto done;
 
 	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
-- 
2.56.0

