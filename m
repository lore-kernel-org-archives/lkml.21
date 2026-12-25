Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197979;
	b=jLOIOlUhtMc/FRVEK4hdNxIqKKz3D0/r9DmYe/yKa/VCIdcXWEagE9bhHaj37JGbpufE
	 Y6dU1+WeOGzXEqnZXc0tGHihz/aZLbqz8PPjVx/mmhc3Tuw+HFLSJoGG0bh4mLkut8TU+
	 Z3Vc4Sv/jGra15CcTL6wqmszn7inDtS3j6z0oyC/J7oHiH+l8P5RSmAfrb0z8QgnYx4h6
	 yyw19okdOA9itmo8SGr9JZu5oY6g2y2JVYV0YqgJIrjqTXWBMRwlAyuwLo9pM1jrtnHpH
	 W//hKGbF0Fp4YkKk0luSTeZ/HKFTeib4Q0avKLRxzhlxj9isxVy9x5yz9lnweKKhpsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197979;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:CMS-TYPE:cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:
	 References;
	bh=nlvJMCg23lkGedsM+H9rCyII72/w//tDKqyRL/Y/fh0=;
	b=MXFpU0NMY+rq6Q1EWQcni9gV3b0xm5Brz9y+djZrUauvNCLQEM7dn6rph0ck3bkSGpD+
	 BCziMmk5k2jlikdLV9bjxQ62svMGeQ2uho3RCcUELodSiLZ01lh0T3oKoRGamgx0JGBOY
	 hVjFybMHAOXp9ozBqwezr034A4nGC7ynbK6MBuQ978bReECdd5Q+pb8o95qLwK55vw0gx
	 9hmnXmBHEY7jiwY/mSct9rj3jjELZ/eoWk/pnKVJItlaFSoJJmCStdOVVapmDM9mjQwFF
	 p1bpS5WtFbDFrDdyCTxRoQHm1TOtHaNdrOVTjV+ia5EdijBFWypRktnUWnhBqDi8DrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=YHqv7MBb;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5F0B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5F0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=YHqv7MBb
Received: from epcas1p1.samsung.com (unknown [182.195.41.45])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261225112609epoutp04f9f5eb924f30ea7d96ca6c6aeef39bb0~0e4a7GuNk2666426664epoutp04V
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:26:09 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261225112609epoutp04f9f5eb924f30ea7d96ca6c6aeef39bb0~0e4a7GuNk2666426664epoutp04V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798197969;
	bh=nlvJMCg23lkGedsM+H9rCyII72/w//tDKqyRL/Y/fh0=;
	h=From:To:Cc:Subject:Date:References:From;
	b=YHqv7MBbVBN0dDSZb4inV3/EdotRgp624GaEeNL3EbmfgtE9vA4LfGPgktLx/c7nZ
	 WYjqNI8G1MYxeU5cR8eRA8HeugSw4q6WEk2esPSNhpi9tDic98IhB/Hbyu8AsqVE2t
	 dQijeLvcbl/tohBUgpmgeo32DAtrPjh4Od1LfAtw=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas1p2.samsung.com (KnoxPortal) with ESMTPS id
	20261225112609epcas1p24796fdca6445ee92ffd06066cdfdfc89~0e4aakpI-1915819158epcas1p2y;
	Fri, 25 Dec 2026 11:26:09 +0000 (GMT)
