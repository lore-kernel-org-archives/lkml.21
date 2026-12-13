Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179594;
	b=lawe38NHbnCD2i8H2iqfDd0awCjwJvuX04dsqtH/GDqpcdOADVlRjyi+0ugjQdDE03vK
	 7NmzkpGcgedivhexiG9tmfM1IYHy4bAyAq2GStev/7dUfwMmlF48FbdJi0fqy7hwi5jxZ
	 JalBlFz4kr6JnkGdk8O+CXwzrGAAjUL4KK7/+K7DmqOxoiilH99i28A6HTNcvgH5nbhha
	 2yJ/Y/UjGOLl33SPuhRlRrPFz3lJh/r3Ld1g7W4RiXB96fiH6zKuqCcLQRAIyol0fcAx/
	 YEHF8hgi9byPD28n1TUzAhAQzl23WAyNDIeqiN6Adw+RDyat0XeTdZbkVChddb39Tbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PIfivTO66YXneySg246Ahes4IFaYsRIjpZLPVUg4BLo=;
	b=ILReK2O1Si3l8vfbHATMJppU8MeduzPBnLDyMbEOySXWy5u1eq9ID+YegDlh+LxbkDji
	 AMAwrwEXsjM7wgFSb6EBCKT3P5kcXvrnhSr5CHt+EInkeQWnRO6gF15FOmLe/os4V0V0h
	 IKnN+aSMToalJkqLJ72wPo9v4dzxNIUbIUtEzipKVmS9JWFv1NM6RlMWzOJJ30znVwoLs
	 XlXzaNeMHvlWo+7eJsBxAgIBAqf+pXKPq3WIMV9ypXhfGKTv4vbyr3L1OEA836JeIpu/R
	 wwuyHey+sz/hOy7Tky3Com4Pro6ilDRjdDb7sR1Mj+IlPjqW9fGfTShBdzYqmQiw5KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oce2Jbvs;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDDB606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:33:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EDDB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oce2Jbvs
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso5253808c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 08:33:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797179593; x=1797784393; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PIfivTO66YXneySg246Ahes4IFaYsRIjpZLPVUg4BLo=;
        b=oce2JbvsB1SFkaLU3RwWg+Z6eEYQCuekO9zC4SsDTTUC2XrC0vDEnEBQIPV0X3PZMs
         slejYl8mT8XDBtPXmgL9q6Gpzb8l1/kcDM5vyRzt9Au/rlz5w2BQOQes2M9fP7Jv8lKi
         mXQSbGlWPqaedRQ7fCuus+V361eK2FzwcF8vJJskLzh8fXTIwJf2UrO4jen0+R/VVXhL
         wQYzrRrM8CIB+rL7nEN3oqMqZiscxS9ULRsESAM/fN+6rWPiLjJCkQIym+d8XIWhp+r9
         sERkIrOZPvyxdjqaImvYVfjDRVHpPDWJ77/yQyTGTpg8tZyO4bHj23hqdDkJF+7VkGhn
         fycw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797179593; x=1797784393;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIfivTO66YXneySg246Ahes4IFaYsRIjpZLPVUg4BLo=;
        b=dueFElevwfbs6qquYAxrflUoi4hzHHbeRgpr/vikWI3dpY81p7GhQA5veNMeB3sgdI
         DIga1XRJi1SslblKVkVvH7JOU+ccyQ+ukbqvAKP4ahosvUzOuGZCeF8NoXkoUm0yMKmj
         elzP7yhRhAJVl+X65qu6f7lhQF+EYGrl1Gmme0cnEczgyCe54GOMGznIRKkmHmiHs8EI
         xaGU0ZeYWGRMejiUXyutGp3l1uUzDLsEK9aWYi69FYiR3EleqwES98n1VpAfeM/vmqAY
         sLm8tT/HXlG3RctFmMqmKO+dxXNr08Ph+g9EdbyX1B25WApVMzkq9/vBKfzxGZb4J8Mb
         6KcA==
X-Forwarded-Encrypted: i=1; AL+hErFFJw/Qr559uBO9yE3bRyOtmag1DwhyoUjFnLeaBjXwww+gHHdtsR1S5lrWluQppwVYKmmP/2Lz6/Vm9EA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4vAXzYzlp6S9mEHK70a3vbJeKHD/9barcq5kuwgD/l3KXc6kz
	Vnwml1DJrM7c1tLxt8xN2ZGOVa7FtcdZ1mJp6XulYkb/mNL+ZJrtVxY4
