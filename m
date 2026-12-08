Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745996;
	b=0XYI0tEiYSZg3YsiidCP/JgFn2othweHsR03CHTsP/jmA1rs7PJ3hcqn+xUw0Hrtz46J
	 cIN5N9mkmAiPJgrqfIU+qaXIrBtony9D7LWl1xcWj2v3olJF+WDXCxBXOicn8tOSySWIu
	 xyNAKjNFG6inFsbCXtrXgjSBCnRT/24+zzBge6ObotIHY0uXonW4jkXvWN6bWj59aDuVx
	 4g79FiwcPwd8jlPNH0QqVgvGsL/7JoNeVJThSti4KeMqE1xLrcU+dLlCezIB/T68MQYNm
	 BklRwB/2+LtOjsRF/GXTXI5rk5QX1tjh0MYmJa0ymjyjhKJo5KECRIOaVy1Al8hbSSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
	b=loeYJRbF9H1pQJDHAr2EwTUadm786M9dlfoP+qFZBF+e0YHCPMIRUAXw0OxzxQoRcDeG
	 IKGmXc9vlbPtvKLKcIwPTs4aeQ0ZpCXAlZd4Tck9CDSw9pEuC9FOkMGV20uAtKV4Tj6e+
	 oi6Gys9runAhq4tu2WjwAPoSEK9Qb6nhFLLVZ8VAcb7Jhkioax2rUdPe5+ZVZ/JLZVPcJ
	 BhoMWbKdGbOWN2OnblpABK5kbpRjklq7seU7eHO4IVN1YZiXdA5igYNCTMJNFkdcgjh3Y
	 NeMYyvc1ITnxWlpc8ID/Gge4Any1Zl/OcCe5NUXi8xKBsRw84c8tRy5JL1RhMuqDrqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFqhok9I;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDFDC60A2625
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 16:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDFDC60A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFqhok9I
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491971ac844so4070711f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 08:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796745994; x=1797350794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
        b=LFqhok9IyDilZ6cStJqkzyLIT5xDccA0ekdN6HqPRn/Aeg48v5LKf+PcaXOoV0afph
         epHsbdQOPrB67Yts34MHeEyNsXsttGLcC59E+wM6/iwDHxwhCuKLnEXiVWi+hpSmEXEx
         PXu/oRjlMSE7wx+hmiBwzlOPTcSOWyXAXSMVVg4c0LjWZOLjymQkfK2tL3DEwoAeURcG
         8/R16k08i0FNzNQiNENhjc7Q8pvzXmvrU8slU3oLU4dg9HWTRMfj6tW4K9faQo8yaHse
         UokGsrUp8zHoMX4nr6N/C+UA7NNQVgKRRy8je+uDXWn2Z1ecICQxLe88Our1uHmR/zhY
         LgTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745994; x=1797350794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
        b=vzzq7YhgiCBLBzjgMcFT4rh/cWxMZBK1Ee8mTiAMspo3qnJScWIl0yNGuKtWls15x7
         kD7qghfeBq4lhwfROX1tjEI5JBwVhOO5VMQC3zUI4apzMXO4uo7uqRN4z790mngF02Em
         7b7M95rPfkYfEuilwjSzydyMmMop+wIPuapsvRnf1xaVSahVeT/9g3hoQ04NxDJuESCg
         dGZtMNnxHF/nckzeqKg9V8pnqR4lvPwexUkyqxfwas6Bsoe2Qi++sOXfC4VZ7emekGWr
         ltABlYRDvDrUIxuQPNhsYxunylPQzX6JB+BHVyH8OONn7K1P7xd1v+eGaI8edL/g42yc
         BFAw==
X-Forwarded-Encrypted: i=1; AL+hErGThLEnGr4yRI6eyP4djuZBfIYA2lZzUJsEMhLiMej+Fd36h+gc1tzEO3JFHrDuAgeNNCbthhVPEJnhAps=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ocSwbfRBXEnMz9RhlPfbWVPBO7JiCA132rIZwl0Q6xu3LzAjw
	B9fJjNIdL5TrHFYqAt2oYpRQYkoHf3nVxaSt+Yy3OS3CnnxhCvguF6/v
