Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537998;
	b=jRaug39a9sGbxtYUGml74KP6K39omBjHW9WmfgXMoqkZXNi8fy4s+o1LrHaL26iPIokV
	 1wKEc1H1LHVbF9fh6/BzqClmb6fIue5HGKv44GufCxhpmAZTXBn1kHjiphBlNoUzkud5S
	 5+Qz7K9Mi/CORST4z2xr+HZVJD3Yr42e4lXeFeePNS9VoXx/K2pRRPd5/TmI14xqov4iy
	 mmtpUlvhY+VahoPXHp3UMSsjPq+w4N3cWi2ibuAA5weILwp9lqOVZQxSuvLh0564DUjzb
	 V+6RpvY0s5QOvxJJ/gACyUu6oIcEIDdP75XCTDfi0+wW0yfho6E8i3bRokUQKbU80GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j+SlSPFFmDUngOB+cQeY4AUNUOXNrdu3MzTMXGlpaWo=;
	b=JNeH6MG2HrwjIKCeijx2dtBNkVWH9mmzZoacltQ/TiqfB/1ddJKc7KmVkuCn3wlMtBWo
	 kn5bKLX2qjPOrpDxRg8sHdEWk6b36hpJczLUO6Xc5Jvyij2TMkrtgoRuSh6DKaXRaSQvt
	 mHhR+nDGsNArdZMiENjyRpz/8dn0JGFwtVXyIkKuiwnSS+nYiUPWHQXkFt8wIhh9bNFbf
	 QMNlcklYIhy/bT1ktNV3hdX+aXJ4Dt2GgcToZ8BPGpaNuaTPrg/BQmrbqKTYjzWrUYVMw
	 YDA5QkEiKgn7KGpTNuPHWV5gYWOUFeUMkyFISRiGMCvBqP6pH7woin55NzL7z0rCcLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QE/coydH";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D678606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 09:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D678606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QE/coydH
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so2968347a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 01:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798537997; x=1799142797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j+SlSPFFmDUngOB+cQeY4AUNUOXNrdu3MzTMXGlpaWo=;
        b=QE/coydHA7szjrSfUMECufmG850tFV2FutK+9T8NZCm0BCv8XZcT/zqKOC4ya3P/RT
         AYha6WvqkNOtOlyo8j3C996dtw+qQ5E88aYzfclezfDk9imOUjAKv7UW6fImMI2Xwc4e
         Rko2ZXDoEar6mbYt3K0nTHL9c7xFywwxca+om/MmdVSRTHrrcIiZ81CnJzMN+BnAnKQq
         N+4WjX69B5QN8YW1c2d0Km5C4jPlRlMQ7j0o7zlFYIbVh8vwll+0eDVphJel0E0HnUDQ
         32B3PXP7G6Z7o8hikvgwWNgAWiMd0oFuKgPc6xQ6TvO4NoYBY1fNySz7IiCNZnzfbxQ4
         IFlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537997; x=1799142797;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j+SlSPFFmDUngOB+cQeY4AUNUOXNrdu3MzTMXGlpaWo=;
        b=wqCf2u0yWD5QCH1vh/GdSlWWnxZAXGs4u+l6yJV++kSWNVILiKTJ6jbDoza5DSYtLg
         gv3nTvMJX4vhgkSV0VCO0g3pB49neH64RDfskJMqdLqVwN2XjSi4l/CF1mDPZ4T/4m4J
         ggscWXr8hKP3ipip0CHPVGe7m8vtjpZvYoCqTTz2O5eWnfN/Iej9wb1trL0/nLvwM8Et
         LIfB5mcm9V0fPIS+e2QKxQX5UWTO8pSaNzY5va65OrNUkz7/JM2jQ2iMaCl6p0X7B4su
         qHfhh8rLwfE3xW68L2UMS46kGrkCg0JmioCZqkToO25sZHxwv+Iq2ZtesL/XqoRgcmV3
         VZ/A==
