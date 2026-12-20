Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797760501;
	b=dJikAXNbsxzsjYZy/y7SRBaqF5o7V9lv6DnvQsiPo3AxlR71NzompqoV7YziEW5YyhJn
	 vtOmh47AAbLST4ewTHZGWdXQt+ofTz6Et5vvRHMCM4mQXGAtp9ZN2pgU2qjFoIyWyoUvS
	 JuW+euXoW3tZ6CUANG0o+Hge3dApCCdEziG9FxS8vrhCpmJj13CqreGS489zLcgAeaZ2Y
	 LB+49yvnWDHC6qk9kDiMWV/iT0xcHcm7zUMUM54d7grbA5trLJhiRc/fJ7muhR0JgYoHU
	 3O6YirAqEWPT1McFLWm4TUadH8qJp67IlMhSHBl3gGDe4vr0EzGoVo4hNXMf0qZlfJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797760501;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=F3yeBqHK7U7+fujy5oQB+sdblJFO9yvdy3CXzrU3nWU=;
	b=cC1yEcL3ItNmkUOmZikk7pVYl1PnNi6vqFmNAgVVepJjbTY9sYgQ4HwC+OMvGUrW8nqR
	 9PmvoMneHQWSx3+YWAh7YrJfZ+mvNu8qrNUK70LcJW38eeM+VomdXcCKobIVy+C8eImkf
	 nyL/z7fhZhchT0q1tiWxCEyO+fQBxhz16qgUzlddOs9b6q0UA6DUHO+pZV8gt3oDMlVSy
	 EUWLRXMtn5ZS66nS8deix5U7KLxeMhAlVwmb7GEoZ6aXBuDo1UkXvC6enJ2hlv7ECerES
	 9vx8GozZGo1phLQQhK2KYmpaYS5ELLAIGid6T4WC57ii/myOg+0IluH99ZDFJf96ZLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YbRVyWqx;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D972B606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D972B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YbRVyWqx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797760500; x=1829296500;
  h=from:date:subject:mime-version:content-transfer-encoding:
   message-id:to:cc;
  bh=F3yeBqHK7U7+fujy5oQB+sdblJFO9yvdy3CXzrU3nWU=;
  b=YbRVyWqxU8iDCoQTRCMiFWqN9w/pwlDFBfZDpd1j1bZUuR2Z1V2+zvRy
   rLhZOmTcstQdLKi6IhY8oL9UlyIU3OmTRWn4yXzSnMhmeMlgSJ4fFdi9M
   coX4PncRRVWn8PNxmydOwJLvoxkY2+2gZZrZ/moM93hD4EAdN9+AkVeuq
   CgPt3CtHwsiBKId/lm6mBjxkdcEde2sFsbMGU0B/KyGLcm4R2rDyrUjq8
   8fmHNkcm6Rgr8z5gVOLYTe5/IHRpXOszSDlu/uP39sDuDoptFcyghc41k
   Y9fsK63OlEdp8hrQxpSMEHBrvMEDmogTZm12IYOXtHY7ddxUHk9VNmvOy
   Q==;
X-CSE-ConnectionGUID: jwx5e8csTXKZwjAxi8+qwQ==
X-CSE-MsgGUID: F0pmXvMNQAGduqqgxyvRkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6890258"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6890258"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 01:54:59 -0800
X-CSE-ConnectionGUID: 3Fkd0l4CQiKOOAZskmUQXg==
X-CSE-MsgGUID: orzdXE9KSdiGS3Kt4xHbXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18952579"
Received: from sannilnx-dsk.jer.intel.com (HELO [127.0.1.1]) ([10.12.231.107])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 01:54:58 -0800
From: Alexander Usyskin <alexander.usyskin@intel.com>
Date: Sun, 20 Dec 2026 11:54:38 +0200
Subject: [PATCH v2] issei: Don't take client_lock in the wait conditions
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
Message-Id: <20261220-issei_no_lock-v2-1-68feaad26caa@intel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/13MQQrCMBCF4auUWRtpxqamrryHlGLjxA62iSSlK
 CV3NxbcuPwfvG+FSIEpwqlYIdDCkb3LgbsCzHB1dxJ8yw1YYi1RVoJjJO6c70ZvHqLHxpJCXal
 DDfnzDGT5tXmXNvfAcfbhvfGL/K4/Sf1JixRS0FH3ythGU4lndjONe+MnaFNKHwgOW0iqAAAA
X-Change-ID: 20261214-issei_no_lock-b29fe5284536
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Karol Wachowski <karol.wachowski@linux.intel.com>, 
 Vitaly Lubart <lubvital@gmail.com>
