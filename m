Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006839;
	b=elJAokUX5P9eStxQdfWSOWgJhOVY7JaqfDA/zybrswcAQ9UgpJ5XSgfNQmRI8pGNeqcB
	 iMUmy+RtGy/9nYcPumj7rE0Wc81OTIs0d8zhpwC/9/HQY2t+WNymJ6Jx2DfIpaR1hcKeE
	 q33q7IGV26S7VHPkQQu+iZrBK1C4hOQmrRgpYHflB3zjmxXCKSwJNi6IWAAMgv3DQMfAP
	 goaRKzXWKKX+CmnTogtAAY7FswyFFIxI28fftCpfmhAwFmM2ivB6BCSagCnL4wo7GAWrh
	 4zqBdbCWL087NlLudMYgDMK0lIMFU0EEdqeof8w3bCRCE1p2zZUOe0+0yOs0IsHACkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
	b=tNAIY3XiNsCuXzFSlRocrLHkbglBuXzpUsrad6QVAENv8JoaQVScp25smYAKLuzgNKPM
	 7W1YlpDxd1MYqOTGtcOJ6SKxvO05qDkyME4eq3iXCe2L/wnYPIu1BhlGWZX+Sv64/gWCC
	 k2z7yBMo5HJrjN23c67LGTuGHd479ma04hkU9v1Um3NB6gIK6uloTOY3HdRTw3mK5zPQg
	 KfyXgNabSNbQaZQwYDgF2iiViqBTjbrLCiF68l68Q35ke5oAiuJM1iS3keF7VKURe7IuL
	 e2Kx+X0PxJFzGVxj/bH69D5iKQSo/n/7/sRdSa+jsS9RINNuqDuie9p5xEsl3o0jI7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJzhlYVO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BA53606A6A3
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BA53606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EJzhlYVO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so11170625e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:33:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006837; x=1797611637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
        b=EJzhlYVOXgIYjKreXTbze3Zt2ztafom27BWcu7Y8GuaF2ea45S7jkCOVQbBd0CzByE
         9ivE2ZrEttXG3H0K5I7jxNT/cs29ZVuZUTk7nSGOg1Z/ywEXGuznKq1sGeoTMx63/0GY
         kti7sw4k62PzMHCD5op0SB4DZBFHVqpfZ2WLEH46BVCHl5GWAAngyxBfwHaETbOfaGQX
         nSvIW3mhB9cACRQMWL4pGWSk4TvkEX9jkcGrxBKAjC5x3r8VZxcCUPzUPUuHFLYLEi5+
         SPly6kNO4K5fCuOoHCgZCn3m7U0TYslArzsYlEQRVjCf1An8cCzOBAoaCLnG3lEo7mgo
         F/MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006837; x=1797611637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H3yZM0EUQ1TesVV50sDgj4D9Gds+uL+Tv5gxu6q1xGA=;
        b=gXnBZchDlJR3VKvbErl8itz9fwXNAQw4J5qf1Lig9QJBIfsLSmswNuAGhWisAVh/jt
         0Fe8pmvBne24IK1C50sTjubuGuUkXsVzphb3SGEO+S6P1zyuWrs9pN0JB995kczspLOt
         0NflLZFgBFNubic2Wb9FpvPski0LKYJdqtOjq6FYD8/bRK3eHiNj7lnh5xK0FOtZiyQs
         sM8ry5dGYKVDfc227vocV0MR70nW+TV2oa57yszu8agaGkXynGrygkD+Rum1IiP35faj
         silPtp1NddmcsZna9e1p2ZvIFLmskM5Yv0iZM/bg0AMWJ3mMU3aqyN+3jm0UcjtRT5Br
         QU6w==
X-Forwarded-Encrypted: i=1; AL+hErHZ+nyrjBtgVzGulzxFA1k2qg7l5WMn0td4b5mp3mKnj7BAcgz31/ZpWli1icsz5rezfScP69iIdNfLHvI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0rZQ3wfZzyfxspDWkJKHlh7vKzUa8vjD65tHdFz+wAXzcw+dF
	n/eMvPC7i6HEBiJjcUcyvFAv7edMzRc5KFAcIBS3kg+X5dSRls0twoog
X-Gm-Gg: AZFdTZchWGiDGaqE2Hkv+anlpiVm6w7iRKORF8fqjeQ0L/AQr2aVZ0eZCqjVzCAyxEH
	YjvOarCCCtAi8Cxf9Hr68ulWLn+gavCkIQj5J9dfJJQH5yXks22Xo6HJeOazf0u7MfAVJlfLuin
	v0wMXnadE1h3eWcZfw3SOPFM+GucWTediDVcCNPW7nfLut7teQuHHXn5lU7zO/hRN/8VGTDF3Rn
	KaAeEEmXeZUKpqfSY1uREUSr4qlicuxg+a9AY80ZnmIkZNH7ySINKGNB2pqns742Sd+4j8pQ5HD
	2ib3YF2WzIWs35QTV8XD91GpFzfts/21n1Rgm84bKPIqOnNYWWaLey/9CDAeedDTNA4LtaxBriV
	hPtL4rY8F+pG2qqW64sxhLlSydsQfmZ51wqfNpDx8AHjZRnFtmPjoZxHOBc38NZj5bgVIVKHCfb
	IJZnCyVqNV8dOF0YNTddnoLAUXWhcO9ksMXjmtFDaHw0wTripbSx/KrU/4M7NesbW4fz9xYvyc9
	IMmupZK2MTuB0CXsY+xuUFWqkR7ldFwrT5+gcFerwK8GtTOBYnnC5I5KcgUlneCB5lM3sPpzZXU
	lxRKMuOSeqZi0tVmAUYMe83v5e5UunX01d8uaAyetEbkfq+dbGPzA6Df8CuyYVqi1/ELv3E345p
	oAUCJ3ly7HpMgEltazimCOFECQY4Clroym0EgekFul8WJLiqjB6appqSdYhOwFLwuvWniGqxXqc
	9bTbK35mfw/BzGRHQf7ewQ2RKIBGISRqgsM3EneWI=
X-Received: by 2002:a05:600c:1d88:b0:4bc:3129:2508 with SMTP id 5b1f17b1804b1-4bc312925afmr3889215e9.6.1797006837084;
        Fri, 11 Dec 2026 08:33:57 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:56 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 3/6] USB: cdc-acm: poison the read urbs together
Date: Fri, 11 Dec 2026 17:33:48 +0100
Message-ID: <20261211163351.63686-4-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211163351.63686-1-ms1qaz@gmail.com>
References: <20261211163351.63686-1-ms1qaz@gmail.com>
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

