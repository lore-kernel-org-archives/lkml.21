Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852324;
	b=M5atlmrlK6MZ/O1HykEr9FW9mxcGAhgtLldSO4DoveGYzPCH87NFBHT2/TMZHisTxwbA
	 qJ146iFvh7wxX0idFdQoYzPQ9eO2FznLOGIy8qBewQlhxjIa6mSLATuUe9KjNenkulzyb
	 qGybf3ZQU9hBJSlUZ3Bo6PTuHMkX99Io5G0MEsO9yeySNhOr8QXjhMTXt7WQ3rmNKdvxF
	 khz8VIePA/XBexHl8ZD4In0OIS42cR2VXzfcvpwBoLn0hc2XQN5zHil4i4NmJZVEJrm32
	 WwaW1B74YW/wZCj5piFw0jKMNY0EBXAeJ0hONRDBbfW8Vd0Nvg/Pf/SsU/qNlgvwrCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852324;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
	b=U7cYW01IiiadKyHujBPIg9/tAr02mgv56kYJTfCBpRYVF2yqJXnPnsjOCJYBJsloq4Ur
	 A1eSxl/yoUMTgG7hUd5qq1NOceuDDthhCvZHPC95EjlYboTkIf7OyHQWf6pstxYYwdzQQ
	 k09Xm8lpHfsnA6J5xquOY09L5AZfcBuxvo1senaP63o/00DbUJ0ecpcwAafg4B3bUZOPH
	 p0JrnyS3mhNc2lu47BEwZIt1+pSfB/jaw2P9rcsljxaZ36OtARZFEkaSUOetMzZYyllGK
	 SlZWoFHBa5BXkV5teKjn4jAR8pX47/5Oq+jyAjHyz2at5YBNBdUgpYFSpaBgTpU5v7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9yOKj8H;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BD5606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:38:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BD5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9yOKj8H
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a8eed31158so102524f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:38:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796852322; x=1797457122; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
        b=u9yOKj8H0lORn+RG7PHTARAMtnQrL+rVykVWmMGbLq3JqULsNJFuB2is0FiONZUslL
         f56xpxisGkI531Gc7hpKh05yvlBMbk9IcdrdTzFdhlYoBSNJjSsO8lhChlcRrlQEe01c
         LZ11VHFzrwoEpbA8SPbM8WX1QkS2jM80WE3SZRS+IPrsD9388rkPKi9z2R1rabaFMSti
         zj7/3ubE1dGDX5Pvy/KonN02Lw8mbifQoYF8jvk5qnzeV/E/w7juyY3ldD4zh6ImOGa7
         pzsem6WBylfn4A0eCKiwJ/OKjIbJrqR13gj+fb4x+V/QQ1jdvFkJ6blF9dlKRclTAYsD
         I90w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796852322; x=1797457122;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U7M8nykuyBYRrHTOMSRKlPYaH4NJEGTF45/NKYEpvZg=;
        b=uVTK1qFL7nGud0vJViJQP3WIicYk7yI6alhuT1dFUJUuynJA263AhLOQYu9EEZJ14U
         YmHtGyS/nz6GJmUmZJhVg1BdLDzT5ZDIiMpQHohXqLPuivkv7Y/0yb6+sLtJEHOGT3a3
         /OR1kvGAh0Ntr1gCdVgYAn/zl3XuXiZOKvof/LP8L589Y60lhSUidGlmjAhYh4fkzRKC
         hhzPNk4R1JqPL0YIwYpoIcqptxRdCtr2l0MjAoZgBjrCNXz2jA+rIIElcCNMwkJJaoRA
         TWX8uzVMseLwIofZVe3VWQUAUKJv6KUxK2NGJYcf3vFnRh/UGKoPUbgGY6ek07QeDFhN
         QLfw==
X-Forwarded-Encrypted: i=1; AL+hErG6QJS/sxzerwTG/tZ5x0UwNd0eyEDyoGUMSeFUA3CovwOiB0cZUFaUHSy8BJ2KoZYY66V+6fdhGn5BwkU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XWLs8PYAEX1hz/MdgjABTUdadyFCfj/lEh0hv58RSuFQOrNKL
	WiZPYZzpA3xrOVdslRiMDFSBOhqCiriLUwZYEvw+3RJDcESfy70z6/+k
