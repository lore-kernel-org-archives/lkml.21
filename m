Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797957219;
	b=yM9kVesOjytSk2nXWIU4cCZxaHOohRIi2WcKoUIPxAmYbuNOWv5pRL8tIVWHv7EeN0KO
	 S/bGC+WJDoJgGZvT6ydkf0FI11STg3mUJEocQfZ2FfHohWHS1YRYQFxANnS0NO4iE+08A
	 C5+txLhHIwdt/lExL+gSt+BRhC88Y6qI3j+ZsheaONu8Ym7B6EzY0M8RIZKPvL04rctjL
	 qeIgQoSWgGTn8P3CMFrBTW0nam9zyYBcBh/9k6HFTk64t50wV6NVeVSI3JBQ3UClmhJaA
	 DKQ0EN0svkbaWmN4h9BhS+sNUTkYtIzkj/hQFpz1szQzmsiMtrwuV4+ruyePrVNr8jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797957219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=I4nFPGhqr4oBqoZdKOBt5/VTMeLHb94V/CsGGfLShZw=;
	b=BzNNOqJ+S5zqgIZ1g5AeE3vEwKPJlK9uyxypKDocGGdd3IMoOWXUCqdh+P2GpwRvdPAw
	 e4GFtVYVyYkt26koIC6K59tnYojyvolJZtAi8TLu+1SJdsfT66fqxar+Oa9xuLkuWO3G/
	 i/ceTD6/R5ClPYoQRleCJ40SMe1mJ/XdGMi3fxrsHuW7Kv5I/Z2UBvuowk7b1dFGXvBlF
	 kZ0RO6rw6rtcxyn9zg9VmGF5TWllx4Qo0ljhX6BB88QurhsfBigd/CLkZCJlJ16GFYTvb
	 cSY4Di24dg8P142W11CdWlzmuH/AWGvnLDQF3LdLMwphxUDc+z2iZ0t/Hv/cK4Kk15A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vp077Sbz;
	arc=none smtp.remote-ip=74.125.229.135
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8182606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8182606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vp077Sbz
Received: by mail-dl2-f7.google.com with SMTP id a92af1059eb24-13985f8229aso760048c88.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797957218; x=1798562018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I4nFPGhqr4oBqoZdKOBt5/VTMeLHb94V/CsGGfLShZw=;
        b=vp077Sbz5kD1+d0pStMr4H6Vk0SLsg11N3Xs51j9jpTzZuXesz0MhVdTyPkg7UXjuf
         iPzEGy9LhBH8pRfiAdDR5KBwylJpW6K0FvrIBmVCAWsjiww/zTvI2R0AT5vXEsO6FUeV
         1ln1rfNBs+dZlqPkG3tvtE5NPVM776nUUtZDd4ZnM5YbA7Jdb9C+iOtIyteRlVj3MBo/
         qnwQTziGsilCbn9ijAjunnK+aYtJ6AFCJi8Zfs3fdKnT5s83iD8aZu0DazNZRGpqOmR9
         ChuzOObbrZFg5ApOlb5OUSJuZHidQiANRoXqICRJRiTvFDniBU79FTPYGwENzwlIXKaF
         TS3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957218; x=1798562018;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I4nFPGhqr4oBqoZdKOBt5/VTMeLHb94V/CsGGfLShZw=;
        b=gS/UKSEBO3OsCz69DTNPPTqZXNgHTj4jDcNJ0CBdjYDnEboYsddnHurjJOM6PHFsck
         V7TJf9CKP49xZ603I3ipYsvN/pfZuYk/r3ZZB/BZTiy8OvoY0sM24x6Iljlpz+A4CdPV
         qzRMmIwZXxY/9XHdjk/6N9HpDjPwUxzKG97u8dtJ5cZY6CNeAJut1PkvlQiRDLYYpUkh
         qV1V9YUpEcYWic412j48iAWUUG/8W3psJ7z6ZR+Wz6GPMqcUQC7R7VXmSmvPQdnmx8H0
         lOqJE0bWoAv+MRsVkqo5E7dWrWq5shtFFpbREhJfdtP7WBGIb1WxzSAZNPMqvCxr4Znj
         hszw==
