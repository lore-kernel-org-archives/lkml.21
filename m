Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316616;
	b=n8kRTL2SXTxtkqvFmG4G9+/XbhFzGqbBBkvoQ6wTp/hHqxeGr1FeiPb4PnVxp9CkGy4a
	 yT7/QoNrgdv3uzmyHpSmDieghCbuvkwO8PLN/aDsxSeBvDcXJHcgNT66ZNXaScQRxc3UF
	 9EWCYNNIZVrm71PXi5LdtQTRKcl4ilbRBkmqwR7mm8v18T8DmijUedpkSLW6WNkx54G3/
	 s13CFx+mskLgad85ZYPCwmSSLGrvv4rVrBhGHksyG0bu5ecKUSuGdTFRxq6T0dBNKvn91
	 pa2pWvE0NtKCcs3f+j62KbUPB3CWqXu0+owm1JE1vQFmSKx4RmUdRTMNoOZDeE9zaAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316616;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=2/QS1PFugznRIEweewXD5QLekKwKOZUHGbZv9l8en30=;
	b=PLbelgp/VmVcD+GjBd0uccev+TXMgM8SE6FONow+0SmdtCojKyyMW8jU6psKG0c6Sv5C
	 4JvkeHLl7rTCO3Ec+9f70TAW8MG6Q5JbXBropPEZRBhjEVkzxdQpmx8yyPrrhsuU5Mh1r
	 PGKAZgKlLdEweuS1yDKiqb5agMcoqnvYm9Pw4xVjhfzepk3DLIKmySJF1XS+vzD2aen7i
	 fTVEhMNWKbNcfUVdK7YJ/8+CHiPze6lu3oBkRfwftEBqRuxxlghNPh2kqmrZ0l+4ktAIT
	 c8orQd0tWQxINXmMVjx/4wnHWxb+x2kxVF/Tx7jM1cbklPK872g5CHNpnek05bmUk3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IruXhPbH;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F8D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IruXhPbH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797316615; x=1828852615;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=2/QS1PFugznRIEweewXD5QLekKwKOZUHGbZv9l8en30=;
  b=IruXhPbH5d0aIZ1jjCOU1eHxcL9Z+vCLlgHh1f9iw7WlLcflFCgvjTAO
   /uIS8X4M2UZsdG8f4/8CdNqs3xdGP3smutRr6wWl36zA1XRE8Up5D8N4r
   FcN07BIzuWOlZ1kK09Nc4W2JkoF00mZKvyOKeJiPlCAuEfQhzprFq1vzO
   IQEfaHGGOd5oV30sSB/aYO61u/y1TRfiZxUX53BWqDwIU+scMh3BP0CEY
   xZqtIWpdh7dWuuvNiJTJTm8q5lSQD4d+21sE87RebFiHhpggrqBuiautm
   OP/OY7wrJSmQfc2PqBKJJ334CPWdAJN6DZ/X6JU9mgVPvNrcAVbeRevsZ
   A==;
X-CSE-ConnectionGUID: pYw8ykWIQjycfNLuMQ3gOQ==
X-CSE-MsgGUID: Oqq1UjnfShCVx03W8O47QQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6307246"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6307246"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 22:36:55 -0800
X-CSE-ConnectionGUID: AeJEvWWiQ0aLPrP88IFa2g==
X-CSE-MsgGUID: pxUiOqWYTjm/EhX0qTKP3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="8402002"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 22:36:52 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Tue, 15 Dec 2026 08:36:39 +0200
Subject: [PATCH] issei: Don't take client_lock in the wait conditions
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-issei_no_lock-v1-1-e78b5cf98e02@intel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3czi4tTM+Lz8+Jz85GzdJCPLtFRTIwsTU2MzJaCegqLUtMwKsHn
 RsbW1ANiViAtfAAAA
X-Change-ID: 20261214-issei_no_lock-b29fe5284536
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Vitaly Lubart <lubvital@gmail.com>
Cc: linux-kernel@vger.kernel.org, Baoli Zhang <baoli.zhang@linux.intel.com>, 
 Alexander Usyskin <alexander.usyskin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797316612; l=6827;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=6EeV4esNBWYdGG1SWNx6CpgdDjvjY5vQZQMZXcB5MmU=;
 b=uJyy3WsfEWEcDB1yxvLmRsNRHVml+GMXiohDc1uvD6ywzjSHQtDJQtnElO3Ndfz8Lz6oKXDvA
 gpanCC7Y9S8CLFE4L7T7TNgwCrhGI9x5GR3WhPxmxx6oN2clk5MbekY
X-Developer-Key: i=alexander.usyskin@intel.com; a=ed25519;
 pk=X+qoF/nFCdDOV04IForWSxnkyoCAbUE10egZi6PSfcU=

