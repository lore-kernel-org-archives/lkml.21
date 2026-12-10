Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939828;
	b=1FoYvis2BXECacSs561lw34ZKCX+Xh6W3/6ycfERZ+zt3KHHDde7o0Xk2UokryXvVJne
	 MJ5r+DOGXBC4b77X5IUk8VcGO5NViNF1q+aUV/6hGLUndWCpzLiSLvyfM9bKdx/jK3Yr4
	 /aRNEp+oFx3MEkOvl+5xo9xBK4wXir34Q5jQwcRkCEseCUncekmdWUmg02ptC1uDcGH1C
	 EhRD7w3eAcdnm8GnqJ2fpdgUR4utMXYM+Zu/WgkTDgpiXxCn+Ed2d5I72oLeOffd+KzSx
	 QeJg6SZTxYp9F8+tAHHL9rRNoCRLXlmK1fDxRQErqx5etSuvSolwpbh1KNNdEml4SWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
	b=ibEhUZZ0+yz8mKLCOwOwEYt+mMWFxWpLa+beYNjbUvfoklyzFzGZY8fbhvYBS+RaoImL
	 vOJ7LMj1/HhkMa0tZ/c418RQ9ZLu88XBfarC1CitVJMKUIYC4DcwYEs1ovchnT4LPCiiH
	 vcxqEgdbUpLuwuQyeqNmzdYria8NXoo6J7NBbd6zxW0L4Wzi7mj62mevJ4u+6tijBaaFv
	 wIE59CGowDEypMvGGri1NCMqOPNthzHSpBB5J0VP/hVaOsaamzZxtxCHS05bvuof04/WU
	 wY8VbUt8i+MObHrUMrx41JgapHRjcvtSwEO1kv4S9AGgkP0Y9gOHggOQZ78SKguX7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPYTRK5w;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAC5606A686
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAC5606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPYTRK5w
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-49355a50d11so17954f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:57:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939826; x=1797544626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
        b=vPYTRK5wdAbB9VzzgTJvyPu1lrhTR4A3DfOwBJHLmkvd/LeVV7Zwyu2YFDdiFIHeuy
         9f071ruZ653I5f/miVpP9waWdSb+0N8ZfHtw2JPsaZ6b6oXAbm3GyvbHExG7xYxA9CXf
         3D0SzRzcCySO0NxFHFyIg90JwG6N13VM4mGo0AsOltXqHjN2JUDIeKS0D05eaSOOfs2m
         jZGxaQ22buENHX6IrdSKaylEWsxtgTYKo8rKSN4iKsE8wpXlSg5+Z8UkF1HRtwUizcCp
         ueka8eO6lluBSbi6KE2ge4Scic33ijS5l2zXLUsnYEmpi4EfEhGdBvtzcItOtEziMOor
         yGDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939826; x=1797544626;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Q8IVh+rkDS5TR5q3AjhfAKSCPNDFKmRIQZFaDfRqjU=;
        b=MsEgnMq6bJgShh0AzwAB7792T8oq+uPjhv8NNA5ySoFIxouQoR2eOZGunLFCS6SWo5
         CEhUGRj0uFV0oafbe+D8x2up4MrtX16yhgVr1jD5omnQej6U54rd3rzdzA30USnIYLyL
         cnJpd8MJP7r5xXOYQn8t8ipe1JZgpe13aXOxrKHmRisCNSpepxFzEJOfKjUZaEreA5WS
         3Q6Zc6/rYfKumlqQU3KAWeQxXZxUtiCcm70RWSVM2Mrq7GRaUAOKoHpbpI0x3a6f/btK
         cUB681UAZGvNulXhIYwgZlehAuM9m4nACO8aAhRw7HXMRWI8wO2KgkCvHa3V1063sc57
         AzzA==
X-Forwarded-Encrypted: i=1; AL+hErFWAjRixUG1wpyoLzKOrMg6yXmVB49YCQmCbuxLFu913qpTsRjKQd8niUgtqo2PQFrR2I+VBOC1g/O+k8s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAGTm0HsyjkGdtcOZSnC87Wplh6p2C4i1uJUPhho7u82Or4dWr
	YGGMtWvQaTGXEmA6+gb1l44KrPyoMZugfti55CwU/tQqSjimZzcKwUB6
