Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.161.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829826;
	b=zNnGfWGgXlfNx4RUNyeSZlr1JPDljXR9J9hwZSOhvcJ92QgKs6y0O6WJcAnMvhrVuoyS
	 VDGqNWYEQr1lWohQMXsN/RDbeMFS5b7s/gCbiM1ae6PMphWX7IyavqUTHXCRhZa35xifY
	 BC84xyxPCyqe5JD+s+MZs5veAln0kPvFaYdIoakojamGh6YD4u0EhaWkvV9KVwdcneXKI
	 WGc9vcsazeZBONfkjwTpOyGaYhC3ZUuG9tfAPpu31eS+pmcqBcTl27Cg81Mc9Sk4RFcUL
	 n8KrvmNCP7RU3S0kne77p6rwToHg+K0Keyxq/8q9+gZh/Dbvef44Wrmdi2ZlPQHDJtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829826;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=gvY8YJHrOGA/6nz1HeVSoNzPJjT5cmwxul4GwqVQ7Rs=;
	b=YR+Yw87L8fkPeTyCkVraHc6hJhnk4xDRIQjrI5nXPPqj6m7Qjsm/QJK9h3kpCMS3umsh
	 yWx8IHZgd0bladiNADKnToIK2GNzG8Sz0ztWnbFHHy9Ry7foeNdSskTeoTFVWM+HDhDvO
	 cxhRSysMZ/uEuR+kjD77xknV8jLKWFHYTvEPeBWlpEYUsxPlP/mdli9HHg8aAAT2SgKia
	 EwJloWSRubp2VwzCZ8/CmIixrF6MHtCghrjyIcwp6uerOuyQn8ISQmTRmdlFUa/5AWnJV
	 4qMXZFB57wTIl/pcC56VEELw4IKZ4NsPHcEv6JjAQ1bEQb/LyhowdyUbqL3rTuH4CKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=YgAuPTnX;
	arc=none smtp.remote-ip=162.243.161.220
