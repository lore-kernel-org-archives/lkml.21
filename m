Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.101.248.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857789;
	b=ybfqdcobX/zhPTK+eaMbVCPFO/IqumP4r179fYEB1mpZ+6cZbm1N/3lnpkUnTsqQGwZJ
	 upNKzo9UvipDb0BH7WwV69SLykobMS1ldyro9pTLVIc6E7zLoPI1up+qHDmKRmTNJhmfI
	 K2fHoh1oH4+3UpcCltJu5yVQXxUT9MKGTPlt56jwi4kgCwAiTXefsGJARjfLgpa+NMSat
	 2K8xJDngkg63jUfBS2JBN2PQv/7VEumIh34MkaAGU9poujvezoeS5MsdplpRH6Ua0O47D
	 zSK9T0Qi/vnVwpQzaBMeVyffURBvehe5VLgChczIkAe+LltC9YnMHIoGzJeB9Ajt/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857789;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MmlYTtHnY9wlI52kdZauSCEd0k871bgpw9gdu+LGyyo=;
	b=nlE44DCBsTvuZztm1XTTMdxiWYC1AUV6dndLaakl8Aicv/qb1WlUmqCUh9AoRnHiiDQP
	 ZMzePvdUz2MJcDf6D5kU6QGBkXiK81rRtbk45lW7SPiz4004aRYPgzIveB0KUzWNLMuhU
	 kB1vMnd+Kxj/QCCerGThdcAObQvhAs5ngVZK10WYzG1AKxqw1v+Ekntee6JzdwnrNSrhq
	 GRQFOe8o55+OqEW3+OtwkoJJrCisJjkI8ePMdynKimldC07a+TiWPm2AMFjkZidbvRPpJ
	 pzFpmux/CcfhdG/9oMZ8NrKx/LVJBfbeGeLpHL5E6gvvs82xjwdsYryqGGa3vnPu74Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jX+xpUEw;
	arc=none smtp.remote-ip=46.101.248.176
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net (zg8tndyumtaxlji0oc4xnzya.icoremail.net [46.101.248.176])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DB81D606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB81D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=jX+xpUEw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=MmlYTtHnY9wlI52kdZauS
	CEd0k871bgpw9gdu+LGyyo=; b=jX+xpUEwSLEqGqJBkaIsXBT2PHk7I8OQ9oOWQ
	4DxCwTuN90w6ZJJIpizZm5k/0MOyXtLRjqAwyjDSVIDqitXiog7ecqRlsXccj1Wd
	VIZLJubelV6rxLjE6N7i1/Aw+IwboHa0c1tW/SRGMy+TNxmGZbRK4dT3RDSb4AeJ
	oHUqZ4=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgAnHBf3ISlrPDyLAA--.51963S2;
	Mon, 21 Dec 2026 20:56:23 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wAHtFnxISlrhXMxAQ--.46896S2;
	Mon, 21 Dec 2026 20:56:18 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>
Cc: Ira Weiny <iweiny@kernel.org>, nvdimm@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: [PATCH v2] nvdimm/bus: never run nd_async_device_unregister() inline
Date: Mon, 21 Dec 2026 20:56:11 +0800
Message-ID: <179785777145.243232.2582849879419517359@whu.edu.cn>
In-Reply-To: <179782980660.186134.17638367655845171366@whu.edu.cn>
References: <179782980660.186134.17638367655845171366@whu.edu.cn>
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
X-CM-TRANSID:Bw4BCgAnHBf3ISlrPDyLAA--.51963S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3XFy5GF1rCFyUAF43tr43ZFb_yoW7Wr17pF
	45Ja45KrW8Xr4DWa1rua1DZFyfKw18GF13Z34Ig3s093s8JFyvq3yvvFy2yFZ5u3y7CF40
	vrW5Jrs3CFWUAr7anT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUB2b7Iv0xC_Kw4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6x
	kF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUfGNtDUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAQUICGsn9OU23wAAsw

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

Queue ND_ASYNC unregistration onto a dedicated WQ_UNBOUND workqueue
using GFP_KERNEL | __GFP_NOFAIL so unregistration never falls back to
inline execution, flush that workqueue in nd_synchronize(), and destroy
it in nvdimm_bus_exit() after driver_unregister() and before
class_unregister() and bus_unregister().

Fixes: 4d88a97aa9e8 ("libnvdimm, nvdimm: dimm driver and base libnvdimm device-driver infrastructure")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

Thank you for the feedback on v1.  Here is v2 addressing the review
comments.  Please let me know if you have any further suggestions.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

Changes in v2:
- Destroy nd_async_wq in nvdimm_bus_exit() after
  driver_unregister(&nd_bus_driver.drv) and before class_unregister() and
  bus_unregister(), preventing work items queued by a racing sysfs store
  from running after the bus and class are torn down.
- Drop WQ_MEM_RECLAIM from alloc_workqueue("nd_async", WQ_UNBOUND, 0),
  since GFP_KERNEL | __GFP_NOFAIL allocation does not provide memory
  reclaim forward-progress guarantees.
 drivers/nvdimm/bus.c | 35 +++++++++++++++++++++++++++++------
 1 file changed, 29 insertions(+), 6 deletions(-)

diff --git a/drivers/nvdimm/bus.c b/drivers/nvdimm/bus.c
index 45b7d756e39a..fca359bea10d 100644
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
@@ -1286,9 +1302,13 @@ int __init nvdimm_bus_init(void)
 {
 	int rc;
 
+	nd_async_wq = alloc_workqueue("nd_async", WQ_UNBOUND, 0);
+	if (!nd_async_wq)
+		return -ENOMEM;
+
 	rc = bus_register(&nvdimm_bus_type);
 	if (rc)
-		return rc;
+		goto err_bus;
 
 	rc = register_chrdev(0, "ndctl", &nvdimm_bus_fops);
 	if (rc < 0)
@@ -1318,6 +1338,8 @@ int __init nvdimm_bus_init(void)
 	unregister_chrdev(nvdimm_bus_major, "ndctl");
  err_bus_chrdev:
 	bus_unregister(&nvdimm_bus_type);
+ err_bus:
+	destroy_workqueue(nd_async_wq);
 
 	return rc;
 }
@@ -1325,6 +1347,7 @@ int __init nvdimm_bus_init(void)
 void nvdimm_bus_exit(void)
 {
 	driver_unregister(&nd_bus_driver.drv);
+	destroy_workqueue(nd_async_wq);
 	class_unregister(&nd_class);
 	unregister_chrdev(nvdimm_bus_major, "ndctl");
 	unregister_chrdev(nvdimm_major, "dimmctl");

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

