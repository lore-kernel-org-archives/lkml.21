Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523510;
	b=E+bPgeKi61yA+FRWU2bL9oxCMm3XDl/JjUAES/VUffSt7yIorLm5qXGTaGhYiBjDGBik
	 PqvgGw0xKUvVDPmE7YV4rt97v749G9nTUi6NCH/+9hK0UitOs/T1j2oDKzgdPr3p1OsGm
	 41U1K2fsHYlu8k+O+YjOwJSkxssSg3rJiFMGURvGUSSWysovdReODkTFiPsBOMCbls7S3
	 svMq87+VeIXIUCh24OXUj7WTWoVgvLAeO9hxxIQr1rMSpdI9Q1n96+Aj1LIyezZUWOlyh
	 vWV+YH+zBXgf96d5jOcb5IrqWdJFqYarEHXlcxojeRGFIacBfdx+CpwnHiP4nQmnSHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
	b=D7AWe516BCvZY7QY1+bWZxcoA1mnfncNTNuGakyDOrUQQvtBUs4TGIP1U1gGuu66Ep1p
	 Q8AhZs1sJGUCEfKdb2Y584hSkpdq0FnplJUSCV3IIvb+qRQE9ZVW2VGo0UPvyaU1PIsRU
	 5kGtMl5KUzHNU8Rr9jzSjOhVVvcwJduy4Dq8PrV7ykrACSind2H2V/Nef9XkW38zY+mNk
	 iRhghfLsUeaBYP+0KkDlczzOSRz11NhLLkbDR5U5pSLNz1ULgaHADabC+j792jYTLklma
	 26uhgNs94mEgoWn8Kx7AQQWcgRH97NPUbL5Rf19AvFlALnd6lr5FoVJm0FbKbAMrCXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZvarqyV;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E797606B7F7
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E797606B7F7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qZvarqyV
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6756bb1cso888315e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 08:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797523509; x=1798128309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
        b=qZvarqyVykPgRBf3DE0aOEHkp+lKp44GphKCalz7IY98u6EJPLJVZpBqlTjMo3PhZ7
         bsCfz/hYCgJVMRWqHUYfecbGara7FQVIDK6Zbwf4/EWnJhHNl8WXFZub7oju7aIzMEcr
         rXL/jippfz3aHX7aDDaDH9flSAtOKC09bj9kMjCoKrDxnQFKniaEUBn4AVfRZmZD5N71
         r5fWBZdvm0Nb8CB1uMHpNlCsXyCcCa93TuG7NOZvdfHxX7rM3TMWjrUzAxT7JtmW77+c
         Pf5/vmHSrzhbcDEpyxXR3l5WYFhpJvgFbgVqIdx1Rr7TWCGLs/KnW/Xqu5fYDsbtQkcm
         KJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523509; x=1798128309;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZEuuOJMnJzRE1W5hK2OrekFT4P0cmmM/sQXgkbMLWIo=;
        b=Tu7Nw3HpTh8bdr+ZTyb5mOTgi++amJ7YIb0Tow7vDsSAKDn41zvbSQVSZC8ihlVG2u
         tHKSNrwI9G7435qrg0oXYiltZsL8dO/yx7TaXhYa793dYtUZ2pVeLvLxzpY5oH4kzw1Z
         1BI2PIXlPW2yYOMPZ6eWhtQ+8q27TnN/tdtmM77+/+AOsci5WFmvIajQbmdBz3HwQVEu
         HQhrM/sY1UdGPUnTj/JtR/QxUs/WZZXtrpsTBFGwdjWnEjoM7u1fWwmAWIXXQgt4rxnH
         f2K8aYxKz/16F+VKaQ92t8Yy0axxGXHPUkmAIX0b3oBRC/gtAGrrbLNVqm82/BJe0t/3
         ikEQ==
X-Forwarded-Encrypted: i=1; AL+hErHt/j2/UBYRbax4b5UNrwrHuPzVGuey/iVd64XMcm3vDuxCspePCOW4V7EoA8rebEGR42dkVBiO1FgxZbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUXoRK89fHGXzvAYbDqqcpO7gI2UJOOl8VlEyLTVPjJL9awGiS
	oEYytcDPw7k4+kl20RO6VwUHMDBP8wtVv7ci5VwlGX62tO9r5MyZqcL0
X-Gm-Gg: AZFdTZcZ8wv8E/EcrDIqFMNZ6SSLtxJ//DGou7ABpDTnomoJ9BJfr2idqRNbyuXkzIo
	BO9fMhq9cswBGTS52ISyjqwFpteMGkRau04KU1M9zvJ7NGj1Mco6XpmVJnxZNhay84Ymtea9d5y
	+gj/zOJgGCJPOCVFwO9gp1PetufYcFulJIDcPInfHy5bR7A8l3GcNkH2z0HTvWgL7JP+eMrJK6Z
	p+JcOIbMKJfgB/mWWrNkeWW7lpVWThpq4qrzjT/dNNcXvvSMGEoU8B3INx7PXN6fxdgi6yWx1jQ
	vietHHYnjOUCMlKvfP6X99wVirlJV0tJWGZlOgnLIRy85CWtgNwijYHdgeHZf0zJbW2kUKkdqqq
	eZLSUfQj113/0B042hGjzAEpDY0OuzQRnNXJBTUs9SxaqQ9jWoOKgCnGmJyzPKVxyxyIxWOaXBt
	XCT4NqqqX5ADH6+XVtTFA1JjkrU+CLviblFqp9iUW3bjp5McaLri/vFpGqsAemk6l8wMzp2tuBf
	37HO6Mq4yYELf3kwso0Jf3dDYR95TAC18SzLVdkZXsYr6MnD5KbRUc3ikWZmMmhRS8A4ICtVqzO
	e/iA1j1IhXDSjC2phyv+DUFnm3k0E5KwuCsewno1suNEDtT5hfESnuPnO7BNGii6kpHpA0TmqWi
	mZdjYEAoGmyJ0q7mQZK8iFqZb
X-Received: by 2002:a05:6000:24c1:b0:4e9:c2c3:9a67 with SMTP id ffacd0b85a97d-4ec1e13e517mr4494045f8f.4.1797523507862;
        Thu, 17 Dec 2026 08:05:07 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:9810:4a82:66e7:5b51])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm14210046f8f.35.2026.12.17.08.05.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 08:05:07 -0800 (PST)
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
Subject: [PATCH net-next v2 2/2] nfc: nfcmrvl: drop tx_in_flight when URB submission fails
Date: Thu, 17 Dec 2026 19:05:00 +0300
Message-ID: <20261217160500.27476-3-ahmetbilalyazicioglu@gmail.com>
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
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Bilal Yazıcıoğlu <ahmetbilalyazicioglu@gmail.com>
---
 drivers/nfc/nfcmrvl/usb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/nfc/nfcmrvl/usb.c b/drivers/nfc/nfcmrvl/usb.c
index 3a1aba39c592..ba63c6d0dfdb 100644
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
@@ -257,6 +258,9 @@ static int nfcmrvl_usb_nci_send(struct nfcmrvl_private *priv,
 				"urb %p submission failed (%d)\n", urb, -err);
 		kfree(urb->setup_packet);
 		usb_unanchor_urb(urb);
+		spin_lock_irqsave(&drv_data->txlock, flags);
+		drv_data->tx_in_flight--;
+		spin_unlock_irqrestore(&drv_data->txlock, flags);
 		goto err_usb_free_urb;
 	}
 
-- 
2.56.0

