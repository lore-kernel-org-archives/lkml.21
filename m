Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235147;
	b=AKWGAMFuvfyQ9h+Ut/oA3pqoZEPrFCxZEcoWqteHeU6+vGf0cqjVvZup9Kd2NAQmQMEN
	 XleE5zl8rLEaKZnPWZGPI3FY/xIXPHaDIV+1FU1w5AleT3cBxSBt6Nq4qYtLBesYFKvvF
	 UPXFaGM3572m/SF4aN1EEI0R7zVoJZmqRqz6nQxwBzw3mYg5q5u3EGkil/BDMDwA5ZnSJ
	 8MB0JRXIB0QQEMlAQAuNStDmrosm819WL99gHzweN65SbQW2ALaazSO00a+Av/xRoMPM3
	 wX4T6Ehwbp+tgxNlMep+tf6Vmc/3GLkhv53rVvVFM0tvRzWrAEoqs9CEwK3oOeUdeAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eopaXQF8fVyzrdOdctAogkPd1I11vXS6LivJiREjjWM=;
	b=lVtFutUrjF0aDdt1QxIvAi/9kb4YTw2MeboR+HXIw5Qzh5e+vjnr7pHpkl91kanjvKIe
	 kpwAVOzmHMQ7VZrvTpo+i2NTsF9QCgYXjuxw9gwnToNgojBciOmf0zBcurtZ5ht42yVpB
	 xRhjU1b9aTJ5MO/y1dWUTcTwWxOIKQZTZXTXI8j1ZCx1utoqh3T6KrXkJwkrydDEWx/g0
	 C1gf4YiJQInnCjLKARcBuuCiQeYdlftk4rTT1JqxEeQY1A7U/K0icJGI7HoFLtTNIH6Ph
	 +F28nVgRcNgPCFCVtGwlStaaHaNocPcXsW8Fg+Wmr/Dy6hBCD3X7KplGO3gwxYuPxmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7kh55oo;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395A6606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 18:12:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395A6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N7kh55oo
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-139b659a45eso1391810c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235146; x=1796839946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eopaXQF8fVyzrdOdctAogkPd1I11vXS6LivJiREjjWM=;
        b=N7kh55ooSQ8a704yfSGEZX1oXziTO675LKTFl5NSM0FwwDwCuE2u1lt6/WDf3aBE68
         1mXo1H9/dWEwd0fE5sGwrBPRzc1K9dWM4+mCAHbAZOjO9ZYYhKk9cNK3MVxphuFCYpSm
         2vAGP7ZYLK776EnZp6upARZgpwsbyueqdiRxKdBrA7wsXCyE5gSgb88hml/IzHz+YqG4
         yNnTQdczZNv8ZgM8jlgEUqSClcmP++VqQwVJbneSYeLR5DZSD+qB0GKMvYieJe3OQ1ac
         IfXAemDeEyuWeMGert7izJjVkz7HvvQhsbOIcRanHX8WUR8krjOOWvZNxpN8wSZq2vIR
         GcBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235146; x=1796839946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eopaXQF8fVyzrdOdctAogkPd1I11vXS6LivJiREjjWM=;
        b=ZSkAmaoaQJkdmWai/Am4LV1lOvTzKL5b3P2P3dTL3WOik6YIR3aag+uTnxp5hgY31I
         EnSY04s89ot2aljsWwsmLvAARUHKLQsBghFfrqpvyhKRDL0DfXOQiw31y+Y/ShGJKcMo
         +DkoNkE0g0LZQqc/arXC/tiKIxFwQOXATaWhyRfEc87q14thCcsiHQ9pRkhxkQcCEHMz
         F11Kbw4rrO3H3By//XKQSr2o7EJLbg5DzfbhjVUlgBr2kA1ndFghf7go24QVLXafKUfx
         XfMZwER1x36WrU960OwfpgZfqG/F8YkBS11VFLwXre+5I/Hx6dFhQ8gadnyyMlcCAUli
         fydg==
X-Forwarded-Encrypted: i=1; AL+hErGg2FvRZRk58feGbUuXTg7s+cBDxqCYpQ4Xqc+YDrFfYsTI6tUqQ2/tV+oDka67Z5E50gSwiOngqVfDGs8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d4v0rQWNS0buc4yGrq6118nPOgpVSzulHr8DgHQVxqz5C+6dL
	W2W6rxK4AFuKK8RWHDTyboz3hti335g+gPv6MRenihBLYZAn51ywthN3
X-Gm-Gg: AZFdTZfE4GMlg+iXPKsrQNlSiz+UkdbXA7yiuIX/vfqeaoPoyXOj2GZHO66NK0Z1LcJ
	N7Gy3DLWjDqJhf9k8ipW9kO9wrBdoinOKHLHd46nr0bD47RoDUp0Qt3/I/iCzC4KYz5tnkci6Dn
	Ek/T/UY+B7THS89k5eCVH4bj/qEaM0l2L8KVatxDOVuXneldlt5tJizDe3USiSW1kV6uvaTIuxQ
	RCvik9fmy0cApzcyICjYlhtZ05daMydR9FbwXzsj1Djo4Yklmz8RquKvhlE2jhFbflTbPfFThVT
	RDFRZOXmQW0FRcvkqwODgLPir2EEhNgr3Zvc1dwSpEF/zMJbmvb2jUdPDimf85xVnZwvTiOe55A
	x7BLq8a5qly/WsijiZQ3lbPyZwgGHPP+59HMDhxcYeS3vjDdewIDQPMHLZmEkR3SF+Az4RkbjDj
	MFTkSoSLfmdgDeg+GSZfi4SST2kCRPA8xWAbEWvLcHzr6Y0rF5X2PgTvxodpjJ6Ek4RD0PQhfOh
	4lDCXUNc7WJAK2SqHJbuGFkbOJ/ZaJiKxXN9F8nW3uPbm81vFO9owkRM1oYSAQoiWfaRsVIGAJ9
	UqzayYaNWdhxjzWyz5C67Vr4H86TGjmLcG2exjAcvxX1NoFvg1LhHd+j