X-Gm-Gg: AZFdTZe+UOUEziSy858cqcgTfz8eqceDSGEXGs7jQ0XswEN6KHhh1RaXDOwPkdVH6Kz
	tFiX9xgReA3s+O1axownCDsZmG2ihjLaEjOCSVXpT1qcxHcw+3IvvJUaPFBrKVlepZORFoTv2AZ
	hsjeyvhJqMIfjJ9wbpP2Qz2afEtKowlkGMb74BTxv60bafZgzyURTB/gbftT0gWP4FoIvCERjLj
	E/qy5XXuV4wyj8PGBA+s3GOr7TAocFisdWM7QMWYpbplaQhVJ1xqqegCma+V/AwvT0z0HIJRMeg
	AyPWFiZdF/X0tOwJ7PBMRwpR60nKpAPBVxTV/f9YM76mMUrD47UMoNHugH4XbBKJy89aOH4Hr4i
	Mq+OYppGRR3PVIQ4sH+tpDoqpjMNqumWYehO2tA6hkXLNpLyNel1nj2YwphFOKfwJBSgMNaZmEq
	4Dlxkicm08oLNW91kN5Suhre1RUKEGWwk4DfyAPf/hvpx7TEGOh2YF50dXmLxwjEzOV/3lmFLmi
	fbzsPdS/ElsBumhi4Wg34tHb2v9aDVVaxt9CT6UBqqt29/E37cHnnzSwsAuE9YsYW3qr9u0ZbNW
	NK4kdAV/cRWrJRQUbxQR8TXB2t62D7gvy0GSah11uqUcluo8JVf8xiEtnmk/PuzLILwR35dZ3TO
	XNkBhs/LIN9UYU3mNMINd7PODDaxiMeU6euxMl21muYGH4X3mDDu6ogQHlhVbx2WrYTZnQCzePy
	HmpdTISOvUHp0x7rWwKBGHeOa7SiU3cckz24ysOF2OD7pJuiwG107UJvacwQZo
X-Received: by 2002:a05:600c:3144:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bbeb84ccdbmr296654965e9.8.1796745990212;
        Tue, 08 Dec 2026 08:06:30 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3c0sm32739960f8f.11.2026.12.08.08.06.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 08:06:29 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v3 2/5] USB: cdc-acm: poison the read urbs together
Date: Tue,  8 Dec 2026 17:06:23 +0100
Message-ID: <20261208160626.17200-3-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208160626.17200-1-ms1qaz@gmail.com>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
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

The 16 read urbs are poisoned one at a time when the port is closed
and when the device is suspended or disconnected, and each
usb_poison_urb() waits for the host controller to give the urb back.

Use usb_poison_urbs() so that the read urbs are given back together.
acm_submit_read_urb() does not log the -EPERM returned for a blocked
urb.

Time in ms spent in acm_poison_urbs() when closing the port of an
ESP32-C3's USB-Serial/JTAG (60 closes), and in usb_dev_suspend() for
the device during s2idle with the port open (10 suspends before, 20
after), median and maximum:

                         before        after
  close, xHCI (Intel)    1.6   2.5     0.37  0.45
  close, OHCI (A20)      17.0  17.9    2.0   2.1
  suspend, xHCI          1.5   3.1     0.25  0.42

On OHCI each urb waits for a 1 ms frame; what is left after the change
is the control urb and the read urbs given back together.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/class/cdc-acm.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/usb/class/cdc-acm.c b/drivers/usb/class/cdc-acm.c
index 666969ffd..f076de825 100644
--- a/drivers/usb/class/cdc-acm.c
+++ b/drivers/usb/class/cdc-acm.c
@@ -155,8 +155,7 @@ static void acm_poison_urbs(struct acm *acm)
 	usb_poison_urb(acm->ctrlurb);
 	for (i = 0; i < ACM_NW; i++)
 		usb_poison_urb(acm->wb[i].urb);
-	for (i = 0; i < acm->rx_buflimit; i++)
-		usb_poison_urb(acm->read_urbs[i]);
+	usb_poison_urbs(acm->read_urbs, acm->rx_buflimit);
 }
 
 static void acm_unpoison_urbs(struct acm *acm)
-- 
2.54.0 (Apple Git-157)

