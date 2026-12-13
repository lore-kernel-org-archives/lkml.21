Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173933;
	b=uWDbi8zLX+gCN291YjN27IGb3UbMUZ1XDe5s9TVn/a56T1aIyg2zFWKzXs6Wny0qBZL9
	 cgvT8+rC7l75xxQLxm4K+apQ471kaY67nmfwcQ5cTSPzJG3xeOyPSJgMCyUZM+4dbDs0c
	 jlXA9/8prvDS6vxm3xAu5/7iFNQpUY0rMaUHVbOzAy61IN4DkkWqShC06uXTDqp2yWPLu
	 Qn6FzV1M60Ew3nvsMFOT0cr0j2/Zhhe/yUJtCS8wX3QilCnUt273HwjQVW3+2C8E42KJJ
	 gRaRE8UWHwuhDUeuvcR/vtmoEjvzlbB9EINzyGbSUoVxEiOEZY5YbOkEUzeZMBOd6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yiijMgBIemcZqeJClkoj7ZxT5lUtyE4VXbI0t2IuLYY=;
	b=wlCTv5BdVJHqjbdQJAlCpVZdG5piEkM1gZ4I4UL0euZBnhA2WyMNTmDcwyM/9jNneuv6
	 yn5wTWkT4idaetGMPVig0jQQFYlMTGrnAtUO8HKPgQ/xUEl1hyTWo0c4vaXAY+hf9vjb0
	 9W0O6BjfmDWaUyoSggAoSlGho6ITWx5IubzeooyGjWwS3IN6OVCehazJlRN5MozXd+pP9
	 hmph1v885+4h4IphzdES5cz3rjrihI7rHkKC2QPa0yMH8BMtkbqF+EotfW6gq8qKw0yhL
	 VDgzHOtGSeXfuj51q4x36+OZ1mHJUV1JegFgGW+MJYL6ZqxpdRhg0zvcVdDDSMv898g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHasUs8I;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BC2606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20BC2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHasUs8I
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so1357515f8f.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:58:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173931; x=1797778731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yiijMgBIemcZqeJClkoj7ZxT5lUtyE4VXbI0t2IuLYY=;
        b=DHasUs8Ir5rQbyhRGiqqvEq+ts0WzukOYcUQ2cjWNrlUoJDf1hAE+Pic7lcb9Rstkb
         8UmhUxBuD6FKXlZoZ54bm5dt1Yg9ci6IfF7L29WOqO1uTgDSVfosASFXPRWlVma5xtab
         JpMfosagXUEMrBlFtzav4nx/oM7HQkOCX9yyMLF5s6zsm9NTUGMlo//QmNDbtSdCr/5B
         ul0aKQzncIy8g7icFBUKMHDRO/KmTX2FtsKCLAc8EFGHV2GF5TwnPZXoVgYAi+y/NTWL
         APyGPrZycF/4O2WDqkNxWemk/pWh8JfwvSWkTPILmPZvUB34QE9epVKkE/LslUHjgJI/
         7GjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173931; x=1797778731;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yiijMgBIemcZqeJClkoj7ZxT5lUtyE4VXbI0t2IuLYY=;
        b=wZbLrC87p+fya8B6tY5RYp7XGMBkNs/P0+fCZ9HhM4SBxASb2nHwsU/OncsNO7QOKm
         Jo/iiZERjcConJ25iIDsNaN24AgjUWxji0H5WT6rRmr6HO6P0+1dspocgH0LbgxU5DnT
         YKF7Ts3ZkkXTCypK4bxVhwK/Dk1QxbjBFVgiHr5t9wZAWdovCnzIag1mtAmOJbwfCQld
         wk2QyqMa0zZQTgr685M+pJiZsPS3mN6LRue+NDFDy3j+NX73DRS5drHHpgeqv70v2yVB
         dnDg6Vs0cKLyov4R0AXNmImeDFD0JYJ2jUTwXuLxpAd5fpgVBKdybi2X1IpwaA1gIbRX
         9wWg==