X-Forwarded-Encrypted: i=1; AL+hErGksGblJ15OzlXl1teLoc+v18AkpwOWAxDxLyah6Y7pXeGJgiUZPD6Pq8NttoDAvrJbeNcuIyuXxnEr7pw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGDz2g6Tohp5BgEcmH3ZoRWP7mKgbChENHpad6nD86v9+85A6yd
	chYgyFjgVIXw8vQoXa4xKGndccDQ5HmRMKLHHmYpzyCs6sOs+B6S6LnpE8kYOuoz
X-Gm-Gg: AZFdTZcLxCEA3iLfTnjjapZoMEfFgh08Z3hLrfUrTM0rUpT+pbD7z5eJrjfLFXerrnw
	KeL5rQN5RDFO+zU0A5Fn4Pp2vMG8WamkPDLztNkBX1JaVL/oVM4hVGs2GCgExAv28mBBkXHfmRw
	mkemBaZCCuPj3NJpDbdLv7HL5vkMfmVy+14zdC04ariaqb0e2dC9za+gKNDxR2/HmfutSkxcnqI
	v6vEh83zk97IY4FONiSJiCxc1UuNyy93z7bUXrU7WgAaXxqaTAsRcbC3QypJsgGgxk3Bjvw3IX2
	ezJp33Vj1ojlv20RxysY+JxKtDB7NejJAU8mvG4VRqfWlAsQ6J7IIT9yeOzr7YbFVrMmVXWIOsA
	Ya17MJDmNGW3ZtAMWn6DIYF++/7zxVLLrQ+lH6WUi1xkLN8Tz77zteQKDveVUlmAXaemIMhDQv6
	clf8eftR4oKUhDXrq27+W+eToRmwjq2gpGm5PyNxQyfZ37b5WuvL7eDb13IiLV6O80QmJGNHxrk
	g4g63kEJ9JaORyR/k5g1ii0mLiKPurHK5SLJhgGrzvErBvqy0ppDlksRR7KtlrAzUay690nURp4
	NQyxJNVidss6qV8pzfNSUOh+D8WYVbFTSaMFUsPpmF7MSzWnOlwQSAJDkYh65MiZ73zmnhIYSZk
	TDQ==
X-Received: by 2002:a05:7300:5b88:b0:38a:b324:3aac with SMTP id 5a478bee46e88-38b1830a543mr3599199eec.20.1797957217486;
        Tue, 22 Dec 2026 08:33:37 -0800 (PST)
