Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796258926;
	b=nJjwG+fpmZuoxWzfcFVgfLA1WnTS2ERti15OMqhBxq2rTSypbYfiGJuvaHeMQPWD6Lqo
	 cmks2VQDqoXMHmgA31jRLaHrNiYNMon5dtK+Y9TECUYQXHpUrozGgLWL18YjhFBl5JuhR
	 kbDqX2dMwrIA5nsnCcDuTgBS3TVvs9eBM84JsPhym7+ReE87zYfPMoRKxtXO0SJPtr0oB
	 lOkcBlTvLwAH1ZSZ1MNbYPvHgdYNmXvfQJJMTN4oKJfAOJYBOiG0WLGcosLfq6v2/TFlY
	 sIigxU9a45GZrDlsrzteP+s65W3bGMOzQiRFayDMXjImTLAKUV6VDMdAbL3Ns4D6BYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796258926;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Gcx2CjIbDWO64rv6+H9NO4+B1StCp0BmAA8xaV1YvAc=;
	b=lmRmyhR9fq6qAsqiFAHXm1IHza/bLRDqU/sFVsoNA3T9NE0VB6OlcxWBXA3N0j//cG4Z
	 VH3rwen0OdrO0kJQdaOyRyrlYCPzPep/XXSNHKWM05kcxphCcCO8gS3kbA41zHqMUhXkh
	 /aTYhgESGBV67xezZfkasMjNmf3DU50FjSFBxDzEecLLGVRvBnQNUBFKS3tj9eB+9AGKH
	 E47HJdZfc6G2N5JcTYEVVABHFINZUcK+3Jfazo3EUCoaKky3yTApYhAG/Km2+QQ7RHwHU
	 9CAKTdGxTARUtfLZ+KRRGGj+nkQob77neNHadT3oBx2/tNQlUaPXIODHLmwgJUF1U3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCAEE606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:48:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCAEE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2af4c8d00so4304784c88.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:48:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796258925; x=1796863725;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gcx2CjIbDWO64rv6+H9NO4+B1StCp0BmAA8xaV1YvAc=;
        b=FzdwlxzoKJjoE9HdAKowqP1i3TB5ZdceRO6klyljMXJP/rEKUsi9JYRmt2XijWZj7p
         AuMRQRLkGZ6n3bVMbiXRRYSRr11o9V7VrOu4sFskS7l0jfY9AqHUSHsiqyt0xZJDV8bK
         hcnqm/zVomPA7Df6eiTLlFsmve9GHvQC6ZD/JnYaDGpVnW63AiH19sXNFtmw93ivjAiv
         T/R7uFDQFjF+utiRa/ybwJav7wXDId08Y8N7Nj9hhgxcZ6TKNINRtP2AUHQ7ciuIth5f
         BCyX8rd3SK6fMsRH4m9Es43DEWwsXP146z9+1EbWBEd8cJi6av5hAhVrPf/qmO0vqN9k
         BstQ==
X-Forwarded-Encrypted: i=1; AL+hErGcJIcmAULIevhsPtUBe3LzQLr3CzlpwFLi9U1sKZ0ZQSqWOoKy5pYCyZsbtuzzb4MpBEKmgr+oBRCif9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/OR3Syy+HiDg0ilJSbs3XeLkNqE5qTBeHU8vQuvNp5lXRL9V6s
	t+ESbJYDNfYj3Nx0yxAwB/IZIv2/MFx46l9Cx0GzAEZHJ7LYk3p4GkqA