X-Forwarded-Encrypted: i=1; AL+hErFXXcB8BQZ5lvQ5r+mJbyBUIv2/R4WlgyZKinpVEGP0Hue2q46/ym5C6O8AJkQaOLL8wAs2VBCXqkhgEuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGagpGzqZlOr4K5Cq11/Sw0cckSfUgiEPyQpFcN65k8LY/CBBAj
	4amUQDXszlvkHJ2Ky6K6bLpQZzp1089Zfq5+FKFaV3FTrJnrvpeXPFYS
X-Gm-Gg: AZFdTZcu76pm2Y63xSP0dIzF12jJfFpYEgKYVXo7L3OxnolMG/EZusBRkFc1fNBQ6aD
	o2fdvS0fRqxaowcTEy23x32fPT0OhvhdJIjwjKy2+TjngcZBKvf+7NkWUriu57BRyyOx+htmwf1
	a3L7rGvBWpiN8tnB9hR+0myYCQVKuaOdKPXShifCqxIN/Gqn6UZuOeX/RdWDhYML1NoLqnQIOE/
	5ERloBUfJoa3RNBg342zBTveWOyaaD6vonUFZeJJRq8Q81qhJP7EnCUvRRWisHkpgKv/FtjW3Bj
	R+e+d5BAmnGQiThcSk2oMedMNcfBJjXzIZknk1iy1HdnqUR45HfORQNl203Qt5T8tqg1pQeYCUO
	juUdKzMNb0yVFP9P5o7aBLPCPxE+iT62V3IZmm7H1EdEtKk2P5MQ5/yFQoD45bbL7Vt6jpD40jw
	wBEGzHigGm4CPbpeFy1LJnL0iKtJMKAl71OGkHhHkhW5HL5o0glaK5TSHZ01PkOxSZdoti/utBj
	WzQXt6zeYjAEl85xyuc3MB+9/2XUs1Et4iD0YtWRBTpTwLNmTY7vsGEvKj4YKjUwHO7oWnCrclY
	nx8BZFXh1xEolheFNwJY5nDEBuLrfCzyA8I7YNnKk1LYRuul80PxXnzaoGroQkTwqEU=
X-Received: by 2002:a05:6000:601:b0:4c1:62a7:175d with SMTP id ffacd0b85a97d-4e4e7eb378bmr7196255f8f.40.1797173931370;
        Sun, 13 Dec 2026 06:58:51 -0800 (PST)
Received: from DESKTOP-7KDDCQ4 ([46.2.218.167])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d263df2sm4365133f8f.53.2026.12.13.06.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:58:50 -0800 (PST)
From: Kerem KIRMACI <kerem300yt@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Anna-Maria Behnsen <anna-maria@linutronix.de>,
	Frederic Weisbecker <frederic@kernel.org>,
	Richard Cochran <richardcochran@gmail.com>,
	Yangbo Lu <yangbo.lu@nxp.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com
Subject: [PATCH] ptp: Fix lockdep circular locking dependency in posix_clock_register()
Date: Sun, 13 Dec 2026 17:58:47 +0300
Message-ID: <20261213145847.1992-1-kerem300yt@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