X-Gm-Gg: AZFdTZee5YKPmlfLcrf5O07TAvjn1Isr5e8X2kB14Zxm6WfNHarQClxg/VV9xfeNs5+
	E7kG6SGp/0qxJkR5IqUYHvJjtcVxTTjcdqJIs26Le2DlkGWa/KAhVl8TZoALrU0DIEfzW7g/4L/
	Re1yt1Q6numY/B8wNqlDQQsfVwUhNFYZ/9Fmpi3dbkyP84q5c3r1drD9AAOamkdxMxYyPyjXj0m
	ojhk03i7SILWbtZOAYdqQBoiDg/ysoPyW/g4KwyQMfrK75VPsndQE/OUJb8fuzyo5/IanIM+MyH
	+GDG6npJYrAC3xxFSKfnbndGSH8/mKZmmgicUzskK2bkNiCdQg6dvK6FROOz8pMMVFUxcom3VFK
	imT/hRFB4WnmG8ZblhC8dRn/ND5T7pJgj3PHEjnYhd8tRQs86Y7Pltj/pON0bp63mQWZnzPgzTp
	Juxp39HXVM4SKPfild1P8HKVVwNRlv1JGuvaH1hl1zpQSuRv4WO6Jw5qnK/2ObUG470KbZpuEOG
	FSCXZi8CLKzieKTaB933OOFMrPuhqiL7dLAhPJvUzS4D2s41x/8uZbuswVOp+f0ciZgyiyZVlMj
	wYHyX/BVH1RvcE+nzTyU+P18qz3Hzf2SBg9ac1db5dPuXGyCgBaKghNasbLIdyXZFRALglp8AX5
	RHqk=
X-Received: by 2002:a05:600c:870b:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bc11eec37dmr40781685e9.2.1796852322527;
        Wed, 09 Dec 2026 13:38:42 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:68f2:6f42:948e:cabc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a036d0asm15383665e9.15.2026.12.09.13.38.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 13:38:42 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: David Heidelberg <david@ixit.cz>,
	oe-linux-nfc@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Simon Horman <horms@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] nfc: nfcmrvl: test NCI_RUNNING in priv->flags
Date: Thu, 10 Dec 2026 00:38:40 +0300
Message-ID: <20261209213840.37140-1-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_bulk_complete() and nfcmrvl_resume() test NFCMRVL_NCI_RUNNING
in drv_data->flags. NFCMRVL_NCI_RUNNING is a priv->flags bit, set and
cleared by nfcmrvl_nci_open() and nfcmrvl_nci_close(). In
drv_data->flags, bit 1 is NFCMRVL_USB_BULK_RUNNING, so both checks
really test whether the bulk URBs are running.

The two bits differ when nfcmrvl_submit_bulk_urb() fails in
nfcmrvl_resume(): BULK_RUNNING is cleared, but the NCI device stays
open. On the next resume, the check jumps to done and skips
nfcmrvl_play_deferred(), so TX URBs deferred during suspend stay on the
anchor until the device is closed.

Test the bit in drv_data->priv->flags, as btusb does with HCI_RUNNING
in hdev->flags. nfcmrvl_bulk_complete() already dereferences
drv_data->priv for received data, and probe sets drv_data->priv before
usb_set_intfdata(), so nfcmrvl_resume() always sees it set.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
This is independent of "nfc: nfcmrvl: free skb of deferred TX URBs" v2:
https://lore.kernel.org/netdev/20261207082901.75050-1-ahmetbilalyazicioglu@gmail.com/
The two patches apply in either order.

 drivers/nfc/nfcmrvl/usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index c9a6b59606cf..f29fa4ba6c3f 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -61,7 +61,7 @@ static void nfcmrvl_bulk_complete(struct urb *urb)
 	dev_dbg(&drv_data->udev->dev, "urb %p status %d count %d\n",
 		urb, urb->status, urb->actual_length);
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		return;
 
 	if (!urb->status) {
@@ -406,7 +406,7 @@ static int nfcmrvl_resume(struct usb_interface *intf)
 	if (--drv_data->suspend_count)
 		return 0;
 
-	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->flags))
+	if (!test_bit(NFCMRVL_NCI_RUNNING, &drv_data->priv->flags))
 		goto done;
 
 	if (test_bit(NFCMRVL_USB_BULK_RUNNING, &drv_data->flags)) {
-- 
2.56.0