X-Gm-Gg: AZFdTZfdxe+/d740xJ+IgHDIF2kF1iHeG94Y29Z7iysCWEH1rlUwbw5DsagqFrUIKVT
	dpeL2VzpLy8/+ZMkq6b5WZ7Zw7a3MByCTWh6Lc+y0ScZTbcU3DdXrUCZpvnh1CeogcWB1YyEqfG
	bs9EFg19Szxd91IaAqDLWlGbg736FL+PKrp6tg89oVQlgsPax7PTfBaw4bSLhSN087Xec9vKjTa
	fLB7PyJLlFgf4AOYt4yOe1a+7qsewtSi4KykLgjKHQazwjYkzlz+pg6eJteIWwV4wQhN5xHCjyl
	80Jm89+9SmUF0TxrYG/cG51boApgg0FqOWBwKfvoPasNWfq3hh0BIF8Lr5FDl8PSdWHSUaPjSi1
	43K0smGLa8hgGjwlQ1XG3Fx6xd61r8iouxJTR4D6W77CPGD9S1zvQJXFA8vga6PEKx6VyFytOpk
	vSSQpTI9avAuGW6ZT4X2CU+rMF07S+1aSN4Kt5xJcS86m4p5lAJuqGOaqzXgHGs95n4yMkK685i
	kR0R3HiUDNd6djvm2QygleoCeISuaz9kpnO0rmrm1DkD+DGEv4gDgAiLemBea7KaXQzqTzxAEEt
	RWQuaIHfi9oMmcDw8fyG92kJYun/XlU=
X-Received: by 2002:a05:7300:6c9e:b0:387:51d9:4b39 with SMTP id 5a478bee46e88-389f61e2473mr6594668eec.3.1797179593033;
        Sun, 13 Dec 2026 08:33:13 -0800 (PST)
Received: from fedora ([2401:4900:659b:e44b:cc02:cedf:95fe:c64])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d763csm25195392eec.16.2026.12.13.08.33.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 08:33:12 -0800 (PST)
From: Prabhakar Reddy K <k.prabhakarr84@gmail.com>
X-Google-Original-From: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
To: tglx@kernel.org,
	anna-maria@linutronix.de,
	frederic@kernel.org,
	richardcochran@gmail.com,
	yangbo.lu@nxp.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Prabhakar Reddy K <K.Prabhakarr84@gmail.com>,
	syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com
Subject: [PATCH] posix-clock, ptp: Split posix_clock_init() to set vclock subclass early
Date: Sun, 13 Dec 2026 22:02:26 +0530
Message-ID: <20261213163226.460433-1-K.Prabhakarr84@gmail.com>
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

