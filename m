Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316122;
	b=gvv0seMQzzQKwX0NLuAD/aY/2sL+qsdNKv5yRVe69boh9DSyu1aurmjtEZ71rhD38J8E
	 gq1NeWf595NhuTH1G62e1zW7YG2tfyzRpHAOQ1KNw7So0c9lejsx9gPozCGQNQ5aPt8Wo
	 k5DnBl1t5/zqeWpKdRpDmEhsBJefl8/iDtFv+LsgstqwQGQwPM0xEdpt/+uoRYVoTWvcp
	 EZyiZ7R9lkVb9HJjl37iBukebeW/1aHQqlQqQewtDxn1LweWCri/iH/Kgv853aseiuLq5
	 rZBWEWNThTh5SxhdiWkcCfS2MH1cDqM+53Cib1WFu1obaY8vWB6+dZMDE7vXBwnhiVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zxqLiQaCHDXOS7gtRaxQdrnTennr5rVwsGKL5lHf404=;
	b=aLXgYeeRwxQFLhF+pwNggk7xzxwoflNy74XghtA9XLdrB9n9or6zQS/dlFlcM9+7lWvp
	 FH6z+p6/wFsWwAPJvHN8h8fK/Phd4PWznWJ+FOqGH9nZ9a4e9USGVBFqFiUK2U2CB6Ix9
	 gdCJjGDH4dDpnPC/epZ/wYe95Y1uJFo94jgSTuX25fXyLYpcVUpnAIrX0/OebgKG3wL3E
	 61IZVSvScHUDOheVwpxCa4gaLHLcD7+n05k0aXKr8SVd+aqsx9lbmIWln0NPyKns+QumU
	 jrEvicgLcdRK2ftfvbHSiZYiu+Dz1PKZPue++bOKtl4nWRh0LAXtPvT99tffnVAvpeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRIR5763;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D68606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BRIR5763
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-389ac2a1c91so48341eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316121; x=1797920921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zxqLiQaCHDXOS7gtRaxQdrnTennr5rVwsGKL5lHf404=;
        b=BRIR5763T9s0jgcV+QjMT9A3uF76O5Sh8TbvDMKX5dvWma7XBOpac+u6lYCihJnZAy
         W27mAVC+RvJAZiXhi7HdQx4NKMMI5foHHM4CoQPxCa3vmKoKpFlTbsr4PHmIDYmcbpbD
         W72OSoh6sfUM6RDd1wJBWeqbxJQyTdfzCZYTmwaoUZHkPhtH/mUyf6BRrmCYbPcl7viy
         pvbdMr8s9CKxqnZOvqk7p7nyoQpbqkRJT3MKTwNcJUs/PSyJdKCkydsn9ERPVYy1aePw
         SRuolhz7PsI+TwmY0d9OAUyeCQ5FnH6J0tUYN9nWdLwTu6V6PmpLedW4mUU6kJaA7UEX
         r/CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316121; x=1797920921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zxqLiQaCHDXOS7gtRaxQdrnTennr5rVwsGKL5lHf404=;
        b=IEJS7CTR73gKipn9W41JC9unokU/MqTUOXrQJ+b8VzkYWE6QlHA9yDS1EkDNuz5AOj
         nAvaXracw1QGxf6rZEmj+gUPuBGj+QcklpTSOPdRF/XfjArOx+4je7pzXWY5QRdBfufy
         CFp/Yu7vDuXZnksC61pj8rEx6lw2bN9ajxNim35gM6D4aBUMBTzpjYR8EeH/jslfQQdc
         LvdNXDShH5MI0Ruy1D7Qb65aYcL1+CmhxpCLgBO/lruXQDmtt2vbrcqPJocu6Ge3aEGT
         HjQ+0K29ZCig2HLEbjqC4UtbnKQkTezCTK54I7OieLG9rp1z3mTc6vRV1GSUKiHWFEMr
         0neA==
X-Forwarded-Encrypted: i=1; AL+hErFFU9xFFe5+NCTZRli0e7uTn3Fm4H3rxQmNsxTB/U5Q0hRvm4He4eHGRPEXdFYIHk2B1P+w9ZpoYeTU2ww=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPwT2RiurnH6ApfQLgRIUk0P0UVLEc7LBZnMN6Q/W06QiStRy1
	+1ocWBzopUm7Vic2c8Ity27W6m6RmmxE3i1fVxas1EYg03dnASUDWe9q
