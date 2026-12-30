Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612088;
	b=KjEmG5JSOqRjgyOkEV1xbyEQsrHZkVgxdOntRr0fawC1v2wZEFlogrkXWZaGXMnwXHKx
	 fvT/7C/D5042vFan0toCI6sHdlkVKTpTrB8260sv2R6+D3h+24mReoEXZfMhUpCkgVMpU
	 0sawDuQZtBNQvLoFTHyuTHLLme7Y723dGhIzVwvr+Bz/Xr1DiifwV8HGVz6hCXuhIFLLg
	 NfXLVq2092Ij+J8g/arfrH+F0eXed877RsHmmhotw+2wq0A+eaqYzn53wKqZqiDsXbTdO
	 h4VV6tPFaacPTFhXls4yfdiLCF8nFB0qkXURVqIyvS3ZdAgTYC6SfWHcv6T0uukuV1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cw1Xl7nXwwS+3I0Qx+INg+TU7rKgdOkKi5l4/zg9ilE=;
	b=fNtbXr0Rs2pZRtV9iL60DXqRc9JjGJ/ihrMmfoIfMlcChB8MmEii/P87j5vRIIq/d7T1
	 5phMv2pN+ZxuLKZgW+xMZcSk2e5Moy0MdEzxsbsYvd8m9jv0IYZtc7t85vXe8HA/4vBNS
	 rWq0VHQ7Y5+Bvd8OCCbVPJL2MIdr+l1f3OQTSSVpN83fx2lktniXTQa98dq8mpuXGpVyG
	 KKUIFD+9kvxaL5HbQL7HIa3KO6G1AdsqwgXDiW76VyuybiZwbknDCt1LiXfV7Jby517IU
	 Tj9Tn3XYgjdZ/ifbTT3gurYeltmLqTfZu56FI2b7w2wgk5vaIDyc/N9+pchSRQ/1Gwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="myPsUm/Z";
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F4B606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25F4B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=myPsUm/Z
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f242854902so4838350b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612087; x=1799216887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cw1Xl7nXwwS+3I0Qx+INg+TU7rKgdOkKi5l4/zg9ilE=;
        b=myPsUm/ZY7P8I8Es9XxM72pw3fbZcVT1mnFPSpLqxwQt2Rl+hAfVbErRneiNKmLleM
         T3cO1UOBmhuocuIdUjNQERZIdWnqrGvZgqSgcbz/CN5WnFFbWbsFZM/n0sIGLHDiAo1S
         rsQxMoMFMOv7c/5nbpCD9JBc9gZ7DzfWx4U6zG9nEaoe02M8ev9YqcwXonx42pEb7pm0
         0vJuLs89H1C1lFloexGzBOYHP7bp+xRIbQkbWWB+s/b5npot9D+GtvHCG27PtqPwiwlp
         suZBXogxRFaQ2+FcP9tcKjAVALtWZS7xquiASNuyyITayW8/sHhMIeiEIgKzsYSzC2yJ
         qONw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612087; x=1799216887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cw1Xl7nXwwS+3I0Qx+INg+TU7rKgdOkKi5l4/zg9ilE=;
        b=21DYGcmLz5aHFJgGfVf4kZtohhWiaA6FxJfsScUHR30m4OwEhSOHuteO5MuwvNiDhF
         ltysXqsafpdHI0bYuRgKlseaW8LnQKoamBuMlUSe2Nlt6g75PLunsyDlWeF3CRdLAqoW
         kYeUlhwQFOD7ohChPeuunCgkGA6CFWEg8r5zAjxuCbQ2NtmfcAEea82y4qShmSYWNPj7
         6R5+VurZpmv/yiIqqhfeF3Vssxu6o/AVs4WxGxkfuHkRDMKfEuFG+FWmwSN0hTO4iaBt
         EP/oCM6+a2kWvZE3hIzUzIHU2OF6VVz26n8RTHQs+ETXf+LHXv0HYn+Vf6Z2yM4A00WO
         mc6g==
X-Forwarded-Encrypted: i=1; AL+hErHP2T6ncyihxiLSoEPbMA6jZsfE89ZHur9P6VuOqE/IUUaYHYNU4VXib0w12L20sCT0+OymZLCj/ADSl5s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFES4nMnvDC2U47LDc/lAC+KJMIvPkPxiTZDBvkrEw72jAJAl6Y
	J5FG1Tm+6m8QOb4Jr2Kp/FORKzISJUIt4hkTPTjOSsL4hDh+lU4mPiev
X-Gm-Gg: AZFdTZcvFwRgP2nzsgkcgzxphooEd5WL2tokxRFHAjp2ZFwSDK4Grl+mpK6avra79L0
	lbZ//oxBxi/z8L2f9GuJZ86/AzP/X0cjVtfVWl+EEdQeBikbypO5NZ+bA3710OG75pk4YQuTqV+
	1sjjb2OXUQl3+J9l0771mep46hOKFFkoWrlq1HtFaBXgdKXZnI0r7Wb6o7QFi3RnOaG6tCjmi5y
	wddUUmEf0EKpW1Z0W8QbJbsmDq4xNLl0rH3h+aviNEMC8x1ktvtU82BE0DNy+vqdms+cY8M+8U4
	1C7KT9BPiiO3zG4N0csBWBVNIpsmL2jhTiktRjYmfMzO38GBuMO1rzePMpelUfFcKrpCCoS6zq5
	oaflHN87APVmD3g5/RZSbtLzdg4tYpa1h648HV2sJJ0WMjgwWXNdu1AvFDOc9tCuX0tTq9LodXP
	B/O2rf1PPIqXKwwnV8gr/b9ccaiuwdPO5of/1SGQuNv7SWgYQjp+hNv/eDzdmJuF/8up59Eo2zY
	XVaeZz3gFA9KGlsk+YHCCQhELL/2kqZYe1H1X/lZfdbefsRbuiS9WfnU8YrDBzhw2UMG+/LA8dV
	DQrKVlg4eIH1RoAkgBLcZ62M1KwV1g3m6uM=
X-Received: by 2002:a17:90b:4c42:b0:3bc:a1cd:2e8b with SMTP id 98e67ed59e1d1-3bca1cd30a6mr5118584a91.36.1798612087350;
        Tue, 29 Dec 2026 22:28:07 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm49909511a91.5.2026.12.29.22.28.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:28:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Wed, 30 Dec 2026 14:27:49 +0800
Message-ID: <20261230062749.1388607-3-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230062749.1388607-1-0xbeac@gmail.com>
References: <20261230062749.1388607-1-0xbeac@gmail.com>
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

v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Related hrtimer trigger UAF report:
  https://lore.kernel.org/lkml/20261201154946.904264-1-rongh7426@gmail.com/

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the initial patch; the final code and this
changelog were reviewed and edited by me.

Notes:
  Compile-tested with `make W=1 drivers/iio/industrialio-trigger.o
  drivers/iio/trigger/iio-trig-loop.o` (0 warnings). Verified 10/10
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