Received: from jiayi-vm-sprl-server17.local ([155.69.195.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm2918118eec.29.2026.12.22.08.33.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:33:37 -0800 (PST)
From: Jiayi Zhang <zhangjiayi1014@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lin Tzu Yang <rongh7426@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iio: trigger: hrtimer: fix use-after-free after configfs removal
Date: Tue, 22 Dec 2026 16:33:27 +0000
Message-ID: <20261222163327.302171-1-zhangjiayi1014@gmail.com>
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

rmdir of an hrtimer trigger in configfs frees struct iio_hrtimer_info. A
device that uses the trigger still has a reference on the iio_trigger, so
its buffer can be disabled or enabled later, or at the same time. Both
call iio_trig_hrtimer_set_state(), which uses the freed structure:

  BUG: KASAN: slab-use-after-free in hrtimer_try_to_cancel
   hrtimer_cancel
   iio_trig_hrtimer_set_state
   iio_trigger_detach_poll_func
   iio_disable_buffers
   __iio_update_buffers
   enable_store

Enabling the buffer again starts the freed timer.

Clear the driver data of the trigger in iio_trig_hrtimer_remove() before
the timer is cancelled, and check it in iio_trig_hrtimer_set_state().
Disabling the buffer then has nothing left to do, and enabling it returns
-ENODEV. A mutex keeps the check and the use of the timer together, so
the timer cannot be started after the remove function has cancelled it.

Fixes: ac5006a2a558 ("iio: trigger: Introduce IIO hrtimer based trigger")
Reported-by: Lin Tzu Yang <rongh7426@gmail.com>
Closes: https://lore.kernel.org/all/20261201154946.904264-1-rongh7426@gmail.com/
Cc: stable@vger.kernel.org # 5.15.x: 8fb20cdf9c86: iio: trigger: free hrtimer and loop triggers on configfs release
Cc: stable@vger.kernel.org # 5.15.x
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>
---
This needs commit 8fb20cdf9c86 ("iio: trigger: free hrtimer and loop
triggers on configfs release") from fixes-togreg, also for stable.

The loop trigger has the same problem. A fix with the same approach is
under review:
https://lore.kernel.org/all/20261203193202.550807-1-0xbeac@gmail.com/

Tested on 7.4-rc6 and that commit with KASAN and lockdep, in QEMU, with
iio_simple_dummy and without test-only delays.
Steps of the report:
  without this patch: 3 KASAN reports when the buffer is disabled, 2 when
                      it is enabled again, then an ODEBUG warning
  with this patch:    no report, enabling the buffer returns -ENODEV
rmdir at the same time as disabling the buffer, for 40 s:
  without this patch: 47 KASAN reports in 3038 rounds
  with this patch:    no report in 1995 rounds

AI tools assisted with the analysis, the code and the changelog.

 drivers/iio/trigger/iio-trig-hrtimer.c |   31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/trigger/iio-trig-hrtimer.c b/drivers/iio/trigger/iio-trig-hrtimer.c
index 469bd83..a7105d8 100644
--- a/drivers/iio/trigger/iio-trig-hrtimer.c
+++ b/drivers/iio/trigger/iio-trig-hrtimer.c
@@ -8,7 +8,9 @@
  *	Author: Lars-Peter Clausen <lars@metafoo.de>
  * Copyright (C) 2015, Intel Corporation
  */
+#include <linux/cleanup.h>
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/slab.h>
 #include <linux/hrtimer.h>
 
@@ -29,6 +31,13 @@ struct iio_hrtimer_info {
 	ktime_t period;
 };
 
+/*
+ * Protects trigger driver data (struct iio_hrtimer_info) during state
+ * changes and trigger removal: an IIO device can still use the iio_trigger
+ * after its configfs item, and struct iio_hrtimer_info with it, is gone.
+ */
+static DEFINE_MUTEX(iio_hrtimer_state_lock);
+
 static void iio_hrtimer_release(struct config_item *item)
 {
 	struct iio_sw_trigger *swt = to_iio_sw_trigger(item);
@@ -123,13 +132,18 @@ static int iio_trig_hrtimer_set_state(struct iio_trigger *trig, bool state)
 {
 	struct iio_hrtimer_info *trig_info;
 
+	guard(mutex)(&iio_hrtimer_state_lock);
 	trig_info = iio_trigger_get_drvdata(trig);
 
-	if (state)
+	if (state) {
+		if (!trig_info)
+			return -ENODEV;
 		hrtimer_start(&trig_info->timer, trig_info->period,
 			      HRTIMER_MODE_REL_HARD);
-	else
-		hrtimer_cancel(&trig_info->timer);
+	} else {
+		if (trig_info)
+			hrtimer_cancel(&trig_info->timer);
+	}
 
 	return 0;
 }
@@ -181,12 +195,15 @@ static int iio_trig_hrtimer_remove(struct iio_sw_trigger *swt)
 {
 	struct iio_hrtimer_info *trig_info;
 
-	trig_info = iio_trigger_get_drvdata(swt->trigger);
-
 	iio_trigger_unregister(swt->trigger);
 
-	/* cancel the timer after unreg to make sure no one rearms it */
-	hrtimer_cancel(&trig_info->timer);
+	scoped_guard(mutex, &iio_hrtimer_state_lock) {
+		trig_info = iio_trigger_get_drvdata(swt->trigger);
+		iio_trigger_set_drvdata(swt->trigger, NULL);
+
+		/* cancel the timer after unreg to make sure no one rearms it */
+		hrtimer_cancel(&trig_info->timer);
+	}
 	iio_trigger_free(swt->trigger);
 
 	return 0;
-- 
2.53.0

