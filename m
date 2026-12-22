Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966815;
	b=eo9aW7pYKbXxZsbJ1ALJpbgb0d71VkAUDiEPUlv6SB4GSyZ8PRzAKWj9VPQMteF5ANCT
	 FOX3H5Bp2xFyYXbQrKYm6TNZC55v74kII0au/0gV+XuAJsAC2usuHTU8Lo/e65apkonfp
	 1bUP+EWzjE9K0DX7UtfNVnQq9FppklBluurYeum2XjdHVJ/iX9YtTo8b7TTt+9O0m8oFN
	 U+U9UFuKdTYkD3fXBgciSAd/LtpUmfaOEp6pH3nMxEKBm3YyTOf/M3ydhhopdSHwlSE3d
	 JRTpUOxPVSuSzABlsPhZlD+B94CXgeJSQ2W5n2M3yZtuBFGJoQWJx7Ew2AsPHXlBtwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
	b=R/Wll8Yzi0YNy5t5FItp27vckQZMNWKgPA32gvGSvODypxYlGN7ycjeZA/AfAxw4Cze/
	 BMRT39Q6l3TuSPUurNkb3AsVl1h6cHEKBQ7MvFPbd5OrnupmUOLXgCJIccnHcDV1/JIMX
	 YiDyLbpeyUtlbj6FSBn2erJOBVvXMgm0NUcbqsqtbcBkTyv83aR5WAl22skjrYRolEsEQ
	 p5VJySxRPeGXnomavGWkgfdkmN8aDX0mk5IFUb+LfU7JUCzgf/chPCZ4ShVs8T0O7ywKd
	 HvA6uoQjDHX4U9YvU/I88hN+YTQyilYehDMTfpi6b0GexRdTLWvKvH7yIjxkWXch6Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w6/XCE2/";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEFF606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEFF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6/XCE2/
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so8077985e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 11:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966813; x=1798571613; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
        b=w6/XCE2/kH/V8Esn5n73DKDrlwtBKnsZ3B5IlKbTSaOFBSt/kgzr8uIM/e7Zfk83oq
         OEJsWBVK+Mq/JLqq1HT/eDFctPTJkhEWUGrDGKFEkHDi+NYOPmEW0B9Yl9T0bCI4i8IF
         q2H1zrQY6CD3niXBrac8EkVh8457ePFjKpZL5B6EoLO6JKpeTSNYcm0XjudOGNUiDGfT
         ROafld2cwvwjppdXSgwQgk0GFuZl0Hy9xNabLuV8qdp2TUuqkCPzfA+YWTn6yow+7qpU
         Ujz9Oxxa/Ib+t5BtgbSe7q06X1dMgf0n+CoDJwxurepEJtM2UASbTt0xSDtM3QN5kb/R
         JCRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966813; x=1798571613;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xJ6ljSDf1kna4sgSxPM+D26s1rDh1ueesQr3VmBXquk=;
        b=aGVbDfczpTxgz2l9n4IPkqUEeXqAgXWWxlsum22pSPeOnriB8KeS/iHmB2BdG7M3NO
         zsn25h+iQCmg+F15kKJVrsz20Vj+USxJEvTddzVCeQ+SDU/5IsZinE8bxA5RwkI7Bmjt
         tHA1kAwfyglqhx7bKk9bebJEg4D/Ut7V3VFYrGYUnuq/gf3zH4Aiqha3hNB93Rvos0sH
         E+7MJX0xxa/Xo7/Gq+UsTRBveW2aOzn0afG9ssorRtox9/DrnlMV6BVJC100VV3Ybso9
         jTrHOvVEfb2rv+hYJNgHLM0IAKryTqj5DWt0EBIroCbbR6fDUHOje0sOi6KtHUDoUAOc
         mc/A==
X-Forwarded-Encrypted: i=1; AL+hErGQF77I9Tmt0Itab3803HtOgPwkIgIRhcWxxpYtNyy7aP9Mpd6SaVrEx1dxEwyy4//tixtQEkRkzQxweA0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0kfu+b/LgI64XLKAXhDwETJWBZ5RuNovkXEkAbmk1EKZ7Ojc7
	rULYWe6YTc/Zgw1D2tAq52pe/dEtbQKy5EZm/UefTt43jKQfjA0SqgG7
