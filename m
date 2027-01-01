Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789199;
	b=KTvlGwmE4J1jhfrK1ncDldv/ckbYLrpcMNbv19Z0zuR7wqszu0DLSU1bYIQ3/3PIrUBZ
	 RE+Pi/AdzYb+yiB6BVTNnXIp9VmSw4e8RHgEDPD7CkA5R43Vzy56mX7TfialDX0Xfr2XV
	 SXg/x/fK9em3DWPcMSpJ0JSxU4t58tDZayoFpYDqyDYJGYf6Q9rJd8z73nHkm8MeUo3W6
	 movkvci63yZTHxl0VuoqJIdS9+wUzg+M27fWyeo5tWRE38qbSl16ME9hrqFk3P8QLaoec
	 HKm+XLt159aki51gYMZvnQmffRoxRcO9KXjeLVjGKL9Mne2UUUNK7VUAMCfKi/6wgNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=avgtmYI7GRlE36Yd9B8i3eIqhAky4bwbqx4GelosJfU=;
	b=aGeS9BN+uzB0kkornuGYjJfBVPbdrFUX9HlyPr536IDzXfGS7WR1KB9OGdFlUhpcWdIf
	 zt05XdhLA6NylowCgcwGH03ZjavTSVLoN05xaH+AzaQzClFDRLb+urMWAPFmRnjXskCWC
	 ySzvOEj7qsU68M/x7JFM1V0xpPkGI/WLrIp0XlaTSC6WyJJ02O4ak/1CdEO3dksebOGYU
	 gcYihydCH3/awdrARdFGegQXv15Mr5YOUp8+CT8ecl7AhwYhdDT4cpoaD4kZ68Ch0OMlx
	 5cgJclQZmhUPPconTe5E+izpUV5nL1IPMTqYSfDyUBt2REOw8N5IfRExkM/42HD1Ngw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl6luhyT;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31535606A684
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 07:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31535606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xl6luhyT
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so12969544eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 23:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798789198; x=1799393998; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=avgtmYI7GRlE36Yd9B8i3eIqhAky4bwbqx4GelosJfU=;
        b=Xl6luhyTR7Rg5N68DXdU/zwh0dE3nVkRbfoPxh3S9Harmifx6RmyxSVj5I+nX0UXtt
         swJTSe6pImz/Vh4VylwOvoRVUXQ2vOvz7Xz5XupD0+GL8LF+on2O0dxO8HWt4tLN8A1B
         jyMygxE42JHwnYrRPMyKnOcRAX+ktJOWpDHhn2JYo0j2NK2ihPD7cn6po5qBZzbV63Y3
         jyiJkFzhGcUGH1dhWY3xLnxj5Cbhham5wE3VKcsAVMchDAX8o2mMjr+y726NbyIp8SBL
         1k5tw8y5tTmIrR6DIK6mMQ8QPscmYdfvBCimPbpMAtKZSXpuhyB12BY3pe8ycChIFT2g
         dwGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798789198; x=1799393998;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=avgtmYI7GRlE36Yd9B8i3eIqhAky4bwbqx4GelosJfU=;
        b=MkX7YujLkFwITEqhYIhTs5GTf7fOgtv8nA1d4IRzmgcaVpK4wS9bjmccXvDkOBQta0
         18qzUDzXVxteYEBIDn2cEurREEhvG2guONdLW9TkKHGPBytSwSnXaIb643WxvqbZVwdg
         U3RP5X7VRnfNaXjaVeB6U+8vzgcSfDraajSKht0DZ7sZUtGXdbBm/rZuaCvVcPiDXtN1
         4NK0TnTUZS8E0vmMGGkSZZpKJxHw/R6onKYLLIb1xY1WqkEj/5tLIAqreXBBShh/Eb0+
         GbjncuYy6MZ1B3AQkpcaUtrduGu1GbEdzCqv7c7yHbnlBvMpZGDSFZDO5WJzAHNXHfby
         98xw==
X-Forwarded-Encrypted: i=1; AL+hErFEHofkY8M75Ni4NvWWtZASkacFME026ifOutlUZcTPulM1QgUSw0J9GtUmjOFnZRVwUfAYB1qdm4woUYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEcGzXws83pbt5QfkuORKBFyQk7nHGUn1ujeQr1uEuJOsxG9+Y4
	Wm+qGW7Hg4AWQ3Q9QT5C7fjv1tSs0xkYjuHcCO8SZREJewp8WpEDl0RC7vsQaIbakic=
