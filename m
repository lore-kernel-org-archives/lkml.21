Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412041;
	b=duseJwtru4WG2VJcSqJmRx1dd34byNGVP5SAipWciLU6jL0kfXaoIO/O2NI3kBgXdGjY
	 YLG7vzxHypsteo9/1uxmJyGmEUe5FVJ0lc/pozqSZbyPj3UTp6bU7zNeZL8pi5x6UTN3M
	 tilGUijwIvZVeE+j0Trz/fQP0dXpB6xhVa0e4499OwcX8jZDatYZ7oIWP2/Kje7naxRWR
	 UPv7PYyhjnNRpUYb9Kmx83ijK+5fyYbC+xTHSFAkCYSCpRRUjerRAVFPvfDyqBNeYMcSR
	 +WUNz38YarkG+bRfNXL8DQT92aZysURuAWMHYUldzeVyfiNT0O9ZPRU8lIDnPYn4Kdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412041;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=KMm3zHuTN0WX3UO5ZDZheVAMPsS0fEMl4RSTw3OWNms=;
	b=LWuqRr4UJUwaTAq4mpQazvjWXG9Qndm10OWbR3GIBUESG8X1Rk2FQEH5TrqyytAe9ve7
	 VF+SkRWabNbdjRQWguZJpo/KqSB4R+wmrFFOZg7hpCaBwM1we9SJsX/EIV5dL31OAlgnl
	 5EMF2arsJyE3yeXGDGGaiKw9rBbM2WfVIBWNyRgpS1omY8dt2ES/xv8gp7exGWltgehPT
	 NcrkrRb/0fIKMXGXeHhPnir393eaP0OgsRWUaoZc/y+i+ccSpfom0CppWDAgfZBhFHoK3
	 wE8FKTsBUc6Z8rd9qEnbIeY4AZ4nVji6HGrBgQnfAtB2lzdrHI208fBSX5bQIMPWuwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JMmCCqe1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WapMPO8X;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63901606A327;
	Wed, 16 Dec 2026 09:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63901606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JMmCCqe1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WapMPO8X
Date: Wed, 16 Dec 2026 09:07:19 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797412039;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KMm3zHuTN0WX3UO5ZDZheVAMPsS0fEMl4RSTw3OWNms=;
	b=JMmCCqe1qKoxHbxaAzWtVgx/7N6XsHtfYOn/k51WNzf+mEdPxx1dyAgN+CtKTgDu9xLkdy
	Q6zS51P/X4Hi1GNW3BuSmrXwSN7SUg4WX5/SZHnNonnl/KW/NZ/JbC5w0UQKNjfF4RNW5O
	ght+C5zQ7j103QiwsXGt9/8FwKQOJmPDKDch5httHav8li6ZCcv4G8UeTquhpm1PP2eRSq
	FCa71idWjdSVp7sGOtEKUGywgnwUtm5SDkJSSoPpiAZSQaf5PGXBli3JYe5HE8RwKRsIMu
	c7lNGk5HrVgfduktkHA6iPN2Mr3z6Nd5ClcVoQfxliNZ5YhR3AA1ztrTSln0FA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797412039;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KMm3zHuTN0WX3UO5ZDZheVAMPsS0fEMl4RSTw3OWNms=;
	b=WapMPO8XfFm+szf1gIDrtC6vynlWXNM1dtRkH6GNFEER7AoctZhvjsDanyMC0JcRi/DOVn
	2b9rL/aYClB0zwAg==
From: "tip-bot2 for Kerem KIRMACI" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: timers/core] posix-clock, ptp: Fix lockdep circular locking
 dependency in posix_clock_register()
Cc: syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com,
 Kerem KIRMACI <kerem300yt@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Prabhakar Reddy K <k.prabhakarr84@gmail.com>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213145847.1992-1-kerem300yt@gmail.com>
References: <20261213145847.1992-1-kerem300yt@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179741203948.3929465.6844360949293418514.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the timers/core branch of tip:

Commit-ID:     bd97f3b85fea74b184905bea1b8d8ea683fd691e
Gitweb:        https://git.kernel.org/tip/bd97f3b85fea74b184905bea1b8d8ea683f=
d691e
Author:        Kerem KIRMACI <kerem300yt@gmail.com>
AuthorDate:    Sun, 13 Dec 2026 17:58:47 +03:00
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Wed, 16 Dec 2026 09:59:41 +01:00

posix-clock, ptp: Fix lockdep circular locking dependency in posix_clock_regi=
ster()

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