X-Gm-Gg: AZFdTZfUPikcXXs93h4VVU9Ao4ctTa9pekTt96OY4aQgFJHmZK2bNDUbROEJadb5yU2
	62QliMPH/8Pabvc2b4ipIjLF8CZ+eQyUwJpDKtNqWAvrMtNtE7RcFX/640AhKCqvL3YhF3NejD1
	E9/Qh67VrWM/LIXhjxJxNKdyYPrFy4AttBnyQn4KBe/qfNlhq4j9fql5TGQUA7vF+N8dDEOXlAV
	kbNYVnCYyHXLghY3VLOeusec5DOb/A1E1OHW2zBfXdiB58UOskQCCTiX8SZVpiwEaj+Lt5mMw25
	qQLBllXgRs5URP2PDPPvOnc9BW3SCnFrN5fwDpqEOnVweqvhrE/WO7kZwKjvznEuDUuIRztV4AW
	QSE9qKX9MFio5nIdJ9qT6LDGvN0C2KElRAOwEWmXtEwcddDKEfJaeho17n6WgYemYyohtmIZNYY
	HUvPIkB1AcB3ygm8nWdGyEbCpYHVmK6XdAMXfpgpm0CnqwzfoIEalR6ebgx+nhCCOYuWA6TG7Sn
	xBrgIyZnxKhYe+Zn0cJAQJH8P+6f9G9ay5bIzZaXVWd4xbe74mFdmLEG6JHV8FJFa/vQrQFgc4P
	tQHJzpyR7DBXwbjoiawVmh1h1LuUSslv6MnKT6TVczb2BCsVThM=
X-Received: by 2002:a05:7022:297:20b0:1b5:c3a5:3f5 with SMTP id a92af1059eb24-1b5c3a507cdmr5086709c88.10.1796258924864;
        Wed, 02 Dec 2026 16:48:44 -0800 (PST)
Received: from 1.0.0.127.in-addr.arpa ([2602:feda:f390:d9f:513b:a385:56d0:4afb])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm95288870c88.1.2026.12.02.16.48.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:48:44 -0800 (PST)
From: Hongyu Xie <xiehongyu1@kylinos.cn>
To:
 Greg KH <gregkh@linuxfoundation.org>, Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oneukum@suse.com>, oliver@neukum.org,
 Hans de Goede <hansg@kernel.org>, linux-usb@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 [PATCH v4 1/3] usb: core: Fix use-after-free in anchor wakeup protocol
Date: Thu, 03 Dec 2026 08:48:41 +0800
Message-ID: <179625892172.5518.14385252300460150856@kylinos.cn>
In-Reply-To: <179625891568.5518.7782041808979544421@kylinos.cn>
References: <179625891568.5518.7782041808979544421@kylinos.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Drivers embed struct usb_anchor in private structures and free them
once usb_wait_anchor_empty_timeout() returns non-zero (for example,
xpad_disconnect() frees xpad->irq_out_anchor).

Two races allow a waiter to return and free the anchor while an URB
giveback still touches anchor->wait:

1. usb_anchor_resume_wakeups() decrements suspend_wakeups and calls
   wake_up(&anchor->wait) without holding anchor->lock. A waiter can
   observe suspend_wakeups =3D=3D 0 and free the anchor before wake_up()
   runs.

2. usb_wait_anchor_empty_timeout() evaluates usb_anchor_check_wakeup()
   without holding anchor->lock, so it can observe an empty urb_list
   while __usb_unanchor_urb() has not yet finished wake_up() and
   released anchor->lock.

Take anchor->lock via guard(spinlock_irqsave) in
usb_anchor_check_wakeup() and usb_anchor_resume_wakeups(). Keep
__usb_anchor_check_wakeup() for callers that already hold anchor->lock,
and annotate both it and __usb_unanchor_urb() with __must_hold() and
lockdep_assert_held().

syzbot reported this race repeatedly:

	BUG: KASAN: use-after-free in register_lock_class+0xe6a/0x1120 kernel/lockin=
g/lockdep.c:1336
	[...]
	__wake_up_common_lock+0xb4/0x130 kernel/sched/wait.c:136
	usb_anchor_resume_wakeups drivers/usb/core/urb.c:958 [inline]
	usb_anchor_resume_wakeups+0xbe/0xe0 drivers/usb/core/urb.c:951
	__usb_hcd_giveback_urb+0x2df/0x5c0 drivers/usb/core/hcd.c:1674

	Freed by task 3889:
	[...]
	kfree+0x173/0x390 mm/slab.c:3786
	xpad_disconnect+0x1cb/0x530 drivers/input/joystick/xpad.c:1905