Received: from zg8tmtyylji0my4xnjeumjiw.icoremail.net (zg8tmtyylji0my4xnjeumjiw.icoremail.net [162.243.161.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20816606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20816606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=YgAuPTnX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=gvY8YJHrOGA/6nz1HeVSoNzPJjT5cmwxul4GwqVQ7Rs=;
	b=YgAuPTnX3Fc3L2QBkWtFQF43rTbe9WSAdzfqsPP6BnweoA5wBWKvBM1WGNrCvz
	DoSHknVym5O7xKILZzqxu/Di7rgQpWSxfTAMYYnPPD9TnFMgivtYDkZsHjWzshc1
	ljdAs1ewI+KTJYvJ4MKlP4TiI50l6S3uHAqkpPB0WlfIo=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAXDRi9tChr_baKAA--.35138S2;
	Mon, 21 Dec 2026 13:10:21 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wC3ct25tChrL9MaAQ--.51439S3;
	Mon, 21 Dec 2026 13:10:20 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>, nvdimm@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [PATCH] nvdimm/bus: never run nd_async_device_unregister() inline
Date: Mon, 21 Dec 2026 13:10:06 +0800
Message-ID: <179782980660.186134.17638367655845171366@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgAXDRi9tChr_baKAA--.35138S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWr43trW7uF18KrWkGr1xXwb_yoWrtw4fpF
	s8Ja45KrW8WFsrWa1rua1qvFyfGw18GF13Z34Ig342k3s8tFyvq3ykXFyjyFWku3y7Ca10
	vrZ8Jrs3CFWUAr7anT9S1TB71UUUUj7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	126r1DM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_JFI_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUTfHjUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgYICGsn9bQbrgAAs8

nd_device_unregister(dev, ND_ASYNC) is called from sysfs store paths
(such as size_store() and nd_namespace_store()) while holding both
device_lock(dev) and nvdimm_bus->reconfig_mutex via nvdimm_bus_lock().
It currently queues nd_async_device_unregister() via
async_schedule_domain(), which allocates an async_entry with GFP_ATOMIC
and falls back to running the callback synchronously inline when
allocation fails or pending async work exceeds MAX_WORK.

If async_schedule_domain() falls back to synchronous execution,
nd_async_device_unregister() calls nvdimm_bus_lock(dev) while
reconfig_mutex is already held, triggering an immediate recursive
self-deadlock (reproduced in QEMU with GFP_ATOMIC slab failure injection
and lockdep enabled).

Queue ND_ASYNC unregistration onto a dedicated WQ_MEM_RECLAIM workqueue
using GFP_KERNEL | __GFP_NOFAIL so unregistration never falls back to
inline execution, and flush that workqueue in nd_synchronize().

Fixes: 4d88a97aa9e8 ("libnvdimm, nvdimm: dimm driver and base libnvdimm device-driver infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 drivers/nvdimm/bus.c | 36 ++++++++++++++++++++++++++++++------
 1 file changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
index 45b7d756e39a..044af67e27eb 100644
--- a/drivers/nvdimm/bus.c
+++ b/drivers/nvdimm/bus.c
@@ -11,6 +11,7 @@
 #include <linux/blkdev.h>
 #include <linux/fcntl.h>
 #include <linux/async.h>
+#include <linux/workqueue.h>
 #include <linux/ndctl.h>
 #include <linux/sched.h>
 #include <linux/cpu.h>
@@ -476,10 +477,17 @@ static int nvdimm_bus_match(struct device *dev, const struct device_driver *drv)
 }
 
 static ASYNC_DOMAIN_EXCLUSIVE(nd_async_domain);
+static struct workqueue_struct *nd_async_wq;
+
+struct nd_async_work {
+	struct work_struct work;
+	struct device *dev;
+};
 
 void nd_synchronize(void)
 {
 	async_synchronize_full_domain(&nd_async_domain);
+	flush_workqueue(nd_async_wq);
 }
 EXPORT_SYMBOL_GPL(nd_synchronize);
 
@@ -497,9 +505,12 @@ static void nd_async_device_register(void *d, async_cookie_t cookie)
 		put_device(parent);
 }
 
-static void nd_async_device_unregister(void *d, async_cookie_t cookie)
+static void nd_async_device_unregister(struct work_struct *work)
 {
-	struct device *dev = d;
+	struct nd_async_work *aw = container_of(work, struct nd_async_work, work);
+	struct device *dev = aw->dev;
+
+	kfree(aw);
 
 	/* flush bus operations before delete */
 	nvdimm_bus_lock(dev);
@@ -555,7 +566,9 @@ void nd_device_unregister(struct device *dev, enum nd_async_mode mode)
 	bool killed;
 
 	switch (mode) {
-	case ND_ASYNC:
+	case ND_ASYNC: {
+		struct nd_async_work *aw;
+
 		/*
 		 * In the async case this is being triggered with the
 		 * device lock held and the unregistration work needs to
@@ -565,10 +578,13 @@ void nd_device_unregister(struct device *dev, enum nd_async_mode mode)
 		if (!kill_device(dev))
 			return;
 
+		aw = kmalloc_obj(*aw, GFP_KERNEL | __GFP_NOFAIL);
+		aw->dev = dev;
+		INIT_WORK(&aw->work, nd_async_device_unregister);
 		get_device(dev);
-		async_schedule_domain(nd_async_device_unregister, dev,
-				&nd_async_domain);
+		queue_work(nd_async_wq, &aw->work);
 		break;
+	}
 	case ND_SYNC:
 		/*
 		 * In the sync case the device is being unregistered due
@@ -1286,9 +1302,14 @@ int __init nvdimm_bus_init(void)
 {
 	int rc;
 
+	nd_async_wq = alloc_workqueue("nd_async", WQ_UNBOUND | WQ_MEM_RECLAIM,
+				      0);
+	if (!nd_async_wq)
+		return -ENOMEM;
+
 	rc = bus_register(&nvdimm_bus_type);
 	if (rc)
-		return rc;
+		goto err_bus;
 
 	rc = register_chrdev(0, "ndctl", &nvdimm_bus_fops);
 	if (rc < 0)
@@ -1318,6 +1339,8 @@ int __init nvdimm_bus_init(void)
 	unregister_chrdev(nvdimm_bus_major, "ndctl");
  err_bus_chrdev:
 	bus_unregister(&nvdimm_bus_type);
+ err_bus:
+	destroy_workqueue(nd_async_wq);
 
 	return rc;
 }
@@ -1329,5 +1352,6 @@ void nvdimm_bus_exit(void)
 	unregister_chrdev(nvdimm_bus_major, "ndctl");
 	unregister_chrdev(nvdimm_major, "dimmctl");
 	bus_unregister(&nvdimm_bus_type);
+	destroy_workqueue(nd_async_wq);
 	ida_destroy(&nd_ida);
 }

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

