Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962257;
	b=0EjNs9lMt5bS8VF7S+XCraTUzNTCl4M72tc1iQOCeXVDDtYvcOg21QIzzMjaDbHK/ga+
	 aGMMwOiJrmY2Jl7r44+nd1F4BcWy7m8nIJ2kGo/KOn8cGWnv70sH3G8h9MAQ6fnl7MWgs
	 zmfkUVPAaakcHslC5qZ5nMWaezJQlAMeRp6ueTwg5XNiRpdlW5K7II69OKBkhm6FSBnOw
	 eIQXtUOOG6I5Hqrq/vE3vfu/j1Um8tH2sNbtW2qraKzrtGef7VKhSRYmF06CqW3H/ZqwY
	 qSoqMEhq6/ikTdgZlc4Z1mvCfF4/LCj7F5Uh6gVbdeUbPGIVX9aQ0zJFDD5WjNVl1iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
	b=Kmesm5eZHkp5WVHu82WYRw5WF0AG8MzwNwRX53/Xcl8+jk4oFalMNo+I3DOyGphptsh4
	 6ALMI0ILQhp4qJqsmmjnp2Ej+qQBFoYXBojkJONMs1eknhQOEPPAfdmLu+AvqrHBDF4i8
	 O0rlD+BANckUUxT0udNQlKIddNpTYIKH8fmi0kD/DK9ONztl9+pRDR3NhWQL/LIfURuXh
	 DWQoXikM4+t48os8VO0QpjMJj1A8N4tUM/vUJ/v4Mfckl8wQxC9KeAct9XL0/qXiaEWsc
	 FyFFIFoKB0M9ZTiAV3YQeI1Gu89OdoFt56bfOv+D/1MS7BFVDrsFk1QyuDFwJYOOO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evWNwwVZ;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79FF606A337
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79FF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=evWNwwVZ
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so758441f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962255; x=1798567055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
        b=evWNwwVZIVJeb+1KBY47/wZKB2ce+YDXsheWCBTAJPBCXNSMpZP/XBUtGHMem+1b6W
         MqmXNjb4eGex1/cgkpTZxIb2aVkojM6UHkpUL1czRl0by7z8wyKm5cBpg7A5gyrsqxLp
         DN7XoRpEZL/koOuinfT2fK6Omv+oI9N/XlXH4ZzaBYoueJqA2mhy7MpQKmTY868xv38+
         /m6WFFOxFwXfiygDWxoQF+B7X1lCxxiuiG8VpVbJE3KUCQ5V8mGFy1E+sx/HI/3lNtk+
         KzSGT0EtcczQhqZUdCqtYzohK1WkDFq6DLRI3TwNNEyDAYrRhjePF7mwBqHBrMfRzfPF
         6b6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962255; x=1798567055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
        b=F4Dk/+eVfdWtNwk/sJtxZro8OgXClvA8YcjkNeVCGMo4RuEf8ZZQGiUa687vf+hSDp
         uLBEnSYkMopbU8obtuzHEVzasO2pnz1rIbYQTgJMkJhBdMp1AMcNcSe7RAyjJWgB/jxw
         5/eC17ArveG72ePlkETglRf1LV0o2CQgyND1VXE89+LRZ8pT+Shs6Go1US1WLFcbgjda
         4fM6wTaayz+PKljkjsT9qKUILzL3naTHLCSk8Nve5A3i+BdlxTFTGxgprPJZU6gNaV/A
         QLyj2kQ3A2lmHfOMep/5zdbUe89W+QwExnLQIPPfLXd95VAOinaiJp1uYI1NDPp053nc
         aWNw==
X-Forwarded-Encrypted: i=1; AL+hErEjSv6kFqpE7GoI6aU5ND9IfEBI+BXsR5vJ/Xws/KYmYNLUhU4h0W5VWeUB/xBBlfJ0MtNlMOHXXuOgsYw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDGW9L9nCE5SkNRJFrBLhAoDMiga4tPZXeEqdHq/aC93R2Hgql
	jXZ1s44wzXV31os7KjRz2iws3XEG5gACgg5Cyk2DJRSUd157RrnkHNq1