Fixes: 6ec4147e7bdb ("usb-anchor: Delay usb_wait_anchor_empty_timeout wake up=
 till completion is done")
Fixes: 51a2f077c44e ("USB: introduce usb_anchor")
Reported-by: syzbot+7f5e98b052c766f47f68@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/r/00000000000090170a0614431f47@google.com
Reported-by: syzbot+59d3714b44d79d02f944@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/r/00000000000038435e05e9f94cd4@google.com
Cc: stable@vger.kernel.org
Cc: Alan Stern <stern@rowland.harvard.edu>
Cc: Oliver Neukum <oliver@neukum.org>
Cc: Hans de Goede <hansg@kernel.org>
Signed-off-by: Hongyu Xie <xiehongyu1@kylinos.cn>
---
 drivers/usb/core/urb.c | 27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/usb/core/urb.c b/drivers/usb/core/urb.c
index ae0d61b5081f..5ecde5dc613e 100644
--- a/drivers/usb/core/urb.c
+++ b/drivers/usb/core/urb.c
@@ -6,6 +6,7 @@
 #include <linux/module.h>
 #include <linux/string.h>
 #include <linux/bitops.h>
+#include <linux/cleanup.h>
 #include <linux/slab.h>
 #include <linux/log2.h>
 #include <linux/kmsan.h>
@@ -139,19 +140,30 @@ void usb_anchor_urb(struct urb *urb, struct usb_anchor =
*anchor)
 }
 EXPORT_SYMBOL_GPL(usb_anchor_urb);
=20
-static int usb_anchor_check_wakeup(struct usb_anchor *anchor)
+static int __usb_anchor_check_wakeup(struct usb_anchor *anchor)
+	__must_hold(&anchor->lock)
 {
+	lockdep_assert_held(&anchor->lock);
+
 	return atomic_read(&anchor->suspend_wakeups) =3D=3D 0 &&
 		list_empty(&anchor->urb_list);
 }
=20
-/* Callers must hold anchor->lock */
+static int usb_anchor_check_wakeup(struct usb_anchor *anchor)
+{
+	guard(spinlock_irqsave)(&anchor->lock);
+	return __usb_anchor_check_wakeup(anchor);
+}
+
 static void __usb_unanchor_urb(struct urb *urb, struct usb_anchor *anchor)
+	__must_hold(&anchor->lock)
 {
+	lockdep_assert_held(&anchor->lock);
+
 	urb->anchor =3D NULL;
 	list_del(&urb->anchor_list);
 	usb_put_urb(urb);
-	if (usb_anchor_check_wakeup(anchor))
+	if (__usb_anchor_check_wakeup(anchor))
 		wake_up(&anchor->wait);
 }
=20
@@ -835,7 +847,7 @@ void usb_kill_anchored_urbs(struct usb_anchor *anchor)
 			usb_put_urb(victim);
 			spin_lock_irq(&anchor->lock);
 		}
-		surely_empty =3D usb_anchor_check_wakeup(anchor);
+		surely_empty =3D __usb_anchor_check_wakeup(anchor);
=20
 		spin_unlock_irq(&anchor->lock);
 		cpu_relax();
@@ -874,7 +886,7 @@ void usb_poison_anchored_urbs(struct usb_anchor *anchor)
 			usb_put_urb(victim);
 			spin_lock_irq(&anchor->lock);
 		}
-		surely_empty =3D usb_anchor_check_wakeup(anchor);
+		surely_empty =3D __usb_anchor_check_wakeup(anchor);
=20
 		spin_unlock_irq(&anchor->lock);
 		cpu_relax();
@@ -930,8 +942,9 @@ void usb_anchor_resume_wakeups(struct usb_anchor *anchor)
 	if (!anchor)
 		return;
=20
+	guard(spinlock_irqsave)(&anchor->lock);
 	atomic_dec(&anchor->suspend_wakeups);
-	if (usb_anchor_check_wakeup(anchor))
+	if (__usb_anchor_check_wakeup(anchor))
 		wake_up(&anchor->wait);
 }
 EXPORT_SYMBOL_GPL(usb_anchor_resume_wakeups);
@@ -1005,7 +1018,7 @@ void usb_scuttle_anchored_urbs(struct usb_anchor *ancho=
r)
 					    struct urb, anchor_list);
 			__usb_unanchor_urb(victim, anchor);
 		}
-		surely_empty =3D usb_anchor_check_wakeup(anchor);
+		surely_empty =3D __usb_anchor_check_wakeup(anchor);
=20
 		spin_unlock_irqrestore(&anchor->lock, flags);
 		cpu_relax();
--=20
2.32.0

