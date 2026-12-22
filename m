Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962259;
	b=2Wg/nrf/inSRBFUl63bX8okXrYUD+uLBLwAgLjIO1yxYrVfGfK61Nq4VBkkm2EkbfaT+
	 4LjzxvZZ3CGQj/Pu2OBYDEqUWs7UKTk/flOS55siKAE0JTouiatfLe9Qp73rt7D36KJ7I
	 3F/iq8oZesxfmW1rjoplt5T2si70kT8GQZYeg38Ks7SeceA8QV5oWJXU9xmJU16u/frlC
	 yKMMc+Vgdugd06jv42cxnltDkeUtyhlHheoS6LhNJ9PZ0fsNJXwHWCuCx620+sI70MYtr
	 gTuUITs9+98nBzGHdGx+TVpfcNiRFHupwJdA+ENTgjAtaT/9ZqxLWcu0K+WwwvbQBig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9mAlH3xK+km8TJZCDDRKaDSLH58S7ZQm0g5vaHADpb8=;
	b=D8cljN/AdmfbErkAjq4cqYX1GlqNDwK2bh+iVIzJWsTbFKe01YXMoH/8y0LVn49oM3Y4
	 Swb9iGTahzmSYQocodunEI/XP0HP7Ma2+NT9GOK1e/vP/aWUjrsUlQsAosxxhgzTYwFz1
	 ZOgiRcdvQV//tft/qr4Xq8szNyBelM6e0k85IS3GZXlbqrgzKMOtAB0B0K/eLdDMMDeVb
	 D/FdTkBHWuB3HZFU2mngD1y17GPMJxsTdZut3UZAwDVnjT5oYI9xUa0zUhP22DGly13s+
	 K1CBkhVenE9fG1iFM0w+umaciNxkNspWBM+QOVQ8VvfKhfFROgG37xjrEBSHHdEV1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kes6FiCs;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E99A7606A68D
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E99A7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kes6FiCs
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-49d05d51553so8173225e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962257; x=1798567057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9mAlH3xK+km8TJZCDDRKaDSLH58S7ZQm0g5vaHADpb8=;
        b=kes6FiCsG77/uDE0epJlASpKmktj4Mosokf7mrFMMVGIyx6z3/b43kvxpjNetG5urp
         PkgHTi1BiINUXGZUODs/KzEI9Afwo8ROWtzMlzUZBGWD6flelb6dvnpGkJxyjCXGKH2Y
         SHDwK1qLHfKB+vI7P0uO/2bRaL7CaTxY1moKZ1EjcM1DrArUzoG/rfX1l/FVmVteTKiS
         8AYuYa5psdfGreEs0DRL+qpJPrHGKzy2HlLjIBmkQAC6VNn51LN4y4VyuNUcrdlpvFTg
         +4LhgD09rPhzho4hRwmgd5xOcz7RviHibCeW15biUfBhZKD2zumxKQa1bidhLJICZtiT
         FYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962257; x=1798567057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9mAlH3xK+km8TJZCDDRKaDSLH58S7ZQm0g5vaHADpb8=;
        b=rDi0eK4NpRD8J8Q9Du/np4vu/iP3Nx4SD5KIiI3gjKBDNwLCZPEYYC/ljC4useVgmJ
         wtcDJfbRbQck+Wf3FNKt9sgHfbP02IXl/0ZwOeY71+jhiuZUEdE83CP759Ue/tIUSyKE
         UoTZn7Lgk+YdnAgnXaZf8GLhq5/tQMroEgTxqbRqqYslUW6LvVa9543Wkiwi0zFedteb
         rGlTh9nlfsOAK6dEVyLWEmyyWxEKQA7CbjBsaq3JidF06W4xs5XKILFZxMcKxVovf2KO
         vztR4fOfX4b2aLnouN3TGCPO5J6pNsvIGw9Xfp56g0dlozomvN0bLcNr8iPAc0Yqei3/
         AZhA==
