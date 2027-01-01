Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801013;
	b=b7n6+i9KEq6S7rBTGrw+UJRjGP29k9flWtodkSVFJueIB2MAFKLMMSASwWB9XLwg8+F/
	 oQeIfDq611zy3CPNERM8r+jnHaSVKO4i0fLWyK1Sx6HJG4Vo9dMC5ZiPbL+tUitM8XyR0
	 aonmK0FJDfJHNNxSGAJ8w1ZWXDApCnK/Dlfh51VN/SkBhbEveET24fSmYz3e1G01FbcYv
	 TqcY80mWZshrLu+alTfEGk/ydu1zjwlJt/ruNmKm3nAMHQiDr0VEgmHyBlqtlDmuSun+S
	 z5nPnTPm0h9BIF86wg98D+NulmHptnz6yxM/sgcglFPjxmsPbuFuTpLAtamuQ5YvTrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801013;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
	b=fIvZrJ6jC80oQ0Ky2hZGgKElpVSx8yQ3faZVlhgDwF4bncUFPlLxKQr+jr1EGU+HA2/k
	 THHWMka4VpF5EodXYROxTZTpEwR8uchNV9sVdy4HYGiWg6Dx6sX0dDtQi7kaM+3Fqxi8V
	 ofJUGteifl185N5as6qmojoQlnRWDKmxLVCLNUaTImoAlhYV3+Zvv2QxM1JcTRYtfPW1p
	 k20658CvBDag2YPDhM4tVj8oVzPQyhWyzHoCXbmj6f3bqpV0tPUsmpKR8w/YtR/a/1AAR
	 zItob4BwiuS3IePAKCwjCidNvcor9g6fvJO2FxyN5UOgTlCHLGCteeoyD3r7ytMemHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYJ5HSK7;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 173A5606A31F
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 10:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 173A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYJ5HSK7
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf4c2d96e1so5564995e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 01 Jan 2027 02:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801010; x=1799405810; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
        b=RYJ5HSK7brH6+dQhqUk8o1Rhdlp4uAUXAxVI/uJ6XKRY3PrZkLzBgVudZjqgjU6t9J
         vfKBe/Sd3HUndTIjzalbeEw0I0EWwBJgW+VEH9XA5XTA8Dq1OjeG9wKtQuqzgs4VYOFI
         hACgHywJEqfJ8p5t9VleV2xoRqaiNTF4dywwBVuuVQm0Z7DExG6fjusBgn5tutyefIgK
         isOU2NColm6eYbH67i9T/Dq8EfOWe0INsdF8myMUfliZZZLbZHdQeE5EyoNy900Lo76b
         jYvZi8rDjq+LAEdXn8+NtH1kAlZv8ol5vfBtkSchEpgfenhhAJrPBI+lrxd4LZtvM0hK
         ckWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801010; x=1799405810;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ALMqs3X+4Iq8WffREEsajVo6QA3248fTiq0IcJiXzf4=;
        b=zjQB3uL3f0GZkEiyJweJUgvItpmn90j/A/qyijK/lX9ndrfbzQspxQHS9sEdQ/fVhG
         0k34dS7cVNOlr9Jm2rSpYZ0ugAly5esvFZ2JDHokUo36EQbE8IBcfhKLBxEVV4FTwpfA
         ISqwLmzmKRAQga7XCY5LgSKJE2Dj+Bi/B8DsP+4ovEGng45dxSDcjjrMOE1qOevydF/y
         Dp/fb8SWyUXkXKLXjke532P6p60uaanEBMqErzxkkXUJsE1sKZt2W7mwC5jcdb+e3vn3
         02vbwXcAcHpGmUcywj3d4w54cFW85iYPPjaE5BOlek8oyku0F+4rYEjRv8lVIxY9qrz6
         w0/w==
X-Forwarded-Encrypted: i=1; AL+hErGWInyrT6gwAyjy9P58MJRFpXvt7lfC5J4qau68n06cg7gGHy2xnn7EMzgTSww4JlgfBc+1mP0ZvuYSJj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN7q5TlStTdM9Fm7YdB5vcFJinnNYGz/UOgpDKvpWwHD/OoVSD
	kqw01nMGtUPkhtVQNL/uYO0o/9szjf6mkWqW7Xp6ekfOakxP93VIjybr