Cc: linux-kernel@vger.kernel.org, Baoli Zhang <baoli.zhang@linux.intel.com>, 
 Alexander Usyskin <alexander.usyskin@intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797760497; l=7090;
 i=alexander.usyskin@intel.com; s=20260315; h=from:subject:message-id;
 bh=cfdrlQ7ekdnKMUrEscMZVWQGhTx8V4xdZJNZNYr1HwY=;
 b=uPWVFps+Yc1SfXT9vJkSUXYhAP1gjFz8JjzewK3pxQhZI1eyZBEzhsdFqAmGzhQoRVXkNLb7s
 OK1h6GCnVvPACY9f6BwGZZ4kPad3eukGsQX6YLOYMlJd51ie1WZ7e+c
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
Changes in v2:
- Rebase over latest char-misc-next and fix merge failures
- Link to v1: https://lore.kernel.org/r/20261215-issei_no_lock-v1-1-e78b5cf98e02@intel.com
---
 drivers/misc/issei/cdev.c        | 24 +++++++++++---------
 drivers/misc/issei/host_client.c | 48 ++++++++++++++--------------------------
 2 files changed, 31 insertions(+), 41 deletions(-)

diff --git a/drivers/misc/issei/cdev.c b/drivers/misc/issei/cdev.c
index f5a3ebbf8740..9ec847efd839 100644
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
index 751296e3dc25..d646d77d0b30 100644
--- a/drivers/misc/issei/host_client.c
+++ b/drivers/misc/issei/host_client.c
@@ -52,7 +52,7 @@ static void __issei_cl_clean_wbuf(struct issei_write_buf *wbuf)
 
 static void __issei_cl_release_rbuf(struct issei_host_client *cl)
 {
-	cl->read_data = NULL;
+	WRITE_ONCE(cl->read_data, NULL);
 	cl->read_data_size = 0;
 }
 
@@ -74,10 +74,9 @@ static void __issei_cl_clean_all_wbuf(struct issei_device *idev, struct issei_ho
 			break;
 		}
 	}
-	cl->write_in_progress = false;
+	WRITE_ONCE(cl->write_in_progress, false);
 	pm_runtime_put_autosuspend(idev->parent);
-	/* synchronized under host client mutex */
-	if (waitqueue_active(&cl->write_wait))
+	if (wq_has_sleeper(&cl->write_wait))
 		wake_up_interruptible(&cl->write_wait);
 }
 
@@ -103,12 +102,11 @@ static void __issei_cl_disconnect(struct issei_device *idev, struct issei_host_c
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
@@ -244,7 +242,7 @@ int issei_cl_connect(struct issei_host_client *cl, const uuid_t *uuid, u32 *mtu,
 	}
 
 	cl->fw_cl = fw_cl;
-	cl->state = ISSEI_HOST_CL_STATE_CONNECTED;
+	WRITE_ONCE(cl->state, ISSEI_HOST_CL_STATE_CONNECTED);
 
 	*mtu = fw_cl->mtu;
 	*ver = fw_cl->ver;
@@ -323,7 +321,7 @@ ssize_t issei_cl_write(struct issei_host_client *cl, const u8 *buf, size_t buf_s
 	wbuf->data = buf;
 	wbuf->data_size = buf_size;
 	list_add_tail(&wbuf->list, &idev->write_queue);
-	cl->write_in_progress = true;
+	WRITE_ONCE(cl->write_in_progress, true);
 	cl_dbg(idev, cl, "Write queued %zu bytes\n", buf_size);
 	pm_runtime_get(idev->parent);
 
@@ -369,10 +367,9 @@ int issei_cl_write_from_queue(struct issei_device *idev)
 		return ret;
 	if (ret >= 0)
 		idev->ops->irq_write_generate(idev);
-	cl->write_in_progress = false;
+	WRITE_ONCE(cl->write_in_progress, false);
 	pm_runtime_put_autosuspend(idev->parent);
-	/* synchronized under host client mutex */
-	if (waitqueue_active(&cl->write_wait))
+	if (wq_has_sleeper(&cl->write_wait))
 		wake_up_interruptible(&cl->write_wait);
 	cl_dbg(idev, cl, "Write %zu bytes\n", wbuf->data_size);
 	__issei_cl_clean_wbuf(wbuf);
@@ -439,11 +436,10 @@ int issei_cl_read_buf(struct issei_device *idev, u16 fw_id, u16 host_id, u8 *buf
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
 
@@ -496,15 +492,10 @@ ssize_t issei_cl_read(struct issei_host_client *cl, u8 **buf, size_t buf_size)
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
@@ -516,15 +507,10 @@ int issei_cl_check_read(struct issei_host_client *cl)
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
base-commit: 56eb0eec6fcfae309096f144903b85a7923352bd
change-id: 20261214-issei_no_lock-b29fe5284536

Best regards,
-- 
Alexander Usyskin <alexander.usyskin@intel.com>