From: Baoli Zhang <baoli.zhang@linux.intel.com>

issei_read() and issei_write() use issei_cl_check_read() and
issei_cl_check_write() as wait_event_interruptible() conditions. Both
take client_lock, which may sleep while the task is already in
TASK_INTERRUPTIBLE:

  do not call blocking ops when !TASK_RUNNING; state=1
  WARNING: kernel/sched/core.c:9187 at __might_sleep+0xec/0x160
  ...
   issei_cl_check_read+0x4a/0x100 [issei]
   issei_read+0x3df/0x6c0 [issei]

The lock isn't needed there. The result only decides whether to keep
waiting, and issei_cl_read() checks again under the lock.

The wakers, however, use waitqueue_active() and rely on the waiter
holding client_lock for ordering. Switch them to wq_has_sleeper() so
a wakeup can't be missed now that the condition is checked locklessly.

Use READ_ONCE() and WRITE_ONCE() for the fields that are now read
outside of the lock, so the compiler can't tear or re-read those
accesses.

Take client_lock around issei_cl_check_read() and
issei_cl_check_write() in issei_poll(), so poll keeps reading the
client state under the lock.

Fixes: 2207e8d48088 ("issei: add firmware and host clients implementation, finish character device")
Signed-off-by: Baoli Zhang <baoli.zhang@linux.intel.com>
Signed-off-by: Alexander Usyskin <alexander.usyskin@intel.com>
---
 drivers/misc/issei/cdev.c        | 24 +++++++++++---------
 drivers/misc/issei/host_client.c | 48 ++++++++++++++--------------------------
 2 files changed, 31 insertions(+), 41 deletions(-)

diff --git a/drivers/misc/issei/cdev.c b/drivers/misc/issei/cdev.c
index b7d65e2d0813..fbb45e470111 100644
--- a/drivers/misc/issei/cdev.c
+++ b/drivers/misc/issei/cdev.c
@@ -226,20 +226,24 @@ static __poll_t issei_poll(struct file *file, poll_table *wait)
 
 	if (req_events & (EPOLLIN | EPOLLRDNORM)) {
 		poll_wait(file, &cl->read_wait, wait);
-		ret = issei_cl_check_read(cl);
-		if (ret == 1)
-			mask |= EPOLLIN | EPOLLRDNORM;
-		else if (ret < 0)
-			mask |= EPOLLERR;
+		scoped_guard(mutex, &idev->client_lock) {
+			ret = issei_cl_check_read(cl);
+			if (ret == 1)
+				mask |= EPOLLIN | EPOLLRDNORM;
+			else if (ret < 0)
+				mask |= EPOLLERR;
+		}
 	}
 
 	if (req_events & (EPOLLOUT | EPOLLWRNORM)) {
 		poll_wait(file, &cl->write_wait, wait);
-		ret = issei_cl_check_write(cl);
-		if (ret == 0)
-			mask |= EPOLLOUT | EPOLLWRNORM;
-		else if (ret < 0)
-			mask |= EPOLLERR;
+		scoped_guard(mutex, &idev->client_lock) {
+			ret = issei_cl_check_write(cl);
+			if (ret == 0)
+				mask |= EPOLLOUT | EPOLLWRNORM;
+			else if (ret < 0)
+				mask |= EPOLLERR;
+		}
 	}
 
 	return mask;
diff --git a/drivers/misc/issei/host_client.c b/drivers/misc/issei/host_client.c
index 8f36d1c319ec..6ddcaa9d07c8 100644
--- a/drivers/misc/issei/host_client.c
+++ b/drivers/misc/issei/host_client.c
@@ -50,7 +50,7 @@ static void __issei_cl_clean_wbuf(struct issei_write_buf *wbuf)
 
 static void __issei_cl_release_rbuf(struct issei_host_client *cl)
 {
-	cl->read_data = NULL;
+	WRITE_ONCE(cl->read_data, NULL);
 	cl->read_data_size = 0;
 }
 
@@ -72,9 +72,8 @@ static void __issei_cl_clean_all_wbuf(struct issei_device *idev, struct issei_ho
 			break;
 		}
 	}
-	cl->write_in_progress = false;
-	/* synchronized under host client mutex */
-	if (waitqueue_active(&cl->write_wait))
+	WRITE_ONCE(cl->write_in_progress, false);
+	if (wq_has_sleeper(&cl->write_wait))
 		wake_up_interruptible(&cl->write_wait);
 }
 
@@ -100,12 +99,11 @@ static void __issei_cl_disconnect(struct issei_device *idev, struct issei_host_c
 		issei_fw_cl_disconnect(cl->fw_cl);
 		cl->fw_cl = NULL;
 	}
