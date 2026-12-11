Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006837;
	b=DbIjijlCnEbNxuvG7XnZvIUV24Vf0jTvaX6cfPDOpemsa4HSetEzwHduuVUWK459jEad
	 XrkPT/UNKXKzkkzP08HJ57xy505kKF+uh7tNWzCTxMAfJ1vV5Gksd/7jJZMrC/d6U+p5p
	 6KhxniMbTEsTnGfA3IwmMjSGGtD5YFNQTNvw5LMO5ayLxyMwMlqmzM+BCvrj5bRR6zMfl
	 Ra8nw8OuNEL1XTH5uGfIsDnhsaXs10Yixz2D5LoRkR/OJOVpHe3XcqFsZ4O8d9RKOVpeM
	 v8nkstss5Hiusw7nHT3KPrkcdWlay9jZWmeGppEUqcctw1xBzSoycKaiWCi50ZhtWew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
	b=lObmK99TfG5dHwxM3QaP40gvnPgKVsD+0+8kBCKe11s9wOP2MmklM2GzkClZgHS9m517
	 e02ACaEoEAJPC9VFFrbnkT9I37ObAjvkBXlipolQZJSZG5Ym6wTeRJAU+o/cdGDuhsKBk
	 7UJYcJzxfWg4loVk6Z5M3FmmVuEJ3fdyuQCdozoQWhMciM75sDO5t6vBPuUF18Cklhwg4
	 Ycxd0hYGO+EWiRN2psS+5MFpJ6naasyJ1puDqP0Mb3KwRRze2N7ZJ9v+2vdZAxZVxfTrz
	 +mvV6kLg8bW1AGDExgkqV6DqAc+RWyE93kJam4eN5efvXDGxvG0a/4mLxedGMXkZApw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESWc4gzE;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6998606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6998606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ESWc4gzE
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2d6c2339so6324945e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006835; x=1797611635; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
        b=ESWc4gzEasfbuTp5Mik+9vBBOUuPan2AoKTNrNfbiAuYfU/MB9Xz0qEPsMjEapYmHE
         bGnySKGOaYqxbdrDK72xfW1SkWPlIpz/liZtBD4KJbNfmQxg01QexyfnUrkj6WrFPGVG
         Kuyii99sROBIGCie0mfpkp7XY6UhrUnNTnlItAOFZ/oyZZCCgEEWpU6h7IyTRGqLIRm2
         HJgVJ6IlF/TmTVISUszjEaKAy/9DZ+uSD5ZSjFKgXDppFw04HmSCNKOJAfwduL+uFhoy
         CDTWYVhPUldhOJWjhMyGcu4FGXLxeHrGSNnOZ1pZNGmT/UFUa+WRkTJFAn07dmrivppB
         D++A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006835; x=1797611635;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvBH2yEP0zpwRBzLkCb1qFqFswAPmUXUR7V8FSl41f0=;
        b=0lTXucRz5H/TWcIUztBCfQmG1uYwp4AxAD9t/yNSiwsBZ5BB3E8YKS82XF/ZpFAvY8
         nc350ImRP8ZVkLdofr0vvWJ3fN7vkvASmTPlkV9IUo2CdJt9Dw7teWO1uZTcEkQvyaDB
         y6vETXeO//wYoNJJ2HO5FmEg+2Z/+W/+bm46JrQD2LH6RvYGmtbzcGWnn6sUQnYeMc2m
         TX7Zpt+9br4IiLhwZ3jXuk1hAobptnRJknQZ0Btni0VKqL7doNES5ZyKqDPu87dJGy+5
         BKLP9qZcn8qDMzbdsO7gQ6KN5LOITRAX29XvEQcvP3IHqYjJRURktrl5O72xwbXYcqjW
         Tkgg==
X-Forwarded-Encrypted: i=1; AL+hErHlR8fu3oysLo8HFB5tbE4ZGBRi2GOPCvCAybs0MiHyKrpHE/YchBF9lS8bpLq6+Huqx21DmRXvuwKBLHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z++QeEXCczpxvdS+wWyR8RNQGHkNxQY+K0A93VIxlOimR/ywGYi
	Sdtrq+kl3Y+YP1kZoZHhQEoMSRHdvRv3vMpBbHU9nrZd98xUZNx/Midd
X-Gm-Gg: AZFdTZcIWT3wObwpv/nT8XrAMd3Z7eI3pED+lRXM/3rV+0LjaE3bFO5vkeJwOujfpx7
	KODJuFSMBFpx5n9WHrFZZObuBumvKAVCN/tHtf/B9EJOKgXBvS5A4qyRisG+c4b3YPJ/d3UmSI+
	nfSpb2ydcfINZoMboRPhoDG778pYRmlmZtU3wYUBgyyVsBg41GKtAS23fvw06BvRDy0dwM5Gcr1
	vuyv7RlmpdNWXxhhx7zc3NvZvTDD00BXjKwQMaTSOLZESNNcITRPD3QswqR0UIbISFjzvPS/3Tq
	AvCXAc06lU8wss7/BlcX9P+JLiINE5U3hkG6JUPkZ3nkzWpp5RrvrhN8C9fHyUTxPf5ECLVe/Nt
	9KwUp+nwDm2NKsLIsHloL1lhs/qGKmIFDPn5Pdl50JFN2AmBJyqHi6GmVEwwknJBP29CmPP8YNd
	UTIajzT/2VksAzZmpjMI6Q6a9HHrFvaBHJewr/iNDdrW3ZulQd+5fYGYARMlCZMrpu8JLThcJH1
	swoA2q3fL0CmuPJ/a4o1i5jFxNUKB7V8pGy0ve0ClBJfhnqbrXacEvIB/LAG5ALTxolBiUsZgs2
	fo1QC+naGVoeaqDWTCGnX/LnfUjKkdAXhGEAfidcYa3qQmVDsKCcQQKuT5Z670NXOOt9y/YfKvk
	FQx2oQUAmknt+K0q8r7AS5ofQNrUbGOxv5qN9/qElZwgYDGKxgtCIotNq//k4WEMblF5NVHFCI/
	Fpwxuxca48YluLW5Fx5sAaJq2J4haXrdFfz9je33QC
X-Received: by 2002:a05:600c:a204:b0:4bc:e61:2011 with SMTP id 5b1f17b1804b1-4bc279a10eemr46073445e9.2.1797006835103;
        Fri, 11 Dec 2026 08:33:55 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm47186445e9.13.2026.12.11.08.33.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 08:33:54 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>
Subject: [PATCH v4 1/6] USB: core: factor out waiting for an urb to become idle
Date: Fri, 11 Dec 2026 17:33:46 +0100
Message-ID: <20261211163351.63686-2-ms1qaz@gmail.com>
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