X-Forwarded-Encrypted: i=1; AL+hErH8D+4QeIPVC5fhPAFpJ62zLf4Xe+OOPQU5n3AJqQcaz+QNXb16ephh8SexTS35g9iEUzJrkc37YyqgT+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBAjy7YYkQZLgjHpaNSk0DBtsD20iwJM86lb+ufpBWdGT8Mwqz
	jV3oPa7dS3ZXNIhFlmTsv9wLlf/+WjQR7dain6vh+N+gTPMeHjXx8zZ/
X-Gm-Gg: AZFdTZepIlGxEUF+8J+OSJ0OBWInBpjAbABccmerBuuCh1RgkQajZKulib3mWHTDJm5
	9QX7707bhxdaRQzA3AaCmIvO37UmK05Z8eW8dzNWMCo4IEgGm/BlgfZW87RMPlBMl9bArKVpR3K
	LT3Ncw0byhZaFQsS3LGHlZ7P3YV/dUWN0wyGkrlgi8SeB/4i6sXfYgAL9ob/mPRuS21sN6vh6LK
	meucBcfMWz0jeHFLCm3gZdMnBdIZllnDHgbQDjuFCKKV92VM7eyF51knu5zklLGS/EmY9GLOegF
	a7nH0A8Y6BW2Ygu2/ED91aZdptyN4awslezOMoBIeV8Pwfm4f7pSwrJD1Ru2kwdUExG0XrpVO+N
	Mv6RJyVxwtdGWv0Nx7Wd9L0HvKBch2VEEnhsrnlTFs3ehbeBXPF6p9DNQEtpHVfozDcGwr9noYr
	3rEFpEq7qQW+DgR7x8EE+jeeHv3rtNcmEXwqvNyQo7YVb/nRoZRUMVd5ZgKqavdXa6IvfS0g1Hf
	9KkrHPrMO56P+a+fhTq4uGiJQRhm/XW9Q+TmAmO+M98SStAnfntE008Wijp5c+ArhGMb1KS9PAI
	UBdeCLQKPUKdRSPrFN9daFWhCkgUmZeHWhL8ugNzgbuTZY+g8yQO73ArAJVB1aVw
X-Received: by 2002:a17:90b:1847:b0:3bb:6693:8b6d with SMTP id 98e67ed59e1d1-3bbbbbca703mr17018697a91.61.1798537996682;
        Tue, 29 Dec 2026 01:53:16 -0800 (PST)
Received: from dell (n220246052102.netvigator.com. [220.246.52.102])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7c841951sm46581223a91.14.2026.12.29.01.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:53:16 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: trigger: loop: fix use-after-free on configfs removal
Date: Tue, 29 Dec 2026 17:53:10 +0800
Message-ID: <20261229095310.2922822-1-0xbeac@gmail.com>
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

Removing a loop trigger via configfs frees struct iio_loop_info in
iio_loop_release() while the trigger is still referenced by an IIO
device, and leaves any running loop kthread behind. Later disabling or
re-enabling the buffer calls iio_loop_trigger_set_state(), dereferencing
the freed iio_loop_info via iio_trigger_get_drvdata():

  BUG: KASAN: slab-use-after-free in iio_loop_trigger_set_state
  Call Trace:
   iio_loop_trigger_set_state
   iio_trigger_detach_poll_func
   iio_disable_buffers
   __iio_update_buffers
   enable_store

Serialize iio_loop_trigger_set_state() and iio_trig_loop_remove() with
a mutex. In iio_trig_loop_remove(), stop any running kthread and clear
the trigger's drvdata to NULL before calling iio_trigger_free(). In
iio_loop_trigger_set_state(), return 0 on disable or -ENODEV on enable
when drvdata is NULL, and avoid storing an ERR_PTR() in loop_trig->task
if kthread_run() fails.