-	cl->state = ISSEI_HOST_CL_STATE_DISCONNECTED;
+	WRITE_ONCE(cl->state, ISSEI_HOST_CL_STATE_DISCONNECTED);
 
 	if (cl->read_data)
 		__issei_cl_clean_rbuf(cl);
-	/* synchronized under host client mutex */
-	if (waitqueue_active(&cl->read_wait))
+	if (wq_has_sleeper(&cl->read_wait))
 		wake_up_interruptible(&cl->read_wait);
 	cl_dbg(idev, cl, "Disconnected\n");
 }
@@ -228,7 +226,7 @@ int issei_cl_connect(struct issei_host_client *cl, const uuid_t *uuid, u32 *mtu,
 	}
 
 	cl->fw_cl = fw_cl;
-	cl->state = ISSEI_HOST_CL_STATE_CONNECTED;
+	WRITE_ONCE(cl->state, ISSEI_HOST_CL_STATE_CONNECTED);
 
 	*mtu = fw_cl->mtu;
 	*ver = fw_cl->ver;
@@ -307,7 +305,7 @@ ssize_t issei_cl_write(struct issei_host_client *cl, const u8 *buf, size_t buf_s
 	wbuf->data = buf;
 	wbuf->data_size = buf_size;
 	list_add_tail(&wbuf->list, &idev->write_queue);
-	cl->write_in_progress = true;
+	WRITE_ONCE(cl->write_in_progress, true);
 	cl_dbg(idev, cl, "Write queued %zu bytes\n", buf_size);
 
 	issei_poke_process_thread(idev);
@@ -352,9 +350,8 @@ int issei_cl_write_from_queue(struct issei_device *idev)
 		return ret;
 	if (ret >= 0)
 		idev->ops->irq_write_generate(idev);
-	cl->write_in_progress = false;
-	/* synchronized under host client mutex */
-	if (waitqueue_active(&cl->write_wait))
+	WRITE_ONCE(cl->write_in_progress, false);
+	if (wq_has_sleeper(&cl->write_wait))
 		wake_up_interruptible(&cl->write_wait);
 	cl_dbg(idev, cl, "Write %zu bytes\n", wbuf->data_size);
 	__issei_cl_clean_wbuf(wbuf);
@@ -421,11 +418,10 @@ int issei_cl_read_buf(struct issei_device *idev, u16 fw_id, u16 host_id, u8 *buf
 		return PTR_ERR(cl);
 	}
 
-	cl->read_data = buf;
+	WRITE_ONCE(cl->read_data, buf);
 	cl->read_data_size = buf_size;
 
-	/* synchronized under host client mutex */
-	if (waitqueue_active(&cl->read_wait))
+	if (wq_has_sleeper(&cl->read_wait))
 		wake_up_interruptible(&cl->read_wait);
 	cl_dbg(idev, cl, "Read %zu bytes\n", buf_size);
 
@@ -478,15 +474,10 @@ ssize_t issei_cl_read(struct issei_host_client *cl, u8 **buf, size_t buf_size)
  */
 int issei_cl_check_read(struct issei_host_client *cl)
 {
-	struct issei_device *idev = cl->idev;
-
-	guard(mutex)(&idev->client_lock);
-
-	if (cl->state != ISSEI_HOST_CL_STATE_CONNECTED)
+	if (READ_ONCE(cl->state) != ISSEI_HOST_CL_STATE_CONNECTED)
 		return -ENOTCONN;
-	if (!cl->read_data)
-		return 0;
-	return 1;
+
+	return !!READ_ONCE(cl->read_data);
 }
 
 /**
@@ -498,15 +489,10 @@ int issei_cl_check_read(struct issei_host_client *cl)
  */
 int issei_cl_check_write(struct issei_host_client *cl)
 {
-	struct issei_device *idev = cl->idev;
-
-	guard(mutex)(&idev->client_lock);
-
-	if (cl->state != ISSEI_HOST_CL_STATE_CONNECTED)
+	if (READ_ONCE(cl->state) != ISSEI_HOST_CL_STATE_CONNECTED)
 		return -ENOTCONN;
-	if (cl->write_in_progress)
-		return 1;
-	return 0;
+
+	return READ_ONCE(cl->write_in_progress);
 }
 
 void issei_cl_clean_all_wbuf(struct issei_host_client *cl)

---
base-commit: fda08e0e718d446ff637878cf3d32d46e6cf35e6
change-id: 20261214-issei_no_lock-b29fe5284536

Best regards,
-- 
Alexander Usyskin <alexander.usyskin@intel.com>