X-Gm-Gg: AZFdTZc+W+1yTjqMmCjsYuuoQjKGSZnOVGRX4tycAU7VxV4ol/Wwv82NW5kL6iktUJi
	aCHiM/aA9TkixpiT1eV/S8gqm0pXQAiFx9ch/w4cQBgAhziwG9t3mrUZCNioZkzt8hg7PN6gtWN
	Rmfoax9V5obsVU5IPXI1ws221Eup8YjQR7vbUnOquEe/n7Me6aE4vTU/KkquqRhQ3YHuN3BkMmC
	yZl4TXDc6KIh8WYSHIRYj4XldkfQbS67+28hcNNyrXkQSz+HSxY9IJ8c3J1f2xAjLd1+WSN5tyK
	8bYwqiXo27676LjAFQfETvzYEqNZ87R4rWSw2UQOeEOk8p/djxw8CxpFcsNOkR6ttBGDwD5AxaF
	i038TzL759scQu8PAwh3q97LL3wPIGDI6UWzZUaB0S0zAyQjHscGQkAW3QMsoyPWZSyz9uAZT0E
	DH+oZP5kieHo/N3tF5skGas2NakX0QAs+P3sMCBW9t0ppDEa2NCD+Y5d4eefUhUKtHrITqGqCiM
	3nwZzggzMyX6OT2ak+nu0+lPxcUmJZ5bJFoFy3nIammuZ+lbcNbnM4TBB3AohfKEoKZ0gYo7z0M
	hKg2lt/jrKXRN/Pzvu9YjMjNTTYV7Br/yeyOoI+Ex88pzq0wEcAnL3DY7KneYrdwsdBDgZrevKk
	VL8vIIImgWrmQ8fL5qwwxR8QE2lhWcrSSDVz4dYQ4pF/MVQ4ABzBfGUylFQLjxDFHEwLHL84mBv
	lv8xHnsVN3zhQZdtpNNQHBiBFelen07D0hZg==
X-Received: by 2002:a05:600c:8709:b0:4bd:cf90:1525 with SMTP id 5b1f17b1804b1-4bdcf9018eamr58696265e9.13.1797966813201;
        Tue, 22 Dec 2026 11:13:33 -0800 (PST)
Received: from kali (adsl-218.176.58.241.tellas.gr. [176.58.241.218])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46fbcbdsm148840555e9.4.2026.12.22.11.13.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:13:32 -0800 (PST)
From: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Rosen Penev <rosenp@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
Subject: [PATCH v2] usb: fsl-mph-dr-of: don't fail probe without a vbus-supply
Date: Tue, 22 Dec 2026 14:13:22 -0500
Message-ID: <20261222191322.89219-1-lefteris.koutrakis@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Since commit babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
the probe calls devm_regulator_get_enable_optional() and gives up on any
error. That function returns -ENODEV when the device tree has no
vbus-supply, and none of the PowerPC device trees in the kernel have
one. So with CONFIG_REGULATOR=y, USB stops working on these boards:

  fsl-usb2-mph-dr ffe22000.usb: error -ENODEV: failed to get vbus regulator

The supply is optional, so just ignore -ENODEV and carry on, the same
way dwc3-generic-plat handles its vbus.

I ran into this on a WatchGuard Firebox T30 running OpenWrt, which
carries the same regulator patch on 6.18.

Fixes: babf965320a6 ("usb: fsl-mph-dr-of: add regulator support")
Cc: stable@vger.kernel.org
Signed-off-by: Lefteris Koutrakis <lefteris.koutrakis@gmail.com>
---

Notes:
    Sorry for the quick v2, the Sashiko review pointed out a cleaner way
    to do this.
    
    Changes in v2:
    - Keep devm_regulator_get_enable_optional() and ignore -ENODEV instead
      of switching to devm_regulator_get_enable(). The latter falls back to
      a dummy regulator and warns on every board without a vbus-supply
      (Sashiko review).
    - Dropped Suggested-by, since the fix is now done differently.
    
    v1 used devm_regulator_get_enable() and was tested on the T30. v2 is
    build-tested only, I don't have the board in use anymore.
    
    v1: https://lore.kernel.org/r/20261222184937.70785-1-lefteris.koutrakis@gmail.com

 drivers/usb/host/fsl-mph-dr-of.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/fsl-mph-dr-of.c b/drivers/usb/host/fsl-mph-dr-of.c
index 7d46586e2e21..f8d44a011ba2 100644
--- a/drivers/usb/host/fsl-mph-dr-of.c
+++ b/drivers/usb/host/fsl-mph-dr-of.c
@@ -248,7 +248,7 @@ static int fsl_usb2_mph_dr_of_probe(struct platform_device *ofdev)
 	}
 
 	err = devm_regulator_get_enable_optional(&ofdev->dev, "vbus");
-	if (err)
+	if (err && err != -ENODEV)
 		return dev_err_probe(&ofdev->dev, err, "failed to get vbus regulator\n");
 
 	for (i = 0; i < ARRAY_SIZE(dev_data->drivers); i++) {
-- 
2.53.0