X-Gm-Gg: AZFdTZckN5aAonoP9SYBPJ+TWzA/4ZRsoMXaaYIOSvXSpiKvcJqBx4KmPSorCy+0gmo
	7KbFvo3QvyoXq+9OLqX3Rb1FjW17JDBj6wdyzKtYbg6pm+qw9LBTOhYFqemOO3crpx4m8Eu/FGs
	i1jziGhDw8xroJC9H0aa/ToiU6JWA5OwgFi5P9x9rH2MTkUYNoi7p4IyDlpOYmQVY9IHWlcnrQk
	NQYfC5CfcQ8uaozPPTrtS2PDVNIA16on93SdU9dZ5PT/kq2CEVi1v2FpYvcfD/5GF6aPkPHkOsF
	PKqOhl7KXvouIZaK1JEDaXx0LLqRCeJI4N2xWiglcxV/xO9NipkYjbL4pjO1Gi3sxuSEm98WvB6
	FCAd5p0VlBa65Z9+RK0R1sUGVQORpCj5eUHrwbCM5QfppQP1zpImjuAUjUS9exKzlCcJgg5F7F+
	wbNap2n/pp30w8Rf69L/nKP3lBScDuXx0/7QIQXZKw/oKHgfcZsRg7KlpX1ghcY3rMkRT9HAtcI
	+jwcoAI5kU7a2a2GVB1iqHFj2AjmuUiUGXIQsn8DFu99ZEnsqIQ967FYhGoP8iATIuTEyhRiqNF
	L120PYQoW+fMffb0abD6eaJZGU/xR5RYpGNrgqpX/9MnXuHw7q6aN3Hbm2YKSw==
X-Received: by 2002:a05:7300:3203:b0:387:312c:1d5f with SMTP id 5a478bee46e88-38a40ae2996mr1545946eec.21.1797316120836;
        Mon, 14 Dec 2026 22:28:40 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a66bd1sm2421176eec.26.2026.12.14.22.28.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:28:40 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>,
	Florian Eckert <fe@dev.tdt.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] leds: ledtrig-tty: Fix double free in ttyname_store()
Date: Tue, 15 Dec 2026 14:28:35 +0800
Message-ID: <20261215062835.3268931-1-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Since commit 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with
completion"), ttyname_show() and ttyname_store() take no lock. They
reinitialize the sysfs completion, wait until the worker calls
complete_all() at the end of its next pass, and then use
trigger_data->ttyname and trigger_data->tty.

This does not keep them apart from each other. complete_all() wakes
every waiter, so two writers of ttyname can both kfree() the same old
name and drop the same tty reference, and a reader can print the name
while a writer frees it. Writing ttyname from two threads at once
triggers:

  BUG: KASAN: double-free in ttyname_store+0x1cc/0x310
  Free of addr ffff888101738d80 by task ledtty_test-sta/303
  Call Trace:
   ...
   kfree+0x25c/0x5c0
   ttyname_store+0x1cc/0x310
   dev_attr_store+0x58/0x80
   sysfs_kf_write+0xf2/0x150
   kernfs_fop_write_iter+0x3a7/0x570
   vfs_write+0x6be/0x11e0
   ...
  Freed by task 302:
   ...
   kfree+0x160/0x5c0
   ttyname_store+0x1cc/0x310

Nor does it keep them apart from the worker, which runs again 100 ms
after complete_all(). A writer that is delayed that long can free the
name and put the tty while the worker is using them.

Protect ttyname and tty with a mutex again, taken by ttyname_show(),
ttyname_store() and the worker, as before that commit. The sysfs
callbacks use guard(), so no return path can leave the mutex held. The
completion has no other user and is removed, so reading and writing
ttyname no longer wait for the worker and no longer fail with
-ETIMEDOUT.