Fixes: 2efe41234dbd ("ptp: prevent possible ABBA deadlock in ptp_clock_freeru=
n()")
Fixes: 8db547d3ecd3 ("posix-clock: Initialize cdev state before publishing")
Reported-by: syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com
Signed-off-by: Kerem KIRMACI <kerem300yt@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Tested-by: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
Link: https://patch.msgid.link/20261213145847.1992-1-kerem300yt@gmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D8814eb62f4237492f201
---
 drivers/ptp/ptp_clock.c     |  5 ++++-
 drivers/ptp/ptp_vclock.c    |  7 -------
 include/linux/posix-clock.h | 30 ++++++++++++++++++++++++------
 kernel/time/posix-clock.c   |  8 ++++++--
 4 files changed, 34 insertions(+), 16 deletions(-)

diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 47ffc77..8fdc124 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -449,7 +449,10 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_in=
fo *info,
 	dev_set_name(&ptp->dev, "ptp%d", ptp->index);
=20
 	/* Create a posix clock and link it to the device. */
-	err =3D posix_clock_register(&ptp->clock, &ptp->dev);
+	err =3D posix_clock_register_subclass(&ptp->clock, &ptp->dev,
+					    ptp->is_virtual_clock ?
+					    PTP_LOCK_VIRTUAL :
+					    PTP_LOCK_PHYSICAL);
 	if (err) {
 		if (ptp->pps_source)
 			pps_unregister_source(ptp->pps_source);
diff --git a/drivers/ptp/ptp_vclock.c b/drivers/ptp/ptp_vclock.c
index e9cf4da..3b6bd2d 100644
--- a/drivers/ptp/ptp_vclock.c
+++ b/drivers/ptp/ptp_vclock.c
@@ -192,11 +192,6 @@ static long ptp_vclock_refresh(struct ptp_clock_info *pt=
p)
 	return PTP_VCLOCK_REFRESH_INTERVAL;
 }
=20
-static void ptp_vclock_set_subclass(struct ptp_clock *ptp)
-{
-	lockdep_set_subclass(&ptp->clock.rwsem, PTP_LOCK_VIRTUAL);
-}
-
 static const struct ptp_clock_info ptp_vclock_info =3D {
 	.owner		=3D THIS_MODULE,
 	.name		=3D "ptp virtual clock",
@@ -259,8 +254,6 @@ struct ptp_vclock *ptp_vclock_register(struct ptp_clock *=
pclock)
 		goto free_vclock;
 	}
=20
-	ptp_vclock_set_subclass(vclock->clock);
-
 	/* The initial sample predates registration; refresh without more delay. */
 	ptp_schedule_worker(vclock->clock, 0);
=20
diff --git a/include/linux/posix-clock.h b/include/linux/posix-clock.h
index a500d31..2c9cec4 100644
--- a/include/linux/posix-clock.h
+++ b/include/linux/posix-clock.h
@@ -114,19 +114,37 @@ struct posix_clock_context {
 };
=20
 /**
- * posix_clock_register() - register a new clock
- * @clk:   Pointer to the clock. Caller must provide 'ops' field
- * @dev:   Pointer to the initialized device. Caller must provide
- *         'release' field
+ * posix_clock_register_subclass() - register a new clock with a lockdep sub=
class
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
+int posix_clock_register_subclass(struct posix_clock *clk, struct device *de=
v,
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
+static inline int posix_clock_register(struct posix_clock *clk, struct devic=
e *dev)
+{
+	return posix_clock_register_subclass(clk, dev, 0);
+}
=20
 /**
  * posix_clock_unregister() - unregister a clock
diff --git a/kernel/time/posix-clock.c b/kernel/time/posix-clock.c
index 0874a66..474dd73 100644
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
@@ -157,11 +158,14 @@ static const struct file_operations posix_clock_file_op=
erations =3D {
 	.release	=3D posix_clock_release,
 };
=20
-int posix_clock_register(struct posix_clock *clk, struct device *dev)
+int posix_clock_register_subclass(struct posix_clock *clk, struct device *de=
v,
+				  unsigned int subclass)
 {
 	int err;
=20
 	init_rwsem(&clk->rwsem);
+	if (subclass)
+		lockdep_set_subclass(&clk->rwsem, subclass);
=20
 	cdev_init(&clk->cdev, &posix_clock_file_operations);
 	/* cdev_device_add() can expose the cdev before it returns. */
@@ -179,7 +183,7 @@ int posix_clock_register(struct posix_clock *clk, struct =
device *dev)
=20
 	return 0;
 }
-EXPORT_SYMBOL_GPL(posix_clock_register);
+EXPORT_SYMBOL_GPL(posix_clock_register_subclass);
=20
 void posix_clock_unregister(struct posix_clock *clk)
 {
