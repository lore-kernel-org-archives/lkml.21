Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348056;
	b=1KP/xeezPn4lNjeQTANVrAfXJ1SOI2Unn1g7VNHy7DLuTbygAo6Z3sfVHC/CKJvA+eYx
	 W3z3qS6lOvKYo0cVAxBuyeyOEbcaX9lZIx03tFkZyR7Vx6hPBxOz/iaNpyblCf+yudN4C
	 vniFlvYMpi/4mRySYgYdZvnP/u0DriqS9dqbpKqsKtJC++u1uwfmVd2URMJDwQ7F+x4wB
	 +k7rf9+Kf6MN+ruAssWe95qomP3FJMTRTzsimE2+XTi5hBXoVU7Cq/Yy/0JphXvERMJLc
	 nnaCGH6bhTYZ2Ps5VW5PJ1LT8Frpk5Dj3uURJnDvoF0+OKRsK3xzyLaJOA0uyj8G1vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OfTbhsP2vhgUmsjuXQ9P10UyHXEIoh1AOkphhU46J24=;
	b=l8A+5Rs4SGkUs9WxOQQAn3RgbIHfOMY+OOO17XUxZ+OejXi1djM9oDuVEfpRNeZDHTfs
	 b/wK53PIXmV78d12rCR8RWQH2CjYHns+a6wROByfqaAPvjXEl6lJe8f8jIGoKuTPv18I8
	 L4lN1vLJ+nud7fdiUxLSEa66j4u1fsKpnqyUqepK9IRm+J1NonnPzdaG1P66Loi4vNuld
	 PeU0A+0sgKA/+07UdlIY8AiDcUUktlLgue8aes7yvXotF5rnzelSJc0hUNE5c3vZXRick
	 i1qrK5O7JxLLfBpxMWVMsRyHmpUt2RQJsokhENmivQuM/AUpUfSMy8B/ve/8qYxb/zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="T0C/e33D";
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC72606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AC72606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=T0C/e33D
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b035644debso8922671fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797348053; x=1797952853; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OfTbhsP2vhgUmsjuXQ9P10UyHXEIoh1AOkphhU46J24=;
        b=T0C/e33DSWt4GTaob5FReA8DwUORwNg+/J0dyYkPZH7V29b8eTaJ0j6b93aQM+RwXI
         X/zCMuBy9+NZl5sN/9Lqt2tE0nxLh2e5Fq5V6EZ1XcTGtuagvakVIcCiaAY1whdvo/EY
         gM7NE4FyOkJCcUEEVp8jR/VILDguzBhHBT/W0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348053; x=1797952853;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OfTbhsP2vhgUmsjuXQ9P10UyHXEIoh1AOkphhU46J24=;
        b=yoSOlU4eS/0VAyPVD1Kz/ICRZPZ1UI9LHKJXgxG4RLn+DITDfrVom86fhD4cNGwqlt
         53aTrZmxNeo1tBfaGMXpTqacN8HhwuTkStV9hUtJTFPKA+Sxg6kNeuM2IG8rbFnE9cpH
         aKQ28kymtK+1COZw35uB8yPXGnLSLAFKyVnEdp4rIXxBCL7FMsX2QUJPvbP3wAuhxDYg
         FcZIUdVX1wnavQj70kIEArR6iyDwjVsCm0d5rVXG1vPmbR1hg0ZOpa+Q4daNxNY7z1EY
         PZoSY9CswxjarTE+vsBn7nvujQLaVakoh279lCZihl27XTCXeekAF5gA4lbUXTBEU66z
         LIoA==
X-Forwarded-Encrypted: i=1; AL+hErFKbWZSh9RtlKtuDDY4oIZLKXb+KTW3bnD7DNycGbj5GbEJjZByz3xsb7EyWr5crONCiYvr35iBHB9nss4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPV64Wuy06sQRpUYrMJUwu6GVUC/MikUEKiWl+92Zj4FurXnCn
	el4ow/EQAvCcT6io64JUxDt1+M9eYbIG86IGdTqOwes0ujiAuYAod4g332d3Rq0f3w==