X-Gm-Gg: AZFdTZfRFT/QAD3bvmdC/bdh0ECe25CwWEWzydke0fRYWbS6a8nIYOYe6MvqS7kgi1W
	iXHaqLTlC5DHvzDfx0CNi6yxzfgo+7YtY6V2LxwE64LrMoWddsmzF9LTsjO6A8qBg1FCd3jf1An
	ZshNKHwqqO1+yUwneZ2Z17Tcyk44axSqjWLV1F8s5LY+w5fspeo9bEdyoGluumENSBCFoVvw7RJ
	8aXcekWVT1iJL4IQ9N/WelgQ3foQf4dYMr1CUCD/igAYktYI6jjCYW/QK62kBb+0QBsTCqM7CJa
	Yo13o5i8yj/ypfs2+vUfU9jskbLoqesmZp1vpy7XghBN0LGRFXM3rlIAN9lpKjMrdfnKlt8lVvv
	U3CK4bbXdEKkHm/hr2S25NTmaMMZDhW13XGo9c8dGJc1kk3usFDZzoioXX2SW9nRDAOmE20HlMz
	szyqxl5PSMVB9wjWChVTV6K0UDNtgriQ01K70vKspRxWh2Zcr6xTtf3wIk+v4QAKCcXUhS5a24b
	Sn9KoMnnaNKCMgYjAnWwuhcwGowps4x0nLQilfhQnk6qf6LuLRvur18oeNXsOUvz0pA0vPwG7u0
	rzWLNVHnqX+8zgTb9OHAMSq5Ota3T8yiGvqRjV/AUNBt4YARSLVktQM1UolTuJHgYnTX2rgI/H2
	SuP9DKC+TssoG7CSRA1zCvkb+1lbpkfu4sAxxD6hDvZzc+H4yNmf4sp6TNo5CT155QxOg1h3wFu
	j01KdFFlkuj72QlAjHXzk65FyJQOO5CWHFoaTi5QNCn3+MZVpnGi0IfaMFurnH
X-Received: by 2002:a05:6000:430e:b0:4e4:eff0:3df2 with SMTP id ffacd0b85a97d-4effb74d577mr5839388f8f.0.1797962255368;
        Tue, 22 Dec 2026 09:57:35 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:35 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v5 1/7] USB: core: factor out waiting for an urb to become idle
Date: Tue, 22 Dec 2026 18:57:26 +0100
Message-ID: <20261222175732.58496-2-ms1qaz@gmail.com>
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

usb_kill_urb() and usb_poison_urb() both wait on usb_kill_urb_queue
until the urb's use_count drops to zero, that is until the urb has been
given back and its completion handler has returned. Move that wait into
a helper, so that the next patch can wait for several urbs without
open-coding it.

No functional change.

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Suggested-by: Oliver Neukum <oneukum@suse.com>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/core/urb.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ae0d61b50..ec302a61c 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -681,6 +681,15 @@ int usb_unlink_urb(struct urb *urb)
 }
 EXPORT_SYMBOL_GPL(usb_unlink_urb);
 
+/*
+ * Wait until an URB that has been blocked and unlinked is idle, that is
+ * until it has been given back and its completion handler has returned.
+ */
+static void usb_wait_urb_idle(struct urb *urb)
+{
+	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+}
+
 /**
  * usb_kill_urb - cancel a transfer request and wait for it to finish
  * @urb: pointer to URB describing a previously submitted request,
@@ -722,7 +731,7 @@ void usb_kill_urb(struct urb *urb)
 	smp_mb__after_atomic();
 
 	usb_hcd_unlink_urb(urb, -ENOENT);
-	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+	usb_wait_urb_idle(urb);
 
 	atomic_dec(&urb->reject);
 }
@@ -772,7 +781,7 @@ void usb_poison_urb(struct urb *urb)
 		return;
 
 	usb_hcd_unlink_urb(urb, -ENOENT);
-	wait_event(usb_kill_urb_queue, atomic_read(&urb->use_count) == 0);
+	usb_wait_urb_idle(urb);
 }
 EXPORT_SYMBOL_GPL(usb_poison_urb);
 
-- 
2.54.0 (Apple Git-157)