X-Gm-Gg: AZFdTZfgdQZkYUuHBUAmXGh1IFm9btsVdd2QRNQSrbkTdCsFcYiiONpCBWkc/gsSxVE
	B9Xa5FIC630fBmg+YevaB8gThHcxLuxVi8zbIAff7DL6Axc2ohT2UJvbzlbMx0XCzEBc6duJqJm
	JdTZdxocUl5jaZNTib+tDlwqVzf1wwsrjKed2MvZkD2u2IiUdom3fsj3Q17udBE0epufsKYA/Tq
	rvrvCYFvW5148Aa5VZoBET/nX5x8zfBe/KJ+VHA3YOsmZtRAuuqDqjtXlmmahzB9E5OogiyMVJF
	WHQMEgYvnxyeS3MkzNpYeaAb1cL+w/kp8Wyl2nUKokHdy+XRQpi4RawhrGUkUZ015Rb5oEXxDmu
	EJb+0hs7p223q7g2DQwLOC+0lPID8KJs5YCMGbz7ROA/kdZfSxyUvRH/rKjcSdn3Q6G819gqdmb
	gUF0HLEIKLZnO6zOjH3XJVsZV6KIYlk1S7RJvQH/FVm9o3nXvJCIVmQDbAnGJknK1gVIlC1XiHv
	sd8CFqIGUuCbNc2DVYlteIxmBUFmLSpIUZNEJtLljt/WPq8diZ9SAuPVGqg1mPtRb5/xrtbjorP
	f1mj3owjWS3kpgXF5mw4LciGNLDtnNZ/yP08v6TBQ+exOynNY2xsWB4n6kCfnGprvkBDNU8w+DD
	eoaiekhYupbM83McK4QfqZKpKYejI13uarWGubW9B3tKBrMScXMtpYwcU39VgqKK0MPcxwjeaBv
	xFSBx2fEtUTLwJq/ngKcu5sfY=
X-Received: by 2002:a05:600c:34c9:b0:4bf:4d6e:52ac with SMTP id 5b1f17b1804b1-4bf4d6e5336mr17775445e9.22.1798801010244;
        Fri, 01 Jan 2027 02:56:50 -0800 (PST)
Received: from lentagoniste ([2a01:e0a:d30:80d0:d4d7:dcd6:d4aa:c385])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm985594475e9.11.2027.01.01.02.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:56:49 -0800 (PST)
From: Julien Barbot <julien.barbot@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dmitry.torokhov@gmail.com,
	linux-input@vger.kernel.org,
	Julien Barbot <julien.barbot@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] USB: core: quirks: Add RESET_RESUME quirk for SCUF Valor
Date: Fri,  1 Jan 2027 11:56:03 +0100
Message-ID: <20270101105603.9975-1-julien.barbot@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The Corsair SCUF Valor Wired Controller (1b1c:3a35) does not respond
after a system resume. A USB reset makes it work again, so add
USB_QUIRK_RESET_RESUME.

Tested on Fedora 44 (7.3.11) with usbcore.quirks=1b1c:3a35:b. Buttons
and rumble work after resume.

An AI assistant (Claude) helped to write this patch. I reviewed it and
tested the quirk on the hardware.

Link: https://lore.kernel.org/r/fc41db3e6f8c500bfb72379fef5e91e0@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Julien Barbot <julien.barbot@gmail.com>
---
 drivers/usb/core/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/core/quirks.c b/drivers/usb/core/quirks.c
index 20669ade1..dd2200a00 100644
--- a/drivers/usb/core/quirks.c
+++ b/drivers/usb/core/quirks.c
@@ -594,6 +594,9 @@ static const struct usb_device_id usb_quirk_list[] = {
 	{ USB_DEVICE(0x1b1c, 0x1b38), .driver_info = USB_QUIRK_DELAY_INIT |
 	  USB_QUIRK_DELAY_CTRL_MSG },
 
+	/* Corsair SCUF Valor does not respond after resume without a reset */
+	{ USB_DEVICE(0x1b1c, 0x3a35), .driver_info = USB_QUIRK_RESET_RESUME },
+
 	/* START BP-850k Printer */
 	{ USB_DEVICE(0x1bc3, 0x0003), .driver_info = USB_QUIRK_NO_SET_INTF },
 

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.98.0