X-Gm-Gg: AZFdTZfp3PZTPzQh2RtzlU2eL6uVAFkceCKJ/+oG+iEtynW1PTNg0VyVWS9Y5DLkdDr
	5uVEFV4rhYKzMYzZoF2zp/HYaflda3Ao8Ar7HZsBtXji5HGXYfZ+yYdYF99F27UqWrlEfwDvL6d
	Nc+dvEOs8444fDUQm5F5Sb/nBFw8BqQdQq6/x7W4hhErPhEoE/FMpPksboHpcfGTQvrWmLkXOti
	H92cfhkz1Lf3k9gcBsRndkbvrCqcnws1K0jdH8AUAFwYs5tprakaAY3zB6PsYqQ+T6tBRcHG5J9
	n1EYzGyoanD9Hn07RDCtC+jUOj3tgOGejbu2QuAbx+HOFYg99dCj43zsfATzNwO7i/0l9vvh09a
	WS6n2jk61q4reayIYdtficzOqnVR4xWXlZs2Q/cI/tDaxzR580zWIOW6bUL2pGwDty+OhxLs1rQ
	5RZkWQUPyWkaS3mPwKtvLvN/7y2E+9U97JIPakZv0xHhE7PEEPK+J14c7g3oPOuZXXiPlc4g5Jf
	gvTZKhPQj+gayqqYo6ctnNgK5N/1l6jcdlCBQhliDAyL6+4khybTkRIYKqAT0CnCIML6OiVzNGo
	RShcl8pN9DRNkRnsYVRQ2VYal/aSb3tbet8=
X-Received: by 2002:a05:7300:6901:b0:38d:5a8:66eb with SMTP id 5a478bee46e88-38d05a86bb0mr43199361eec.27.1798789198214;
        Thu, 31 Dec 2026 23:39:58 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm59967420eec.18.2026.12.31.23.39.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 23:39:57 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Joshua Crofts <crofts@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v5 2/2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Fri,  1 Jan 2027 15:39:43 +0800
Message-ID: <20270101073943.3638705-3-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101073943.3638705-1-0xbeac@gmail.com>
References: <20270101073943.3638705-1-0xbeac@gmail.com>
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
Changes in v5:
- No code changes (kept -ENODEV per discussion on v4).

Changes in v4:
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state(), now that patch 1/2 serializes pollfunc
  attach and detach under trig->pool_lock.
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info.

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

v4: https://lore.kernel.org/r/20261230062749.1388607-1-0xbeac@gmail.com
v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Related hrtimer trigger UAF report:
  https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the initial patch; the final code and this
changelog were reviewed and edited by me.

Notes:
  Compile-tested with GCC (`make W=1`) and Clang (`CC=clang W=1`) on
  `drivers/iio/industrialio-trigger.o` and
  `drivers/iio/trigger/iio-trig-loop.o` (0 warnings). Verified 10/10
  iterations of the configfs mkdir/bind/enable/rmdir/disable/re-enable
  sequence plus concurrent two-consumer shared-trigger attach/detach
  stress loops in an x86_64 KASAN + PROVE_LOCKING QEMU guest with 0
  KASAN/lockdep/BUG/WARNING diagnostics.

 drivers/iio/trigger/iio-trig-loop.c | 40 ++++++++++++++++++++++++-----
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/drivers/iio/trigger/iio-trig-loop.c b/drivers/iio/trigger/iio-trig-loop.c
index e6bea96cc565..fabd6ded8f58 100644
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
@@ -66,18 +74,26 @@ static int iio_loop_thread(void *data)
 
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
@@ -124,6 +140,18 @@ err_free_trig_info:
 static int iio_trig_loop_remove(struct iio_sw_trigger *swt)
 {
 	iio_trigger_unregister(swt->trigger);
+
+	scoped_guard(mutex, &iio_loop_lock) {
+		struct iio_loop_info *trig_info =
+			iio_trigger_get_drvdata(swt->trigger);
+
+		if (trig_info->task) {
+			kthread_stop(trig_info->task);
+			trig_info->task = NULL;
+		}
+		iio_trigger_set_drvdata(swt->trigger, NULL);
+	}
+
 	iio_trigger_free(swt->trigger);
 
 	return 0;
-- 
2.53.0