X-Gm-Gg: AZFdTZemcn9IyBVRIBnsO+CfowIqKGtYpc8lqMcdqVx5Sed07BYUxYez3cqhHmHWD1G
	j6x7/mQC0r5kUcMuIxcEkEBOXUlRDtwYxd4c0/9BNShGr6MzoPA6JgZUFbkzg7LQT1H3w62IB2K
	BwkZnAGtev1vB+tFTu1NzBh2PMx2OJvlMEGzLgzPOTyQIYKBS18Ro770p8VleVButDJxGrpKSrq
	YwsQ0nh/36RywXz9/hP+327WORdDRb87mAqtPeIsuw0jE7ene0+V/boJjsyiKSps3nEOJxNO42u
	csu1Jq2QAWdi/1XrdbzBAgaCtMtgy98s+tl/XFqcPMB280PEnm1zEon2nxaWVu6m3hCuHaz/rBI
	9nH1t1VMela0h44lJuKbapcILXjtJB4DcNRpVZPj+F2nr1HV7B98+iVnCzdwWLJ15XIaKVCpUi0
	SW3DMIqQMX2I8g/1FAaqZ8S1weEPdh16n8EWVZX4LG4DllHWk7oZYhGQbHTzwKiXZzs9EFlfWmZ
	o5Ye8R7mm4ZvlTZwuA2ulqzearFV3DFmBFHFKfTbvkhj6VH3d3Vr5yyvugctS2kGFwthYkuh/P1
	e6CkJpm60MlQl4GUMX9Pv5tyqnI/Tgtfqbth+ssyqRrxb4vdLoDy+JguffsXVelvqqdM1ZvEsg=
	=
X-Received: by 2002:a05:6000:1a85:b0:4cd:6af4:aff9 with SMTP id ffacd0b85a97d-4e340474c84mr896751f8f.6.1796939825714;
        Thu, 10 Dec 2026 13:57:05 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:6d4e:45c9:496d:85fc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34290baa3sm990372f8f.46.2026.12.10.13.57.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 13:57:05 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: netdev@vger.kernel.org
Cc: david@ixit.cz,
	oe-linux-nfc@lists.linux.dev,
	kuba@kernel.org,
	krzk@kernel.org,
	johan@kernel.org,
	horms@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net 2/2] nfc: nfcmrvl: drop tx_in_flight when URB submission fails
Date: Fri, 11 Dec 2026 00:57:01 +0300
Message-ID: <20261210215701.55858-3-ahmetbilalyazicioglu@gmail.com>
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

nfcmrvl_usb_nci_send() increments tx_in_flight through
nfcmrvl_inc_tx() before submitting the URB. Only nfcmrvl_tx_complete()
decrements it, and it never runs when usb_submit_urb() fails.

The counter then stays above zero until the device is disconnected,
since nothing else resets it. nfcmrvl_suspend() returns -EBUSY for
runtime suspend while tx_in_flight is not zero, so the device can no
longer autosuspend.

Decrement tx_in_flight under txlock on the submission error path, as
nfcmrvl_tx_complete() does.

Found by Sashiko while reviewing an earlier nfcmrvl patch. Compile
tested only, with W=1 and sparse.

Fixes: f26e30cc6b50 ("NFC: nfcmrvl: Initial commit for Marvell NFC driver")
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 6d4a3cb21d54..3d79507de2e8 100644
--- a/drivers/nfc/nfcmrvl/usb.c
+++ b/drivers/nfc/nfcmrvl/usb.c
@@ -220,6 +220,7 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				struct sk_buff *skb)
 {
 	struct nfcmrvl_usb_drv_data *drv_data = priv->drv_data;
+	unsigned long flags;
 	struct urb *urb;
 	unsigned int pipe;
 	int err;
@@ -258,6 +259,9 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		spin_lock_irqsave(&drv_data->txlock, flags);
+		drv_data->tx_in_flight--;
+		spin_unlock_irqrestore(&drv_data->txlock, flags);
 		kfree_skb(skb);
 	} else {
 		usb_mark_last_busy(drv_data->udev);
-- 
2.56.0