Received: from epcas1p2.samsung.com (unknown [182.195.38.115]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jwk290R4nz6B9m4; Fri, 25 Dec
	2026 11:26:09 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas1p4.samsung.com (KnoxPortal) with ESMTPA id
	20261225112608epcas1p4df039744480a9d8bdc3b8f82d77240f0~0e4ZgJUpD2442124421epcas1p4f;
	Fri, 25 Dec 2026 11:26:08 +0000 (GMT)
Received: from sangmoon-ubuntu-400 (unknown [10.253.105.252]) by
	epsmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261225112608epsmtip2a03101e0ff571560e1eaafb8690cf899~0e4Zckpm71978019780epsmtip23;
	Fri, 25 Dec 2026 11:26:08 +0000 (GMT)
From: Sangmoon Kim <sangmoon.kim@samsung.com>
To: gregkh@linuxfoundation.org, rafael@kernel.org, dakr@kernel.org,
	johan@kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com, hk416.an@samsung.com,
	soohyung75.lee@samsung.com, sashiko-bot@kernel.org,
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, Sangmoon Kim <sangmoon.kim@samsung.com>
Subject: [PATCH v2] driver core: add device_shutdown tracepoints
Date: Fri, 25 Dec 2026 20:25:38 +0900
Message-ID: <20261225112601.1718045-1-sangmoon.kim@samsung.com>
X-Mailer: git-send-email 2.55.0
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
X-CMS-MailID: 20261225112608epcas1p4df039744480a9d8bdc3b8f82d77240f0
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 101P
cpgsPolicy: CPGSC10-712,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261225112608epcas1p4df039744480a9d8bdc3b8f82d77240f0
References: <CGME20261225112608epcas1p4df039744480a9d8bdc3b8f82d77240f0@epcas1p4.samsung.com>

Add device_shutdown_start/end tracepoints so that a hang during
device_shutdown() can be attributed to the device whose shutdown did
not complete: the last start event without a matching end event
identifies the device, its driver and its parent.

The shutdown phase currently has no ftrace coverage: pm_print_times
and the existing device_pm_callback_start/end events only cover the
suspend/resume callbacks. These events mirror device_pm_callback_start/end
and are consumed the same way: live tracing, or post-mortem analysis
of a persistent ring buffer (reserve_mem / trace_instance) after a
soft reset.

For example, attributing a shutdown hang from a persistent buffer
after a watchdog reset:

  device_shutdown_start: gpio-keys gpio-14, parent: 10500000.pinctrl
  device_shutdown_end:   gpio-keys gpio-14
  device_shutdown_start: foo-driver foo-dev, parent: 10600000.i2c

Here foo-dev has a start event but no matching end, so the shutdown
hung there.

Signed-off-by: Sangmoon Kim <sangmoon.kim@samsung.com>
---
Changes in v2:
- Move the tracepoints inside the device_lock(dev) critical section
  so that dev_driver_string() is evaluated under the same lock as the
  shutdown callback dispatch.
- Pass the parent pointer that device_shutdown() already pins with
  get_device() to device_shutdown_start, instead of re-reading
  dev->parent.

Review feedback: https://lore.kernel.org/all/sashiko-outbox-284173@kernel.org/
v1: https://lore.kernel.org/all/20261222105026.10340-1-sangmoon.kim@samsung.com/

 drivers/base/core.c          |  6 ++++++
 include/trace/events/power.h | 42 ++++++++++++++++++++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index cbe05197d..2cfbfd354 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -33,6 +33,8 @@
 #include <linux/swiotlb.h>
 #include <linux/sysfs.h>
 
+#include <trace/events/power.h>
+
 #include "base.h"
 #include "physical_location.h"
 #include "power/power.h"
@@ -4912,6 +4914,8 @@ void device_shutdown(void)
 			device_lock(parent);
 		device_lock(dev);
 
+		trace_device_shutdown_start(dev, parent);
+
 		/* Don't allow any more runtime suspends */
 		pm_runtime_get_noresume(dev);
 		pm_runtime_barrier(dev);
@@ -4931,6 +4935,8 @@ void device_shutdown(void)
 			dev->driver->shutdown(dev);
 		}
 
+		trace_device_shutdown_end(dev);
+
 		device_unlock(dev);
 		if (parent)
 			device_unlock(parent);
diff --git a/include/trace/events/power.h b/include/trace/events/power.h
index 4d17eb307..cc69a7367 100644
--- a/include/trace/events/power.h
+++ b/include/trace/events/power.h
@@ -264,6 +264,48 @@ TRACE_EVENT(device_pm_callback_end,
 );
 #endif
 
+TRACE_EVENT(device_shutdown_start,
+
+	TP_PROTO(struct device *dev, struct device *parent),
+
+	TP_ARGS(dev, parent),
+
+	TP_STRUCT__entry(
+		__string(device, dev_name(dev))
+		__string(driver, dev_driver_string(dev))
+		__string(parent, parent ? dev_name(parent) : "none")
+	),
+
+	TP_fast_assign(
+		__assign_str(device);
+		__assign_str(driver);
+		__assign_str(parent);
+	),
+
+	TP_printk("%s %s, parent: %s",
+		__get_str(driver), __get_str(device), __get_str(parent))
+);
+
+TRACE_EVENT(device_shutdown_end,
+
+	TP_PROTO(struct device *dev),
+
+	TP_ARGS(dev),
+
+	TP_STRUCT__entry(
+		__string(device, dev_name(dev))
+		__string(driver, dev_driver_string(dev))
+	),
+
+	TP_fast_assign(
+		__assign_str(device);
+		__assign_str(driver);
+	),
+
+	TP_printk("%s %s",
+		__get_str(driver), __get_str(device))
+);
+
 TRACE_EVENT(suspend_resume,
 
 	TP_PROTO(const char *action, int val, bool start),
-- 
2.55.0