X-Received: by 2002:a05:7300:ce0f:b0:386:b827:de97 with SMTP id 5a478bee46e88-386b827e2ffmr32164785eec.34.1796235146086;
        Wed, 02 Dec 2026 10:12:26 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm207336873eec.3.2026.12.02.10.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:25 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: "Eric W . Biederman" <ebiederm@xmission.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+52cf91760dcb1dac6376@syzkaller.appspotmail.com,
	syzbot+d84934b4184d7f9a1aed@syzkaller.appspotmail.com,
	syzkaller-bugs@googlegroups.com
Subject: [PATCH] vt: drop console_lock before calling __do_SAK() in vc_SAK()
Date: Wed,  2 Dec 2026 18:12:17 +0000
Message-ID: <20261202181217.4160067-1-zhangjiayi1014@gmail.com>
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

vc_SAK() calls __do_SAK() on the console's tty with console_lock held.
__do_SAK() flushes the tty, and tty_buffer_flush() takes the buffer
lock of the tty. flush_to_ldisc() holds that buffer lock while it
passes input to the line discipline, and n_tty calls con_flush_chars(),
which takes console_lock, after each batch of input:

  vc_SAK()                          flush_to_ldisc()
    console_lock()                    mutex_lock(&buf->lock)
    __do_SAK()                        n_tty_receive_buf_common()
      tty_ldisc_flush()                 con_flush_chars()
        tty_buffer_flush()                console_lock()
          mutex_lock(&buf->lock)

So a SAK on a virtual console that is receiving input can deadlock.
syzbot reports this dependency (console_lock -> &buf->lock) as part of
two cycles, one through termios_rwsem and n_tty's receive path, and one
through the serial port mutex.

Take a reference to the tty with tty_port_tty_get() while holding
console_lock, drop console_lock for __do_SAK(), and take it again for
reset_vc(). Commit 8b6312f4dcc1 ("[PATCH] vt: refactor console SAK
processing") held the lock across __do_SAK() so that nothing else
changes the console during SAK. __do_SAK() does not need it: it
flushes the tty and kills its users, and do_SAK_work() calls it
without the console lock for every other tty. The modes that SAK
resets are reset by reset_vc(), which still runs under the lock after
the processes have been signalled, so a change made in between is
undone. The reference keeps the tty alive and delays con_cleanup(), so
vt_disallocate() cannot free the console meanwhile. It also resolves
the old FIXME: vc_SAK() used vc->port.tty without holding a reference.

Fixes: 42fd552e8647 ("fix serial buffer memory leak")
Reported-by: syzbot+52cf91760dcb1dac6376@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=52cf91760dcb1dac6376
Reported-by: syzbot+d84934b4184d7f9a1aed@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=d84934b4184d7f9a1aed
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
Tested in QEMU with the syzbot C reproducers of both reports and their
kernel configs. Both trigger rarely here, so the numbers are small:

- tty_buffer_flush report: without the patch 1 of 4 instances
  reported the deadlock; with the patch none of 11 did.
- n_tty_flush_buffer report, with one tcsetattr() on /dev/ttyS0 added
  to the reproducer (a getty on the serial console does this on the
  syzbot machines; it records the serial half of that cycle): without
  the patch 1 of 5; with the patch none of 9.

An earlier patch for the second report moved the ldisc flush in
tty_buffer_flush() out of buf->lock:
https://lore.kernel.org/all/20260804140251.8197-1-omermetekaya0@gmail.com/
This patch removes the console_lock -> buf->lock dependency in
vc_SAK() instead.

AI tools assisted with the analysis, the code and the changelog.

 drivers/tty/vt/vt_ioctl.c |   20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/vt/vt_ioctl.c b/drivers/tty/vt/vt_ioctl.c
index ecefe4a..62a52df 100644
--- a/drivers/tty/vt/vt_ioctl.c
+++ b/drivers/tty/vt/vt_ioctl.c
@@ -986,17 +986,25 @@ void vc_SAK(struct work_struct *work)
 	struct vc_data *vc;
 	struct tty_struct *tty;
 
-	guard(console_lock)();
+	console_lock();
 	vc = vc_con->d;
-	if (!vc)
+	if (!vc) {
+		console_unlock();
 		return;
+	}
 
-	/* FIXME: review tty ref counting */
-	tty = vc->port.tty;
+	tty = tty_port_tty_get(&vc->port);
 	/* SAK should also work in all raw modes and reset them properly. */
-	if (tty)
+	if (tty) {
+		console_unlock();
 		__do_SAK(tty);
-	reset_vc(vc);
+		tty_kref_put(tty);
+		console_lock();
+		vc = vc_con->d;
+	}
+	if (vc)
+		reset_vc(vc);
+	console_unlock();
 }
 
 #ifdef CONFIG_COMPAT
-- 
2.53.0