X-Forwarded-Encrypted: i=1; AL+hErGlLH0ncK+9fl1K6bqTQffL9B4TnWe25ZA6US6hf650xC5r65kPvDY4ig+kURBxXwKm/0uUJ4R9FiJHudU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB6VXxl2vfkTYPTycsTUVwZ8oBlr29CJKZjKndQolZ/BHzMgRt
	+RHg1kuyn+l7pewLhpaUbqF1z04sB9Kuv1yK6TOTYQWkrvrTTi2bgw/v
X-Gm-Gg: AZFdTZdMYjWp+J1uJ0g9cjNXLLscpkqPzU1qkUbPM16WjKxfSPpPseEBlfDO0noVklz
	XYZDgTWwCMeSuaqUqgLPoIXAW5voKpgul8O5gTjsLFVPK8UU7voBv2xvRl2NCSELhGnVDd8dQG9
	zi+XQHZh4+UzBzTHLXfBtUyovb8hgq2FLexBYgHds7v/OWH7TwWSK+lCISmKNwfa6MiKhcdTMQk
	42ASKI+Bibk0ZvwfE6DpvYcM5lh8sPZ+IYyLAUEyvMsPoc1VKIk50PDRcJ26Fz3tIRRcaEbGcuc
	rnw9gzvX9xSoKzOLcu3aZVc0LnSSh6vR4xjyg48WbyMfzyMLuDLdwbykiWEN3Y35wtZ6HqArreV
	mUgN8JAa67Dwjytb/lc7W+qu9zFXsoJoyLpKeL2gRTc9baIQwD0y0kp3YYPpm0oQLYhSHYewzcD
	Cezyk/ZphOBgQjsHo0ZYbijETiv/RVxYBxuWyuaTaH8FudgYi7qeWt5iVzGrMYAdbGLGcCG4xTb
	rnOBs8iHF3wUPkc6/LhiQnia6kVM7zGQ6jkIalg0g4T53IHAlJ4i8XvzvcsiNnPKqzAiYYfyvjr
	h4TNWJqqELpMny/alnWlx/K4Q0w6//7HWskuGhyrwqnXw01jjFt8qHH5ysZRS5KuQJBnQchGFgl
	Yh4uIQG3EYNYPVTQu2GyhECL5HF4CIurBT8vslOTVbtgWW7nSjwO5D2bM9j8BmqeebzkOtUvI56
	BlE3rLdPh3Ru7DOP1Nim+OtcDBiODIqG6nYDGxdYcriHoPUp2tBSVY1yo8lrLa
X-Received: by 2002:a05:600c:3150:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdcf8cffebmr56759235e9.20.1797962257367;
        Tue, 22 Dec 2026 09:57:37 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:37 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 3/7] USB: cdc-acm: poison the read urbs together
Date: Tue, 22 Dec 2026 18:57:28 +0100
Message-ID: <20261222175732.58496-4-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

The read urbs are poisoned one at a time when the port is closed and
when the device is suspended or disconnected, and each usb_poison_urb()
waits for the host controller driver to give the urb back.

Use usb_poison_urbs() so that all unlinks can be handled together.
acm_submit_read_urb() does not log the -EPERM returned for a blocked
urb.

Time in ms spent in acm_poison_urbs() when closing the port of an
ESP32-C3's USB-Serial/JTAG (60 closes), and in usb_dev_suspend() for
the device during s2idle with the port open (10 suspends before, 20
after), median and maximum:

                         before        after
  close, xHCI (Intel)    1.5   2.5     0.37  0.45
  close, OHCI (A20)      17.0  17.9    2.0   2.1
  suspend, xHCI          1.5   3.1     0.25  0.42

On OHCI each urb waits for a 1 ms frame; what is left after the change
is one frame for the control urb and one for all the read urbs together.

The "after" column was measured with an earlier version of these
helpers, which unlinked the urbs in array order with usb_unlink_urb().
As usbcore is built in on these machines, the helpers were copied into
the cdc-acm module.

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