Fixes: 76675f69bed5 ("leds: ledtrig-tty: Replace mutex with completion")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
This applies on top of the two ledtrig-tty fixes in for-leds-next,
c9c2bd69ced6 ("leds: trigger: tty: fix overflow in ttyname show") and
78dade4e33cb ("leds: ledtrig-tty: Fix memory leak in ttyname_store() on
timeout"). It removes the timeout path that the second one fixed.

The worker keeps mutex_lock()/mutex_unlock(), as it exits through goto
and cleanup.h asks not to mix goto with guard() in one function.

Tested on for-leds-next 0e99ba6ce299 in a QEMU x86_64 guest with KASAN,
lockdep and PROVE_RCU, using the tty trigger on an input LED and ttyS0,
which the serial getty keeps open:
- Before: two threads writing "ttyS0", "ttyS1" and names of no tty to
  ttyname, and one thread reading it, give the KASAN report above
  within seconds.
- After: 120 s of the same (about 4.3 million writes and 2.2 million
  reads), then 60 s with another thread switching the trigger between
  "none" and "tty": no reports. Writing and reading back ttyname works,
  and the LED blinks while ttyS0 transmits.
- I did not reproduce the race with the worker; that part comes from
  reading the code.

 drivers/leds/trigger/ledtrig-tty.c | 38 +++++++-----------------------
 1 file changed, 9 insertions(+), 29 deletions(-)

diff --git a/drivers/leds/trigger/ledtrig-tty.c b/drivers/leds/trigger/ledtrig-tty.c
index e73fb8e5be53..626e8f7ec59b 100644
--- a/drivers/leds/trigger/ledtrig-tty.c
+++ b/drivers/leds/trigger/ledtrig-tty.c
@@ -1,9 +1,9 @@
 // SPDX-License-Identifier: GPL-2.0
 
-#include <linux/completion.h>
 #include <linux/delay.h>
 #include <linux/leds.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/tty.h>
 #include <uapi/linux/serial.h>
@@ -13,7 +13,7 @@
 struct ledtrig_tty_data {
 	struct led_classdev *led_cdev;
 	struct delayed_work dwork;
-	struct completion sysfs;
+	struct mutex mutex; /* protects ttyname and tty */
 	const char *ttyname;
 	struct tty_struct *tty;
 	int rx, tx;
@@ -41,30 +41,13 @@ enum led_trigger_tty_modes {
 	TRIGGER_TTY_RNG,
 };
 
-static int ledtrig_tty_wait_for_completion(struct device *dev)
-{
-	struct ledtrig_tty_data *trigger_data = led_trigger_get_drvdata(dev);
-	int ret;
-
-	ret = wait_for_completion_timeout(&trigger_data->sysfs,
-					  msecs_to_jiffies(LEDTRIG_TTY_INTERVAL * 20));
-	if (ret == 0)
-		return -ETIMEDOUT;
-
-	return ret;
-}
-
 static ssize_t ttyname_show(struct device *dev,
 			    struct device_attribute *attr, char *buf)
 {
 	struct ledtrig_tty_data *trigger_data = led_trigger_get_drvdata(dev);
 	ssize_t len = 0;
-	int completion;
 
-	reinit_completion(&trigger_data->sysfs);
-	completion = ledtrig_tty_wait_for_completion(dev);
-	if (completion < 0)
-		return completion;
+	guard(mutex)(&trigger_data->mutex);
 
 	if (trigger_data->ttyname)
 		len = sysfs_emit(buf, "%s\n", trigger_data->ttyname);
@@ -79,7 +62,6 @@ static ssize_t ttyname_store(struct device *dev,
 	struct ledtrig_tty_data *trigger_data = led_trigger_get_drvdata(dev);
 	char *ttyname;
 	ssize_t ret = size;
-	int completion;
 
 	if (size > 0 && buf[size - 1] == '\n')
 		size -= 1;
@@ -92,12 +74,7 @@ static ssize_t ttyname_store(struct device *dev,
 		ttyname = NULL;
 	}
 
-	reinit_completion(&trigger_data->sysfs);
-	completion = ledtrig_tty_wait_for_completion(dev);
-	if (completion < 0) {
-		kfree(ttyname);
-		return completion;
-	}
+	guard(mutex)(&trigger_data->mutex);
 
 	kfree(trigger_data->ttyname);
 	tty_kref_put(trigger_data->tty);
@@ -204,6 +181,8 @@ static void ledtrig_tty_work(struct work_struct *work)
 	int status;
 	int ret;
 
+	mutex_lock(&trigger_data->mutex);
+
 	if (!trigger_data->ttyname)
 		goto out;
 
@@ -277,6 +256,8 @@ static void ledtrig_tty_work(struct work_struct *work)
 	}
 
 out:
+	mutex_unlock(&trigger_data->mutex);
+
 	switch (state) {
 	case TTY_LED_BLINK:
 		led_blink_set_oneshot(trigger_data->led_cdev, &interval,
@@ -293,7 +274,6 @@ static void ledtrig_tty_work(struct work_struct *work)
 		break;
 	}
 
-	complete_all(&trigger_data->sysfs);
 	schedule_delayed_work(&trigger_data->dwork,
 			      msecs_to_jiffies(LEDTRIG_TTY_INTERVAL * 2));
 }
@@ -326,7 +306,7 @@ static int ledtrig_tty_activate(struct led_classdev *led_cdev)
 
 	INIT_DELAYED_WORK(&trigger_data->dwork, ledtrig_tty_work);
 	trigger_data->led_cdev = led_cdev;
-	init_completion(&trigger_data->sysfs);
+	mutex_init(&trigger_data->mutex);
 
 	schedule_delayed_work(&trigger_data->dwork, 0);
 

base-commit: 0e99ba6ce299a80dee3bc03c5f1789ae3aacfca0
-- 
2.43.0