X-Gm-Gg: AZFdTZdAbSEtjTg9wABRPRhqDeXhs6x8P7iqhMeSTvp1sodODahnKFLAaci76sT+ve9
	zaZ/h2HICFpUnMpRXJycoCFcOfgajgqilZHl5xpKIvQHoQ9Fo5hhvLJXyRC10l5d4+ZHzBrmwLW
	1dDFDfHr+vgXfDrPiwq4M+dADpexbR6EkgK9QoNJZ2F1lGfOIk3rElO6bbAxoTUOE8OPCJsb78X
	wTfJJpH3P848Cz4rLdp3jcaKU/WdTGTN+Ay6tt3BVM1B+BQdu/Yp/THCFATYd0L3zRV6ylYhlDn
	p4AsSFT9Nty7ZF7kKNLvJ2hcHfcKNh2P0TMokmjXVDlVpaESHuHJQ2dprX546JBpArwx901Cl56
	20vC/RujDdLBCxJT+MHUOjpQSA29xDlrEEizTvHY9Nl6fdYsF4usFdYREiwid/0L+coTVuELCa8
	TIJMJbzFdi/OWj2OQ4gFNbSr+xan2ksxwPcTwWqBqbDzUhSZsjkbPy40AAI6zZelJh+Lk2Uq5R7
	GBUPI73SVgju9XzGFI28TIX69+Z/q8q7kWFOeeWc0zcLK2D6IU39vfpJ3N/MT5TEW93l+F20OZK
	pD/PekMdce4ZKPxAa3Y5b0+vGwi2d/zgGaGPr+EI7Hd8qfd46By+kYWuTBLxqlVyDc006c1sbpJ
	hHcMyV9RK0g==
X-Received: by 2002:a2e:a5c4:0:b0:3b0:3ae3:50c3 with SMTP id 38308e7fff4ca-3b87504f369mr10226791fa.18.1797348053551;
        Tue, 15 Dec 2026 07:20:53 -0800 (PST)
Received: from ribalda.c.googlers.com (214.118.88.34.bc.googleusercontent.com. [34.88.118.214])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b8db105bf3sm5263641fa.37.2026.12.15.07.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:20:52 -0800 (PST)
From: Ricardo Ribalda <ribalda@chromium.org>
Subject: [PATCH 0/2] usb: don't build of_usb_get_phy_mode() into every DT
 kernel
Date: Tue, 15 Dec 2026 15:20:48 +0000
Message-Id: <20261215-usb-common-v1-0-b8cf586ae8a2@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANBaIWsC/yXMQQ5AMBBA0avIrDXRohFXEQutwUi00kEk4u6K5
 Vv8fwFjIGSokwsCHsTkXYRME7BT50YU1EeDypSWSpZiZyOsXxbvhOlLnVdFlledhhisAQc6v1n
 T/ubdzGi39wD3/QAUmW3+bgAAAA==
X-Change-ID: 20261215-usb-common-bd56384038a6
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, Hidenori Kobayashi <hidenorik@chromium.org>, 
 linux-kernel@vger.kernel.org, Ricardo Ribalda <ribalda@chromium.org>
X-Mailer: b4 0.15.2

Make of_usb_get_phy_mode() build with CONFIG_USB_COMMON instead of
CONFIG_USB_SUPPORT like the rest of the usb of helpers.

Now that we have an of.c file in common, move the rest of the of
helpers there. This does not give us much besides nicer code... so feel
free to skip completely.

Testing
-------

I have tested the following configs (on x86 with gcc):

1. USB disabled, DT enabled (allnoconfig base)
2. All modular, DT enabled (defconfig + COMPILE_TEST=y base)
3. All built-in, DT enabled (defconfig + COMPILE_TEST=y base)
4. Built-in, DT disabled (defconfig + COMPILE_TEST=y base)
5. PHY-only modular, USB=n & USB_GADGET=n, DT enabled (defconfig +
   COMPILE_TEST=y base)

Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>
---
Ricardo Ribalda (2):
      usb: common: move of_usb_get_phy_mode() into usb-common
      usb: common: move remaining OF helpers from common.c into of.c

 drivers/Makefile            |   1 -
 drivers/usb/common/Makefile |   1 +
 drivers/usb/common/common.c | 160 +-----------------------------------
 drivers/usb/common/common.h |   4 +
 drivers/usb/common/of.c     | 196 ++++++++++++++++++++++++++++++++++++++++++++
 drivers/usb/phy/Makefile    |   1 -
 drivers/usb/phy/of.c        |  43 ----------
 include/linux/usb/of.h      |  15 ++--
 8 files changed, 209 insertions(+), 212 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-usb-common-bd56384038a6

Best regards,
--  
Ricardo Ribalda <ribalda@chromium.org>