Commit 8db547d3ecd3 ("posix-clock: Initialize cdev state before
publishing") added a down_write(&clk->rwsem) error path to
posix_clock_register() when cdev_device_add() fails.

For PTP virtual clocks, n_vclocks_store() holds &ptp->n_vclocks_mux while
calling ptp_vclock_register() -> ptp_clock_register() ->
posix_clock_register().
Because ptp_vclock_register() only calls lockdep_set_subclass() to assign
PTP_LOCK_VIRTUAL after ptp_clock_register() returns, the virtual clock's
&clk->rwsem still has the default (physical) lockdep class during
cdev_device_add() and its failure path. This triggers a lockdep circular
locking dependency splat against clock_settime()/clock_adjtime() on the
physical clock, which takes &clk->rwsem before &ptp->n_vclocks_mux.

Split initialization into posix_clock_init() so ptp_clock_register() can
assign PTP_LOCK_VIRTUAL to &ptp->clock.rwsem before posix_clock_register()
publishes the character device via cdev_device_add(). This fixes both the
cdev_device_add() error path and the window where userspace could open the
virtual clock before its subclass was set.

Fixes: 8db547d3ecd3 ("posix-clock: Initialize cdev state before publishing")
Reported-by: syzbot+8814eb62f4237492f201@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8814eb62f4237492f201
Signed-off-by: Prabhakar Reddy K <K.Prabhakarr84@gmail.com>
---
 drivers/ptp/ptp_clock.c     |  4 ++++
 drivers/ptp/ptp_vclock.c    |  5 -----
 include/linux/posix-clock.h | 10 ++++++++++
 kernel/time/posix-clock.c   | 11 ++++++++---
 4 files changed, 22 insertions(+), 8 deletions(-)

diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 67f53ab4d..e75796662 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -19,6 +19,7 @@
 #include <linux/debugfs.h>
 #include <linux/xarray.h>
 #include <uapi/linux/sched/types.h>
+#include <linux/lockdep.h>
 
 #include "ptp_private.h"
 
@@ -449,6 +450,9 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 	dev_set_name(&ptp->dev, "ptp%d", ptp->index);
 
 	/* Create a posix clock and link it to the device. */
+	posix_clock_init(&ptp->clock);
+	if (ptp->is_virtual_clock)
+		lockdep_set_subclass(&ptp->clock.rwsem, PTP_LOCK_VIRTUAL);
 	err = posix_clock_register(&ptp->clock, &ptp->dev);
 	if (err) {
 		if (ptp->pps_source)
diff --git a/drivers/ptp/ptp_vclock.c b/drivers/ptp/ptp_vclock.c
index e9cf4da3e..5cb7ccea6 100644
--- a/drivers/ptp/ptp_vclock.c
+++ b/drivers/ptp/ptp_vclock.c
@@ -192,10 +192,6 @@ static long ptp_vclock_refresh(struct ptp_clock_info *ptp)
 	return PTP_VCLOCK_REFRESH_INTERVAL;
 }
 
-static void ptp_vclock_set_subclass(struct ptp_clock *ptp)
-{
-	lockdep_set_subclass(&ptp->clock.rwsem, PTP_LOCK_VIRTUAL);
-}
 
 static const struct ptp_clock_info ptp_vclock_info = {
 	.owner		= THIS_MODULE,
@@ -259,7 +255,6 @@ struct ptp_vclock *ptp_vclock_register(struct ptp_clock *pclock)
 		goto free_vclock;
 	}
 
-	ptp_vclock_set_subclass(vclock->clock);
 
 	/* The initial sample predates registration; refresh without more delay. */
 	ptp_schedule_worker(vclock->clock, 0);
diff --git a/include/linux/posix-clock.h b/include/linux/posix-clock.h
index a500d3160..d5cae81cd 100644
--- a/include/linux/posix-clock.h
+++ b/include/linux/posix-clock.h
@@ -113,6 +113,16 @@ struct posix_clock_context {
 	void *private_clkdata;
 };
 
+/**
+ * posix_clock_init() - initialize a posix_clock structure
+ * @clk:   Pointer to the clock to initialize
+ *
+ * Initializes the internal state of @clk prior to registration. Callers may
+ * adjust lockdep annotations on @clk->rwsem after this call and before
+ * calling posix_clock_register().
+ */
+void posix_clock_init(struct posix_clock *clk);
+
 /**
  * posix_clock_register() - register a new clock
  * @clk:   Pointer to the clock. Caller must provide 'ops' field
diff --git a/kernel/time/posix-clock.c b/kernel/time/posix-clock.c
index 0874a668d..8ef233de7 100644
--- a/kernel/time/posix-clock.c
+++ b/kernel/time/posix-clock.c
@@ -157,13 +157,18 @@ static const struct file_operations posix_clock_file_operations = {
 	.release	= posix_clock_release,
 };
 
+void posix_clock_init(struct posix_clock *clk)
+{
+	init_rwsem(&clk->rwsem);
+	cdev_init(&clk->cdev, &posix_clock_file_operations);
+	clk->zombie = false;
+}
+EXPORT_SYMBOL_GPL(posix_clock_init);
+
 int posix_clock_register(struct posix_clock *clk, struct device *dev)
 {
 	int err;
 
-	init_rwsem(&clk->rwsem);
-
-	cdev_init(&clk->cdev, &posix_clock_file_operations);
 	/* cdev_device_add() can expose the cdev before it returns. */
 	clk->cdev.owner = clk->ops.owner;
 	clk->dev = dev;
-- 
2.56.1

