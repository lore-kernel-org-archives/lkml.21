Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797486560;
	b=cltfETrueQLn5Wyk8O50naZSx0BrKxPH7BwIH82QhI7ZklSVNAJBQof19mNmdklnLiUg
	 6gq5EfFw17yXzsPqmmvGMDBp/Vr0FNCr1U3abFzwLkolf/53ZkewFE53sfUXDErOYhheJ
	 XLze9tNQTsC/G4uspjdCptenTDjilRr039YjAv5bBvO7PXd0rV6wgb9Nf5mtNxaF7L1gE
	 r0N3ygXovApFj9jLWkEgB/GQmMItLtoLszyp1UiuaX8iRQJuWyhk5djTWeQnK22qjrVDC
	 fnlD5o4A52EuLQzh+lTlNTf+rHBnJWRhlxo+Kgu4SEqZYPAWUIClDyHvBU2r4wmpETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797486560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
	b=BkaXVg5YoPUNZTv2VukFX9yu2qhIFDXfovNsb25rfOmAscgeeOSEwnaQSyJueAp89B9C
	 Qrr0vj7NF18vo+mVSZrhtn9V30zFz90oJRH99Y3s5olhsHn4WaZoCIbgIdVODrgcdHSDL
	 86kU+LN1JJPaJ3+sn0/O4yv84H2AnLlXFCP4iwHVVyVQzd1qIWnq7x8BENEUQrd96s4X9
	 HCd6UeDuDpu0+5jIUwa+dJT/OT1ARgrj7nVCyHDZh9Js2m7h6G1v0yJhRX+wjINo8PRgW
	 USGUp2EaBAPyfIhyT5S4Rd+owK1BZnbthJv3j6g607svVH7xFBHc0+BqJqG85Jayjdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7knc7no;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F438606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 05:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F438606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y7knc7no
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-843cf077f10so320836a34.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:49:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797486558; x=1798091358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
        b=y7knc7nolbgW6MH3r+mM0woP72wYecMxbwuvNIixqCyyn2BlFA4ChUfdJjhfnUb5Jr
         MopfhhKreQwxoAhSkjblsNcurckY75IjW6hsD0xB7gk7W0g6S1ew1S9ES0N0Vbi29pMD
         hrMyVoDvWl7UldLpqNcLxCLbazDFsUj3vQF95rrVDdmHeJ1RZZqfRrSHGMrwfPdjc50M
         mP0TbGZQDp0HonPFktropOyaBU7LXkbXreei0rRf+pbRWwMBkmP7nkzdWS9xh0a6gtJf
         20YwnkfqPX+EKLfeqhgWUl0QmNYAMjYhf+UIAHZEllMCxXsRWQB5tedxiP84EB+1e4CP
         AYgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797486558; x=1798091358;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KcEUJv9XYhRp4h3FZlely55KeWYSWIeKpcSJDd9lXs=;
        b=rPK9csFahpXvBG2fPIDpLEtORjkkGAoyiL3mpy3JzVu82Hyq6e3jFAnn0JAF/bp2a4
         VrcfdMm5YRLZ8r2hRjR3lhlHHsl8cHGSh7cORFzNKrFjam3NJjNOLUKmWrpNrZCERYqf
         cXPLRx56z7Q7Elu+bxHajlJq8VoZkoWD2EngoUZ9NoGqaZ62MVi5EUKVeujMv+vFs8k4
         j9Pft4mTsB2JTxqHk+gNjw3+au7xS4quYU6KPKpmuPRaZSG5/pPJKc758oxYIG8RGApz
         jtShcYnJCu8F/NR6hvjgwHKIxM95jUdd+vkSMWyiAEr3BPqP8oixudPS8Pb8RB+nrdNW
         sVCw==
X-Forwarded-Encrypted: i=1; AL+hErFl5P+YYJ9M3h6pXYmHkTftftLY6SLQWD6/9R01KCD45eShUldaRplf+L7GvRWkEGMnDYZtkd8wOfHQIfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq1Fo3VEw6LRZvEcQiZQPPwmx1fcF96W7va5vtv4pTBLMvo9Lj
	WXj+BBvb8+sn+KJLBgfe34Z5ZkW2vnil4oMlh1T0VJxQXCA6nsKW6Cmh