Commit 2efe41234dbd ("ptp: prevent possible ABBA deadlock in
ptp_clock_freerun()") introduced ptp_vclock_set_subclass() to assign the
PTP_LOCK_VIRTUAL lockdep subclass to a virtual PTP clock's posix_clock
rwsem, but called it in ptp_vclock_register() only after
ptp_clock_register() and posix_clock_register() had already returned.

Because posix_clock_register() initializes clk->rwsem with the default
subclass (PTP_LOCK_PHYSICAL) and since commit 8db547d3ecd3 ("posix-clock:
Initialize cdev state before publishing") acquires down_write(&clk->rwsem)
on the cdev_device_add() error path while n_vclocks_store() holds the
parent physical clock's ptp->n_vclocks_mux, lockdep reports a false
positive circular locking dependency against pc_clock_settime():

  WARNING: possible circular locking dependency detected
  repro/50 is trying to acquire lock:
  (&clk->rwsem){++++}-{4:4}, at: posix_clock_register+0x9f/0xd0

  but task is already holding lock:
  (&ptp->n_vclocks_mux){+.+.}-{4:4}, at: n_vclocks_store+0x5e/0x2b0

  which lock already depends on the new lock.

  -> #1 (&ptp->n_vclocks_mux){+.+.}-{4:4}:
         ptp_clock_settime+0x7b/0xd0
         pc_clock_settime+0x94/0xe0
  -> #0 (&clk->rwsem){++++}-{4:4}:
         down_write+0x24/0xb0
         posix_clock_register+0x9f/0xd0
         ptp_clock_register+0x4c1/0x7b0
         ptp_vclock_register+0x18b/0x270
         n_vclocks_store+0xf3/0x2b0

Setting the subclass after posix_clock_register() also races with
userspace opening the character device as soon as cdev_device_add()
exposes it.

Introduce posix_clock_register_subclass() so the lockdep subclass is set
right after init_rwsem(&clk->rwsem) and before cdev_device_add() exposes
or acquires clk->rwsem. Pass PTP_LOCK_VIRTUAL from ptp_clock_register()
for virtual clocks and remove the late ptp_vclock_set_subclass() call
from ptp_vclock_register().

Fixes: 2efe41234dbd ("ptp: prevent possible ABBA deadlock in ptp_clock_freerun()")
Fixes: 8db547d3ecd3 ("posix-clock: Initialize cdev state before publishing")
Reported-by: syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8814eb62f4237492f201
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
---
Tested in QEMU/KVM on linux-next (7.4.0-rc6-next-20261211) with
CONFIG_PROVE_LOCKING=y, CONFIG_FAILSLAB=y, and CONFIG_PTP_1588_CLOCK_KVM=y
using the syzbot C reproducer. Before this patch, lockdep triggers a
circular locking dependency warning in posix_clock_register() on the
cdev_device_add() fault-injection path; after this patch, all 150 fail-nth
iterations complete with zero lockdep warnings.

 drivers/ptp/ptp_clock.c     |  5 ++++-
 drivers/ptp/ptp_vclock.c    |  7 -------
 include/linux/posix-clock.h | 31 +++++++++++++++++++++++++------
 kernel/time/posix-clock.c   |  8 ++++++--
 4 files changed, 35 insertions(+), 16 deletions(-)

diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 67f53ab4d..572f5a1bc 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -449,7 +449,10 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 	dev_set_name(&ptp->dev, "ptp%d", ptp->index);
 
 	/* Create a posix clock and link it to the device. */
-	err = posix_clock_register(&ptp->clock, &ptp->dev);
+	err = posix_clock_register_subclass(&ptp->clock, &ptp->dev,
+					    ptp->is_virtual_clock ?
+					    PTP_LOCK_VIRTUAL :
+					    PTP_LOCK_PHYSICAL);
 	if (err) {
 		if (ptp->pps_source)
 			pps_unregister_source(ptp->pps_source);
diff --git a/drivers/ptp/ptp_vclock.c b/drivers/ptp/ptp_vclock.c
index e9cf4da3e..3b6bd2dcd 100644
--- a/drivers/ptp/ptp_vclock.c
+++ b/drivers/ptp/ptp_vclock.c
@@ -192,11 +192,6 @@ static long ptp_vclock_refresh(struct ptp_clock_info *ptp)
 	return PTP_VCLOCK_REFRESH_INTERVAL;
 }
 
-static void ptp_vclock_set_subclass(struct ptp_clock *ptp)
-{
-	lockdep_set_subclass(&ptp->clock.rwsem, PTP_LOCK_VIRTUAL);
-}
-
 static const struct ptp_clock_info ptp_vclock_info = {
 	.owner		= THIS_MODULE,
 	.name		= "ptp virtual clock",
@@ -259,8 +254,6 @@ struct ptp_vclock *ptp_vclock_register(struct ptp_clock *pclock)
 		goto free_vclock;
 	}
 
-	ptp_vclock_set_subclass(vclock->clock);
-
 	/* The initial sample predates registration; refresh without more delay. */
 	ptp_schedule_worker(vclock->clock, 0);
 
diff --git a/include/linux/posix-clock.h b/include/linux/posix-clock.h
index a500d3160..5ea95ccb9 100644
--- a/include/linux/posix-clock.h
+++ b/include/linux/posix-clock.h
@@ -114,19 +114,38 @@ struct posix_clock_context {
 };
 
 /**
- * posix_clock_register() - register a new clock
- * @clk:   Pointer to the clock. Caller must provide 'ops' field
- * @dev:   Pointer to the initialized device. Caller must provide
- *         'release' field
+ * posix_clock_register_subclass() - register a new clock with a lockdep subclass
+ * @clk:      Pointer to the clock. Caller must provide 'ops' field
+ * @dev:      Pointer to the initialized device. Caller must provide
+ *            'release' field
+ * @subclass: Lockdep subclass for @clk->rwsem (0 for default)
  *
  * A clock driver calls this function to register itself with the
  * clock device subsystem. If 'clk' points to dynamically allocated
  * memory, then the caller must provide a 'release' function to free
  * that memory.
  *
- * Returns zero on success, non-zero otherwise.
+ * Return: 0 on success, negative error code otherwise.
+ */
+int posix_clock_register_subclass(struct posix_clock *clk, struct device *dev,
+				  unsigned int subclass);
+
+/**
+ * posix_clock_register() - register a new clock
+ * @clk:   Pointer to the clock. Caller must provide 'ops' field
+ * @dev:   Pointer to the initialized device. Caller must provide
+ *         'release' field
+ *
+ * Wrapper around posix_clock_register_subclass() using the default lockdep
+ * subclass.
+ *
+ * Return: 0 on success, negative error code otherwise.
  */
-int posix_clock_register(struct posix_clock *clk, struct device *dev);
+static inline int posix_clock_register(struct posix_clock *clk,
+				       struct device *dev)
+{
+	return posix_clock_register_subclass(clk, dev, 0);
+}
 
 /**
  * posix_clock_unregister() - unregister a clock
diff --git a/kernel/time/posix-clock.c b/kernel/time/posix-clock.c
index 0874a668d..474dd73aa 100644
--- a/kernel/time/posix-clock.c
+++ b/kernel/time/posix-clock.c
@@ -7,6 +7,7 @@
 #include <linux/device.h>
 #include <linux/export.h>
 #include <linux/file.h>
+#include <linux/lockdep.h>
 #include <linux/posix-clock.h>
 #include <linux/slab.h>
 #include <linux/syscalls.h>
@@ -157,11 +158,14 @@ static const struct file_operations posix_clock_file_operations = {
 	.release	= posix_clock_release,
 };
 
-int posix_clock_register(struct posix_clock *clk, struct device *dev)
+int posix_clock_register_subclass(struct posix_clock *clk, struct device *dev,
+				  unsigned int subclass)
 {
 	int err;
 
 	init_rwsem(&clk->rwsem);
+	if (subclass)
+		lockdep_set_subclass(&clk->rwsem, subclass);
 
 	cdev_init(&clk->cdev, &posix_clock_file_operations);
 	/* cdev_device_add() can expose the cdev before it returns. */
@@ -179,7 +183,7 @@ int posix_clock_register(struct posix_clock *clk, struct device *dev)
 
 	return 0;
 }
-EXPORT_SYMBOL_GPL(posix_clock_register);
+EXPORT_SYMBOL_GPL(posix_clock_register_subclass);
 
 void posix_clock_unregister(struct posix_clock *clk)
 {
-- 
2.53.0.windows.1