Fixes: bc2e1126eccb ("iio:trigger: Experimental kthread tight loop trigger (thread only)")
Cc: stable@vger.kernel.org # prereq: 8fb20cdf9c86: iio: trigger: free hrtimer and loop triggers on configfs release
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v3:
- Fold the NULL checks on loop_trig into the existing if (state) / else
  branches while keeping iio_trigger_get_drvdata(trig) inside
  guard(mutex)(&iio_loop_lock) to avoid a TOCTOU UAF against concurrent
  iio_trig_loop_remove() and iio_loop_release().
- Move the AI-assistance note below the '---' line.
- Annotate Cc: stable with prerequisite commit 8fb20cdf9c86 and rebase
  onto mainline (which now includes 8fb20cdf9c86).

Changes in v2:
- Rewrite the commit message to be concise and document the ERR_PTR()
  handling in iio_loop_trigger_set_state().
- Trim the KASAN backtrace per Documentation/process/submitting-patches.rst.

v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Related hrtimer trigger UAF report:
  https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the initial patch; the final code and this
changelog were reviewed and edited by me.

Notes:
  Compile-tested with `make W=1 drivers/iio/trigger/iio-trig-loop.o`
  (0 warnings). Verified 10/10 iterations of the configfs mkdir/bind/
  enable/rmdir/disable/re-enable sequence in an x86_64 KASAN QEMU guest
  with 0 KASAN/BUG/WARNING diagnostics.

 drivers/iio/trigger/iio-trig-loop.c | 42 ++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/trigger/iio-trig-loop.c b/drivers/iio/trigger/iio-trig-loop.c
index e6bea96cc565..29f57da59e73 100644
--- a/drivers/iio/trigger/iio-trig-loop.c
+++ b/drivers/iio/trigger/iio-trig-loop.c
@@ -18,8 +18,10 @@
  * element kfifo buffer.
  */
 
+#include <linux/cleanup.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
 #include <linux/irq_work.h>
@@ -35,6 +37,12 @@ struct iio_loop_info {
 	struct task_struct *task;
 };
 
+/*
+ * Serializes set_trigger_state() and remove(): iio_loop_info may be freed on
+ * configfs release while a consumer still holds a reference to iio_trigger.
+ */
+static DEFINE_MUTEX(iio_loop_lock);
+
 static void iio_loop_release(struct config_item *item)
 {
 	struct iio_sw_trigger *swt = to_iio_sw_trigger(item);
@@ -66,18 +74,28 @@ static int iio_loop_thread(void *data)
 
 static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
 {
-	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
+	struct iio_loop_info *loop_trig;
+	struct task_struct *task;
+
+	guard(mutex)(&iio_loop_lock);
 
+	loop_trig = iio_trigger_get_drvdata(trig);
 	if (state) {
-		loop_trig->task = kthread_run(iio_loop_thread,
-					      trig, trig->name);
-		if (IS_ERR(loop_trig->task)) {
+		if (!loop_trig)
+			return -ENODEV;
+		if (loop_trig->task)
+			return -EBUSY;
+
+		task = kthread_run(iio_loop_thread, trig, trig->name);
+		if (IS_ERR(task)) {
 			dev_err(&trig->dev,
 				"failed to create trigger loop thread\n");
-			return PTR_ERR(loop_trig->task);
+			return PTR_ERR(task);
 		}
-	} else {
+		loop_trig->task = task;
+	} else if (loop_trig && loop_trig->task) {
 		kthread_stop(loop_trig->task);
+		loop_trig->task = NULL;
 	}
 
 	return 0;
@@ -123,7 +141,19 @@ err_free_trig_info:
 
 static int iio_trig_loop_remove(struct iio_sw_trigger *swt)
 {
+	struct iio_loop_info *trig_info;
+
 	iio_trigger_unregister(swt->trigger);
+
+	scoped_guard(mutex, &iio_loop_lock) {
+		trig_info = iio_trigger_get_drvdata(swt->trigger);
+		if (trig_info && trig_info->task) {
+			kthread_stop(trig_info->task);
+			trig_info->task = NULL;
+		}
+		iio_trigger_set_drvdata(swt->trigger, NULL);
+	}
+
 	iio_trigger_free(swt->trigger);
 
 	return 0;

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0