X-Gm-Gg: AZFdTZd1gBTnI3K2N5ulbZyH3eqN0N1OxmvtLr9rLDGTyvcwx88GvbhTyLdCQnEFaaF
	7aFO8qb7yrpW9f1ZScEclBCHqyEJRPvBMktyLu8f1MTQ92ssnnjs2YJYAMT3y7zPHo7y4bn1e2B
	QvrdRw5f0xcnECe2R3z9zD/DCT8Q4HZfh311/q2837Y/VgCbqDQIZPcw6TDpQtYMnYeRJ1KBui4
	SnGZSg7cQg3NurSeBE1hAy8ojxT8Cyoj+JLxtWWOPeSe3wmj/osU85e5lc1QddMH+nr8GNIg/6q
	ZZk6XujZpcqJKQY7iRKj4puJto6D7jzVfNU+vsofhzkXU0S8O7DvXBU5gvfs3f0hemSE8Eq6ngV
	SCcsgtwD+zgW8XferWeppZ4Kv8KxknLCABBkPWxcjJ5selyUsaFVR2sP7rZyhjbi9PG8CCIP9bS
	OlA70ZG0qZfIKcq4OT6kpaExuyTENWTsAMWTCt06cEsx/auLzOnFjk0mY9SOenVDX+2XCJZnkFg
	b867lO/BsemC5tAdlFgJmvhK0yhe/BHyczKwaZAmX6oSqqSJEpHhueOY7Bm8gaLzmzakOQjC6EY
	xycmmo1zSRbZavRhNzT8EUf9kaVo+YccBTIMP/meUbuYYmQq1I8OmZ4NOxQEFcYTm9sxPYFIq6m
	GXBiDC9QJNTXT9FtZ3xkDtkhvK6cl0/A28ggjQN6Vfad3IK8KltpWA3tqIwvZ2c6JGL4ARfEFSJ
	BNr9H6ZjMfXe+A
X-Received: by 2002:a05:6808:c1ca:b0:4d6:9283:1dec with SMTP id 5614622812f47-58273be783bmr480076b6e.58.1797486558164;
        Wed, 16 Dec 2026 21:49:18 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043e90b5dsm5942577b6e.12.2026.12.16.21.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:49:17 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: "Enrico Weigelt, metux IT consult" <info@metux.net>,
	Viresh Kumar <vireshk@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
	linux-gpio@vger.kernel.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>,
	Viresh Kumar <viresh.kumar@linaro.org>
Subject: [PATCH v2] gpio: virtio: use the virtqueue passed to the event callback
Date: Thu, 17 Dec 2026 05:41:16 +0000
Message-ID: <20261217054913.550369-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

virtio_gpio_event_vq() takes the virtqueue from vgpio->event_vq, which
virtio_gpio_alloc_vqs() sets only after virtio_find_vqs() returns, while
vdev->priv is already set.  A device that sends a used notification that
early (the spec forbids it before DRIVER_OK) makes the callback pass NULL
to virtqueue_get_buf() and crash the guest.

Use the virtqueue the callback is given, as virtio_gpio_request_vq() does.

Fixes: eff5cdd745a6 ("gpio: virtio: Add IRQ support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
---
I used an LLM to help write and run this reproduction test.

Changes since v1 [1]:
- Removed the stray prerequisite patch IDs after the base commit. The patch
  has no dependencies; they came from a local branch with unrelated fixes.
- Added Viresh's Acked-by.

Tested on db76e4b3b62c in a KVM guest: a vhost-user-gpio device served by a
small fake backend, and a test-only QEMU change that writes a used entry and
raises the interrupt of each queue as soon as it is enabled, before
DRIVER_OK.  Without the patch the guest oopses in the probe, 3 of 3 runs
(timestamps removed, trace shortened):

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000009: 0000 [#1] SMP KASAN PTI
  KASAN: null-ptr-deref in range [0x0000000000000048-0x000000000000004f]
  RIP: 0010:virtqueue_get_buf_ctx+0x2d/0x2360
  Call Trace:
   <IRQ>
   virtio_gpio_event_vq+0x12f/0x410
   vring_interrupt+0x204/0x560
   [...]
   </IRQ>
   [...]
   vp_modern_find_vqs+0x7f/0xd0
   virtio_gpio_probe+0xa09/0x12c0

With the patch it logs "eventq:id 0 is not a head!" and boots, 3 of 3.  A
boot without the early notification is the same on both.  W=1 is clean.

[1] https://lore.kernel.org/all/20261213063656.1523948-2-oss.patchbox@gmail.com/

 drivers/gpio/gpio-virtio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-virtio.c b/drivers/gpio/gpio-virtio.c
index 759d5cd0f62a..7a6b8f89d78f 100644
--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -400,7 +400,7 @@ static void virtio_gpio_event_vq(struct virtqueue *vq)
 	unsigned int len;
 
 	while (true) {
-		irq_line = virtqueue_get_buf(vgpio->event_vq, &len);
+		irq_line = virtqueue_get_buf(vq, &len);
 		if (!irq_line)
 			break;
 

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.56.1

